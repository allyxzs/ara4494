# Command-line demo for ARA 4494 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4494"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4494.summary(lang)
puts Ara4494.privacy_note(lang)
puts
puts "== Ideas =="
Ara4494::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4494.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4494.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4494.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4494::Task.new("venue", true), Ara4494::Task.new("cake")]
guests = [Ara4494::Guest.new("Ana", 1, true), Ara4494::Guest.new("Bob", 1)]
moments = [Ara4494::Moment.new("19:00", "arrival"), Ara4494::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4494.tasks_done(tasks)}/#{tasks.size} (#{Ara4494.progress(Ara4494.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4494.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4494.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4494.budget_share(195.5, guests.size)}"
puts Ara4494.retrospective(moments, lang)
puts Ara4494.welcome("Allyson", lang)
