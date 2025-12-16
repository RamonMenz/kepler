-module(hydrogen).
-export([start/1]).

start(ID) ->
    io:format("Hidrogênio criado com ID ~p~n", [ID]),

    Time = rand:uniform(21) + 9,
    timer:sleep(Time * 1000),
    
    io:format("Hidrogênio com ID ~p foi energizado após ~p segundos~n", [ID, Time]),
    combiner:ready(h, ID).
