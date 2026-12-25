function import_posix_env --description 'Import environment variables from ~/.profile and /etc/profile'
    argparse 'v/verbose' -- $argv

    set -l newenv (env | sort | bash -l -c 'comm -13 - <(env | sort)')

    for e in $newenv
        set -l parts (string split -m 1 '=' -- "$e")
        set -l name $parts[1]

        if test "$name" != "_"; and test "$name" != "SHLVL"
            if test "$name" = "PATH"
                set newpath (echo "$e" | cut -d '=' -f 2 | string split ':' | sort -u)

                for p in $newpath
                    if test -n "$_flag_v"
                        echo "fish_add_path $p"
                    end

                    fish_add_path "$p"
                end
            else
                if test -n "$_flag_v"
                    echo "export $e"
                end

                export $e
            end
        end
    end
end
