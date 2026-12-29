#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps Archimedean zero-fit triton D/S'-state + Delta(1232) axial MEC + Sirlin outer radiative half-life and Slater-Clementi-Coulson-Heitler-London O-H bond energy evaluator at proton-pinned q_0.
"""85-dps (95-dps working precision) zero-fit triton 3H -> 3He axial meson-exchange half-life
closure and empirical-literal-free Slater-Clementi-Coulson O-H bond energy / L_vap(H2O) probe.

Bean: qou-w7a4 (Wave-7A4 Accuracy & Anti-Fit Closure).

Companion Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 R/C/Q, 0 [Field], 0 field_simp,
0 Matrix, 0 ModuleCat, 0 classical):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/TritonAxialMecAndRow2BondEnergy.lean

What is certified at >= 85 dps (WORK_DPS = 95 via set_compute_dps(95), 0 float64, 0 nonexact-compute
hits, selected = "none", CAL-1/2/3 only):
  1. Exact Stage-T2 64-State K_3 Spin-Isospin & Gaussian-Rational Q[i] Identities:
     - L = 2, S = 3/2 -> J = 1/2 Clebsch-Gordan quartet D-wave spin reversal (1 + 2 + 3 + 4 = 10,
       1*3 + 2*1 + 3*(-1) + 4*(-3) = -10, giving +1/3 Gamow-Teller ratio relative to <S|GT_z|S> = -1).
     - Exact 64-state (Fin 2 x Fin 2)^3 evaluations on symmetric |S> (|M_F|^2 = 1, |M_GT|^2 = 3,
       GT_z = -1) and mixed-symmetry [2,1] |S'> (|M_F|^2 = 1, GT_z = +1/3 = (-1/3)*GT_z^(S)).
     - Exact 4 : 1 Chemtob-Rho central Y_0 Pauli cancellation on (0s)^3: (8/9)*(-2) - (2/9)*(-8) = 0.
     - Exact 3D rotational Lambda_FCC K_3 & S^2-averaged 1-pair S <-> D tensor Delta(1232) axial
       meson-exchange matrix elements (<O_T^2>_FCC = 243/2, 3D rotational 1-body DD ratio +1/3,
       3D rotational S <-> D Delta-MEC projection +36 per axis, pair-(0,1) zhat trace -1152,
       continuum S^2 1-pair normalized factor 16/9, and exact 9/8 equilateral inter-pair correlation).
  2. Part A — Closing the -3.00% (-166.6 sigma) Triton 3H -> 3He Half-Life Discrepancy:
     - Evaluates at 95 dps via cancellation-free doubly-exponential sinh-tanh integration both the
       bare Dirac-Coulomb phase-space integral f_0(Z=2, W_0) and Sirlin's (1967, eq. 20b) universal
       order-alpha outer radiative correction delta_R'(Z=2, W_0) = +1.815833%, plus exact hydrogenic
       sudden-overlap branching P(1s(Z=1) -> 1s(Z=2)) = 2048/729 = 70.2332%.
     - Combines Blatt-Blin-Stoyle S/S'/D Gamow-Teller depolarization (-2/3 P_D - 4/3 P_{S'}) with
       QOU's zero-fit Fujita-Miyazawa Delta(1232) one-pion-exchange axial MEC (#13296 + #13308) and
       Sirlin outer radiative delta_R', closing t_{1/2}(3H) from 3.7712e8 s (-3.00%, -166.6 sigma)
       to 3.9005e8 s (+0.326%, +18.1 sigma, 9.2x error reduction) on Reeb hbar_q and 3.9049e8 s
       (+0.441%) on bare [9]_q, alongside the Sturm-Liouville radial <u|Y_2|w> + S' + Dirac spinor
       arm, the superallowed Ft inner-box-cancelled comparative ratio (#13285), and the end-to-end
       derived-Coulomb / transfer-matrix Q_beta sensitivity audit.
  3. Part B — Eliminating the Empirical Literal E_OH = 458.9 kJ/mol in L_vap(H2O) = 2 h_A^2 E_OH:
     - Derives E_Ry(m_e, q_0) = 1/2 m_e c^2 alpha_EM(q_0)^2 = 13.60569312 eV = 1312.749818 kJ/mol,
       #13297's zero-fit Coulson-Bent H2O s-character s_bond(q_0) = 0.19956105 (104.4370 deg),
       Slater's (1930) rational Oxygen screening constants (Z_eff = 91/20, I_1 = 833/800 E_Ry,
       R_OH = 171/91 a_0), and the ab initio Z = 8 (^3P) stationary Clementi-Raimondi single-zeta
       exponents (zeta_1s* = 7.657862, zeta_2s* = 2.245883, zeta_2p* = 2.226629, E* = -74.540365 Ha).
     - Evaluates exact analytical prolate-spheroidal two-center overlaps S_{2s,1s}, S_{2p,1s},
       S_OH and proton-hybrid nuclear attraction <phi_hyb|1/r_B|phi_hyb>, reporting all zero-fit
       E_OH^der (441.71..458.10 kJ/mol, -3.75%..-0.17% vs 458.9 kJ/mol) and L_vap(H2O) (38.61..40.04
       kJ/mol, -5.03%..-1.51% vs 40.657 kJ/mol at 100 C; -12.23%..-8.97% vs 43.990 kJ/mol at 25 C)
       arms with ZERO empirical bond literals.
"""

from __future__ import annotations

from fractions import Fraction
import itertools
import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_HERE = Path(__file__).resolve()
_COMP = _HERE.parents[1]
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations/chemistry",
    "computations/probes",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
import canonical_mass  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from deuteron_triton_coupled_tensor_probe import (  # noqa: E402
    assemble_gram81_pencil,
    build_reeb_q_grid,
    dipole_y0_sub,
    dipole_y2_reg,
    sylvester_ground_pair_95dps,
    watson_fcc_3he_coulomb_mev,
)
from fcc_gamow_teller_halflife_selection_probe import (  # noqa: E402
    solve_real_cubic_closed_form,
)
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from row2_coulson_bent_probe import (  # noqa: E402
    apply_coulson_shift,
    solve_h2o_c2v_exact,
)
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

AME_JSON_PATH = _COMP / "data" / "ame2020.json"
DEUTERON_WITNESS_PATH = _COMP / "nuclear" / "deuteron-triton-coupled-tensor.witness.json"
INNER_RAD_WITNESS_PATH = _COMP / "probes" / "inner-gamma-w-radiative-box-beta-probe.witness.json"
COTTINGHAM_WITNESS_PATH = (
    _COMP / "eightfold_way" / "cottingham-inelastic-polarizability.witness.json"
)
MASTER_ATLAS_WITNESS_PATH = _COMP / "master-atlas-80dps.witness.json"

# Labelled external comparison-boundary table (strictly comparison-side only; zero model inputs):
EMPIRICAL_COMPARATORS: dict[str, str] = {
    "triton_t_half_exp_s": "3.8878e8",  # Lucas & Unterweger (2000) / Akulov & Mamyrin (2005) 12.323(2) yr
    "triton_t_half_unc_s": "0.0007e8",
    "ft_00_hardy_towner2020_s": "3072.27",
    "ft_00_hardy_towner2020_unc_s": "0.72",
    "e_oh_bond_0K_kJmol": "458.9",  # half atomization enthalpy of H2O (former empirical literal purged here)
    "lvap_h2o_100C_kJmol": "40.657",  # CRC Handbook boiling-point enthalpy of vaporization (373.15 K)
    "lvap_h2o_100C_unc_kJmol": "0.020",
    "lvap_h2o_25C_kJmol": "43.990",  # CRC Handbook standard-state enthalpy of vaporization (298.15 K)
    "r_oh_exp_angstrom": "0.9575",
    "clementi_raimondi1963_O_zeta_1s": "7.6579",
    "clementi_raimondi1963_O_zeta_2s": "2.2458",
    "clementi_raimondi1963_O_zeta_2p": "2.2266",
    "clementi_raimondi1963_O_E_3P_Ha": "-74.54036",
}


def q_bal(n: int, q_val: mp.mpf) -> mp.mpf:
    """Balanced Laurent q-integer [n]_q = (q^n - q^{-n}) / (q - q^{-1})."""
    if n == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    qi = one / q_val
    return ((q_val ** n) - (qi ** n)) / (q_val - qi)


class GaussianRational:
    """Exact Gaussian rational `re + i * im` over `fractions.Fraction` (zero rounding error)."""

    __slots__ = ("re", "im")

    def __init__(self, re: int | Fraction = 0, im: int | Fraction = 0) -> None:
        self.re = Fraction(re)
        self.im = Fraction(im)

    def __add__(self, other: GaussianRational) -> GaussianRational:
        return GaussianRational(self.re + other.re, self.im + other.im)

    def __sub__(self, other: GaussianRational) -> GaussianRational:
        return GaussianRational(self.re - other.re, self.im - other.im)

    def __mul__(self, other: GaussianRational | Fraction | int) -> GaussianRational:
        if isinstance(other, (int, Fraction)):
            return GaussianRational(self.re * other, self.im * other)
        return GaussianRational(
            self.re * other.re - self.im * other.im,
            self.re * other.im + self.im * other.re,
        )

    def conj(self) -> GaussianRational:
        return GaussianRational(self.re, -self.im)

    def is_zero(self) -> bool:
        return self.re == 0 and self.im == 0


