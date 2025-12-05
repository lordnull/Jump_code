defmodule JumpCode.ShortURL do
	use Ecto.Schema

	@primary_key {:original_url, :string, []}
	schema "short_urls" do
		field :short_url, :string
		timestamps(type: :utc_datetime)
	end

end
