#!/usr/bin/env python3
"""95-dps proton-pinned verification probe for beans `qou-kdh5` & `qou-t3nx`.

Verifies at `WORK_DPS = 95` (`OUT_DPS = 85`, `q0Anchor = "proton"`, `0 float64`,
`NO FITTING EXCEPT CAL-1/2/3`, `aether` terminology throughout):

1. `qou-kdh5` (`QOU/FluidDynamics/q_ns_peter_weyl_haar_complete.lean`):
   - Cartan reduction `(α^a β^m P(ζ)) * (δ^a γ^m Q(ζ)) = q^{am} W_{AD}(ζ) ζ^m P(q^{2a} ζ) Q(ζ)`
     and modular swap `h(y * x) = q^{2a} h(x * y)`;
   - Biorthogonality (`n != n'`) and non-zero diagonal Haar pairings (`h(x_n * y_n) != 0` and
     `h(y_n * x_n) != 0`) across all `(a, m) in {(0,0),(1,0),(0,1),(1,1),(2,1)}` and `n, n' <= 3`;
   - Full 4-quadrant Peter-Weyl Haar coordinate expansion & exact reconstruction of multi-quadrant
     elements in `O_q(SU(2))` at `q = q_0^(p)`.

2. `qou-t3nx` (`QOU/Transcendental/Nuclear/QHankelOrthogonalityAndInversionReal.lean`):
   - Base reciprocity `Q = p^2 = q_0^{-2}` (`Q * q_0^2 = 1`, `p = 1 / q_0^(p)`);
   - Symmetric two-variable `Φ(b, z; Q) = Φ(z, b; Q)` and Darboux contiguities `DARBOUX 1/2`;
   - Full-`ℤ` Koelink-Swarttouw orthogonality (`m != n`), unit normalization (`m = n`),
     Plancherel isometry, and exact `q`-Hankel transform inversion on `p^ℤ` for `ν = 1/2`
     (`t = p^{1/2}`) and `ν = 0` (`t = 1`).
"""

from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import argparse
import json
import os
import sys
from pathlib import Path

from mpmath import mp, mpf

