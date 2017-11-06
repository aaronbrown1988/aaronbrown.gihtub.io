---
title: Software
date: 2013-07-05T16:03:15+00:00
author: Aaron
layout: page
---
Below is a collection of software projects I've worked on:

<ul>
{% for page in site.software %}
<li> <h2>
  <a class="post-link" href="{{ page.url | prepend: site.baseurl }}">{{ page.title }}</a>
</h2>
<p>{{page.description}}</p>
</li>
{% endfor %}