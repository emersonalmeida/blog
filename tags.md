---
layout: page
title: Tags
permalink: /tags/
---

{% assign tags = site.tags | sort %}
<ul>
{% for t in tags %}
  <li><a href="#{{ t[0] | slugify }}">{{ t[0] }}</a> ({{ t[1] | size }})</li>
{% endfor %}
</ul>

{% for t in tags %}
  <h2 id="{{ t[0] | slugify }}">{{ t[0] }}</h2>
  <ul>
    {% for post in t[1] %}
      <li><a href="{{ post.url | relative_url }}">{{ post.title }}</a> <small>({{ post.date | date: "%d/%m/%Y" }})</small></li>
    {% endfor %}
  </ul>
{% endfor %}
