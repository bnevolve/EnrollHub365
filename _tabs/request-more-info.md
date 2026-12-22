---
title: Request more info
description: Choose a request form or prepare an email for more information about EnrollHub365.
icon: fas fa-envelope
order: 4
permalink: /request-more-info/
hero_image: /assets/img/enrollhub365/cloud-network.jpg
---

## Microsoft Forms requests

Choose a request form. Access depends on the form owner's Microsoft Forms settings.

- [Request for information]({{ '/request-more-info/form-1/' | relative_url }})
- [Participating for test and/or pilot]({{ '/request-more-info/form-2/' | relative_url }})

## Prepare an email draft

Complete the form to open a draft in your email app. **No recipient is configured yet:** you must add a confirmed recipient and send the email yourself. This website does not send or store your request.

<p id="request-info-unavailable">The form requires JavaScript. If it stays disabled, enable JavaScript or check that the page's scripts are available.</p>

<form id="request-info-form" class="eh-contact-form">
  <fieldset disabled>
    <label for="request-name">Name</label>
    <input id="request-name" name="name" type="text" autocomplete="name" maxlength="100" required>

    <label for="request-email">Email address</label>
    <input id="request-email" name="email" type="email" autocomplete="email" maxlength="254" required>

    <label for="request-message">What would you like to know?</label>
    <textarea id="request-message" name="message" rows="7" maxlength="1500" required></textarea>

    <button type="submit">Open email draft</button>
  </fieldset>
</form>

<script defer src="{{ '/assets/js/request-info.js' | relative_url }}"></script>
