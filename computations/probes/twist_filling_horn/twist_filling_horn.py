#!/usr/bin/env python3
"""Twist knots as (1, n) fillings of the Whitehead link: one-variable volumes and the
Neumann–Zagier horn deficit.

Exact inputs only (no measured values):
  * filling polynomial   w^(4n+1) (w + 1) = w − 1   (Lean: Core/WhiteheadDeformationCurve)
  * volume               V(w) = 2 D(1 + w) + 2 D(w) (Lean: TwistFillingVolume.curveVolume_eq)
  * NZ form              Q = ((2c − 3)^2 + 1)/4     (Lean: Core/TwistFillingQuadratic.nzQ_twist)
The geometric root is the root of maximal volume (the complete root w = ±i excluded).

Prints, per crossing number c: V(K_c), the deficit 4G − V, the horn prediction
π²/Q + π⁴/(12 Q²), and the scaled residuals. Optional SnapPy cross-check (--snappy).
Writes twist-filling-horn.witness.json next to this script.
"""
from __future__ import annotations
import json, sys
from pathlib import Path
import mpmath as mp
from flint import acb, acb_poly, ctx
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped  # noqa: E402

set_compute_dps(40)


def D(z):
    """Bloch–Wigner dilogarithm."""
    return mp.im(mp.polylog(2, z)) + mp.arg(1 - z) * mp.log(abs(z))


def n_of_crossing(c: int) -> int:
    return (c - 2) // 2 if c % 2 == 0 else -((c - 1) // 2)


def filling_poly(n: int):
    k = 4 * n + 1
    if k > 0:   # w^k (w+1) − (w−1)
        coeffs = [0] * (k + 2)
        coeffs[0] += 1; coeffs[1] += 1; coeffs[-2] -= 1; coeffs[-1] += 1
    else:       # (w−1) w^m − (w+1),  m = −k
        m = -k
        coeffs = [0] * (m + 2)
        coeffs[0] += 1; coeffs[1] -= 1; coeffs[-2] -= 1; coeffs[-1] -= 1
    return coeffs


def _certified_roots(coeffs):
    """All complex roots of the integer polynomial (coeffs high-to-low), as certified acb balls
    of radius < 1e-55 (python-flint isolation + refinement; squarefree input, else it raises)."""
    ctx.prec = 400
    return acb_poly(coeffs[::-1]).roots(tol=1e-55, maxprec=4000)  # float64-ok: python-flint acb_poly.roots tolerance parameter


def _to_mpc(z):
    return mp.mpc(mp.mpf(z.real.mid().str(60, radius=False)), mp.mpf(z.imag.mid().str(60, radius=False)))


def geometric_root(n: int):
    best = None
    pts = [acb(0, 1), acb(0, -1), acb(0), acb(1), acb(-1)]   # complete root w = ±i and the trivial points
    for zb in _certified_roots(filling_poly(n)):
        if any(zb.contains(pt) for pt in pts):
            continue
        w = _to_mpc(zb)
        v = 2 * D(1 + w) + 2 * D(w)
        if best is None or v > best[0]:
            best = (v, w)
    return best


def main(argv):
    cmax = int(argv[argv.index("--cmax") + 1]) if "--cmax" in argv else 30
    use_snappy = "--snappy" in argv
    G4 = 4 * mp.catalan
    rows = []
    snap = None
    if use_snappy:
        import snappy  # noqa
        snap = snappy.Manifold("L5a1")
    for c in range(4, cmax + 1):
        n = n_of_crossing(c)
        Q = mp.mpf((2 * c - 3) ** 2 + 1) / 4
        v, w = geometric_root(n)
        deficit = G4 - v
        lead = mp.pi ** 2 / Q
        horn2 = lead + mp.pi ** 4 / (12 * Q ** 2)
        proved_C = mp.mpf(2500)
        row_proved = {
            "Q_ge_200": bool(Q >= 200),
            "proved_bound": mp.nstr(proved_C / Q ** 2, 8) if Q >= 200 else None,
            "within_proved_bound": bool(abs(deficit - lead) <= proved_C / Q ** 2) if Q >= 200 else None,
        }
        row = {
            "c": c, "n": n, "Q": str(Q), "w": mp.nstr(w, 25), "volume": mp.nstr(v, 25),
            "deficit": mp.nstr(deficit, 20),
            "res1_times_Q2": mp.nstr((deficit - lead) * Q ** 2, 12),
            "res2_times_Q3": mp.nstr((deficit - horn2) * Q ** 3, 12),
        }
        row.update(row_proved)
        if snap is not None:
            M = snap.copy(); M.dehn_fill((1, n), 1)
            row["snappy_volume"] = str(M.volume())
        rows.append(row)
        print(c, n, row["volume"][:16], row["res1_times_Q2"], row["res2_times_Q3"],
              row.get("snappy_volume", ""))
    # Census pruning table: twist knots with volume <= V* (exact horn order, probe only).
    prune = []
    for vstar in ("3.0", "3.3", "3.5", "3.6", "3.65"):
        vs = mp.mpf(vstar)
        kept = [r["c"] for r in rows if mp.mpf(r["volume"]) <= vs]
        prune.append({"V_star": vstar, "crossings_kept": kept,
                      "Q_cut_leading": mp.nstr(mp.pi ** 2 / (G4 - vs), 10)})
    # Certified pruning (Lean: TwistFillingNZ.twist_crossing_bound, Q >= 200):
    # (2c-3)^2 + 1 <= 4 (pi^2 + 12.5)/(4G - V*).
    certified = []
    for vstar in ("3.6", "3.65", "3.66"):
        vs = mp.mpf(vstar)
        bound = 4 * (mp.pi ** 2 + mp.mpf(2500) / 200) / (G4 - vs)
        cmax_cert = int((mp.sqrt(bound - 1) + 3) / 2)
        certified.append({"V_star": vstar, "crossing_cut": max(cmax_cert, 15),
                          "note": "twist knots with Q>=200 (c>=15) and volume <= V* have c <= crossing_cut"})
    out = {
        "scriptFile": "computations/probes/twist_filling_horn/twist_filling_horn.py",
        "inputs": "exact: filling polynomial, Bloch–Wigner, Q=((2c-3)^2+1)/4; no measured values",
        "pi4_over_12": mp.nstr(mp.pi ** 4 / 12, 15),
        "proved": "Lean TwistFillingNZ.nzDeficit_twist: |4G - V - pi^2/Q| <= 2500/Q^2 for Q >= 200",
        "rows": rows, "pruning": prune, "certified_pruning": certified,
    }
    Path(__file__).with_name("twist-filling-horn.witness.json").write_text(
        json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent", 'exact/symbolic computation; reads no q0 anchor'), script_path=__file__, engine="mpmath", q0_anchor=False), indent=1, ensure_ascii=False, default=_mpf_json_default) + "\n")


if __name__ == "__main__":
    main(sys.argv[1:])
