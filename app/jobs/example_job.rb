class ExampleJob < ApplicationJob
  queue_as :default

  def perform(name, count)
    # Do something later
    puts "pachela pudungi daa #{name}, #{count} times!"
  end
end
