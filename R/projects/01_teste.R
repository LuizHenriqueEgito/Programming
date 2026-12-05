# libraries
library(tidyverse)
library(rstatix)

url <- "https://raw.githubusercontent.com/datasciencedojo/datasets/master/titanic.csv"
df <- read_csv(url)
df
# Limpeza
df_clean <- df %>%
  filter(!is.na(Age)) %>%
  mutate(Survived = factor(Survived, labels = c("Nao_Sobreviveu", "Sobreviveu")))

# 1. Estatísticas descritivas
estatisticas <- df_clean %>%
  group_by(Survived) %>%
  summarise(
    n = n(),
    media_idade = mean(Age),
    mediana_idade = median(Age),
    dp_idade = sd(Age),
    erro_padrao = dp_idade / sqrt(n),
    min_idade = min(Age),
    max_idade = max(Age),
    .groups = "drop"
  )

cat("📊 Estatísticas Descritivas:\n")
print(estatisticas)

# 2. Testes de premissas

# Normalidade
normalidade <- df_clean %>%
  group_by(Survived) %>%
  shapiro_test(Age)

cat("\n📈 Teste de Normalidade (Shapiro-Wilk):\n")
print(normalidade)

# Levene
homogeneidade <- df_clean %>%
  levene_test(Age ~ Survived)

cat("\n🎯 Teste de Homogeneidade de Variâncias (Levene):\n")
print(homogeneidade)

# 3. Teste de hipótese (Welch)
teste_hipotese <- t.test(Age ~ Survived, data = df_clean)

cat("\n🔬 Resultado do Teste de Hipótese:\n")
print(teste_hipotese)

# 4. Tamanho do efeito (Cohen's d com rstatix)
tamanho_efeito <- df_clean %>%
  cohens_d(Age ~ Survived)

cat("\n📏 Tamanho do Efeito:\n")
print(tamanho_efeito)

# 5. Interpretação
interpretacao <- function(teste, cohen) {
  
  cat("\n", paste(rep("=", 60), collapse = ""), "\n")
  cat("📋 INTERPRETAÇÃO DOS RESULTADOS\n")
  cat(paste(rep("=", 60), collapse = ""), "\n")
  
  p_valor <- teste$p.value
  d_valor <- cohen$effsize
  
  # Significância
  significancia <- case_when(
    p_valor < 0.001 ~ "altamente significativo (p < 0.001)",
    p_valor < 0.01  ~ "muito significativo (p < 0.01)",
    p_valor < 0.05  ~ "significativo (p < 0.05)",
    TRUE ~ "não significativo (p > 0.05)"
  )
  
  cat("\n✅ Resultado:", significancia, "\n")
  cat("📊 p-valor:", round(p_valor, 4), "\n")
  
  if (p_valor < 0.05) {
    cat("\n🚨 Rejeitamos H0\n")
    cat("Existe diferença de idade entre os grupos\n")
    
    cat("\n📏 Cohen's d:", round(d_valor, 3), "\n")
    
    interpretacao_d <- case_when(
      abs(d_valor) < 0.2 ~ "muito pequeno",
      abs(d_valor) < 0.5 ~ "pequeno",
      abs(d_valor) < 0.8 ~ "médio",
      TRUE ~ "grande"
    )
    
    cat("Efeito:", interpretacao_d, "\n")
    
  } else {
    cat("\n✅ Não rejeitamos H0\n")
  }
  
  cat("\n🎯 IC 95%:",
      round(teste$conf.int[1], 2), "até",
      round(teste$conf.int[2], 2), "\n")
}

interpretacao(teste_hipotese, tamanho_efeito)

# 6. Visualização final
df_clean %>%
  ggplot(aes(x = Survived, y = Age, fill = Survived)) +
  geom_boxplot(alpha = 0.7) +
  stat_summary(fun = mean, geom = "point", shape = 18, size = 4, color = "white") +
  scale_fill_manual(values = c("#D32F2F", "#388E3C")) +
  labs(
    title = "Idade vs Sobrevivência",
    subtitle = paste("p =", round(teste_hipotese$p.value, 4)),
    x = "",
    y = "Idade"
  ) +
  theme_minimal() +
  theme(legend.position = "none")