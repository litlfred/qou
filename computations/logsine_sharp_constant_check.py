#!/usr/bin/env python3
"""Does `phi_smooth_defect_sharp` state the right thing?  Measured: yes.

The Lean theorem `QOU.Knot.FigureEightVolume.phi_smooth_defect_sharp`
(`LogSineSharpConstant.lean`, sorry-free) asserts, for every 0 < h and every
n >= 1 with n*h < pi,

    | S(h, n)  -  (h/2)*(phi(n h) - phi(h)) |   <=   (h^2/2)*(phi'(h) - phi'(n h)),

    S(h, n) := sum_{i=1}^{n-1} int_{i h}^{(i+1) h} (phi((i+1) h) - phi(u)) du,
    phi(x)  := log(2 sin x) - log x,     phi'(x) := cot x - 1/x.

The COMPILER guarantees the proof.  It cannot tell me the statement is the one
van der Veen needs, nor that the bound is not vacuously loose.  This probe
checks both, against the same grid the earlier evidence probe used
(`logsine_smooth_defect_constant.py`, h = pi/N, n = N/2, so r = 1/2):

 1. the inequality holds (it must -- a violation would mean the Lean statement
    and this transcription of it disagree, i.e. I mis-stated it);
 2. the residual really is O(h^2), not O(h) -- so the identified term
    (h/2)(phi(nh) - phi(h)) is the leading behaviour and not a coincidence;
 3. the identified term agrees with the earlier probe's measured limit,
    (1/2)(phi(n h) - log 2), which is the MIDPOINT of the interval that
    `smooth_defect_squeeze` proves and provably cannot narrow.  phi(h) -> log 2
    as h -> 0, so the two descriptions coincide in the limit; the i = 0 cell
    that this theorem excludes contributes at most |phi(h) - log 2| after
    scaling by 1/h, and so drops out.

Audit-only; no wiring.  mpmath end to end (no float64 anywhere, per AGENTS.md).
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from _precision import set_compute_dps  # noqa: E402
from fractions import Fraction  # noqa: E402
from closed_form_cuts import logsine_phi_integral  # noqa: E402


def phi(x):
    return mp.log(2 * mp.sin(x)) - mp.log(x)


def phi_deriv(x):
    return mp.cos(x) / mp.sin(x) - 1 / x


def interior_defect(h, n):
    """S(h, n): the interior cells i = 1 .. n-1 (the cells covering [h, nh]).

    h = pi/N. In CLOSED FORM, no quadrature: the integrals of phi over the cells
    telescope to int_h^{nh} phi = Lambda(h) - Lambda(nh) - [u log u - u]_h^{nh}
    (closed_form_cuts.logsine_phi_integral, Clausen cuts at rational multiples
    of pi), so S = h * sum_i phi((i+1)h) - int_h^{nh} phi."""
    N = Fraction(int(mp.nint(mp.pi / h)))
    riemann = h * mp.fsum(phi((i + 1) * h) for i in range(1, n))
    return riemann - logsine_phi_integral(1 / N, n / N)


def main() -> int:
    set_compute_dps()
    print(__doc__.split("\n")[0], "\n")

    rows = []
    prev_resid = None
    for N in (200, 400, 800, 1600):
        h = mp.pi / N
        n = N // 2
        S = interior_defect(h, n)
        term = h / 2 * (phi(n * h) - phi(h))
        bound = h ** 2 / 2 * (phi_deriv(h) - phi_deriv(n * h))
        resid = abs(S - term)
        holds = bool(resid <= bound)
        # ratio against the earlier probe's measured limit, (1/2)(phi(nh) - log 2)
        old_limit = (phi(n * h) - mp.log(2)) / 2
        ratio = None if prev_resid is None else prev_resid / resid
        rows.append(
            {
                "N": N,
                "h": mp.nstr(h, 10),
                "S": mp.nstr(S, 12),
                "identified_term": mp.nstr(term, 12),
                "residual": mp.nstr(resid, 8),
                "lean_bound": mp.nstr(bound, 8),
                "inequality_holds": holds,
                "scaled_term_over_h": mp.nstr(term / h, 12),
                "earlier_probe_limit": mp.nstr(old_limit, 12),
                "residual_halving_ratio": None if ratio is None else mp.nstr(ratio, 6),
            }
        )
        print(
            f"  N={N:5d}  resid={mp.nstr(resid, 4)}  bound={mp.nstr(bound, 4)}"
            f"  holds={holds}"
            + ("" if ratio is None else f"  resid ratio vs prev N={mp.nstr(ratio, 5)}")
        )
        prev_resid = resid

    all_hold = all(r["inequality_holds"] for r in rows)
    # halving h should quarter an O(h^2) residual; accept [3.4, 4.6]
    ratios = [mp.mpf(r["residual_halving_ratio"]) for r in rows if r["residual_halving_ratio"]]
    order_two = all(mp.mpf("3.4") <= t <= mp.mpf("4.6") for t in ratios)
    last = rows[-1]
    term_matches_old = abs(
        mp.mpf(last["scaled_term_over_h"]) - mp.mpf(last["earlier_probe_limit"])
    ) < mp.mpf("1e-3")

    print(
        f"\n  VERDICT: inequality holds at every N ({all_hold}); residual is"
        f" O(h^2) — it quarters when h halves ({order_two}); the identified"
        f" term matches the earlier probe's measured limit ({term_matches_old})."
    )

    try:
        commit_sha = subprocess.run(
            ["git", "log", "-1", "--format=%H"],
            capture_output=True, text=True, cwd=Path(__file__).parent, check=True,
        ).stdout.strip()
    except Exception:
        commit_sha = "unknown"

    witness = {
        "engine": "mpmath",
        "scriptFile": "logsine_sharp_constant_check.py",
        "commitSha": commit_sha,
        "description": (
            "Statement-level check of QOU.Knot.FigureEightVolume."
            "phi_smooth_defect_sharp: the proved inequality holds numerically, "
            "its residual is O(h^2) so the identified Euler-Maclaurin term "
            "(h/2)(phi(nh) - phi(h)) is the leading behaviour, and that term "
            "reproduces the limit measured in logsine_smooth_defect_constant.py "
            "-- the 1/2 the antitone squeeze cannot pin (bean qou-shrp)."
        ),
        "computation": "logsine_sharp_constant_check",
        "audit_only": True,
        "precision_dps": 30,
        "rows": rows,
        "inequality_holds_everywhere": all_hold,
        "residual_is_order_h_squared": bool(order_two),
        "identified_term_matches_earlier_limit": bool(term_matches_old),
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }
    out = Path(__file__).with_name("logsine-sharp-constant-check.witness.json")
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. no q0 in this producer's cone; stamp provenance only.
    from qou_substrate.witness import WitnessBuilder as _WB
    import os as _os  # noqa: E402 -- provenance stamp
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=False)
    atomic_write_json(out, witness, indent=1, ensure_ascii=True)
    print(f"  witness -> {out.name}")
    return 0 if (all_hold and order_two and term_matches_old) else 1


if __name__ == "__main__":
    sys.exit(main())
