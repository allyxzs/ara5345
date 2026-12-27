# Command-line demo for ARA 5345 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5345"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5345.summary(lang)
puts Ara5345.privacy_note(lang)
puts
puts "== Ideas =="
Ara5345::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5345.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5345.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5345.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5345::Task.new("venue", true), Ara5345::Task.new("cake")]
guests = [Ara5345::Guest.new("Ana", 1, true), Ara5345::Guest.new("Bob", 1)]
moments = [Ara5345::Moment.new("19:00", "arrival"), Ara5345::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5345.tasks_done(tasks)}/#{tasks.size} (#{Ara5345.progress(Ara5345.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5345.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5345.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5345.budget_share(195.5, guests.size)}"
puts Ara5345.retrospective(moments, lang)
puts Ara5345.welcome("Allyson", lang)
