# Load libraries & data
library(ggplot2)
library(pharmaverseadam)

adae <- pharmaverseadam::adae

# Plot 1 - AE severity distribution by treatment
Plot1 <- adae %>% ggplot(aes(x = ACTARM, fill = AESEV)) +
   geom_bar() +
   labs(
    title = "AE severity distribution by treatment",
    x = "Treatment Arm",
    y = "Count of AEs"
    )

#save as png
ggsave("plot1.png", plot = Plot1, width = 8, height = 6, dpi = 300)


# PLot 2 - Top 10 most frequent AEs
N <- n_distinct(adae$USUBJID)          # total patients

  ae_summary <-  adae %>%              #calculate freq and CI
    distinct(USUBJID, AETERM) %>%
    count(AETERM, name = "n_patients") %>%
    mutate(Percentage = (n_patients / N * 100)) %>%
    slice_max(n_patients, n = 10) %>%
    mutate(
      ci = map2(n_patients, N, ~ binom.test(.x, .y)$conf.int),
      lower = map_dbl(ci, 1) * 100,
      upper = map_dbl(ci, 2) * 100
    )


Plot2 <- ggplot(ae_summary, aes(x = Percentage, y = reorder(AETERM, Percentage))) +
  geom_point(size = 3) +
  geom_errorbar(aes(xmin = lower, xmax = upper), orientation = "y") +
  labs(title = "Top 10 Most Frequent Adverse Events",
       subtitle = "n = 225 subjects; 95% Clopper-Pearson CIs",
       x = "Percentage of Patients (%)", y = NULL)

#save as png
ggsave("plot2.png", plot = Plot2, width = 8, height = 6, dpi = 300)
