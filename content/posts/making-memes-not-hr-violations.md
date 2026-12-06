---
Title:  Making Memes not HR Violations
date: 2026-12-06T15:17:01+10:00
author: aaron
layout: post
categories:
  - Opinion
  - AI
tags:

---

# Making Memes not HR violations

![Pasted image 20261128221037.png](/images/making-memes-not-hr-violations/pasted-image-20261128221037.png)
## Intro

This is the build log of a meme generator, a toy project that ended up being a great sandbox to learn about shipping AI-powered features and the many ways they can go wrong (or right).

And just to be clear, this is  *not* a tutorial, and definitely not career advice. But it is a  record of what worked what broke with a peppering of practical lessons thrown in for good measure

### But Why a Meme Generator?
The choice to build a meme generator came from someone suggested it at an AI exploration session being run by [UNSW Founders](https://unswfounders.com)  called [AI after Hours](https://startupcircle.org/event/ai-after-hours-afb84fe3-afb84fe3-fc99-4538-84bc-0b7de644993b) that I had been invited to by a friend and I had the classic thought, "how hard could it be?". Given this sessions was about exploring AI and how it could be used and applied, and to make it a little more interesting and different from my day job, I set a couple of guidelines for how I was going to build and work on the project. These were:
1. Copilot would be doing the work using which ever model happended to be flavour of the week. (Given how fast the model landscape moves I want to try a bunch of different models)
2. I chose the tech stack, and rough application design. I didn't want it just cranking out a React/TanStack app, with tailwind or ShadcnUi components or similar. A) because I am really far removed from the Frontend-web dev game, and b) given this was a toy project, I wanted something different. For this I chose **Golang, with the builtin http modules, [htmx](https://htmx.org) and [picocss](https://picocss.com)** with the goal of having minimal if not 0 front end code to worry about. 
3. It should support local generation  as well as using a provider, because I wanted to try models of all scales, and from all different labs and open source groups.
4. All Meme's should be in the classic format of a background image with text at the top and the bottom.
That's it, the output was a simple toy app and realistically I didn't expect to spend as long on it as I did, and I certainly didn't expect there to be as many opportunities to try things out as there ended up being.


## The Road to being Funny
### Version 1
Within a few rounds of back and forth with copilot I had a basic application together. A simple Single Page application, with a place to enter a prompt, show the generated images, and history of what had been generated. For the acutal  generation the backend shell'd out to ollama running on my M3 Macbook. [At the time](https://ollama.com/blog/image-generation) (and I think even now) only the mac version of ollama support image generation, and it only really supported 2 models. I picked [Flux.2 Klein](https://huggingface.co/black-forest-labs/FLUX.2-klein-9B) as their [announcement post](https://ollama.com/blog/image-generation) suggested it did better with text. It's worth pointing out post isn't a critique of models, or which performs best, or which run time gets the most Tokens/s on a mac, others have covered that in far more detail. But what it will touch on is how I made the most of what I chose to use.

Roughly the application worked as follows:
```mermaid
sequenceDiagram

FrontEnd->>Backend: Users Prompt/concept for a meme
Backend->> Ollama: run x/flux2-klein "Create a meme based on the following concept X"
Ollama->>Backend: Image file
Backend->>DB: Store prompt, file name and location
backend->>FrontEnd: Return generated image, and refresh history



```

This version worked ok, and that's being generous when I look back at it now. But at the time, it was enough that I ended up sharing the code and how I had worked with copilot to generate it within the session.

There were however quite a few issues with that approach, aside form the generation times which could often be in the order of a minute or so. Quite often the model would try and add text to the image and fail miserably. Whilst I'm sure it is possible to get good text from an image model, I certainly wasn't succeeding. 

### Version 2 - Breaking the problem down.
The more I thought about it the more I realised I had been asking the image model to do way more than a) it was designed to do, and b) it was big enough to handle.  I was effectively asking it to:
1. Write a joke based on an idea,
2. Come up with a setup and a punch line
3. come up with an image that matched
4. Render it all 
5. Make no Mistakes

Once I realised this was all too much for a 9B diffusion model that was expecting to just generate a scene. I split the problem in two, I would use an LLM to generate the text and form the basis of the joke, and the image model to just create a background that I could overlay the text on top of.
As part of this change, and now making two model calls not one, I added a feature to the UI to allow me to modify the _system prompt_ being used for each generation.  (I use the term system prompt loosely here, at least in comparison to later in the article). For the image model I explicitly included instructions not include any text within the image. Ideally I would have included these as a negative prompt to the diffusion model, but I seemed to do ok with just telling it not to include text. This resulted in the following approach:

```mermaid
sequenceDiagram

actor User
participant web as FrontEnd
participant api as Backend
participant img as Image Model
participant llm as Language Model
participant DB@{ "type" : "database" }
User->>web: Submit meme Idea
web->>api: Users Prompt/concept for a meme
api->>img: Request to generate image to use for the background based on the idea
img->>api: Image file
api->> llm: Request to generate meme text
llm->>api: Image text in Json
api->>DB: Store prompt, image text, file name and location
api->>User: Return generated image with text overlayed, and refresh history

```