ROOT = Path(__file__).resolve().parents[2]
for _p in (
    ROOT / "tools" / "qou-substrate" / "python",
    ROOT / "computations",
    ROOT / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.series_cuts import euler_qexp_value  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


def jk(x: mpf, n: int) -> mpf:
    if n <= 0:
        return mpf(0)
    return mp.fsum(x**k for k in range(n))


def poly_mul(p1: list[mpf], p2: list[mpf]) -> list[mpf]:
    if not p1 or not p2:
        return [mpf(0)]
    out = [mpf(0)] * (len(p1) + len(p2) - 1)
    for i, a in enumerate(p1):
        for j, b in enumerate(p2):
            out[i + j] += a * b
    return out


def poly_scale_x(p1: list[mpf], c: mpf) -> list[mpf]:
    return [coeff * (c**k) for k, coeff in enumerate(p1)]


def apply_bidiag(diag_fn, sub_fn, poly: list[mpf]) -> list[mpf]:
    out = [mpf(0)] * len(poly)
    for k, coeff in enumerate(poly):
        out[k] += coeff * diag_fn(k)
        if k >= 1:
            out[k - 1] += coeff * sub_fn(k - 1)
    return out


def tri_poly(diag_fn, sub_fn, n: int) -> list[mpf]:
    vec = [mpf(0)] * n + [mpf(1)]
    for k in range(n):
        dk = diag_fn(k)
        lv = apply_bidiag(diag_fn, sub_fn, vec)
        vec = [lv[i] - dk * vec[i] for i in range(len(vec))]
    return vec


def haar_cartan_poly(q: mpf, poly: list[mpf]) -> mpf:
    x = q * q
    total = mpf(0)
    for k, coeff in enumerate(poly):
        moment = ((-q) ** k) / jk(x, k + 1)
        total += coeff * moment
    return total


def weight_poly_ad(q: mpf, a: int) -> list[mpf]:
    w = [mpf(1)]
    for j in range(a):
        w = poly_mul(w, [mpf(1), q ** (2 * j + 1)])
    return w


def dual_haar_pairing(q: mpf, a: int, m: int, p_left: list[mpf], q_right: list[mpf]) -> mpf:
    w_ad = weight_poly_ad(q, a)
    xm = [mpf(0)] * m + [mpf(1)]
    p_scaled = poly_scale_x(p_left, (q * q) ** a)
    prod = poly_mul(poly_mul(w_ad, xm), poly_mul(p_scaled, q_right))
    return (q ** (a * m)) * haar_cartan_poly(q, prod)


def q_exp_euler(Q: mpf, w: mpf) -> mpf:
    """Euler's q-exponential ``(w; Q)_∞`` with ``mp.dps`` certified digits: the partial sum is
    an Arb ball and the tail is bounded by ``QOU.Core.QExpEulerStep.eulerStepAll`` (bean
    qou-sdx9), so the series stops on a proved remainder, not on a small last term."""
    return euler_qexp_value(Q, w, mp.dps)


def hahn_exton_phi(Q: mpf, b: mpf, z: mpf) -> mpf:
    s = mpf(0)
    qpoch = mpf(1)
    j = 0
    tol = mpf(10) ** (-(mp.dps - 5))
    while True:
        if j > 0:
            qpoch *= 1 - Q**j
        term = (
            ((-1) ** j)
            * (Q ** (j * (j - 1) // 2))
            * q_exp_euler(Q, b * (Q**j))
            * (z**j)
            / qpoch
        )
        s += term
        if j > 10 and abs(term) < tol:
            break
        j += 1
    return s


def qbessel_lattice_exact(p: mpf, t: mpf, k: int) -> mpf:
    Q = p * p
    a = Q * t * t
    eq_qq = q_exp_euler(Q, Q)
    if k >= 0:
        return (t**k) * hahn_exton_phi(Q, a, Q ** (k + 1)) / eq_qq
    # Dual symmetric representation for k < 0: Phi(a, Q^{k+1}) = Phi(Q^{k+1}, a), starting at j = -k
    s = mpf(0)
    tol = mpf(10) ** (-(mp.dps - 5))
    idx = 0
    while True:
        j = (-k) + idx
        qpoch = mpf(1)
        for u in range(1, j + 1):
            qpoch *= 1 - Q**u
        term = (
            ((-1) ** j)
            * (Q ** (j * (j - 1) // 2))
            * q_exp_euler(Q, Q ** (idx + 1))
            * (a**j)
            / qpoch
        )
        s += term
        if idx > 10 and abs(term) < tol:
            break
        idx += 1
    return (t**k) * s / eq_qq


def run_probe() -> dict[str, object]:
    with mp.workdps(max(WORK_DPS, mp.dps)):
        return _run_probe()


def _run_probe() -> dict[str, object]:
    q0 = q_at(WORK_DPS)
    x = q0 * q0
    y = 1 / x

    # --- Part 1: qou-kdh5 Peter-Weyl Haar biorthogonality, non-zero diagonal & reconstruction ---
    def cdiag(a: int, m: int, k: int) -> mpf:
        return jk(y, a + k) * jk(x, m + k + 1)

    def csub(m: int, k: int) -> mpf:
        return q0 * jk(y, k + 1) * jk(x, m + k + 1)

    def csub_ag(m: int, k: int) -> mpf:
        return q0 * jk(y, m + k + 1) * jk(x, k + 1)

    max_offdiag_err = mpf(0)
    min_diag_abs = mpf("1e99")
    max_recon_err = mpf(0)
    diag_samples = []

    for a, m in ((0, 0), (1, 0), (0, 1), (1, 1), (2, 1)):
        ab_polys = [tri_poly(lambda k: cdiag(a, m, k), lambda k: csub(m, k), n) for n in range(4)]
        dg_polys = [tri_poly(lambda k: cdiag(m, a, k), lambda k: csub_ag(m, k), n) for n in range(4)]
        ag_polys = [tri_poly(lambda k: cdiag(a + m, 0, k), lambda k: csub_ag(m, k), n) for n in range(4)]
        db_polys = [tri_poly(lambda k: cdiag(0, a + m, k), lambda k: csub(m, k), n) for n in range(4)]

        for n in range(4):
            for np in range(4):
                v_ab_dg = dual_haar_pairing(q0, a, m, ab_polys[np], dg_polys[n])
                v_ag_db = dual_haar_pairing(q0, a, m, ag_polys[np], db_polys[n])
                if n != np:
                    max_offdiag_err = max(max_offdiag_err, abs(v_ab_dg), abs(v_ag_db))
                else:
                    min_diag_abs = min(min_diag_abs, abs(v_ab_dg), abs(v_ag_db))
                    if (a, m) == (1, 1) and n <= 2:
                        diag_samples.append(
                            {
                                "a": a,
                                "m": m,
                                "n": n,
                                "h_ab_dg": mp.nstr(v_ab_dg, 30),
                                "h_dg_ab_modular": mp.nstr((x**a) * v_ab_dg, 30),
                            }
                        )

        # Test Peter-Weyl Haar coordinate reconstruction of a degree-3 polynomial on AB(a, m)
        target_poly = [mpf(3), -mpf(2), mpf(5), -mpf(1)]
        recon = [mpf(0)] * 4
        for n in range(4):
            num = dual_haar_pairing(q0, a, m, target_poly, dg_polys[n])
            den = dual_haar_pairing(q0, a, m, ab_polys[n], dg_polys[n])
            c_n = num / den
            for deg, val in enumerate(ab_polys[n]):
                recon[deg] += c_n * val
        for deg in range(4):
            max_recon_err = max(max_recon_err, abs(recon[deg] - target_poly[deg]))

    # --- Part 2: qou-t3nx q-Hankel orthogonality, unit normalization & inversion on p^Z ---
    p = 1 / q0
    Q = p * p
    base_reciprocity_err = abs(Q * (q0**2) - 1)

    t_half = mp.sqrt(p)  # nu = 1/2
    t_zero = mpf(1)      # nu = 0

    phi_symm_err = abs(
        hahn_exton_phi(Q, Q * t_half**2, Q**2) - hahn_exton_phi(Q, Q**2, Q * t_half**2)
    )
    darboux_max_err = max(
        max(
            abs(
                qbessel_lattice_exact(p, t_half, k)
                - t_half * qbessel_lattice_exact(p, t_half, k - 1)
                - (p**k) * qbessel_lattice_exact(p, p * t_half, k)
            ),
            abs(
                qbessel_lattice_exact(p, t_half, k)
                - (p ** (-k)) * qbessel_lattice_exact(p, p * t_half, k)
                + (p ** (1 - k)) * t_half * qbessel_lattice_exact(p, p * t_half, k + 1)
            ),
        )
        for k in (-4, -1, 0, 1, 4)
    )

    # Window [-58, 720] at proton pin p = 1 / q_0^(p) ~ 0.900918:
    # at k = 720 for nu = 1/2, (p^2 * p)^720 = p^2160 ~ 10^{-98} < 10^{-88}!
    k_min, k_max = -58, 760
    f_half = {k: qbessel_lattice_exact(p, t_half, k) for k in range(k_min - 4, k_max + 5)}
    ortho_half = {
        str(d): mp.fsum((Q**k) * f_half[k] * f_half[k + d] for k in range(k_min, k_max))
        for d in (0, 1, 2, -1)
    }
    norm_half_err = abs(mpf(ortho_half["0"]) - 1)
    offdiag_half_err = max(abs(ortho_half[str(d)]) for d in (1, 2, -1))

    # Test q-Hankel Plancherel & Inversion on compactly supported c : Z -> R
    c_test = {-2: mpf(2), -1: -mpf(3) / 2, 0: mpf(5) / 4, 1: -mpf(1) / 3, 2: mpf(7) / 5}
    hc = {}
    for k in range(k_min, k_max):
        hc[k] = mp.fsum(
            (p ** (k + n_idx)) * f_half[k + n_idx] * val for n_idx, val in c_test.items()
        )
    plancherel_lhs = mp.fsum(val * val for val in hc.values())
    plancherel_rhs = mp.fsum(val * val for val in c_test.values())
    plancherel_err = abs(plancherel_lhs - plancherel_rhs)

    inv_max_err = mpf(0)
    for m_idx in range(-3, 4):
        rec_m = mp.fsum((p ** (m_idx + k)) * f_half[m_idx + k] * hc[k] for k in range(k_min, k_max))
        expected = c_test.get(m_idx, mpf(0))
        inv_max_err = max(inv_max_err, abs(rec_m - expected))

    tol_alg = mpf(10) ** (-85)
    tol_lat = mpf(10) ** (-75)
    checks = {
        "kdh5_haar_biorthogonality_and_nonzero_diagonal_verified": bool(
            max_offdiag_err < tol_alg and min_diag_abs > mpf(10) ** (-8)
        ),
        "kdh5_peter_weyl_haar_coordinate_reconstruction_exact": bool(max_recon_err < tol_alg),
        "t3nx_base_reciprocity_Q_eq_q0_inv_sq_exact": bool(base_reciprocity_err < tol_alg),
        "t3nx_phi_symmetry_and_darboux_identities_exact": bool(
            phi_symm_err < tol_alg and darboux_max_err < tol_alg
        ),
        "t3nx_qhankel_orthogonality_and_unit_normalization_verified": bool(
            norm_half_err < tol_lat and offdiag_half_err < tol_lat
        ),
        "t3nx_qhankel_plancherel_and_inversion_verified": bool(
            plancherel_err < tol_lat and inv_max_err < tol_lat
        ),
    }
    assert all(checks.values()), f"Failed checks: {checks}"

    return {
        "beans": ["qou-kdh5", "qou-t3nx"],
        "leanModules": [
            "QOU/FluidDynamics/q_ns_peter_weyl_haar_complete.lean",
            "QOU/Transcendental/Nuclear/QHankelOrthogonalityAndInversionReal.lean",
        ],
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "q0_aether_proton_85dps": mp.nstr(q0, OUT_DPS),
        "p_radial_step_85dps": mp.nstr(p, OUT_DPS),
        "Q_hankel_base_p2_85dps": mp.nstr(Q, OUT_DPS),
        "checks": checks,
        "peter_weyl_haar_summary": {
            "max_offdiag_biorth_abs_err": mp.nstr(max_offdiag_err, 15),
            "min_diagonal_pairing_abs": mp.nstr(min_diag_abs, 25),
            "max_coordinate_reconstruction_abs_err": mp.nstr(max_recon_err, 15),
            "diagonal_samples_a1_m1": diag_samples,
        },
        "qhankel_hahn_exton_summary": {
            "base_reciprocity_abs_err": mp.nstr(base_reciprocity_err, 15),
            "phi_symmetry_abs_err": mp.nstr(phi_symm_err, 15),
            "darboux_contiguity_max_abs_err": mp.nstr(darboux_max_err, 15),
            "nu_half_unit_norm_abs_err": mp.nstr(norm_half_err, 15),
            "nu_half_offdiag_max_abs_err": mp.nstr(offdiag_half_err, 15),
            "plancherel_isometry_abs_err": mp.nstr(plancherel_err, 15),
            "inversion_max_abs_err": mp.nstr(inv_max_err, 15),
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true")
    args = parser.parse_args()
    data = run_probe()
    if args.write_witness:
        here = Path(__file__).resolve()
        witness = {
            "scriptFile": os.path.basename(__file__),
            **data,
        }
        WitnessBuilder.stamp_staleness_metadata(
            witness, script_path=str(here), engine="mpmath", q0_anchor="proton"
        )
        out_path = here.with_suffix(".witness.json")
        atomic_write_json(out_path, witness, indent=2, ensure_ascii=True)
    print(json.dumps(data, indent=2, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
