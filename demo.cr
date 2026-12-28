# Command-line demo for ARA 5569 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5569"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5569.summary(lang)
puts Ara5569.privacy_note(lang)
puts
puts "== Ideas =="
Ara5569::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5569.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5569.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5569.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5569::Task.new("venue", true), Ara5569::Task.new("cake")]
guests = [Ara5569::Guest.new("Ana", 1, true), Ara5569::Guest.new("Bob", 1)]
moments = [Ara5569::Moment.new("19:00", "arrival"), Ara5569::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5569.tasks_done(tasks)}/#{tasks.size} (#{Ara5569.progress(Ara5569.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5569.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5569.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5569.budget_share(195.5, guests.size)}"
puts Ara5569.retrospective(moments, lang)
puts Ara5569.welcome("Allyson", lang)
