---
title: Four Pillars
description: How EnrollHub365 workflows, job profiles, settings and request cards work together to govern cloud workplace requests.
icon: fas fa-cubes
order: 1.75
permalink: /four-pillars/
hero_image: /assets/img/enrollhub365/cloud-network.jpg
---

## One governed process

EnrollHub365 makes cloud workplace requests repeatable and governed. It brings the people who know which workplace is needed together with administrators who define how a request is approved, provisioned and revoked.

A **cloud workplace** can be a Windows 365 Cloud PC or an Azure Virtual Desktop environment. EnrollHub365 connects four pillars so the same process can be reused while still accommodating different departments, roles and technical settings.

<nav class="eh-pillars-overview" aria-label="The four EnrollHub365 pillars">
  <ol>
    <li><a href="#workflow-designer"><span aria-hidden="true">1</span> Workflow Designer</a></li>
    <li><a href="#job-profiles"><span aria-hidden="true">2</span> Job Profiles</a></li>
    <li><a href="#group-and-global-settings"><span aria-hidden="true">3</span> Group and Global Settings</a></li>
    <li><a href="#request-cards"><span aria-hidden="true">4</span> Request Cards</a></li>
  </ol>
</nav>

<div class="eh-pillar-flow" aria-label="Relationship between the four pillars">
  <div><strong>1. Configure</strong><span>Workflow Designer</span></div>
  <span class="eh-flow-arrow" aria-hidden="true">→</span>
  <div><strong>2. Describe</strong><span>Job Profiles</span></div>
  <span class="eh-flow-arrow" aria-hidden="true">→</span>
  <div><strong>3. Govern</strong><span>Settings</span></div>
  <span class="eh-flow-arrow" aria-hidden="true">→</span>
  <div><strong>4. Request</strong><span>Request Cards</span></div>
</div>

<p class="eh-flow-description">The Workflow Designer defines the process, job profiles describe role needs, settings govern organizational behavior, and request cards present the resulting controlled experience to managers and HR staff.</p>

<section class="eh-pillar" id="workflow-designer" aria-labelledby="workflow-designer-heading" tabindex="-1" markdown="1">

### 1. Workflow Designer
{: #workflow-designer-heading }

Administrators can design workflows without writing code. The Workflow Designer combines predefined workflows and reusable building blocks that contain processing actions and error handling for a cloud workplace lifecycle.

A workflow can be maintained for a particular cloud desktop environment need and assigned to the departments that request environments for employees or contractors. Instead of recreating the same approval, notification and provisioning process for every request, administrators reuse tested patterns.

**Practical example:** An administrator builds one contractor workplace workflow containing approval, licence check, provisioning and revocation steps. Each building block handles a defined action and can include behavior for an unsuccessful step.

**Benefits:** Reuse reduces manual work and repeated configuration. Consistent steps make requests easier to understand, maintain and audit while allowing a workflow to be tailored for a specific environment need.

</section>

<section class="eh-pillar" id="job-profiles" aria-labelledby="job-profiles-heading" tabindex="-1" markdown="1">

### 2. Job Profiles
{: #job-profiles-heading }

Job profiles are assigned to request cards and describe the cloud environment and the needed access to resources a person needs. A profile can specify a Cloud PC size, Windows 365 or Azure Virtual Desktop, add additional licences and assign access to required resources. It provides a role or use-case description that a workflow can use during provisioning.

When configured, the selected job profile can cause a workflow to make different provisioning adjustments. For example, a contractor profile can add temporary licences and assign access to required resources like SharePoint sites or Teams channels, that may need to be retracted if the contractor's cloud environment is revoked.

**Practical example:** One team uses a standard employee profile with full-time licences. A separate contractor profile selects a smaller workplace size and temporary licences. The workflow uses the selection to apply the appropriate setup.

**Benefits:** People receive role-appropriate workplaces, administrators manage licence choices centrally, and contractual or temporary access can be handled consistently when a revocation workflow is configured.

</section>

<section class="eh-pillar" id="group-and-global-settings" aria-labelledby="group-and-global-settings-heading" tabindex="-1" markdown="1">

### 3. Group and Global Settings
{: #group-and-global-settings-heading }

Settings control behavior for an Intune group or globally, as appropriate. An Intune group is a Microsoft-managed collection of devices or users that can be the configuration context for workplace enrollment.

Settings can define who approves requests, which Microsoft Teams channels receive updates, who is notified, and technical values such as a payload passed to an external API. The same workflow can therefore behave differently for separate departments or organizational units.

**Practical example:** A finance department can require one approver and send notifications to its Teams channel, while a project department uses another approver and technical API values.

**Benefits:** Organizations apply consistent governance while retaining configuration for different teams, approval models and integrations.

</section>

<section class="eh-pillar" id="request-cards" aria-labelledby="request-cards-heading" tabindex="-1" markdown="1">

### 4. Request Cards
{: #request-cards-heading }

Request cards bring workflows and job profiles together in a straightforward request experience. An administrator associates a compatible workflow and the appropriate profiles with a card. The card reflects the capabilities supported by that workflow and the building blocks it contains.

A manager or HR employee can open the card and provide the required details without configuring the underlying process. Available choices, approvals and follow-on actions remain governed by the associated workflow and settings.

**Practical example:** A manager selects the contractor request card, enters the person and profile information, and submits it. The request follows the configured approval and provisioning process; the manager can track the request without building or changing the workflow.

**Benefits:** Business staff receive a clear, repeatable request form backed by controlled processing, while administrators retain ownership of the process and available choices.

</section>

## How the pillars work together

An administrator configures a workflow and the group or global settings needed for a department. The administrator associates that workflow and an appropriate job profile with a request card. A manager or HR person then uses the card to request a contractor's workplace.

The workflow uses the card, settings and selected job profile during provisioning. If the configuration includes revocation behavior, the same controlled process can revoke the cloud environment and retract contractor-assigned licences. Licence retraction is not automatic by default: it depends on the configured workflow and successful execution of the revocation actions.

<div class="eh-pillar-example" role="note" aria-label="A contractor workplace request example">
  <span><strong>Administrator</strong><br>Workflow + settings</span>
  <span aria-hidden="true">→</span>
  <span><strong>Request card</strong><br>Workflow + job profile</span>
  <span aria-hidden="true">→</span>
  <span><strong>Manager or HR</strong><br>Submit request</span>
  <span aria-hidden="true">→</span>
  <span><strong>Configured lifecycle</strong><br>Provision, revoke, retract if configured</span>
</div>

> The availability and outcome of automation depend on the deployed solution, permissions, licences and workflow configuration. Verify provisioning, revocation and licence changes in the target Microsoft service.
{: .prompt-warning }

[Continue to The Project]({{ '/Project/' | relative_url }})
