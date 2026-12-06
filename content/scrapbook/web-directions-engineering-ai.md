---
title: "Web Directions: Engineering AI"
description: Notes on the Web Directions Engineering AI conference and the shift to agentic software engineering
date: 2025-09-13
tags:
  - Conferences
  - AI
---

## The Agentic Age: Navigating the AI Revolution in Software Engineering

  
We are living through a period of profound technological transformation, a shift so significant that, as one speaker noted, this has been a bad year to be "asleep at the wheel". The rise of Generative AI is not merely the introduction of  new tools; it is fundamentally re-architecting the very fabric of software engineering. Insights from a recent [Web Directions Engineering AI](https://webdirections.org/eng-ai/) conference paint a vivid picture of this new frontier,  defined and built by AI agents. This coupled with a necessary "people transformation", and the critical need for proactive adaptation. For developers and teams, the message is clear: the future belongs not to those who wait, but to those who act.


## The Human Imperative: Invest or Be Left Behind

  The most resonant theme from the conference was not about technology, but about people. Speaker Geoff Huntley described the current shift as a "people transformation," where natural attrition will occur based on who chooses to invest in themselves and their skills. The future belongs to those who embrace the opportunities AI presents. This sentiment was echoed by warnings of an emerging schism in the engineering world. We are seeing an alarming rise of two distinct types of engineers: those who use AI to enhance and multiply their efforts, and those who have become dependent on it.

  
This dependency comes with a cost. The one often cited study of 54 students where the group that used ChatGPT to write the essay had 47% less neural engagement and struggled significantly to recall their own work later ([source](https://time.com/7295195/ai-chatgpt-google-learning-school/)). This cognitive offloading raises serious concerns about the erosion of fundamental knowledge and skills. The challenge, therefore, isn't to simply adopt AI, but to integrate it in a way that augments, rather than replaces, human intellect.

  

## From Autopilot to Copilot: Mastering the Human-AI Partnership

  

The key to avoiding this pitfall lies in redefining our relationship with AI tools. As [Dave Berner'](https://webdirections.org/eng-ai/speakers/dave-berner.php)'s talk suggested, we must treat AI as a "Copilot, not Autopilot". An autopilot approach, where the AI is asked to "write my architecture" or "fix the bugs," leads to dependency and hollowed-out skills.

  
A more effective, copilot-driven model involves using AI as a Socratic partner ([Socratic method](https://en.wikipedia.org/wiki/Socratic_method)). Instead of asking for answers, engineers should prompt the AI to ask them questions, critique their work, identify what's missing, or explain why a proposed architecture might fail. This approach fosters critical thinking and keeps the engineer firmly in the driver's seat.

  
[Tanya Dixit](https://webdirections.org/eng-ai/speakers/tanya-dixit.php) of Google reinforced this message by outlining several anti-patterns to avoid, such as letting the LLM do everything, failing to learn from its mistakes, and waiting for the technology to perfect itself. The quality of an AI's output is ultimately a direct reflection of the operator's skill. 

## The Rise of the Agents: Automating the Drudgery

  

Beyond individual use, the conference buzzed with the potential of AI agents, autonomous systems that can perform complex tasks. [Mic Neale](https://webdirections.org/eng-ai/speakers/mic-neale.php) of Block described agents as a breakthrough that "gets computers to do computing". This opens the door to automating the tedious, repetitive tasks that drain developer time and energy.

  

[Inga Pflaumer](https://webdirections.org/eng-ai/speakers/inga-pflaumer.php) from Relevance AI offered a practical framework for identifying automation opportunities by measuring tasks against three criteria: time, value, and enjoyment. Her team created a suite of small, specialized agents to handle specific jobs: "Kerby" summarizes bugs, "Citta" analyzes GitHub metrics, and "Donna" reports on sprint progress.

  

Similarly, [Jason O'Neil](https://webdirections.org/eng-ai/speakers/jason-oneil.php) of Culture Amp spoke of the "Cure of the Boring Jobs," using agents for tasks like dependency updates and converting files to TypeScript. The guiding principle, he noted, is that what is good for the developer experience (DX) is also good for agents. This means breaking down large, complex problems into smaller, reliable tasks that an agent can execute successfully.

  

## Preparing the Ground: Is Your Tech Stack AI-Ready?

  

To effectively leverage these agents at scale, teams must prepare their technical environments. As [Jakub Riedl](https://webdirections.org/eng-ai/speakers/jakub-riedl.php) from Culture Amp asked, "Is your Tech Stack AI ready?". The consensus is that success with AI is all about context. Too much context confuses the agent, while too little results in generic, useless output.

  

According to [Andrew Fisher](https://webdirections.org/eng-ai/speakers/andrew-fisher.php) , AI is pushing development from a model of scarcity (developer time) to one of abundance. To capitalize on this, teams must make context cheap and accessible. This requires disciplined engineering practices. Agents struggle with sprawling, disorganized codebases and thrive in well-structured mono-repos with "Deep Documentation". A good README.md file serves as a crucial anchor for both humans and LLMs.

  

This new paradigm also introduces new security and reliability challenges. [Ben Taylor](https://webdirections.org/eng-ai/speakers/ben-taylor.php) of Stile Education warned that tools for LLMs are susceptible to prompt injection and can expose private data, as seen in a past GitHub Copilot leak. Jakub advised a "defense-in-depth" strategy, including robust network hygiene like rate limits and circuit breakers. Furthermore, [Adrian Cole](https://webdirections.org/eng-ai/speakers/adrian-cole.php) of Tetrate.io emphasized the need for new testing strategies to handle the "flaky" and non-deterministic nature of AI, recommending regular evaluation of LLM outputs and designing for model agility.

  

## Conclusion: Ideas are Everything

  

The AI revolution is here and its impact is undeniable. The overarching message from the conference was one of urgent, intentional action. [Geoff Huntley](https://webdirections.org/eng-ai/speakers/geoffrey-huntley.php) offered a tantalizing vision of the future: what if you had 1000 AI co-workers clearing your backlog simultaneously?

However, he also provided a crucial piece of perspective: removing existing waste from a system is often a bigger accelerator than AI itself. In this new world, "ideas are everything now, releases are now execution". The barrier to entry for building upon existing work is lower than ever. The future will be built by those who harness these new capabilities, who invest in their skills, and who actively shape the transformation rather than being shaped by it.
