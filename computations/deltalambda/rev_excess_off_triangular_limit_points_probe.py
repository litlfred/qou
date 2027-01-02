#!/usr/bin/env python3
r"""
rev_excess_off_triangular_limit_points_probe.py -- the excess e_n = M_n - A sqrt(2n + 1/4) has
fixed-offset lower limits ABOVE the conjectured kappa = -10.72317 at almost every offset r
(qou-fxym, arc qou-3e6w / qou-hok7).

## PREREGISTERED (written and committed before the first run of this file)

Background.  qou-fxym's 2026-11-28 entry refuted "e_n -> kappa for every n" by two explicit shape
families at offsets r = 14 and r = 21, with values -8.61162632203045 and -7.99685760615951.  Its
scratch code was lost.  A scratch local search (float64 ranking only, /tmp, not committed) then
found explicit edge shapes for every offset r = 0..51.  This probe evaluates exactly those shapes
in mpmath; it does no search.

Setup (as rev_bounded_excess_lower_bound_probe.py): eps(x) = -log(1 - q0^{-2x}), F = partial sums,
A = sum eps(odd), L = ln q0, q0 the proton pin.  For a partition lam of n = T_k + r (0 <= r <= k),
    Psi(lam) = sum_cells eps(h) - F(n) - L (H(lam) - H_min(n)),   H = sum of hooks,
    H_min(n) = P_k + r(k+1),  and M_n = max_lam Psi(lam).
A shape is a beta-set gap sequence, top to bottom, ending at beta = 0:
    gaps = top + [2]*bulk + bottom.
Its value is  V = Psi(lam) - A (k + 1/2).  Since sqrt(2n + 1/4) - (k + 1/2) -> 0 at fixed r,
a bulk-independent V gives  liminf_k e_{T_k + r} >= V.

Predictions:
  P1  The two 2026-11-28 families reproduce: offsets 14 and 21, H - H_min = 8 and 15,
      V = -8.61162632203045 and -7.99685760615951 to 1e-13.  The beta-form evaluator agrees with
      a direct hook count on both (bulk 40) to 1e-40.
  P2  Every table shape is bulk-independent: |V(bulk 200) - V(bulk 400)| < 1e-25, and its offset
      is the listed r at both bulks.
  P3  V > kappa = -10.72317 for every listed r in 4..51, and V < kappa for r = 0..3 (the search
      did not reach the triangular optimum, so r = 0..3 are NOT claimed to be below kappa).
  P4  The largest V in the table is at r = 37 and equals -7.24253094 to 1e-6, i.e. about 3.48
      above kappa.

What a pass establishes (scope).  Lower bounds on the fixed-offset lower limits, by explicit
construction.  Together with the proved bracket -21.955 <= e_n <= 85.366 nothing else changes.
If the triangular limit of e_n is kappa (the certified e_inf arc, qou-as81), then P3 shows e_n
has no limit.  A pass does NOT give the values of the limits (the search is local), NOT their
supremum, and NOT the correct replacement conjecture.  No physics number moves: this arc gates
nothing since the 2026-11-22 ruling.

Arithmetic: mpmath 60 dps; partitions are exact integers.  No float64.
Witness: computations/rev-excess-off-triangular-limit-points.witness.json.
"""

from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import WitnessBuilder, _mpf_strict_json_default, atomic_write_json  # noqa: E402
import json
import os
import sys
import time
from datetime import datetime, timezone

_HERE = os.path.dirname(os.path.abspath(__file__))
_COMPUTATIONS = os.path.dirname(_HERE)
for _p in (_COMPUTATIONS, _HERE):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from mpmath import mp  # noqa: E402

import rev_sharp_coefficient_upper_bound_probe as base  # noqa: E402  (sets mp.dps = 60)
import rev_bounded_excess_lower_bound_probe as lower  # noqa: E402

mp.dps = 60
Q0, LNQ = base.Q0, base.LNQ
EPS, F = base.EPS, base.F
A_CONST, C_CONST = base.A_CONST, base.C_CONST
B_CONST = lower.B_CONST
NEPS = len(EPS)

