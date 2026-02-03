defmodule TiltTestWeb.PageController do
  use TiltTestWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
