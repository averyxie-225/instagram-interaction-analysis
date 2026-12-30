# Run from early-analysis/ with a private Instagram export in data/.
# schedule and selected_account are private inputs from the original slides.
library(tidyverse)
library(jsonlite)
library(lubridate)

analyze <- function(schedule, selected_account) {
  paths <- list.files("data", recursive = TRUE)
  inventory <- tibble(format = c("json", "csv", "mp4", "jpg")) |>
    mutate(files = map_int(format, function(ext) sum(endsWith(paths, paste0(".", ext)))))
  events <- fromJSON("data/your_instagram_activity/story_interactions/story_likes.json",
                     flatten = TRUE) |>
    unnest(label_values, keep_empty = TRUE) |>
    mutate(time = with_tz(as_datetime(timestamp), "US/Pacific")) |>
    filter(label == "URL") |>
    mutate(account = str_replace(value, ".*stories/", ""),
           account = str_replace(account, "/.*", ""))
  timing <- events |>
    count(day = wday(time, label = TRUE), hour = hour(time)) |>
    complete(day, hour = 0:23, fill = list(n = 0L))
  top <- events |> count(account, sort = TRUE) |> slice_head(n = 10) |>
    transmute(rank = row_number(), n)
  term <- events |>
    filter(time >= ymd("2026/08/26", tz = "US/Pacific")) |>
    mutate(day = wday(time, label = TRUE), clock = hour(time) + minute(time)/60,
           event_id = row_number())
  overlaps <- term |>
    inner_join(schedule, by = "day", relationship = "many-to-many") |>
    filter(clock >= start, clock <= end)
  by_course <- overlaps |> count(course, sort = TRUE) |>
    transmute(course_rank = row_number(), n)
  monthly <- events |>
    mutate(month = floor_date(as.Date(time, tz = "US/Pacific"), "month"),
           chosen = str_detect(account, fixed(selected_account))) |>
    group_by(month) |>
    summarise(total = n(), likes = sum(chosen), share = mean(chosen))
  list(inventory = inventory, timing = timing, top = top, by_course = by_course,
       term_likes = nrow(term), during = n_distinct(overlaps$event_id),
       monthly = monthly)
}

plot_results <- function(x) {
  dir.create("figures", showWarnings = FALSE)
  save_chart <- function(name, p, height = 4) {
    p <- p + theme_minimal(base_size = 13) +
      theme(panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"),
            plot.title.position = "plot", text = element_text(colour = "#233456"),
            legend.position = "bottom", plot.margin = margin(14, 18, 12, 14))
    ggsave(file.path("figures", paste0(name, ".png")), p, width = 9,
           height = height, dpi = 150, bg = "white")
  }
  save_chart("timing", ggplot(x$timing, aes(hour, fct_rev(day), fill = n)) +
    geom_tile(colour = "white") +
    scale_fill_gradient(low = "#f3effa", high = "#532693") +
    scale_x_continuous(breaks = seq(0, 23, 2)) +
    labs(title = "When I liked Stories", x = "Hour in Pacific time", y = NULL, fill = "Likes"))
  save_chart("accounts", ggplot(x$top, aes(n, factor(rank, levels = 10:1))) +
    geom_col(fill = "#bc4578", width = 0.72) +
    geom_text(aes(label = n), hjust = -0.3) +
    scale_x_continuous(expand = expansion(mult = c(0, .1))) +
    labs(title = "The ten accounts whose Stories I liked most", x = "Story likes",
         y = "Account rank"), 4.5)
  save_chart("monthly", ggplot(x$monthly, aes(month, share)) +
    geom_col(width = 24, fill = "#6243a3") +
    scale_x_date(date_breaks = "4 months", date_labels = "%b %Y") +
    scale_y_continuous(labels = scales::label_percent()) +
    labs(title = "One account’s share of my Story likes", y = NULL, x = NULL))
}
