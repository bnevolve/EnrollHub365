---
title: Architecture
description: Microsoft Entra ID, Azure Functions, Microsoft Graph, security and integrations.
icon: fas fa-diagram-project
order: 2
permalink: /architecture/
---

## Three connected parts

RequestorEnroll365 and AdminEnroll365 provide the request and administration experiences. Deploy365 runs as an Azure Function App and coordinates configured steps and integrations. Microsoft Graph is called by the Function App rather than individual users.

### Architecture overview

The overview uses the project presentation's cloud illustration as a visual base. It is conceptual; validate the configuration and access in your target tenant. On smaller screens, scroll horizontally or open the full-size diagram.

[Open the full-size architecture diagram]({{ '/assets/img/enrollhub365/architecture-overview.svg' | relative_url }})

<div class="eh-diagram-frame" role="region" aria-label="Architecture overview; scroll horizontally to explore" tabindex="0" markdown="1">

![Conceptual architecture overview; all components and connections are described in the text immediately below.](/assets/img/enrollhub365/architecture-overview.png){: .normal .eh-architecture-diagram }

</div>

**Connections in the overview**

- HR and managers use **RequestorEnroll365**; ICT administrators use **AdminEnroll365**.
- Microsoft Entra ID authenticates both portals, using SSO, MFA and role-based access as configured.
- Both portals connect to **Deploy365**, the Azure Function App. Approvers connect to it through one-time approval links.
- **Azure Key Vault** supplies secrets to Deploy365.
- Deploy365 connects to **Azure storage** for requests, settings and audit records; **Microsoft Graph** for Entra ID, Intune and licences; and configured **Azure resources and integrations**, including Windows 365, Azure Virtual Desktop, ARM, Logic Apps and pipelines.
- Deploy365 sends **in-app and email notifications**. Email requires Azure Communication Services to be configured.

| Component | Role |
| --- | --- |
| RequestorEnroll365 | Submit and track requests. |
| AdminEnroll365 | Configure and monitor workflows and requests. |
| Deploy365 | Execute requests and coordinate automation, storage and integrations. |
| Microsoft Entra ID | Authentication, single sign-on and role-based access. |
| Azure Key Vault | Store secrets used by the system. |
| Microsoft Graph | Interact with configured users, groups and licences. |

Workflows can use approval, licence check, group membership, guest user, condition, nested workflow, notification and provisioning-check steps. Configured integrations can include Azure deployments, runbooks, Logic Apps, pipelines and external HTTP APIs.

A shared workflow can be reused with group-specific settings. For a service provider, separate deployments in customer subscriptions are a conceptual approach to repeatable service; validate each target environment.

## Security and operations

The design uses Microsoft Entra ID, role-based access per enroll group, one-time approval tokens, Azure Key Vault and timestamped audit records. In-app notifications are available; email requires Azure Communication Services to be configured. Teams and push notifications are not fully implemented.

The solution runs on demand in an Azure subscription. Complete a security and operational review before production; these controls do not replace your organisation's assessment.

## Verify the real outcome

An application workflow marked completed is not proof of Cloud PC or Azure Virtual Desktop readiness. Verify actual results in the target service. Licensing, tenant configuration and Microsoft-side policies affect the outcome.
