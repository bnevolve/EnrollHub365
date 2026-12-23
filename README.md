**EnrollHub365**  is a  is a cloud-native self-service enrollment management solution built entirely on the **Microsoft Azure** and **Microsoft 365** platform. It automates and governs the lifecycle of user access to **Windows 365 Cloud PCs**  or **Azure Virtual Desktops**— from initial enrollment requests through scheduled activation and controlled revocation — all in a structured, auditable, and secure manner.

Designed for organizations that rely on Microsoft's modern workplace infrastructure, EnrollHub365 fits seamlessly within your existing **Microsoft Entra ID (Azure AD)**, **Microsoft Intune**, and **Azure** environment, requiring no third-party infrastructure.

## Website maintenance

The public site uses Jekyll and the Chirpy theme. Install Ruby and Bundler, then run `bundle install` and `bundle exec jekyll serve`. Site links use `relative_url`; the GitHub Pages workflow obtains the deployed origin and base path from the Pages configuration. The workflow at `.github/workflows/pages.yml` builds and deploys `main`, but GitHub Pages remains disabled until a repository owner enables its Actions source in Settings.

The landing page is `index.md`; published navigation pages live in `_tabs`. Give each tab a `description` for the search index. Add developer documentation, news or blog posts only when real content is ready, using stable descriptive paths and baseurl-aware links. Keep the landing page to at most 400 rendered words excluding navigation and footer.

### Microsoft Forms request pages

The Request more info page links to two separate pages, **Request for information** and **Participating for test and/or pilot**. Their Microsoft Forms URLs are configured in `_data/request_forms.yml` as `form_1` and `form_2`.

