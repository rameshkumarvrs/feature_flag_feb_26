# lib/feature_flags.rb
module FeatureFlags
  def self.enabled?(key)
    enable_feature.enabled?(key)
  end

  def self.enable_feature
    @enable_feature ||= EnableFeature.new
  end
end
