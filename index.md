---
layout: default
title: Appealing Apps
---

<section class="hero" id="top">
  <p class="eyebrow">Apps for everyday life</p>
  <h1>Handy apps, made in Michigan.</h1>
  <p class="hero-copy">I make apps for checking the weather and running sports tournaments.</p>
  <a class="button" href="#apps">Meet my apps <span aria-hidden="true">→</span></a>
</section>

{% assign primary_projects = site.products | where: "project_group", "primary" %}
{% assign side_projects = site.products | where_exp: "product", "product.project_group != 'primary'" %}

<section class="products products--primary" id="apps" aria-labelledby="apps-title">
  <h2 class="section-heading" id="apps-title">Primary projects</h2>
  <div class="product-grid">
    {% for product in primary_projects %}
      {% include product-card.html product=product %}
    {% endfor %}
  </div>
</section>

<section class="products" id="side-projects" aria-labelledby="side-projects-title">
  <h2 class="section-heading" id="side-projects-title">Side projects</h2>
  <div class="product-grid">
    {% for product in side_projects %}
      {% include product-card.html product=product %}
    {% endfor %}
  </div>
</section>

<section class="about" id="about" aria-labelledby="about-title">
  <p class="eyebrow">About Appealing Apps</p>
  <h2 id="about-title">One person. Thoughtful software.</h2>
  <p>Appealing Apps is my independent developer studio. I like clear details, useful features, and products that feel at home on your devices.</p>
</section>

<section class="blog-teaser" id="blog" aria-labelledby="blog-title">
  <div>
    <p class="eyebrow">From blog</p>
    <h2 id="blog-title">Notes from behind the scenes.</h2>
  </div>
  <div class="post-list">
    {% for post in site.posts limit:3 %}
      <article>
        <p class="post-date">{{ post.date | date: "%B %-d, %Y" }}</p>
        <h3><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h3>
        <p>{{ post.excerpt | strip_html | truncate: 130 }}</p>
      </article>
    {% endfor %}
  </div>
  <a class="text-link" href="{{ '/blog/' | relative_url }}">Visit blog <span aria-hidden="true">→</span></a>
</section>
