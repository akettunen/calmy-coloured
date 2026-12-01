-module(ffi).
-export([exit_on_key/1, 'after'/2, argv/0]).

argv() ->
    Args =
        case init:get_plain_arguments() of
            [Script | Rest] ->
                case os:getenv("GLEESCRIPT_MAIN") of
                    false -> [Script | Rest];
                    _ -> Rest
                end;
            [] ->
                []
        end,
    [unicode:characters_to_binary(Arg) || Arg <- Args].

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
