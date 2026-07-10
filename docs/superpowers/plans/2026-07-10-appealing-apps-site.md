# Appealing Apps Site Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace placeholder GitHub Pages page with friendly, responsive Appealing Apps studio site featuring Rainy Skies, We Feast, and a Jekyll blog.

**Architecture:** Use GitHub Pages-compatible Jekyll layouts, includes, Sass, and front matter. Keep product content in a collection, use external app URLs, and render blog previews from normal Jekyll posts.

**Tech Stack:** Jekyll, Liquid, SCSS, HTML, GitHub Pages.

## Global Constraints

- Remain dependency-free and compatible with GitHub Pages.
- Use casual, friendly copy; navigation label is `Blog`.
- Link product cards to `https://rainyskies.app` and `https://wefeast.app`.

---

### Task 1: Add Jekyll content model and static-site checks

**Files:**
- Modify: `_config.yml`
- Create: `test/site-content.sh`

- [ ] **Step 1: Write failing checks**

```sh
#!/usr/bin/env sh
set -eu
test -f _layouts/default.html
test -f _includes/product-card.html
test -f _products/rainy-skies.md
test -f _products/we-feast.md
test -f _posts/2026-07-10-welcome-to-appealing-apps.md
rg -q 'collections:' _config.yml
rg -q 'Blog' _layouts/default.html
```

- [ ] **Step 2: Run check and verify failure**

Run: `sh test/site-content.sh`

Expected: FAIL because site structure is absent.

- [ ] **Step 3: Add configuration**

```yml
collections:
  products:
    output: false
```

- [ ] **Step 4: Re-run check later after templates exist**

Run: `sh test/site-content.sh`

Expected: PASS.

### Task 2: Build shared shell, home page, product cards, and blog content

**Files:**
- Create: `_layouts/default.html`
- Create: `_includes/product-card.html`
- Modify: `index.md`
- Create: `_products/rainy-skies.md`
- Create: `_products/we-feast.md`
- Create: `_posts/2026-07-10-welcome-to-appealing-apps.md`
- Create: `blog/index.html`

**Interfaces:**
- Consumes: `site.products`, `site.posts`, product front matter keys `name`, `tagline`, `description`, `url`, `icon`, `theme`.
- Produces: responsive home, blog index, and individual Jekyll post pages.

- [ ] **Step 1: Add failing visual-content assertions**

```sh
rg -q 'site.products' index.md
rg -q 'site.posts' index.md
rg -q 'rainyskies.app' _products/rainy-skies.md
rg -q 'wefeast.app' _products/we-feast.md
```

- [ ] **Step 2: Run and verify failure**

Run: `sh test/site-content.sh`

Expected: FAIL because product and blog content is absent.

- [ ] **Step 3: Implement Jekyll pages and content**

```liquid
{% for product in site.products %}
  {% include product-card.html product=product %}
{% endfor %}
```

- [ ] **Step 4: Run checks**

Run: `sh test/site-content.sh`

Expected: PASS.

### Task 3: Add responsive visual system and verify build

**Files:**
- Create: `assets/css/style.scss`
- Modify: `_config.yml`

- [ ] **Step 1: Add failing stylesheet assertion**

```sh
test -f assets/css/style.scss
rg -q 'hero' assets/css/style.scss
rg -q '@media' assets/css/style.scss
```

- [ ] **Step 2: Run and verify failure**

Run: `sh test/site-content.sh`

Expected: FAIL because stylesheet is absent.

- [ ] **Step 3: Implement light editorial theme**

```scss
.product-grid { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); }
@media (max-width: 680px) { .product-grid { grid-template-columns: 1fr; } }
```

- [ ] **Step 4: Verify static content and Jekyll build**

Run: `sh test/site-content.sh && bundle exec jekyll build`

Expected: checks pass and `_site/` is generated without errors.
