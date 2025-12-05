defmodule JumpCodeWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use JumpCodeWeb, :live_view

  def render(assigns) do
    ~H"""
    <div>
    <.form
      for={@url_shorten_form}
      id="url-fetch-form"
      phx-submit="shorten_url"
    >

    <.input
      field={@url_shorten_form[:orignal_url]}
      name="url"
      value={@url_shorten_form[:orignal_url]}
      label="URL to shorten"
    />

    <.button type="submit" >Shorten</.button>

    </.form>

    </div>
    <dl :for={{original_url, shortened} <- @requests} id={original_url} >
      <dt>{original_url}</dt>
      <dd>{shortened}</dd>
    </dl>
    """
  end
  #embed_templates "page_html/*"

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
