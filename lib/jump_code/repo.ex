defmodule JumpCode.Repo do
  use Ecto.Repo,
    otp_app: :jump_code,
    adapter: Ecto.Adapters.Postgres
end