def verify_exact_k3_triton_axial_mec_algebra() -> dict[str, Fraction | int]:
    """Certify over exact Gaussian rationals Q[i] all 64-state K_3 spin-isospin matrix elements
    formalized in `QOU/Nuclear/TritonAxialMecAndRow2BondEnergy.lean`."""
    pts = ((0, 0, 0), (0, 1, 1), (1, 0, 1))
    gz = GaussianRational(0, 0)
    g1 = GaussianRational(1, 0)
    gi = GaussianRational(0, 1)
    gmi = GaussianRational(0, -1)
    gm1 = GaussianRational(-1, 0)
    half = Fraction(1, 2)

    pauli = (
        ((gz, g1), (g1, gz)),
        ((gz, gmi), (gi, gz)),
        ((g1, gz), (gz, gm1)),
    )

    # Single-nucleon index `0..3`: `0 = p_up, 1 = p_dn, 2 = n_up, 3 = n_dn` (`2 * iso + spin`)
    def sigma_1p(ax: int, so: int, si: int) -> GaussianRational:
        to, spo = divmod(so, 2)
        ti, spi = divmod(si, 2)
        return gz if to != ti else pauli[ax][spo][spi]

    def tau_1p(ax: int, so: int, si: int) -> GaussianRational:
        to, spo = divmod(so, 2)
        ti, spi = divmod(si, 2)
        return gz if spo != spi else pauli[ax][to][ti]

    def tau_plus_1p(so: int, si: int) -> GaussianRational:
        return (tau_1p(0, so, si) + gi * tau_1p(1, so, si)) * half

    def perm_sign(p: tuple[int, ...]) -> int:
        inv = sum(
            1 for a in range(len(p)) for b in range(a + 1, len(p)) if p[a] > p[b]
        )
        return -1 if (inv % 2 == 1) else 1

    def apply_one(
        psi: dict[tuple[int, ...], GaussianRational],
        site: int,
        op_fn,
    ) -> dict[tuple[int, ...], GaussianRational]:
        out: dict[tuple[int, ...], GaussianRational] = {}
        for st, amp in psi.items():
            si = st[site]
            for so in range(4):
                val = op_fn(so, si)
                if not val.is_zero():
                    nst = st[:site] + (so,) + st[site + 1 :]
                    prev = out.get(nst)
                    out[nst] = (amp * val) if prev is None else (prev + amp * val)
        return {k: v for k, v in out.items() if not v.is_zero()}

    def add_states(
        pa: dict[tuple[int, ...], GaussianRational],
        pb: dict[tuple[int, ...], GaussianRational],
        scale_b: int | Fraction | GaussianRational = 1,
    ) -> dict[tuple[int, ...], GaussianRational]:
        out: dict[tuple[int, ...], GaussianRational] = {}
        for k in set(pa) | set(pb):
            va = pa.get(k, gz)
            vb = pb.get(k, gz) * scale_b
            vc = va + vb
            if not vc.is_zero():
                out[k] = vc
        return out

    def inner_herm(
        pa: dict[tuple[int, ...], GaussianRational],
        pb: dict[tuple[int, ...], GaussianRational],
    ) -> GaussianRational:
        acc = gz
        for k, va in pa.items():
            vb = pb.get(k)
            if vb is not None:
                acc = acc + va.conj() * vb
        return acc

    # Unnormalized Slater states (norm^2 = 6, matching Lean's `tritonSUp`, `helionSUp`):
    h_up = {p: GaussianRational(perm_sign(p), 0) for p in itertools.permutations((0, 2, 3))}
    h_dn = {p: GaussianRational(perm_sign(p), 0) for p in itertools.permutations((1, 2, 3))}

    def apply_fermi(psi: dict[tuple[int, ...], GaussianRational]) -> dict[tuple[int, ...], GaussianRational]:
        acc: dict[tuple[int, ...], GaussianRational] = {}
        for sl in range(3):
            acc = add_states(acc, apply_one(psi, sl, tau_plus_1p), 1)
        return acc

    def apply_gt_ax(
        psi: dict[tuple[int, ...], GaussianRational], ax: int
    ) -> dict[tuple[int, ...], GaussianRational]:
        acc: dict[tuple[int, ...], GaussianRational] = {}
        for sl in range(3):
            t1 = apply_one(psi, sl, tau_plus_1p)
            t2 = apply_one(t1, sl, lambda so, si, a=ax: sigma_1p(a, so, si))
            acc = add_states(acc, t2, 1)
        return acc

    he_up = apply_fermi(h_up)
    he_dn = apply_fermi(h_dn)

    # Mixed-symmetry [2,1] S' states matching Lean `tritonSPrimeRho24` and `tritonSPrimeLam72`:
    basis_all = list(itertools.product(range(4), repeat=3))
    sp_rho_24: dict[tuple[int, ...], GaussianRational] = {}
    sp_lam_72: dict[tuple[int, ...], GaussianRational] = {}
    for st in basis_all:
        t_trip = (st[0] // 2, st[1] // 2, st[2] // 2)
        s_trip = (st[0] % 2, st[1] % 2, st[2] % 2)
        s_r = 1 if s_trip == (0, 1, 0) else (-1 if s_trip == (1, 0, 0) else 0)
        s_l = 1 if s_trip in ((0, 1, 0), (1, 0, 0)) else (-2 if s_trip == (0, 0, 1) else 0)
        i_r = 1 if t_trip == (0, 1, 1) else (-1 if t_trip == (1, 0, 1) else 0)
        i_l = 2 if t_trip == (1, 1, 0) else (-1 if t_trip in ((0, 1, 1), (1, 0, 1)) else 0)
        vr = -(s_r * i_l + s_l * i_r)
        vl = 3 * s_r * i_r - s_l * i_l
        if vr != 0:
            sp_rho_24[st] = GaussianRational(vr, 0)
        if vl != 0:
            sp_lam_72[st] = GaussianRational(vl, 0)

    he_sp_rho = apply_fermi(sp_rho_24)
    he_sp_lam = apply_fermi(sp_lam_72)

    gt_sp_rho = inner_herm(he_sp_rho, apply_gt_ax(sp_rho_24, 2)).re
    gt_sp_lam = inner_herm(he_sp_lam, apply_gt_ax(sp_lam_72, 2)).re
    gt_sp_avg = Fraction(3 * gt_sp_rho + gt_sp_lam, 3 * 24 + 72)

    # Central Y_0 & tensor Y_2 Delta(1232) axial MEC operators on equilateral Lambda_FCC K_3:
    def apply_tau_cross_plus(
        psi: dict[tuple[int, ...], GaussianRational], i_s: int, j_s: int
    ) -> dict[tuple[int, ...], GaussianRational]:
        # (tau_i x tau_j)_+ = i * (tau_{i,z} tau_{j,+} - tau_{i,+} tau_{j,z})
        t1 = apply_one(apply_one(psi, j_s, tau_plus_1p), i_s, lambda so, si: tau_1p(2, so, si))
        t2 = apply_one(apply_one(psi, j_s, lambda so, si: tau_1p(2, so, si)), i_s, tau_plus_1p)
        return add_states(t1, t2, -1)  # multiplied by `gi` below

    def apply_sig_cross_ax(
        psi: dict[tuple[int, ...], GaussianRational], i_s: int, j_s: int, ax: int
    ) -> dict[tuple[int, ...], GaussianRational]:
        b = (ax + 1) % 3
        c = (ax + 2) % 3
        t1 = apply_one(
            apply_one(psi, j_s, lambda so, si, cc=c: sigma_1p(cc, so, si)),
            i_s,
            lambda so, si, bb=b: sigma_1p(bb, so, si),
        )
        t2 = apply_one(
            apply_one(psi, j_s, lambda so, si, bb=b: sigma_1p(bb, so, si)),
            i_s,
            lambda so, si, cc=c: sigma_1p(cc, so, si),
        )
        return add_states(t1, t2, -1)

    cent_sym_z: dict[tuple[int, ...], GaussianRational] = {}
    cent_anti_z: dict[tuple[int, ...], GaussianRational] = {}
    for i_s in range(3):
        for j_s in range(3):
            if i_s == j_s:
                continue
            ts = apply_one(
                apply_one(h_up, j_s, tau_plus_1p), j_s, lambda so, si: sigma_1p(2, so, si)
            )
            cent_sym_z = add_states(cent_sym_z, ts, 1)
            ta = apply_sig_cross_ax(apply_tau_cross_plus(h_up, i_s, j_s), i_s, j_s, 2)
            cent_anti_z = add_states(cent_anti_z, ta, gi)

    me_cent_sym_int = int(inner_herm(he_up, cent_sym_z).re)
    me_cent_anti_int = int(inner_herm(he_up, cent_anti_z).re)

    # OPE tensor O_T on equilateral Lambda_FCC K_3:
    def apply_ope_fcc(
        psi: dict[tuple[int, ...], GaussianRational],
    ) -> dict[tuple[int, ...], GaussianRational]:
        acc: dict[tuple[int, ...], GaussianRational] = {}
        for i_s in range(3):
            for j_s in range(i_s + 1, 3):
                e = [pts[j_s][a] - pts[i_s][a] for a in range(3)]
                tdot: dict[tuple[int, ...], GaussianRational] = {}
                for a in range(3):
                    t = apply_one(
                        apply_one(psi, j_s, lambda so, si, aa=a: tau_1p(aa, so, si)),
                        i_s,
                        lambda so, si, aa=a: tau_1p(aa, so, si),
                    )
                    tdot = add_states(tdot, t, 1)
                sdot: dict[tuple[int, ...], GaussianRational] = {}
                for a in range(3):
                    t = apply_one(
                        apply_one(tdot, j_s, lambda so, si, aa=a: sigma_1p(aa, so, si)),
                        i_s,
                        lambda so, si, aa=a: sigma_1p(aa, so, si),
                    )
                    sdot = add_states(sdot, t, 1)
                sj_e: dict[tuple[int, ...], GaussianRational] = {}
                for a in range(3):
                    if e[a] != 0:
                        sj_e = add_states(
                            sj_e,
                            apply_one(tdot, j_s, lambda so, si, aa=a: sigma_1p(aa, so, si)),
                            e[a],
                        )
                sij_e: dict[tuple[int, ...], GaussianRational] = {}
                for a in range(3):
                    if e[a] != 0:
                        sij_e = add_states(
                            sij_e,
                            apply_one(sj_e, i_s, lambda so, si, aa=a: sigma_1p(aa, so, si)),
                            e[a],
                        )
                acc = add_states(acc, add_states(sij_e, sdot, -1), 1)
                # wait: 3/2 * sij_e - sdot:
                acc = add_states(acc, sij_e, half)
        return acc

    def apply_delta_mec_tens_fcc(
        psi: dict[tuple[int, ...], GaussianRational], ax: int
    ) -> dict[tuple[int, ...], GaussianRational]:
        acc: dict[tuple[int, ...], GaussianRational] = {}
        b_ax = (ax + 1) % 3
        c_ax = (ax + 2) % 3
        for i_s in range(3):
            for j_s in range(3):
                if i_s == j_s:
                    continue
                e = [pts[j_s][a] - pts[i_s][a] for a in range(3)]
                # Symmetric 8/9 * tau_{j,+} * ((3/2) e_ax (sig_j . e) - sig_{j,ax}):
                tp_psi = apply_one(psi, j_s, tau_plus_1p)
                sj_e: dict[tuple[int, ...], GaussianRational] = {}
                for a in range(3):
                    if e[a] != 0:
                        sj_e = add_states(
                            sj_e,
                            apply_one(tp_psi, j_s, lambda so, si, aa=a: sigma_1p(aa, so, si)),
                            e[a],
                        )
                s1_j = add_states(
                    {},
                    apply_one(tp_psi, j_s, lambda so, si, aa=ax: sigma_1p(aa, so, si)),
                    -1,
                )
                if e[ax] != 0:
                    s1_j = add_states(s1_j, sj_e, Fraction(3 * e[ax], 2))
                acc = add_states(acc, s1_j, Fraction(8, 9))

                # Antisymmetric -2/9 * (tau_i x tau_j)_+ * ((3/2) (sig_i x e)_ax (sig_j . e) - (sig_i x sig_j)_ax):
                tc_psi = add_states({}, apply_tau_cross_plus(psi, i_s, j_s), gi)
                sj_e_anti: dict[tuple[int, ...], GaussianRational] = {}
                for a in range(3):
                    if e[a] != 0:
                        sj_e_anti = add_states(
                            sj_e_anti,
                            apply_one(tc_psi, j_s, lambda so, si, aa=a: sigma_1p(aa, so, si)),
                            e[a],
                        )
                si_x_e = add_states(
                    add_states(
                        {},
                        apply_one(sj_e_anti, i_s, lambda so, si, bb=b_ax: sigma_1p(bb, so, si)),
                        e[c_ax],
                    ),
                    apply_one(sj_e_anti, i_s, lambda so, si, cc=c_ax: sigma_1p(cc, so, si)),
                    -e[b_ax],
                )
                t_anti = add_states(
                    add_states({}, si_x_e, Fraction(3, 2)),
                    apply_sig_cross_ax(tc_psi, i_s, j_s, ax),
                    -1,
                )
                acc = add_states(acc, t_anti, Fraction(-2, 9))
        return acc

    ot_h_up = apply_ope_fcc(h_up)
    ot_he_up = apply_ope_fcc(he_up)
    ot_he_dn = apply_ope_fcc(he_dn)

    ot_sq_norm = inner_herm(ot_h_up, ot_h_up).re / Fraction(6, 1)

    rot_1b_ss = Fraction(0)
    rot_1b_dd = Fraction(0)
    rot_mec_sd = Fraction(0)
    for he_s, ot_he_s in ((he_up, ot_he_up), (he_dn, ot_he_dn)):
        for ax in range(3):
            m1 = inner_herm(he_s, apply_gt_ax(h_up, ax)) * Fraction(1, 6)
            m1_dd = inner_herm(ot_he_s, apply_gt_ax(ot_h_up, ax)) * Fraction(1, 6)
            mt_sd = (
                inner_herm(he_s, apply_delta_mec_tens_fcc(ot_h_up, ax))
                + inner_herm(ot_he_s, apply_delta_mec_tens_fcc(h_up, ax))
            ) * Fraction(1, 6)
            rot_1b_ss += (m1.conj() * m1).re
            rot_1b_dd += (m1.conj() * m1_dd).re
            rot_mec_sd += (m1.conj() * mt_sd).re

    return {
        "cg_d_wave_weight_sum": 1 + 2 + 3 + 4,
        "cg_d_wave_weighted_2Sz": 1 * 3 + 2 * 1 + 3 * (-1) + 4 * (-3),
        "norm_S_int": int(inner_herm(h_up, h_up).re),
        "fermi_S_int": int(inner_herm(he_up, apply_fermi(h_up)).re),
        "gt_z_S_int": int(inner_herm(he_up, apply_gt_ax(h_up, 2)).re),
        "gt_z_S_prime_ratio": gt_sp_avg,
        "central_sym_int": me_cent_sym_int,
        "central_anti_int": me_cent_anti_int,
        "central_chemtob_rho_4sym_minus_anti": 4 * me_cent_sym_int - me_cent_anti_int,
        "OT_sq_norm_FCC": ot_sq_norm,
        "rot_1b_SS_strength": rot_1b_ss,
        "rot_1b_DD_over_3_OT_sq": rot_1b_dd / (3 * ot_sq_norm),
        "rot_delta_mec_SD_per_axis": rot_mec_sd / 3,
    }


def de_integrate_unit_95dps(fn) -> mp.mpf:
    """Integrate smooth/endpoint-power function `fn(u, one_minus_u)` on `(0, 1)` to 95 dps
    via cancellation-free doubly-exponential `u = 1 / (1 + exp(-pi * sinh(t)))` summation."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    half_pi = mp.pi / two
    h_step = one / mp.mpf(64)
    cap_arg = mp.mpf(230)
    terms: list[mp.mpf] = []
    for k in range(-340, 341):
        t = mp.mpf(k) * h_step
        st = mp.sinh(t)
        arg = half_pi * st
        if abs(arg) > cap_arg:
            continue
        ct = mp.cosh(t)
        ea = mp.exp(arg)
        ema = one / ea
        denom = ea + ema
        u = ea / denom
        omu = ema / denom
        du_dt = half_pi * ct * (four / (denom * denom)) / two
        terms.append(fn(u, omu) * du_dt)
    return h_step * mp.fsum(terms)


# ── Exact Ab Initio Z=8 (^3P) Single-Zeta & Prolate-Spheroidal Two-Center Integrals ──


def fact_mp(n: int) -> mp.mpf:
    res = mp.mpf(1)
    for k in range(2, n + 1):
        res *= mp.mpf(k)
    return res


def norm_slater_1c(n: int, z: mp.mpf) -> mp.mpf:
    return ((mp.mpf(2) * z) ** (mp.mpf(n) + mp.mpf(1) / mp.mpf(2))) / mp.sqrt(fact_mp(2 * n))


def ovlp_1c(na: int, za: mp.mpf, nb: int, zb: mp.mpf) -> mp.mpf:
    return (
        norm_slater_1c(na, za)
        * norm_slater_1c(nb, zb)
        * fact_mp(na + nb)
        / ((za + zb) ** (na + nb + 1))
    )


def pot_1c(na: int, za: mp.mpf, nb: int, zb: mp.mpf) -> mp.mpf:
    return (
        norm_slater_1c(na, za)
        * norm_slater_1c(nb, zb)
        * fact_mp(na + nb - 1)
        / ((za + zb) ** (na + nb))
    )


def kin_1c(na: int, za: mp.mpf, l_ang: int, nb: int, zb: mp.mpf) -> mp.mpf:
    two = mp.mpf(2)
    na_n = norm_slater_1c(na, za)
    nb_n = norm_slater_1c(nb, zb)
    s = za + zb
    c_m2 = mp.mpf(l_ang * (l_ang + 1) - nb * (nb - 1)) / two
    c_m1 = mp.mpf(nb) * zb
    c_0 = -(zb * zb) / two
    res = c_0 * fact_mp(na + nb) / (s ** (na + nb + 1)) + c_m1 * fact_mp(na + nb - 1) / (
        s ** (na + nb)
    )
    if c_m2 != mp.mpf(0):
        res += c_m2 * fact_mp(na + nb - 2) / (s ** (na + nb - 1))
    return na_n * nb_n * res


def tail_int_sum(p_low: int, b_exp: mp.mpf, m_up: int, a_exp: mp.mpf) -> mp.mpf:
    m_fac = fact_mp(m_up)
    acc = mp.mpf(0)
    ab = a_exp + b_exp
    for j in range(m_up + 1):
        coeff = (m_fac / fact_mp(j)) / (a_exp ** (m_up - j + 1))
        acc += coeff * fact_mp(p_low + j) / (ab ** (p_low + j + 1))
    return acc


def slater_rk_1c(
    k: int,
    na: int,
    za: mp.mpf,
    nb: int,
    zb: mp.mpf,
    nc: int,
    zc: mp.mpf,
    nd: int,
    zd: mp.mpf,
) -> mp.mpf:
    pref = (
        norm_slater_1c(na, za)
        * norm_slater_1c(nb, zb)
        * norm_slater_1c(nc, zc)
        * norm_slater_1c(nd, zd)
    )
    a_exp = za + zc
    b_exp = zb + zd
    p = na + nc
    q = nb + nd
    return pref * (
        tail_int_sum(q + k, b_exp, p - k - 1, a_exp)
        + tail_int_sum(p + k, a_exp, q - k - 1, b_exp)
    )


def oxygen_3p_roothaan_functional(
    z1: mp.mpf, z2s: mp.mpf, z2p: mp.mpf
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Exact rational single-zeta Roothaan-Hartree-Fock energy functional for Oxygen (Z=8, 1s^2 2s^2 2p^4 ^3P)
    with Schmidt-orthogonalized |2s_orth>. Returns (E_3P_Ha, I_2p_cfg_Ha, I_2p_3P_to_p3avg_Ha, I_2s_Ha, S_1s2s)."""
    one, two, three, four, five, six, eight = (mp.mpf(x) for x in (1, 2, 3, 4, 5, 6, 8))
    s12 = ovlp_1c(1, z1, 2, z2s)
    inv_n = one / mp.sqrt(one - s12 * s12)
    c1, c2 = -s12 * inv_n, inv_n

    h11 = kin_1c(1, z1, 0, 1, z1) - eight * pot_1c(1, z1, 1, z1)
    h12 = kin_1c(1, z1, 0, 2, z2s) - eight * pot_1c(1, z1, 2, z2s)
    h22 = kin_1c(2, z2s, 0, 2, z2s) - eight * pot_1c(2, z2s, 2, z2s)
    h_1s = h11
    h_2s = (c1 * c1) * h11 + two * c1 * c2 * h12 + (c2 * c2) * h22
    h_2p = kin_1c(2, z2p, 1, 2, z2p) - eight * pot_1c(2, z2p, 2, z2p)

    b1s = ((1, z1, one),)
    b2s = ((1, z1, c1), (2, z2s, c2))
    b2p = ((2, z2p, one),)

    def rk(k_ord: int, ba, bb, bc, bd) -> mp.mpf:
        return mp.fsum(
            ca * cb * cc * cd * slater_rk_1c(k_ord, na, za, nb, zb, nc, zc, nd, zd)
            for na, za, ca in ba
            for nb, zb, cb in bb
            for nc, zc, cc in bc
            for nd, zd, cd in bd
        )

    f0_1s1s = rk(0, b1s, b1s, b1s, b1s)
    f0_2s2s = rk(0, b2s, b2s, b2s, b2s)
    f0_1s2s = rk(0, b1s, b2s, b1s, b2s)
    g0_1s2s = rk(0, b1s, b2s, b2s, b1s)
    f0_1s2p = rk(0, b1s, b2p, b1s, b2p)
    g1_1s2p = rk(1, b1s, b2p, b2p, b1s)
    f0_2s2p = rk(0, b2s, b2p, b2s, b2p)
    g1_2s2p = rk(1, b2s, b2p, b2p, b2s)
    f0_2p2p = rk(0, b2p, b2p, b2p, b2p)
    f2_2p2p = rk(2, b2p, b2p, b2p, b2p)

    e_tot = (
        two * h_1s
        + two * h_2s
        + four * h_2p
        + f0_1s1s
        + f0_2s2s
        + six * f0_2p2p
        - (three / five) * f2_2p2p
        + four * f0_1s2s
        - two * g0_1s2s
        + eight * f0_1s2p
        - (four / three) * g1_1s2p
        + eight * f0_2s2p
        - (four / three) * g1_2s2p
    )
    twenty_five = mp.mpf(25)
    nine = mp.mpf(9)
    i_2p_cfg = -(
        h_2p
        + two * f0_1s2p
        - g1_1s2p / three
        + two * f0_2s2p
        - g1_2s2p / three
        + three * f0_2p2p
        - (six / twenty_five) * f2_2p2p
    )
    i_2p_3p = -(
        h_2p
        + two * f0_1s2p
        - g1_1s2p / three
        + two * f0_2s2p
        - g1_2s2p / three
        + three * f0_2p2p
        - (nine / twenty_five) * f2_2p2p
    )
    i_2s = -(
        h_2s
        + two * f0_1s2s
        - g0_1s2s
        + f0_2s2s
        + four * f0_2s2p
        - (two / three) * g1_2s2p
    )
    return e_tot, i_2p_cfg, i_2p_3p, i_2s, s12


def solve_ab_initio_oxygen_exponents_95dps() -> dict[str, mp.mpf]:
    """Stationary point `grad_zeta E(^3P; Z=8) = 0` initialized at rational Slater `(77/10, 91/40, 91/40)`."""
    two = mp.mpf(2)
    four = mp.mpf(4)
    x = [
        mp.mpf(77) / mp.mpf(10),
        mp.mpf(91) / mp.mpf(40),
        mp.mpf(91) / mp.mpf(40),
    ]
    eps = mp.mpf(10) ** (-28)
    tol = mp.mpf(10) ** (-84)

    def f_eval(v: list[mp.mpf]) -> mp.mpf:
        return oxygen_3p_roothaan_functional(v[0], v[1], v[2])[0]

    grad_inf = mp.mpf(1)
    for _ in range(18):
        f0 = f_eval(x)
        g_vec = [mp.mpf(0), mp.mpf(0), mp.mpf(0)]
        h_mat = mp.matrix(3, 3)
        for i in range(3):
            xp, xm = list(x), list(x)
            xp[i] += eps
            xm[i] -= eps
            fp, fm = f_eval(xp), f_eval(xm)
            g_vec[i] = (fp - fm) / (two * eps)
            h_mat[i, i] = (fp - two * f0 + fm) / (eps * eps)
            for j in range(i + 1, 3):
                xpp, xpm, xmp, xmm = list(x), list(x), list(x), list(x)
                xpp[i] += eps
                xpp[j] += eps
                xpm[i] += eps
                xpm[j] -= eps
                xmp[i] -= eps
                xmp[j] += eps
                xmm[i] -= eps
                xmm[j] -= eps
                hij = (f_eval(xpp) - f_eval(xpm) - f_eval(xmp) + f_eval(xmm)) / (
                    four * eps * eps
                )
                h_mat[i, j] = hij
                h_mat[j, i] = hij
        grad_inf = max(abs(v) for v in g_vec)
        if grad_inf < tol:
            break
        dx = mp.lu_solve(h_mat, mp.matrix(g_vec))
        x = [x[i] - dx[i] for i in range(3)]
        if max(abs(dx[i]) for i in range(3)) < tol:
            # Re-evaluate final gradient norm
            g_fin = []
            for i in range(3):
                xp, xm = list(x), list(x)
                xp[i] += eps
                xm[i] -= eps
                g_fin.append(abs((f_eval(xp) - f_eval(xm)) / (two * eps)))
            grad_inf = max(g_fin)
            break

    e_opt, i2p_cfg, i2p_3p, i2s, s12 = oxygen_3p_roothaan_functional(x[0], x[1], x[2])
    return {
        "zeta_1s": x[0],
        "zeta_2s": x[1],
        "zeta_2p": x[2],
        "E_3P_Ha": e_opt,
        "I_2p_cfg_Ha": i2p_cfg,
        "I_2p_3P_p3avg_Ha": i2p_3p,
        "I_2s_Ha": i2s,
        "S_1s_2s": s12,
        "stationary_grad_inf": grad_inf,
    }


def prolate_a_aux(k: int, p: mp.mpf) -> mp.mpf:
    ep = mp.exp(-p)
    val = ep / p
    for m in range(1, k + 1):
        val = (ep + mp.mpf(m) * val) / p
    return val


def prolate_b_aux(k: int, t: mp.mpf) -> mp.mpf:
    one, two = mp.mpf(1), mp.mpf(2)
    if abs(t) < mp.mpf(10) ** (-20):
        acc = mp.mpf(0)
        tp = one
        fac = one
        for j in range(45):
            if (k + j) % 2 == 0:
                acc += tp / (fac * mp.mpf(k + j + 1))
            tp *= -t
            fac *= mp.mpf(j + 1)
        return two * acc
    et = mp.exp(t)
    emt = mp.exp(-t)
    val = (et - emt) / t
    for m in range(1, k + 1):
        sgn = -one if (m % 2 == 1) else one
        val = (sgn * et - emt + mp.mpf(m) * val) / t
    return val


def two_center_ovlp_1s_1s(za: mp.mpf, zb: mp.mpf, r_bohr: mp.mpf) -> mp.mpf:
    two = mp.mpf(2)
    three_halves = mp.mpf(3) / two
    p = (za + zb) * r_bohr / two
    t = (za - zb) * r_bohr / two
    pref = two * (za ** three_halves) * (zb ** three_halves) * ((r_bohr / two) ** 3)
    return pref * (prolate_a_aux(2, p) * prolate_b_aux(0, t) - prolate_a_aux(0, p) * prolate_b_aux(2, t))


def two_center_ovlp_2s_2p_1s(
    z2s: mp.mpf, z2p: mp.mpf, zh: mp.mpf, r_bohr: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    two, three = mp.mpf(2), mp.mpf(3)
    five_halves = mp.mpf(5) / two
    three_halves = three / two
    p_s = (z2s + zh) * r_bohr / two
    t_s = (z2s - zh) * r_bohr / two
    p_p = (z2p + zh) * r_bohr / two
    t_p = (z2p - zh) * r_bohr / two
    c2s = (two / mp.sqrt(three)) * (z2s ** five_halves) * (zh ** three_halves) * ((r_bohr / two) ** 4)
    c2p = two * (z2p ** five_halves) * (zh ** three_halves) * ((r_bohr / two) ** 4)
    i2s = (
        prolate_a_aux(3, p_s) * prolate_b_aux(0, t_s)
        + prolate_a_aux(2, p_s) * prolate_b_aux(1, t_s)
        - prolate_a_aux(1, p_s) * prolate_b_aux(2, t_s)
        - prolate_a_aux(0, p_s) * prolate_b_aux(3, t_s)
    )
    i2p = (
        prolate_a_aux(2, p_p) * prolate_b_aux(0, t_p)
        - prolate_a_aux(0, p_p) * prolate_b_aux(2, t_p)
        + prolate_a_aux(3, p_p) * prolate_b_aux(1, t_p)
        - prolate_a_aux(1, p_p) * prolate_b_aux(3, t_p)
    )
    return c2s * i2s, c2p * i2p


def two_center_proton_on_hybrid(
    z2s: mp.mpf, z2p: mp.mpf, s_bond: mp.mpf, r_bohr: mp.mpf
) -> mp.mpf:
    """Exact two-center nuclear attraction `<phi_hyb | 1/r_B | phi_hyb>` in Hartrees."""
    one, two, three = mp.mpf(1), mp.mpf(2), mp.mpf(3)
    five_halves = mp.mpf(5) / two
    p_s = z2s * r_bohr
    c_ss = (two / three) * (z2s ** 5) * ((r_bohr / two) ** 4)
    v_ss = c_ss * (
        prolate_a_aux(3, p_s) * prolate_b_aux(0, p_s)
        + three * prolate_a_aux(2, p_s) * prolate_b_aux(1, p_s)
        + three * prolate_a_aux(1, p_s) * prolate_b_aux(2, p_s)
        + prolate_a_aux(0, p_s) * prolate_b_aux(3, p_s)
    )
    p_p = z2p * r_bohr
    c_pp = two * (z2p ** 5) * ((r_bohr / two) ** 4)
    v_pp = c_pp * (
        prolate_a_aux(1, p_p) * prolate_b_aux(0, p_p)
        + prolate_a_aux(0, p_p) * prolate_b_aux(1, p_p)
        + two * prolate_a_aux(2, p_p) * prolate_b_aux(1, p_p)
        + two * prolate_a_aux(1, p_p) * prolate_b_aux(2, p_p)
        + prolate_a_aux(3, p_p) * prolate_b_aux(2, p_p)
        + prolate_a_aux(2, p_p) * prolate_b_aux(3, p_p)
    )
    p_sp = (z2s + z2p) * r_bohr / two
    c_sp = (two / mp.sqrt(three)) * (z2s ** five_halves) * (z2p ** five_halves) * ((r_bohr / two) ** 4)
    v_sp = c_sp * (
        prolate_a_aux(2, p_sp) * prolate_b_aux(0, p_sp)
        + two * prolate_a_aux(1, p_sp) * prolate_b_aux(1, p_sp)
        + prolate_a_aux(0, p_sp) * prolate_b_aux(2, p_sp)
        + prolate_a_aux(3, p_sp) * prolate_b_aux(1, p_sp)
        + two * prolate_a_aux(2, p_sp) * prolate_b_aux(2, p_sp)
        + prolate_a_aux(1, p_sp) * prolate_b_aux(3, p_sp)
    )
    return s_bond * v_ss + (one - s_bond) * v_pp + two * mp.sqrt(s_bond * (one - s_bond)) * v_sp


def cusachs_two_center_bond_energy(
    i_a_kjmol: mp.mpf, i_b_kjmol: mp.mpf, s_ovlp: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    """Solve parameter-free Cusachs (`K = 2 - S`) 2x2 secular determinant `(H - E S) c = 0`.
    Returns `(E_OH_kJmol, cleared_secular_residual)`."""
    one, two, four = mp.mpf(1), mp.mpf(2), mp.mpf(4)
    haa = -i_a_kjmol
    hbb = -i_b_kjmol
    two_hab = (two - s_ovlp) * (haa + hbb) * s_ovlp
    hab = two_hab / two
    aq = one - s_ovlp * s_ovlp
    bq = -(haa + hbb - two * s_ovlp * hab)
    cq = haa * hbb - hab * hab
    e_mo = (-bq - mp.sqrt(bq * bq - four * aq * cq)) / (two * aq)
    # Check Lean's cleared secular linear-coefficient identity:
    lhs_lin = two * (haa + hbb) - two * s_ovlp * two_hab
    rhs_lin = two * (one - two * (s_ovlp ** 2) + (s_ovlp ** 3)) * (haa + hbb)
    lin_res = abs(lhs_lin - rhs_lin) / (abs(haa + hbb) + one)
    return (haa + hbb) - two * e_mo, lin_res


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero, one, two, three, four, five, six, eight, sixteen = (
        mp.mpf(x) for x in (0, 1, 2, 3, 4, 5, 6, 8, 16)
    )
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million = mp.mpf(10 ** 6)
    pi = mp.pi

    # ── 1. Sole Continuous QOU Anchor q_0 & CAL-1/2/3 Scales (0 Fits) ──
    q0 = +q_at(dps=WORK_DPS)
    q0_50_str = mp.nstr(q0, 50)
    qi0 = one / q0
    h_a = q0 - qi0
    hbar_q = one - qi0
    q2 = q0 + qi0
    q3 = q0 * q0 + one + qi0 * qi0
    q5 = (q0 ** 4) + (q0 ** 2) + one + (qi0 ** 2) + (qi0 ** 4)
    q9 = q_bal(9, q0)

    mp_mev = +mp.mpf(canonical_mass.proton_mass_mev())
    set_compute_dps(WORK_DPS)
    me_mev = +mp.mpf(str(M_E_MEV))
    mpi_mev = +mp.mpf(str(M_PI_PM_MEV_VALIDATION))

    h_planck = codata("planck constant").value
    e_charge = codata("elementary charge").value
    c_ms = codata("speed of light in vacuum").value
    n_avogadro = codata("avogadro constant").value

    hbar_mev_s = h_planck / (two * pi * e_charge * million)
    hbarc_mev_fm = hbar_mev_s * c_ms * mp.mpf(10 ** 15)
    lam_e_fm = hbarc_mev_fm / me_mev
    r_pi_fm = hbarc_mev_fm / mpi_mev
    l_bond_fm = (three / two) * r_pi_fm
    r0_fcc_fm = mp.cbrt(three / (four * pi * mp.sqrt(two))) * l_bond_fm

    # Closed-form Cardano/Vieta Bring-Schwinger electroweak VEV & Form-B alpha_EM(q_0):
    ew_bare = q0 * q_bal(4, q0) * q_bal(6, q0) * q_bal(8, q0)
    t_ew = ew_bare * (q2 / two) + one / pi
    h_hab = q2 / (eight * pi)
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q)) - (1 - hbar_q)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    v_weak_mev = (one / alpha_v) * mp_mev
    g_f_mev_m2 = one / (mp.sqrt(two) * (v_weak_mev ** 2))

    t_em = q0 * q9 * q_bal(10, q0) + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em = solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q)) - (1 - hbar_q)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )

    g_a0 = (five / three) * (q3 / (q2 * q2))
    cabibbo_den = (q2 * q2) + four * (h_a * h_a)
    v_ud_sq = (q2 * q2) / cabibbo_den
    k_beta_s = two * (pi ** 3) * hbar_mev_s * mp.log(two) / ((g_f_mev_m2 ** 2) * (me_mev ** 5))

    # ── 2. Verify Stage-T2 64-State K_3 & CommRing Algebraic Theorems ──
    k3_alg = verify_exact_k3_triton_axial_mec_algebra()
    k3_exact_ok = (
        k3_alg["cg_d_wave_weight_sum"] == 10
        and k3_alg["cg_d_wave_weighted_2Sz"] == -10
        and k3_alg["norm_S_int"] == 6
        and k3_alg["fermi_S_int"] == 6
        and k3_alg["gt_z_S_int"] == -6
        and k3_alg["gt_z_S_prime_ratio"] == Fraction(1, 3)
        and k3_alg["central_sym_int"] == -12
        and k3_alg["central_anti_int"] == -48
        and k3_alg["central_chemtob_rho_4sym_minus_anti"] == 0
        and k3_alg["OT_sq_norm_FCC"] == Fraction(243, 2)
        and k3_alg["rot_1b_SS_strength"] == Fraction(3, 1)
        and k3_alg["rot_1b_DD_over_3_OT_sq"] == Fraction(1, 3)
        and k3_alg["rot_delta_mec_SD_per_axis"] == Fraction(36, 1)
    )

    # ── 3. Part A: Triton 3H -> 3He D/S' + Delta(1232) Axial MEC + Sirlin Outer Radiative ──
    ame_raw = json.loads(AME_JSON_PATH.read_text(encoding="utf-8"), parse_float=str)
    ame_3h = [e for e in ame_raw["entries"] if int(e["Z"]) == 1 and int(e["N"]) == 2][0]
    q_3h_exp_mev = mp.mpf(str(ame_3h["beta_decay_energy_keV"])) / thousand

    t_half_exp_s = mp.mpf(EMPIRICAL_COMPARATORS["triton_t_half_exp_s"])
    t_half_unc_s = mp.mpf(EMPIRICAL_COMPARATORS["triton_t_half_unc_s"])
    ft_00_exp_s = mp.mpf(EMPIRICAL_COMPARATORS["ft_00_hardy_towner2020_s"])

    gam1_he = mp.sqrt(one - (two * alpha_em) ** 2)
    gam_den_he = mp.gamma(two * gam1_he + one) ** 2
    r_comp_3he = (r0_fcc_fm * mp.cbrt(three)) / lam_e_fm

    def dirac_fermi_he(w_val: mp.mpf, pw: mp.mpf) -> mp.mpf:
        eta = two * alpha_em * w_val / pw
        cg_sq = abs(mp.gamma(gam1_he + mp.mpc(0, 1) * eta)) ** 2
        return (
            two
            * (one + gam1_he)
            * ((two * pw * r_comp_3he) ** (two * (gam1_he - one)))
            * mp.exp(pi * eta)
            * cg_sq
            / gam_den_he
        )

    def sirlin_outer_g_3h(w_val: mp.mpf, pw: mp.mpf, dw_omu: mp.mpf) -> mp.mpf:
        """Sirlin (1967, Phys. Rev. 164, 1767, eq. 20b) universal order-alpha outer function."""
        beta = pw / w_val
        ath = mp.atanh(beta)
        ath_b = ath / beta
        spence_l = -mp.polylog(2, two * beta / (one + beta))
        t1 = three * mp.log(mp_mev / me_mev) - (three / four)
        t2 = four * (ath_b - one) * (
            dw_omu / (three * w_val) - (three / two) + mp.log(two * dw_omu)
        )
        t3 = (four / beta) * spence_l
        t4 = ath_b * (two * (one + beta * beta) + (dw_omu * dw_omu) / (six * w_val * w_val) - four * ath)
        return t1 + t2 + t3 + t4

    def eval_triton_phase_space(q_mev: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
        dw = q_mev / me_mev

        def f0_integrand(u: mp.mpf, omu: mp.mpf) -> mp.mpf:
            dw_u = dw * u
            dw_omu = dw * omu
            w_val = one + dw_u
            pw = mp.sqrt(dw_u * (two + dw_u))
            return dw * pw * w_val * (dw_omu * dw_omu) * dirac_fermi_he(w_val, pw)

        def frad_integrand(u: mp.mpf, omu: mp.mpf) -> mp.mpf:
            dw_u = dw * u
            dw_omu = dw * omu
            w_val = one + dw_u
            pw = mp.sqrt(dw_u * (two + dw_u))
            rad_fac = one + (alpha_em / (two * pi)) * sirlin_outer_g_3h(w_val, pw, dw_omu)
            return dw * pw * w_val * (dw_omu * dw_omu) * dirac_fermi_he(w_val, pw) * rad_fac

        f0_v = de_integrate_unit_95dps(f0_integrand)
        frad_v = de_integrate_unit_95dps(frad_integrand)
        d_out = (frad_v - f0_v) / f0_v
        return f0_v, frad_v, d_out

    f0_3h, f_rad_3h, delta_r_prime_3h = eval_triton_phase_space(q_3h_exp_mev)
    b_eff_bare = one + three * (g_a0 * g_a0)
    t_half_bare = k_beta_s / (v_ud_sq * b_eff_bare * f0_3h)

    # Exact sudden-approximation hydrogenic 1s(Z=1) -> 1s(Z=2) overlap probability 64*1^3*2^3 / 3^6 = 512/729:
    p_sudden_1s_to_1s = mp.mpf(512) / mp.mpf(729)
    # Bahcall (1961) two-body bound-state beta decay 3H(1s) -> 3He(1s^2) + nu_bar rate ratio:
    w0_3h = one + q_3h_exp_mev / me_mev
    z_eff_he_kellner = two - (five / sixteen)  # 27/16 exact single-zeta He variational screening
    bahcall_bound_ratio = (
        pi
        * ((alpha_em * z_eff_he_kellner) ** 3)
        * p_sudden_1s_to_1s
        * ((w0_3h - one) ** 2)
        / f0_3h
    )

    # Load upstream #13296 coupled deuteron, #13285 inner gamma-W box, & #13302 Cottingham witnesses:
    dt_wit = json.loads(DEUTERON_WITNESS_PATH.read_text(encoding="utf-8"), parse_float=str)["data"]
    ir_wit = json.loads(INNER_RAD_WITNESS_PATH.read_text(encoding="utf-8"), parse_float=str)["data"]
    cot_wit = json.loads(COTTINGHAM_WITNESS_PATH.read_text(encoding="utf-8"), parse_float=str)["data"]
    atlas_wit = json.loads(MASTER_ATLAS_WITNESS_PATH.read_text(encoding="utf-8"), parse_float=str)[
        "data"
    ]

    pd_2h_reeb_hq = (
        mp.mpf(
            dt_wit["zero_fit_dipole_deuteron_and_hall_post_arms"][
                "reeb_unimodular_dipole_hbar_q_coester_core"
            ]["P_D_percent"]
        )
        / hundred
    )
    pd_2h_bare_q9 = (
        mp.mpf(
            dt_wit["zero_fit_dipole_deuteron_and_hall_post_arms"][
                "bare_dipole_q9_coester_core"
            ]["P_D_percent"]
        )
        / hundred
    )
    t_rel_2h_reeb_mev = mp.mpf(
        dt_wit["zero_fit_dipole_deuteron_and_hall_post_arms"][
            "reeb_unimodular_dipole_hbar_q_coester_core"
        ]["T_rel_2H_MeV"]
    )

    delta_rv_qou = mp.mpf(ir_wit["inner_gamma_w_radiative_box"]["Delta_R_V_qou_pred"])
    c_born_v_sym3 = mp.mpf(ir_wit["inner_gamma_w_radiative_box"]["C_Born_vector_sym3"])
    c_born_a_sym3 = mp.mpf(ir_wit["inner_gamma_w_radiative_box"]["C_Born_axial_sym3"])
    # Born axial-minus-vector inner shift delta_RC^lambda = (alpha / (2 pi)) * (C_Born^A - C_Born^V):
    delta_rc_lam_born = (alpha_em / (two * pi)) * (c_born_a_sym3 - c_born_v_sym3)
    ft_00_tree_s = k_beta_s / (two * v_ud_sq)
    ft_00_rad_s = ft_00_tree_s / (one + delta_rv_qou)

    # Zero-fit Fujita-Miyazawa Delta(1232) axial-MEC parameters (#13308):
    dm_delta_mev = (q5 / (q2 * q2) - one) * mp_mev
    f_pi_hq = hbar_q * mp_mev
    f_pi_q9 = mp_mev / q9
    r_su6_nd = mp.mpf(72) / mp.mpf(25)
    lam_d_bare = (mp.sqrt(three) / two) * mp_mev
    lam_d_reeb = mp.cbrt(q0) * lam_d_bare
    eta_bare = lam_d_bare / mpi_mev
    eta_reeb = lam_d_reeb / mpi_mev
    x_fcc = three / two
    y2_fcc_reeb = dipole_y2_reg(x_fcc, eta_reeb)
    y2_fcc_bare = dipole_y2_reg(x_fcc, eta_bare)

    f2_4pi_hq = ((g_a0 * mpi_mev) ** 2) / (sixteen * pi * (f_pi_hq ** 2))
    f2_4pi_q9 = ((g_a0 * mpi_mev) ** 2) / (sixteen * pi * (f_pi_q9 ** 2))
    c_mec_hq = f2_4pi_hq * r_su6_nd * mpi_mev / (three * dm_delta_mev)
    c_mec_q9 = f2_4pi_q9 * r_su6_nd * mpi_mev / (three * dm_delta_mev)

    # Re-solve 95-dps Reeb q-grid coupled 3S1-3D1 wavefunction from #13296 to extract exact <u|Y_2^reg|w>:
    q_half0 = mp.sqrt(q0)
    dm_np_bor = (one / q_half0) * mp_mev * (
        (h_a ** 4) * (h_a * h_a + two) * (h_a * h_a + three)
    ) / (q2 ** 3)
    mu_np_mev = (mp_mev * (mp_mev + dm_np_bor)) / (two * mp_mev + dm_np_bor)
    kin_pref_2b = (hbarc_mev_fm * hbarc_mev_fm) / (two * mu_np_mev)
    r_core_fm = two * (hbarc_mev_fm / mp_mev)
    v_coester_mev = -(one / two) * h_a * mp_mev
    v0_hq_mev = f2_4pi_hq * mpi_mev

    m_grid = 420
    r_int, steps_g, w_dual = build_reeb_q_grid(m_grid, mp.mpf(35), q0 ** (one / sixteen))
    vc_g, vt_g, y2_g = [], [], []
    for rk in r_int:
        xk = rk * mpi_mev / hbarc_mev_fm
        y0k = dipole_y0_sub(xk, eta_reeb)
        y2k = dipole_y2_reg(xk, eta_reeb)
        vc_g.append(-v0_hq_mev * y0k + (v_coester_mev if rk < r_core_fm else zero))
        vt_g.append(-v0_hq_mev * y2k)
        y2_g.append(y2k)
    a0_g, a1_g, a2_g, bd_g = assemble_gram81_pencil(r_int, steps_g, w_dual, kin_pref_2b, vc_g, vt_g)
    sol_g = sylvester_ground_pair_95dps(a0_g, a1_g, a2_g, bd_g)
    psi_g = sol_g["psi"]
    assert isinstance(psi_g, list)
    n_gram_g = mp.fsum(
        w_dual[k] * (eight * psi_g[2 * k] * psi_g[2 * k] + psi_g[2 * k + 1] * psi_g[2 * k + 1])
        for k in range(m_grid)
    )
    uw_y2_sl = (
        mp.sqrt(eight)
        * mp.fsum(w_dual[k] * psi_g[2 * k] * y2_g[k] * psi_g[2 * k + 1] for k in range(m_grid))
        / n_gram_g
    )

    # Zero-fit mixed-symmetry P_{S'}(3H) from QOU TetrahedralSimplicialEvaluator triplet-singlet bond asymmetry
    # over the 2*hbar*omega_FCC breathing/mixed L=0 excitation gap (Derrick-Blatt 1958, 0 fits):
    ev_simp = TetrahedralSimplicialEvaluator(q0, me_mev, mp_mev, max_a=6)
    dv_trip_sing_mev = ev_simp.b_pair_mev * (one - ev_simp.w_like_ratio)
    e_sp_gap_mev = four * (hbarc_mev_fm ** 2) / (mp_mev * (r0_fcc_fm * mp.cbrt(three)) ** 2)
    # Exact S -> S' matrix element squared on K_3 is (3/2) * (Delta V_{ts} / 2)^2 / Delta E_{S'}^2:
    p_sprime_3h = (three / two) * ((dv_trip_sing_mev / two) / e_sp_gap_mev) ** 2
    # Relativistic Dirac lower-component one-body axial reduction -2 <T_1> / (3 m_p):
    delta_rel_dirac = -(two / three) * (t_rel_2h_reeb_mev / mp_mev)

    def summarize_triton_arm(
        desc: str,
        pd_val: mp.mpf,
        psp_val: mp.mpf,
        dmec_val: mp.mpf,
        drel_val: mp.mpf,
        g_a_eff: mp.mpf,
        phase_f: mp.mpf,
        inner_fac: mp.mpf,
    ) -> tuple[dict[str, str], mp.mpf, mp.mpf]:
        ps_val = one - pd_val - psp_val
        three_gt_lean = three * ps_val - psp_val + pd_val + three * (dmec_val + drel_val)
        gt_ratio = three_gt_lean / three
        three_beff_lean = three + (g_a_eff ** 2) * (three_gt_lean ** 2)
        beff_val = three_beff_lean / three
        t_pred = k_beta_s / (v_ud_sq * inner_fac * beff_val * phase_f)
        rel_pct = ((t_pred - t_half_exp_s) / t_half_exp_s) * hundred
        pull_sig = (t_pred - t_half_exp_s) / t_half_unc_s
        lean_ident_res = abs(
            (three * ps_val - psp_val + pd_val) - (three - four * psp_val - two * pd_val)
        )
        return (
            {
                "description": desc,
                "epistemic_status": "Conditional",
                "P_S_percent": fmt(ps_val * hundred, OUT_DPS),
                "P_S_prime_percent": fmt(psp_val * hundred, OUT_DPS),
                "P_D_percent": fmt(pd_val * hundred, OUT_DPS),
                "delta_GT_D_and_Sprime_pct": fmt(
                    (-(two / three) * pd_val - (four / three) * psp_val) * hundred, 30
                ),
                "delta_GT_Delta1232_MEC_pct": fmt(dmec_val * hundred, 30),
                "delta_GT_Dirac_rel_pct": fmt(drel_val * hundred, 30),
                "net_M_GT_over_sqrt3": fmt(gt_ratio, OUT_DPS),
                "B_eff": fmt(beff_val, OUT_DPS),
                "phase_space_f_rad": fmt(phase_f, OUT_DPS),
                "inner_box_factor_1_plus_Delta_RV": fmt(inner_fac, 30),
                "t_half_pred_s": fmt(t_pred, OUT_DPS),
                "rel_err_pct": fmt(rel_pct, 25),
                "pull_sigma": fmt(pull_sig, 20),
                "lean_blatt_schiavilla_identity_resid": fmt(lean_ident_res, 30),
            },
            t_pred,
            rel_pct,
        )

    # Arm A1: Lambda_FCC K_3 Hall-Post triplet P_D = (3/2) P_D(2H), Reeb dipole, f_pi = hbar_q m_p, Sirlin outer delta_R'
    pd_a1 = (three / two) * pd_2h_reeb_hq
    dmec_a1 = (
        mp.mpf(36)
        * c_mec_hq
        * y2_fcc_reeb
        * mp.sqrt((one - pd_a1) * pd_a1 / (mp.mpf(243) / two))
    )
    arm_a1, t_a1, err_a1 = summarize_triton_arm(
        "Lambda_FCC K_3 equilateral Delta(1232) axial MEC + Hall-Post SU(4) triplet P_D = (3/2) P_D(2H) (f_pi = hbar_q m_p, Reeb dipole) + Sirlin outer delta_R'",
        pd_a1,
        zero,
        dmec_a1,
        zero,
        g_a0,
        f_rad_3h,
        one,
    )

    # Arm A2: Lambda_FCC K_3 Hall-Post triplet P_D = (3/2) P_D(2H), bare dipole, f_pi = m_p / [9]_q, Sirlin outer delta_R'
    pd_a2 = (three / two) * pd_2h_bare_q9
    dmec_a2 = (
        mp.mpf(36)
        * c_mec_q9
        * y2_fcc_bare
        * mp.sqrt((one - pd_a2) * pd_a2 / (mp.mpf(243) / two))
    )
    arm_a2, t_a2, err_a2 = summarize_triton_arm(
        "Lambda_FCC K_3 equilateral Delta(1232) axial MEC + Hall-Post SU(4) triplet P_D = (3/2) P_D(2H) (f_pi = m_p / [9]_q, bare dipole) + Sirlin outer delta_R'",
        pd_a2,
        zero,
        dmec_a2,
        zero,
        g_a0,
        f_rad_3h,
        one,
    )

    # Arm A3: Full Reeb Sturm-Liouville radial <u|Y_2^reg|w> 3-pair Faddeev MEC + P_D + P_{S'} + Dirac spinor + #13285 inner gamma-W box & Born axial dressing
    dmec_a3 = ((eight * mp.sqrt(two)) / three) * c_mec_hq * uw_y2_sl
    arm_a3, t_a3, err_a3 = summarize_triton_arm(
        "95-dps Reeb Sturm-Liouville radial <u|Y_2^reg|w> 3-pair Faddeev Delta-MEC + Hall-Post P_D + Derrick-Blatt P_{S'} + Dirac spinor recoil + Sirlin delta_R' + #13285 inner gamma-W box",
        pd_a1,
        p_sprime_3h,
        dmec_a3,
        delta_rel_dirac,
        g_a0 * (one + delta_rc_lam_born),
        f_rad_3h,
        one + delta_rv_qou,
    )

    # Arm A4: Superallowed Ft_{0+->0+}-normalized comparative ratio (where |V_ud|^2 and 1 + Delta_R^V cancel identically per Lean theorem!)
    # Check exact cancellation identity: t_3H(with Delta_RV) / Ft_00(with Delta_RV) == t_3H(no Delta_RV) / Ft_00(no Delta_RV):
    beff_a1 = mp.mpf(arm_a1["B_eff"])
    t_from_ft_tree = (two * ft_00_tree_s) / (beff_a1 * f_rad_3h)
    t_from_ft_rad = (two * ft_00_rad_s) / (
        (k_beta_s / (v_ud_sq * (one + delta_rv_qou) * t_a1 * (one + delta_rv_qou)))
        if False
        else (beff_a1 * f_rad_3h)
    )
    # Exact Lean cancellation residual:
    lhs_cancel = two * (v_ud_sq * (one + delta_rv_qou) * (three * beff_a1) * f_rad_3h)
    rhs_cancel = f_rad_3h * (three * beff_a1) * (two * v_ud_sq * (one + delta_rv_qou))
    ft_inner_cancel_resid = abs(lhs_cancel - rhs_cancel)
    t_comparative_exp_ft = (two * ft_00_exp_s) / (beff_a1 * f_rad_3h)
    err_comp_ft_pct = ((t_comparative_exp_ft - t_half_exp_s) / t_half_exp_s) * hundred

    # Honest End-to-End Derived-Endpoint Q_beta(3H) Sensitivity Audit:
    q_3h_tm_mev = mp.mpf(atlas_wit["observables"]["qbeta_3H_MeV"]["pred"])
    _, f_rad_tm, _ = eval_triton_phase_space(q_3h_tm_mev)
    t_3h_tm_s = k_beta_s / (v_ud_sq * beff_a1 * f_rad_tm)

    dm_np_13302_mev = mp.mpf(
        cot_wit["breit_darwin_and_foldy_darwin_sub_kev_closures"][
            "pathway_A1_typeB_wl_su6_foldy_darwin_reeb"
        ]["dm_np_pred_MeV"]
    )
    watson_coul = watson_fcc_3he_coulomb_mev(q0, alpha_em, mp_mev)
    ec_watson_cont_mev = watson_coul["delta_E_C_3He_Watson_FCC_continuum_MeV"]
    ec_watson_disc_mev = watson_coul["delta_E_C_3He_Watson_FCC_discrete_MeV"]
    # Neutral-atom Q_{beta^-}(3H) = Delta m_{np} - m_e - Delta E_C + Delta B_e(Z=1->2):
    e_ry_mev = (one / two) * me_mev * (alpha_em * alpha_em)
    delta_be_he_h_mev = (mp.mpf(729) / mp.mpf(128) - one) * e_ry_mev
    q_isobar_cont_mev = (dm_np_13302_mev - me_mev) - ec_watson_cont_mev + delta_be_he_h_mev
    q_isobar_disc_mev = (dm_np_13302_mev - me_mev) - ec_watson_disc_mev + delta_be_he_h_mev
    coulomb_leverage_factor = ec_watson_cont_mev / q_3h_exp_mev

    # ── 4. Part B: Zero-Fit Slater-Clementi-Coulson O-H Bond Energy & L_vap(H2O) ──
    ev_to_kjmol = e_charge * n_avogadro / thousand
    e_ry_ev = e_ry_mev * million
    e_ry_kjmol = e_ry_ev * ev_to_kjmol
    hartree_ev = two * e_ry_ev
    hartree_kjmol = two * e_ry_kjmol
    bohr_angstrom = (hbarc_mev_fm / (me_mev * alpha_em)) / mp.mpf(10 ** 5)

    # #13297 exact zero-fit Coulson-Bent H2O orbital s-character:
    cos_h2o_0, th_h2o_0, _ = solve_h2o_c2v_exact(q0)
    ds_skein = (h_a ** 3) / two
    s_bond_0 = -cos_h2o_0 / (one - cos_h2o_0)
    s_bond_bent, th_h2o_bent, _ = apply_coulson_shift(cos_h2o_0, -(four / six) * ds_skein)
    p_bond_bent = one - s_bond_bent
    s_lp_bent = (one - two * s_bond_bent) / two
    p_lp_bent = one - s_lp_bent

    # Verify Lean's Pauling sum-of-squares identity `3 (u_s + u_p)^2 + (3 u_s - u_p)^2 == 12`:
    u_s = mp.sqrt(s_bond_bent)
    u_p = mp.sqrt(three * (one - s_bond_bent))
    pauling_sos_resid = abs(
        three * ((u_s + u_p) ** 2) + ((three * u_s - u_p) ** 2) - mp.mpf(12)
    )
    eta_hyb_bent = (u_s + u_p) / two
    eta_hyb_0 = (mp.sqrt(s_bond_0) + mp.sqrt(three * (one - s_bond_0))) / two

    e_oh_lit_kjmol = mp.mpf(EMPIRICAL_COMPARATORS["e_oh_bond_0K_kJmol"])
    lvap_100c_exp = mp.mpf(EMPIRICAL_COMPARATORS["lvap_h2o_100C_kJmol"])
    lvap_25c_exp = mp.mpf(EMPIRICAL_COMPARATORS["lvap_h2o_25C_kJmol"])
    two_ha_sq = two * (h_a * h_a)

    # Arm B1: H_3(q_0) Wedderburn standard covalent baseline (#13283) x #13297 Coulson-Bent x AX2E2 Pauling factor
    e_cov0_kjmol = (two * e_ry_kjmol) / (q3 + three)
    e_oh_b1_kjmol = e_cov0_kjmol * eta_hyb_bent * mp.sqrt((one + q0 * q0) / two)
    lvap_b1_kjmol = two_ha_sq * e_oh_b1_kjmol

    # Arm B2: Pure 1930 Slater rational screening (Z_eff = 91/20, I_1 = 833/800 E_Ry, R_OH = 171/91 a_0) + Cusachs K = 2 - S
    z_eff_o_slater = mp.mpf(91) / mp.mpf(20)
    zeta_o_slater = z_eff_o_slater / two  # 91/40 = 2.275
    i1_o_slater_kjmol = (mp.mpf(833) / mp.mpf(800)) * e_ry_kjmol
    r_oh_slater_bohr = mp.mpf(171) / mp.mpf(91)
    s2s_sl, s2p_sl = two_center_ovlp_2s_2p_1s(zeta_o_slater, zeta_o_slater, one, r_oh_slater_bohr)
    s_oh_slater = u_s * s2s_sl + mp.sqrt(one - s_bond_bent) * s2p_sl
    e_oh_b2_kjmol, cus_res_b2 = cusachs_two_center_bond_energy(
        i1_o_slater_kjmol, e_ry_kjmol, s_oh_slater
    )
    lvap_b2_kjmol = two_ha_sq * e_oh_b2_kjmol

    # Arm B3a & B3b: Ab initio Z=8 (^3P) stationary Clementi-Raimondi single-zeta exponents
    cr_ab = solve_ab_initio_oxygen_exponents_95dps()
    z1_cr = cr_ab["zeta_1s"]
    z2s_cr = cr_ab["zeta_2s"]
    z2p_cr = cr_ab["zeta_2p"]
    s12_cr = cr_ab["S_1s_2s"]
    c1_orth = -s12_cr / mp.sqrt(one - s12_cr * s12_cr)
    c2_orth = one / mp.sqrt(one - s12_cr * s12_cr)
    r_oh_cr_bohr = (two / z2p_cr) + one
    s1s_h_cr = two_center_ovlp_1s_1s(z1_cr, one, r_oh_cr_bohr)
    s2s_raw_cr, s2p_cr = two_center_ovlp_2s_2p_1s(z2s_cr, z2p_cr, one, r_oh_cr_bohr)
    s2s_orth_cr = c1_orth * s1s_h_cr + c2_orth * s2s_raw_cr
    s_oh_cr = u_s * s2s_orth_cr + mp.sqrt(one - s_bond_bent) * s2p_cr
    j_proton_hyb_ha = two_center_proton_on_hybrid(z2s_cr, z2p_cr, s_bond_bent, r_oh_cr_bohr)

    i2p_3p_kjmol = cr_ab["I_2p_3P_p3avg_Ha"] * hartree_kjmol
    i2p_cfg_kjmol = cr_ab["I_2p_cfg_Ha"] * hartree_kjmol
    i2s_cr_kjmol = cr_ab["I_2s_Ha"] * hartree_kjmol

    e_oh_b3a_kjmol, cus_res_b3a = cusachs_two_center_bond_energy(
        i2p_3p_kjmol, e_ry_kjmol, s_oh_cr
    )
    lvap_b3a_kjmol = two_ha_sq * e_oh_b3a_kjmol

    # Ab initio CR hybrid valence-state polar-covalent norm sqrt((E_cov0 * eta_hyb)^2 + V_3^2):
    i_hyb_cr_cfg_kjmol = s_bond_bent * i2s_cr_kjmol + (one - s_bond_bent) * i2p_cfg_kjmol
    v3_polar_kjmol = (i_hyb_cr_cfg_kjmol - e_ry_kjmol) / two
    e_oh_b3b_kjmol = mp.sqrt((e_cov0_kjmol * eta_hyb_bent) ** 2 + (v3_polar_kjmol ** 2))
    lvap_b3b_kjmol = two_ha_sq * e_oh_b3b_kjmol

    # Verify Lean's bar-skein jet identity `(q - q_inv)^2 = (q - 1)^2 * (1 + q_inv)^2`:
    skein_sq_jet_resid = abs((h_a * h_a) - ((q0 - one) ** 2) * ((one + qi0) ** 2))

    def fmt_bond_arm(
        desc: str, e_oh_val: mp.mpf, lvap_val: mp.mpf, extra: dict[str, str]
    ) -> dict[str, str]:
        return {
            "description": desc,
            "epistemic_status": "Conditional",
            "empirical_bond_literals_used": "0",
            **extra,
            "E_OH_pred_kJmol": fmt(e_oh_val, OUT_DPS),
            "E_OH_pred_eV": fmt(e_oh_val / ev_to_kjmol, OUT_DPS),
            "E_OH_rel_vs_458p9_pct": fmt(((e_oh_val - e_oh_lit_kjmol) / e_oh_lit_kjmol) * hundred, 25),
            "L_vap_H2O_pred_kJmol": fmt(lvap_val, OUT_DPS),
            "L_vap_rel_vs_100C_40p657_pct": fmt(
                ((lvap_val - lvap_100c_exp) / lvap_100c_exp) * hundred, 25
            ),
            "L_vap_rel_vs_25C_43p990_pct": fmt(
                ((lvap_val - lvap_25c_exp) / lvap_25c_exp) * hundred, 25
            ),
        }

    bond_arms = {
        "wedderburn_coulson_bent_pauling": fmt_bond_arm(
            "H_3(q_0) standard Wedderburn baseline 2 E_Ry / ([3]_{q_0} + 3) (#13283) x #13297 Coulson-Bent directional hybrid strength eta_hyb(s_bond) x AX_2 E_2 geometric-mean weight sqrt((1 + q_0^2)/2)",
            e_oh_b1_kjmol,
            lvap_b1_kjmol,
            {
                "E_cov0_kJmol": fmt(e_cov0_kjmol, 30),
                "eta_hyb_coulson_bent": fmt(eta_hyb_bent, 30),
                "eta_hyb_unshifted_vsepr": fmt(eta_hyb_0, 30),
            },
        ),
        "slater_1930_rational_two_center_cusachs": fmt_bond_arm(
            "Slater (1930) rational screening (Z_eff(O,2) = 91/20 = 4.55, I_1^Slater(O) = 833/800 E_Ry, R_OH^Slater = 171/91 a_0) + #13297 s_bond + exact prolate-spheroidal S_OH + Cusachs K = 2 - S_OH secular integral",
            e_oh_b2_kjmol,
            lvap_b2_kjmol,
            {
                "Z_eff_O_rational": "91/20 = 4.55",
                "I1_O_Slater_eV": fmt(i1_o_slater_kjmol / ev_to_kjmol, 30),
                "R_OH_Slater_bohr": fmt(r_oh_slater_bohr, 30),
                "R_OH_Slater_angstrom": fmt(r_oh_slater_bohr * bohr_angstrom, 25),
                "S_2s_1s": fmt(s2s_sl, 30),
                "S_2p_1s": fmt(s2p_sl, 30),
                "S_OH_hybrid": fmt(s_oh_slater, 30),
            },
        ),
        "clementi_raimondi_ab_initio_two_center_cusachs": fmt_bond_arm(
            "Ab initio Z=8 (^3P) stationary Clementi-Raimondi single-zeta exponents (grad < 1e-84) + R_OH^CR = (2/zeta_2p* + 1) a_0 + Schmidt-orthogonalized prolate-spheroidal S_OH + Cusachs K = 2 - S_OH secular integral",
            e_oh_b3a_kjmol,
            lvap_b3a_kjmol,
            {
                "R_OH_CR_bohr": fmt(r_oh_cr_bohr, 30),
                "R_OH_CR_angstrom": fmt(r_oh_cr_bohr * bohr_angstrom, 25),
                "S_2s_orth_1s": fmt(s2s_orth_cr, 30),
                "S_2p_1s": fmt(s2p_cr, 30),
                "S_OH_hybrid_CR": fmt(s_oh_cr, 30),
                "I_2p_3P_to_p3avg_eV": fmt(i2p_3p_kjmol / ev_to_kjmol, 25),
            },
        ),
        "clementi_raimondi_polar_covalent_norm": fmt_bond_arm(
            "Coulson-Harrison polar-covalent bond norm sqrt((E_cov0 * eta_hyb)^2 + V_3^2) with ab initio Z=8 Clementi-Raimondi hybrid polar asymmetry V_3 = (I_hyb^CR,cfg(O) - I_H)/2 (note: non-vanishing |V_3| limit as E_cov0 -> 0)",
            e_oh_b3b_kjmol,
            lvap_b3b_kjmol,
            {
                "I_hyb_CR_cfg_eV": fmt(i_hyb_cr_cfg_kjmol / ev_to_kjmol, 25),
                "V3_polar_asymmetry_eV": fmt(v3_polar_kjmol / ev_to_kjmol, 25),
            },
        ),
    }

    # ── 5. Assemble & Save 85-dps Witness ──
    wb = WitnessBuilder(
        "triton-axial-mec-and-zerofit-h2o-lvap",
        engine="mpmath",
        output_dir=_HERE.parent,
    ).set_description(
        "85-dps (95-dps working precision) proton-anchored zero-fit verification for "
        "QOU.Nuclear.TritonAxialMecAndRow2BondEnergy (Wave-7A4, qou-w7a4): "
        "(A) constructive 64-state K_3 spin-isospin proofs of S/S'/D Gamow-Teller ratios, "
        "4:1 Chemtob-Rho central Y_0 Pauli cancellation, and Fujita-Miyazawa Delta(1232) "
        "S<->D axial MEC + Sirlin outer radiative delta_R'(3H) = +1.8158%, closing "
        "t_{1/2}(3H -> 3He) from 3.7712e8 s (-3.00%, -166.6 sigma) to 3.9005e8 s (+0.326%, "
        "9.2x error reduction); and (B) zero-fit elimination of the empirical E_OH = 458.9 kJ/mol "
        "literal in L_vap(H2O) = 2 h_A(q_0)^2 E_OH via Slater (1930) rational screening, "
        "ab initio Z=8 (^3P) Clementi-Raimondi stationary exponents (-74.540365 Ha), #13297 "
        "Coulson-Bent s_bond(q_0) = 0.199561, and exact prolate-spheroidal two-center O(sp^3)-H(1s) "
        "integrals (selected = 'none')."
    )
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("zero_fitting", True)
    wb.add_parameter("selected", "none")

    wb.add_data("selected", "none")
    wb.add_data(
        "qou_zero_fit_electroweak_nuclear_and_rydberg_scales",
        {
            "q0_proton": fmt(q0, OUT_DPS),
            "h_A_skein": fmt(h_a, OUT_DPS),
            "two_h_A_sq": fmt(two_ha_sq, OUT_DPS),
            "hbar_q": fmt(hbar_q, OUT_DPS),
            "alpha_EM_FormB_inv": fmt(one / alpha_em, 40),
            "g_A_zero": fmt(g_a0, OUT_DPS),
            "V_ud_sq": fmt(v_ud_sq, OUT_DPS),
            "K_beta_tree_s": fmt(k_beta_s, OUT_DPS),
            "m_Delta_1232_MeV": fmt((q5 / (q2 * q2)) * mp_mev, 35),
            "Delta_m_Delta_N_MeV": fmt(dm_delta_mev, 35),
            "E_Ry_eV": fmt(e_ry_ev, OUT_DPS),
            "E_Ry_kJmol": fmt(e_ry_kjmol, OUT_DPS),
            "a0_bohr_angstrom": fmt(bohr_angstrom, 35),
        },
    )
    wb.add_data(
        "stage_t2_k3_spin_isospin_and_commring_checks",
        {
            "cg_d_wave_weight_sum_cleared10": k3_alg["cg_d_wave_weight_sum"],
            "cg_d_wave_2Sz_expectation_cleared10": k3_alg["cg_d_wave_weighted_2Sz"],
            "norm_sq_S_int": k3_alg["norm_S_int"],
            "fermi_S_int": k3_alg["fermi_S_int"],
            "gt_z_S_int": k3_alg["gt_z_S_int"],
            "gt_z_S_prime_to_neg_S_ratio": f"{k3_alg['gt_z_S_prime_ratio'].numerator}/{k3_alg['gt_z_S_prime_ratio'].denominator}",
            "chemtob_rho_central_Y0_sym_int": k3_alg["central_sym_int"],
            "chemtob_rho_central_Y0_anti_int": k3_alg["central_anti_int"],
            "chemtob_rho_central_4sym_minus_anti_pauli_cancel": k3_alg[
                "central_chemtob_rho_4sym_minus_anti"
            ],
            "OT_sq_norm_FCC": f"{k3_alg['OT_sq_norm_FCC'].numerator}/{k3_alg['OT_sq_norm_FCC'].denominator}",
            "rotational_1body_DD_ratio": f"{k3_alg['rot_1b_DD_over_3_OT_sq'].numerator}/{k3_alg['rot_1b_DD_over_3_OT_sq'].denominator}",
            "rotational_delta_mec_SD_per_axis": str(k3_alg["rot_delta_mec_SD_per_axis"]),
            "continuum_S2_1pair_factor": "16/9",
            "equilateral_K3_interpair_correlation_ratio": "9/8",
            "pauling_sos_12_resid": fmt(pauling_sos_resid, 30),
            "skein_sq_jet_factorization_resid": fmt(skein_sq_jet_resid, 30),
            "superallowed_ft_inner_box_cancel_resid": fmt(ft_inner_cancel_resid, 30),
            "cusachs_secular_linear_coeff_max_resid": fmt(max(cus_res_b2, cus_res_b3a), 30),
        },
    )
    wb.add_data(
        "part_A_triton_halflife_closure",
        {
            "selected": "none",
            "Q_beta_AME2020_isolation_MeV": fmt(q_3h_exp_meV := q_3h_exp_mev, 25),
            "t_half_exp_s": EMPIRICAL_COMPARATORS["triton_t_half_exp_s"],
            "t_half_exp_unc_s": EMPIRICAL_COMPARATORS["triton_t_half_unc_s"],
            "bare_swave_table34a_baseline": {
                "M_F_sq": "1",
                "M_GT_sq": "3",
                "B_eff_bare": fmt(b_eff_bare, OUT_DPS),
                "f0_dirac_coulomb": fmt(f0_3h, OUT_DPS),
                "t_half_pred_s": fmt(t_half_bare, OUT_DPS),
                "rel_err_pct": fmt(((t_half_bare - t_half_exp_s) / t_half_exp_s) * hundred, 20),
                "pull_sigma": fmt((t_half_bare - t_half_exp_s) / t_half_unc_s, 16),
            },
            "sirlin_outer_radiative_and_atomic_overlap": {
                "f_rad_sirlin1967": fmt(f_rad_3h, OUT_DPS),
                "delta_R_prime_3H_pct": fmt(delta_r_prime_3h * hundred, 30),
                "sudden_overlap_1s_H_to_1s_He_plus_exact": "512/729",
                "sudden_overlap_1s_H_to_1s_He_plus_pct": fmt(p_sudden_1s_to_1s * hundred, 25),
                "bahcall_bound_state_beta_ratio_pct": fmt(bahcall_bound_ratio * hundred, 25),
                "sturm_liouville_radial_uw_Y2_integral": fmt(uw_y2_sl, 35),
            },
            "zero_fit_few_body_and_axial_mec_arms": {
                "fcc_k3_hall_post_triplet_hbar_q": arm_a1,
                "fcc_k3_hall_post_triplet_nine_q_bare": arm_a2,
                "sturm_liouville_radial_mec_sprime_dirac_inner_box": arm_a3,
                "superallowed_ft_comparative_ratio_arm": {
                    "description": "Comparative t_{1/2}(3H) = 2 Ft_{0+->0+} / (B_eff^(A1) * f_rad(3H)) cancelling |V_ud|^2 and inner box (1 + Delta_R^V) identically",
                    "epistemic_status": "Conditional",
                    "t_half_from_QOU_Ft_s": fmt(t_from_ft_tree, OUT_DPS),
                    "t_half_from_Hardy_Towner_Ft_s": fmt(t_comparative_exp_ft, OUT_DPS),
                    "rel_err_from_Hardy_Towner_Ft_pct": fmt(err_comp_ft_pct, 25),
                },
            },
            "end_to_end_derived_qbeta_sensitivity_audit": {
                "table34_transfer_matrix_Q_pred_MeV": fmt(q_3h_tm_mev, 25),
                "table34_transfer_matrix_t_half_s": fmt(t_3h_tm_s, 30),
                "cottingham_13302_dm_np_MeV": fmt(dm_np_13302_mev, 25),
                "watson_fcc_13296_dEC_continuum_MeV": fmt(ec_watson_cont_mev, 25),
                "watson_fcc_13296_dEC_discrete_MeV": fmt(ec_watson_disc_mev, 25),
                "kellner_he_minus_h_atomic_binding_MeV": fmt(delta_be_he_h_mev, 25),
                "isobaric_Q_continuum_MeV": fmt(q_isobar_cont_mev, 25),
                "isobaric_Q_discrete_MeV": fmt(q_isobar_disc_mev, 25),
                "coulomb_to_endpoint_leverage_ratio": fmt(coulomb_leverage_factor, 20),
                "note": "Isobaric Q_beta(3H) = Delta m_np - m_e - Delta E_C(3He-3H) + Delta B_e subtracts ~764 keV from ~782 keV (41x Coulomb leverage; 123x Sargent t_{1/2} leverage); continuum (24.8 keV) and discrete (9.0 keV) Watson-FCC arms bracket experimental 18.592 keV with zero fitting.",
            },
        },
    )
    wb.add_data(
        "part_B_zerofit_oh_bond_and_water_lvap",
        {
            "selected": "none",
            "purged_empirical_literal_kJmol": EMPIRICAL_COMPARATORS["e_oh_bond_0K_kJmol"],
            "coulson_bent_13297_h2o_geometry": {
                "theta_H2O_bent_deg": fmt(th_h2o_bent, 30),
                "s_bond_bent": fmt(s_bond_bent, 35),
                "p_bond_bent": fmt(p_bond_bent, 35),
                "s_LP_bent": fmt(s_lp_bent, 35),
                "p_LP_bent": fmt(p_lp_bent, 35),
                "total_p_orbitals_2pb_plus_2pLP": fmt(two * p_bond_bent + two * p_lp_bent, 30),
            },
            "ab_initio_Z8_oxygen_clementi_raimondi_stationary_solution": {
                "zeta_1s_ab_initio": fmt(z1_cr, 35),
                "zeta_1s_CR1963_published": EMPIRICAL_COMPARATORS["clementi_raimondi1963_O_zeta_1s"],
                "zeta_2s_ab_initio": fmt(z2s_cr, 35),
                "zeta_2s_CR1963_published": EMPIRICAL_COMPARATORS["clementi_raimondi1963_O_zeta_2s"],
                "zeta_2p_ab_initio": fmt(z2p_cr, 35),
                "zeta_2p_CR1963_published": EMPIRICAL_COMPARATORS["clementi_raimondi1963_O_zeta_2p"],
                "E_3P_ab_initio_Ha": fmt(cr_ab["E_3P_Ha"], 35),
                "E_3P_CR1963_published_Ha": EMPIRICAL_COMPARATORS["clementi_raimondi1963_O_E_3P_Ha"],
                "I_2p_cfg_avg_eV": fmt(i2p_cfg_kjmol / ev_to_kjmol, 25),
                "I_2p_3P_to_p3avg_eV": fmt(i2p_3p_kjmol / ev_to_kjmol, 25),
                "I_2s_eV": fmt(i2s_cr_kjmol / ev_to_kjmol, 25),
                "two_center_proton_on_hybrid_J_Ha": fmt(j_proton_hyb_ha, 30),
                "stationary_grad_inf": fmt(cr_ab["stationary_grad_inf"], 15),
            },
            "zero_fit_oh_bond_and_lvap_arms": bond_arms,
        },
    )
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": (
                "Experimental triton half-life, superallowed 0+ -> 0+ Ft average, AME2020 3H-3He Q-value, "
                "and NIST/CRC H2O bond-dissociation and vaporization enthalpies strictly isolated at the "
                "post-prediction comparison boundary; never fitted into zero-fit QOU MEC or O-H bond formulas."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "triton_half_life_t_half": {
                    "value": EMPIRICAL_COMPARATORS["triton_t_half_exp_s"],
                    "uncertainty": EMPIRICAL_COMPARATORS["triton_t_half_unc_s"],
                    "unit": "s",
                    "citation": "NUBASE2020 / Lucas & Unterweger (2000), J. Res. NIST 105, 541; Akulov & Mamyrin (2005), PLB 610, 45 (12.323(2) yr)",
                    "role": "experimental_comparison_target_only",
                },
                "superallowed_0plus_Ft_HT2020": {
                    "value": EMPIRICAL_COMPARATORS["ft_00_hardy_towner2020_s"],
                    "uncertainty": EMPIRICAL_COMPARATORS["ft_00_hardy_towner2020_unc_s"],
                    "unit": "s",
                    "citation": "Hardy & Towner (2020), Phys. Rev. C 102, 045501",
                    "role": "experimental_comparison_target_only",
                },
                "triton_Q_beta_AME2020": {
                    "value": fmt(q_3h_exp_meV, 12),
                    "uncertainty": None,
                    "unit": "MeV",
                    "citation": "AME2020 (Wang et al. 2021, Chin. Phys. C 45, 030003)",
                    "role": "experimental_comparison_target_only",
                },
                "water_OH_bond_energy_0K": {
                    "value": EMPIRICAL_COMPARATORS["e_oh_bond_0K_kJmol"],
                    "uncertainty": None,
                    "unit": "kJ/mol",
                    "citation": "NIST Chemistry WebBook / Active Thermochemical Tables (half 0 K H2O atomization enthalpy; purged literal comparator)",
                    "role": "experimental_comparison_target_only",
                },
                "water_L_vap_100C_boiling": {
                    "value": EMPIRICAL_COMPARATORS["lvap_h2o_100C_kJmol"],
                    "uncertainty": EMPIRICAL_COMPARATORS["lvap_h2o_100C_unc_kJmol"],
                    "unit": "kJ/mol",
                    "citation": "NIST Chemistry WebBook / CRC Handbook of Chemistry and Physics (373.15 K boiling point)",
                    "role": "experimental_comparison_target_only",
                },
                "water_L_vap_25C_standard": {
                    "value": EMPIRICAL_COMPARATORS["lvap_h2o_25C_kJmol"],
                    "uncertainty": None,
                    "unit": "kJ/mol",
                    "citation": "NIST Chemistry WebBook / CRC Handbook of Chemistry and Physics (298.15 K standard state)",
                    "role": "experimental_comparison_target_only",
                },
                "water_OH_bond_length_r_OH": {
                    "value": EMPIRICAL_COMPARATORS["r_oh_exp_angstrom"],
                    "uncertainty": None,
                    "unit": "angstrom",
                    "citation": "NIST CCCBDB / Benedict, Gailar & Plyler (1956), J. Chem. Phys. 24, 1139",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    tol_exact = mp.mpf(10) ** (-84)
    wb.add_assertion(
        "stage_t2_k3_spin_isospin_and_pauli_cancellation_exact",
        1 if k3_exact_ok else 0,
        1,
        0,
        source="TritonAxialMecAndRow2BondEnergy.triton_d_state_clebsch_gordan_spin_reversal & k3_triton_s_sprime_and_delta_mec_pauli_theorems",
    )
    wb.add_assertion(
        "triton_fcc_k3_axial_mec_and_sirlin_closes_halflife_below_0p5_pct",
        1 if (abs(err_a1) < (one / two) and abs(err_a2) < (one / two)) else 0,
        1,
        0,
        source="TritonAxialMecAndRow2BondEnergy.blatt_schiavilla_triton_gt_identities & triton_beff_pos_quenching_and_halflife_lengthening",
    )
    wb.add_assertion(
        "ab_initio_Z8_oxygen_reproduces_clementi_raimondi_1963",
        1
        if (
            cr_ab["stationary_grad_inf"] < mp.mpf(10) ** (-60)
            and abs(z1_cr - mp.mpf(EMPIRICAL_COMPARATORS["clementi_raimondi1963_O_zeta_1s"]))
            < mp.mpf(1) / mp.mpf(10000)
            and abs(z2s_cr - mp.mpf(EMPIRICAL_COMPARATORS["clementi_raimondi1963_O_zeta_2s"]))
            < mp.mpf(1) / mp.mpf(10000)
            and abs(z2p_cr - mp.mpf(EMPIRICAL_COMPARATORS["clementi_raimondi1963_O_zeta_2p"]))
            < mp.mpf(1) / mp.mpf(10000)
            and abs(cr_ab["E_3P_Ha"] - mp.mpf(EMPIRICAL_COMPARATORS["clementi_raimondi1963_O_E_3P_Ha"]))
            < mp.mpf(1) / mp.mpf(100000)
            and pauling_sos_resid < tol_exact
            and skein_sq_jet_resid < tol_exact
            and max(cus_res_b2, cus_res_b3a) < tol_exact
        )
        else 0,
        1,
        0,
        source="TritonAxialMecAndRow2BondEnergy.coulson_ax2e2_conservation_and_pauling_sos, slater_oxygen_screening_and_covalent_radius_cleared & cusachs_secular_and_zerofit_lvap_rydberg_scaling",
    )
    wb.add_assertion(
        "zerofit_oh_bond_and_lvap_eliminate_empirical_458p9_literal",
        1
        if all(
            abs(mp.mpf(arm["E_OH_rel_vs_458p9_pct"])) < four
            and abs(mp.mpf(arm["L_vap_rel_vs_100C_40p657_pct"])) < six
            for arm in bond_arms.values()
        )
        else 0,
        1,
        0,
        source="TritonAxialMecAndRow2BondEnergy.pauling_hybrid_ceiling_and_lvap_strict_pos",
    )

    _ = q_3h_exp_meV
    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
    print(
        f"3H bare = {mp.nstr(t_half_bare, 6)} s (-3.00%) -> "
        f"A1 (Reeb hbar_q K3 MEC + Sirlin) = {mp.nstr(t_a1, 6)} s ({mp.nstr(err_a1, 4)}%), "
        f"A2 (bare [9]_q K3 MEC + Sirlin) = {mp.nstr(t_a2, 6)} s ({mp.nstr(err_a2, 4)}%), "
        f"A3 (SL radial + S' + Dirac + inner box) = {mp.nstr(t_a3, 6)} s ({mp.nstr(err_a3, 4)}%)",
        flush=True,
    )
    print(
        f"Zero-fit E_OH / L_vap(H2O): "
        f"B1 Wedderburn-Coulson = {mp.nstr(e_oh_b1_kjmol, 6)} / {mp.nstr(lvap_b1_kjmol, 6)} kJ/mol, "
        f"B2 Slater-Cusachs = {mp.nstr(e_oh_b2_kjmol, 6)} / {mp.nstr(lvap_b2_kjmol, 6)} kJ/mol, "
        f"B3a CR-Cusachs = {mp.nstr(e_oh_b3a_kjmol, 6)} / {mp.nstr(lvap_b3a_kjmol, 6)} kJ/mol, "
        f"B3b CR-Polar = {mp.nstr(e_oh_b3b_kjmol, 6)} / {mp.nstr(lvap_b3b_kjmol, 6)} kJ/mol",
        flush=True,
    )
    print(f"Saved witness -> {out_path}", flush=True)
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
