require_relative 'event'
require_relative 'event_router'
require_relative 'console_handler'
require_relative 'file_handler'
require_relative 'html_handler'

router = EventRouter.new
router.register(ConsoleHandler.new)
router.register(FileHandler.new)
router.register(HtmlHandler.new)

loop do
  puts ""
  puts "=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"
  puts ""
  print "Choose an option: "
  choice = gets.chomp.to_i

  if choice == 5
    puts "Goodbye!"
    break
  end

  if choice == 1
    type = "WORK"
  elsif choice == 2
    type = "STUDY"
  elsif choice == 3
    type = "EXERCISE"
  elsif choice == 4
    type = "MEAL"
  else
    puts "Invalid choice."
    next
  end

  print "Description: "
  description = gets.chomp

  print "Duration (minutes): "
  duration = gets.chomp.to_i

  event = Event.new(type, description, duration)
  router.dispatch(event)
end
