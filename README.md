**EnrollHub365**  is a  is a cloud-native self-service enrollment management solution built entirely on the **Microsoft Azure** and **Microsoft 365** platform. It automates and governs the lifecycle of user access to **Windows 365 Cloud PCs**  or **Azure Virtual Desktops**— from initial enrollment requests through scheduled activation and controlled revocation — all in a structured, auditable, and secure manner.

Designed for organizations that rely on Microsoft's modern workplace infrastructure, EnrollHub365 fits seamlessly within your existing **Microsoft Entra ID (Azure AD)**, **Microsoft Intune**, and **Azure** environment, requiring no third-party infrastructure.

## Website maintenance

The public site uses Jekyll and the Chirpy theme. Install Ruby and Bundler, then run `bundle install` and `bundle exec jekyll serve`. For a project site, set `url` and `baseurl` in `_config.yml` to the actual GitHub Pages origin and repository path before deployment; all site links use `relative_url`. No deployment is configured by this change.

The landing page is `index.md`; published navigation pages live in `_tabs`. Give each tab a `description` for the search index. Add developer documentation, news or blog posts only when real content is ready, using stable descriptive paths and baseurl-aware links. Keep the landing page to at most 400 rendered words excluding navigation and footer.

The Project page uses `/Project/`; `product-redirect.html` keeps existing `/product/` links working with a client-side redirect on the static site.

`_includes/head.html` is based on Chirpy 7.6.0 and permits mobile zoom. Review it against the theme when upgrading Chirpy; its licence is in `_includes/CHIRPY-LICENSE`.

`_layouts/page.html` is also based on Chirpy 7.6.0 and supports `hide_title` for pages with their own heading. Review it when upgrading the theme.

The cloud, workflow and architecture illustrations in `assets/img/enrollhub365/` are reused from `publications/EnrollHub365Introduction.pptx`. The architecture overview SVG uses the architecture illustration as its header; the page displays a PNG rendered from that SVG and provides a text equivalent. Regenerate the PNG after editing the SVG. These are conceptual, not depictions of a deployed environment.

The administrator infographic is cropped from `Marketing/Designer (25).png` to remove its unconfirmed contact line. It is an illustrative marketing overview, not an implementation diagram.

The product infographic is the complete `Marketing/Designer (18).png`; its platform, feature and benefit claims require verification.

The Project page's `workflow-overview.png` is the supplied five-step conceptual workflow illustration.

The How it Works page uses supplied screenshots, including crops and neutral example text in the enrollment and requestor images. Recheck privacy and displayed capabilities before replacing them.

**TODO:** Obtain and verify a repository-owner email address. The request form currently opens an unaddressed draft in the visitor's email client; the visitor must add a recipient and send it. GitHub Pages does not deliver or store the form submission. Do not add a recipient until it has been confirmed.
