#!/usr/bin/env python3
"""Preregistered probe: which Fock states of Λ(V ⊕ W*) can the half twist Δ_k carry?

Preregistration: docs/audits/2026-12-15-braid-word-per-chiral-fermion.md (claims R1-R7),
committed before this file first ran. Exact arithmetic only (Fraction, integer
permutations). No measured value enters; nothing is fitted. The line charges
(yV, yW) = (1/2, -1/3) are read from main (QuarkHyperchargeFromDeterminant.lean,
HyperchargeClassInstances.hyperchargeInputs_unique), not chosen here.

Writes braid-word-per-chiral-fermion.witness.json beside itself.
"""
from __future__ import annotations

import itertools
import json
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402  (fills engine/scriptFile/commitSha, I14)

YV, YW = F(1, 2), F(-1, 3)
LINES = ["V+", "V-", "W1", "W2", "W3"]  # two V lines (T3 = +-1/2), three W* lines


def perm_of_word(word: list[int], k: int) -> tuple[int, ...]:
    """Permutation of strand positions induced by a braid word (entries +-i, i >= 1)."""
    p = list(range(k))
    for g in word:
        i = abs(g) - 1
        p[i], p[i + 1] = p[i + 1], p[i]
    return tuple(p)


def cycles(p: tuple[int, ...]) -> list[list[int]]:
    seen, out = set(), []
    for s in range(len(p)):
        if s in seen:
            continue
        c, x = [], s
        while x not in seen:
            seen.add(x)
            c.append(x)
            x = p[x]
        out.append(c)
    return out


def half_twist(k: int) -> list[int]:
    """Garside word Δ_k = (σ1)(σ2σ1)...(σ_{k-1}...σ1)."""
    return [j for i in range(1, k) for j in range(i, 0, -1)]


def sectors_of(word: list[int], k: int) -> set[tuple[int, int]]:
    """(a, b) = (#W* strands, #V strands) over labellings constant on cycles; a<=3, b<=2."""
    cs = cycles(perm_of_word(word, k))
    out = set()
    for lab in itertools.product("WV", repeat=len(cs)):
        a = sum(len(c) for c, l in zip(cs, lab) if l == "W")
        b = k - a
        if a <= 3 and b <= 2:
            out.add((a, b))
    return out


COLOUR = {0: "1", 1: "3bar", 2: "3", 3: "1"}


def name(a: int, b: int, y: F) -> str:
    # one-generation names, group theory only (Q = T3 + Y, Y_Q = 1/6)
    table = {
        (0, 0): "vacuum singlet (nu-bar_L type)", (0, 2): "e+_L", (1, 1): "Q_L-type doublet",
        (2, 0): "u-bar_L", (3, 1): "L_L doublet", (2, 2): "d-bar_L",
        (3, 2): "nu_R", (3, 0): "e-_R", (2, 1): "Q-bar_R doublet", (1, 2): "u_R",
        (0, 1): "L-bar_R doublet", (1, 0): "d_R",
    }
    return table[(a, b)]


