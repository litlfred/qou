#!/usr/bin/env python3
"""Whitehead c₀ — mpmath EXACT-ROOT only (no float64).

Per owner directive: the c₀ / factor determination uses ONLY high-precision
mpmath exact-root values.  The float64 δ-extrapolation (whitehead_c0_tower*.py)
is dropped from the number — it drifts ~1% at N≥8 (the 5-crossing magnitude
worsens the near-root cancellation), which biased the earlier c₀.

Inputs (all mpmath / exact):
  • Whitehead reduced |J_red(N)| at the exact root, from the mpmath R-matrix
    (dps=40), harvested from whitehead-c0-tower-hi.witness.json (N=6,8,10) and
    optionally extended to N=12 here.
  • Figure-eight REFERENCE c₀ computed EXACTLY from the finite Habiro–Le
    polynomial J_N(4₁) at the exact root e^{2πi/N} (no R-matrix, no float64);
    must recover the known −¼ln3 = −0.2747, validating the fit.

Fit: log|J_red| = (Vol/2π)N + p·logN + c₀ + d/N (+ e/N²), p = 3/2 fixed.

Audit-only; no wiring.
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))


import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parent))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from whitehead_colored_jones import (  # noqa: E402
    r_check_braiding, closure_invariant_fast, qint, colored_jones_4_1_exact,
)

set_compute_dps(60)
# Both of these have closed forms and neither needs a literal. dps is
# raised above, so these evaluate exactly (bean qou-ckbv).
#   VOL_WHITEHEAD: the old literal said "# 4G" in a comment while
#     writing 25 digits by hand -- correct, but transcribed.
#   VOL_4_1: the old literal printed 31 digits and was correct to 20:
#       was    2.02988321281930725001 1597804990
#       exact  2.02988321281930725004 2405108549040571883378615...
VOL_WHITEHEAD = 4 * mp.catalan            # = 8*Lambda(pi/4), one ideal octahedron
VOL_4_1 = 2 * mp.clsin(2, mp.pi / 3)      # = 2*Cl_2(pi/3) = 6*Lambda(pi/3)
WHITEHEAD = [1, -2, 1, -2, 1]
EXTEND_N12 = "--no-n12" not in sys.argv


def _whitehead_exact_flint(N: int, delta: mp.mpf) -> mp.mpf | None:
    """Exact weight-conserving U_q(sl_2) R-matrix closure via certified flint.acb balls.

    Exploits weight conservation (a + b conserved by Ř on V⊗V, and S = a + b + c
    conserved by the 3-strand braid WHITEHEAD = [1, -2, 1, -2, 1]) together with
    cyclicity tr(R1 R2^-1 R1 R2^-1 R1) = tr(R1^2 R2^-1 R1 R2^-1), reducing
    complexity from O(N^8) dense to O(N^6) blockwise in certified complex balls
    at 140 dps (certifying radius < 10^-40 through the δ=1e-45 division).
    Returns None if python-flint is unavailable or ball radius exceeds 10^-40.
    """
    try:
        import flint
    except ImportError:
        return None

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = 140
        delta_arb = flint.arb(mp.nstr(delta, 60))
        th = flint.arb.pi() * (flint.arb(1) - delta_arb) / N
        q = (flint.acb(0, 1) * th).exp()
        qinv = flint.acb(1) / q
        dq = q - qinv
        qi = [flint.acb(0)] + [(q**k - qinv**k) / dq for k in range(1, N + 1)]
        qf = [flint.acb(1)]
        for k in range(1, N + 1):
            qf.append(qf[-1] * qi[k])

        w_arr = [N - 1 - 2 * i for i in range(N)]
        q_half = (flint.acb(0, 1) * th / 2).exp()
        cn = [q_half ** (n * (n - 1)) * (dq ** n) / qf[n] for n in range(N)]

        e_pow = [[flint.acb(1)] for _ in range(N)]
        for ip in range(N):
            cur = flint.acb(1)
            for n in range(1, ip + 1):
                cur = cur * qi[N - (ip - n + 1)]
                e_pow[ip].append(cur)

        f_pow = [[flint.acb(1)] for _ in range(N)]
        for jp in range(N):
            cur = flint.acb(1)
            for n in range(1, N - jp):
                cur = cur * qi[jp + n]
                f_pow[jp].append(cur)

        Rc_blk, Rci_blk = {}, {}
        for s in range(2 * N - 1):
            lo = max(0, s - N + 1)
            hi = min(N - 1, s)
            sz = hi - lo + 1
            M = flint.acb_mat(sz, sz)
            for r in range(sz):
                i = lo + r
                j = s - i
                d_ij = q_half ** (w_arr[i] * w_arr[j])
                p_r = sz - 1 - r
                for c in range(r, sz):
                    ip = lo + c
                    jp = s - ip
                    n = c - r
                    M[p_r, c] = d_ij * cn[n] * e_pow[ip][n] * f_pow[jp][n]
            Rc_blk[s] = M
            Rci_blk[s] = M.inv()
        Rc2_blk = {s: Rc_blk[s] * Rc_blk[s] for s in Rc_blk}

        def apply_left(mat, groups, blk_map, dS):
            out = flint.acb_mat(dS, dS)
            for s_key, positions in groups:
                B = blk_map[s_key]
                sz = len(positions)
                sub = flint.acb_mat(sz, dS)
                for r, pos in enumerate(positions):
                    for col in range(dS):
                        sub[r, col] = mat[pos, col]
                prod = B * sub
                for r, pos in enumerate(positions):
                    for col in range(dS):
                        out[pos, col] = prod[r, col]
            return out

        total = flint.acb(0)
        for S in range(3 * N - 2):
            states = [
                (a, b, S - a - b)
                for a in range(N)
                for b in range(N)
                if 0 <= S - a - b < N
            ]
            dS = len(states)
            if dS == 0:
                continue
            by_a: dict[int, list[tuple[int, int]]] = {}
            by_c: dict[int, list[tuple[int, int]]] = {}
            for pos, (a, b, c) in enumerate(states):
                by_a.setdefault(a, []).append((b, pos))
                by_c.setdefault(c, []).append((a, pos))
            g_a = [(S - a, [p for _, p in sorted(v)]) for a, v in by_a.items()]
            g_c = [(S - c, [p for _, p in sorted(v)]) for c, v in by_c.items()]

            M = flint.acb_mat(dS, dS)
            for s2, positions in g_a:
                B = Rci_blk[s2]
                for r, pr in enumerate(positions):
                    for col, pc in enumerate(positions):
                        M[pr, pc] = B[r, col]
            M = apply_left(M, g_c, Rc_blk, dS)
            M = apply_left(M, g_a, Rci_blk, dS)
            tr_S = flint.acb(0)
            for s1, positions in g_c:
                B = Rc2_blk[s1]
                for r, pr in enumerate(positions):
                    for k, pk in enumerate(positions):
                        tr_S += B[r, k] * M[pk, pr]
            total += (q ** (3 * (N - 1) - 2 * S)) * tr_S

        val = abs(total / qi[N])
        if val.rad() >= flint.arb(10) ** (-40):
            return None
        return mp.mpf(val.mid().str(60, radius=False))
    finally:
        flint.ctx.dps = prev_dps


def whitehead_exact(N, delta=mp.mpf("1e-45")):
    """Exact-root |J_red(N)| for the Whitehead link via U_q(sl_2) R-matrix.

    Uses certified weight-conserving flint.acb balls (140 dps, radius < 1e-40)
    with automatic fallback to the mpmath O(N^8) closure path.
    """
    fast = _whitehead_exact_flint(N, delta)
    if fast is not None:
        return fast
    th = mp.pi * (1 - delta) / N
    q = mp.exp(mp.mpc(0, 1) * th)
    Rc, Rci = r_check_braiding(N, q)
    raw = closure_invariant_fast(WHITEHEAD, N, q, Rc, Rci, mu_power=1)
    return abs(raw / qint(N, q))


def fig8_exact_logJ(N):
    """EXACT log|J_N(4₁)| at the exact root e^{2πi/N} — finite polynomial, no float64."""
    qHL = mp.exp(2j * mp.pi / N)          # Habiro–Le convention (= q_mine²)
    return mp.log(abs(colored_jones_4_1_exact(N, qHL)))


def fit_c0(Ns, logs, vol, p=mp.mpf("1.5"), nterms=1):
    """log|J| = (vol/2π)N + p logN + c₀ + Σ_{j=1}^{nterms} a_j/N^j.  mpmath lstsq via normal eqns."""
    A = vol / (2 * mp.pi)
    y = [lg - A * N - p * mp.log(N) for lg, N in zip(logs, Ns)]
    # design columns: [1, 1/N, 1/N², …]
    cols = [[mp.mpf(1) for _ in Ns]] + [[1 / mp.mpf(N)**j for N in Ns] for j in range(1, nterms + 1)]
    M = mp.matrix(len(Ns), nterms + 1)
    for i in range(len(Ns)):
        for j in range(nterms + 1):
            M[i, j] = cols[j][i]
    yv = mp.matrix(y)
    # normal equations (MᵀM)x = Mᵀy
    MT = M.T
    coef = mp.lu_solve(MT * M, MT * yv)
    return coef[0]


def main() -> int:
    t0 = time.monotonic()
    print("Whitehead c₀ — mpmath EXACT-ROOT ONLY (no float64)")
    print("  Vol=4G fixed, p=3/2; factor prediction 2 → c₀=−0.52\n")

    # figure-eight reference c₀ (EXACT, fast) — validates the fit
    print("  figure-eight reference (exact Habiro–Le at root; target c₀=−¼ln3=−0.2747):")
    Nf = [6, 8, 10, 12, 14]
    logf = [fig8_exact_logJ(N) for N in Nf]
    for N, lg in zip(Nf, logf):
        print(f"    N={N:>3}  log|J|={_df(lg):.6f}")
    for nt in (1, 2):
        c0f = fit_c0(Nf, logf, VOL_4_1, nterms=nt)
        print(f"    fit c₀ [{nt}-term] = {_df(c0f):+.4f}  (−¼ln3 = {_df(-mp.log(3)/4):+.4f})")

    # Whitehead exact anchors: harvest from hi-tower witness, else compute
    wit = Path(__file__).resolve().parent / "whitehead-c0-tower-hi.witness.json"
    vals = {}
    if wit.exists():
        d = json.loads(wit.read_text())
        for k, v in d.get("mpmath_exact_values", {}).items():
            vals[int(k)] = mp.mpf(str(v))
    for N in (6, 8, 10):
        if N not in vals:
            print(f"    computing Whitehead exact N={N} …", flush=True)
            vals[N] = whitehead_exact(N)
    if EXTEND_N12 and 12 not in vals:
        print("    computing Whitehead exact N=12 …", flush=True)
        vals[12] = whitehead_exact(12)

    Nw = sorted(vals)
    logw = [mp.log(vals[N]) for N in Nw]
    print("\n  Whitehead exact anchors (mpmath / certified flint.acb):")
    for N in Nw:
        print(f"    N={N:>3}  |J_red|={_df(vals[N]):.8e}  log={_df(mp.log(vals[N])):.6f}")

    print("\n  Whitehead c₀ fits (p=3/2, mpmath-only):")
    c0s = []
    for nt in (1, 2):
        if len(Nw) >= nt + 1:
            c0 = fit_c0(Nw, logw, VOL_WHITEHEAD, nterms=nt)
            c0s.append(c0)
            factor_i = mp.e ** (2 * (c0 + mp.mpf("0.87")))
            print(f"    [{nt}-term, N={Nw}]  c₀={_df(c0):+.4f}  factor={_df(factor_i):.2f}")
    # window: drop lowest N
    if len(Nw) >= 3:
        c0hi = fit_c0(Nw[1:], logw[1:], VOL_WHITEHEAD, nterms=1)
        c0s.append(c0hi)
        print(f"    [1-term, N={Nw[1:]}]  c₀={_df(c0hi):+.4f}  factor={_df(mp.e**(2*(c0hi+mp.mpf('0.87')))):.2f}")

    c0_mean = mp.fsum(c0s) / len(c0s)
    c0_spread = (max(c0s) - min(c0s)) / 2
    factor = mp.e ** (2 * (c0_mean + mp.mpf("0.87")))
    nearest = min([1, 2, 4], key=lambda f: abs(factor - f))
    excl = abs(c0_mean + mp.mpf("0.87")) > 3 * c0_spread and abs(c0_mean + mp.mpf("0.17")) > 3 * c0_spread
    print(f"\n  ⇒ Whitehead c₀ = {_df(c0_mean):+.3f} ± {_df(c0_spread):.3f} (mpmath-only)  →  factor = {_df(factor):.2f}")
    print(f"    nearest prediction: FACTOR {nearest}; excludes factor 1 & 4: {'YES' if excl else 'marginal'}")

    fig8_c0_2term = fit_c0(Nf, logf, VOL_4_1, nterms=2)
    fig8_target = -mp.log(3) / 4

    witness = {
        "description": "Whitehead c₀ / factor from mpmath EXACT-ROOT values only (float64 dropped per owner directive). Reconstruction of a lost session.",
        "computation": "whitehead_c0_mpmath",
        "audit_only": True,
        "precision": "mpmath dps=60 / certified flint.acb dps=140 exact-root evaluation (no float64 in the c0 determination)",
        "whitehead_braid_word": "[1,-2,1,-2,1]",
        "vol_4G": str(VOL_WHITEHEAD),
        "p_fixed": "1.5",
        "figure_eight_reference_c0_2term": mp.nstr(fig8_c0_2term, 25),
        "figure_eight_target_minus_quarter_ln3": mp.nstr(fig8_target, 25),
        "whitehead_exact_values": {str(N): mp.nstr(vals[N], 25) for N in Nw},
        "whitehead_c0_mean": mp.nstr(c0_mean, 25),
        "whitehead_c0_spread": mp.nstr(c0_spread, 25),
        "factor": mp.nstr(factor, 25),
        "nearest_factor": nearest,
        "excludes_factor_1_and_4": bool(excl),
        "verdict": f"FACTOR {nearest}: c0={_df(c0_mean):.3f}±{_df(c0_spread):.3f} (mpmath-only)",
        "wall_seconds": f"{time.monotonic() - t0:.3f}",
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }
    out = Path(__file__).resolve().parent / "whitehead-c0-mpmath.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. no q0 in this producer's cone; stamp provenance only.
    import os as _os  # noqa: E402 -- provenance stamp
    from qou_substrate.witness import WitnessBuilder as _WB
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=False)
    atomic_write_json(out, witness, indent=2, ensure_ascii=True)
    print(f"\n  Witness: {out}  ({time.monotonic()-t0:.0f}s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
