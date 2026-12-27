# Command-line demo for ARA 5224 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5224"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5224.summary(lang)
puts Ara5224.privacy_note(lang)
puts
puts "== Ideas =="
Ara5224::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5224.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5224.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5224.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5224::Task.new("venue", true), Ara5224::Task.new("cake")]
guests = [Ara5224::Guest.new("Ana", 1, true), Ara5224::Guest.new("Bob", 1)]
moments = [Ara5224::Moment.new("19:00", "arrival"), Ara5224::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5224.tasks_done(tasks)}/#{tasks.size} (#{Ara5224.progress(Ara5224.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5224.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5224.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5224.budget_share(195.5, guests.size)}"
puts Ara5224.retrospective(moments, lang)
puts Ara5224.welcome("Allyson", lang)
