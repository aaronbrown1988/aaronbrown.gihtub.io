---
title: "Cloud Transformations: Putting Theory into Practice"
description: Relating the Future Ready book's transformation pathways to a real-world AWS cloud migration
date: 2026-06-01T08:20:27+10:00
author: aaron
categories:
  - Cloud
tags:
  - Cloud
  - AWS
  - Migration
---


## Introduction
Having just finished working with a client on a cloud migration, and having completed the book [Future Ready: The four pathways to Capturing Digital Value](https://www.amazon.com.au/Future-Ready-Pathways-Capturing-Digital/dp/1647823498/ref=asc_df_1647823498/),  The book is a great read for executives/managers thinking about a digital transformation (or those
involved with the planning of one). In this post I’m going to take the theory
that is discussed in the book, and relate it to the reality of our experience on
real-world cloud migration projects.


## The Theory

The Future Ready book provides a number of case studies of companies that
have successfully completed a large scale IT transformation. The book
introduces the idea of dividing organisations into 4 groups, based on how they
are structured and how future ready they are. These groups are as follows:

![The four Future Ready organisation groups](/images/cloud-transformations-putting-theory-into-practice/future-ready-quadrants.png)


It then goes on to outline four major pathways that organisations tend to take
on their transformation journey to “Future Ready”. These are based on the
starting point (typically “Silos and Spaghetti”) and outline how they move
through the other quadrants to get to their goal. There is an additional option
of building a new business unit from scratch in isolation and transitioning to it
over a period (which can be called “Building New and Moving In”). Each
pathway delivers value in a different order, the pathway followed depends on
if the company is: at risk of losing market share, hampered by inefficiency,
resource constrained, etc.


## Putting the Theory Into practice

The cloud migration I was involved with was large-scale and involved multiple
vendors. Our role in the programme was to build a new [AWS landing zone](https://docs.aws.amazon.com/prescriptive-guidance/latest/strategy-migration/aws-landing-zone.html) into
which one of the other vendors could lift and shift the customer’s VMs. The
intent was to optimise post migration, a common migration and modernise
approach [advocated](https://aws.amazon.com/blogs/migration-and-modernization/) by AWS.
Our goal was twofold. Initially we would build a platform incorporating all of
the best practices that we had developed from our prior experience. Then we
would up-skill the client’s own people on how to build and operate the
platform using modern ways of working. The goal was to enable them to
optimise their existing workloads later with the skills and experience they
picked up.
This put us somewhere between a “Build New and Move In” and “Industrialise
First” approach to the migration (Pathways 4 and 1 respectively if you want to
reference the book). _Future Ready_ stipulates that each approach comes with
four big “explosions” (or problems) that we needed to work through. Typically
for an “Industrialisation First” approach they would come in the following
order:
- Decision rights
- Platform Mindset
- New Ways of working
- Organizational surgery

Without the appropriate buy-in from the C-Suite these can be difficult to work
through. This is particularly the case for Decision Rights and Organisational
Surgery. Being clear on the benefits that the new platform will bring and the
opportunities that can be leveraged as a result was key to ensuring that
stakeholder buy-in was maintained.

Now I’ll focus on the two problems we had the most input into during our
migration project: _building a platform mindset_ and _new ways of working_.

## Platform Mindset
Building the platform itself was the (relatively) easy part. AWS has awesome
technologies which make it more straightforward than ever. With tools like
[Customisations for Control Tower](https://docs.aws.amazon.com/controltower/latest/userguide/cfct-overview.html) and [Landing Zone Accelerator](https://aws.amazon.com/solutions/implementations/landing-zone-accelerator-on-aws/), getting a
basic secure environment was relatively quick.

Not so easy was establishing a platform mindset amongst users. In short, it
can be difficult to instil the value of a platform and its features into people
who are accustomed to traditional on-premise infrastructure.

Many users immediately see value in immediate wins like centralised logging.
But moving to a model where platform enhancements are independent of
specific projects takes a larger-scale cultural shift.This can be difficult if teams
are resource constrained, or moving from one crisis to another.

In our case, key to shifting our teams to a platform mindset was the
identification of problem areas in their existing environment. We could then
demonstrate how whole classes of problems and maintenance tasks could be
largely eliminated by building tooling into the cloud platform, allowing teams
to focus on delivering higher value items for the organisation.

A great example of this was patching and backups. These had proven to be a
large support burden for the operations teams. There was a fear that a bad
automatic update would lead to days of down time while systems were
restored from on-prem backups.

This concern was addressed by building a solution that automatically patched
and backed up every system, without input from the support teams or end-
users, and providing a ‘single-pane-of-glass’ with which the teams could
quickly see anything that had failed.

Doing this allowed us to achieve an automated patching and backup rate of
over 98% across a fleet of over 1400 VMs, It also demonstrated the value of
thinking of the platform as not just the technology used to run VMs, but as
something that can solve recurring problems.

However, there was still one small issue remaining: who decides which
features are worth the effort to include within the platform?

This is where we introduced the concept of a product owner for the platform.
To help provide this we also stood up a [Cloud Business Office](https://aws.amazon.com/blogs/enterprise-strategy/creating-the-cloud-business-office/)  (CBO).

The function of a CBO is to collect demands for new things within the cloud
platform, and to direct those requests to the appropriate resources to get
them done. Where the product owner was seeing repeated requirements or
questions, they could direct engineering effort to solving those problems. This
allowed the platform engineering team to focus on providing solid and re-
usable technical solutions.

In short, the CBO ensured that the platform provided solutions to real
problems faced customers and applications team, and helped them deliver
real value.

## New ways of working

During the migration project we adopted an agile way of working. That meant
implementing things like well-defined sprints, backlog refinement, and ticket
estimation. However, integrating this with the existing work-flows, tooling,
and responsibilities proved more difficult.
To address this, one for the critical things we had to teach was that it was
acceptable – even necessary – to schedule time for routine preventative
maintenance.

Most team members had wanted to fix things here and there, but they were
driven to skip proactive maintenance by KPIs such as aggressive cross-
charging of time to projects.

Once we were able to afford them the time, it was surprising how many
suggestions were generated by the team, and how many we were able to
help them implement, in an automation-first approach. This gave them a
sense of being able to improve things, and to prevent future problems.

By automating first, problems stayed solved, which paradoxically gave them
more capacity to undertake new projects and initiatives.


## Key Take-aways

There were two key learnings that we had as augmentation partner and team through out this journey:
1) Focus on the key pain points that operational and engineering teams have today, and work with them to deliver a platform that solves those problems. This generates the key buy-in required to support the platform long-term.
2) Embed customer staff into the migration process early, with the clear goal of giving them hands-on experience. Whilst building it all yourself may be quicker in the short term, it will make hand-over much more difficult in the long-term.

Check out the following link for  additional updates and case studies from the authors of the book on how many other companies have become "Future Ready" [MIT Centre for Information Systems Research](https://cisr.mit.edu/publication/2021_0201_PathwaysUpdate_WoernerWeill).