---
title: RTL-SDR on the Raspberry PI
date: 2013-06-14T00:56:52+00:00
author: aaron
layout: post
categories:
  - Linux
tags:
  - hamradio
  - Linux
  - rpi
  - rtlsdr
---
## Intro:

A while ago I decided to venture into the world of Ham Radio. Under the advice of   <a href="http://geoge-smart.co.uk" target="_blank">George</a> I went out a purchased a cheap DVB USB dongle to use as a Software Defined Radio (SDR). I had thought about using it with the Raspberry Pi I bought a while ago.

## How?

The software was pretty straight forward to setup, here are my instructions from a fresh install of the Raspbian distribution:

<!--more-->

Only two additional packages are needed

<pre>apt-get install cmake libusb-1.0-0-dev</pre>

Download the latest Source

<pre>git clone git://git.osmocom.org/rtl-sdr.git</pre>

Actually do the building:

<pre>cd rtl-sdr/</pre>

<pre>mkdir build</pre>

<pre>cd build</pre>

<pre>cmake ../</pre>

<pre>make</pre>

<pre>sudo make install</pre>

<pre>sudo ldconfig</pre>

## It Doesn't work?

I found that on my particular PI (original 256MB Model B) that when the RTL-SDR stick was plugged directly into the USB ports on the PI I got the following repeated endlessly when I tried to run rtl_fm:

<pre>rtlsdr_demod_write_reg failed with -1
 rtlsdr_demod_read_reg failed with -1</pre>

I first attempted to plug the RTL-SDR into a powered hub and instantly the issue went away.  So I'm guessing everytime the rtl library reads or writes to the device it draws slightly too much power and the polyfuses trip. I haven't yet bypassed them to find out if this is the case.

&nbsp;

&nbsp;