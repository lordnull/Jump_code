defmodule JumpCodeWeb.PageController do
  use JumpCodeWeb, :live_view

  def render(assigns) do
    JumpCodeWeb.PageHTML.render(assigns)
  end

def mount(_params, _session, socket) do
  form = %{ original_url: ""}
  {:ok, assign(socket, %{url_shorten_form: form, original_url: "", requests: []})}
end

end
