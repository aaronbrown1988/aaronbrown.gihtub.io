---
title: Reflecting on ReInvent 2022
date: 2022-12-10T16:17:01+10:00
author: aaron
layout: post
categories:
  - Opinion
tags:
  - cloud
  - aws
---
![](/images/reflecting-on-reinvent-2022/image-1.png)

Back in late November 2022, I had the privilege of going on behalf of Shine to re:Invent 2022, to spend a week learning what was new in AWS, best practices, and talking with experts within the industry. Now the whirl-wind of Re:invent, Christmas and New Year has settled, here's a look at the top things that stuck with me from the conference that I'm still excited for now that the hype has died down.

My main interest is Data engineering and I'll get to the talks that stood out there soon, but I have to start with CodeCatalyst.

## CodeCatalyst

CodeCatalyst, at least by my reconning, is AWS answer to Github, Gitlab and Azure DevOps, all of which offer great developer tools right out of the box that make it easy to build CI/CD pipelines. Now, AWS has had Code Build, Code Pipeline, Cloud 9, etc for ages; and I agree; but Code commit has often been the thing holding it back. One of the main issues with code commit is that it's basic functionality often led to either a poor developer experience, or needing to add to do basic things like, make PR notifications readable.

If your keen you can sign up here [https://codecatalyst.aws/explore](https://codecatalyst.aws/explore)

- Use cases
- Blue prints
- Use across accounts

## Data Engineering Announcements

From the Data KeyNote and subsequent sessions that were announced afterwards a number of exciting items were announced as being in preview and enabled in limited regions, the two big ticket items that stood out to me were AWS DataZone and AWS Clean Rooms.

![Amazon DataZone ](/images/reflecting-on-reinvent-2022/image-2.png)


DataZone aims to solve the problem of most Data lakes / Data warehouses, how do you enable users to find relevant data quickly and easily, and similarly how can data producers within the organisation make data available? For various other cloud native data engineering projects (such as this one[Census blog post]) I've built custom Uis to  bridge this gap, and whilst these have all been well received by the end users, having to build it was always a disadvantage to something like Snowflake.

AWS CleanRooms extends the safe and secure sharing of data across organisations by allowing each organisation to contribute data in a secure manner, with tight controls over how it can be used. These controls include limiting the types of queries that can be run against it and the way it which the records can be removed. The use case they were touting for this is an ad agency and their client sharing data from ad impressions and sales in order to determine the effectiveness of an ad campaign. This addresses one of the major draw cards that I've come across for organisations adopting snowflake, the ability to collaborate with partner organisations without losing control of your data (Snowflake docs link). Which is proving ever important with the growing number of data breaches.

![](/images/reflecting-on-reinvent-2022/image-3.png)

Glue Data quality was one of the smaller announcements, but certainly no less important. One of the common problems in data engineering is monitoring the quality of the data in the data lake/data warehouse. Whilst there have been many solutions previously such as great-expectations, Deequ, datacompy to name a few (I'm personally quite a fan of great expectations); glue DataQuality takes Deequ and integrates it directly into Glue. This integration allows it to profile data sets to provide a baseline set of quality metrics which can then be integrated directly into your glue transformations allowing support engineers to be notified as soon as bad data is detected, rather than waiting on reports from end users.

Honourable Mentions:

There were a quite a few other interesting technologies that were announced that I've not covered above these include:

- Event Bridge Pipes - aims to replicate traditional POSIX pipes in AWS by allowing one AWS service to send directly to another (for instance directly from SQS to A Dynamo Table), without the need to write lambdas to transform the data from one to another.
- Serverless Redshift - Whilst I find this one slightly miss-leading as a name. It allows redshift cluster scaling to be completely managed for you by AWS. Removing one of the most difficult parts of building with and using redshift, working out how and when to scale the cluster to meet the demand.
