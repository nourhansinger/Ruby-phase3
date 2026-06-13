require_relative 'handler'

class EventRouter
  def initialize
    @handlers = []
  end

  def register(handler)
    @handlers.push(handler)
  end

  def dispatch(event)
    i = 0
    while i < @handlers.length
      @handlers[i].handle(event)
      i += 1
    end
  end
end
