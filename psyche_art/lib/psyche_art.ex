defmodule PsycheArt do
  @moduledoc """
  Documentation for `PsycheArt`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> PsycheArt.hello()
      :world

  """

  @shapes ["◢", "◣", "◤", "◥", "×", "◎", "◆", "▲", "▼", "■", "Code", "★", "✴︎"]

  @colors [31, 32, 33, 34, 35, 36, 37, 91, 92, 93, 94, 95, 96]

  def start do
    IO.write("\e[2J\e[?25l]]")

    draw_loop()
  end

  defp draw_loop do
    row = :rand.uniform(30)
    col = :rand.uniform(80)
    color = Enum.random(@colors)
    shape = Enum.random(@shapes)

    IO.write("\e[#{row};#{col}H\e[#{color}m#{shape}")

    Process.sleep(20)

    draw_loop()
  end

end
