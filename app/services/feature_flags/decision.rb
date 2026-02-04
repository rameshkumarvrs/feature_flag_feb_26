# I have written Decision Logic Here for checking the enablity/Disablity

module FeatureFlags
  class Decision
    def initialize(feature)
      @feature = feature
    end

    def enabled?
      return false unless @feature
      @feature.enabled?
    end
  end
end