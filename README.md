# Instagram Social Relationship Analysis

**One conversation accounted for 63% of my Instagram message records.** I only saw how much it mattered after combining four JSON files into a single thread.

I started this UC Berkeley STAT 133 project with a question about Story likes. How often did I like a Story after seeing it? All 49 links in the viewing file pointed to Reels, so dividing likes by views would have given me a misleading rate. I kept the 1,155 Story likes as a record of activity and turned to the inbox to study two-way communication.

## From files to conversations

I used R, jsonlite, tidyverse and lubridate to inspect nested records, check timestamps and group message files by conversation. I verified that all 48,441 records survived the aggregation.

| Inbox measure | Count |
| --- | ---: |
| Message files | 191 |
| Conversations | 188 |
| Records in the largest conversation | 30,513 |
| Records in the other 187 combined | 17,928 |

## What I plan to investigate next

I’ll measure how many conversations account for 80% of messages, then repeat the calculation with the largest thread removed. In one-to-one chats, I’ll compare my share of messages with how often I restart an exchange after a long pause.

I also want to compare repeat engagement across Stories and posts. I’ll only connect these patterns to messages where I can verify the account match. If there’s enough comparable data, I’ll explore whether accounts cluster by interaction frequency and reciprocity.

## Read the report

[Download the self-contained HTML report](https://github.com/averyxie-225/instagram-interaction-analysis/raw/refs/heads/main/index.html) and open it in a browser to expand the R code, or [read the Quarto source](instagram_analysis.qmd) on GitHub.

This portfolio edition stops at the first concentration finding. The raw export, message text and account identifiers stay private. The HTML works offline. Running the source requires the private export in `data/`.
