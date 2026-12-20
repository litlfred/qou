#!/usr/bin/env python3
"""Mass-binding dashboard — B_AME vs the standard-part binding forms + masses.

Powers the `/dashboard-low` and `/dashboard-sweep` commands. Every binding form
is evaluated from the ONE canonical Jones–Markov transfer trace (`tr_m_atom_zn`,
the fine-Bratteli path) plus the Lean-backed 3D tetrahedral α-simplex + exact
4×4 Hankel `Z_{3A}^{(4)}(q_0)` + two-term QED nucleon baseline (`qou-yd54` /
`qou-n0so`); B_AME comes from the vendored AME2020 table (`data/ame2020.json`).
This is the multi-isotope view of the single-pipeline probe
`binding_single_pipeline_comparison.py` (PR #2320); see the appendix
`algebraic-quantum-volume.md` (Vol_alg := tr_M) for the naming. NOT
`standard-part-functor.md` -- corrected 2026-08-25, that block defines the
standard-part map st: No_fin -> R and the functor St, and contains no B_ form,
no alpha and no binding.

WHAT LICENSES THE LOG, AND WHAT DOES NOT (corrected 2026-08-26, bean qou-mkm8).
Three neighbouring objects have three different licences:

  (1) The LOG'S EXTENSIVITY is DERIVED and needs no conjecture at all. The
      interface subalgebra is 2-dimensional (sigma^2 = h*sigma + 1 gives
      span{1, sigma_2}), so tr_atom = tr_free * prod_bonds (z + d_XY) by the
      Markov property tr_M(W . sigma_2) = z * tr_M(W). A product over bonds has
      an additive logarithm. See `_bond_type_L`.

  (2) E_0 x (trace DIFFERENCE) is licensed -- as a CONJECTURE, not a
      proposition -- by `knot-factor-frobenius-pairing.md`:
      B_bulk = E_0 (|tr_M(W_free)| - |tr_M(W_atom)|). That is the B_can0 column,
      and the code comment there already said "NOT the log B_sym".

  (3) ln|tr_M| = Vol is `vol-through-tau.md`, KVC-conditional -- and it does not
      reach this object.

  (4) `B_3d_simplex` (`qou-n0so` / `qou-yd54`, `TetrahedralAlphaSimplexCoordination`)
      replaces the 1D chain (`A - 1` bonds) and unnormalized `E_gate` with the
      3D surface-saturated tetrahedral coordination (`3A(1 - A^{-1/3})` bonds),
      exact `H_{12}(q_0)` quartet closure, Young content-sum Pauli symmetry,
      FCC Coulomb repulsion, and exact 4×4 Hankel `P_λ^{(4)}(q_0) = W_λ / Z_{3A}^{(4)}(q_0) ∈ (0, 1)`.

Usage:
    python3 mass_binding_dashboard.py --group low      # /dashboard-low
    python3 mass_binding_dashboard.py --group sweep    # /dashboard-sweep
    python3 mass_binding_dashboard.py 6Li 12C 56Fe     # explicit isotopes
    python3 mass_binding_dashboard.py --group sweep --max-strands 27   # more trace rows

# Ref: [manuscript] QOU.Nuclear.TetrahedralAlphaSimplexCoordination
"""
from __future__ import annotations

