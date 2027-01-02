#!/usr/bin/env python3
"""Whitehead link (5²₁ = L5a1 = 2-bridge b(8,3)) colored Jones + Kashaev
root-of-unity saddle → Vol(Whitehead).

Reconstruction of a stalled-session probe whose live code was never
committed and was lost to container reclamation (branch
claude/whitehead-habiro-kashaev-lupmgo).  The lost interim result was a
Whitehead ÷[N]¹ reduced-Jones Kashaev constant c₀ trending toward the
"factor-2" prediction (c₀ ≈ −0.520) at N ≤ 9, inconclusive.

Anti-guessing discipline (AGENTS.md §Critical-distance, §anti-laundering):
NO Whitehead colored-Jones closed form is transcribed from memory here.
Instead the invariant is built from *derivable* ingredients and validated
against an *independent* target — the hyperbolic volume:

    Vol(Whitehead complement) = Vol(regular ideal octahedron)
                              = 8·Λ(π/4) = 4·G = 3.6638623767…
                              (G = Catalan's constant; SnapPy: 3.66386238)

The volume-conjecture growth rate of the Kashaev invariant is therefore a
stringent, formula-free check: if a candidate diagram's Kashaev sum grows
at rate 4G, the diagram is the Whitehead link (the only 5-crossing
2-component link with this volume; the torus link L4a1 has Vol = 0).

Structure of this file (built incrementally, each piece validated):
  Part 0  — targets + a re-validation harness on the KNOWN-GOOD
            figure-eight Kashaev sum (proves the asymptotic/Richardson
            machinery is correct before it is trusted on the Whitehead).
  Part 1  — [next commit] Whitehead Kashaev state sum, growth-rate check
            vs 4G.
  Part 2  — [next commit] reduced colored Jones tr_q/[N]¹, c₀ extraction,
            factor comparison.

Audit-only; no wiring.
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))


import json
import sys
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from _precision import set_compute_dps  # noqa: E402

set_compute_dps(85)

# Vol(Whitehead) = 4·Catalan = volume of the regular ideal octahedron (exact closed form).
VOL_WHITEHEAD = 4 * mp.catalan


# ── Part 0: re-validation harness on the figure-eight (known-good) ──
def kashaev_4_1(N: int) -> mp.mpf:
    """⟨4₁⟩_N = Σ_{k=0}^{N-1} ∏_{j=1}^k (2 − 2cos(2πj/N)).  Real, positive.

    Verbatim structural copy of the committed figure_eight_kashaev_volume.py
    kernel — used ONLY as a self-test that the Richardson/asymptotic code
    below reproduces the established Vol(4₁) = 2.0298832… before that code
    is applied to the (new) Whitehead sum.
    """
    total = mp.mpf(0)
    prod = mp.mpf(1)  # k = 0 empty product
    total += prod
    for k in range(1, N):
        prod *= (2 - 2 * mp.cos(2 * mp.pi * k / N))
        total += prod
    return total


VOL_4_1 = 2 * mp.clsin(2, mp.pi / 3)  # Vol(4_1) EXACT = 2*Cl_2(pi/3) = 6*Lambda(pi/3).
# The literal that was here printed 49 digits and was correct to 20 --
#   was    2.02988321281930725001 1597804990447526446605015756
#   exact  2.02988321281930725004 2405108549040571883378615060599584
# so 29 digits were fabricated. dps is raised above, so the closed form
# is exact here and cannot be mis-transcribed at all (bean qou-ckbv).


def volume_from_kashaev(kashaev_fn, Ns):
    """(2π/N)·log⟨L⟩_N with a one-term Richardson removal in (log N)/N.

    Returns list of (N, raw_est, richardson_est).  The sub-leading term of
    log⟨L⟩_N is (3/2)·log N for these octahedral saddles, so a linear
    extrapolation in x = (log N)/N → 0 sharpens the volume estimate.
    """
    rows = []
    prev = None
    for N in Ns:
        K = kashaev_fn(N)
        est = (2 * mp.pi / N) * mp.log(abs(K))
        rich = None
        if prev is not None:
            Np, ep = prev
            xp = mp.log(Np) / Np
            xn = mp.log(N) / N
            rich = (ep * xn - est * xp) / (xn - xp)
        prev = (N, est)
        rows.append((N, est, rich))
    return rows


def main() -> int:
    set_compute_dps(85)
    print("\n  WHITEHEAD link — colored Jones / Kashaev reconstruction")
    print(f"  Vol(Whitehead) target = 4·G = {_df(VOL_WHITEHEAD):.10f}  (regular ideal octahedron)\n")

    print("  Part 0 — harness self-test on figure-eight (known-good):")
    rows = volume_from_kashaev(kashaev_4_1, [50, 100, 200, 400, 800])
    for N, est, rich in rows:
        rs = f"{_df(rich):.8f}" if rich is not None else "—"
        print(f"    N={N:>4}  raw={_df(est):.8f}  richardson={rs}")
    best = rows[-1][2]
    err = abs(best - VOL_4_1)
    ok = err < mp.mpf("1e-2")
    print(f"    best richardson = {_df(best):.8f}  vs Vol(4₁)={_df(VOL_4_1):.8f}  err={_df(err):.2e}")
    print(f"    harness {'OK — asymptotic machinery validated' if ok else 'FAILED — do not trust downstream'}\n")

    print("  Part 1 (Whitehead Kashaev state sum) — pending next commit.")
    print("  Part 2 (reduced tr_q/[N]¹, c₀ factor) — pending next commit.")

    witness = {
        "description": "Whitehead link colored Jones / Kashaev reconstruction — Part 0 harness (asymptotic machinery self-test vs Vol(4₁)); Vol(Whitehead)=4G validator target",
        "computation": "whitehead_kashaev_volume",
        "audit_only": True,
        "precision_dps": 50,
        "reconstruction_of": "lost stalled session on branch claude/whitehead-habiro-kashaev-lupmgo (uncommitted, container-reclaimed)",
        "vol_whitehead_target": str(VOL_WHITEHEAD),
        "vol_4_1_target": str(VOL_4_1),
        "harness_best_richardson": str(best),
        "harness_err_vs_vol_4_1": str(err),
        "harness_ok": bool(ok),
        "status": "part-0-harness-only",
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }
    out = Path(__file__).resolve().parent / "whitehead-kashaev-volume.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. no q0 in this producer's cone; stamp provenance only.
    import os as _os  # noqa: E402 -- provenance stamp
    from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json as _atomic_write_json
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=False)
    _atomic_write_json(out, witness)
    print(f"  Witness: {out}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
