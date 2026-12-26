# Command-line demo for ARA 4403 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4403"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4403.summary(lang)
puts Ara4403.privacy_note(lang)
puts
puts "== Ideas =="
Ara4403::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4403.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4403.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4403.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4403::Task.new("venue", true), Ara4403::Task.new("cake")]
guests = [Ara4403::Guest.new("Ana", 1, true), Ara4403::Guest.new("Bob", 1)]
moments = [Ara4403::Moment.new("19:00", "arrival"), Ara4403::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4403.tasks_done(tasks)}/#{tasks.size} (#{Ara4403.progress(Ara4403.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4403.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4403.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4403.budget_share(195.5, guests.size)}"
puts Ara4403.retrospective(moments, lang)
puts Ara4403.welcome("Allyson", lang)
