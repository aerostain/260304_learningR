mpg %>% str()

mpg$year %<>% as.factor()
mpg$cyl %<>% as.factor()
mpg$cyl %>% cro()

mpg %<>% mutate(cyl = fct_collapse(cyl, "8" = "5"))

a <-
  mpg %>%
  ggplot(aes(cyl, fill = year)) +
  geom_bar(position = "dodge")

b <-
  mpg %>%
  ggplot(aes(year, fill = cyl)) +
  geom_bar(position = "dodge")

grid.arrange(a, b, ncol = 1)
