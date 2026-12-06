#!/usr/bin/env -S awk -f

function max(a,b) {
    if (b > a) return b
    return a
}

function min(a,b) {
    if (b < a) return b
    return a
}

{
    split($0, parts, "-")
    split(parts[2], connexions, ",")

    i = parts[1]

    # lights indices are not necessarily contiguous
    light_index[i] = 1

    # store connectivity
    for (c in connexions) {
        j = connexions[c]
        light_index[j] = 1

        neighbor[i, ++count[i]] = j
        neighbor[j, ++count[j]] = i
    }
}

END {
    # compute the number of lights
    for (light in light_index) nmax++

    # maximal distance for lights arranged in a square
    dmax = int(sqrt(nmax)/2)

    # initialisation to dmax for interior lights
    for (light in light_index) {
        if (count[light] == 4) distance[light] = dmax
    }

    # for each light, compute the distance to the boundary
    for (d=1;d<dmax;d++) {
        for (light in light_index) {
            for (c=1;c<=count[light];c++) {
                neighbor_light = neighbor[light, c]
                distance[light] = min(distance[light], distance[neighbor_light]+1)
            }
        }
    }

    # the middle light is the one furthest from the boundary
    for (light in light_index) {
        if (distance[light] == dmax) {
            print light
            break
        }
    }
}
