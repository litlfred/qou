#!/usr/bin/env python3
"""Mutual crossings of the 4-strand word sigma0 sigma1 sigma2^-1 sigma1 sigma0^-1 sigma2^-1
(closure has the Jones polynomial of 4_1 split-union unknot; see gap map 7c, 7d).

Exact integer bookkeeping only. Prints the closure components and, for each crossing, whether it
is a self crossing of one component or a mutual crossing between the two components, with sign.
"""
WORD = [(0, 1), (1, 1), (2, -1), (1, 1), (0, -1), (2, -1)]  # (generator index, sign)
N = 4


def main() -> None:
    pos = list(range(N))
    crossings = []
    for g, s in WORD:
        a, b = pos[g], pos[g + 1]
        crossings.append((a, b, s))
        pos[g], pos[g + 1] = b, a
    perm = {i: pos.index(i) for i in range(N)}
    seen, comps = set(), []
    for i in range(N):
        if i in seen:
            continue
        c, j = [], i
        while j not in seen:
            seen.add(j)
            c.append(j)
            j = perm[j]
        comps.append(c)
    cid = {s: k for k, c in enumerate(comps) for s in c}
    print("components (strand labels):", comps)
    n_plus = n_minus = 0
    for a, b, s in crossings:
        kind = "mutual" if cid[a] != cid[b] else "self"
        print(f"strands {a},{b} sign {s:+d} {kind}")
        if kind == "mutual":
            n_plus += s > 0
            n_minus += s < 0
    print(f"mutual: n+ = {n_plus}, n- = {n_minus}, lk = {(n_plus - n_minus) // 2}, "
          f"coordination count n+ + n- = {n_plus + n_minus}")


if __name__ == "__main__":
    main()
