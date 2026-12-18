---
title: Architecture
description: Microsoft Entra ID, Azure Functions, Microsoft Graph, security and integrations.
icon: fas fa-diagram-project
order: 2
permalink: /architecture/
hero_image: /assets/img/enrollhub365/architecture-illustration.jpg
---

## Three connected parts

RequestorEnroll365 and AdminEnroll365 provide the request and administration experiences. Deploy365 runs as an Azure Function App and coordinates configured steps and integrations. Microsoft Graph is called by the Function App rather than individual users.

Requests move from the requestor portal to configured workflows in Deploy365. Administrators configure and monitor those workflows, while Deploy365 connects to storage, Microsoft Graph and other configured services. Approvals and notifications can be part of the process; verify the result in the target service.

### Core application technology

- **RequestorEnroll365:** C# / .NET 8 Blazor WebAssembly browser app for submitting and tracking requests.
- **AdminEnroll365:** C# / .NET 8 Blazor WebAssembly browser app for configuring and monitoring workflows and requests.
- **Deploy365:** C# / .NET 8 Azure Functions v4 isolated-worker app for running configured steps and coordinating integrations.

These types reflect the reviewed source snapshot, not a guarantee of any particular deployment. The project files for [RequestorEnroll365](https://github.com/bnevolve/Deploy365/blob/f5ed4c6ec38f6dfa023a80c2f77e4b46d7c628ca/RequestorEnroll365/RequestorEnroll365.csproj), [AdminEnroll365](https://github.com/bnevolve/Deploy365/blob/f5ed4c6ec38f6dfa023a80c2f77e4b46d7c628ca/AdminEnroll365/AdminEnroll365.csproj), and [Deploy365](https://github.com/bnevolve/Deploy365/blob/f5ed4c6ec38f6dfa023a80c2f77e4b46d7c628ca/Deploy365.csproj) require access to the private repository.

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

## Administrator infographic

The following marketing illustration summarises the three applications, the request-to-verification journey and reusable workflow building blocks. It is an illustrative overview, not an implementation diagram or a production-readiness guarantee.

[Open the full-size administrator infographic]({{ '/assets/img/enrollhub365/administrator-overview.png' | relative_url }})

![Illustrative administrator overview of the three applications, request journey, reusable workflows and outcome verification.](/assets/img/enrollhub365/administrator-overview.png){: .normal }

The illustration shows a shared workflow linked to request cards or job profiles, with group-specific settings and compatible operations. An enroll group is an application configuration context, not automatically a Microsoft Entra group; verify any mapping in the target tenant. Provisioning depends on configuration, permissions and licensing.

## Security and operations

The design uses Microsoft Entra ID, role-based access per enroll group, one-time approval tokens, Azure Key Vault and timestamped audit records. In-app notifications are available; email requires Azure Communication Services to be configured. Teams and push notifications are not fully implemented.

The solution runs on demand in an Azure subscription. Complete a security and operational review before production; these controls do not replace your organisation's assessment.

## Verify the real outcome

An application workflow marked completed is not proof of Cloud PC or Azure Virtual Desktop readiness. Verify actual results in the target service. Licensing, tenant configuration and Microsoft-side policies affect the outcome.
