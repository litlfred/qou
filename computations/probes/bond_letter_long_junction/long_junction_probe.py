#!/usr/bin/env python3
"""Junction bond words of 7-8 vertices: reading 3 at q0, q = 1, and a grid on (1, q0]. See preregistration.md."""
import itertools, json, sys, time
from pathlib import Path
import mpmath as mp
from qou_substrate.witness import atomic_write_json
from sympy import symbols, lambdify
from sympy.combinatorics import Permutation as Pm
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_options"))
sys.path.insert(0, str(HERE.parents[1] / "substrate"))
from hecke_exact import Rep, V  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
mp.mp.dps = 50
Q0 = +Q_MP
qs = symbols("q")
R = Rep(6)
F = V(0) * 3 + V(3) * 3
GRID = [1 + (Q0 - 1) * mp.mpf(k) / 40 for k in range(1, 41)]
def perm(w):
    r = Pm(list(range(6)))
    for s in w:
        r = r * (Pm([[s, s + 1]], size=6) * Pm([[s + 1, s + 2]], size=6))
    return tuple(r.array_form)
def main():
    import os
    shard = os.environ.get("SHARD")  # "i/n": process words with index % n == i
    si, sn = (int(x) for x in shard.split("/")) if shard else (0, 1)
    lengths = [int(a) for a in sys.argv[1:]] or [7, 8]
    out, t0 = [], time.time()
    for L in lengths:
        for n, w in enumerate(itertools.product([1, 2], repeat=L)):
            if n % sn != si:
                continue
            _, chi = R.evaluate(F + sum((V(s) for s in w), []))
            fs = [lambdify(qs, c.as_expr(), "mpmath") for m in chi for c in chi[m]]
            exprs = [c.as_expr() for m in chi for c in chi[m]]
            m0 = min(f(Q0) for f in fs)
            m1 = min(e.subs(qs, 1) for e in exprs)
            p0 = bool(m0 >= -mp.mpf(10) ** -40)
            ident = perm(w) == tuple(range(6))
            grid = None
            if p0 and not ident:
                grid = min(min(f(q) for f in fs) for q in GRID)
            rec = dict(word="".join(map(str, w)), len=L, identity_q1=ident, pass_q0=p0,
                       min_q0=mp.nstr(m0, 12), min_q1=str(m1),
                       min_grid=None if grid is None else mp.nstr(grid, 12))
            out.append(rec)
            if p0 and not ident:
                print(rec, flush=True)
            if n % 32 == 0:
                print(f"L={L} {n} words, {time.time()-t0:.0f}s", flush=True)
    full = [r for r in out if r["pass_q0"] and not r["identity_q1"] and float(r["min_q1"]) >= 0
            and float(r["min_grid"]) >= -1e-40]
    summary = {L: dict(words=sum(r["len"] == L for r in out),
                       pass_q0=sum(r["len"] == L and r["pass_q0"] for r in out),
                       nontrivial_pass_q0=sum(r["len"] == L and r["pass_q0"] and not r["identity_q1"] for r in out))
               for L in lengths}
    print("summary", summary)
    print("non-trivial words passing at q0, q = 1 and the grid:", [r["word"] for r in full])
    print(("PASS" if not full else "FAIL"), "P1 no non-trivial word passes at q = 1 and on the grid")
    print(("PASS" if any(v["nontrivial_pass_q0"] for v in summary.values()) else "FAIL"),
          "P2 some non-trivial word passes at q0")
    atomic_write_json(HERE / (f"long-junction-{'-'.join(map(str,lengths))}" + (f"-shard{si}of{sn}" if shard else "") + ".result.json"),
                      dict(summary=summary, full_interval_passers=[r["word"] for r in full], words=out), indent=1)
if __name__ == "__main__":
    main()
