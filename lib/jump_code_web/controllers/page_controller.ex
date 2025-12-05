defmodule JumpCodeWeb.PageController do
  use JumpCodeWeb, :live_view

  def render(assigns) do
    JumpCodeWeb.PageHTML.render(assigns)
  end

def mount(_params, _session, socket) do
  form = %{ original_url: ""}
  {:ok, assign(socket, %{url_shorten_form: form, original_url: "", requests: []})}
end

def handle_event("shorten_url", %{ "url" => url_to_shorten}, socket) do
    # todo store result in database
    short = fetch_url_short(url_to_shorten)

    {:noreply, update(socket, :requests, &handle_shorten_request(&1, url_to_shorten, short))}
  end

  def handle_shorten_request(old_shorts, key, value) do
    [{key, value} | old_shorts]
  end

  def fetch_url_short(original) do
    maybe_row = JumpCode.ShortURL |> JumpCode.Repo.get(original)
    case maybe_row do
      %JumpCode.ShortURL{ short_url: short} ->
        short
      _nil_or_error ->
        new_short = make_short_url(original)
        %JumpCode.ShortURL{
          original_url: original,
          short_url: new_short
        }
        |> JumpCode.Repo.insert()
        new_short
    end
  end

  def make_short_url(original) do
    original
  end

end
