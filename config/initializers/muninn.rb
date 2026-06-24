Muninn.configure do |config|
  config.redis = Redis.new(url: ENV.fetch("REDIS_URL", "redis://localhost:6379/0"))

  config.default_scope_name = "tenant"
  config.current_scope_id = -> { 1 }
  config.current_user_id = -> { nil }
  config.all_scope_ids = -> { [1] }
  config.version_ttl = 1.day
end

ActiveSupport::Notifications.subscribe(/\.muninn/) do |event|
  Rails.logger.debug "[MUNINN] #{event.name}: #{event.payload.inspect}"
end
