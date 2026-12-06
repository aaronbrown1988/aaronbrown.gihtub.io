---
title: Software
date: 2013-07-05T16:03:15+00:00
author: Aaron
layout: page
---
Below is a collection of software projects I've worked on:

<ul>
<li> 
<h2><a href="https://github.com/jetbridge/flask_cognito">Cognito-Flask</a></h2>
<p>a Python library for checking Cognito Auth tokens
 where I contributed a couple of patches to fix bugs in the library and some of the docs</p>
</li>

{% for page in site.software %}
<li> <h2>
  <a class="post-link" href="{{ page.url | prepend: site.baseurl }}">{{ page.title }}</a>
</h2>
<p>{{page.description}}</p>
</li>
{% endfor %}
</ul>