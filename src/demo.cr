# Command-line demo for ARA 5455 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5455"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5455.summary(lang)
puts Ara5455.privacy_note(lang)
puts
puts "== Ideas =="
Ara5455::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5455.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5455.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5455.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5455::Task.new("venue", true), Ara5455::Task.new("cake")]
guests = [Ara5455::Guest.new("Ana", 1, true), Ara5455::Guest.new("Bob", 1)]
moments = [Ara5455::Moment.new("19:00", "arrival"), Ara5455::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5455.tasks_done(tasks)}/#{tasks.size} (#{Ara5455.progress(Ara5455.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5455.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5455.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5455.budget_share(195.5, guests.size)}"
puts Ara5455.retrospective(moments, lang)
puts Ara5455.welcome("Allyson", lang)
