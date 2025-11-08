defmodule EhrnestinhoiiBotTest do
  use ExUnit.Case
  doctest EhrnestinhoiiBot

  test "greets the world" do
    assert EhrnestinhoiiBot.hello() == :world
  end
end
