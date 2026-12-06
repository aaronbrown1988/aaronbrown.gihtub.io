---
title: WSPR Web interface
description: An Angular web app for interacting with WSPR propogation Data
author: Aaron
layout: page
---


# What is it? 
An Angular web app for analysing WSPR propagation data, to determine (on average) the best time of day and frequency to work either the most countries, or the furthest distance. 

# Why?


# Technology
The web app is a spring-boot application deployed to Google's app engine. This allows for the app to be scaled with demand, and allows for scaling to 0 if the app isn't used for a period of time. The WSPR data is stored in BigQuery, whose hosting costs are generously supported by [Graham Polley](https://www.twitter.com/polleyg). The data is manually updated from wsprnet, once a month (when I remember) in which a number of other statistics are calculated.


# Where is it?

It's on the following super catchy url: [https://wsprstats-163301.appspot.com/index.html](https://wsprstats-163301.appspot.com/index.html)


# Code?

Code for the project can be found on [github](https://github.com/aaronbrown1988/wsprStatistics)

 

