---
title: 2.2" ILI9340C TFT and the Raspberry Pi
date: 2014-06-03T19:42:33+00:00
author: Aaron
layout: post
categories:
  - Electronics
  - Linux
tags:
  - Linux
  - Raspberry Pi
---
## Introduction

This page describes how I went about connecting a small 2.2" TFT display to the Raspberry Pi. This page is mainly for reference about what chip is in the display and what modules are required to make it work.<figure id="attachment_105" style="width: 300px" class="wp-caption alignnone">

[<img class="size-medium wp-image-105" alt="X server running on the 2.2&quot; TFT in portrait mode." src="http://aaron-brown.net/blog/wp-content/uploads/2014/06/piTfT_Xserver-300x200.jpg" width="300" height="200" srcset="https://aaron-brown.net/blog/wp-content/uploads/2014/06/piTfT_Xserver-300x200.jpg 300w, https://aaron-brown.net/blog/wp-content/uploads/2014/06/piTfT_Xserver.jpg 1024w" sizes="(max-width: 300px) 100vw, 300px" />](http://aaron-brown.net/blog/wp-content/uploads/2014/06/piTfT_Xserver.jpg)<figcaption class="wp-caption-text">X server running on the 2.2" TFT in portrait mode.</figcaption></figure> 

## The hardware

The display is I purchases is a 2.2" Colour TFT with a resolution of 320x240. It is controlled with the ILI9340C LCD driver chip via the SPI bus and runs on 3.3v.  They can be found on [eBay](http://www.ebay.com.au/sch/sis.html?_kw=2.2%22+Serial+TFT+SPI+LCD+Module+Display+240x320+Chip+ILI9340C+PCB+Adapter+SD+Card&_id=281241345505) for a ~$6 AUD.

<!--more-->

This was then connected to the Raspberry using the GPIO header by making up a short adapter cable between the two. The pinouts I used are as follows:

LCD PinRPI PinRPI Pin #

<table>
  <tr>
    <td>
      BL_LED
    </td>
    
    <td>
      GPIO_18
    </td>
    
    <td>
      12
    </td>
  </tr>
  
  <tr>
    <td>
      SCK
    </td>
    
    <td>
      SCLK
    </td>
    
    <td>
      23
    </td>
  </tr>
  
  <tr>
    <td>
      MISO
    </td>
    
    <td>
      MISO
    </td>
    
    <td>
      21
    </td>
  </tr>
  
  <tr>
    <td>
      MOSI
    </td>
    
    <td>
      MOSI
    </td>
    
    <td>
      19
    </td>
  </tr>
  
  <tr>
    <td>
      CS
    </td>
    
    <td>
      CE0
    </td>
    
    <td>
      24
    </td>
  </tr>
  
  <tr>
    <td>
      RST
    </td>
    
    <td>
      GPIO 25
    </td>
    
    <td>
      22
    </td>
  </tr>
  
  <tr>
    <td>
      D/C
    </td>
    
    <td>
      GPIO 24
    </td>
    
    <td>
      18
    </td>
  </tr>
  
  <tr>
    <td>
      Vin
    </td>
    
    <td>
      3.3V
    </td>
    
    <td>
      17
    </td>
  </tr>
  
  <tr>
    <td>
      GND
    </td>
    
    <td>
      GND
    </td>
    
    <td>
      20
    </td>
  </tr>
</table>

Giving a cable that looks something like this:<figure id="attachment_104" style="width: 300px" class="wp-caption alignnone">

[<img class="size-medium wp-image-104" alt="26 way ribbon able cut ans soldered to the TFT." src="http://aaron-brown.net/blog/wp-content/uploads/2014/06/piTft_cable-300x200.jpg" width="300" height="200" srcset="https://aaron-brown.net/blog/wp-content/uploads/2014/06/piTft_cable-300x200.jpg 300w, https://aaron-brown.net/blog/wp-content/uploads/2014/06/piTft_cable.jpg 1024w" sizes="(max-width: 300px) 100vw, 300px" />](http://aaron-brown.net/blog/wp-content/uploads/2014/06/piTft_cable.jpg)<figcaption class="wp-caption-text">26 way ribbon cable cut and soldered to the TFT.</figcaption></figure> 

&nbsp;

## The Software

There's an excellent driver written by [Notro](https://github.com/notro) and called FBTFT and can be downloaded from his repository here:  <https://github.com/notro/fbtft>

&nbsp;

### Setup

Here's how I setup mine. I can't really take any credit for this, I just followed the instructions provided by [Notro](http://gihub.com/notro/fbtft/) and choose the right module.

Check the spi line is commented out

<pre>sudo nano /etc/modprobe.d/raspi-blacklist.conf</pre>

Install a the new kernel modules

<pre>sudo REPO_URI=https://github.com/notro/rpi-firmware rpi-update
sudo shutdown -r now</pre>

Load the modules, which in our case is adafruit22a

<pre>sudo modprobe fbtft_device name=adafruit22a</pre>

&nbsp;

I then made it permanent by adding the following to /etc/modules

<pre>fbtft_device name=adafruit22a verbose=0</pre>

and the following to /boot/cmdline.txt

<pre>fbcon=map:10 fbcon=font:VGA8x8 fbcon=rotate:1</pre>

Then you should get something that looks like this:<figure id="attachment_105" style="width: 300px" class="wp-caption alignnone">

[<img class="size-medium wp-image-105" alt="X server running on the 2.2&quot; TFT in portrait mode." src="http://aaron-brown.net/blog/wp-content/uploads/2014/06/piTfT_Xserver-300x200.jpg" width="300" height="200" srcset="https://aaron-brown.net/blog/wp-content/uploads/2014/06/piTfT_Xserver-300x200.jpg 300w, https://aaron-brown.net/blog/wp-content/uploads/2014/06/piTfT_Xserver.jpg 1024w" sizes="(max-width: 300px) 100vw, 300px" />](http://aaron-brown.net/blog/wp-content/uploads/2014/06/piTfT_Xserver.jpg)<figcaption class="wp-caption-text">X server running on the 2.2" TFT in portrait mode.</figcaption></figure>