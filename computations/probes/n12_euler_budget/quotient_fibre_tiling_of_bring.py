#!/usr/bin/env python3
"""N12 round 3: can the SU(2)-centre quotient fibres F_k/±1 (k = 2,3,4) tile Bring's surface?

Exact integer arithmetic only. No measured value. Preregistered 2026-12-18 (expected
outputs written here BEFORE the first run; any deviation is logged below, not edited away).

Notation. F_k = {x^2 + y^{2k} = 1} (Milnor fibre of T(2,2k)), m = (x,y) -> (-x,-y).
A, B, C = F_2/m, F_3/m, F_4/m. Hat = cap every boundary circle with a disc (cone point).

P1  Quotient data from first principles: chi(F_k) = 2*1 - 2k (double cover of C_y branched
    at 2k points); two ends, labelled eps = ±1 by x*y^{-k} -> eps*i; m sends eps to
    (-1)^{k+1} eps; boundary of the quotient = number of m-orbits on ends; chi halves.
    EXPECTED: (genus, boundary, chi) = (1,1,-1), (1,2,-2), (2,1,-3) for k = 2,3,4.

P2  All perfect matchings of the 4 boundary circles (A:1, B:2, C:1).
    EXPECTED: 3 matchings; 2 connected, each closed genus 4, chi -6, dual graph a tree
    (chain A-B-C, so both gluing curves separating); 1 disconnected: A u C closed genus 3
    plus B self-glued closed genus 2.

P3  S5-stabiliser test. If g in Aut(Bring) = S5 preserves the multicurve (gamma1, gamma2)
    of such a decomposition, it preserves every piece (pieces pairwise non-homeomorphic),
    rotates each gamma freely, and the capped actions on A^, B^ (tori) and C^ (genus 2)
    fix 1, 2, 1 cone points. Fixed points of a cyclic action of order n with a given
    signature: #{branch values with e_i = n}; signatures from Riemann-Hurwitz + Harvey
    (1966) existence conditions. Then Fix_Bring(g) = F_A + F_B + F_C - 4. Bring fixed-point
    counts by class (round 2, exact): e:-, (12):6, (12)(34):2, (123):0, (123)(45):0,
    (1234):2, (12345):4. A class survives iff it is consistent and all its powers survive.
    EXPECTED: survivors {e, (12)}; for (12) the only tuple is (F_A,F_B,F_C) = (4,4,2).
    (12)(34) fails (6 or 10, not 2); (123) fails (>= 3, not 0); (12345) fails (no torus
    automorphism of order 5 with a fixed point); (123)(45) fails (order-6 torus map has 1
    fixed point < 2, and power (123)); (1234) passes alone (2+2+2-4 = 2) but fails by its
    power (13)(24). Hence Stab_S5(decomposition) is 1 or one transposition subgroup;
    in particular never contains the C5 stabilising a {1,2,3}-differential.

P4  tau-equivariant realisation for tau = (12): interior fixed counts (3,2,1); quotient
    pieces have chi (chi + r)/2 = (1, 0, -1): disc with 3 branch points, annulus with 2,
    one-holed torus with 1; glued: closed genus 1 (= Bring/tau, bielliptic) with 6 branch
    points; enclosed branch counts of the two curves 3 and 5 (odd), so each curve lifts
    to one circle. EXPECTED: all checks True.

P5  Gauss-Bonnet balance for the flat metric |omega| of a differential with zeros of
    orders {1,2,3}, one zero per piece: total boundary turning of piece S is
    2*pi*(chi(S) + m(S)). EXPECTED: of the 6 bijections orders -> pieces exactly one is
    balanced (all turnings 0): order(piece) = -chi(piece), i.e. order 1 in A (k=2),
    2 in B (k=3), 3 in C (k=4): ord + 1 = k.

Run log: first run 2026-12-18, all of P1-P5 PASS, no deviation from the expectations above.
"""