This approach immediately improved the overal quality of both the images and the resulting memes. The joke had a more classic setup/punchline and the images that were being produced were cleaner, with less visual artifacts and glitches. This version lasted quite a while and for months I would spin it up every now and then and generate an amusing image, share it in slack and call it a day.

### Version 2.5 - The call of the frontier
After a while I grew curious about what other models could generate and if they would lead to either a) better images, or b) better constructed jokes. This eventually lead to me deciding to explore paid models to answer the question, are you really getting what you pay for at this cale. Rather than chose any specific provider or lab, I went with [openrouter](https://openrouter.ai) as it gave me access to a wide array of text and image models that I could swap in and out. After couple of agent sessions, one to refactor the backend to allow for mutliple generation modes and another to actually do the work of supporting openrouter, and allowing for the model to be configurable, the result was something like this:


```mermaid
sequenceDiagram

actor User
participant web as FrontEnd
participant api as Backend
participant img as Image Model
participant llm as Language Model
participant or@{ "type" : "boundary" } as OpenRouter
participant DB@{ "type" : "database" }
User->>web: Submit meme Idea
web->>api: Users Prompt/concept for a meme
api->>DB: get config
DB->>api:  current system prompts, models and generation mode
alt Ollama Generation Mode
api->>img: Request to generate image to use for the background based on the idea
img->>api: Image file
api->> llm: Request to generate meme text
llm->>api: Image text in Json
else Open Router
api->>or: Request to generate image to use for the background based on the idea
or->>api: Image file
api->> or: Request to generate meme text
or->>api: Image text in Json
end
api->>DB: Store prompt, image text, generation mode, file name and location
api->>User: Return generated image with text overlayed, and refresh history

```

I was immediately impressed at the step up in quality and how cheap it ended up being to run. I think to date I've spent less than $10 USD through open router on this project, despite some enthusiastic users that we'll come to later.

![Pasted image 20261129073923.png](/images/making-memes-not-hr-violations/pasted-image-20261129073923.png)

However this did lead me to think about how I could optimise the generation to improve both the token efficiency and reduce the number of failed images.

## You get what you measure
Before I could optimise anything I needed a baseline and a way of measuring this. For this I chose LangFuse to provide some level of observability into what was coming back from OpenRouter, and the various models. Initially I focused on token spend, as I now had a way of monitoring both the tokens in and out for the text generation, this also allowed me to track the system prompts I was using against the results they were producing. This allowed me to iterate on the system prompt to determine what affect (or should that be effect) each change had, but it was still largely based on vibes. Up to this point this is still effectively [Zero-shot generation](https://learn.microsoft.com/en-us/dotnet/ai/conceptual/zero-shot-learning) . Whilst I did have strict instructions (at least for the text generation) on how to return the result as I wanted to ensure it returned JSON such that I could overlay the text. I hadn't provided it with many examples of what would be a "Good" set of captions. 
This approach did lead to some improvement at least in my opinion in the quality of the memes being generated, but it also lead me to thinking that there had to be a better way.



### Marking your own homework
![Pasted image 20261129075821.png](/images/making-memes-not-hr-violations/pasted-image-20261129075821.png)


Using LLMs as a Judge is built into tools like [Langfuse](https://langfuse.com) and [Arize Phoenix](https://arize.com), where you can provide them a short grading scale and they can make an assessment of the input and the resulting output and evaluate them against the criteria. So I took the history of meme's I'd generated up to this point, gave them all a rating and then ran them through an LLM evaluation with using the following grading scale:

| Grade | Description                                                                                                                                                                                               |
| ----- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 0     | Incoherent / Broken: Unreadable graphics, corrupt formatting, or total gibberish with no discernible premise.                                                                                             |
| 1     | Failed Attempt: An identifiable subject exists, but formatting errors, illegible typography, or severe misdirection make the intent indecipherable.                                                       |
| 2     | Crude / Low-Effort Draft: A recognizable premise or basic pun is present, but execution is noticeably amateurish—plagued by messy visual cutouts, disjointed reading flow, or jarring layout compromises. |
| 3     | Literal & Flat: Clean enough to read, but simply labels obvious elements or states a plain observation without comedic subversion or punchline.                                                           |
| 4     | Stale Template Rehash: Competent layout, but uses tired internet tropes or predictable setups with zero fresh perspective.                                                                                |
| 5     | Functional / Standard: Solid text-image synergy and clean readability; delivers a mild, predictable chuckle with standard execution.                                                                      |
| 6     | Sharp & Relatable: Well-composed visual punchline with natural comedic timing and strong audience resonance.                                                                                              |
| 7     | Clever Subversion: Seamless graphic integration with a multi-layered or unexpected twist that elevates a simple concept.                                                                                  |
| 8     | High Craft / Polish: Exceptional visual design combined with razor-sharp wit, biting satire, or flawless comedic economy.                                                                                 |
| 9     | Peak Cultural Artifact: Impeccably constructed, instantly iconic, and layered with nuanced satire that defines its genre.                                                                                 |


After passing the back catalog of generations through to see how they scored, to then passing every meme through it for a week or so I quickly learned 2 things. 
1. I was spending twice as much per generation on evaluating it as I was making it.
2. Coming up with a good set of evaluation criteria was surprisingly difficult to really grade memes and determine what makes one instantly great/ funny, but I feel that's venturing too far into the philosophical for me.

The cost was one of the main concerns, given this is was meant to be a toy project. Had this been a large enterprise it might have been tolerable to run this approach through some kind of hypercare period after deployment to iron out any day 1 bugs. Then dropping back to sampling a much smaller rate to ensure that model changes, or updates to prompts/implementations didn't have an adverse impact on the results/ quality.  But for this project I decided to abandon using an LLM.

#### Judging, but for cheap?
It was right around this time TypeSafe had launched there new Jev Decision model, which from the marketing suggested that the output was too cheap to measure. Excellent, I thought this is exactly what I needed. Even better it was available  through openrouter and similar decision models were available through ollama as well, keeping with my local generation restriction from earlier.
So I through together a quick script to pass both the grading rubric, and the image to the decisions models to see what they came up with, and the results were both confusing and underwhelming. With my initial rubric above, most things came out as 5 or a 6, with a few dipping below where the image was broken. This is not unsruprising, to get something like a 9, you need  a concept and interplay between the text and the images and my approach didn't have that. My approach or splitting the generation in two to work around the limitations of the models was equivalent of asking two different people to build the front and back half of a car and welding them together; with careful instruction you might get something drivable, but it's not going to be considered a master piece.
That's fine I thought so I downloaded a number of classic memes such as __this is fine__ and a selection from r/dankmemes and passed them through it. Expecting things like __this is fine__ to score highly and still it barely managed a 6. I tried multiple different scoring approaches, and ways to improve the grading scheme to get what I thought should be a the right score. Even passing the image, the prompt and the output of the decision model to an LLM such as Claude Opus to determine how to adjust the scoring in order to get the results I was looking for. But ultimately I was unsuccessful. 
For example for the same __this is fine__ image, using the same scoring rubric, I got the following results, when really given it's impact and noteriaty i would have expected an 8 or above:

| Model             | runtime/provider | Score |
| ----------------- | ---------------- | ----- |
| TypeSafe/Jev1.14  | OpenRouter       | 7.95  |
| Liquid/d1.2       | OpenRouter       | 7.89  |
| "vllm-sr/d3-mini" | Local            | 6.08  |
Whilst the fact that Decision models return only the answer allows them to be fast and cost effective, the trade off is they are effectively black boxes, so if it doesn't score the way you expect or make the decision you through it would your effectively left guessing. This is certainly and area in which I need to spend a little more time refining which types of decisions and uses cases they're good for, because this wasn't it.

## The `(Bald Guy)` epidemic
After a while I self-hosted the meme generator and opened it up to a few friends via cloudflare access. This was because I'd told them about it so often they'd started to ask if they could try it for them selves.  Initially the first few days saw a couple of additional generation, then once they got the hang of it things really ramped up. Unexpectedly one of them realised that they could put a likeness of themselves into the generation without impacting the joke by adding `(Bald Guy)` to literally every prompt, for example:

![Screenshot 2026-12-06 at 10.40.08 am.png](/images/making-memes-not-hr-violations/screenshot-2026-12-06-at-10.40.08-am.png)

Whilst this did provide some amusing generations and it became clear which users was driving the most spend. It did start to raise the question of cost control. For this I had loaded up Open router with some credits, so I wasn't worried about bill shock, but I did want to maximise  laughs/ per dollar. This led to both reviving the local generation and scouring open router for the cheapest image generation models that provide good results.  This led to the current set of models being [Ling 3.0 Flash from inclusionAI](https://openrouter.ai/inclusionai/ling-3.0-flash) and [Seedream 5.0 Flash by ByteDance](https://openrouter.ai/bytedance-seed/seedream-5.0-flash). 

# Lessons Learnt
From building and playing about with this project here are the top things I've learnt:
1. Build guardrails early, users will try random things.
2. Eval and observability are key for both quality of generation, but also optimising token spend
3. Decisions models are great where there is a well defined criteria, but they still need monitoring and evaluation.
4. Don't be afraid of models from smaller labs, whilst Claude Opus can do everything; your wallet will thank you for only using it for the hard stuff.
5. Using local models is fine, as long as you give them a sufficiently detailed explanation of the task.
6. 
![Pasted image 20261206110526.png](/images/making-memes-not-hr-violations/pasted-image-20261206110526.png)








