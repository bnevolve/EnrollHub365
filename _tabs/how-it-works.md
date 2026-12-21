---
title: How it Works
description: An administrator and requestor journey from Entra group setup to a verified outcome.
icon: fas fa-route
order: 1.5
permalink: /how-it-works/
hero_image: /assets/img/enrollhub365/cloud-network.jpg
---

<div class="eh-guide" markdown="1">

<div class="eh-guide-intro" markdown="1">

**From setup to self-service**

Administrators connect an eligible Microsoft Entra group, prepare a reusable workflow and publish request cards. Requestors use the cards available to them, while administrators monitor progress and verify the outcome.

</div>

## Overview of all steps

{::nomarkdown}
<ol class="eh-steps-overview" aria-label="Overview of all steps">
  <li><a href="#1-assign-an-entra-group-as-enroll-enabled-group"><span class="eh-step-num">1</span><i class="eh-step-icon fas fa-users-cog" aria-hidden="true"></i><span class="eh-step-label">Assign Entra group</span><span class="eh-step-role">Administrator</span></a></li>
  <li><a href="#2-design-a-workflow-for-the-environment"><span class="eh-step-num">2</span><i class="eh-step-icon fas fa-project-diagram" aria-hidden="true"></i><span class="eh-step-label">Design workflow</span><span class="eh-step-role">Administrator</span></a></li>
  <li><a href="#3-prepare-group-settings"><span class="eh-step-num">3</span><i class="eh-step-icon fas fa-sliders-h" aria-hidden="true"></i><span class="eh-step-label">Prepare group settings</span><span class="eh-step-role">Administrator</span></a></li>
  <li><a href="#4-test-and-publish-request-cards"><span class="eh-step-num">4</span><i class="eh-step-icon fas fa-id-card" aria-hidden="true"></i><span class="eh-step-label">Test and publish cards</span><span class="eh-step-role">Administrator</span></a></li>
  <li><a href="#5-reuse-and-maintain"><span class="eh-step-num">5</span><i class="eh-step-icon fas fa-recycle" aria-hidden="true"></i><span class="eh-step-label">Reuse and maintain</span><span class="eh-step-role">Administrator</span></a></li>
  <li class="eh-step-requestor"><a href="#6-start-and-follow-a-request"><span class="eh-step-num">6</span><i class="eh-step-icon fas fa-paper-plane" aria-hidden="true"></i><span class="eh-step-label">Start and follow a request</span><span class="eh-step-role">Requestor</span></a></li>
</ol>
{:/nomarkdown}

## Administrator journey

<div class="eh-guide-step" markdown="1">

### 1. Assign an Entra group as enroll enabled group

In **AdminEnroll365**, select **New Enroll Group** and search for an eligible existing Microsoft Entra group. Choose the supported environment types, select the users for the wizard's **Select Admins** step, then review and confirm the result.

The creation process adds the selected group to the configured Enroll365 administrative unit and adds the selected users as group owners. The requestor home describes access for owners of enrolled groups; confirm that the intended requestors can see their cards. These group owners are not automatically the same as application administrators.

An administrative unit is an Entra container used to scope directory administration. Here it also identifies groups associated with Enroll365. The enroll group is the application's configuration context for the linked Entra group, not a separate Entra group. Adding a group to an administrative unit does **not** add its members to that unit or grant them administrative roles. [Learn about administrative units](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/administrative-units).

The setup images rotate automatically; select an image to continue manually, or hover over it to pause. The group and user details shown are examples.

<div class="eh-enroll-sequence" markdown="1">
{::nomarkdown}
<span id="enroll-select-view" class="eh-enroll-target" tabindex="-1">Select group view</span>
<span id="enroll-environment-view" class="eh-enroll-target" tabindex="-1">Select environment view</span>
<span id="enroll-admins-view" class="eh-enroll-target" tabindex="-1">Select admins view</span>
<div class="eh-enroll-select">
  <a href="#enroll-environment-view" aria-label="Continue to environment selection"><img src="/assets/img/enrollhub365/how-enroll-select-example.png" alt="New enroll group wizard showing example Entra groups to select." class="eh-guide-image"></a>
  <p class="eh-enroll-caption">1 of 3: Search for and select an eligible Entra group.</p>
  <p class="eh-enroll-controls"><a href="#enroll-environment-view">Next: choose environment</a></p>
</div>
<div class="eh-enroll-environment">
  <a href="#enroll-admins-view" aria-label="Continue to administrator selection"><img src="/assets/img/enrollhub365/how-enroll-environment-example.png" alt="New enroll group wizard showing environment choices for an example group." class="eh-guide-image"></a>
  <p class="eh-enroll-caption">2 of 3: Select the environment types needed for the group. Available options depend on the deployment.</p>
  <p class="eh-enroll-controls"><a href="#enroll-select-view">Previous: select group</a> · <a href="#enroll-admins-view">Next: select admins</a></p>