# kappa = e_inf - A/2 - B - C (qou-hok7, 2026-09-13); recorded value -10.72317.
E_INF = mp.mpf("2.43929645512078402706542884314")
KAPPA = E_INF - A_CONST / 2 - B_CONST - C_CONST

FAMILIES_1128 = [
    (14, [3, 3, 2, 3, 2], [1, 2, 2, 1, 2, 1, 2], 8, "-8.61162632203045"),
    (21, [3, 3, 2, 3, 2, 2, 3, 2], [2, 2, 2, 1, 2, 2, 1, 2, 1, 2], 15, "-7.99685760615951"),
]

# (r, top edge, bottom edge): from the scratch local search; fixed before this file first ran.
TABLE = [
    (0, [3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 1, 2], [1, 2, 1, 2, 1]),
    (1, [3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 1, 2], [1, 2, 2, 1, 2, 1, 1]),
    (2, [4, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 1, 2], [1, 2, 2, 1, 1, 2]),
    (3, [3, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 1, 2], [1, 2, 2, 2, 1, 1, 2]),
    (4, [3, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 1, 2], [1, 2, 1, 2, 1, 2]),
    (5, [4, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 1, 2], [1, 2, 1, 2, 1, 2]),
    (6, [3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 1, 2], [1, 2, 1, 2, 1, 2]),
    (7, [3, 3, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 1, 2], [1, 2, 1, 2, 1, 2]),
    (8, [3, 2, 3], [2, 1, 2, 2, 1, 2]),
    (9, [3, 3, 3], [1, 2, 1, 2]),
    (10, [3, 3, 3], [1, 2, 2, 1, 2, 1]),
    (11, [4, 2, 3, 2], [1, 2, 1, 2, 1, 2]),
    (12, [3, 3, 3, 2], [2, 1, 2, 1, 2, 1, 2]),
    (13, [3, 3, 3], [1, 2, 2, 1, 2, 1, 2]),
    (14, [3, 3, 2, 3, 2, 2, 2], [2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (15, [3, 3, 2, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (16, [3, 3, 2, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2]),
    (17, [3, 3, 2, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 1, 2]),
    (18, [3, 3, 3, 2, 3], [2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (19, [3, 3, 3, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2]),
    (20, [3, 3, 3, 2, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2]),
    (21, [3, 3, 3, 2, 2, 3, 2], [2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2]),
    (22, [4, 2, 3, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2, 1, 2]),
    (23, [3, 3, 3, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2, 1, 2]),
    (24, [3, 3, 3, 2, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2, 1, 2]),
    (25, [3, 3, 2, 3, 2, 3, 2, 2, 2, 2], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2, 1, 2]),
    (26, [3, 3, 2, 3, 2, 3, 2], [1, 2, 2, 1, 2, 2, 1, 2, 1, 2, 1, 1]),
    (27, [3, 3, 2, 3, 2, 2, 3, 2], [1, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (28, [3, 3, 2, 3, 2, 2, 3, 2], [1, 2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (29, [3, 3, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2, 1, 2]),
    (30, [3, 3, 2, 2, 3, 2, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2, 1, 2]),
    (31, [3, 3, 2, 3, 2, 2, 3, 2], [1, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2]),
    (32, [4, 3, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (33, [3, 3, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 1, 2, 2, 1, 2]),
    (34, [3, 3, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2]),
    (35, [4, 3, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2]),
    (36, [3, 3, 2, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (37, [3, 3, 2, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (38, [4, 2, 3, 2, 2, 3, 2, 2, 2, 3, 2], [1, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (39, [4, 2, 3, 2, 2, 3, 2, 2, 2, 3, 2], [1, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (40, [4, 3, 2, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 1, 2, 1, 2]),
    (41, [4, 3, 2, 3, 2, 2, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (42, [4, 2, 3, 2, 2, 3, 2, 2, 2, 3, 2], [1, 2, 2, 2, 1, 2, 2, 2, 1, 2, 1, 2, 1, 2]),
    (43, [3, 3, 2, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (44, [4, 3, 2, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (45, [3, 3, 3, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (46, [4, 2, 3, 2, 2, 3, 2, 2, 2, 3, 2], [1, 2, 2, 2, 2, 1, 2, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (47, [3, 3, 3, 2, 2, 2, 3, 2, 2, 2, 3], [2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 2]),
    (48, [3, 2, 3, 2, 3, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 3, 2], [2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 1, 2]),
    (49, [5, 3, 2, 2, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2], [1, 2, 2, 2, 2, 1, 2, 2, 2, 1, 1, 2]),
    (50, [4, 2, 3, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 3, 1], [1, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1]),
    (51, [2, 2, 3, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 3, 1], [1, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 1, 2, 1]),
]


def tri(k: int) -> int:
    return k * (k + 1) // 2


def betas_of(gaps):
    out, s = [0], 0
    for g in reversed(gaps):
        s += g
        out.append(s)
    return out[::-1]  # decreasing, last is 0


def partition_of(betas):
    ell = len(betas)
    lam = [betas[i] - (ell - 1 - i) for i in range(ell)]
    return [x for x in lam if x > 0]


def k_r(n: int):
    k = 0
    while tri(k + 1) <= n:
        k += 1
    return k, n - tri(k)


def hook_sum_H(lam) -> int:
    n = sum(lam)
    n_lam = sum(i * x for i, x in enumerate(lam))
    n_conj = sum(x * (x - 1) // 2 for x in lam)
    return n_lam + n_conj + n


def eps_hooks_beta(betas):
    """sum_c eps(h) = sum_i F(beta_i) - sum_{i<j} eps(beta_i - beta_j) (padding-invariant)."""
    one = mp.fsum(F(b) for b in betas)
    pair = mp.fsum(EPS[betas[i] - betas[j]] for i in range(len(betas)) for j in range(i + 1, len(betas)))
    return one - pair


def eps_hooks_direct(lam):
    conj = [sum(1 for x in lam if x > j) for j in range(lam[0])]
    return mp.fsum(EPS[lam[i] - j + conj[j] - i - 1] for i in range(len(lam)) for j in range(lam[i]))


def shape_value(top, bottom, bulk, direct=False):
    betas = betas_of(top + [2] * bulk + bottom)
    if betas[0] >= NEPS:
        raise ValueError("eps table too short")
    lam = partition_of(betas)
    n = sum(lam)
    k, r = k_r(n)
    hmin = k * (k + 1) * (2 * k + 1) // 6 + r * (k + 1)
    dH = hook_sum_H(lam) - hmin
    se = eps_hooks_direct(lam) if direct else eps_hooks_beta(betas)
    psi = se - F(n) - LNQ * dH
    return {"n": n, "k": k, "r": r, "dH": dH, "V": psi - A_CONST * (k + mp.mpf(1) / 2),
            "sum_eps": se}


def main() -> int:
    t0 = time.time()
    results = []

    def check(name, ok, detail):
        results.append({"name": name, "pass": bool(ok), "detail": detail})
        print(("PASS " if ok else "FAIL ") + name + ": " + detail)

    print("rev_excess_off_triangular_limit_points_probe")
    print(f"kappa = {mp.nstr(KAPPA, 15)}")

    # P1
    ok1, det = True, []
    for r, top, bot, dH, val in FAMILIES_1128:
        a = shape_value(top, bot, 40)
        b = shape_value(top, bot, 40, direct=True)
        c = shape_value(top, bot, 200)
        agree = abs(a["sum_eps"] - b["sum_eps"])
        good = (c["r"] == r and c["dH"] == dH and abs(c["V"] - mp.mpf(val)) < mp.mpf("1e-13")
                and agree < mp.mpf("1e-40"))
        ok1 &= good
        det.append(f"r={c['r']} dH={c['dH']} V={mp.nstr(c['V'], 16)} beta-vs-direct {mp.nstr(agree, 3)}")
    check("P1_1128_families_reproduce", ok1, "; ".join(det))

    # P2
    rows, worst, bad_r = [], mp.mpf(0), []
    for r, top, bot in TABLE:
        a = shape_value(top, bot, 200)
        b = shape_value(top, bot, 400)
        d = abs(a["V"] - b["V"])
        worst = max(worst, d)
        if not (a["r"] == r and b["r"] == r):
            bad_r.append(r)
        rows.append({"r": r, "top": top, "bottom": bot, "dH": a["dH"], "V": b["V"],
                     "V_minus_kappa": b["V"] - KAPPA, "bulk_diff": d,
                     "n_at_bulk_400": b["n"], "k_at_bulk_400": b["k"]})
    check("P2_bulk_independent", worst < mp.mpf("1e-25") and not bad_r,
          f"{len(rows)} shapes; max |V(200) - V(400)| = {mp.nstr(worst, 3)}; offset mismatches {bad_r}")

    # P3
    above = [rw["r"] for rw in rows if rw["V"] > KAPPA]
    want = [r for r, _, _ in TABLE if 4 <= r <= 51]
    below_small = [rw["r"] for rw in rows if rw["r"] <= 3 and rw["V"] < KAPPA]
    check("P3_above_kappa", above == want and below_small == [0, 1, 2, 3],
          f"V > kappa at r = {above[0]}..{above[-1]} ({len(above)} offsets); "
          f"below at r = {below_small} (search did not reach the triangular optimum)")

    # P4
    top_row = max(rows, key=lambda rw: rw["V"])
    check("P4_max_at_r37", top_row["r"] == 37 and abs(top_row["V"] - mp.mpf("-7.24253094")) < mp.mpf("1e-6"),
          f"max V = {mp.nstr(top_row['V'], 15)} at r = {top_row['r']}, "
          f"{mp.nstr(top_row['V'] - KAPPA, 6)} above kappa")

    for rw in rows:
        print(f"  r={rw['r']:3d} dH={rw['dH']:3d} V={mp.nstr(rw['V'], 14):>18} "
              f"V-kappa={mp.nstr(rw['V_minus_kappa'], 8):>12}")

    n_pass = sum(1 for x in results if x["pass"])
    print(f"{n_pass}/{len(results)} checks pass; {time.time() - t0:.1f} s")

    witness = {
        "description": "Fixed-offset lower limits of e_n = M_n - A sqrt(2n+1/4) by explicit shapes "
                       "(qou-fxym): lower bounds only, not values or supremum.",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q0Value": mp.nstr(Q0, 50), "q0_anchor": "physical_proton", "q0Anchor": "proton",
        "constants": {"A": mp.nstr(A_CONST, 40), "B": mp.nstr(B_CONST, 40), "C": mp.nstr(C_CONST, 40),
                      "e_inf": mp.nstr(E_INF, 30), "kappa": mp.nstr(KAPPA, 30), "ln_q0": mp.nstr(LNQ, 40)},
        "checks": results,
        "rows": [{k: (mp.nstr(v, 30) if isinstance(v, mp.mpf) else v) for k, v in rw.items()} for rw in rows],
        "scope": "a: explicit constructions; lower bounds on liminf_k e_{T_k+r}. Not the limits, not sup_r.",
    }
    WitnessBuilder.stamp_staleness_metadata(
        witness,
        script_path=__file__,
        q0_anchor="proton",
        q0_value=mp.nstr(Q0, 50),
    )
    out = os.path.join(_COMPUTATIONS, "rev-excess-off-triangular-limit-points.witness.json")
    atomic_write_json(out, json.loads(json.dumps(witness, sort_keys=True, default=_mpf_strict_json_default)),
                      indent=2, ensure_ascii=True)
    return 0 if n_pass == len(results) else 1


if __name__ == "__main__":
    sys.exit(main())
