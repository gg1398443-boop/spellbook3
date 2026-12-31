Rails.application.config.middleware.use OmniAuth::Builder do
  provider :github, ENV["Ov23liwNSkrGPWpkUj76"], ENV["1d4ac4da0f2c73aae18c45bdfb96a9e48adf368b"]
end
