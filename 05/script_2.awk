#!/usr/bin/env -S awk -f

function recursion(display,commands,   c,command,new_display,first,n,remainder,power,number,m,tmp_display,to_replace,replace_string,display_character)
{
    for (c in commands) {
        new_display = display
        command = commands[c]
        first = substr(command,1,1)

        if (first == "*") {
            n = substr(command,2,length(command)-1)
            new_display = new_display*n
        } else if (first == "/") {
            n = substr(command,2,length(command)-1)
            remainder = new_display%n
            new_display = (new_display-remainder)/n
        } else if (first == "o") {
            number = new_display
            new_display = 0

            power = 1
            while (number > 0) {
                m=number%8
                number=(number-m)/8
                new_display += m*power
                power *= 10
            }
        } else if (first == "b") {
            remainder = new_display%10
            new_display = (new_display-remainder)/10
        } else if (substr(command,2,2) == "->") {
            # in A->B, A is one digit otherwise the command definition is ill-posed
            tmp_display = ""
            to_replace = substr(command,1,1)
            replace_string = substr(command,4,length(command)-3)
            for (j=1;j<=length(new_display);j++) {
                display_character = substr(new_display,j,1)
                if (display_character == to_replace) {
                    tmp_display = tmp_display replace_string
                } else {
                    tmp_display = tmp_display display_character
                }
            }
            new_display = tmp_display
        } else {
            new_display = new_display*10**length(command) + command
        }

        if (length(new_display) <= 4 && new_display != display) {
            if (all_displays[new_display] == 0) {
                print new_display
                all_displays[new_display] = 1
                recursion(new_display,commands,depth)
            }
        }
    }
}

{
    split($0, buttons, " ")

    # remove the square brackets to get the commands from the buttons
    for (b in buttons) {
        commands[b] = substr(buttons[b],2,length(buttons[b])-2)
    }

    recursion(0, commands)
}
