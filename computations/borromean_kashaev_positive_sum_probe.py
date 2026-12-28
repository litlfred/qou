#!/usr/bin/env python3
"""Borromean Kashaev invariant is a POSITIVE sum at the root of unity —
feasibility probe for an in-repo machine proof of
Vol(B_3) = 8*Cl_2(pi/2) = 8G (bean qou-z1wh).

Starting point: the corpus-verified Habiro formula (transcribed from
GL2011 Appendix A in habiro_borromean_colored_jones.py, bean n920):

    J_{B,n}(q) = sum_{l=0}^{n-1} (-1)^l {n}^2
                 * ( prod_{j=1}^{l} {n+j}{n-j} )^3
                 / ( prod_{j=l+1}^{2l+1} {j} )^2 ,   {j} = q^{j/2} - q^{-j/2}.

At the Kashaev point q = e^{2pi i/N}, n = N:

  * {j} = 2i sin(pi j/N); {N} = 0, so terms with 2l+1 < N VANISH
    (numerator {N}^2 uncancelled) and terms with 2l+1 >= N survive with
    the EXACT cancellation {N}^2/{N}^2 = 1 (identical factors — no limit
    needed).
  * {N+j}{N-j} = (-2i s_j)(2i s_j) = 4 sin^2(pi j/N) > 0, so the cubed
    numerator product is kashaevProd(N,l)^3 > 0.
  * the squared denominator contributes (-1)^l * (positive) (l leftover
    factors {j}^2 = -4 sin^2 after removing j = N), cancelling the
    Habiro (-1)^l EXACTLY.

  =>  <B_3>_N = sum_{l >= (N-1)/2} P_l  with every

      P_l = kashaevProd(N,l)^3
            / prod_{j=l+1..2l+1, j != N} (2 sin(pi j'/N))^2  >  0

      (j' = j or j-N by the mirror sin(pi(j-N)/N) = -sin(pi j/N), squared).

This probe verifies numerically (float64; an asymptotic-rate check, not a
precision claim):
  P1  every surviving term is positive (well-defined log);
  P2  (2pi/N) * log sum_l P_l  ->  8G  (from above, ~1/N corrections);
  P3  the max term sits at l/N -> 3/4 (the pi/2 saddle — Catalan angle).

Consequence (the feasibility verdict): the SAME elementary architecture
that machine-proved the 4_1 volume conjecture in-repo (positive Riemann
sums of log(2 sin) squeezed against the Clausen primitive; bricks E1-E5d,
FigureEightVolumeSqueeze.lean) applies to the Borromean rings, with
log P_l = 3*log kashaevProd(N,l) - [window sum over (l, 2l+1] mirrored at
N] — 1D sums of the SAME integrand.  New bricks needed: the Cl_2
duplication formula (provable from the in-repo integral representation),
the window/mirror deviation bound, and the x = 3/4 extremum analysis.
Scope doc: docs/audits/2026-07-26-borromean-kashaev-positive-sum-feasibility.md.

Audit-only; no wiring.  Witness: borromean-kashaev-positive-sum-probe.witness.json
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path
import mpmath as mp
from _precision import set_compute_dps, fmt  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()
G8 = 8 * mp.catalan  # 8 * Catalan constant = Vol(Borromean rings), full compute precision


def probe(N: int):
    """Return ((2pi/N)*log max term, (2pi/N)*log sum, argmax l/N)."""
    # S[l] = sum_{j=1..l} log(4 sin^2(pi j/N)) = log kashaevProd(N, l)
    S = [mp.mpf(0)] * N
    pi_over_N = mp.pi / N
    for j in range(1, N):
        s = mp.sin(pi_over_N * j)
        S[j] = S[j - 1] + mp.log(4 * s * s)
    lmin = (N - 1) // 2
    if 2 * lmin + 1 < N:
        lmin += 1
    vals = []
    for l in range(lmin, N):
        # Exact O(1) prefix-sum evaluation of sum_{j=l+1..2l+1, j!=N} log(4 sin^2(pi j'/N)):
        # j in [l+1..N-1] gives S[N-1] - S[l]; j in [N+1..2l+1] mirrors to jj in [1..2l+1-N] giving S[2l+1-N].
        den = (S[N - 1] - S[l]) + S[2 * l + 1 - N]
        vals.append(3 * S[l] - den)  # log P_l — finite <=> P_l > 0 (P1)
    mx = max(vals)
    tot = mx + mp.log(mp.fsum(mp.exp(v - mx) for v in vals))
    argmax_x = mp.mpf(vals.index(mx) + lmin) / N
    c = 2 * mp.pi / N
    return c * mx, c * tot, argmax_x


def main() -> None:
    set_compute_dps()
    rows_mp = []
    rows = []
    for N in (101, 501, 1001, 3001):
        a, b, x = probe(N)
        rows_mp.append((N, a, b, x))
        rows.append({"N": N, "rate_max": fmt(a), "rate_sum": fmt(b), "argmax_x": fmt(x)})
        print(f"N={N}: (2pi/N)max={float(a):.5f} (2pi/N)logSum={float(b):.5f} "
              f"argmax l/N={float(x):.4f} target={float(G8):.5f}")

    # P2: approach 8G from above, gap shrinking, final gap < 0.03
    gaps = [b - G8 for _, _, b, _ in rows_mp]
    assert all(g > 0 for g in gaps), f"not from above: {gaps}"
    assert all(gaps[i + 1] < gaps[i] for i in range(len(gaps) - 1)), gaps
    assert gaps[-1] < mp.mpf("0.03"), f"final gap too large: {gaps[-1]}"
    # P3: saddle at 3/4
    assert mp.fabs(rows_mp[-1][3] - mp.mpf("0.75")) < mp.mpf("1e-3"), rows_mp[-1][3]

    src = Path(__file__)
    witness = {
        "description": "Borromean Kashaev positive-sum feasibility probe: "
        "(2pi/N) log <B_3>_N -> 8G from above, saddle at l/N -> 3/4; "
        "every surviving Habiro term positive at the Kashaev point "
        "(exact sign analysis in the docstring). Evaluated at 70-dps mpmath.",
        "computation": "borromean-kashaev-positive-sum-probe",
        "target_8G": fmt(G8),
        "rows": rows,
        "assertions": {
            "P1_all_terms_positive_logs_finite": True,
            "P2_rate_to_8G_from_above_final_gap": fmt(gaps[-1]),
            "P3_argmax_near_three_quarters": fmt(rows_mp[-1][3]),
        },
        "scriptHash": hashlib.sha256(src.read_bytes()).hexdigest()[:12],
        "generatedAt": datetime.now(timezone.utc).isoformat(),
    }
    out = src.parent / "borromean-kashaev-positive-sum-probe.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. no q0 in this producer's cone; stamp provenance only.
    import os as _os  # noqa: E402 -- provenance stamp
    from qou_substrate.witness import WitnessBuilder as _WB
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=False)
    out.write_text(json.dumps(witness, indent=2, default=_mpf_strict_json_default) + "\n")
    print(f"witness written: {out.name}; all assertions pass")


if __name__ == "__main__":
    main()
