'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const test = require('node:test');
const vm = require('node:vm');

const source = fs.readFileSync(path.join(__dirname, '..', 'assets', 'js', 'microsoft-form.js'), 'utf8');

function render(embedUrl = '', shareUrl = '') {
  const status = { textContent: 'Checking form configuration...' };
  const link = { hidden: true };
  const frame = { hidden: true };
  const elements = { '.eh-form-status': status, '.eh-form-link': link, '.eh-form-frame': frame };
  const container = {
    dataset: { embedUrl, shareUrl },
    querySelector: selector => elements[selector]
  };
  vm.runInNewContext(source, {
    document: { querySelectorAll: () => [container] },
    URL,
    TypeError
  });
  return { status, link, frame };
}

test('empty configuration makes no form or direct link available', () => {
  const { status, link, frame } = render();
  assert.match(status.textContent, /not been configured/);
  assert.equal(link.hidden, true);
  assert.equal(frame.hidden, true);
  assert.equal(frame.src, undefined);
  assert.equal(link.href, undefined);
});

test('approved Microsoft URLs create an accessible fallback and an embedded form', () => {
  const embed = 'https://forms.office.com/Pages/ResponsePage.aspx?id=example&embed=true';
  const share = 'https://forms.cloud.microsoft/r/example';
  const { status, link, frame } = render(embed, share);
  assert.equal(frame.hidden, false);
  assert.equal(frame.src, embed);
  assert.equal(link.hidden, false);
  assert.equal(link.href, share);
  assert.match(status.textContent, /does not load/);
});

test('share-only configuration leaves the embedded frame unloaded', () => {
  const { status, link, frame } = render('', 'https://forms.office.com/r/example');
  assert.equal(frame.hidden, true);
  assert.equal(frame.src, undefined);
  assert.equal(link.hidden, false);
  assert.match(status.textContent, /using the link/);
});

test('invalid URLs never become links or frame sources', () => {
  const invalidUrls = [
    'https://forms.office.com.evil.example/r/example',
    'https://forms.office.com@evil.example/r/example',
    'https://user@forms.office.com/r/example',
    'http://forms.office.com/r/example',
    'javascript:alert(1)',
    'https://forms.office.com:444/r/example',
    'https://forms.office.com\\@evil.example/r/example',
    ' https://forms.office.com/r/example',
    'https://forms.office.com/r/example\n',
    'https://forms.office.com/" onload="alert(1)'
  ];
  for (const url of invalidUrls) {
    const { status, link, frame } = render(url, url);
    assert.match(status.textContent, /invalid/, url);
    assert.equal(link.hidden, true, url);
    assert.equal(frame.hidden, true, url);
    assert.equal(link.href, undefined, url);
    assert.equal(frame.src, undefined, url);
  }
});
