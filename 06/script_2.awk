#!/usr/bin/env -S awk -f

BEGIN {
    # base anchors and coordinates
    anchors[1] = 1
    anchors[2] = 1
    anchors[3] = 1
    anchors_coords[1,1] = 47; anchors_coords[1,2] = 30
    anchors_coords[2,1] = 29; anchors_coords[2,2] = 59
    anchors_coords[3,1] = 56; anchors_coords[3,2] = 35

    # light for which we seek its coordinates
    TARGET = 2026
}

function abs(a) {
    if (a < 0) return -a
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

    # maximal distance separating two lights arranged in a square
    dmax = 2*(sqrt(nmax)-1)

    # compute lower and upper bounds for searches (not tight at all)
    for (a in anchors) {
        li = min(anchors_coords[anchors[a],1]-dmax,1)
        ui = anchors_coords[anchors[a],1]+dmax
        lj = min(anchors_coords[anchors[a],2]-dmax,1)
        uj = anchors_coords[anchors[a],2]+dmax
        break
    }

    target_position=find_matches(TARGET)
    while (!target_position) {
        # while the TARGET position cannot be determined, find an anchor to add
        for (l in light_index) {
            if (l in anchors) continue
            matchstr = find_matches(l)
            if (matchstr) {
                anchors[l] = 1
                split(matchstr, coords, ",")
                anchors_coords[l,1] = coords[1]
                anchors_coords[l,2] = coords[2]
                break
            }
        }
        target_position=find_matches(TARGET)
    }
    print target_position
}

function find_matches(target) {
    # This function finds the coordinates of points that match all the distances from anchors.
    # In case of a single match, the function returns its coordinates.
    # If there is more than a match then the function returns the empty string.

    distance[target] = 0
    # initialisation to dmax
    for (light in light_index) {
        if (light != target) distance[light] = dmax
    }

    # for each light, compute the distance to the target
    for (d=1;d<dmax;d++) {
        for (light in light_index) {
            for (c=1;c<=count[light];c++) {
                neighbor_light = neighbor[light, c]
                distance[light] = min(distance[light], distance[neighbor_light]+1)
            }
        }
    }

    # brute force all possible coordinates
    i=0
    matched=""
    for (i=li;i<=ui;i++) {
        for (j=lj;j<=uj;j++) {
            matching=1
            for (a in anchors) {
                distance_to_anchor = abs(i-anchors_coords[a,1]) + abs(j-anchors_coords[a,2])
                if (distance_to_anchor != distance[a]) matching=0
            }
            if (matching) {
                # if two matches occur then this light cannot be added as an anchor
                if (matched) return ""
                matched = i "," j
            }
        }
    }
    return matched
}

