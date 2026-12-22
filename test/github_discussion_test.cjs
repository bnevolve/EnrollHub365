'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const test = require('node:test');
const vm = require('node:vm');

const source = fs.readFileSync(
  path.join(__dirname, '..', 'assets', 'js', 'github-discussion.js'),
  'utf8'
);

test('discussion form opens GitHub with submitted fields in the title and body', () => {
  const values = {
    name: 'Ada Lovelace',
    email: 'ada@example.com',
    organization: 'Analytical Engines',
    subject: 'Requesting pilot information',
    message: 'Please contact me about a pilot.'
  };
  const fields = {};
  for (const [name, value] of Object.entries(values)) {
    fields[name] = { value };
  }

  let listener;
  let openedUrl;
  let openedTarget;
  let openedFeatures;
  const form = {
    elements: {
      namedItem: name => fields[name]
    },
    addEventListener: (_event, handler) => {
      listener = handler;
    }
  };

  vm.runInNewContext(source, {
    document: { getElementById: () => form },
    URLSearchParams,
    window: {
      open: (url, target, features) => {
        openedUrl = url;
        openedTarget = target;
        openedFeatures = features;
      }
    }
  });

  let prevented = false;
  listener({ preventDefault: () => { prevented = true; } });

  assert.equal(prevented, true);
  assert.equal(openedTarget, '_blank');
  assert.equal(openedFeatures, 'noopener,noreferrer');
  assert.match(openedUrl, /^https:\/\/github\.com\/bnevolve\/EnrollHub365\/discussions\/new\?/);

  const parameters = new URL(openedUrl).searchParams;
  assert.equal(parameters.get('category'), 'general');
  assert.equal(parameters.get('title'), values.subject);
  assert.match(parameters.get('body'), /Name: Ada Lovelace/);
  assert.match(parameters.get('body'), /Email: ada@example.com/);
  assert.match(parameters.get('body'), /Organization: Analytical Engines/);
  assert.match(parameters.get('body'), /Please contact me about a pilot\./);
});
