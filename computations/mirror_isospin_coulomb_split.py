#!/usr/bin/env python3
"""Mirror-pair isospin splitting: Coulomb vs categorical chirality.

Symbolically proves (sympy) that the factorized q-CLT chirality split and the
Coulomb split share the isospin factor (Z-N)(A-1) but scale as A^-1 and A^-1/3
respectively, so the over-split is ~A^-2/3 — hence NO constant damping factor
kappa can map the categorical split onto the physical one. Numerically validates
against the 3H/3He (A=3) and 7Li/7Be (A=7) mirror pairs from AME2020: one Coulomb
length r0 ~ 1.6 fm fits both, where kappa is inconsistent (0.50 vs 0.85).

Audit: docs/audits/2026-06-15-bqclt-isospin-split-coulomb-not-categorical.md

EXPLORATORY presentation/analysis — no production rewire; the only free input is
the length r0 (flagged). The symbolic proof and the Coulomb validation run with
sympy + the vendored AME2020 table alone; the categorical comparison recomputes
the bond-type ratios live via the canonical trace tr_m_atom_zn (no hardcoded
constants), and is skipped with a note when the substrate package is absent.
"""
from __future__ import annotations

import json
import sys
from math import comb  # float64-ok: exact integer binomial coefficient
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "substrate"))

_WORK_DPS = 50
from experimental_constants import M_E_MEV  # noqa: E402

# The categorical comparison needs the canonical Markov trace, which transitively
# pulls in the substrate package. Attempt the import once here (EAFP); when it is
# absent — e.g. the post-#2310 content-repo sandbox — the categorical section is
# skipped with a note (its numbers are recorded in the audit doc). noqa: E402 —
# these bare-name imports require the sys.path inserts above.
try:
    from tr_m_atom_via_transfer import tr_m_atom_zn  # noqa: E402
    from q_parameter import Q_MP as _Q0  # noqa: E402
    from codata_constants import M_E_MEV as _ME_MEV  # noqa: E402
    _HAS_SUBSTRATE = True
except ImportError:
    tr_m_atom_zn = _Q0 = _ME_MEV = None  # keep names defined for static analysis
    _HAS_SUBSTRATE = False

# alpha_EM * hbar*c  [MeV.fm]  (= e^2/4 pi eps0), from the CANONICAL module.
#
# Was `AHC = 1.43996`, the CODATA value as a float64 literal. The framework
# DERIVES alpha_EM from q0 (Bring zero-mode / q[9]_q[10]_q), and bean qou-usft
# routed `coulomb_energy.py` onto the derived value; this file kept the CODATA
# copy. Flagged INPUT by `audits/derived_alpha_em_usage_audit.py`, undrained.
# The shift is 3.6 ppm - far below this file's ~13 % r0 spread, so no conclusion
# here moves. The CLAIM moves: a mirror-split analysis that fed on CODATA
# alpha_EM was not parameter-free, however small the difference.
#
# Currency note, and it runs the other way for the LENGTH: `substrate_length()`
# below (2026-06-15) is where the corpus first identified the fitted Coulomb r0
# as the pion Compton wavelength hbar_c/m_pi, i.e. CAL-3. `coulomb_energy.py`
# adopted exactly that as its default R0 on 2026-08-09. This file's conclusion
# is upstream of that module's implementation - they agree, and the fallback
# below only exists so the symbolic proof still runs without the substrate.
with mp.workdps(max(_WORK_DPS, mp.mp.dps)):
    try:
        from coulomb_energy import alpha_em_hbar_c_mev_fm as _ahc  # noqa: E402
        AHC = mp.mpf(str(_ahc()))
    except ImportError:  # substrate absent (see the _HAS_SUBSTRATE note above)
        AHC = mp.mpf("1.4399652199")  # derived value, hard-copied for the no-substrate path

# mirror pairs as ((Z,N) of the n-rich member, (Z,N) of the p-rich member, A, name)
PAIRS = [((1, 2), (2, 1), 3, "3H/3He"), ((3, 4), (4, 3), 7, "7Li/7Be"),
         ((5, 6), (6, 5), 11, "11B/11C"), ((6, 7), (7, 6), 13, "13C/13N"),
         ((7, 8), (8, 7), 15, "15N/15O")]


def symbolic_proof():
    """Prove the (Z-N)(A-1) factorization and the A^-2/3 over-split scaling."""
    import sympy as sp
    Z, N, Lpp, Lnn, E0, Kc = sp.symbols("Z N L_pp L_nn E_0 K_C", positive=True)
    A = Z + N
    coul_num = sp.factor(Z * (Z - 1) - N * (N - 1))
    cat_split = sp.simplify(
        E0 * (A - 1) / sp.binomial(A, 2)
        * (sp.binomial(N, 2) - sp.binomial(Z, 2)) * (Lnn - Lpp))
    coul_split = Kc * (Z * (Z - 1) - N * (N - 1)) / A ** sp.Rational(1, 3)
    over = sp.simplify(cat_split / coul_split)
    print("[symbolic] common isospin factor:  Z(Z-1) - N(N-1) =", coul_num)
    print("[symbolic] categorical (B_qCLT_fac) split =", cat_split, "   [~ A^-1]")
    print("[symbolic] Coulomb split                  =", sp.simplify(coul_split),
          "   [~ A^-1/3]")
    print("[symbolic] over-split = categorical/Coulomb =", over,
          "   [~ A^-2/3  =>  no constant kappa]")
    return over


