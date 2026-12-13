# Tell the terminal (Rex) which folder you're in, via OSC 7.
# fish 4 already reports it itself, but in MSYS form (/c/Users/...), which
# Windows apps can't use, so new Rex tabs fell back to home. This reports the
# Windows form (C:/Users/...). config.fish calls it from fish_prompt so it
# is sent last and wins over fish's own report.
if status is-interactive
    function __report_cwd_osc7
        set -l p $PWD
        if string match -qr '^/[a-zA-Z](/|$)' -- $p
            set -l drive (string upper (string sub -s 2 -l 1 -- $p))
            set -l rest (string sub -s 3 -- $p)
            test -z "$rest"; and set rest /
            set p "$drive:$rest"
        end
        printf '\e]7;file://%s/%s\e\\' (hostname) (string escape --style=url -- $p | string replace '%3A' ':')
    end
end
