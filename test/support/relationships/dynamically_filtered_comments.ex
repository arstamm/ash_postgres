# SPDX-FileCopyrightText: 2019 ash_postgres contributors <https://github.com/ash-project/ash_postgres/graphs/contributors>
#
# SPDX-License-Identifier: MIT

defmodule AshPostgres.Test.Post.DynamicallyFilteredComments do
  @moduledoc false

  use Ash.Resource.ManualRelationship

  require Ash.Query

  @impl true
  def load(posts, _opts, %{query: query} = context) do
    {:ok,
     Enum.map(posts, fn post ->
       query
       |> Ash.Query.filter(title == ^post.title)
       |> Ash.read!(Ash.Context.to_opts(context))
     end)}
  end
end
