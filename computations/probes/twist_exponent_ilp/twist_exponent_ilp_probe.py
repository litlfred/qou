"""Reading-3 (γγ) ILP with a twist-exponent cost (preregistered: PREREGISTRATION.md here).

States V^k in H_3(q), V = σ0 σ1^-1, k = 0..12, convention D, the corpus q pin.
Costs from the ribbon twist (Δ3² acts on block λ by q^{e_λ}, e_λ = 2·Σ contents):
  E0 = |writhe|; E1 = Σ y χ e / Σ y χ; E2 = log_q(tr_M(Δ3² x) / tr_M(x)).
Exploratory, scope (a); mathematics only; mpmath at 40 digits.
"""
from __future__ import annotations

import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[3]
for _p in ("tools/pyhecke/python", "tools/qou-substrate/python", "computations/substrate",
           "computations/hecke", "computations", "computations/probes"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402

import chain_reaction_cascade_probe as P  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from y_lambda_su_n import y_lambda_su_n  # noqa: E402

with mp.workdps(max(80, mp.mp.dps)):
    TOL = mp.mpf("1e-30")
KMAX = 12


def contents(lam):
    return sum(j - i for i, row in enumerate(lam) for j in range(row))


def run(q):
    h = q - 1 / q
    C = P.Chars(3, q)
    y = {tuple(k): mp.mpf(v) for k, v in y_lambda_su_n(3, q, 2).items()}
    lams = [lam for lam, _, _ in C.blocks]
    e = {lam: 2 * contents(lam) for lam in lams}
    one, zero = mp.mpf(1), mp.mpf(0)
    full_twist = [(one, zero, 0), (one, zero, 1)] * 3
    # control: χ_λ(Δ²) = dim·q^{e_λ}
    ft = C.chi(full_twist, ("ft",))
    for (lam, _, dim), val in zip(C.blocks, ft):
        if abs(val - dim * q ** e[lam]) > TOL * max(1, abs(val)):
            raise SystemExit(f"CONTROL FAILED on {lam}: {val} vs {dim * q ** e[lam]}")
    rows = []
    for k in range(KMAX + 1):
        ch = [mp.mpf(dim) for _, _, dim in C.blocks] if k == 0 else C.chi(P.V(0, h) * k, ("a", k))
        tw = C.chi(P.V(0, h) * k + full_twist, ("t", k))
        trx = sum(y[lam] * c for lam, c in zip(lams, ch))
        trtx = sum(y[lam] * c for lam, c in zip(lams, tw))
        E1 = sum(y[lam] * c * e[lam] for lam, c in zip(lams, ch)) / trx
        E2 = mp.log(trtx / trx) / mp.log(q)
        confined = all(c >= -TOL for c in ch)
        rows.append(dict(k=k, writhe=0, chi=ch, confined=confined, E1=E1, E2=E2))
    return rows


def verdict(rows):
    out = {}
    for key in ("E1", "E2"):
        feas = [r for r in rows if r["k"] >= 1 and r["confined"]]
        best = min(r[key] for r in feas)
        argmin = [r["k"] for r in feas if abs(r[key] - best) <= TOL]
        locmin = [r["k"] for r in rows
                  if all(r[key] < rows[j][key] - TOL for j in (r["k"] - 1, r["k"] + 1) if 0 <= j <= KMAX)]
        out[key] = (argmin, locmin)
    return out


def main():
    mp.mp.dps = 40
    grid = [("pin", mp.mpf(Q_50_DIGIT_STR))] + [(f"q={x}", mp.mpf(x)) for x in ("1.01", "1.05", "1.1", "1.15")]
    ok = True
    for name, q in grid:
        rows = run(q)
        v = verdict(rows)
        print(f"== {name}")
        if name == "pin":
            for r in rows:
                print(f"k={r['k']:2d} confined={r['confined']!s:5} chi={[mp.nstr(c, 8) for c in r['chi']]} "
                      f"E1={mp.nstr(r['E1'], 12)} E2={mp.nstr(r['E2'], 12)}")
        for key, (argmin, locmin) in v.items():
            p2 = argmin == [3]
            p3 = locmin == [0, 3, 6, 9, 12]
            ok &= p2 and p3
            print(f"{key}: ILP argmin {argmin} (P2 {'holds' if p2 else 'FAILS'}); local minima {locmin} "
                  f"(P3 {'holds' if p3 else 'FAILS'})")
    print("P1: writhe of V^k is 0 for every k, so E0 selects nothing (all tie).")
    print("OUTCOME:", "SUPPORTED" if ok else "REFUTED")


if __name__ == "__main__":
    main()
