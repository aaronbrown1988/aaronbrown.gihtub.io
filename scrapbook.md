---
title: Scrapbook
date: 2013-07-05T16:03:15+00:00
author: Aaron
layout: page
---
A collection of pages that I'll com back to later, or a place holders for things I'm working on

<ul>

{% for page in site.scrapbook %}
<li> <h2>
  <a class="post-link" href="{{ page.url | prepend: site.baseurl }}">{{ page.title }}</a>
</h2>
<p>{{page.description}}</p>
</li>
{% endfor %}
</ul>