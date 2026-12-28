# Command-line demo for ARA 5626 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5626"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5626.summary(lang)
puts Ara5626.privacy_note(lang)
puts
puts "== Ideas =="
Ara5626::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5626.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5626.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5626.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5626::Task.new("venue", true), Ara5626::Task.new("cake")]
guests = [Ara5626::Guest.new("Ana", 1, true), Ara5626::Guest.new("Bob", 1)]
moments = [Ara5626::Moment.new("19:00", "arrival"), Ara5626::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5626.tasks_done(tasks)}/#{tasks.size} (#{Ara5626.progress(Ara5626.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5626.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5626.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5626.budget_share(195.5, guests.size)}"
puts Ara5626.retrospective(moments, lang)
puts Ara5626.welcome("Allyson", lang)