1. In Microsoft Forms, open each form and select **Collect responses**. Choose the intended audience; **Anyone can respond** allows external responses if permitted by your organization's settings. Restricted organization-only forms require eligible users to sign in. Consult [Microsoft's sharing instructions](https://support.microsoft.com/en-us/forms/send-a-form-and-collect-responses).
2. Select **Embed**, copy its code and take only the iframe `src` URL for `embed_url`. Also copy the unshortened response link for `share_url`. Do not paste the iframe HTML. Avoid a shortened link if its host is not supported.
3. Put the two approved URLs in the corresponding `form_1` or `form_2` entry in `_data/request_forms.yml`, enclosed in YAML quotes. The site accepts HTTPS links on `forms.cloud.microsoft` or `forms.office.com` only; other hosts, credentials, nonstandard ports, whitespace, and invalid URLs are rejected. Set both URLs so visitors can open the form directly if an embedded form is blocked. With JavaScript disabled, neither the embed nor direct link is displayed.
4. Review the form questions, access settings, and published content with the form owner. This is a public GitHub Pages site: configuration and links are visible to everyone and must contain no secrets, tokens intended to be private, or personal data. Anyone with an eligible link may forward it; Forms access settings govern who can respond. Responses go to Microsoft Forms, not this website. Follow your organization's privacy, consent, retention, and data-handling requirements.
5. Build locally with both project and root base URLs using the commands below, then test each form in a browser with representative internal and external accounts, including the direct link. Browser privacy settings, sign-in or organizational policies can block embedding. Review the website changes in a PR; when authorized, merge to `main` to trigger the existing GitHub Pages workflow. Confirm the deployment and links after publication.

```powershell
node --test test/microsoft_form_test.cjs
bundle exec jekyll build --baseurl /EnrollHub365 --destination "$env:TEMP\enrollhub365-project"
bundle exec jekyll build --baseurl= --destination "$env:TEMP\enrollhub365-root"
```

Do not add private form-management or edit links. If a form link requires a different Microsoft host, verify the host and update the allowlist and tests before publishing.

### GitHub community discussion

The Request more info page embeds [Giscus](https://giscus.app/) for one shared public discussion in the repository's existing **General** category. The fixed term `EnrollHub365 website discussion` keeps the mapping stable across local and deployed base URLs. If no matching discussion exists, Giscus creates one when the first visitor comments or reacts. The embed is not a list of discussions; GitHub links on the page allow visitors to browse or start separate topics.

The repository is public and Discussions is enabled. The [Giscus GitHub App](https://github.com/apps/giscus) must be installed with access to `bnevolve/EnrollHub365`. Visitors must sign in to GitHub and authorize Giscus to comment. Comments are public and must not contain personal or confidential information. Review the exact site changes before any authorized deployment; do not submit test comments unless the repository owner approves.

### API reference publishing

**Only the user-approved sanitized version may be published.** The supplied reference contains unverified security-sensitive material. Never add the raw reference to this repository, a public pull request, or a public preview. A public pull request and its history are public disclosures, even if it is never merged.

Maintain one authoritative API Markdown reference in the Deploy365 code repository and update it alongside endpoint changes. Obtain access to that repository through its owner using an appropriately scoped account; do not put credentials in the site, scripts or documentation. If access is unavailable, obtain an authorized local copy from a maintainer instead. Record the source commit or approved version and verify endpoint contracts, examples, links and security guidance with the responsible maintainers.

For **local review**, generate a Jekyll page outside this repository from the selected source. The generator removes security-specific authorization details and the source's original security findings, replaces them with a general review notice, and derives an endpoint index and detail entries from the endpoint tables. It does not preserve the source verbatim, fetch files, or publish content; it refuses to overwrite an existing output:

```powershell
bundle exec ruby scripts/generate-api-reference.rb --source "C:\secure-review\API-Reference.md" --output "C:\secure-review\api-reference-review.md"
```

Use an existing, access-controlled local directory for the output; the paths above are examples. Review the exact generated file, its source SHA-256, source revision, and the original side by side. Confirm that no security implementation detail or private data remains and that all index links resolve. Keep the file and any rendered preview local and access-controlled. Do not copy unapproved output into this website repository.

To build a local review site without adding the reference to this repository, use a **new** destination outside the repository:

```powershell
bundle exec ruby scripts/build-api-review.rb --page "C:\secure-review\api-reference-review.md" --destination "C:\secure-review\site" --baseurl /EnrollHub365
```

The destination contains the full sensitive reference, including its generated index and endpoint details. Restrict its file permissions and do not expose it on a network or use a public preview service. If a browser is used, prevent it from contacting external asset hosts while viewing the review. Delete the specific review artifacts when no longer needed, according to your organization's handling policy.

After explicit security and content approval, copy the approved generated page into a website branch as `developers/api.md` and add a baseurl-aware link to `/developers/api/` from `_tabs/developers.md`. Open a pull request and review its exact public diff and generated site, including the original caveats and any sensitive details. Rebuild with both the actual project `baseurl` and an empty base URL; check the table of contents, endpoint links, image links and navigation. If anything changes, regenerate from the single source and obtain renewed approval for the changed content before publication. Do not merge until the required reviewers approve.

For example, after approval, the generator and project and root builds can be checked locally with:

```powershell
bundle exec ruby test/api_reference_generator_test.rb
bundle exec jekyll build --baseurl /EnrollHub365 --destination "$env:TEMP\enrollhub365-project"
bundle exec jekyll build --baseurl= --destination "$env:TEMP\enrollhub365-root"
```

### Enable GitHub Pages deployment

The `bnevolve/EnrollHub365` repository currently has no Pages site configured. A repository owner should:

1. Review and merge the site and `.github/workflows/pages.yml` changes into `main`.
2. Open **Repository Settings → Pages → Build and deployment**, then set **Source** to **GitHub Actions**. Do not select **Deploy from a branch**; the workflow uploads the Jekyll build as a Pages artifact.
3. Check **Actions → Deploy Jekyll site to GitHub Pages**. On a successful run, use the site URL shown in the workflow summary and in **Settings → Pages**.

The workflow builds only on pushes to `main`. It writes the Pages action's actual origin and base path into a temporary Jekyll config for that run, so the project-site path is not hard-coded in repository configuration. Configure any required branch protection and `github-pages` environment reviewers before enabling deployment. The workflow file alone does not enable Pages or publish the site. See [GitHub Pages publishing guidance](https://docs.github.com/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).

The Project page uses `/Project/`; `product-redirect.html` keeps existing `/product/` links working with a client-side redirect on the static site.

`_includes/head.html` is based on Chirpy 7.6.0 and permits mobile zoom. Review it against the theme when upgrading Chirpy; its licence is in `_includes/CHIRPY-LICENSE`.

`_layouts/page.html` is also based on Chirpy 7.6.0 and supports `hide_title` for pages with their own heading. Review it when upgrading the theme.

The cloud, workflow and architecture illustrations in `assets/img/enrollhub365/` are reused from `publications/EnrollHub365Introduction.pptx`. The architecture overview SVG uses the architecture illustration as its header; the page displays a PNG rendered from that SVG and provides a text equivalent. Regenerate the PNG after editing the SVG. These are conceptual, not depictions of a deployed environment.

The administrator infographic is cropped from `Marketing/Designer (25).png` to remove its unconfirmed contact line. It is an illustrative marketing overview, not an implementation diagram.

The product infographic is the complete `Marketing/Designer (18).png`; its platform, feature and benefit claims require verification.

The Project page's `workflow-overview.png` is the supplied five-step conceptual workflow illustration.

The How it Works page uses supplied screenshots, including crops and neutral example text in the enrollment and requestor images. Recheck privacy and displayed capabilities before replacing them.
