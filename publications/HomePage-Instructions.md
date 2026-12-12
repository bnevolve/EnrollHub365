# EnrollHub365 – Home Page Build Instructions

> **Audience of this document:** an implementation agent that will add the first page (`index.md` / home) to the EnrollHub365 GitHub Pages site built with **Jekyll + Chirpy theme**.
> **Audience of the page:** HR and other (business) managers, Functional managers of ICT departments, and Infrastructure Service Providers (ISPs / MSPs).
> **Tone:** professional, confident, benefit-led, plain language. Technical depth is kept for the architecture section and for links to deeper pages.

---

## 1. Goal and success criteria

The home page must, within ~60 seconds of reading, let a manager answer:

1. What is EnrollHub365 and which problem does it solve?
2. What is in it for **me** (HR / business manager, ICT functional manager, service provider)?
3. Who does what (personas) and how does a request flow end-to-end?
4. How is it built (architecture, security) and does it fit my Microsoft environment?

Success = a single, scannable, visual page with a clear call to action, no unsupported claims (see section 9).

---

## 2. Source material (use only this, do not invent)

Repository root: `EnrollHub365` (paths below are relative to it).

| Asset | Path | Use |
|---|---|---|
| Logo | `Logos/EnrollHub365.png` (alt: `Logos/Designer (26).png`, `(27).png`) | Site avatar/header, hero |
| Marketing images | `Marketing/Designer (15).png`, `(18)`, `(22)`, `(24)`, `(25)` | Hero / section banners (review each, pick best fit) |
| Intro video | `Marketing/Videos/EnrollHub365Introduction.mp4` | Embedded product walkthrough (see 6.9) |
| Requestor screenshots | `pageimages/requestor/*.png' | Persona: Requestor |
| Admin screenshots | `pageimages/Admin/*.png` | Persona: Administrator |
| Decks | `publications/EnrollHub365Introduction.pptx` / `.pdf`, `publications/EnrollHub365IntroAdmins.pptx`, root `EnrollHub365_Introduction.pdf`, `EnrollHub365_solution_Intro.pdf` | Download links |
| README | `README.md` | Product definition |

Product definition (from README): *EnrollHub365 is a cloud-native self-service enrollment management solution built entirely on Microsoft Azure and Microsoft 365. It automates and governs the lifecycle of user access to Windows 365 Cloud PCs or Azure Virtual Desktop – from enrollment request through scheduled activation to controlled revocation – structured, auditable and secure. It fits within Microsoft Entra ID, Intune and Azure, with no third-party infrastructure.*

---

## 3. Jekyll / Chirpy technical setup

1. **Front matter** of `index.md` (home):
   ```yaml
   ---
   layout: home        # or "page" if a fully custom landing is preferred
   title: EnrollHub365
   description: Self-service Cloud PC enrollment for the enterprise – without extra workload for ICT.
   permalink: /
   image:
     path: /assets/img/enrollhub365/hero.png
     alt: EnrollHub365 – Cloud PCs for everyone, without extra ICT workload
   ---
   ```
   - Chirpy's `layout: home` lists posts. For a landing page prefer `layout: page` with `permalink: /` and hide the post list, **or** keep `home` and put the content in `_tabs/about.md`. Choose `page` + `permalink: /` unless the site owner objects.
   - Set `toc: false` for the landing page; set `comments: false`.
2. **Assets**: copy (do not hot-link) the images used into `assets/img/enrollhub365/`. Use lowercase, hyphenated file names (e.g. `Designer (15).png` → `hero.png`). Compress screenshots (≤ 300 KB each) and add `alt` text and captions.
3. **Chirpy image syntax**: `![Alt](/assets/img/enrollhub365/x.png){: w="700" h="400" .shadow }` and caption line `_Caption text_` directly below. Use `.normal`, `.left`, `.right` for placement.
4. **Prompts/callouts**: `> text` followed by `{: .prompt-tip }`, `.prompt-info`, `.prompt-warning` for benefit and caveat boxes.
5. **Layout in Markdown**: use HTML + small CSS in `assets/css/custom` (via `_sass/custom` or `assets/css/jekyll-theme-chirpy.scss` override) for the card grids (persona cards, benefit cards). Keep a Markdown table fallback so the page still reads without CSS.
6. **Diagrams**: enable Mermaid in front matter (`mermaid: true`) for the flow and architecture diagrams in 6.6/6.7, **or** export them as PNG/SVG and embed (preferred if Mermaid renders poorly in the theme).
7. **Video**: use a `<video controls poster="...">` tag pointing to the mp4 in `assets/video/` (check file size; if > 50 MB, host on YouTube/Stream and embed with `{% include embed/youtube.html id='…' %}`).
8. **Navigation/CTA**: add `_tabs` entries later (Requestor, Administrator, Architecture, Downloads). On the home page, link to them with `{{ '/slug/' | relative_url }}`; if pages do not exist yet, link to the deck downloads only.
9. All links must use `relative_url`; set `lang`, and verify with `bundle exec jekyll serve` that there are no broken links or oversized images.

---

## 4. Visual design guidelines (marketing)

- **Look & feel:** clean, light, Microsoft-ecosystem adjacent; generous white space; one accent colour taken from the logo; consistent rounded cards with soft shadow.
- **Visual rhythm:** every screen-height section = 1 headline + 1–3 short sentences + **1 visual** (icon row, diagram, screenshot, or card grid). No wall of text (max ~60 words per block).
- **Icons:** use Font Awesome (already in Chirpy) – e.g. `fa-user-tie` (HR/managers), `fa-server` (ICT), `fa-building` (ISP), `fa-bolt`, `fa-shield-halved`, `fa-diagram-project`, `fa-cloud`.
- **Screenshots:** frame in a browser-style `.shadow` image, add 1-line caption stating what the viewer sees and the persona it belongs to.
- **Headlines:** benefit-first ("Give every employee a Cloud PC – without adding to ICT's to-do list"), not feature-first.
- **Accessibility:** alt text on all images, contrast ≥ 4.5:1, don't rely on colour alone, video with captions or a text summary.
- **Calls to action (max 2 types):** primary "Request a demo / Start a pilot" (mailto or contact link supplied by the site owner – **ask for it, do not invent**), secondary "Download the introduction deck".

---

## 5. Page structure (in order)

| # | Section | Visual | Key persona |
|---|---|---|---|
| 1 | Hero | Logo + marketing image + 2 CTAs | all |
| 2 | The idea – how it was born | Before/after or "bridge" graphic | managers |
| 3 | The problem today | 4 icon cards | HR, ICT managers |
| 4 | What is EnrollHub365 | 3 pillars: Automate / Orchestrate / Standardize | all |
| 5 | How it works (request → outcome) | 5-step flow diagram | all |
| 6 | Personas & their components | 3 persona cards + 2 app screenshots | all |
| 7 | Benefits per stakeholder | 4–5 benefit cards | all |
| 8 | Architecture | Layered diagram + component table | ICT managers, ISPs |
| 9 | Security & governance | icon list | ICT managers |
| 10 | Why it benefits Infrastructure Service Providers | 6 benefit cards + "multi-customer" diagram | ISPs |
| 11 | See it in action | Video + screenshot gallery | all |
| 12 | Honest scope / pilot approach | callout + 3 next steps | managers |
| 13 | Resources & CTA | download links, contact | all |

---

## 6. Content (copy-ready; the agent may polish wording but must keep meaning)

### 6.1 Hero
- **Headline:** *Cloud PCs for everyone who needs one – without more work for ICT.*
- **Sub-headline:** EnrollHub365 turns Windows 365 Cloud PC and Azure Virtual Desktop enrollment into a governed, self-service process built on the Microsoft platform you already own.
- **CTAs:** `Request more information` · `Download the introduction (PDF)`
- **Trust line:** *Powered by Microsoft Azure, Microsoft Entra ID, Intune & Microsoft 365 – no third-party infrastructure.*

### 6.2 How the idea was born
Narrative (keep first-person-plural, short paragraphs):

> Cloud PCs are one of the most flexible ways to give people a secure workplace – for permanent staff, for temporary employees, contractors and project teams. But organisations hesitate to roll them out widely for one reason: **every extra Cloud PC means extra manual work for the ICT department** – checking licences, adding people to groups, waiting for approvals, following up on tickets and e-mails.
>
> EnrollHub365 was born from a simple question: *what if the people who actually know who needs a workplace – HR and the business managers – could request, schedule and track it themselves, while the ICT department keeps full control over the rules?*
>
> The answer is a self-service request experience for the business, backed by an automation engine that does the repetitive ICT work and leaves a complete audit trail. Cloud PCs reach the end user faster, and ICT's workload does not grow with them.

Visual: a two-sided "bridge": **Business (HR & managers)** ⇄ **EnrollHub365** ⇄ **ICT (rules, approvals, governance)**.

### 6.3 The problem today (4 cards)
1. **Scattered requests** – e-mail, spreadsheets, paper forms and tickets.
2. **Slow provisioning** – days or weeks for accounts, licences and access.
3. **No single source of truth** – limited visibility for HR, managers and ICT.
4. **Compliance risk** – inconsistent steps, missed approvals, poor first-day experience.

### 6.4 What is EnrollHub365
Three pillars:
- **Automate** – provisioning, licensing and access set-up.
- **Orchestrate** – end-to-end workflows across departments, approvals and Azure resources.
- **Standardize** – the same governed process for every employee, group or department.

Supporting sentence: *Covers the lifecycle from enrollment request, through scheduled activation, to controlled revocation – structured, auditable and secure.*

### 6.5 Key capabilities (compact icon grid, optional)
Automated provisioning · Reusable lifecycle workflows · Real-time request dashboard · Audit trail & governance · Self-service portal · Cloud-native (no on-premises infrastructure).

### 6.6 How it works – from request to outcome
Flow (5 steps; mermaid or PNG):

```mermaid
flowchart LR
  A[Request<br/>Manager/HR picks a request card] --> B[Resolve<br/>Workflow + group settings]
  B --> C[Run<br/>Scheduled steps, approval, licenses, groups, integrations]
  C --> D[Monitor<br/>Status, notifications, audit trail]
  D --> E[Verify<br/>Outcome confirmed in the target service]
```

Add a 3-line "Before vs After" box:
- **Before:** HR e-mails IT → manual account creation over days → separate licence ticket → incomplete access, follow-up escalations.
- **After:** HR submits a self-service request → accounts, licences and access are handled by the workflow → stakeholders notified → complete audit trail.
- *Illustrative example – actual time savings depend on configuration and must be measured in a pilot.*

### 6.7 Personas and their main components
Three persona cards (icon, role, "what I do", component, 3 bullets, screenshot):

| Persona | Component | What they do | Highlights |
|---|---|---|---|
| **HR & business/team managers** (Requestor) | **RequestorEnroll365** – self-service portal | Submit and follow enrollment requests via request cards; pick user or add a guest, set a start date | Dashboard · New Request guided form · My Requests · Scheduler calendar · My Groups · Notifications |
| **ICT administrators / functional managers** (Administrator) | **AdminEnroll365** – control centre | Configure enroll groups, request cards, reusable workflows, approvals, notifications and integrations; monitor all requests | Dashboard · Requests · Workflow designer · Group & Global settings · Scheduler · Activity log (audit) |
| **The platform itself** (System) | **Deploy365** – Azure Function App | Executes requests, enforces approvals and timeouts, schedules deployments, sends notifications, writes the audit trail, talks to Microsoft Graph | Runs on demand in your Azure subscription; only the Function App (not users) calls Graph |

Screenshots: Requestor – use two images from `pageimages/requestor/` (dashboard + new request wizard); Administrator – two from `pageimages/Admin/` (dashboard/requests + workflow designer). Open the images first and select the clearest ones; caption each.

Also add one sentence: *Approvers* receive secure, one-time approval links – they need no training.

### 6.8 Benefits per stakeholder
Five cards:

- **HR & business managers** – request a Cloud PC in minutes, schedule it for a start date, follow progress themselves, fewer follow-up e-mails, new hires ready on Day 1.
- **ICT functional managers** – workload does not scale with the number of Cloud PCs; fewer tickets; standardised, reusable workflows; approvals and rules stay under ICT control; real-time overview of all requests.
- **ICT administrators** – design a workflow once and reuse it for many groups with group-specific settings; automatic licence check and assignment; Azure/ARM, Logic App, pipeline and API extensions.
- **Management / Compliance & Finance** – full audit trail, policy enforcement, effective use of licences, visibility into who has what and until when (controlled revocation).
- **End users** – a ready workplace from Day 1, a consistent experience, notifications at each step.

Closing strip ("Why EnrollHub365"): Native Microsoft 365 · Zero-touch automation · Enterprise-grade security inherited from Microsoft · Fast deployment with minimal change management · End-to-end lifecycle coverage · Lower total cost (no separate workflow tooling).
> {: .prompt-info } Savings and speed-ups are potential benefits; validate them in a pilot with your own numbers.

### 6.9 Architecture
Heading: **Three connected parts, one secure engine – all inside your Microsoft ecosystem.**

Diagram (mermaid or designed PNG; the designed version is preferred):

```mermaid
flowchart TB
  subgraph Users
    R[HR & Managers]:::p
    A[ICT Admins]:::p
    AP[Approvers]:::p
  end
  R --> REQ[RequestorEnroll365<br/>Self-service portal]
  A --> ADM[AdminEnroll365<br/>Administration portal]
  AP -->|one-time token link| FN
  REQ --> FN[Deploy365<br/>Azure Function App<br/>automation engine]
  ADM --> FN
  FN --> DB[(Azure storage<br/>requests, settings, audit)]
  FN --> GR[Microsoft Graph<br/>Entra ID · Intune · licences]
  FN --> AZ[Azure resources<br/>Windows 365 · AVD · ARM · Logic Apps · pipelines]
  FN --> NT[Notifications<br/>in-app · e-mail]
  KV[Azure Key Vault] -.secrets.-> FN
  ID[Microsoft Entra ID<br/>SSO · MFA · RBAC] -.auth.-> REQ
  ID -.auth.-> ADM
```

Component table (reuse deck "Component Summary"):

| Component | Name | Audience | Purpose |
|---|---|---|---|
| Web app 1 | RequestorEnroll365 | Managers, HR | Submit and track requests |
| Web app 2 | AdminEnroll365 | ICT admins | Configure, manage, monitor |
| Backend | Deploy365 (Azure Functions) | System | Process requests, automate, store data |
| Identity | Microsoft Entra ID | All users | Authentication, SSO, RBAC |
| Secrets | Azure Key Vault | System only | Secure credential storage |
| Directory | Microsoft Graph | System only | Read/write users, groups, licences |

**Workflow building blocks** (one line each, small icon row): Start/RequestCompleted · Approval · CheckLicense · JobProfile (licences via Graph) · Group Members (Entra / AVD) · Guest user · Condition / nested workflow · Automation / External API · Notification · Windows 365 provisioning check.

**Extend into Azure:** Azure deployment (ARM/Bicep-compiled), Automation runbook / Logic App, Azure DevOps / GitHub Actions pipelines, external HTTP API.

**Reusable workflows idea (small graphic):** *one shared workflow* + *group-specific settings* (e.g. Sales and Engineering groups use the same workflow with their own profile, approval and target group).

### 6.10 Security & governance (icon list)
- Identity through Microsoft Entra ID, SSO and MFA.
- Role-based access control per enroll group.
- Cryptographic one-time approval tokens.
- Secrets in Azure Key Vault.
- Complete, timestamped audit trail.
- Data stays in your Azure region; runs on demand in your Azure subscription.
> {: .prompt-warning } A security and operational review is required before production use; the solution does not replace your own assessment.

### 6.11 Why it benefits Infrastructure Service Providers (ISPs / MSPs)
Intro: *If you run Microsoft workplaces for customers, EnrollHub365 lets you offer Cloud PCs as a scalable, self-service service – without growing the service desk with every customer.* (Position as potential; the solution is deployed per customer subscription.)

Six benefit cards:
1. **Scale without linear headcount** – customer HR/managers submit requests themselves; engineers handle exceptions, not routine.
2. **Repeatable service catalogue** – design a workflow once and reuse it for many customers/groups with their own settings (request cards = service items).
3. **Faster onboarding, faster revenue** – shorter lead time from request to ready Cloud PC; scheduled activation and controlled revocation support usage-based models.
4. **Governance you can prove** – audit trail, approvals and RBAC support SLAs, compliance reporting and customer audits.
5. **Native Microsoft stack, no extra platform to host** – runs in the customer's (or provider-managed) Azure subscription; no third-party infrastructure to license or secure.
6. **Extensible** – plug in your own Logic Apps, runbooks, pipelines and APIs (e.g. ticketing, billing, CMDB) as workflow steps.

Optional visual: one provider hub → several customer tenants, each with its own groups/settings. Keep it conceptual; label *"Conceptual view – verify in the target tenant"*.

### 6.12 See it in action
- Embed `EnrollHub365Introduction.mp4` (section 3, item 7).
- Gallery (2×2): requestor dashboard, new request wizard, admin requests overview, workflow designer. Each with caption and persona label.

### 6.13 Honest scope & next steps
Callout: *EnrollHub365 coordinates the process; the real outcome (licence assigned, Cloud PC/AVD ready) is verified in the target Microsoft service. Start with a controlled pilot.*

Three steps (numbered cards):
1. **Live demo** – see it with your own use case.
2. **Pilot** – one low-risk scenario, two test groups, named owners; test success, rejection, missing licences, external failure, timeout; verify real Graph/Azure results.
3. **Adoption** – roll out across departments (or customers) with training and support.

### 6.14 Resources & CTA footer
- Download: *EnrollHub365 Stakeholder Introduction* (`EnrollHub365Introduction.pdf`), *Administrator Introduction* (`EnrollHub365IntroAdmins.pptx`).
- CTA button: *Request a demo* → contact target to be provided by the site owner.

---

## 7. Suggested page skeleton (for the agent)

```markdown
---
layout: page
title: EnrollHub365
permalink: /
toc: false
comments: false
image: { path: /assets/img/enrollhub365/hero.png, alt: EnrollHub365 }
mermaid: true
---

<!-- 1 HERO -->
<!-- 2 THE IDEA -->
<!-- 3 THE PROBLEM -->
<!-- 4 WHAT IS ENROLLHUB365 -->
<!-- 5 HOW IT WORKS -->
<!-- 6 PERSONAS & COMPONENTS -->
<!-- 7 BENEFITS -->
<!-- 8 ARCHITECTURE -->
<!-- 9 SECURITY -->
<!-- 10 FOR INFRASTRUCTURE SERVICE PROVIDERS -->
<!-- 11 SEE IT IN ACTION -->
<!-- 12 RESOURCES -->
```
Wrap each card grid in `<div class="eh-cards"> <div class="eh-card">…</div> </div>` and style via the custom SCSS (responsive: 3 columns ≥ 992 px, 1 column on mobile).

---

## 8. Acceptance checklist
- [ ] All 12 sections present, in order, with at least one visual each.
- [ ] Idea/origin story, stakeholder benefits, personas + components, architecture and ISP section included.
- [ ] Images copied into `assets/img/enrollhub365/`, optimised, with alt text and captions.
- [ ] Diagrams render (mermaid or PNG) on desktop and mobile.
- [ ] Site builds with `bundle exec jekyll build` without warnings; links work with the project `baseurl`.
- [ ] Lighthouse accessibility ≥ 90.
- [ ] No claims beyond section 9.

## 9. Content guardrails (from the source decks)
- Do **not** promise measured time or cost savings; phrase as "potential" / "illustrative" and recommend a pilot.
- Do not state that the solution is a turnkey deployment, a security assessment, or independently certified.
- Teams and Push notification channels are **not** fully implemented – mention only in-app and e-mail (e-mail requires Azure Communication Services to be configured). Teams is a placeholder.
- A workflow "completed" status does not prove a Cloud PC / AVD is ready; always say outcomes are verified in the target service.
- An Enroll Group is an app configuration context, not automatically an Entra group.
- Windows 365 needs valid licensing and Microsoft-side policies; a licence alone does not create an AVD deployment.
- ISP positioning is a conceptual benefit; do not name customers, prices or SLAs.
- Contact details, demo URL, brand colour hex and any pricing must be **provided by the site owner** – leave clearly marked placeholders (`TODO:`) rather than inventing them.
