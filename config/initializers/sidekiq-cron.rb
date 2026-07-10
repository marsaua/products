Sidekiq::Cron::Job.load_from_hash(
  "generate_all_related_products" => {
    "cron" => "0 * * * *",
    "class" => "GenerateAllRelatedProductsJob"
  }
)