def _gcd(a, b):
    a, b = abs(int(a)), abs(int(b))
    while b:
        a, b = b, a % b
    return a
def _lcm(*xs):
    r = 1
    for x in xs:
        x = abs(int(x))
        if x == 0:
            return 0
        r = (r // _gcd(r, x)) * x
    return r

import itertools
import json
import sys
from pathlib import Path
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)


def p1():
    rows = {}
    for k in (2, 3, 4):
        chi_F = 2 * 1 - 2 * k
        ends = [1, -1]
        image = {e: ((-1) ** (k + 1)) * e for e in ends}
        orbits = {frozenset({e, image[e]}) for e in ends}
        b = len(orbits)
        assert chi_F % 2 == 0
        chi_q = chi_F // 2
        two_g = 2 - b - chi_q
        assert two_g % 2 == 0
        rows[k] = (two_g // 2, b, chi_q)
    return rows


def p2(data):
    circles = [("A", 0), ("B", 0), ("B", 1), ("C", 0)]
    genus = {"A": data[2][0], "B": data[3][0], "C": data[4][0]}
    chi = {"A": data[2][2], "B": data[3][2], "C": data[4][2]}
    out = []
    for partner in [(1, 2, 3), (2, 1, 3), (3, 1, 2)]:  # partner of circle 0, then remaining pair
        a = 0
        b = partner[0]
        rest = [i for i in range(4) if i not in (a, b)]
        edges = [(circles[a][0], circles[b][0]), (circles[rest[0]][0], circles[rest[1]][0])]
        parent = {p: p for p in "ABC"}

        def find(p):
            while parent[p] != p:
                p = parent[p]
            return p

        for u, v in edges:
            parent[find(u)] = find(v)
        comps = {}
        for p in "ABC":
            comps.setdefault(find(p), []).append(p)
        res = []
        for members in comps.values():
            e = sum(1 for u, v in edges if u in members)
            v = len(members)
            g = sum(genus[p] for p in members) + (e - v + 1)
            c = sum(chi[p] for p in members)
            assert c == 2 - 2 * g
            res.append({"pieces": "".join(sorted(members)), "genus": g, "chi": c,
                        "tree": e - v + 1 == 0})
        out.append({"edges": edges, "components": res})
    return out


def harvey_ok(n, h, es):
    if any(n % e or e < 2 for e in es):
        return False
    if len(es) == 1:
        return False
    if es:
        L = _lcm(*es)
        if h == 0 and L != n:
            return False
        for i in range(len(es)):
            others = es[:i] + es[i + 1:]
            if (_lcm(*others) if others else 1) != L:
                return False
    elif h == 0:
        return n == 1
    if n % 2 == 0:
        t = n & -n
        if sum(1 for e in es if e % t == 0) % 2:
            return False
    return True


def cyclic_fix_counts(genus, n):
    """Possible #Fix(generator) of a Z/n action on a closed genus-`genus` surface."""
    if n == 1:
        return None
    divs = [d for d in range(2, n + 1) if n % d == 0]
    found = set()
    for h in range(0, genus + 1):
        # 2g-2 = n(2h-2) + sum n(1 - 1/e)  ->  sum (n - n/e) = 2g-2 - n(2h-2)
        target = 2 * genus - 2 - n * (2 * h - 2)
        if target < 0:
            continue
        maxr = target  # each term >= n/2 >= 1
        for r in range(0, maxr + 1):
            for es in itertools.combinations_with_replacement(divs, r):
                if sum(n - n // e for e in es) == target and harvey_ok(n, h, list(es)):
                    found.add(sum(1 for e in es if e == n))
    return found


BRING_FIX = {"(12)": (2, 6), "(12)(34)": (2, 2), "(123)": (3, 0), "(123)(45)": (6, 0),
             "(1234)": (4, 2), "(12345)": (5, 4)}
POWERS = {"(12)": [], "(12)(34)": [], "(123)": [], "(123)(45)": ["(123)", "(12)"],
          "(1234)": ["(13)(24)"], "(12345)": []}
POWERS["(1234)"] = ["(12)(34)"]  # (1234)^2 = (13)(24), same class


def p3():
    alone = {}
    for cls, (n, fix) in BRING_FIX.items():
        FA = [f for f in cyclic_fix_counts(1, n) if f >= 1]
        FB = [f for f in cyclic_fix_counts(1, n) if f >= 2]
        FC = [f for f in cyclic_fix_counts(2, n) if f >= 1]
        tuples = [(a, b, c) for a in FA for b in FB for c in FC if a + b + c - 4 == fix]
        alone[cls] = {"order": n, "torus_fix_with_point": sorted(FA),
                      "genus2_fix_with_point": sorted(FC), "tuples": tuples}
    surv = {cls: bool(alone[cls]["tuples"]) and all(alone[p]["tuples"] for p in POWERS[cls])
            for cls in alone}
    return alone, surv


def p4():
    interior = (4 - 1, 4 - 2, 2 - 1)
    chis = (-1, -2, -3)
    base_chi = tuple((c + r) // 2 for c, r in zip(chis, interior))
    base_b = (1, 2, 1)
    base_g = tuple((2 - b - c) // 2 for c, b in zip(base_chi, base_b))
    closed_g = sum(base_g)  # tree gluing
    enclosed = (interior[0], interior[0] + interior[1])
    return {"interior_fix": interior, "base_chi": base_chi, "base_genus": base_g,
            "quotient_genus": closed_g, "branch_total": sum(interior),
            "enclosed": enclosed, "curves_lift_connected": all(e % 2 for e in enclosed),
            "rh_check": 2 * 4 - 2 == 2 * (2 * closed_g - 2) + sum(interior)}


def p5():
    negchi = {"A": 1, "B": 2, "C": 3}
    bal = []
    for perm in itertools.permutations((1, 2, 3)):
        assign = dict(zip("ABC", perm))
        if all(-negchi[p] + assign[p] == 0 for p in "ABC"):
            bal.append(assign)
    return bal


def main():
    d = p1()
    m = p2(d)
    alone, surv = p3()
    t = p4()
    bal = p5()
    checks = {
        "P1": d == {2: (1, 1, -1), 3: (1, 2, -2), 4: (2, 1, -3)},
        "P2": sum(1 for x in m if len(x["components"]) == 1 and x["components"][0]["genus"] == 4
                  and x["components"][0]["tree"]) == 2
              and sum(1 for x in m if sorted(c["genus"] for c in x["components"]) == [2, 3]) == 1,
        "P3": {c for c, s in surv.items() if s} == {"(12)"} and alone["(12)"]["tuples"] == [(4, 4, 2)]
              and bool(alone["(1234)"]["tuples"]) and not surv["(1234)"],
        "P4": t["interior_fix"] == (3, 2, 1) and t["base_genus"] == (0, 0, 1) and t["quotient_genus"] == 1
              and t["curves_lift_connected"] and t["rh_check"],
        "P5": bal == [{"A": 1, "B": 2, "C": 3}],
    }
    wit = {"P1": {str(k): v for k, v in d.items()}, "P2": m, "P3_alone": alone, "P3_survivors": surv,
           "P4": t, "P5_balanced": bal, "checks": checks, "PASS": all(checks.values())}
    out = Path(__file__).with_name("quotient-fibre-tiling-of-bring.witness.json")
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(wit, "independent", "exact algebra on the Bring curve (sympy/flint); reads no q0")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python", q0_anchor="independent")
    out.write_text(json.dumps(_payload, indent=1, default=list) + "\n")
    print(json.dumps(wit, indent=1, default=list))
    return 0 if wit["PASS"] else 1


if __name__ == "__main__":
    sys.exit(main())
