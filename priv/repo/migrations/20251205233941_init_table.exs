defmodule JumpCode.Repo.Migrations.InitTable do
  use Ecto.Migration

  def change do
    create table(:short_urls) do
      add :original_url, :string
      add :short_url, :string
      add :inserted_at, :utc_datetime
      add :updated_at, :utc_datetime
  end
end
end