</div>
<div class="eh-enroll-admins">
  <a href="#enroll-select-view" aria-label="Return to group selection"><img src="/assets/img/enrollhub365/how-enroll-admins-example.png" alt="New enroll group wizard showing two example users selected as group owners." class="eh-guide-image"></a>
  <p class="eh-enroll-caption">3 of 3: Select users in the wizard's Select Admins step. Selected users are added as group owners.</p>
  <p class="eh-enroll-controls"><a href="#enroll-environment-view">Previous: choose environment</a> · <a href="#enroll-select-view">Start over</a></p>
</div>
{:/nomarkdown}
</div>

</div>

<div class="eh-guide-step" markdown="1">

### 2. Design a workflow for the environment

In the **Workflow Designer**, create a workflow for each supported environment as needed. Combine reusable building blocks, such as approval, licence checks, group membership and notifications. Configure the generic nodes, their settings, timing and dependencies for the intended process.

<fieldset class="eh-workflow-switch" markdown="1">
<legend>Workflow views</legend>
{::nomarkdown}
<input type="radio" name="workflow-view" id="workflow-overview" checked>
<label for="workflow-overview">Workflow overview</label>
<input type="radio" name="workflow-view" id="workflow-blocks">
<label for="workflow-blocks">Building blocks</label>
{:/nomarkdown}

<div class="eh-workflow-views" markdown="1">

<div class="eh-workflow-overview" markdown="1">

![Workflow Designer overview showing connected approval, user, job profile, provisioning, check and notification steps.](/assets/img/enrollhub365/how-workflow-designer.png){: .normal .eh-guide-image }
_An example workflow. A notification or completed step does not verify the outcome in the target service._

</div>

<div class="eh-workflow-blocks" markdown="1">

![Workflow Designer menu showing reusable workflow building blocks.](/assets/img/enrollhub365/how-building-blocks.png){: .normal .eh-guide-image }
_Select and configure building blocks. Available steps depend on the implementation and configuration._

</div>
</div>
</fieldset>

</div>

<div class="eh-guide-step" markdown="1">

### 3. Prepare group settings

Use **Settings Sync** to identify workflow settings and assign the needed settings to one or more compatible enroll groups. Review the proposed assignments before applying them, then configure group-specific values, such as the person responsible for approvals.

Add job profiles when people in the same group need different configured options, such as a Cloud PC size or licence. Profile availability depends on the selected workflow and request card.

</div>

<div class="eh-guide-step" markdown="1">

### 4. Test and publish request cards

Test the workflow with the target group's settings, including approval and failure paths. After a successful test, create a **request card** for each group that needs it. Select the environment and a compatible workflow or, where configured, a job-profile workflow; add relevant job profiles.

![Request card settings showing environment type and workflow selection.](/assets/img/enrollhub365/how-card-settings.png){: .normal .eh-guide-image }
_Administrator: configure the request card for the intended environment and workflow._

</div>

<div class="eh-guide-step" markdown="1">

### 5. Reuse and maintain

For another enroll group, repeat the group setup, review its settings and assign a compatible reusable workflow through a request card. Workflow templates can be maintained centrally; check group-specific settings and retest affected scenarios after changes.

</div>

## Requestor journey

<div class="eh-guide-step" markdown="1">

### 6. Start and follow a request

In **RequestorEnroll365**, a requestor opens an available card, selects a group if prompted and starts a request. Depending on the card and group settings, they select a user and job profile, schedule access and supply any required details.

The images rotate automatically between the request cards and the request form; select an image to switch manually, or hover over it to pause.

<div class="eh-requestor-switch" markdown="1">
{::nomarkdown}
<span id="requestor-cards-view" class="eh-requestor-target" tabindex="-1">Request cards view</span>
<span id="requestor-form-view" class="eh-requestor-target" tabindex="-1">Request form view</span>
<div class="eh-requestor-cards">
  <a href="#requestor-form-view" aria-label="Show the new request form"><img src="/assets/img/enrollhub365/how-request-cards-examples.png" alt="Available request cards for example groups, each with a Start Request button." class="eh-guide-image"></a>
  <p class="eh-requestor-caption">Showing request cards. Select the image to view the request form. Group names and card details are illustrative examples.</p>
</div>
<div class="eh-requestor-form">
  <a href="#requestor-cards-view" aria-label="Return to available request cards"><img src="/assets/img/enrollhub365/how-new-request-example.png" alt="New request form showing an example group, user search, job profiles, scheduling, notes and requestor." class="eh-guide-image"></a>
  <p class="eh-requestor-caption">Showing the request form. Select the image to return to request cards. Names, groups and profiles are illustrative examples.</p>
</div>
{:/nomarkdown}
</div>

Requestors can follow their requests; administrators can inspect the workflow's progress, errors and notifications. A completed workflow is not proof of licence assignment or workplace readiness: **verify the actual outcome in the target service**.

</div>

> Review permissions, licensing, security and operations before production. Capabilities and outcomes depend on the deployed version and tenant configuration.
{: .prompt-warning }

[Explore the Project]({{ '/Project/' | relative_url }}) · [View architecture]({{ '/architecture/' | relative_url }})

</div>

<script defer src="{{ '/assets/js/how-it-works.js' | relative_url }}"></script>
