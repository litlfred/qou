#!/usr/bin/env python3
"""Δ_λ feed analysis — per-Wedderburn-block contributions vs AME binding.

EXPLORATORY (production-vs-exploratory discipline: no production wiring;
this CHARACTERIZES the Δ_λ gate, it does not propose a closure).

Reads the v2 Wedderburn-spectral witness
(`all-nuclides-wedderburn-spectral-v2.witness.json`) and quantifies the
relationship between the per-block contributions y_λ·χ_λ(a) and the AME
binding energy B(A,Z), to FEED the Δ_λ gate

    B(K) = m_e · Σ_λ y_λ χ^λ(β_K) Δ_λ(K).

KEY FINDING (a refutation + structural characterization — NOT a seventh
fit ansatz, which AGENTS.md's Δ_λ-gate note forbids):

  log10|tr_M(a)| grows QUADRATICALLY in A (R² ≈ 0.9999) because the atom
  crossing count is T = 11A + A(A−1)/2 + Z ≈ A²/2, so every Wedderburn
  character χ_λ(a) ~ q^T blows up super-exponentially (|tr_M| reaches
  ~10^1025 at the heavy end), while binding B is ~LINEAR in A
  (B/A ∈ 0.02–8.8 MeV, log10 B ≤ 3.3).

  Consequence: NO per-partition CONSTANT Δ_λ can satisfy the formula —
  the required Δ_λ(K) = B / (m_e · y_λ · χ_λ(a)) must itself DECAY like
  10^(−c·A²).  This is exactly why the six tabulated constant/structural
  Δ_λ ansätze fail on heavy nuclei, and it pins what Δ_λ must structurally
  BE: a per-nucleus exponential normalization in the crossing count —
  i.e. an inverse-hyperbolic-volume / packing-density factor, consistent
  with the rho_F · V_hyp binding law (`rem:frobenius-packing-density`),
  NOT a Wedderburn-block constant.

Output: delta-lambda-feed-analysis.witness.json
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

import mpmath as mp

_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))
sys.path.insert(0, str(Path(__file__).parent))
sys.path.insert(0, str(Path(__file__).parent / "substrate"))

from qou_substrate.witness import WitnessBuilder  # noqa: E402
from codata_constants import M_E_MEV as _M_E_MEV  # noqa: E402  canonical registry (P31)
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from _precision import set_compute_dps  # noqa: E402

HERE = Path(__file__).parent
V2 = HERE / "all-nuclides-wedderburn-spectral-v2.witness.json"


def _ols_solve(cols: list[list[mp.mpf]], y: list[mp.mpf]) -> list[mp.mpf]:
    """Solve normal equations (X^T X) c = X^T y at working mpmath precision."""
    p = len(cols)
    n = len(y)
    G = mp.matrix(p, p)
    rhs = mp.matrix(p, 1)
    for i in range(p):
        ci = cols[i]
        rhs[i, 0] = mp.fsum(ci[k] * y[k] for k in range(n))
        for j in range(i, p):
            cj = cols[j]
            s = mp.fsum(ci[k] * cj[k] for k in range(n))
            G[i, j] = s
            G[j, i] = s
    sol = mp.lu_solve(G, rhs)
    return [sol[i, 0] for i in range(p)]


def _predict(cols: list[list[mp.mpf]], coeffs: list[mp.mpf]) -> list[mp.mpf]:
    n = len(cols[0])
    p = len(cols)
    return [mp.fsum(cols[j][k] * coeffs[j] for j in range(p)) for k in range(n)]


def r2(y: list[mp.mpf], pred: list[mp.mpf]) -> mp.mpf:
    mean_y = mp.fsum(y) / len(y)
    ss_res = mp.fsum((yi - pi) ** 2 for yi, pi in zip(y, pred))
    ss_tot = mp.fsum((yi - mean_y) ** 2 for yi in y)
    return mp.mpf(1) - ss_res / ss_tot


def _corrcoef(x: list[mp.mpf], y: list[mp.mpf]) -> mp.mpf:
    n = len(x)
    mx = mp.fsum(x) / n
    my = mp.fsum(y) / n
    cov = mp.fsum((xi - mx) * (yi - my) for xi, yi in zip(x, y))
    vx = mp.fsum((xi - mx) ** 2 for xi in x)
    vy = mp.fsum((yi - my) ** 2 for yi in y)
    return cov / mp.sqrt(vx * vy)


def _cell(x):
    """Read one `all-nuclides-wedderburn-spectral-v2` row cell as an mpf.

    Reads either decimal strings (`f"{v:.4f}"`) or numeric values without
    passing through binary float64; `None` (the zero-sign branch) propagates.
    """
    return None if x is None else mp.mpf(str(x))


def main() -> int:
    t0 = time.monotonic()
    set_compute_dps()
    M_E_MEV = mp.mpf(str(_M_E_MEV))
    src = json.loads(V2.read_text())
    rows_in = src["data"]["rows"]
    yw = src["data"]["markov_weights_y_lambda"]
    # only the alt-channel weight enters the dominant-channel Δ scale.
    log_y_alt = mp.log10(abs(mp.mpf(yw["(1,1,1)"])))

    r = [x for x in rows_in if x["A"] >= 2 and _cell(x["B_AME_MeV"]) > 0]
    A = [mp.mpf(x["A"]) for x in r]
    A2 = [a * a for a in A]
    ones = [mp.mpf(1)] * len(r)
    T = [mp.mpf(x["T_crossings"]) for x in r]
    B = [_cell(x["B_AME_MeV"]) for x in r]
    trL = [_cell(x["trM_log10"]) for x in r]   # log10|tr_M(a)|
    altL = [_cell(x["alt_log10"]) for x in r]  # log10|χ_alt(a)|

    # ── (1) quadratic crossing-count law for log10|tr_M| ──────────────
    Xq = [A2, A, ones]
    cq = _ols_solve(Xq, trL)
    r2_quad = r2(trL, _predict(Xq, cq))
    Xl = [A, ones]
    cl = _ols_solve(Xl, trL)
    r2_lin = r2(trL, _predict(Xl, cl))
    # tr_M tracks the crossing count T directly:
    r2_T = _corrcoef(trL, T) ** 2

    # ── (2) binding is linear in A (the famous curve) ─────────────────
    cB = _ols_solve(Xl, B)
    r2_B_lin = r2(B, _predict(Xl, cB))
    BperA = [b / a for b, a in zip(B, A)]
    corr_BperA_trL = _corrcoef(BperA, trL)

    # ── (3) required Δ_λ(K): log10|Δ_λ| = log10(B/m_e) − log10|y_λ χ_λ| ─
    # alt block dominates |tr_M|, so use it as the representative channel.
    logB = [mp.log10(b) for b in B]
    logB_over_me = [mp.log10(b / M_E_MEV) for b in B]
    logDelta_alt = [lb - (log_y_alt + al) for lb, al in zip(logB_over_me, altL)]
    # If Δ_alt were a CONSTANT it would have ~zero spread; measure spread
    # and its A-dependence.
    cD = _ols_solve(Xq, logDelta_alt)
    r2_Delta_quad = r2(logDelta_alt, _predict(Xq, cD))

    # ── (4) per-block FEED table (the Δ_λ-derivation input) ───────────
    # signed log10 contributions log10|y_λ χ_λ| with sign, per nucleus.
    feed_sample = []
    for x in [y for y in r if (y["Z"], y["N"]) in
              {(2, 2), (6, 6), (8, 8), (20, 20), (26, 30), (82, 126)}]:
        req_d = mp.log10(_cell(x["B_AME_MeV"]) / M_E_MEV) - (
            log_y_alt + _cell(x["alt_log10"])
        )
        feed_sample.append({
            "ZN": [x["Z"], x["N"]], "A": x["A"], "B_MeV": x["B_AME_MeV"],
            "log10_chi_sym": x["sym_log10"], "log10_chi_alt": x["alt_log10"],
            "log10_absTrM": x["trM_log10"],
            "log10_required_Delta_alt": mp.nstr(req_d, 20),
        })

    trL_max = max(trL)
    BperA_min, BperA_max = min(BperA), max(BperA)
    logB_max = max(logB)
    logD_min, logD_max = min(logDelta_alt), max(logDelta_alt)
    logD_spread = logD_max - logD_min

    w = WitnessBuilder("delta-lambda-feed-analysis", engine="mpmath",
                       start_time=t0)
    w.set_description(
        "Δ_λ feed analysis (EXPLORATORY): characterizes why a per-partition "
        "constant Δ_λ cannot close B = m_e Σ_λ y_λ χ_λ Δ_λ. log10|tr_M(a)| "
        "is quadratic in A (crossings T≈A²/2) → χ_λ blow up while B is "
        "linear, so the required Δ_λ(K) must decay ~10^(−cA²). Refutation + "
        "structural characterization, not a closure ansatz."
    )
    w.add_data("n_nuclei", len(r))
    w.add_data("trM_log10_vs_A", {
        "quadratic_fit_aA2_bA_c": [mp.nstr(v, 25) for v in cq],
        "R2_quadratic": mp.nstr(r2_quad, 25),
        "R2_linear_only": mp.nstr(r2_lin, 25),
        "R2_vs_crossing_count_T": mp.nstr(r2_T, 25),
        "trM_log10_max": mp.nstr(trL_max, 25),
    })
    w.add_data("binding_vs_A", {
        "linear_fit_mA_c": [mp.nstr(v, 25) for v in cB],
        "R2_linear": mp.nstr(r2_B_lin, 25),
        "B_per_A_range_MeV": [mp.nstr(BperA_min, 25), mp.nstr(BperA_max, 25)],
        "corr_BperA_vs_log10TrM": mp.nstr(corr_BperA_trL, 25),
        "log10_B_max": mp.nstr(logB_max, 25),
    })
    w.add_data("required_Delta_alt", {
        "is_constant": False,
        "log10_range": [mp.nstr(logD_min, 25), mp.nstr(logD_max, 25)],
        "orders_of_magnitude_spread": mp.nstr(logD_spread, 25),
        "quadratic_in_A_fit_aA2_bA_c": [mp.nstr(v, 25) for v in cD],
        "R2_quadratic": mp.nstr(r2_Delta_quad, 25),
        "interpretation": (
            "required Δ_alt(K) spans ~%d orders of magnitude and is "
            "quadratic in A (R²=%.4f) — a constant Δ_λ is refuted; Δ_λ must "
            "be a per-nucleus ~10^(−cA²) normalization (inverse crossing-"
            "count / hyperbolic-volume scale)."
            % (round(float(logD_spread)), float(r2_Delta_quad))
        ),
    })
    w.add_data("feed_sample", feed_sample)
    w.add_data("findings", [
        "log10|tr_M(a)| = %.4f A² %+.3f A %+.2f, R²=%.5f — quadratic in A "
        "because the atom crossing count is T = 11A + A(A−1)/2 + Z. The "
        "linear-only fit is markedly worse (R²=%.5f)."
        % (float(cq[0]), float(cq[1]), float(cq[2]), float(r2_quad), float(r2_lin)),
        "Binding is linear in A (R²=%.4f, B/A ∈ %.2f–%.2f MeV); log10 B ≤ "
        "%.2f while log10|tr_M| reaches %.0f. The χ_λ(a)/B scale mismatch "
        "is ~10^1000."
        % (float(r2_B_lin), float(BperA_min), float(BperA_max), float(logB_max),
           float(trL_max)),
        "The Δ_λ gate is therefore a SCALE gate: the required Δ_alt(K) is "
        "NOT constant (spans ~%d orders of magnitude, itself quadratic in "
        "A) — it must absorb the exponential crossing growth. This explains "
        "the six failed constant/structural ansätze and points to Δ_λ as a "
        "per-nucleus inverse-volume/packing factor (rho_F · V_hyp "
        "direction), not a Wedderburn-block constant."
        % round(float(logD_spread)),
    ])
    w.add_assertion(
        name="trM_log10_quadratic_fit_excellent",
        computed=mp.nstr(r2_quad, 50), expected="1", tolerance="0.001",
        source="log10|tr_M| ~ aA²+bA+c normal-equations R² (crossing-count law)",
    )
    w.add_assertion(
        name="binding_linear_in_A",
        computed=mp.nstr(r2_B_lin, 50), expected="1", tolerance="0.02",
        source="B ~ mA+c normal-equations R² (linear binding curve)",
    )

    out = w.save()
    print(f"N = {len(r)} nuclei")
    print(f"log10|tr_M| = {float(cq[0]):.4f}A² {float(cq[1]):+.3f}A {float(cq[2]):+.2f}  "
          f"R²_quad={float(r2_quad):.5f}  R²_lin={float(r2_lin):.5f}  R²_vs_T={float(r2_T):.5f}")
    print(f"binding linear in A: R²={float(r2_B_lin):.4f}  B/A {float(BperA_min):.2f}"
          f"–{float(BperA_max):.2f} MeV")
    print(f"required Δ_alt(K): NOT constant — spans "
          f"{float(logD_spread):.0f} orders of "
          f"magnitude, quadratic in A (R²={float(r2_Delta_quad):.4f})")
    print(f"Witness: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
