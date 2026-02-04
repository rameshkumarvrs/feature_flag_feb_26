# app/services/feature_flags/repository.rb

# I have Implemeted the repository pattern Here to seperate the business Logic from data access Logic
module FeatureFlags
  class Repository
    def find(key)
      FeatureFlag.find_by(key: key.to_s)
    end
  end
end
