require_relative 'handler'

class HtmlHandler < Handler
  def handle(event)
    lines = []
    if File.exist?("lifetrack.log")
      lines = File.readlines("lifetrack.log")
    end

    rows = ""
    i = 0
    while i < lines.length
      line = lines[i].strip
      rows += "      <tr><td>#{line}</td></tr>\n"
      i += 1
    end

    html = "<!DOCTYPE html>
<html>
<head>
  <title>LifeTrack Dashboard</title>
  <style>
    body { font-family: Arial, sans-serif; background: #111; color: #eee; padding: 30px; }
    h1 { color: #4fc3f7; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th { background: #222; padding: 10px; text-align: left; }
    td { padding: 10px; border-bottom: 1px solid #333; }
  </style>
</head>
<body>
  <h1>LifeTrack Dashboard</h1>
  <p>Total events: #{lines.length}</p>
  <table>
    <thead><tr><th>Event</th></tr></thead>
    <tbody>
#{rows}    </tbody>
  </table>
</body>
</html>"

    File.write("lifetrack.html", html)
  end
end
