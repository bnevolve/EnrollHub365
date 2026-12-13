---
title: Product
description: RequestorEnroll365, AdminEnroll365, Deploy365, workflows and pilot guidance.
icon: fas fa-layer-group
order: 1
permalink: /product/
---

EnrollHub365 coordinates enrollment and access lifecycle workflows for Windows 365 Cloud PCs and Azure Virtual Desktop. It brings a request experience for business teams together with configurable controls for ICT.

<div class="eh-illustration" markdown="1">

![Conceptual illustration of connected workflow steps](/assets/img/enrollhub365/workflow-illustration.jpg){: .normal .eh-presentation-visual }
_Conceptual workflow illustration from the stakeholder introduction._

</div>

## People and components

| Who | Component | What they do |
| --- | --- | --- |
| HR and business managers | RequestorEnroll365 | Submit and track requests, select users or guests, and schedule access. |
| ICT administrators | AdminEnroll365 | Configure request cards, enroll groups, workflows, approvals and integrations; monitor requests. |
| System | Deploy365 | An Azure Functions engine executes configured steps, schedules work, sends notifications and records activity. |

Approvers receive one-time approval links. An enroll group is an application configuration context; it is not automatically a Microsoft Entra group.

## The journey

1. **Request:** a manager or HR user selects a configured request card and supplies the required details.
2. **Resolve:** the system resolves the workflow and relevant group settings.
3. **Run:** scheduled steps can include approvals, licence checks, group membership and integrations.
4. **Monitor:** stakeholders review request status and notifications; administrators can inspect activity.
5. **Verify:** confirm the actual licence assignment and workplace readiness in the target Microsoft service.

Workflow completion alone does not establish that a Cloud PC or Azure Virtual Desktop is ready. Windows 365 requires appropriate licensing and Microsoft-side policies; a licence alone does not create an Azure Virtual Desktop deployment.

## Pilot before wider adoption

Start with a low-risk scenario, two test groups and named owners. Test successful requests, rejection, missing licences, external failures and timeouts. Verify the actual results in Microsoft Graph and Azure, and measure any time or cost savings in your own environment.

Explore the [architecture]({{ '/architecture/' | relative_url }}) or [download the introductions]({{ '/downloads/' | relative_url }}).
