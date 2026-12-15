top_clients <- read.csv("C:/Users/hamal/Desktop/DataWH/10_premiers_Client.csv", sep=",", header=TRUE)




library(ggplot2)
library(scales)
library(dplyr)




top_clients <- top_clients %>%
  arrange(desc(chiffre_affaires)) %>%
  mutate(
    rang = row_number(),
    highlight = ifelse(rang <= 3, "Top 3", "Autres")
  )



ggplot(top_clients,
       aes(x = reorder(client, chiffre_affaires),
           y = chiffre_affaires,
           fill = chiffre_affaires)) +
  
  geom_col(width = 0.7) +
  
  # Valeurs sur les barres
  geom_text(
    aes(label = paste0(formatC(chiffre_affaires, format = "f", big.mark = " ", digits = 0), " €")),
    hjust = -0.05,
    size = 4,
    fontface = "bold"
  ) +
  
  coord_flip() +
  
  # Dégradé de couleurs haut de gamme
  scale_fill_gradient(
    low = "#1F3A5F",   # bleu corporate
    high = "#D4AF37"   # or (performance)
  ) +
  
  scale_y_continuous(
    labels = label_number(big.mark = " "),
    expand = expansion(mult = c(0, 0.15))
  ) +
  
  labs(
    title = "Top 10 des clients par chiffre d’affaires",
    subtitle = "Clients stratégiques identifiés via le datawarehouse",
    x = NULL,
    y = "Chiffre d’affaires (€)",
    caption = "Source : Datawarehouse – Service Finances"
  ) +
  
  theme_minimal(base_size = 14) +
  
  theme(
    plot.title = element_text(face = "bold", size = 18),
    plot.subtitle = element_text(color = "grey40", size = 12),
    axis.text.y = element_text(face = "bold"),
    panel.grid.major.y = element_blank(),
    legend.position = "none",
    plot.caption = element_text(hjust = 0)
  )











