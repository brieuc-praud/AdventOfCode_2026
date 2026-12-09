#!/usr/bin/env -S awk -f

BEGIN {
    FS=""

    COST["|"] = 2
    COST["-"] = 3
    COST["F"] = 5
    COST["7"] = 7
    COST["L"] = 11
    COST["J"] = 13

    PENALTY_TOP  = 1
    PENALTY_LEFT = 1000

    TOP_SYMBOLS["|"] = 1
    TOP_SYMBOLS["F"] = 1
    TOP_SYMBOLS["7"] = 1
    BOTTOM_SYMBOLS["|"] = 1
    BOTTOM_SYMBOLS["L"] = 1
    BOTTOM_SYMBOLS["J"] = 1
    LEFT_SYMBOLS["-"] = 1
    LEFT_SYMBOLS["L"] = 1
    LEFT_SYMBOLS["F"] = 1
    RIGHT_SYMBOLS["-"] = 1
    RIGHT_SYMBOLS["7"] = 1
    RIGHT_SYMBOLS["J"] = 1

    TOP_OBSTRUCTED[""] = 1
    TOP_OBSTRUCTED["#"] = 1
    TOP_OBSTRUCTED["-"] = 1
    TOP_OBSTRUCTED["J"] = 1
    TOP_OBSTRUCTED["L"] = 1
    BOTTOM_OBSTRUCTED[""] = 1
    BOTTOM_OBSTRUCTED["#"] = 1
    BOTTOM_OBSTRUCTED["-"] = 1
    BOTTOM_OBSTRUCTED["F"] = 1
    BOTTOM_OBSTRUCTED["7"] = 1
    LEFT_OBSTRUCTED[""] = 1
    LEFT_OBSTRUCTED["#"] = 1
    LEFT_OBSTRUCTED["|"] = 1
    LEFT_OBSTRUCTED["J"] = 1
    LEFT_OBSTRUCTED["7"] = 1
    RIGHT_OBSTRUCTED[""] = 1
    RIGHT_OBSTRUCTED["#"] = 1
    RIGHT_OBSTRUCTED["|"] = 1
    RIGHT_OBSTRUCTED["F"] = 1
    RIGHT_OBSTRUCTED["L"] = 1
}

{
    for (j=1;j<=NF;j++) board[NR,j] = $j

    imax = NR
    jmax = NF
}

END {
    # fill the missing circuits
    change = 1
    while (change) {
        change = 0
        for (i=1;i<=imax;i++) {
            for (j=1;j<=jmax;j++) {
                symbol = board[i,j]
                if (symbol != ".") continue

                stop    = board[i-1,j]
                sbottom = board[i+1,j]
                sleft   = board[i,j-1]
                sright  = board[i,j+1]

                # ternary variables
                # +1: link; -1: obstructed; 0: no info
                left   = (sleft   in LEFT_SYMBOLS)   - (sleft   in LEFT_OBSTRUCTED)
                right  = (sright  in RIGHT_SYMBOLS)  - (sright  in RIGHT_OBSTRUCTED)
                top    = (stop    in TOP_SYMBOLS)    - (stop    in TOP_OBSTRUCTED)
                bottom = (sbottom in BOTTOM_SYMBOLS) - (sbottom in BOTTOM_OBSTRUCTED)


                if (top == 1 && bottom == 1 || left == -1 && right == -1) {
                    board[i,j] = "|"
                } else if (left == 1 && right == 1 || top == -1 && bottom == -1) {
                    board[i,j] = "-"
                } else if (top == 1 && right == 1 || bottom == -1 && left == -1) {
                    board[i,j] = "L"
                } else if (top == 1 && left == 1 || bottom == -1 && right == -1) {
                    board[i,j] = "J"
                } else if (bottom == 1 && right == 1 || top == -1 && left == -1) {
                    board[i,j] = "F"
                } else if (bottom == 1 && left == 1 || top == -1 && right == -1) {
                    board[i,j] = "7"
                }
                if (board[i,j] != symbol) change = 1
            }
        }
    }

    # compute the cost
    for (i=1;i<=imax;i++) {
        for (j=1;j<=jmax;j++) {
            symbol = board[i,j]
            if (symbol == ".") continue

            position_factor = 1 + (i-1)*PENALTY_TOP + (j-1)*PENALTY_LEFT
            time = position_factor*COST[symbol]
            total_time += time
        }
    }

    print total_time
}
