#!/usr/bin/env -S awk -f

{
    display = 0
    for (i=1;i<=NF;i++) {

        # length without the prefix
        l=length($i)-1
        # number following the prefix
        n=substr($i,2,l)

        if (substr($i,1,1) == "*") {
            display = display*n
        } else if (substr($i,1,1) == "/") {
            remainder = display%n
            display = (display-remainder)/n
        } else if (substr($i,1,1) == ">") {
            # in >AB, A is one digit but B may not be
            new_display = ""
            character = substr($i,2,1)
            replace_string = substr($i,3,l-1)
            for (j=1;j<=length(display);j++) {
                display_character = substr(display,j,1)
                if (display_character == character) {
                    new_display = new_display replace_string
                } else {
                    new_display = new_display display_character
                }
            }
            display = new_display
        } else if (substr($i,1,1) == "o") {
            number = display
            display = 0

            power = 1
            while (number > 0) {
                m=number%8
                number=(number-m)/8
                display += m*power
                power *= 10
            }
        } else if (substr($i,1,1) == "b") {
            remainder = display%10
            display = (display-remainder)/10
        } else if (substr($i,1,1) != "n") {
            display = display*10**(l+1) + substr($i,1,l+1)
        }

    }
    print display
}
