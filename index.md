---
layout: page
hide_title: true
description: Project development and technical evaluation for Windows 365 and Azure Virtual Desktop enrollment workflows.
permalink: /
toc: false
comments: false
---

<div class="eh-landing" markdown="1">

<section class="eh-hero" markdown="1">

<div class="eh-hero-copy" markdown="1">

**Project development and technical evaluation**

# <span class="eh-hero-title-nowrap">Developing governed enrollment</span> for Windows 365 and Azure Virtual Desktop

EnrollHub365 is a project in development.

EnrollHub365 brings Windows 365 Cloud PC and Azure Virtual Desktop enrollment into a governed self-service process, built on Azure and Microsoft 365. Business teams can request access while ICT retains control of the rules. ICT can deliver solutions without needed coding expertise or deep technical knowledge of creating individual workspaces for the business teams.

[Review project development]({{ '/developers/' | relative_url }}){: .eh-button } [Explore the architecture]({{ '/architecture/' | relative_url }}){: .eh-text-link }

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

## The problem being explored

Requests for cloud workplaces can involve business teams, ICT and several Microsoft services. The project explores how to coordinate requests and workflows while keeping administrative configuration with ICT.

EnrollHub365 sits between business requestors and the Microsoft services used to deliver Windows 365 and Azure Virtual Desktop workspaces. Business teams submit and track governed requests; ICT configures the rules and workflows; Deploy365 coordinates configured actions across Microsoft services. It complements, rather than replaces, the underlying Microsoft workspace platforms and services.

<div class="eh-bridge" aria-label="Business requests pass through EnrollHub365 to Microsoft services, with rules configured by ICT">
<span>Business</span><span aria-hidden="true">→</span><span>EnrollHub365</span><span aria-hidden="true">→</span><span>Microsoft services</span>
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

## Questions for evaluation

<div class="eh-cards" markdown="1">

<div class="eh-card" markdown="1">
<i class="fas fa-user-group" aria-hidden="true"></i>

**Process:** Which requests, approvals and ownership responsibilities should a workflow cover?
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-sliders" aria-hidden="true"></i>

**Configuration:** Which group settings, workflows and integrations are available in the deployed version?
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-shield-halved" aria-hidden="true"></i>

**Governance:** Do configured permissions, approvals and records meet your organisation's requirements?
</div>

<div class="eh-card" markdown="1">
<i class="fas fa-building" aria-hidden="true"></i>

**Operations:** How will failures, licensing and actual workplace readiness be checked?
</div>

</div>

Capabilities and outcomes depend on the deployed version and configuration. Measure potential savings in a pilot.

</section>

<section class="eh-trust" markdown="1">

<div class="eh-trust-copy" markdown="1">

## Review the technical design

The portals and Azure Functions engine work with Microsoft Entra ID, Microsoft Graph and Azure services. Role-based access, approvals, Key Vault and audit records support governance. Your organisation must perform its own security and operational review before production.

[Explore architecture and safeguards]({{ '/architecture/' | relative_url }})

</div>
<div class="eh-architecture-art" aria-hidden="true"></div>

</section>

<section class="eh-next" markdown="1">

## Plan an evaluation

Review the project status and architecture, then define a low-risk scenario and named owners. Test success and failure paths, licences and actual workplace readiness in Microsoft services.

[Project development]({{ '/developers/' | relative_url }}) · [How it works]({{ '/how-it-works/' | relative_url }}) · [Downloads]({{ '/downloads/' | relative_url }})

</section>

</div>
