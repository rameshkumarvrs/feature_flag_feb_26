class SendMessageJob < ApplicationJob
  queue_as :default

  def perform(name, count)
    
    users = ["ramesh@gmail.com", "rameshcse39@gmail.com", "ramesh.kd007@gmail.com"]

     users.each do |user|
      # Example: Calling a service or sending mail
      NotificationMailer.reminder(user).deliver_now
      # OR: user.notify("Your message")
    end


  end
end
