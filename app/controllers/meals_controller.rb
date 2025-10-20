require_relative "../views/meal_view"

class MealsController
  def initialize(meal_repository)
    @meal_repository = meal_repository
    @meal_view = MealView.new
  end

  def list
    display_meals
  end

  def add
    # Ask the view to ask the user for a name
    name = @meal_view.ask_for("name")
    # Ask the view to ask the user for a price
    price = @meal_view.ask_for("price").to_i
    # Make an instance of meal
    meal = Meal.new(name: name, price: price)
    # ask the repository to store the instance (in the array/csv)
    @meal_repository.create(meal)
  end

  def edit
	  display_meals
	  index = @meal_view.ask_for('number').to_i - 1
	  meal = @meal_repository.all[index]
	  meal.name = @meal_view.ask_for('new name')
	  meal.price = @meal_view.ask_for('new price').to_i
	  @meal_repository.update
	end

	def destroy
	  display_meals
	  index = @meal_view.ask_for('number').to_i - 1
	  @meal_repository.destroy(index)
	end

  private

  def display_meals
    meals = @meal_repository.all
    @meal_view.display(meals)
  end
end
