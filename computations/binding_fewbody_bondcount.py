#!/usr/bin/env python3
"""
binding_fewbody_bondcount.py — few-body truncation tames the tower overshoot; the
residual is the geometric BOND-COUNT M_n(K), not an algebraic weight kernel.

Owner steer (2026-07-11): try the few-body truncated form
  B(K) = m_e · Σ_{n=2}^{n_max} a_D^(n) · w_n · M_n(K),
then: "but scaling / normalization issue?"

Two findings:
  (1) Truncating the na-Stokes jet tower at n_max=3 with a linear-chain cluster
      count drops the Part-5 overshoot from ~2e6 % (sum-to-A) to ~50 % — few-body
      truncation is the right structure.
  (2) The residual IS a normalization: the bond-count M_n(K). Anchoring the
      per-bond energy on the deuteron (1 bond = B_strong(D) = 2.22 MeV), the
      implied #bonds/A (coordination number) plateaus at ~2.6–3.8 for A≥6 — the
      nuclear saturation curve. ⁴He (coordination 3.28 > its 6 pairwise bonds) is
      the magic-shell outlier needing the n=3 term.

Synthesis: a_D^(n) supplies the per-cluster energy (deuteron-anchored); the knot
topology supplies the cluster count M_n(K) (crossing/coordination structure of
𝓑_K). The missing piece is GEOMETRIC (bond-count / hyperbolic-link, 2026-07-03
Option 1), NOT an algebraic weight kernel R(q,x).

EXPLORATORY — no production wiring, no fitted constant (weights anchored on D, T;
one Coulomb model). No tier change.
Audit: docs/audits/2026-07-11-eigenfunction-weight-kernel-link-and-wn-derive-or-refute.md §Part 6
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sys
from decimal import Decimal
from pathlib import Path
import mpmath as mp


def _comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(1, k + 1):
        r = r * (n - k + i) // i
    return r

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "substrate"))
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from _precision import set_compute_dps
set_compute_dps()  # canonical COMPUTE_DPS (=70) — matches WitnessBuilder precisionMetadata
# Precision must be raised BEFORE the module-scope constants below: at
# import time mp.dps is still mpmath's default 15 (~binary64), and a
# literal rounded there cannot be recovered by raising dps afterwards.
# Idempotent. Gate: mpf_import_time_dps_audit.py (bean qou-j6gb).
set_compute_dps()

try:
    from q_parameter import Q_MP as Q0
    q = mp.mpf(str(Q0))
except Exception:
    # HARD REFUSAL, replacing a silent fallback (bean qou-9ugp, 2026-09-04).
    # This `except` bound the RETIRED self-certified muon pin A
    # (1.1099785955573347...), superseded 2026-08-22 by the CODATA-2022
    # derivation. The `try` above reads the live anchor by name, so the two
    # branches silently disagreed by ~46 ppb and only the fallback said nothing.
    #
    # Scoped by measurement: blocking `qou_substrate` outright kills these
    # scripts EARLIER, at `witness_base`'s own import, so the fallback was
    # unreachable in the total-absence case. The reachable case is a PARTIAL
    # failure -- the package imports but the q0 read raises. Refusing follows
    # the nine dead fallbacks converted in the alpha_EM re-pin; the reason goes
    # to stdout because a stderr-only harness would not see it.
    raise SystemExit(
        "REFUSING to run: the q0 read from `q_parameter` failed, and the "
        "fallback here was\nthe RETIRED muon pin 1.1099785955573347..., "
        "superseded 2026-08-22.\nInstall qou-substrate and re-run; see bean "
        "qou-9ugp."
    )

from experimental_constants import M_E_MEV as _M_E_MEV  # noqa: E402 — CAL-1 registry (single source)
from codata_constants import (
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
)
M_E = mp.mpf(str(_M_E_MEV))  # CODATA-2022 m_e (full precision; prior literal was 8 sig figs)
ISO = {"D": (AME_B_DEUTERON_MEV_VALIDATION, 1, 2), "T": (_NI.AME2020_B_H3_MEV, 1, 3), "3He": (_NI.AME2020_B_He3_MEV, 2, 3),
       "4He": (AME_B_HE4_MEV_VALIDATION, 2, 4), "6Li": (_NI.AME2020_B_Li6_MEV, 3, 6), "7Li": (_NI.AME2020_B_Li7_MEV, 3, 7),
       "9Be": (_NI.AME2020_B_Be9_MEV, 4, 9), "12C": (_NI.AME2020_B_C12_MEV, 6, 12)}


def qint(k):
    return (q ** k - q ** (-k)) / (q - q ** (-1))


def qfac(n):
    p = mp.mpf(1)
    for k in range(1, n + 1):
        p *= qint(k)
    return p


def parts(n, m=None):
    m = n if m is None else m
    if n == 0:
        yield ()
        return
    for k in range(min(n, m), 0, -1):
        for r in parts(n - k, k):
            yield (k,) + r


def hooks(lam):
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    return [(lam[i] - j - 1) + (conj[j] - i - 1) + 1
            for i in range(len(lam)) for j in range(lam[i])]


def dimq(lam):
    d = qfac(sum(lam))
    for h in hooks(lam):
        d /= qint(h)
    return d


def a_D(n):
    return mp.fsum(dimq(l) for l in parts(n)) / n


def b_strong(B, Z, A):
    R = mp.mpf("1.2") * mp.mpf(A) ** (mp.mpf(1) / 3)
    return mp.mpf(str(B)) + mp.mpf("0.6") * Z * (Z - 1) * mp.mpf("1.44") / R


def main() -> int:
    # weights anchored (no free fit) on deuteron (M2=1) and triton (chain M2=2,M3=1)
    w2 = b_strong(*ISO["D"]) / (M_E * a_D(2))
    w3 = (b_strong(*ISO["T"]) / M_E - a_D(2) * w2 * 2) / (a_D(3) * 1)

    print("=== few-body truncation + bond-count normalization ===")
    print(f"anchored: w2={Decimal(mp.nstr(w2, 20)):.3f} (deuteron), w3={Decimal(mp.nstr(w3, 20)):.3f} (triton chain)\n")

    print("(1) n_max=3, linear-chain cluster count M_n=A-n+1 (vs full-tower ~2e6%):")
    print(f"  {'iso':<5}{'A':>3}{'B_str':>9}{'B_pred':>10}{'err%':>9}")
    mx = mp.mpf(0)
    for K, (B, Z, A) in ISO.items():
        bs = b_strong(B, Z, A)
        bp = M_E * (a_D(2) * w2 * max(A - 1, 0) + a_D(3) * w3 * max(A - 2, 0))
        e = (bp - bs) / bs
        mx = max(mx, abs(e))
        print(f"  {K:<5}{A:>3}{Decimal(mp.nstr(bs, 20)):>9.2f}{Decimal(mp.nstr(bp, 20)):>10.2f}{Decimal(mp.nstr(e * 100, 20)):>8.1f}%")
    print(f"  worst |err| = {Decimal(mp.nstr(mx * 100, 20)):.0f}%  (vs full-tower ~2e6%)\n")

    print("(2) residual = bond-count normalization: implied #bonds/A (coordination):")
    coord = {}
    print(f"  {'iso':>5}{'A':>3}{'#bonds':>9}{'#bonds/A':>10}{'C(A,2)':>8}")
    for K, (B, Z, A) in ISO.items():
        nb = b_strong(B, Z, A) / (M_E * a_D(2) * w2)
        coord[K] = mp.nstr(nb / A, 30)
        print(f"  {K:>5}{A:>3}{Decimal(mp.nstr(nb, 20)):>9.2f}{Decimal(mp.nstr(nb / A, 20)):>10.2f}{_comb(A, 2):>8}")
    print("  → #bonds/A rises 0.5 (D) → plateau ~2.6-3.8 (A≥6): the saturation curve.")
    print("    ⁴He 3.28 (magic α; > 6 pairwise bonds ÷ 4 → needs n=3 term).\n")

    print("SYNTHESIS: a_D^(n) = per-cluster energy (deuteron-anchored); knot topology")
    print("  = cluster count M_n(K). Missing piece is GEOMETRIC (bond-count/hyperbolic")
    print("  link), NOT an algebraic weight kernel R(q,x).")

    try:
        from witness_base import WitnessBuilder
        wb = WitnessBuilder("binding-fewbody-bondcount", engine="mpmath")
        wb.set_description(
            "EXPLORATORY: few-body truncation (n_max=3) of the na-Stokes jet-filtration "
            "binding drops the sum-to-A overshoot from ~2e6% to ~50%; the residual is the "
            "geometric bond-count M_n(K) (implied #bonds/A = nuclear coordination, plateau "
            "~2.6-3.8 for A≥6). Synthesis: a_D=per-cluster energy, knot topology=cluster "
            "count; missing piece is geometric (bond-count), not an algebraic weight kernel. "
            "Weights anchored on D,T; no free fit.")
        wb.add_data("w2_w3_anchored", {"w2": mp.nstr(w2, 30), "w3": mp.nstr(w3, 30)})
        wb.add_data("coordination_bonds_per_A", coord)
        wb.add_data("chain_worst_err_pct", mp.nstr(mx * 100, 30))
        wb.add_assertion(
            name="fewbody_truncation_tames_overshoot",
            computed=str(int(mx * 100 < 100)), expected="1", tolerance=0,
            source=(f"n_max=3 chain truncation worst |err| = {Decimal(mp.nstr(mx * 100, 20)):.0f}% "
                    "(vs full-tower ~2e6%); residual is the geometric bond-count M_n(K)."))
        out = wb.save(extra={
            "q0Anchor": "proton",
            "q0AnchorReason": "computes few-body truncated jet periods a_D^(n) at proton-anchored Q_MP from q_parameter",
        })
        print(f"\nWitness: {out}")
    except Exception as e:
        print(f"\n(witness emit skipped: {e})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
