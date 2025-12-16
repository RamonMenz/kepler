-module(molecule_generator).
-export([start/1, loop/2]).

start(Interval) ->
    spawn(?MODULE, loop, [0, Interval]).

loop(Count, Interval) ->
    receive
        stop ->
            io:format("Gerador de moléculas encerrado.~n"),
            ok;
        _Other ->
            loop(Count, Interval)
    after 0 ->
        Type = case rand:uniform(3) of
            1 -> oxygen;
            _ -> hydrogen
        end,

        ID = Count + 1,
        spawn(Type, start, [ID]),

        Time = rand:uniform(Interval + 1) + (Interval / 2) - 1,
        timer:sleep(trunc(Time * 1000)),
        
        loop(ID, Interval)
    end.
