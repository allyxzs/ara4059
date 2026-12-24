# Command-line demo for ARA 4059 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4059"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4059.summary(lang)
puts Ara4059.privacy_note(lang)
puts
puts "== Ideas =="
Ara4059::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4059.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4059.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4059.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4059::Task.new("venue", true), Ara4059::Task.new("cake")]
guests = [Ara4059::Guest.new("Ana", 1, true), Ara4059::Guest.new("Bob", 1)]
moments = [Ara4059::Moment.new("19:00", "arrival"), Ara4059::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4059.tasks_done(tasks)}/#{tasks.size} (#{Ara4059.progress(Ara4059.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4059.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4059.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4059.budget_share(195.5, guests.size)}"
puts Ara4059.retrospective(moments, lang)
puts Ara4059.welcome("Allyson", lang)
