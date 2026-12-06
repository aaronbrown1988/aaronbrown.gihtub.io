---
title: Are Your Cloud Foundations Ready for Agentic AI?
description: Notes from AWS Summit 2026 on legacy migration, distributed systems and data architecture for agents
date: 2026-05-14T14:06:31+10:00
tags:
  - Conferences
  - AI
---
It's a simple question, often asked by project managers and architects when a new generative AI feature is proposed: how do we ensure these autonomous agents actually have the right data and context to execute tasks safely?

At the recent AWS Summit 2026, the resounding theme was that achieving reliable Agentic AI is heavily dependent on underlying infrastructure. We need solid distributed systems, modern data lakehouses, and rigorous security guardrails. Let's not get too bogged down in the hype; instead, let's look at the practical engineering takeaways from the conference.

## The Prerequisites: Legacy Migrations and Infrastructure

A simple approach might be to just slap an API on top of what you already have. However, major enterprises are finding that core legacy migrations are a strict prerequisite. For instance, the Commonwealth Bank of Australia (CBA) showcased their massive migration of SAP to AWS. This is a critical move given that core banking systems currently handle 40% of all payments. This foundational migration is driven by the need to utilize modern tools like AWS Bedrock and Claude.

Your next thought might be about the limits of cloud infrastructure itself. Amazon CTO Werner Vogels reminded attendees that "80% of engineering is invisible". He outlined how AWS has historically solved "impossible" distributed systems problems to enable today's capabilities:

- Network bottlenecks in classic architectures were solved by moving I/O to dedicated hardware, which enabled secure, bare-metal instances.
    
- The latency of serverless compute was tackled with the Firecracker microVM, allowing for sub-millisecond start times.
    
- Accurate distributed time was achieved using hardware clocks and the Amazon Time Sync Service, enabling true consistency across distributed architectures. A practical artifact of this is the open-source `aws/clock-bound` repository.
    

## The Options for Data Architecture

If you want to deploy agents, data is the core problem in the agentic loop. In a practitioner's guide to data for AI, Jason Hunter defined a 5-layer stack for Agentic AI:

1. **Infrastructure**
    
2. **Data + AI Platform**
    
3. **AI Capabilities**
    
4. **Agent Orchestration**
    
5. **App + Interfaces** (like Salesforce or Slack)
    

Layers 1 and 2 are mandatory preconditions. Without governed data products and clear data lineage, agents will inevitably hallucinate or fail silently. There is a halfway house between manual mapping and chaos: using strong ontologies like [SKOS](https://www.w3.org/TR/skos-reference/) and [OWL](https://www.w3.org/TR/owl-ref/) resource description frameworks. These can be mapped in graph databases like Amazon Neptune to give agents genuine semantic understanding of your business domain.

When it comes to storage, the open standard approach is winning out. Apache Iceberg has become the standard format for huge analytic datasets. Snowflake's support for Iceberg v3 provides low latency and supports variant data types. It also allows you to link AWS Glue catalogs seamlessly, decoupling storage from compute.

## Method: Security and Operations

How do the different approaches to AI security compare? The Advanced AI Security session highlighted that standard access controls aren't enough when dealing with autonomous agents. For instance, memory spaces for agents need to be isolated similarly to Kubernetes namespaces. When integrating tools using the Model Context Protocol (MCP), agents must use Token Exchange (OAuth 2). This allows the agent to swap for a token that explicitly contains both the user's and the agent's identities, preventing privilege escalation.

Furthermore, as these agents execute workflows, traditional observability falls short because agents are non-deterministic and have unpredictable execution paths. CloudWatch Agentic AI Observability helps here by using LLMs as judges to evaluate agent interactions and detect silent cascading failures dynamically.

For operational teams, AWS introduced the DevOps Agent specifically for incident response. Instead of taking ages to manually investigate logs across siloed spaces, the DevOps Agent aggregates context via webhook endpoints. It can visualize application topologies and even produce specific mitigation plans with targeted rollback steps generated for the specific incident.

## Summary

Overall, the theoretically simple idea of deploying Agentic AI requires intensive foundational engineering. Going forward, I'll build strict data governance, open table formats (like Iceberg), and isolated memory namespaces into any AI engineering project to provide a level of assurance that the agents have accurate context. It will also provide a 'canary in the coal mine' for any potential security or hallucination problems. I will be falling back to tools like the AWS DevOps Agent for critical operational workloads to ensure our systems remain resilient as we scale these autonomous capabilities.