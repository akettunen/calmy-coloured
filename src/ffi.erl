-module(ffi).
-export([exit_on_key/1, 'after'/2]).

exit_on_key(ShowCursorSeq) ->
    spawn(fun() ->
        catch shell:start_interactive({noshell, raw}),
        io:get_chars("", 1),
        io:put_chars([ShowCursorSeq, "\n"]),
        erlang:halt(0)
    end),
    nil.

'after'(Ms, Callback) ->
    receive
    after Ms ->
        Callback()
    end,
    nil.
