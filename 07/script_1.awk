#!/usr/bin/env -S awk -f

{
    lines[NR] = $0
}

END {
    while (!("SHOVEL" in waypoints)) {
        for (l in lines) {
            line = lines[l]
            split(line, words, " ")

            wp = words[1]

            instruction = words[3]
            if (instruction == "at") {
                coords = words[4]
                waypoints[wp] = coords
            } else if (instruction == "between") {
                wp1 = words[4]
                wp2 = words[6]
                if (wp1 in waypoints && wp2 in waypoints) {
                    split(waypoints[wp1], coords1, ",")
                    split(waypoints[wp2], coords2, ",")
                    x = (coords1[1]+coords2[1])/2
                    y = (coords1[2]+coords2[2])/2
                    waypoints[wp] = x "," y
                }
            } else {
                # instruction is thus "from"
                wp1 = words[5]
                if (wp1 in waypoints) {
                    split(waypoints[wp1], origin, ",")
                    split(words[3], delta, ",")
                    x = origin[1]+delta[1]
                    y = origin[2]+delta[2]
                    waypoints[wp] = x "," y
                }
            }
        }
    }
    print waypoints["SHOVEL"]
}
