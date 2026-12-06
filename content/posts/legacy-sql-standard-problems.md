---
title: Legacy SQL, Standard Problems
date: 2019-10-30T22:17:01+10:00
author: Aaron
layout: post
categories:
  - Cloud
tags:
  - Software
  - Google Cloud
---


# Introduction

I was involved in a data migration project, to move some GA 360 (now called Google Analytics) data from the US region of BigQuery to Australia using the new [BQ Cross-Region Transfer]() service. As part of the project we were asked to replace multiple LegacySQL scripts that were being run on an instance of R to be Scheduled Queries in BQ.

Now unfortunately the scheduled Queries in BQ don't support Legacy SQL which meant that we had to convert them to standard SQL first. This turned out to be no small task.

# The Differences
Now at first glance, and for simply queries you'd be forgiven for thinking that there is little difference between Legacy and Standard SQL. Or that it would all be explained in the instruction book. Which to an extend, it is and Google have even produced a page outlining the differences.  Off to the races right?

# Not so fast......
GA 360, and it's export to BigQuery produces a single entry per session with multiple nested records contained with in it (details can be found here). The problem with this is that Legacy SQL will happy let you mix and match fields from different levels of this hierachy and it will work out what you mean. Unfortunately standard SQL doesn't give you this luxury. With standard SQL you have to explicitly `unnest` the nested records, effectively joining them as though they were a seperate table with a foreign key. 

Let's take a look at an example, for instance in legacy SQL if you had a table with the following structure (which is similar to that from GA 360):

| Field | Type |
| ----- | ----- |
| ID | String |
| URL | String |
| Hits | Array |

Where Hits was an array of the following records:
| Field | Type |
| ----- | ----- |
| Hit Number | String |
| Custom Dimensions | Array |

Where custom dimensions is an array of the following records:
| Field | Type |
| ----- | ----- |
| name | String |
| value | String |


So we have 3 levels of nested tables. Legacy SQL will quite happily let you run the following:

```SQL
Select 
ID,
URL,
Max(hits.hit_number) as hn,
MAx(hits.custom_dimensions.value) as val
FROM [SOME_DATASET.Sometable]
group by id,URL
```

Now this is not entirely obvious how it is being combined, do we have the maximum value hit_number and then the corresponding maximum dimension of that particular hit grouped by ID. Or Do you break them all down and then for each id select the max of the hit_number and the dimension value?


A:
```SQL
Select ID, 
    URL, 
    MAX(hn),
    MAX(val) 
from `SOME_DATASET.some_table`
Join 
(
    select ID, h.hit_number as hn, Max(cd.value) as val from `SOME_DATASET.Sometable`, unnest(hits) as h, unnest(h.custom_dimensions) as cd) group by ID, hn
) 
```

B:
```SQL
Select 
    ID, 
    URL, 
    MAX(hit_number), 
    MAX(h_cd.value) 
From `SOME_DATASET.sometable`, unnest(hits) as h, unnest(h.custom_dimensions) as h_cd
group by ID, URL
```

C:
```SQL
Select 
    ID,
    URL,
    MAX(hit_number) OVER (partiion by ID),
    MAX(h_cd.value)  OVER (partion by ID, hit_number)
From `SOME_DATASET.sometable`, unnest(hits) as h, unnest(h.custom_dimensions) as h_cd
group by ID,URL
```

Yeah.... So invariably it's something along the lines of A or C rather than B.

# A Solved Problem?
Given the wide spread use of GA 360, you'd be forgiven for thinking that this is a solved problem, after all there wasn't anything too unique about the reporting that the client was trying to achieve. Whilst there is a [cookbook](https://support.google.com/analytics/answer/4419694) for querying GA 360, although the interesting examples around multiple custom dimenstions are in Legacy SQL.

After exhaustively searching stackoverflow like most developers would do, and even posting a question or two we knuckled down with the documentation. Now the documentation for migrating from Legacy to Standard SQL is very good, and very comprehensive. So between that, analysing the data, we gained a deep understanding of what their original dashboards had been telling them (or not telling as the case was). Then with a little perseverance we were able to recreate them.

# But what about the Transfer service?

The cross-region replication service worked flawlessly and was one of the easiest parts of the project. So hats off to Google for absolutely nailing that. However, even now (in 2019) migrating from LegacySQL to StandardSQL is no small task but it can add real value, as it certainly helped us to uncover a few gremlins in their pervious analysis.