import argparse
import io
import json
import sys
from decimal import Decimal
from fractions import Fraction
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
for _p in (str(HERE), str(HERE / "alpha"), str(HERE / "substrate")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import codata_constants as _codata  # noqa: E402
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from hecke_core import E_HARTREE_EV as _E_HARTREE_EV_DERIVED  # noqa: E402
from tetrahedral_alpha_simplex import (  # noqa: E402
    comb_int as comb,
    eval_su4_z3a_plancherel,
    tetrahedral_simplex_binding,
    two_term_nucleon_baseline_mev,
)

WORK_DPS: int = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

# (name, Z, N) grouped by mass band. The sweep is a curated spread low->high so
# the trend (and the breakdown past the light nuclei) is visible in one view.
GROUPS: dict[str, list[tuple[str, int, int]]] = {
    "low": [
        ("2H", 1, 1),
        ("3H", 1, 2),
        ("3He", 2, 1),
        ("4He", 2, 2),
        ("6Li", 3, 3),
        ("7Li", 3, 4),
    ],
    "low-mid": [("9Be", 4, 5), ("12C", 6, 6)],
    "mid": [("16O", 8, 8), ("24Mg", 12, 12), ("40Ca", 20, 20)],
    "high": [("56Fe", 26, 30)],
}
SWEEP: list[tuple[str, int, int]] = [(_lab, *_nuclide(_lab).zn) for _lab in ("2H", "4He", "7Li", "9Be", "12C", "16O", "24Mg", "40Ca", "56Fe")]

# Exact rational nuclear spins (zero float64 literals; Fraction(1, 2) == 0.5).
NUCLEAR_SPINS: dict[str, Fraction] = {
    "p": Fraction(1, 2),
    "n": Fraction(1, 2),
    "2H": Fraction(1, 1),
    "3H": Fraction(1, 2),
    "3He": Fraction(1, 2),
    "4He": Fraction(0, 1),
    "6Li": Fraction(1, 1),
    "7Li": Fraction(3, 2),
    "9Be": Fraction(3, 2),
    "12C": Fraction(0, 1),
    "16O": Fraction(0, 1),
    "24Mg": Fraction(0, 1),
    "40Ca": Fraction(0, 1),
    "56Fe": Fraction(0, 1),
}


def q_int_float(q: Any, n: int) -> mp.mpf:
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        qq = mp.mpf(str(q)) if not isinstance(q, mp.mpf) else q
        return (qq**n - qq ** (-n)) / (qq - mp.mpf(1) / qq)


def q_fact_float(q: Any, n: int) -> mp.mpf:
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        qq = mp.mpf(str(q)) if not isinstance(q, mp.mpf) else q
        res = mp.mpf(1)
        for i in range(1, n + 1):
            res *= q_int_float(qq, i)
        return res


def hook_lengths(lam: tuple[int, ...]) -> list[int]:
    hooks: list[int] = []
    lam_conj: list[int] = []
    for j in range(lam[0]):
        lam_conj.append(sum(1 for row in lam if row > j))
    for i, row in enumerate(lam):
        for j in range(row):
            h = (row - 1 - j) + (lam_conj[j] - 1 - i) + 1
            hooks.append(h)
    return hooks


def W_lambda_float(q: Any, lam: tuple[int, ...]) -> mp.mpf:
    n = sum(lam)
    hooks = hook_lengths(lam)
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        qq = mp.mpf(str(q)) if not isinstance(q, mp.mpf) else q
        prod_hooks_sq = mp.mpf(1)
        for h in hooks:
            prod_hooks_sq *= (q_int_float(qq, h)) ** 2
        return q_fact_float(qq, n) / prod_hooks_sq


def get_ground_state_partition(Z: int, N: int, S: Fraction | int) -> tuple[int, ...] | None:
    nu = 2 * Z + N
    nd = Z + 2 * N
    if nu == 0 and nd == 0:
        return None
    valid_partitions: list[tuple[int, ...]] = []
    two_s = 2 * S
    for u_up in range(nu + 1):
        u_down = nu - u_up
        for d_up in range(nd + 1):
            d_down = nd - d_up
            if abs((u_up + d_up) - (u_down + d_down)) == two_s:
                part = tuple(sorted([u_up, u_down, d_up, d_down], reverse=True))
                part = tuple(x for x in part if x > 0)
                if part not in valid_partitions:
                    valid_partitions.append(part)
    if not valid_partitions:
        return None
    valid_partitions.sort(key=lambda p: (p[0], p))
    return valid_partitions[0]


def format_md_tables(text: str) -> str:
    lines = text.split("\n")
    out: list[str] = []
    i = 0
    while i < len(lines):
        if (
            lines[i].startswith("|")
            and lines[i].endswith("|")
            and i + 1 < len(lines)
            and lines[i + 1].startswith("|")
            and "---" in lines[i + 1]
        ):
            table_lines: list[str] = []
            while i < len(lines) and lines[i].startswith("|") and lines[i].endswith("|"):
                table_lines.append(lines[i])
                i += 1
            rows: list[list[str]] = []
            max_cols = 0
            for line in table_lines:
                cells = [cell.strip() for cell in line[1:-1].split("|")]
                max_cols = max(max_cols, len(cells))
                rows.append(cells)

            widths = [0] * max_cols
            for r_idx, row in enumerate(rows):
                for c_idx, cell in enumerate(row):
                    w = len(cell)
                    if r_idx == 1:
                        if cell.startswith(":") and cell.endswith(":"):
                            w = max(3, w)
                        elif cell.startswith(":") or cell.endswith(":"):
                            w = max(2, w)
                        else:
                            w = max(1, w)
                    widths[c_idx] = max(widths[c_idx], w)

            for r_idx, row in enumerate(rows):
                parts: list[str] = []
                for c_idx in range(max_cols):
                    cell = row[c_idx] if c_idx < len(row) else ""
                    w = widths[c_idx]
                    if r_idx == 1:
                        if cell.endswith(":"):
                            if cell.startswith(":"):
                                parts.append(":" + "-" * max(1, w - 2) + ":")
                            else:
                                parts.append("-" * max(1, w - 1) + ":")
                        else:
                            parts.append("-" * max(1, w))
                    else:
                        align = "<"
                        if len(rows) > 1 and c_idx < len(rows[1]):
                            sep = rows[1][c_idx]
                            if sep.endswith(":") and not sep.startswith(":"):
                                align = ">"
                        parts.append(f"{cell:{align}{w}}")
                out.append("| " + " | ".join(parts) + " |")
        else:
            out.append(lines[i])
            i += 1
    return "\n".join(out)


def _ame_table() -> dict[tuple[int, int], tuple[mp.mpf, mp.mpf, mp.mpf | None, mp.mpf]]:
    """(Z, A) -> (total binding MeV, sigma_B MeV, atomic mass MeV, sigma_atom MeV) from
    vendored AME2020 table."""
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        u_mev = mp.mpf(str(_codata.U_MEV))
        d = json.loads((HERE / "data" / "ame2020.json").read_text())
        entries = d["entries"] if isinstance(d, dict) and "entries" in d else d
        rows = entries.values() if isinstance(entries, dict) else entries
        out: dict[tuple[int, int], tuple[mp.mpf, mp.mpf, mp.mpf | None, mp.mpf]] = {}
        for r in rows:
            b = r.get("binding_energy_total_keV")
            if b is None:
                continue
            unc_per_a = mp.mpf(str(r.get("binding_energy_per_A_unc_keV") or 0))
            sigma = unc_per_a * mp.mpf(r["A"]) / mp.mpf(1000)
            amu = r.get("atomic_mass_micro_u")
            m_atom = (
                mp.mpf(str(amu)) * mp.mpf("1e-6") * u_mev if amu is not None else None
            )
            s_atom = (
                mp.mpf(str(r.get("atomic_mass_unc_micro_u") or 0))
                * mp.mpf("1e-6")
                * u_mev
            )
            out[(r["Z"], r["A"])] = (
                mp.mpf(str(b)) / mp.mpf(1000),
                sigma,
                m_atom,
                s_atom,
            )
        return out


def _electron_binding_mev(Z: int) -> mp.mpf:
    """Total atomic electron binding B_el(Z) in MeV — DERIVED bare-Z hydrogenic shell sum."""
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        ry_mev = mp.mpf(str(_E_HARTREE_EV_DERIVED)) / mp.mpf(2) / mp.mpf("1e6")
        total, n, left = mp.mpf(0), 1, Z
        while left > 0:
            k = min(2 * n * n, left)
            total += mp.mpf(k * Z * Z) * ry_mev / mp.mpf(n * n)
            left -= k
            n += 1
        return total


def _electron_binding_mev_ame_fit(Z: int) -> mp.mpf:
    """AME (Lunney-Pearson-Thibault) empirical fit — COMPARISON ONLY (mpf strings, zero float64)."""
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        z_mp = mp.mpf(Z)
        return mp.mpf("1.44381e-5") * (z_mp ** mp.mpf("2.39")) + mp.mpf("1.55468e-12") * (
            z_mp ** mp.mpf("5.35")
        )


_E0_FORM = "tower"


def _constants() -> tuple[Any, Any, Any]:
    """Return `(me, q0, E0)` as formattable high-precision `mpf` values (zero float64)."""
    import mpmath as _mp
    from canonical_mass import _as_formattable_mpf
    from codata_constants import M_E_MEV as me
    from q_parameter import Q_50_DIGIT_STR as _Q50

    with _mp.workdps(max(_mp.mp.dps, WORK_DPS)):
        q0x = _mp.mpf(str(_Q50))
        mex = _mp.mpf(str(me))
        e0x = mex / (q0x * (q0x - _mp.mpf(1)))
        if _E0_FORM == "tower":
            hbar = _mp.mpf(1) - _mp.mpf(1) / q0x
            e0x = e0x / (_mp.mpf(1) - hbar**2)
    return _as_formattable_mpf(mex), _as_formattable_mpf(q0x), _as_formattable_mpf(e0x)


def _bond_type_L() -> dict[str, Any]:
    """Per-bond-type 2-nucleon sub-braid log-suppression (convention D + writhe)."""
    import mpmath as _mp
    from _li_2_q_util import flavor_split_leading
    from canonical_mass import _as_formattable_mpf
    from q_parameter import Q_50_DIGIT_STR as _Q50

    with _mp.workdps(max(_mp.mp.dps, WORK_DPS)):
        q0x = _mp.mpf(str(_Q50))
        hx = q0x - _mp.mpf(1) / q0x
        zx = q0x**3 / (q0x**2 + _mp.mpf(1))
        dx = flavor_split_leading(q0x)
        d = {
            "pp": _mp.mpf(0),
            "pn": -hx * (_mp.mpf(1) / _mp.mpf(2) - dx / _mp.mpf(4)),
            "nn": -hx,
        }
        de = {
            "pp": _mp.mpf(1),
            "nn": _mp.mpf(-1),
            "pn": _mp.mpf(2) * (_mp.mpf(1) / _mp.mpf(2) - dx / _mp.mpf(4)) - _mp.mpf(1),
        }
        lw = _mp.log(_mp.mpf(1) - hx)
        return {
            k: _as_formattable_mpf(-_mp.log(zx + v) - de[k] / _mp.mpf(2) * lw)
            for k, v in d.items()
        }


def _chain_writhe_shift(Z: int, N: int, alpha: Any) -> mp.mpf:
    """Total writhe normalisation carried by the closed-form chain for (Z, N)."""
    import mpmath as _mp
    from _li_2_q_util import flavor_split_leading
    from q_parameter import Q_50_DIGIT_STR as _Q50

    with _mp.workdps(max(_mp.mp.dps, WORK_DPS)):
        q0x = _mp.mpf(str(_Q50))
        hx = q0x - _mp.mpf(1) / q0x
        dx = flavor_split_leading(q0x)
        de_pn = _mp.mpf(2) * (_mp.mpf(1) / _mp.mpf(2) - dx / _mp.mpf(4)) - _mp.mpf(1)
        n_de = (
            max(Z - 1, 0) * _mp.mpf(1)
            + (de_pn if (Z >= 1 and N >= 1) else _mp.mpf(0))
            + max(N - 1, 0) * _mp.mpf(-1)
        )
        return -_mp.mpf(str(alpha)) * _mp.log(_mp.mpf(1) - hx) / _mp.mpf(2) * n_de


def _nucleon_msym(alpha: Any) -> tuple[mp.mpf, mp.mpf]:
    """Per-nucleon Kashaev log-trace internal mass m_sym(W) = -alpha*ln tr_M(W)."""
    import mpmath as _mp
    from tr_m_atom_via_transfer import tr_m_atom_zn

    tp = tr_m_atom_zn(1, 0, dps=50, max_rows=2)[1]
    tn = tr_m_atom_zn(0, 1, dps=50, max_rows=2)[1]
    return -alpha * _mp.log(tp), -alpha * _mp.log(tn)


def _nucleon_mass_canonical(me: Any, q0: Any) -> tuple[Any, Any]:
    """Canonical two-term QED nucleon rest masses `(m_p, m_n^{two-term})` via `canonical_mass`."""
    from canonical_mass import neutron_mass_two_term_mev, nucleon_mass_mev

    return nucleon_mass_mev("p"), neutron_mass_two_term_mev("derived", "all_pairs")


def _row(
    name: str,
    Z: int,
    N: int,
    alpha: Any,
    me: Any,
    Lbond: dict[str, Any],
    nucleon_msym: tuple[mp.mpf, mp.mpf],
    ame: dict[tuple[int, int], tuple[mp.mpf, mp.mpf, mp.mpf | None, mp.mpf]],
    max_strands: int,
) -> dict[str, Any]:
    from q_parameter import Q_50_DIGIT_STR as _Q50

    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        q0 = mp.mpf(str(_Q50))
        A = Z + N
        n = 3 * A
        bame_t = ame.get((Z, A))
        bame = bame_t[0] if bame_t else None
        sigma_ame = bame_t[1] if bame_t else None
        m_atom_ame = bame_t[2] if bame_t else None
        sigma_atom = bame_t[3] if bame_t else None

        n_pp, n_pn, n_nn = comb(Z, 2), Z * N, comb(N, 2)
        sigma_L = n_pp * Lbond["pp"] + n_pn * Lbond["pn"] + n_nn * Lbond["nn"]
        Lbar = sigma_L / mp.mpf(comb(A, 2)) if A >= 2 else mp.mpf(0)
        B_fac = alpha * mp.mpf(A - 1) * Lbar
        B_base = alpha * mp.mpf(A - 1) * Lbond["pn"]
        B_qCLT = B_base
        B_chir = B_fac - B_base

        msp, msn = nucleon_msym
        m_sym_free = mp.mpf(Z) * msp + mp.mpf(N) * msn

        b_pp, b_pn, b_nn = (alpha * Lbond["pp"], alpha * Lbond["pn"], alpha * Lbond["nn"])
        pn_term = b_pn if (Z >= 1 and N >= 1) else mp.mpf(0)
        B_sym = mp.mpf(max(Z - 1, 0)) * b_pp + pn_term + mp.mpf(max(N - 1, 0)) * b_nn
        m_sym_atom = B_sym + m_sym_free
        B_lin = alpha * (mp.mpf(1) - mp.exp(-B_sym / alpha)) if alpha else mp.mpf(0)

        h4 = (q0 - mp.mpf(1) / q0) ** 4
        B_tetra = B_lin * (q0 ** (10 * A - 5)) * h4
        m_tetra = m_sym_free - B_tetra

        tr_free_val = mp.exp(-m_sym_free / alpha) if alpha else None
        tr_atom_val = (
            tr_free_val * mp.exp(-B_sym / alpha)
            if (alpha and tr_free_val is not None)
            else None
        )
        B_can0 = (
            alpha * (tr_free_val - tr_atom_val) if tr_free_val is not None else None
        )

        # Active 3D tetrahedral α-simplex + exact 4×4 Hankel Z_{3A}^{(4)} + 2-term QED (`qou-yd54`)
        tet = tetrahedral_simplex_binding(Z, N, WORK_DPS)
        B_3d_simplex = tet["B_pred_MeV"] if A >= 2 else mp.mpf(0)
        E_pauli_sym = tet["E_pauli_sym_MeV"]
        E_C_fcc = tet["E_C_MeV"]
        su4_hankel = eval_su4_z3a_plancherel(Z, N, WORK_DPS)
        Z4_3A = su4_hankel["Z4_3A"]
        P4_lam = su4_hankel["P4_lambda"]
        E_hankel4 = su4_hankel["E_hankel4_surprisal_MeV"]

        try:
            from borromean_binding_recompute import borromean_binding

            _bb = borromean_binding(Z, N, WORK_DPS)
            B_can_bor = _bb["B_tower"]
        except Exception:
            B_can_bor = None

        B_sym_exact = chain_resid = None
        E_retained = E_emitted = E_multilink = B_sym_ent = None
        S_val = NUCLEAR_SPINS.get(name, Fraction(0, 1))
        lam = get_ground_state_partition(Z, N, S_val)
        if lam:
            w_lam = W_lambda_float(q0, lam)
            E_gate = alpha * mp.log(mp.mpf(1) / w_lam)
            c_lam = (bame / E_gate) if bame else None
        else:
            lam, w_lam, E_gate, c_lam = None, None, None, None

        a_V = alpha * mp.log(mp.mpf(1) / W_lambda_float(q0, (1, 1, 1)))
        B_vol = mp.mpf(A) * a_V

    from coulomb_energy import coulomb_energy_mev

    E_C = coulomb_energy_mev(Z, A)

    if n <= max_strands:
        import mpmath as _mp
        from q_parameter import Q_50_DIGIT_STR as _Q50i
        from tr_m_atom_via_transfer import tr_m_atom_zn

        ta, tf, _, _ = tr_m_atom_zn(Z, N, dps=50, max_rows=2)
        B_sym_exact = alpha * mp.log(tf / ta)
        _writhe = _chain_writhe_shift(Z, N, alpha)
        chain_resid = abs(B_sym - (B_sym_exact + _writhe))
        ta_i, tf_i, _, _ = tr_m_atom_zn(
            Z, N, q=_mp.mpf(1) / _mp.mpf(str(_Q50i)), dps=50, max_rows=2
        )
        E_retained = alpha * (ta + ta_i) / mp.mpf(2)
        E_emitted = alpha * abs(ta - ta_i) / mp.mpf(2)
        defect0, defecti = tf - ta, tf_i - ta_i
        E_multilink = alpha * abs((defect0 - defecti) / mp.mpf(2))
        B_sym_ent = B_sym + E_multilink

    return {
        "name": name,
        "Z": Z,
        "N": N,
        "A": A,
        "n": n,
        "B_AME": bame,
        "sigma_AME": sigma_ame,
        "M_atom_AME": m_atom_ame,
        "sigma_atom": sigma_atom,
        "n_pp": n_pp,
        "n_pn": n_pn,
        "n_nn": n_nn,
        "B_3d_simplex": B_3d_simplex,
        "E_pauli_sym": E_pauli_sym,
        "E_C_fcc": E_C_fcc,
        "Z4_3A": Z4_3A,
        "P4_lam": P4_lam,
        "E_hankel4": E_hankel4,
        "B_lin": B_lin,
        "B_tetra": B_tetra,
        "B_can0": B_can0,
        "B_can_bor": B_can_bor,
        "m_tetra": m_tetra,
        "tr_free": tr_free_val,
        "tr_atom": tr_atom_val,
        "B_sym": B_sym,
        "B_sym_exact": B_sym_exact,
        "chain_resid": chain_resid,
        "B_qCLT": B_qCLT,
        "B_qCLT_fac": B_fac,
        "B_base": B_base,
        "B_chir": B_chir,
        "E_retained": E_retained,
        "E_emitted": E_emitted,
        "E_multilink": E_multilink,
        "B_sym_ent": B_sym_ent,
        "m_sym_atom": m_sym_atom,
        "m_sym_free": m_sym_free,
        "su4_partition": lam,
        "W_lam": w_lam,
        "E_gate": E_gate,
        "c_lam": c_lam,
        "a_V": a_V,
        "B_vol": B_vol,
        "E_C": E_C,
    }


def _disp(v: Any) -> Decimal | None:
    """Coerce an `mpf` / numeric cell to exact 45-digit `Decimal` for Python
    format-spec rendering (`f`, `e`, `+`) with ZERO binary64 `float(...)` casts."""
    if v is None:
        return None
    if isinstance(v, Decimal):
        return v
    if isinstance(v, int):
        return Decimal(v)
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        return Decimal(mp.nstr(mp.mpf(str(v)), 45))


def _fmt(v: Any, w: int = 8, p: int = 2) -> str:
    d = _disp(v)
    return f"{d:>{w}.{p}f}" if d is not None else f"{'—':>{w}}"


def _sci(v: Any, w: int = 11, p: int = 2) -> str:
    d = _disp(v)
    return f"{d:>{w}.{p}e}" if d is not None else f"{'—':>{w}}"


def _print_provenance() -> None:
    print("\n#### Provenance — what kind of number each column is")
    print("| tag | meaning |")
    print("| --- | --- |")
    print(
        "| `MEASURED`  | experimental input/target: B_AME, M_meas, σ_exp "
        "(AME2020), m_e (CODATA). Not predicted by anything here. |"
    )
    print(
        "| `CAL`       | one of the three calibrations: m_e (CAL-1), q₀ via "
        "CAL-2, m_π (CAL-3). Inputs BY CONSTRUCTION — not successes. |"
    )
    print(
        "| `DERIVED`   | parameter-free from (q₀, m_e, m_π) via Lean-backed "
        "3D tetrahedral α-simplex (`B_3d_simplex`), 4×4 Hankel `Z_{3A}^{(4)}(q₀)`, "
        "and two-term QED nucleon baseline (`m_can_3d`). No fit, no AME input. |"
    )
    print(
        "| `DERIVED*`  | as DERIVED, but CONDITIONAL on an open conjecture or "
        "sorry: E_C on the Witten-κ Gram-determinant sorry. |"
    )
    print(
        "| `POSITED`   | 1D open-chain log-forms (`B_sym`, `B_qCLT_fac`): "
        "extensivity follows from Markov property over `A−1` bonds, superseded in "
        "3D by `B_3d_simplex` (`3A(1−A^{-1/3})`). |"
    )
    print(
        "| `EXPLORATORY` | shown for comparison, NOT production-wired: "
        "B_lin, B_tetra, m_can⁰, m_can(legacy H_3). |"
    )
    print()
    print("| column | tag | note |")
    print("| --- | --- | --- |")
    for col, tag, note in (
        ("B_AME / M_meas / σ_exp", "MEASURED", "AME2020 — the target"),
        ("m_e, q₀, m_π", "CAL", "the 3 calibrations; q₀ on the PROTON pin"),
        (
            "B_3d_simplex / m_can_3d",
            "DERIVED",
            "Lean-backed 3D tetrahedral α-simplex + Young content-sum Pauli symmetry "
            "+ FCC Coulomb + 4×4 Hankel Z_{3A}^{(4)} + two-term QED baseline (`qou-yd54`)",
        ),
        (
            "P_4(λ) / E_hankel4",
            "DERIVED",
            "exact 4×4 Cauchy–Binet Hankel SU(4) Plancherel probability W_λ / Z_{3A}^{(4)}(q₀) ∈ (0, 1)",
        ),
        ("B_sym", "POSITED", "1D linear chain α·ln(tr_free/tr_atom) over A−1 bonds"),
        ("B_qCLT_fac", "POSITED", "colour-weighted 1D q-CLT approximation"),
        ("m_can(leg)", "EXPLORATORY", "legacy unscreened H_3 all-pairs Borromean tower"),
        ("E_C", "DERIVED*", "uniform-sphere Coulomb at CAL-3 length R = λ̄_π·A^(1/3)"),
        ("B_lin / B_tetra / m_can⁰", "EXPLORATORY", "comparison only"),
    ):
        print(f"| `{col}` | `{tag}` | {note} |")
    print("\n" + _lean_status())


def _relerr(v: Any, w: int = 13) -> str:
    if v is None:
        return f"{'—':>{w}}"
    d = _disp(v)
    if d is None:
        return f"{'—':>{w}}"
    a = abs(d)
    if a == Decimal(0):
        s = "0"
    elif a >= Decimal("1e-3"):
        s = f"{d * Decimal(100):+.3f}%"
    elif a >= Decimal("1e-6"):
        s = f"{d * Decimal(10**6):+.3f}ppm"
    elif a >= Decimal("1e-9"):
        s = f"{d * Decimal(10**9):+.3f}ppb"
    else:
        s = f"{d * Decimal(10**15):+.3f}ppq"
    return f"{s:>{w}}"


def _lean_status() -> str:
    from datetime import datetime, timezone

    f = ROOT / "build-logs" / "lean-build-status.json"
    if not f.exists():
        return "Lean: no build-status file — status unknown, NOT assumed green."
    try:
        d = json.loads(f.read_text(encoding="utf-8"))
    except Exception:  # noqa: BLE001
        return "Lean: build-status file unreadable — status unknown."
    gen = str(d.get("generatedAt", "?"))
    try:
        age = (
            datetime.now(timezone.utc)
            - datetime.fromisoformat(gen.replace("Z", "+00:00"))
        ).days
        age_s = f", {age}d old" if age > 7 else ""
        if age > 30:
            age_s += (
                f" — STALE: this file has not been regenerated in {age} days; "
                "run scripts/lean-library-sweep.py for a live check"
            )
    except Exception:  # noqa: BLE001
        age_s = ""
    parts: list[str] = []
    for r in d.get("results", []):
        n_s, n_e = len(r.get("sorries") or []), len(r.get("errors") or [])
        mark = "ok" if r.get("status") == "ok" and not n_s else "FAIL"
        parts.append(
            f"{r.get('paper')}={mark}" + (f"({n_e}err/{n_s}sorry)" if (n_e or n_s) else "")
        )
    return f"Lean build [{gen}{age_s}]: " + "  ".join(parts)


def _err(bame: mp.mpf | None, b: mp.mpf | None) -> mp.mpf | None:
    return (bame / b) if (bame is not None and b is not None and b > mp.mpf(0)) else None


def _print_legend() -> None:
    print("#### Column legend (every header, by table)")
    print(
        r"""
**Shared** — `iso` = isotope label · `A` = mass number A = Z+N (Z protons, N neutrons).
- `B_3d_simplex` / `m_can_3d`: Lean-backed parameter-free **3D tetrahedral α-simplex** (`TetrahedralAlphaSimplexCoordination`) + Young content-sum Pauli symmetry + FCC Coulomb + two-term QED nucleon baseline (`qou-yd54`).
- `Z4_3A` / `P4_lam` / `E_hankel4`: Exact 4×4 Cauchy–Binet Hankel `SU(4)` `q`-Plancherel partition sum `Z_{3A}^{(4)}(q_0)`, normalized probability `P_λ^{(4)}(q_0) = W_λ / Z_{3A}^{(4)}(q_0) ∈ (0, 1)`, and positive surprisal `-E_0 ln P_λ^{(4)}(q_0)`.
- `B_sym` / `B_qCLT_fac`: 1D open-chain (`A - 1` bonds) log-ratio forms retained for comparison.
- `m_can(leg)`: Legacy unscreened `H_3` all-pairs Borromean tower (`B_tower`).
"""
    )


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Mass-binding low-isotope & sweep dashboard")
    ap.add_argument("isotopes", nargs="*", help="explicit isotopes e.g. 6Li 12C")
    ap.add_argument(
        "--group",
        choices=["low", "low-mid", "mid", "high", "sweep"],
        help="named isotope band",
    )
    ap.add_argument(
        "--max-strands",
        type=int,
        default=21,
        help="trace forms computed when n=3A <= this (default 21 = A<=7)",
    )
    ap.add_argument(
        "--e0",
        choices=["tower", "order0"],
        default="tower",
        help="alpha = E0 form: 'tower' (canonical) or 'order0' (historical)",
    )
    args = ap.parse_args(argv)
    global _E0_FORM
    _E0_FORM = args.e0

    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS

    by_name = {nm: (nm, Z, N) for grp in GROUPS.values() for (nm, Z, N) in grp}
    by_name.update({nm: (nm, Z, N) for (nm, Z, N) in SWEEP})
    if args.isotopes:
        sel: list[tuple[str, int, int]] = []
        for nm in args.isotopes:
            if nm not in by_name:
                print(f"  unknown isotope {nm!r}; known: {', '.join(sorted(by_name))}")
                return 2
            sel.append(by_name[nm])
    elif args.group == "sweep":
        sel = list(SWEEP)
    elif args.group:
        sel = list(GROUPS[args.group])
    else:
        sel = list(GROUPS["low"])

    present = {(Z, N) for (_, Z, N) in sel}
    sel = [
        nuc for nuc in (("p", 1, 0), ("n", 0, 1)) if (nuc[1], nuc[2]) not in present
    ] + sel

    me, q0, E0 = _constants()
    Lbond = _bond_type_L()
    nucleon_msym = _nucleon_msym(E0)
    mp_can, mn_can = _nucleon_mass_canonical(me, q0)
    ame = _ame_table()
    rows = [
        _row(nm, Z, N, E0, me, Lbond, nucleon_msym, ame, args.max_strands)
        for (nm, Z, N) in sel
    ]

    title = (args.group or ("custom" if args.isotopes else "low")).upper()
    _e0_lbl = (
        "tower-summed, canonical" if _E0_FORM == "tower" else "ORDER-ZERO, historical"
    )
    print(
        f"\n  MASS-BINDING DASHBOARD [{title}]   α = E₀ = {_disp(E0):.4f} MeV ({_e0_lbl})"
        f"   (bond-type L: pp={_disp(Lbond['pp']):.3f} pn={_disp(Lbond['pn']):.3f} "
        f"nn={_disp(Lbond['nn']):.3f})"
    )
    print(
        f"  Active 3D nuclear binding: B_3d_simplex (Lean-backed tetrahedral α-simplex + "
        f"4×4 Hankel Z_{{3A}}^{{(4)}} + two-term QED baseline). 1D chain validated for "
        f"n=3A ≤ {args.max_strands} (A ≤ {args.max_strands // 3}).\n"
    )

    _print_legend()
    _old_stdout = sys.stdout
    sys.stdout = io.StringIO()

    from codata_constants import M_N_MEV_VALIDATION as mn_, M_P_MEV_VALIDATION as mp_

    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        mp_val = mp.mpf(str(mp_))
        mn_val = mp.mpf(str(mn_))
        billion = mp.mpf(10) ** 9
        thousand = mp.mpf(1000)

    print(
        "### Mass  M + error (MeV; err auto-scaled %/ppm/ppb/ppq)   "
        "[two-term QED nucleon baseline (derived q-trace, covariant all_pairs) + "
        "3D tetrahedral α-simplex `m_can_3d`]"
    )
    print(
        f"  two-term QED constituents: "
        f"m_p = {_disp(mp_can):.5f} MeV ({_disp((mp_can / mp_val - mp.mpf(1)) * mp.mpf(100)):+.4f}%), "
        f"m_n^2term = {_disp(mn_can):.5f} MeV ({_disp((mn_can / mn_val - mp.mpf(1)) * mp.mpf(100)):+.4f}%)."
    )
    print(
        "| iso | A | M_meas | σ_exp (ppb) | m_can_3d | m_can(leg) | m_can⁰ | m_qCLT | "
        "err m_can_3d | err m_can(leg) | err m_qCLT |"
    )
    print("|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|")
    for r in rows:
        mu = mp.mpf(r["Z"]) * mp_val + mp.mpf(r["N"]) * mn_val
        mu_can = mp.mpf(r["Z"]) * mp_can + mp.mpf(r["N"]) * mn_can
        m_meas = (mu - r["B_AME"]) if r["B_AME"] is not None else mu
        s = r["sigma_AME"]
        s_ppb = (s / m_meas * billion) if (s and m_meas) else None

        def _can(bkey: str) -> mp.mpf | None:
            b = r[bkey]
            return (mu_can - b) if b is not None else None

        def _err_rel(bkey: str) -> mp.mpf | None:
            b = r[bkey]
            return ((mu_can - b) - m_meas) / m_meas if b is not None else None

        print(
            f"| {r['name']} | {r['A']} | {_fmt(m_meas, 9, 1)} | {_sci(s_ppb, 11, 2)} "
            f"| {_fmt(_can('B_3d_simplex'), 9, 1)} | {_fmt(_can('B_can_bor'), 9, 1)} "
            f"| {_fmt(_can('B_can0'), 9, 1)} | {_fmt(_can('B_qCLT_fac'), 9, 1)} "
            f"| {_relerr(_err_rel('B_3d_simplex'), 14)} | {_relerr(_err_rel('B_can_bor'), 15)} "
            f"| {_relerr(_err_rel('B_qCLT_fac'), 14)} |"
        )

    print(
        "\n### Atomic mass  M_atom = M_nuclear + Z·m_e − B_el(Z)  (vs RAW AME neutral-atom mass)"
    )
    print(
        "| iso | A | Z | M_atom_AME | M_atom_pred(3D) | err 3D (ppb) | M_atom_pred(sym) | err sym (ppb) | σ_exp (ppb) | e⁻ layer (MeV) |"
    )
    print("|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|")
    for r in rows:
        Z = r["Z"]
        mu_can = mp.mpf(Z) * mp_can + mp.mpf(r["N"]) * mn_can
        e_layer = mp.mpf(Z) * me - _electron_binding_mev(Z)
        m_atom_ame = r["M_atom_AME"]
        b_3d = r["B_3d_simplex"]
        b_sym = r["B_sym"]
        m_atom_3d = (mu_can - b_3d) + e_layer if b_3d is not None else None
        m_atom_sym = (mu_can - b_sym) + e_layer if b_sym is not None else None
        err_3d = (
            (m_atom_3d - m_atom_ame) / m_atom_ame * billion
            if (m_atom_3d is not None and m_atom_ame)
            else None
        )
        err_sym = (
            (m_atom_sym - m_atom_ame) / m_atom_ame * billion
            if (m_atom_sym is not None and m_atom_ame)
            else None
        )
        sa = r["sigma_atom"]
        s_ppb = (sa / m_atom_ame * billion) if (sa and m_atom_ame) else None
        print(
            f"| {r['name']} | {r['A']} | {Z} | {_fmt(m_atom_ame, 10, 3)} "
            f"| {_fmt(m_atom_3d, 10, 3)} | {_sci(err_3d, 13, 3)} "
            f"| {_fmt(m_atom_sym, 10, 3)} | {_sci(err_sym, 13, 3)} "
            f"| {_sci(s_ppb, 11, 2)} | {_fmt(e_layer, 7, 3)} |"
        )
    max_fit_dev_kev = max(
        abs(_electron_binding_mev(r["Z"]) - _electron_binding_mev_ame_fit(r["Z"]))
        * thousand
        for r in rows
        if r["Z"] > 0
    )
    print(
        f"\n  B_el is DERIVED (bare-Z hydrogenic @ e-Hartree); "
        f"max |derived − AME fit| over this group: {_disp(max_fit_dev_kev):.4f} keV"
    )

    print(
        "\n### Binding  B + error (MeV)   "
        "[σ_exp = AME2020 1σ; err X = B_AME/B_X (1.00 = perfect, >1 under-binds)]"
    )
    print(
        "| iso | A | B_AME | σ_exp (ppb) | B_3d_simplex | E_hankel4 | B_sym | B_qCLT_fac "
        "| E_C | err 3d | err sym | err qCLT_fac |"
    )
    print("|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|")
    for r in rows:
        s = r["sigma_AME"]
        s_ppb = (s / r["B_AME"] * billion) if (s and r["B_AME"]) else None
        e_3d = _err(r["B_AME"], r["B_3d_simplex"])
        e_sym = _err(r["B_AME"], r["B_sym"])
        e_qclt_fac = _err(r["B_AME"], r["B_qCLT_fac"])
        print(
            f"| {r['name']} | {r['A']} | {_fmt(r['B_AME'])} | {_sci(s_ppb, 11, 2)} "
            f"| {_fmt(r['B_3d_simplex'])} | {_fmt(r['E_hankel4'])} "
            f"| {_fmt(r['B_sym'])} | {_fmt(r['B_qCLT_fac'])} | {_fmt(r.get('E_C'))} "
            f"| {_fmt(e_3d, 6)} | {_fmt(e_sym, 6)} | {_fmt(e_qclt_fac, 6)} |"
        )

    print(
        "\n### SU(4) 4×4 Hankel Z_{3A}^{(4)}(q_0) Normalization & 3D Tetrahedral α-Simplex Decomposition"
    )
    print(
        "| iso | A | partition λ | Z_{3A}^{(4)}(q_0) | P_4(λ) = W_λ/Z_4 | E_hankel4 (MeV) | E_Pauli (MeV) | E_C^FCC (MeV) | B_3d_simplex (MeV) |"
    )
    print("|---|--:|---|--:|--:|--:|--:|--:|--:|")
    for r in rows:
        part_str = str(tuple(r["su4_partition"])) if r["su4_partition"] else "—"
        print(
            f"| {r['name']} | {r['A']} | {part_str} | {_sci(r['Z4_3A'], 12, 3)} "
            f"| {_sci(r['P4_lam'], 12, 4)} | {_fmt(r['E_hankel4'], 9, 3)} "
            f"| {_fmt(r['E_pauli_sym'], 8, 3)} | {_fmt(r['E_C_fcc'], 8, 3)} "
            f"| {_fmt(r['B_3d_simplex'], 9, 3)} |"
        )

    val = [(r["name"], r["chain_resid"]) for r in rows if r["chain_resid"] is not None]
    if val:
        mx = max(v[1] for v in val)
        print(
            f"\n  B_sym closed-form chain ≡ exact p(3A) trace: max|Δ| = "
            f"{_disp(mx):.1e} MeV over {{{', '.join(v[0] for v in val)}}} "
            f"(n=3A ≤ {args.max_strands}; writhe-normalised on BOTH sides)."
        )

    print(
        "\n### Entanglement  (E₀·bar-even = retained binding/volume, E₀·|bar-odd| = emitted γγ̄ channel)"
    )
    print(
        "| iso | A | retained E (MeV) | emitted E (MeV) | multi-link emit (MeV) | emitted/retained |"
    )
    print("|---|--:|--:|--:|--:|--:|")
    for r in rows:
        er, ee, eml = r.get("E_retained"), r.get("E_emitted"), r.get("E_multilink")
        ratio = (ee / er) if (er and ee and er != mp.mpf(0)) else None
        print(
            f"| {r['name']} | {r['A']} | {_fmt(er, 8, 3)} | {_fmt(ee, 8, 3)} "
            f"| {_fmt(eml, 8, 3)} | {_fmt(ratio, 8, 4)} |"
        )

    print(
        "\n### Entanglement-augmented binding  (B_sym+ent = B_sym + multi-link emit; error = B_AME/B)"
    )
    print("| iso | A | B_AME | B_sym | err sym | B_sym+ent | err sym+ent |")
    print("|---|--:|--:|--:|--:|--:|--:|")
    for r in rows:
        bs, bse = r.get("B_sym"), r.get("B_sym_ent")
        es = _err(r["B_AME"], bs)
        ese = _err(r["B_AME"], bse)
        print(
            f"| {r['name']} | {r['A']} | {_fmt(r['B_AME'])} | {_fmt(bs)} "
            f"| {_fmt(es, 6)} | {_fmt(bse)} | {_fmt(ese, 6)} |"
        )

    print(
        "\n### Colour-weighting  (B_qCLT_fac = isospin-symmetric baseline + p↔n chirality)"
    )
    print("| iso | A | bonds pp/pn/nn | sym baseline | + chirality | = B_qCLT_fac |")
    print("|---|--:|:--:|--:|--:|--:|")
    for r in rows:
        print(
            f"| {r['name']} | {r['A']} | {r['n_pp']}/{r['n_pn']}/{r['n_nn']} "
            f"| {_disp(r['B_base']):>8.2f} | {_disp(r['B_chir']):>+8.2f} | {_disp(r['B_qCLT_fac']):>8.2f} |"
        )

    print("\n### Compositional B_sym  (m_sym(W) = −α·ln tr_M(W); free = GB components)")
    print(
        "| iso | A | m_sym(free comps) | m_sym(atom) | B_sym (chain) | Δ vs exact trace |"
    )
    print("|---|--:|--:|--:|--:|--:|")
    for r in rows:
        resid = (
            f"{_disp(r['chain_resid']):.1e}"
            if r["chain_resid"] is not None
            else "—  (no trace)"
        )
        print(
            f"| {r['name']} | {r['A']} | {_disp(r['m_sym_free']):>8.3f} "
            f"| {_fmt(r['m_sym_atom'], 8, 3)} | {_fmt(r['B_sym'], 8, 3)} | {resid:>16} |"
        )

    from canonical_mass import gpmt_three_row_cumulants, inter_nucleon_pair_charge

    gpmt_c = gpmt_three_row_cumulants(q0)
    nuc_2term = two_term_nucleon_baseline_mev(WORK_DPS)
    mp_qed_bor = nuc_2term["M_p_QED_conn_all_pairs_MeV"]
    dm_qed_bor = nuc_2term["dm_QED_conn_all_pairs_MeV"]
    mn_1term = nuc_2term["m_n_1term_MeV"]
    mn_2term = nuc_2term["m_n_two_term_MeV"]
    mn_1term_err_ppb = (mn_1term - mn_val) / mn_val * billion
    mn_2term_err_ppb = (mn_2term - mn_val) / mn_val * billion

    print("\n### Table 9 — Two-Term QED & GPMT Modified-Dimension Diagnostics (A=1..4)")
    print(
        "  A=1 QED uses derived weighting Tr(K^{⊗3}·)/[2]_q³ + covariant all_pairs insertion "
        "(`QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm`): connected part is 0 on V³."
    )
    print(
        f"  A=1 Borromean V³ QED: M_p^QED,conn = +{_disp(mp_qed_bor * thousand):.4f} keV | "
        f"Δm_QED^conn(n−p) = {_disp(dm_qed_bor * thousand):+.4f} keV | "
        f"m_n(1-term) = {_disp(mn_1term):.7f} MeV ({_disp(mn_1term_err_ppb):+.1f} ppb) → "
        f"m_n^two-term = {_disp(mn_2term):.7f} MeV ({_disp(mn_2term_err_ppb):+.1f} ppb)."
    )
    print(
        f"  GPMT ≥3-row modified dimensions at q₀: d_mod(1,1,1) = {_disp(gpmt_c['dMod111']):.6f}, "
        f"d_mod(2,1,1) = {_disp(gpmt_c['dMod211']):.6f}, d_mod(1,1,1,1) = +{_disp(gpmt_c['dMod1111']):.6f} | "
        f"μ₃^GPMT = +{_disp(gpmt_c['mu3GPMT']):.6f} (>0), μ₄^GPMT,H4 = {_disp(gpmt_c['mu4GPMT_H4']):.6f} (<0)."
    )
    print(
        "| iso | A | Z | N | Q_pair | B_3d_simplex (MeV) | B_ext^GPMT(H4) | E₀·B_ext(H4) (MeV) | B_sym+GPMT (diag, MeV) | AME/B_3d | E_C(CAL-3) (MeV) | Δm_QED^V3 (keV) | two-term note |"
    )
    print("|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|---|")
    for r in rows:
        if r["A"] > 4:
            continue
        A_r, Z_r, N_r = r["A"], r["Z"], r["N"]
        q_pair = inter_nucleon_pair_charge(Z_r)
        if A_r == 1:
            bext_h4 = mp.mpf(0)
            qed_v3_kev = (
                (mp_qed_bor * thousand)
                if Z_r == 1
                else ((mp_qed_bor + dm_qed_bor) * thousand)
            )
            note = (
                "CAL-2 proton pin anchor"
                if Z_r == 1
                else f"m_n^2term err {_disp(mn_2term_err_ppb):+.1f} ppb"
            )
        elif A_r == 2:
            bext_h4 = gpmt_c["BextGPMT_2"]
            qed_v3_kev = (mp.mpf(2) * mp_qed_bor + dm_qed_bor) * thousand
            note = "μ₂^GPMT = 0; Wenzl φ₁(q₀) 3D step"
        elif A_r == 3:
            bext_h4 = gpmt_c["BextGPMT_3"]
            qed_v3_kev = (
                mp.mpf(Z_r) * mp_qed_bor + mp.mpf(N_r) * (mp_qed_bor + dm_qed_bor)
            ) * thousand
            note = (
                "mirror lo: Wenzl φ₁+φ₂"
                if Z_r == 1
                else "mirror hi: Wenzl φ₁+φ₂ − E_C^FCC"
            )
        else:
            bext_h4 = gpmt_c["BextGPMT_4_H4"]
            qed_v3_kev = (mp.mpf(2) * (mp.mpf(2) * mp_qed_bor + dm_qed_bor)) * thousand
            note = f"SU(4) H₁₂ quartet P₄(3,3,3,3); μ₄^H4 = {_disp(gpmt_c['mu4GPMT_H4']):.4f} < 0"
        e0_bext = E0 * bext_h4
        b_diag = (r["B_sym"] + e0_bext) if r.get("B_sym") is not None else None
        err_3d = _err(r["B_AME"], r["B_3d_simplex"])
        print(
            f"| {r['name']} | {A_r} | {Z_r} | {N_r} | {q_pair} "
            f"| {_fmt(r['B_3d_simplex'], 8, 4)} | {_fmt(bext_h4, 8, 4)} | {_fmt(e0_bext, 8, 4)} "
            f"| {_fmt(b_diag, 8, 4)} | {_fmt(err_3d, 8, 3) if err_3d is not None else '—'} "
            f"| {_fmt(r.get('E_C'), 8, 4)} | {_fmt(qed_v3_kev, 8, 4)} | {note} |"
        )

    _print_provenance()
    _out = sys.stdout.getvalue()
    sys.stdout = _old_stdout
    print(format_md_tables(_out), end="")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
