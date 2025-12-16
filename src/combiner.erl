-module(combiner).
-behaviour(gen_server).

-export([start_link/0, ready/2]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {hs = [], os = []}).

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

ready(Type, ID) ->
    gen_server:cast(?MODULE, {ready, Type, ID}).

init([]) -> {ok, #state{}}.

handle_cast({ready, h, ID}, State) ->
    NewHs = [ID | State#state.hs],
    try_combine(NewHs, State#state.os);

handle_cast({ready, o, ID}, State) ->
    NewOs = [ID | State#state.os],
    try_combine(State#state.hs, NewOs).

try_combine(Hs, Os) when length(Hs) >= 2, length(Os) >= 1 ->
    [H1, H2 | RestHs] = Hs,
    [O | RestOs] = Os,

    io:format("Combinação formada: H(~p), H(~p), O(~p)~n", [H1, H2, O]),
    {noreply, #state{hs = RestHs, os = RestOs}};
    
try_combine(Hs, Os) ->
    {noreply, #state{hs = Hs, os = Os}}.

handle_call(_, _, State) -> {reply, ok, State}.
handle_info(_, State) -> {noreply, State}.
terminate(_, _) -> ok.
code_change(_, State, _) -> {ok, State}.
