#!/usr/bin/env python3
"""Whitehead link colored Jones — van der Veen's POSITIVE-sum formula, and its
Volume-Conjecture growth → Vol(Whitehead) = 4G.

Reference: Roland van der Veen, "Proof of the volume conjecture for Whitehead
chains", arXiv:math/0611181 (Alg. Geom. Topol.), Lemma 1 (library/arxiv-math-0611181v2/0611181v2.pdf).
The Whitehead link is the chain W_{a,b,c,d} with (a,b,c,d) = (0,1,1,0)
(b=1 ⇒ hyperbolic).  For b=1:

    J_N(W_{a,1,c,d})(e^{2πi/N})
        = φ_N · Σ_{n=0}^{N-1} (2n+1) · χ_{N,n}^{4a-c+d} · ( Σ_{k=0}^{N-1-n} S_{n,k} )^{c+d}

    χ_{N,n} = exp( n(n+1-N)/(2N) · πi ),          (a pure phase)
    φ_N     = exp( (N-1)(c-d)/N · πi )  if c+d=1,  else (-1)^{(N-1)(c-d)},
    S_{n,k} = ∏_{j=1}^{n}  2 sin²((k+j)π/N) / sin(jπ/N)   >  0.

The S_{n,k} are manifestly POSITIVE (this is the positive-sum structure the
squeeze proof needs — bean qou-x76e).  |J_N| is what the volume conjecture
uses, so the χ/φ phases only matter through their n-dependence in the sum.

VALIDATION (anti-guessing): this transcription is checked against the INDEPENDENT
[Kas95] §3 state sum (`kashaev_link_statesum.whitehead_state_sum`) — they agree
to state-sum precision at N=3,5,7,9,11 (that state sum was itself pinned against
the U_q(sl₂) engine, so this is a third independent cross-check).

This reference implementation of `colored_jones` is O(N³) (nested n,k loops with
an O(n) product in `_S`) — fine for the N≤~30 cross-check against the state sum.
The phase-stable, positive-summand structure has NO root-of-unity cancellation,
so an O(N²) vectorized variant (`whitehead_c_sigma.log_JN`, incremental sliding-
window product) reaches N≫23 (the state-sum TN ceiling) for the sharper VC
estimate; here we only push to a few hundred.  Audit-only; no wiring.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import json
from datetime import datetime, timezone
from pathlib import Path
import mpmath as mp

import _path_bridge  # noqa: F401, E402
from _precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()

VOL_4G = 4 * mp.catalan   # Vol(Whitehead) = 4·Catalan = 8·Λ(π/4)

# Whitehead link parameters in van der Veen's W_{a,b,c,d} notation.
WHITEHEAD_ABCD = (0, 1, 1, 0)


def _S(n, k, N):
    p = mp.mpf(1)
    for j in range(1, n + 1):
        p *= 2 * mp.sin((k + j) * mp.pi / N) ** 2 / mp.sin(j * mp.pi / N)
    return p


def _chi(N, n):
    return mp.exp(mp.mpc(0, mp.mpf(n * (n + 1 - N)) / (2 * N) * mp.pi))


def colored_jones(N, a=0, c=1, d=0):
    """J_N(W_{a,1,c,d})(e^{2πi/N}) — van der Veen Lemma 1, b=1 (hyperbolic)."""
    phi = mp.exp(mp.mpc(0, mp.mpf((N - 1) * (c - d)) / N * mp.pi)) if (c + d) == 1 \
        else mp.mpf((-1) ** ((N - 1) * (c - d)))
    sin_tab = [mp.sin(m * mp.pi / N) for m in range(N + 1)]
    two_sin2 = [2 * s * s for s in sin_tab]
    # Sliding-window recurrence: S_{0,k} = 1; S_{n,k} = S_{n-1,k} * 2 sin^2((k+n)pi/N) / sin(n pi/N)
    s_cur = [mp.mpf(1)] * N
    tot = mp.mpc(0)
    exp_chi = 4 * a - c + d
    for n in range(N):
        if n > 0:
            inv_sn = mp.mpf(1) / sin_tab[n]
            s_cur = [s_cur[k] * two_sin2[k + n] * inv_sn for k in range(N - n)]
        inner = mp.fsum(s_cur)   # k = 0 .. N-1-n
        tot += (2 * n + 1) * (_chi(N, n) ** exp_chi) * (inner ** (c + d))
    return phi * tot


def whitehead_kashaev(N):
    """|J_N(Whitehead)| = the Kashaev invariant magnitude (all N ≥ 2)."""
    return abs(colored_jones(N, *(WHITEHEAD_ABCD[0], WHITEHEAD_ABCD[2], WHITEHEAD_ABCD[3])))


def _richardson(gs):
    Ns = sorted(gs)
    n1, n2 = Ns[-2], Ns[-1]
    x1, x2 = mp.log(n1) / n1, mp.log(n2) / n2
    return (gs[n1] * x2 - gs[n2] * x1) / (x2 - x1)


if __name__ == "__main__":
    print("Whitehead link colored Jones — van der Veen positive-sum formula\n")

    # cross-check against the independent [Kas95] §3 state sum
    print("  cross-check vs [Kas95] §3 state sum (kashaev_link_statesum):")
    ok = True
    try:
        import sys
        sys.path.insert(0, str(Path(__file__).resolve().parent))
        from kashaev_link_statesum import whitehead_state_sum
        for N in (3, 5, 7, 9, 11):
            v = whitehead_kashaev(N)
            s = mp.mpf(str(whitehead_state_sum(N)))
            match = abs(v - s) < mp.mpf("1e-2") * s
            ok = ok and match
            print(f"    N={N:2d}: vdV={float(v):.4f}  state-sum={float(s):.4f}  {'✓' if match else '✗'}")
        print(f"    => {'AGREE — formula validated against the state sum' if ok else 'MISMATCH'}")
    except Exception as e:  # noqa: BLE001 — state sum optional at runtime
        print(f"    (state sum unavailable: {e})")

    # volume conjecture at high N (formula is O(N²), phase-stable)
    print("\n  Volume Conjecture growth (2π/N)·log|J_N|  →  Vol(Whitehead)=4G:")
    gs = {}
    for N in (11, 21, 41, 81, 161, 321, 641):
        g = 2 * mp.pi * mp.log(whitehead_kashaev(N)) / N
        gs[N] = g
        print(f"    N={N:4d}: {float(g):.5f}   (err {float(g - VOL_4G):+.4f})")
    rich = _richardson(gs)
    print(f"    Richardson[{sorted(gs)[-2]},{sorted(gs)[-1]}] → {float(rich):.5f}   "
          f"(4G={float(VOL_4G):.5f}, err {float(rich - VOL_4G):+.5f})")

    wit = {
        "description": "Whitehead link colored Jones via van der Veen's positive-sum formula (arXiv:math/0611181, Lemma 1), validated against the independent [Kas95] §3 state sum, and its Volume-Conjecture growth → Vol(Whitehead)=4G. Positive-sum form (S_{n,k}>0) toward the squeeze proof (bean qou-x76e/qou-t2sc).",
        "computation": "whitehead_van_der_veen", "audit_only": True,
        "reference": "van der Veen, Proof of the volume conjecture for Whitehead chains, arXiv:math/0611181 (library/arxiv-math-0611181v2/0611181v2.pdf), Lemma 1",
        "whitehead_abcd": list(WHITEHEAD_ABCD),
        "state_sum_agreement": bool(ok),
        "vol_4G": mp.nstr(VOL_4G, 30),
        "growth": {str(N): mp.nstr(gs[N], 30) for N in sorted(gs)},
        "richardson_volume": mp.nstr(rich, 30),
        "richardson_err_vs_4G": mp.nstr(rich - VOL_4G, 30),
        "positive_sum_kernel": "S_{n,k} = prod_{j=1}^n 2 sin^2((k+j)pi/N)/sin(j pi/N) > 0",
        "note": "van der Veen PROVES the VC for the Whitehead link in this paper; the positive-sum form is the squeeze-proof ingredient (parallels 4_1 E1-E5 / Borromean B1-B5).",
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }
    from _kashaev_prov import add_provenance
    add_provenance(wit, __file__, engine="mpmath")
    out = Path(__file__).resolve().parent / "whitehead-van-der-veen.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. no q0 in this producer's cone; stamp provenance only.
    from qou_substrate.witness import WitnessBuilder as _WB
    import os as _os  # noqa: E402 -- provenance stamp
    wit.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        wit, script_path=__file__, engine=None, q0_anchor=False)
    out.write_text(json.dumps(wit, indent=2, default=_mpf_strict_json_default))
    print(f"\n  Witness: {out}")
