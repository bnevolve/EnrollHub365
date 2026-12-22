---
layout: page
hide_title: true
description: Governed self-service enrollment for Windows 365 Cloud PCs and Azure Virtual Desktop.
permalink: /
toc: false
comments: false
---

<div class="eh-landing" markdown="1">

<section class="eh-hero" markdown="1">

<div class="eh-hero-copy" markdown="1">

**Microsoft Cloud workplaces, coordinated**

# Give people the workplace they need

EnrollHub365 brings Windows 365 Cloud PC and Azure Virtual Desktop enrollment into a governed self-service process, built on Azure and Microsoft 365. Business teams can request access while ICT retains control of the rules.

[Explore the project]({{ '/Project/' | relative_url }}){: .eh-button } [Download the introduction]({{ '/publications/EnrollHub365Introduction.pdf' | relative_url }}){: .eh-text-link }

</div>
<div class="eh-hero-visual" aria-hidden="true">

<div class="eh-orbit eh-orbit-outer"></div>
<div class="eh-orbit eh-orbit-inner"></div>
<div class="eh-hero-icon"></div>
<span class="eh-satellite eh-satellite-user"><i class="fas fa-user-group"></i></span>
<span class="eh-satellite eh-satellite-cloud"><i class="fas fa-cloud"></i></span>
<span class="eh-satellite eh-satellite-gear"><i class="fas fa-gear"></i></span>

</div>

</section>

<section markdown="1">

## A bridge between business and ICT

Cloud workplaces can support employees,temporary contractors and project teams, but requests spread across emails and tickets create manual work and uncertainty. We started with a question: what if the people who know who needs a workplace could request and track one, while ICT manages the process?

<div class="eh-bridge" aria-label="Business requests are coordinated by EnrollHub365 under ICT governance">
<span>Business</span><span aria-hidden="true">→</span><span>EnrollHub365</span><span aria-hidden="true">→</span><span>ICT governance</span>
</div>

</section>

<section markdown="1">

## From request to verified outcome

HR and managers use **RequestorEnroll365** to submit and track requests. ICT uses **AdminEnroll365** to configure request cards and reusable workflows with approvals and provisioning checks. **Deploy365**, an Azure Functions backend, runs the configured steps controlled by a scheduler.

<ol class="eh-steps">
<li>Request</li><li>Resolve</li><li>Run</li><li>Monitor</li><li>Verify</li>
</ol>

Steps can include scheduling, licence checks and notifications. A completed workflow does not itself prove a Cloud PC or desktop is ready: verify the outcome in the target service. [See how it works]({{ '/how-it-works/' | relative_url }}).

</section>

<section markdown="1">

## Benefits for the people involved

<div class="eh-cards" markdown="1">

<div class="eh-card" markdown="1">
<i class="fas fa-user-group" aria-hidden="true"></i>

**Business teams** can request, schedule and follow access without relying on email chains.
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-sliders" aria-hidden="true"></i>

**ICT teams** can assign Entra groups for request fulfillment, reuse workflows, manage approvals and monitor requests.
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-shield-halved" aria-hidden="true"></i>

**Management and compliance** gain visibility through configured controls and an audit trail.
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-building" aria-hidden="true"></i>

**Service providers** can explore repeatable customer-specific processes deployed per customer subscription.
</div>

</div>

Potential savings and faster delivery depend on configuration; measure them in a pilot.

</section>

<section class="eh-trust" markdown="1">

<div class="eh-trust-copy" markdown="1">

## Built for your Microsoft environment

The portals and Azure Functions engine work with Microsoft Entra ID, Microsoft Graph and Azure services. Role-based access, approvals, Key Vault and audit records support governance. Your organisation must perform its own security and operational review before production.

[Explore architecture and safeguards]({{ '/architecture/' | relative_url }})

</div>
<div class="eh-architecture-art" aria-hidden="true"></div>

</section>

<section class="eh-next" markdown="1">

## Start with a controlled pilot

Choose a low-risk scenario, name its owners and test success and failure paths. Confirm licences and actual workplace readiness in Microsoft services.

[Request more info]({{ '/request-more-info/' | relative_url }}) · [Downloads]({{ '/downloads/' | relative_url }})

</section>

</div>
