## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----setup--------------------------------------------------------------------
library(clinChat)

## ----eval = FALSE-------------------------------------------------------------
# set.seed(42)
# trial_data <- data.frame(
#   subject_id = paste0("S", sprintf("%03d", 1:60)),
#   age = sample(18:85, 60, replace = TRUE),
#   sex = sample(c("Male", "Female"), 60, replace = TRUE),
#   arm = sample(c("Drug A", "Placebo"), 60, replace = TRUE),
#   response = sample(c("Responder", "Non-responder"), 60, replace = TRUE),
#   hemoglobin = round(rnorm(60, 13.5, 1.5), 1),
#   ae_term = sample(c("Headache", "Nausea", "Fatigue", "None"), 60, replace = TRUE)
# )
# 
# # Uses local Ollama by default (provider = NULL)
# chat <- create_clinical_chat(trial_data)
# 
# # Example questions
# # chat$chat("Summarize the dataset")
# # chat$chat("What is the response rate by treatment arm?")
# # chat$chat("Create a histogram of age")
# # chat$chat("Give me a demographics summary")
# # chat$chat("Summarize the adverse events")
# # chat$chat("Summarize the hemoglobin lab values")
# # chat$chat("Which variables have missing data?")

## ----eval = FALSE-------------------------------------------------------------
# # Explicitly use OpenAI
# chat_openai <- create_clinical_chat(
#   trial_data,
#   provider = "openai/gpt-4o-mini"
# )
# 
# # chat_openai$chat("Filter to subjects older than 65 and summarize")

## ----eval = FALSE-------------------------------------------------------------
# # Lab summary
# # chat$chat("Summarize the hemoglobin values")
# 
# # Treatment summary with response
# # chat$chat("Show treatment arm distribution and response rates")

## ----eval = FALSE-------------------------------------------------------------
# # Local (default)
# run_clinchat_app(trial_data, title = "Clinical Trial Explorer")
# 
# # Or with a cloud provider
# # run_clinchat_app(trial_data, provider = "openai/gpt-4o-mini")

