# Command-line demo for ARA 4308 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4308"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4308.summary(lang)
puts Ara4308.privacy_note(lang)
puts
puts "== Ideas =="
Ara4308::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4308.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4308.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4308.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4308::Task.new("venue", true), Ara4308::Task.new("cake")]
guests = [Ara4308::Guest.new("Ana", 1, true), Ara4308::Guest.new("Bob", 1)]
moments = [Ara4308::Moment.new("19:00", "arrival"), Ara4308::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4308.tasks_done(tasks)}/#{tasks.size} (#{Ara4308.progress(Ara4308.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4308.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4308.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4308.budget_share(195.5, guests.size)}"
puts Ara4308.retrospective(moments, lang)
puts Ara4308.welcome("Allyson", lang)
