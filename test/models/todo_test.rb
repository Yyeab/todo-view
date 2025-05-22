require "test_helper"

class TodoTest < ActiveSupport::TestCase
  test "should not save todo without title" do
    todo = Todo.new(completed: false)
    assert_not todo.save, "Saved the todo without a title"
  end

  test "should not save todo with short title" do
    todo = Todo.new(title: "Hi", completed: false)
    assert_not todo.save, "Saved the todo with a short title"
  end

  test "should save valid todo" do
    todo = Todo.new(title: "Buy groceries", completed: false)
    assert todo.save, "Failed to save valid todo"
  end
end