def main() -> None:
    res: dict = {"preregistration": "docs/audits/2026-12-15-braid-word-per-chiral-fermion.md",
                 "lineCharges": {"yV": str(YV), "yW": str(YW)}, "claims": {}}

    # R1: the 32 states
    states = []
    for r in range(6):
        for S in itertools.combinations(range(5), r):
            b = sum(1 for i in S if i < 2)
            a = r - b
            y = b * YV + a * YW
            t3 = (F(1, 2) if 0 in S else F(-1, 2)) if b == 1 else F(0)
            states.append({"S": [LINES[i] for i in S], "a": a, "b": b, "k": r, "Y": str(y),
                           "T3": str(t3), "half": "even" if r % 2 == 0 else "odd",
                           "colour": COLOUR[a], "name": name(a, b, y)})
    expected_even = {(0, 0): F(0), (0, 2): F(1), (1, 1): F(1, 6), (2, 0): F(-2, 3),
                     (3, 1): F(-1, 2), (2, 2): F(1, 3)}
    sectors = {(s["a"], s["b"]): F(s["Y"]) for s in states}
    r1 = (len(states) == 32
          and all(sectors[ab] == y for ab, y in expected_even.items())
          and all(sectors[(3 - a, 2 - b)] == -y for (a, b), y in expected_even.items())
          and sum(F(s["Y"]) for s in states) == 0)
    res["claims"]["R1"] = r1

    # R2/R3: half-twist sectors
    dsec = {k: sorted(sectors_of(half_twist(k), k)) for k in range(0, 6)}
    pred = {k: sorted((a, k - a) for a in range(0, 4) if 0 <= k - a <= 2
                      and (k % 2 == 1 or (a % 2 == 0 and (k - a) % 2 == 0))) for k in range(0, 6)}
    res["halfTwistSectors"] = {k: v for k, v in dsec.items()}
    res["claims"]["R2"] = dsec == pred
    carried = {ab for v in dsec.values() for ab in v}
    odd_all = all(ab in carried for ab in sectors if sum(ab) % 2 == 1)
    even_carried = sorted(ab for ab in sectors if sum(ab) % 2 == 0 and ab in carried)
    even_missing = sorted(ab for ab in sectors if sum(ab) % 2 == 0 and ab not in carried)
    res["evenCarried"] = [[*ab, name(*ab, sectors[ab])] for ab in even_carried]
    res["evenMissing"] = [[*ab, name(*ab, sectors[ab])] for ab in even_missing]
    res["claims"]["R3"] = (odd_all and all(ab[1] in (0, 2) for ab in even_carried)
                           and all(ab[1] == 1 for ab in even_missing))

    # R4: generation winding Δ_k^{2g+1} has the same sectors (Δ^2 pure)
    r4 = True
    for k in range(1, 6):
        for g in range(0, 3):
            w = half_twist(k) * (2 * g + 1)
            r4 &= sectors_of(w, k) == sectors_of(half_twist(k), k)
            r4 &= perm_of_word(half_twist(k) * 2, k) == tuple(range(k))
    res["claims"]["R4"] = r4

    # R5: electron σ0σ1σ0 = Δ3 (entries 1,2,1), all W*
    e = [1, 2, 1]
    r5 = (e == half_twist(3) and (3, 0) in sectors_of(e, 3) and sectors[(3, 0)] == -1
          and len(cycles(perm_of_word(e, 3))) == 2)
    res["claims"]["R5"] = r5

    # R6: neutrino σ1^{±1} in B2: one component
    nu_secs = sectors_of([1], 2) | sectors_of([-1], 2)
    nu_Y = sorted(str(sectors[ab]) for ab in nu_secs)
    res["neutrinoWordY"] = nu_Y
    res["claims"]["R6"] = (len(cycles(perm_of_word([1], 2))) == 1 and "0" not in nu_Y
                           and set(nu_Y) == {"1", "-2/3"})

    # R7
    res["claims"]["R7"] = (3, 1) not in sectors_of(half_twist(4), 4)

    res["states"] = states
    res["allPassed"] = all(res["claims"].values())
    res.update({"q0Anchor": "independent", "q0AnchorReason": 'exact Fraction and integer-permutation arithmetic; no q, no q_0 is read'})
    out = Path(__file__).with_name("braid-word-per-chiral-fermion.witness.json")
    atomic_write_json(out, _WB.stamp_staleness_metadata(res, script_path=__file__, engine=None, q0_anchor=False), indent=1, ensure_ascii=False)
    print(json.dumps({"claims": res["claims"], "halfTwistSectors": res["halfTwistSectors"],
                      "evenCarried": res["evenCarried"], "evenMissing": res["evenMissing"],
                      "neutrinoWordY": nu_Y, "allPassed": res["allPassed"]}, indent=1))


if __name__ == "__main__":
    main()
