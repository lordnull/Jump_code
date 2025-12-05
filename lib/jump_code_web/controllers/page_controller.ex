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
    short = make_url_short(url_to_shorten)
    {:noreply, update(socket, :requests, &handle_shorten_request(&1, url_to_shorten, short))}
  end

  def handle_shorten_request(old_shorts, key, value) do
    [{key, value} | old_shorts]
  end

  def make_url_short(original) do
    original
  end

end
