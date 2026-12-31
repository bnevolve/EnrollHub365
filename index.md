---
layout: page
hide_title: true
description: Governed self-service enrollment workflows for Windows 365 Cloud PCs and Azure Virtual Desktop, coordinated through Azure and Microsoft 365.
permalink: /
toc: false
comments: false
---

<div class="eh-landing" markdown="1">

<section class="eh-hero" markdown="1">

<div class="eh-hero-copy" markdown="1">

**Governed cloud workplace enrollment**

# <span class="eh-hero-title-nowrap">Developing governed enrollment</span> for Windows 365 and Azure Virtual Desktop

EnrollHub365 coordinates governed Business self-service requests and access workflows for Windows 365 Cloud PCs and Azure Virtual Desktop, using Azure and Microsoft 365. Business teams can submit and track requests while functional ICT teams configure reusable request cards, approvals and workflows under ICT's administrative controls.

[Explore the project]({{ '/Project/' | relative_url }}){: .eh-button } [Explore the architecture]({{ '/architecture/' | relative_url }}){: .eh-text-link }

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

## A governed bridge between business and ICT

Cloud workplace requests can span business teams, ICT and several Microsoft services. EnrollHub365 brings the request and workflow into one governed process: business teams submit and track requests, functional ICT configures the process, and EnrollHub365 runs configured steps across Microsoft services. It complements, rather than replaces, the underlying workspace platforms.  
EnrollHub365 supports full Life Cycle Management and Access Provisioning for both Internal an External users in the Microsoft's Entra as part of the business On- and Off-boarding processes.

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

## Value for the teams who deliver cloud workplaces

<div class="eh-cards" markdown="1">

<div class="eh-card" markdown="1">
<i class="fas fa-user-group" aria-hidden="true"></i>

**Business teams** can submit, schedule and track workplace requests through a governed process.
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-sliders" aria-hidden="true"></i>

**Functional ICT** can configure request cards, enroll groups, approvals and reusable workflows, then monitor requests.
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-shield-halved" aria-hidden="true"></i>

**CTOs and ICT leaders** retain control of the rules and gain visibility through configured controls and activity records.
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-building" aria-hidden="true"></i>

**Solution providers** can burn down repeating daily tasks and automate the coordination of support service actions for their clients.
</div>

</div>

EnrollHub365 is in development. Available capabilities depend on the deployed version and configuration; verify licensing, security and actual workplace readiness in the target Microsoft services.

</section>

<section class="eh-trust" markdown="1">

<div class="eh-trust-copy" markdown="1">

## Designed around your Microsoft environment

The portals and Azure Functions engine use Microsoft Entra ID, Microsoft Graph and Azure services. Role-based access, approvals, Key Vault and activity records support governance. Review the deployed configuration and your organisation's security and operational requirements before production.

[Explore architecture and safeguards]({{ '/architecture/' | relative_url }})

</div>
<div class="eh-architecture-art" aria-hidden="true"></div>

</section>

<section class="eh-next" markdown="1">

## Explore how it works

See how requestors, functional ICT and the workflow engine fit together. EnrollHub365 is still in development, so confirm the current project status and available capabilities before planning adoption.

[The project]({{ '/Project/' | relative_url }}) · [How it works]({{ '/how-it-works/' | relative_url }}) · [Downloads]({{ '/downloads/' | relative_url }})

</section>

</div>
