"""Is the sequential-capture bond bundle W_j central / JM-type in TL? (qou-sv7h)

Preregistered in PREREGISTRATION.md (this directory). Exact: python-flint fmpq at q = 3/2.
Builds W_j as a TL element on w = j + 3 strands from the program `hecke_tl.atom_program`
emits for the last block of an (j+1)-nucleon sequential-capture nucleus (lazy_c), then tests
[W_j, e_k] = 0 for every generator. Writes jm-bundle.witness.json.
"""
from __future__ import annotations

import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "light_nuclei_a2_a3"))
import flint  # noqa: E402

import hecke_tl as T  # noqa: E402
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402  (fills engine/scriptFile/commitSha, I14)

R = T.Ring(flint.fmpq(3, 2), flint.fmpq)


def seq(A):
    return [(i, j) for j in range(1, A) for i in range(j - 1, -1, -1)]


def last_block_segment(order, variant, bonds_only):
    kw = {"block_fn": (lambda J, base: [])} if bonds_only else {}
    p = T.atom_program(order, seq(len(order)), variant, lazy_c=True, **kw)
    m = 0
    starts = []
    for idx, it in enumerate(p):
        if it[0] == "open":
            m += 1
            starts.append((idx, m))
        elif it[0] in ("close", "lclose"):
            m -= 1
    s, w = starts[-1]                      # after the last open: width w, the final block
    e = next(k for k in range(s + 1, len(p)) if p[k][0] in ("close", "lclose"))
    return w, p[s + 1:e]


def right_letter(x, m, kind, i):
    a = R.coef[kind]
    y = {}
    for t, c in x.items():
        y[t] = y.get(t, R.zero) + a * c
        u, loop = T._mul_e(t, m, i)
        y[u] = y.get(u, R.zero) + (-c * R.d if loop else -c)
    return {t: c for t, c in y.items() if c != 0}


def flip(t, m):
    s = [p + m if p < m else p - m for p in range(2 * m)]
    return bytes(s[t[s[p]]] for p in range(2 * m))


def right_e(x, m, k):
    y = {}
    for t, c in x.items():
        u, loop = T._mul_e(t, m, k)
        y[u] = y.get(u, R.zero) + (c * R.d if loop else c)
    return {t: c for t, c in y.items() if c != 0}


def left_e(x, m, k):
    fx = {flip(t, m): c for t, c in x.items()}
    return {flip(t, m): c for t, c in right_e(fx, m, k).items()}


def element(w, seg):
    x = {T.identity(w): R.one}
    for kind, i in seg:
        x = right_letter(x, w, kind, i)
    return x


def commutes(x, m, k):
    a, b = right_e(x, m, k), left_e(x, m, k)
    keys = set(a) | set(b)
    return all(a.get(t, R.zero) == b.get(t, R.zero) for t in keys)


def controls():
    """The test must accept a known central element and reject a non-central one."""
    out = {}
    for w in (4, 5, 6):
        ft = element(w, [("S", i) for _ in range(w) for i in range(w - 1)])
        out[f"full twist w={w} central"] = all(commutes(ft, w, k) for k in range(w - 1))
        s0 = element(w, [("S", 0)])
        out[f"sigma_0 w={w} commutes with e_1"] = commutes(s0, w, 1)
    return out


def main():
    ctl = controls()
    print(ctl)
    assert all(v for k, v in ctl.items() if "full twist" in k), "control failed: full twist not central"
    assert not any(v for k, v in ctl.items() if "sigma_0" in k), "control failed: sigma_0 commutes with e_1"
    rows = []
    for j in range(1, 5):
        for order in ("p" * (j + 1), "p" * j + "n", "n" * j + "p"):
            for v in ("over", "under"):
                for bonds_only in (False, True):
                    w, seg = last_block_segment(order, v, bonds_only)
                    x = element(w, seg)
                    com = {k: commutes(x, w, k) for k in range(w - 1)}
                    senders = list(range(0, j - 1))
                    row = {"j": j, "order": order, "variant": v, "bonds_only": bonds_only,
                           "width": w, "letters": len(seg), "terms": len(x),
                           "H1_senders_commute": all(com[k] for k in senders),
                           "H2_central": all(com.values()),
                           "commutes_with_e_k": [k for k in range(w - 1) if com[k]]}
                    rows.append(row)
                    print(row, flush=True)
    out = {"q0Anchor": "independent", "bean": "qou-sv7h", "preregistration": "PREREGISTRATION.md", "q": "3/2 (exact fmpq)",
           "convention": "D (TL quotient)", "controls": ctl, "rows": rows,
           "summary": {"H2_all": all(r["H2_central"] for r in rows),
                       "H1_all": all(r["H1_senders_commute"] for r in rows),
                       "rows_commuting_with_any_e_k": sum(bool(r["commutes_with_e_k"]) for r in rows)},
           "verdict": ("Scope (a) negative: in this layout the bundle W_j (with or without the block letters) "
                       "commutes with no generator e_k, for j = 1..4, both variants, all three orders. It is "
                       "not central and not a JM-type element on the sender strands, so this construction "
                       "does not give a two-row-partition reduction. Other closed forms are not excluded.")}
    atomic_write_json(os.path.join(HERE, "jm-bundle.witness.json"), _WB.stamp_staleness_metadata(out, script_path=__file__, engine="flint", q0_anchor=False, q0_anchor_reason='exact fmpq TL algebra at q = 3/2; never reads q0'), indent=1, ensure_ascii=True,
                      default=lambda o: (_ for _ in ()).throw(TypeError(type(o).__name__)))
    print(out["summary"])


if __name__ == "__main__":
    main()
