# Instagram Social Relationship Analysis

**Five of 188 conversations accounted for 81.4% of my Instagram inbox.** Even after I removed the largest conversation, just 17 of the remaining 187 accounted for 80.8% of the remaining records.

[Download the HTML report](https://github.com/averyxie-225/instagram-interaction-analysis/raw/refs/heads/main/index.html) · [Read the Quarto source](instagram_analysis.qmd) · [Explore the original STAT 133 slides](early-analysis/README.md)

## Who restarted the conversation?

In one-to-one chats, I sent **49.4%** of the records but started **40.8%** of exchanges after a break of at least eight hours. Counting messages and counting restarts gave me different answers about how often I took the initiative. I also tested four- and twelve-hour breaks and repeated the analysis without the largest thread.

## What changed when I accounted for travel?

My most frequent hour for liking Stories shifted from **1 p.m. Pacific** to **3 p.m. local time**. The local peak held when I shifted travel times by 12 hours in either direction and when I excluded likes near travel dates.

## How the project developed

I started this UC Berkeley STAT 133 project by asking how often I liked a Story after seeing it. One account received 24 of my 34 Story likes in June 2025.

![One account’s monthly share of Story likes peaked at 70.6% in June 2025.](early-analysis/figures/monthly.png)

All 49 links in the viewing file pointed to Reels, so I couldn’t calculate a Story like rate. I analyzed the 1,155 recorded Story likes as actions and turned to the inbox to study two-way communication.

Using R, jsonlite, tidyverse and lubridate, I grouped 191 JSON files into 188 conversations and verified that all 48,441 records were preserved. Four files belonged to the largest conversation alone, which contained 30,513 records.

## What the data can tell us

From May 2024 through September 2026, I liked both Stories and posts from 64 accounts. Only six of 139 active one-to-one threads had a unique possible match to an account handle. I kept messaging and likes separate because those matches were unverified.

These results describe one personal export. The HTML report opens offline and includes expandable R code. Rendering the source requires the private export in `data/`. The raw export and message text are excluded from this repository.
