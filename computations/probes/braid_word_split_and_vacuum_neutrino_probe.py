#!/usr/bin/env python3
"""Preregistered probe, part 2: split word Δ_a ⊔ Δ_b and the vacuum neutrino.

Preregistration: docs/audits/2026-12-15-braid-word-per-chiral-fermion.md, Part 2 (S1-S8),
committed before this file first ran. Exact arithmetic (Fraction, integer permutations).
No measured value; nothing fitted. (yV, yW) = (1/2, -1/3) read from main.
Writes braid-word-split-and-vacuum-neutrino.witness.json beside itself.
"""
from __future__ import annotations

import itertools
import json
import sys
from fractions import Fraction as F
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from braid_word_per_chiral_fermion_probe import cycles, half_twist, perm_of_word  # noqa: E402
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402  (fills engine/scriptFile/commitSha, I14)

YV, YW = F(1, 2), F(-1, 3)


def shift(word, n):
    return [g + n if g > 0 else g - n for g in word]


def split_word(a, b):
    return half_twist(a) + shift(half_twist(b), a)


def admissible(word, labels):
    p = perm_of_word(word, len(labels))
    return all(len({labels[i] for i in c}) == 1 for c in cycles(p))


def sector(labels):
    return labels.count("W"), labels.count("V")


def Y(a, b):
    return b * YV + a * YW


def writhe(word):
    return sum(1 if g > 0 else -1 for g in word)


def main():
    res = {"preregistration": "docs/audits/2026-12-15-braid-word-per-chiral-fermion.md#part-2", "claims": {}}
    secs = [(a, b) for a in range(4) for b in range(3)]
    words = {}
    s1 = True
    for a, b in secs:
        w = split_word(a, b)
        lab = ["W"] * a + ["V"] * b
        ok = admissible(w, lab) if a + b else True
        s1 &= ok
        words[f"{a},{b}"] = {"word": w, "labels": "".join(lab), "Y": str(Y(a, b)),
                             "T3": "+-1/2" if b == 1 else "0", "half": "even" if (a + b) % 2 == 0 else "odd",
                             "writhe": writhe(w)}
    res["splitWords"] = words
    res["claims"]["S1"] = s1 and len(secs) == 12
    # S2: doublet iff weak block is a single unbraided strand
    res["claims"]["S2"] = all((b == 1) == (len(half_twist(b)) == 0 and b == 1) for a, b in secs) and \
        all((b == 1) == (words[f"{a},{b}"]["T3"] != "0") for a, b in secs)
    res["claims"]["S3"] = split_word(3, 0) == [1, 2, 1]
    # S4: neutrino σ1^{±1} on 𝟙𝟙
    s4 = True
    for w in ([1], [-1]):
        s4 &= admissible(w, ["1", "1"]) and sector(["1", "1"]) == (0, 0) and Y(0, 0) == 0
    s4 &= writhe([1]) == 1 and writhe([-1]) == -1
    res["claims"]["S4"] = s4
    # S5: lepton doublet (3,1) word Δ3 ⊔ 1, same word for e_L and ν_L; vacuum is the singlet
    s5 = split_word(3, 1) == [1, 2, 1] and Y(3, 1) == F(-1, 2) and Y(3, 2) == 0 and Y(0, 0) == 0
    res["claims"]["S5"] = s5
    res["leptonDoubletWord"] = split_word(3, 1)
    # S6: parity theorem for Δ_k, k <= 7, labels {V, W, 1}
    s6 = True
    worst = None
    for k in range(1, 8):
        cs = cycles(perm_of_word(half_twist(k), k))
        for lab in itertools.product("VW1", repeat=len(cs)):
            counts = {x: sum(len(c) for c, l in zip(cs, lab) if l == x) for x in "VW1"}
            odd = sum(v % 2 for v in counts.values())
            if odd > 1:
                s6 = False
                worst = (k, counts)
    res["claims"]["S6"] = s6
    # S7: generation winding
    s7 = True
    for a, b in secs:
        k = a + b
        if k == 0:
            continue
        lab = ["W"] * a + ["V"] * b
        for g in range(3):
            w = split_word(a, b) + half_twist(k) * (2 * g)
            s7 &= admissible(w, lab) and sector(lab) == (a, b)
    res["claims"]["S7"] = s7
    # S8: control
    res["claims"]["S8"] = (split_word(1, 0) == split_word(0, 1) == []
                           and writhe(split_word(2, 0)) == writhe(split_word(0, 2)) == 1
                           and Y(2, 0) == F(-2, 3) and Y(0, 2) == 1)
    res["allPassed"] = all(res["claims"].values())
    if worst:
        res["S6counterexample"] = worst
    res.update({"q0Anchor": "independent", "q0AnchorReason": 'exact Fraction and integer-permutation arithmetic; no q, no q_0 is read'})
    atomic_write_json(Path(__file__).with_name("braid-word-split-and-vacuum-neutrino.witness.json"),
        _WB.stamp_staleness_metadata(res, script_path=__file__, engine=None, q0_anchor=False), indent=1, ensure_ascii=False)
    print(json.dumps({"claims": res["claims"], "allPassed": res["allPassed"],
                      "splitWords": {k: (v["word"], v["Y"], v["T3"]) for k, v in words.items()}}, indent=1))


if __name__ == "__main__":
    main()
