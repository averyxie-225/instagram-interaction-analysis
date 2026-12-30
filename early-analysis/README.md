# First exploration · When and whose Stories did I like?

*Avery Xie · UC Berkeley STAT 133 · Your Life in Data, Part 2*

I started with a question I could answer from my Instagram export alone. When did I tap the heart on a Story, and how often did I return to the same accounts?

This is a privacy-edited reconstruction of the Instagram section of my original slides. I reran the analysis with account names and courses hidden. The charts use the original counts.

## What was in the export?

I counted 293 JSON files, 495 MP4s, 1,352 JPGs and no CSVs. I unpacked the nested fields in the Story likes file and kept the URL entry for each like. That gave me **1,155 likes from April 2024 through October 2026**.

## When did I like Stories?

I converted the timestamps to Pacific time and counted likes for each combination of weekday and hour. The busiest cell was Sunday from 1 to 2 p.m., with 30 likes across the export.

![Heatmap of Story likes by weekday and Pacific hour. Sunday at 1 p.m. has the highest count.](figures/timing.png)

I spend part of the year in other time zones. A like at 1 p.m. Pacific could have happened late at night where I was. That made me cautious about using the heatmap to describe my daily routine.

## Whose Stories did I like most?

I extracted the account from each Story URL, counted likes by account and ranked the totals. The first two accounts received 170 and 159 likes. Together they accounted for 329 of 1,155 likes, or **28.5%**. The third received 43.

![Horizontal bar chart showing the ten most frequently liked accounts by anonymous rank, from 170 to 24 likes.](figures/accounts.png)

## Did any likes fall during class?

I joined each like from August 26, 2026 onward to my weekly schedule by weekday, then checked whether the time fell between a class’s start and end. Four of the 24 likes in that period overlapped a scheduled class.

| Class, ranked by overlaps | Likes during scheduled time |
| --- | ---: |
| 1 | 2 |
| 2 | 1 |
| 3 | 1 |

The schedule tells me when a class was supposed to meet. It can’t tell me whether I was there or whether class met that day.

## Did one account’s share change over time?

For each month with activity, I divided the number of likes I gave one account by all my Story likes that month. I liked this account’s Stories in 25 of 29 active months. In June 2025, it accounted for **24 of my 34 likes (70.6%)**.

![Monthly share of Story likes for a single anonymous account. The highest share occurs in June 2025.](figures/monthly.png)

Months with no likes have no defined share. The first and last months cover only part of the month.

## What could Instagram infer?

The export showed which accounts I interacted with regularly. I was less confident about what the timestamps revealed about my habits. I was also surprised to find records of ads I’d seen and my ad preferences, which made me question how much of that history I wanted Instagram to keep.

## How the question changed

The June spike made me wonder whether I had seen more Stories from that account or liked a larger fraction of what I saw. Those explanations look identical in a file of likes. To tell them apart, I needed a viewing history that covered the same Stories. [The next analysis](../README.md#how-the-project-developed) explains what I found when I checked the viewing file and how I moved on to conversations.

---

[View the adapted R code](analysis.R). Running it requires the private export under `data/`, a schedule with weekday labels and decimal start and end hours, and the selected account name. From this directory, source the script and call `plot_results(analyze(schedule, selected_account))`. The public version omits the raw row preview, account names, timetable and unrelated course example.
