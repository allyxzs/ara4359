# Command-line demo for ARA 4359 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4359"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4359.summary(lang)
puts Ara4359.privacy_note(lang)
puts
puts "== Ideas =="
Ara4359::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4359.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4359.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4359.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4359::Task.new("venue", true), Ara4359::Task.new("cake")]
guests = [Ara4359::Guest.new("Ana", 1, true), Ara4359::Guest.new("Bob", 1)]
moments = [Ara4359::Moment.new("19:00", "arrival"), Ara4359::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4359.tasks_done(tasks)}/#{tasks.size} (#{Ara4359.progress(Ara4359.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4359.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4359.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4359.budget_share(195.5, guests.size)}"
puts Ara4359.retrospective(moments, lang)
puts Ara4359.welcome("Allyson", lang)
