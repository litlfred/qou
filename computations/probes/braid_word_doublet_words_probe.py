#!/usr/bin/env python3
"""Preregistered probe, part 3: is the spectator word forced for the left-handed doublets?

Preregistration: docs/audits/2026-12-15-braid-word-per-chiral-fermion.md, Part 3 (D1-D4),
committed before this file first ran. Exact integer arithmetic; no measured value; nothing
fitted. Writes braid-word-doublet-words.witness.json beside itself.
"""
from __future__ import annotations

import itertools
import json
import sys
from fractions import Fraction as F
from pathlib import Path

_SUBSTRATE_PY = Path(__file__).resolve().parents[2] / "tools" / "qou-substrate" / "python"
if _SUBSTRATE_PY.is_dir() and str(_SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(_SUBSTRATE_PY))
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402  (fills engine/scriptFile/commitSha, I14)

YV, YW = F(1, 2), F(-1, 3)


def analyse(word, k):
    """Strands named by start position. Return (perm, crossings[(s,t,sign)])."""
    pos = list(range(k))  # pos[p] = strand at position p
    cr = []
    for g in word:
        i = abs(g) - 1
        cr.append((pos[i], pos[i + 1], 1 if g > 0 else -1))
        pos[i], pos[i + 1] = pos[i + 1], pos[i]
    perm = [0] * k  # strand s ends at position perm[s]
    for p, s in enumerate(pos):
        perm[s] = p
    return perm, cr


def components(perm):
    seen, comps = set(), []
    for s in range(len(perm)):
        if s in seen:
            continue
        c, x = [], s
        while x not in seen:
            seen.add(x); c.append(x); x = perm[x]
        comps.append(frozenset(c))
    return comps


def lk(cr, A, B):
    t = sum(sg for s, t2, sg in cr if (s in A and t2 in B) or (s in B and t2 in A))
    assert t % 2 == 0
    return t // 2


def doublet_records(k, a, b, maxlen):
    out = []
    for n in range(maxlen + 1):
        for w in itertools.product(range(1, k), repeat=n):
            word = list(w)
            perm, cr = analyse(word, k)
            comps = components(perm)
            for lab in itertools.product("WV", repeat=len(comps)):
                na = sum(len(c) for c, l in zip(comps, lab) if l == "W")
                if (na, k - na) != (a, b):
                    continue
                Vs = frozenset(s for c, l in zip(comps, lab) if l == "V" for s in c)
                Ws = frozenset(range(k)) - Vs
                wcomps = [c for c, l in zip(comps, lab) if l == "W"]
                wwrithe = sum(sg for s, t2, sg in cr if s in Ws and t2 in Ws)
                lkV = lk(cr, Vs, Ws)
                elec = (len(wcomps) == 2 and lk(cr, wcomps[0], wcomps[1]) == 1 and wwrithe == 3)
                out.append({"word": word, "labels": "".join("V" if s in Vs else "W" for s in range(k)),
                            "lkV": lkV, "Wwrithe": wwrithe, "electronColourPart": elec,
                            "Y": str(b * YV + a * YW)})
    return out


def main():
    res = {"preregistration": "docs/audits/2026-12-15-braid-word-per-chiral-fermion.md#part-3", "claims": {}}
    # D1: Q_L in B2, words sigma1^n, n <= 6
    q = doublet_records(2, 1, 1, 6)
    d1 = all(len(r["word"]) % 2 == 0 and r["lkV"] == len(r["word"]) // 2 for r in q)
    d1 &= sorted({len(r["word"]) for r in q}) == [0, 2, 4, 6]
    res["claims"]["D1"] = d1
    res["QL"] = [(r["word"], r["lkV"]) for r in q]
    # D2/D3: L_L in B4 up to length 6
    L = doublet_records(4, 3, 1, 6)
    E = [r for r in L if r["electronColourPart"]]
    linked = [r for r in E if r["lkV"] != 0]
    res["claims"]["D2"] = len(linked) > 0
    minlen = min(len(r["word"]) for r in E)
    shortest = [r for r in E if len(r["word"]) == minlen]
    res["claims"]["D3"] = (minlen == 3 and all(r["lkV"] == 0 for r in shortest)
                           and {tuple(r["word"]) for r in shortest} <= {(1, 2, 1), (2, 1, 2), (2, 3, 2), (3, 2, 3)})
    res["LL_shortest"] = [(r["word"], r["labels"], r["lkV"]) for r in shortest]
    res["LL_linked_examples"] = [(r["word"], r["labels"], r["lkV"]) for r in sorted(linked, key=lambda r: len(r["word"]))[:8]]
    res["LL_counts"] = {"admissible(3,1)": len(L), "withElectronColourPart": len(E), "linked": len(linked),
                        "minLinkedLength": min(len(r["word"]) for r in linked) if linked else None}
    # D4: readout constant per sector
    res["claims"]["D4"] = len({r["Y"] for r in L}) == 1 and len({r["Y"] for r in q}) == 1
    res["preregistered_all_claims_held"] = all(res["claims"].values())
    res.update({"q0Anchor": "independent", "q0AnchorReason": 'exact integer/Fraction braid-word combinatorics; no q, no q_0 is read'})
    atomic_write_json(Path(__file__).with_name("braid-word-doublet-words.witness.json"), _WB.stamp_staleness_metadata(res, script_path=__file__, engine=None, q0_anchor=False), indent=1, ensure_ascii=True)
    print(json.dumps({k: res[k] for k in ("claims", "preregistered_all_claims_held", "LL_counts", "LL_shortest", "LL_linked_examples")}))


if __name__ == "__main__":
    main()
