# Command-line demo for ARA 5340 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5340"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5340.summary(lang)
puts Ara5340.privacy_note(lang)
puts
puts "== Ideas =="
Ara5340::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5340.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5340.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5340.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5340::Task.new("venue", true), Ara5340::Task.new("cake")]
guests = [Ara5340::Guest.new("Ana", 1, true), Ara5340::Guest.new("Bob", 1)]
moments = [Ara5340::Moment.new("19:00", "arrival"), Ara5340::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5340.tasks_done(tasks)}/#{tasks.size} (#{Ara5340.progress(Ara5340.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5340.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5340.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5340.budget_share(195.5, guests.size)}"
puts Ara5340.retrospective(moments, lang)
puts Ara5340.welcome("Allyson", lang)
