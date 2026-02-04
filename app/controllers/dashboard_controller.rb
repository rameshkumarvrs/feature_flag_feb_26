class DashboardController < ApplicationController
  def index
    if FeatureFlags.enabled?(:new_dashboard)
      render :new
    else
      render :old
    end
  end
end
