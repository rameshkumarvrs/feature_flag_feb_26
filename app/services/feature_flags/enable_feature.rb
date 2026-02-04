# app/services/feature_flags/engine.rb
module FeatureFlags
  # This method is used for the Enable and disable functionality core logics
  class EnableFeature
    def initialize(repository: Repository.new)
      @repository = repository
    end

    def enabled?(key)
      feature = @repository.find(key)
      Decision.new(feature).enabled?
    end
  end
end
