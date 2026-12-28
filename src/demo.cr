# Command-line demo for ARA 5762 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5762"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5762.summary(lang)
puts Ara5762.privacy_note(lang)
puts
puts "== Ideas =="
Ara5762::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5762.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5762.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5762.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5762::Task.new("venue", true), Ara5762::Task.new("cake")]
guests = [Ara5762::Guest.new("Ana", 1, true), Ara5762::Guest.new("Bob", 1)]
moments = [Ara5762::Moment.new("19:00", "arrival"), Ara5762::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5762.tasks_done(tasks)}/#{tasks.size} (#{Ara5762.progress(Ara5762.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5762.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5762.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5762.budget_share(195.5, guests.size)}"
puts Ara5762.retrospective(moments, lang)
puts Ara5762.welcome("Allyson", lang)
