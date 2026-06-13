require_relative 'handler'

class ConsoleHandler < Handler
  def handle(event)
    puts ""
    puts event.to_s
    puts "Done."
  end
end
