require_relative 'handler'

class FileHandler < Handler
  def handle(event)
    file = File.open("lifetrack.log", "a")
    file.puts event.to_s
    file.close
  end
end
