#!/usr/bin/env -S awk -f

function find_robot() {
    for (i=1;i<=imax;i++) {
        for (j=1;j<=jmax;j++) {
            if (map[i,j] == "@") {
                map[i,j] = "."
                return i SUBSEP j
            }
        }
    }
    return
}

function minimal_cost_shelter() {
    minimal_cost = 0
    for (i=1;i<=imax;i++) {
        for (j=1;j<=jmax;j++) {
            if (map[i,j] == "S") {
                if (cost[i,j] < minimal_cost) {
                    minimal_cost = cost[i,j]
                    minimal_ij   = i SUBSEP j
                }
            }
        }
    }
    map[minimal_ij] = "#"
    return minimal_cost - cost_floor
}

function min(a,b,c,d) {
    minimum = a
    if (b < minimum) minimum = b
    if (c < minimum) minimum = c
    if (d < minimum) minimum = d
    if (e < minimum) minimum = e
    return minimum
}

function process_region() {
    # number of instructions required to put all robots of the current region the shelters
    region_n_instructions = 0
    cost_floor = -imax*jmax-1 # (imax-imin+1)*jmax+1 is the maximal length for a path in the region
    robot = find_robot()
    while (robot) {
        cost[robot] = cost_floor
        change = 1
        while (change) {
            change = 0
            for (i=1;i<imax;i++) {
                for (j=1;j<=jmax;j++) {
                    if (map[i,j] == "." || map[i,j] == "S") {
                        min_cost = min(cost[i-1,j],cost[i+1,j],cost[i,j-1],cost[i,j+1])+1
                        if (min_cost < cost[i,j]) {
                            cost[i,j] = min_cost
                            change = 1
                        }
                    }
                }
            }
        }
        region_n_instructions += minimal_cost_shelter()

        robot = find_robot()
    }
    total_instructions *= region_n_instructions
}

BEGIN {
    FS=""
    # product of the instructions number
    total_instructions = 1
}

# store the region
NF > 0 {
    i = NR-imin+1
    for (j=1;j<=NF;j++) {
        map[i,j]  = $j
        cost[i,j] = 0
    }
    imax = i
    jmax = NF
}

# process the region before storing the next
NF == 0 {
    process_region()
    imin = NR+1
}

END {
    process_region()
    print total_instructions
}
