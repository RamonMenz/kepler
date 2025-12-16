-module(kepler_simulator).
-export([start/1, stop/0]).

start(Interval) ->
    combiner:start_link(),
    GeneratorPid = molecule_generator:start(Interval),
    register(molecule_generator, GeneratorPid),
    ok.

stop() ->
    io:format("Encerrando o sistema...~n"),

    whereis(molecule_generator) ! stop,
    unregister(molecule_generator),

    gen_server:stop(combiner),
    io:format("Todos os processos principais encerrados.~n"),
    ok.
