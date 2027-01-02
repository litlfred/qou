"""Through-strand truncation of the sequential-capture sweep (qou-sv7h). Preregistered: PREREGISTRATION.md, addendum.

Keeps the TL state only on diagrams of defect d = m - through <= 2s and compares the binding
(ratio - 1) with the full sweep. Exact python-flint fmpq. Writes through-truncation.witness.json.
"""
from __future__ import annotations

import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "light_nuclei_a2_a3"))
sys.path.insert(0, os.path.join(HERE, "..", "binding_scale_tl_rust"))
import flint  # noqa: E402

import hecke_tl as T  # noqa: E402
import hecke_flint as F  # noqa: E402  (atom_word for the free nucleon)
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402  (fills engine/scriptFile/commitSha, I14)


def through(t, m):
    return sum(1 for p in range(m) if t[p] >= m)


def sweep(program, R, s=None):
    m, x, peak = 0, {b"": R.one}, 1
    for item in program:
        if item[0] == "open":
            x = {T._open(t, m): c for t, c in x.items()}
            m += 1
        elif item[0] in ("close", "lclose"):
            k = m - 1 if item[0] == "close" else 0
            y = {}
            for t, c in x.items():
                u, loop = T._close(t, m, k)
                y[u] = y.get(u, R.zero) + (c if loop else c * R.di)
            x, m = y, m - 1
        else:
            kind, i = item
            a, y = R.coef[kind], {}
            for t, c in x.items():
                y[t] = y.get(t, R.zero) + a * c
                u, loop = T._mul_e(t, m, i)
                y[u] = y.get(u, R.zero) + (-c * R.d if loop else -c)
            x = y
        if s is not None:
            x = {t: c for t, c in x.items() if m - through(t, m) <= 2 * s}
        peak = max(peak, len(x))
    tot = R.zero
    for t, c in x.items():
        k = T._loops_full(t, m) - m
        tot += c * (R.d ** k if k >= 0 else R.di ** (-k))
    return tot, peak


def seq(A):
    return [(i, j) for j in range(1, A) for i in range(j - 1, -1, -1)]


def chain(A):
    return [(j - 1, j) for j in range(1, A)]


def main():
    rows = []
    for qn, qd in ((3, 2), (111, 100)):
        R = T.Ring(flint.fmpq(qn, qd), flint.fmpq)
        free = {k: sweep(T.word_program(3, F.atom_word(k, [], "over")), R)[0] for k in "pn"}
        for route, bonds_of in (("sequential", seq), ("gg chain", chain)):
            for A in (3, 4, 5, 6):
                order = "p" * ((A + 1) // 2) + "n" * (A // 2)
                fr = flint.fmpq(1)
                for k in order:
                    fr *= free[k]
                for v in ("over", "under"):
                    prog = T.atom_program(order, bonds_of(A), v, lazy_c=True)
                    full, pk_full = sweep(prog, R)
                    b_full = full / fr - 1
                    row = {"q": f"{qn}/{qd}", "route": route, "A": A, "order": order, "variant": v,
                           "binding_full": str(b_full), "peak_full": pk_full, "trunc": []}
                    for s in (0, 1, 2, 3):
                        val, pk = sweep(prog, R, s)
                        b = val / fr - 1
                        err = abs((b - b_full) / b_full)
                        row["trunc"].append({"s": s, "peak": pk, "exact": b == b_full,
                                             "rel_binding_err": flint.arb(err).str(6)})
                    rows.append(row)
                    print(row["q"], route, A, v, pk_full,
                          [(t["s"], t["peak"], t["rel_binding_err"], t["exact"]) for t in row["trunc"]], flush=True)
    seqrows = [r for r in rows if r["route"] == "sequential"]

    def err(r, s):
        return flint.arb(r["trunc"][s]["rel_binding_err"])

    t1 = any(t["exact"] and 2 * t["s"] < r["A"] - 1 for r in seqrows for t in r["trunc"])
    t2 = all(err(r, 2) < flint.arb("1e-3") for r in seqrows if r["q"] == "111/100")
    out = {"q0Anchor": "independent", "description": "Through-strand (defect <= 2s) truncation of the sequential-capture TL sweep vs the full sweep, exact fmpq. Preregistered T1/T2 in PREREGISTRATION.md addendum.",
           "q_note": "111/100 is a rational near q0, not the pin; used for error size only",
           "T1_exact_reduction": t1, "T2_controlled_s2_below_1e-3": t2, "rows": rows}
    atomic_write_json(os.path.join(HERE, "through-truncation.witness.json"), _WB.stamp_staleness_metadata(out, script_path=__file__, engine="flint", q0_anchor=False, q0_anchor_reason='exact fmpq TL through-strand truncation at rational q values (111/100 is a test rational near q0, not the pin)'), indent=1, ensure_ascii=True)
    print("T1", t1, "T2", t2)


if __name__ == "__main__":
    main()
