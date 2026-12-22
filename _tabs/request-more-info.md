---
title: Request more info
description: Choose a request form or start a GitHub discussion for more information about EnrollHub365.
icon: fas fa-envelope
order: 4
permalink: /request-more-info/
hero_image: /assets/img/enrollhub365/cloud-network.jpg
---

## Microsoft Forms requests

Choose a request form. Access depends on the form owner's Microsoft Forms settings.

When you need further information to investigate the possibilities of EnrollHub365 for your Organization use:- [Request for information]({{ '/request-more-info/form-1/' | relative_url }})  

When you are interested to join us in the testing phase or want to be participate as a Pilot Organization use:  [Participating for test and/or pilot]({{ '/request-more-info/form-2/' | relative_url }})

If you have a GitHub account, use this form to prepare and add a discussion item to the repository for ideas or comments::

<form id="github-discussion-form" class="eh-contact-form">
  <fieldset>
    <label for="discussion-name">Name</label>
    <input id="discussion-name" name="name" type="text" autocomplete="name" required>

    <label for="discussion-email">Email</label>
    <input id="discussion-email" name="email" type="email" autocomplete="email" required>

    <label for="discussion-organization">Organization</label>
    <input id="discussion-organization" name="organization" type="text" autocomplete="organization">

    <label for="discussion-subject">Subject</label>
    <input id="discussion-subject" name="subject" type="text" maxlength="150" required>

    <label for="discussion-message">Message</label>
    <textarea id="discussion-message" name="message" rows="8" required></textarea>

    <button type="submit">Continue to GitHub Discussion</button>
  </fieldset>
</form>
<noscript>
  <p><a href="https://github.com/bnevolve/EnrollHub365/discussions/new" target="_blank" rel="noopener noreferrer">Open GitHub Discussions</a></p>
</noscript>
<script defer src="{{ '/assets/js/github-discussion.js' | relative_url }}"></script>

## 