set -g fish_greeting ""

function fish_prompt
    set -l green (set_color -o green)
    set -l blue (set_color -o blue)
    set -l white (set_color -o white)
    set -l normal (set_color -o normal)

    printf "\n"
    echo -n $green"┌──("$blue"shibaaa"$normal$green")-["$white(prompt_pwd)$normal$green"]"
    echo
    echo -n $green"└─"$blue"\$ "$normal
end
