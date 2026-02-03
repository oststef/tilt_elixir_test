defmodule TiltTest.Repo do
  use Ecto.Repo,
    otp_app: :tilt_test,
    adapter: Ecto.Adapters.Postgres
end