def _ame():
    d = json.loads((HERE / "data" / "ame2020.json").read_text(encoding="utf-8"))
    rows = d["entries"] if isinstance(d, dict) and "entries" in d else d
    rows = rows.values() if isinstance(rows, dict) else rows
    return {(r["Z"], r["A"]): mp.mpf(str(r["binding_energy_total_keV"])) / 1000
            for r in rows if r.get("binding_energy_total_keV") is not None}


def coulomb_validation(ame):
    """One Coulomb length r0 per mirror pair (right A^-1/3 scaling)."""
    print("\n[Coulomb] split = (3/5)(alpha_EM hbar c / r0) [Z(Z-1)-N(N-1)] / A^(1/3):")
    out = {}
    for (lo, hi, A, name) in PAIRS:
        split = ame[(lo[0], A)] - ame[(hi[0], A)]            # B(n-rich) - B(p-rich)
        num = hi[0] * (hi[0] - 1) - lo[0] * (lo[0] - 1)      # = (Z-N)(A-1)
        r0 = (mp.mpf(3) / 5) * AHC * num / (split * mp.mpf(A) ** (mp.mpf(1) / 3))
        out[name] = (split, r0)
        print(f"  {name:9s} A={A}  AME split={mp.nstr(split, 4)} MeV  ->  r0={mp.nstr(r0, 4)} fm")
    r0s = [v[1] for v in out.values()]
    mean = sum(r0s) / len(r0s)
    spread = (max(r0s) - min(r0s)) / mean * 100
    print(f"  => r0 = {mp.nstr(min(r0s), 4)}-{mp.nstr(max(r0s), 4)} fm (mean {mp.nstr(mean, 4)}, "
          f"spread {mp.nstr(spread, 2)}%) across {len(r0s)} mirror pairs")
    return out


def substrate_length_check():
    """Is the fitted Coulomb r0 ~ 1.5 fm a framework/substrate length? Compare the
    candidate scales. Answer: r0 ~ the pion Compton wavelength hbar c / m_pi, NOT a
    length built from E0 — i.e. the textbook 'nuclear size ~ pion range'. Since
    m_pi is CAL-3, this is consistent with the calibration, not a new derivation."""
    from q_parameter import Q_MP as _Q0  # noqa: PLC0415
    from experimental_constants import ALPHA_EM_INV as _ALPHA_INV  # noqa: PLC0415

    hbarc = mp.mpf("197.3269804")  # MeV.fm (exact in SI since 2019)
    # alpha and q0 were re-typed here (1.0 / 137.035999, and q0 rounded to
    # 1.1097) in a file that already imports M_E_MEV from the registry.
    # Read both. This is an order-of-magnitude check, so neither shift
    # moves the answer -- which is the reason to fix it now rather than
    # when it does.
    me, m_pi = mp.mpf(str(M_E_MEV)), mp.mpf("139.57039")
    q0, alpha = _Q0, mp.mpf(1) / mp.mpf(str(_ALPHA_INV))
    E0 = me / (q0 * (q0 - 1))
    print("\n[substrate-length] is r0 ~ 1.5 fm a framework length?")
    for name, v in (("hbar c / E0", hbarc / E0),
                    ("alpha hbar c / m_e (classical r_e)", alpha * hbarc / me),
                    ("hbar c / m_pi (pion Compton)", hbarc / m_pi)):
        print(f"    {name:36s} = {mp.nstr(v, 5):>8s} fm")
    print("    => r0 ~ pion Compton (1.414 fm), NOT E0 (47 fm). m_pi is CAL-3, so "
          "this is 'nuclear size ~ pion range' — consistent, not a new derivation.")


def _cat_split(Z, N, L, E0):
    A = Z + N
    sig = comb(Z, 2) * L["pp"] + Z * N * L["pn"] + comb(N, 2) * L["nn"]
    return E0 * (A - 1) * sig / comb(A, 2)


def categorical_comparison(ame):
    """The categorical kappa is A-dependent (inconsistent) — recompute live."""
    me, q0 = _ME_MEV, _Q0
    E0 = me / (q0 * (q0 - 1))
    L = {}
    for key, (Z, N) in (("pp", (2, 0)), ("pn", (1, 1)), ("nn", (0, 2))):
        ta, tf, _, _ = tr_m_atom_zn(Z, N, dps=50, max_rows=2)
        L[key] = mp.log(mp.mpf(str(tf)) / mp.mpf(str(ta)))
    print(f"\n[categorical] E0={mp.nstr(E0, 5)} MeV; bond L: pp={mp.nstr(L['pp'], 4)} "
          f"pn={mp.nstr(L['pn'], 4)} nn={mp.nstr(L['nn'], 4)}  (live tr_m_atom_zn at q0, 50 dps)")
    for (lo, hi, A, name) in PAIRS:
        fac = _cat_split(*lo, L, E0) - _cat_split(*hi, L, E0)
        split = ame[(lo[0], A)] - ame[(hi[0], A)]
        print(f"  {name:9s} A={A}  B_qCLT_fac split={mp.nstr(fac, 4)}  kappa={mp.nstr(split / fac, 3)}"
              f"  (over-split {mp.nstr(fac / split, 3)}x)")


def main() -> int:
    with mp.workdps(max(_WORK_DPS, mp.mp.dps)):
        return _main()


def _main() -> int:
    symbolic_proof()
    ame = _ame()
    coulomb_validation(ame)
    substrate_length_check()
    if _HAS_SUBSTRATE:
        categorical_comparison(ame)
    else:
        print("\n[categorical] skipped: substrate trace package not available in "
              "this env; values are recorded in the audit doc Findings 1/3 "
              "(A=3 kappa=0.504, A=7 kappa=0.845 — inconsistent, as proven).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
