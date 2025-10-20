require_relative 'base_view'

class BaseView
  def ask_for(something)
    puts "What is the #{something}?"
    gets.chomp
  end
end
