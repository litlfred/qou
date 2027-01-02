#!/usr/bin/env python3
"""One nuclear density for the three radius-reading terms. See PREREGISTRATION.md (committed first).

Scope (a), Conditional comparison only. Nothing is wired; no production number changes. AME2020 is the
comparison boundary only and enters no statement called proved.

The production binding row reads R = c lambda_pi A^(1/3) with three different c: Coulomb q0^2, shell term 1,
Pauli ladder c_fcc. This probe re-scores every row with all three terms reading ONE convention:
V1..V3 a single shared c; V4 the one density D_A = FCC core (c_fcc) folded with the strand-pair Yukawa
(range lambda_pi/2), read as its exact Coulomb self-energy, its shell well, and its local-density Fermi energy.

Reproduce:
    PYTHONPATH=computations:tools/qou-substrate/python \
      nice -n 15 python3 -u computations/probes/one_density_three_radii/one_density_probe.py [VARIANT ...]
With variant names, computes only those and writes parts/<name>.json (run them as separate single-threaded
processes); without, reads the parts that exist, computes the rest, and writes the witness.
"""
from __future__ import annotations

import json
import math
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path.insert(0, str(REPO / "computations"))
sys.path.insert(0, str(HERE.parent / "surface_width_from_strands"))

import _path_bridge  # noqa: E402, F401
from mpmath import mp, mpf  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401

WORK_DPS = 50
set_compute_dps(WORK_DPS)

import coulomb_energy as ce  # noqa: E402
import nuclear_shell_term as nst  # noqa: E402
from pauli_ladder_conditional import ladder_shift, median, mean  # noqa: E402
from q_parameter import q_at  # noqa: E402
from surface_width_probe import selfenergy_ball_yukawa  # noqa: E402

MASS_TABLE = REPO / "computations/mass-table-comprehensive.witness.json"
T3D = REPO / "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json"
# A cached part is reused only if its inputs match the run that wrote it (issue #12961: the 2026-12-07 mass-table
# change left stale parts that a plain run silently reused). Witnesses are keyed on their payload, not their
# provenance stamps; code files on their bytes.
PART_WITNESSES = [MASS_TABLE, T3D, REPO / "computations/pauli-ladder-conditional.witness.json"]
PART_CODE = [REPO / "computations/nuclear_shell_term.py", REPO / "computations/coulomb_energy.py",
             REPO / "computations/pauli_ladder_conditional.py", Path(__file__).resolve()]


def _inputs_key() -> str:
    import hashlib
    h = hashlib.sha256()
    for f in PART_WITNESSES:
        d = json.loads(f.read_text())
        h.update(json.dumps(d.get("data", d), sort_keys=True, default=_mpfj).encode())
    for f in PART_CODE:
        h.update(f.read_bytes())
    return h.hexdigest()[:16]
AME = REPO / "computations/data/ame2020.json"
BANDS = [("A_2_to_16", 2, 16), ("A_17_to_56", 17, 56), ("A_57_to_150", 57, 150), ("A_151_plus", 151, 10_000)]
H = mpf(100)

Q0 = q_at(mp.dps)
C_FCC = mp.cbrt(mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mpf(3) / 2
LAM = ce.LAMBDA_BAR_PI_FM
A_YUK = mpf(1) / 2  # strand-pair range, in units of lambda_pi
ALPHA_HC = ce.alpha_em_hbar_c_mev_fm()


class ShellAtCell(nst.ShellTerm):
    """The production shell term with the ball radius, Fermi density and hbar*omega read at R = c lambda A^(1/3).

    c = 1 is production exactly. Everything else (Yukawa range lambda/2, spin-orbit, smoothing) is unchanged."""

    def __init__(self, m_nucleon_mev, q0, c):
        super().__init__(m_nucleon_mev, q0)
        self.c = float(c)  # float64-intentional (the shell term is float64; see nuclear_shell_term.py)
        lam_c = nst.LAM * self.c
        rho = 3.0 / (4.0 * math.pi * lam_c ** 3)
        kf = (3.0 * math.pi ** 2 * rho / 2.0) ** (1.0 / 3.0)
        self.e_fermi = self.hb2m * kf ** 2 / 2.0
        self._cm = mpf(repr(self.c))

    def hbar_omega(self, A):
        if A not in self._hw:
            hw = mpf(5) / 4 * mp.cbrt(mpf(3) / 2) * mpf(repr(self.hb2m)) / (ce.LAMBDA_BAR_PI_FM * self._cm) ** 2 / mp.cbrt(A)
            self._hw[A] = float(hw)  # float64-intentional
        return self._hw[A]

    def _grid(self, A, k=1):
        R = nst.LAM * self.c * A ** (1.0 / 3.0)
        Rb = R + 8 * nst.LAM
        n = int(Rb * nst.NGRID_PER_FM * k)
        h = Rb / (n + 1)
        return R, h, h * __import__("numpy").arange(1, n + 1)


def coulomb_ball(Z, A, c):
    """Production Coulomb (derived shapes) with the cell c in place of q0^2: exact 1/c scaling."""
    return mpf(ce.coulomb_energy_mev(Z, A)) * Q0 ** 2 / c


def coulomb_one_density(Z, A):
    """Exact self-energy of D_A: Z(Z-1) alpha hbar c * SE(R0, a)/lambda (R0, a in units of lambda)."""
    if Z < 2:
        return mpf(0)
    return Z * (Z - 1) * ALPHA_HC * selfenergy_ball_yukawa(C_FCC * mp.cbrt(A), A_YUK) / LAM


_SITE = {}


def coulomb_site_sum(Z, A):
    """Coulomb thread's site sum (PR 12624): Z(Z-1) S(A)/(A(A-1)) on the FCC ball at NN spacing (3/2) lambda_pi,
    Yukawa-smeared charges of range lambda_pi/2. Imported from the committed probe, not copied."""
    if Z < 2:
        return mpf(0)
    if A not in _SITE:
        sys.path.insert(0, str(HERE.parent / "coulomb_lattice_strand_sum"))
        import lattice_strand_sum_probe as LS  # sets the same 50 dps
        set_compute_dps(WORK_DPS)
        _SITE[A] = LS.S_sum(LS.pair_distances(A), mpf(3) / 2 * LAM, LAM * A_YUK, ALPHA_HC, mpf(1))
    return Z * (Z - 1) * _SITE[A] / (A * (A - 1))


_G = {}


def g_yukawa(A):
    """g(A) = (1/A) int rho (rho/rho_core)^(2/3) d^3r for D_A, rho/rho_core = folded profile (units of lambda).

    Certified ball integration (python-flint acb.integral), split at the core edge R where the profile changes form.
    The outer integral stops at R + 400 a: there the profile is below e^(-400)(mu R + 1)/(mu r), so the dropped tail of
    s^(5/3) r^2 is below 1e-280, far under the 50-digit working precision. Denominator exact: int s r^2 dr = R^3/3
    (the unit Yukawa fold preserves the integral)."""
    if A in _G:
        return _G[A]
    from flint import acb, arb, ctx
    ctx.dps = WORK_DPS + 10
    R = arb(mp.nstr(C_FCC * mp.cbrt(A), WORK_DPS + 10))
    mu = arb(2)  # 1/a, a = 1/2 in units of lambda
    c_in = (1 + mu * R) * (-(mu * R)).exp()
    p = acb(5) / 3

    def inside(r, _):
        # 1 - c sinh(mu r)/(mu r), with sinh(x)/x = sinc(i x) (analytic at r = 0)
        s_ = 1 - c_in * (acb(0, 1) * mu * r).sinc()
        return s_ ** p * r * r

    def outside(r, _):
        s_ = ((mu * R - 1) * (mu * (R - r)).exp() + (mu * R + 1) * (-mu * (R + r)).exp()) / (2 * mu * r)
        return s_ ** p * r * r

    tot = acb.integral(inside, 0, R) + acb.integral(outside, R, R + 200)
    num = mpf(tot.real.mid().str(WORK_DPS, radius=False))
    assert tot.real.rad() < arb("1e-40"), tot
    den = (C_FCC * mp.cbrt(A)) ** 3 / 3
    _G[A] = num / den
    return _G[A]


def main() -> int:
    mt = json.loads(MASS_TABLE.read_text())["data"]
    summ = mt["summary"]
    m_p = mpf(summ["m_p_pred_MeV"])
    m_n_model = (m_p + mpf(summ["m_n_pred_MeV"])) / 2
    rows = {}
    for r in mt["rows"]:
        if r.get("B_pred_MeV") is None or int(r["A"]) < 2:
            continue
        rows[(int(r["A"]), int(r["Z"]))] = (mpf(r["B_pred_MeV"]), mpf(r["E_C_corpus_MeV"] or 0), mpf(r["B_shell_MeV"] or 0))

    # Fermi energy at the FCC core density (the ladder's ruled value) and the a_kin at any cell c
    def eps_f_at(c):
        return (9 * mp.pi / 8) ** (mpf(2) / 3) * ce.HBAR_C_MEV_FM ** 2 / (2 * m_n_model * (c * LAM) ** 2)

    eps_fcc = eps_f_at(C_FCC)

    # shell terms
    shells = {"1": ShellAtCell(m_p, Q0, 1), "fcc": ShellAtCell(m_p, Q0, C_FCC), "q0sq": ShellAtCell(m_p, Q0, Q0 ** 2)}
    prod_shell = nst.ShellTerm(m_p, Q0)

    variants = {
        "Vf_production": dict(coul=lambda Z, A: coulomb_ball(Z, A, Q0 ** 2), shell="1", eps=lambda A: eps_fcc),
        "V1_one_c_fcc": dict(coul=lambda Z, A: coulomb_ball(Z, A, C_FCC), shell="fcc", eps=lambda A: eps_fcc),
        "V2_one_c_1": dict(coul=lambda Z, A: coulomb_ball(Z, A, mpf(1)), shell="1", eps=lambda A: eps_f_at(1)),
        "V3_one_c_q0sq": dict(coul=lambda Z, A: coulomb_ball(Z, A, Q0 ** 2), shell="q0sq", eps=lambda A: eps_f_at(Q0 ** 2)),
        "V4_one_density": dict(coul=coulomb_one_density, shell="fcc", eps=lambda A: eps_fcc * g_yukawa(A)),
        "V5_one_density_site_sum": dict(coul=coulomb_site_sum, shell="fcc", eps=lambda A: eps_fcc * g_yukawa(A)),
    }

    # sanity S1: production shell reproduced by ShellAtCell(c=1); S2 units scaling
    s1 = []
    for (A, Z) in [(16, 8), (56, 26), (208, 82)]:
        bp, ec, bs = rows[(A, Z)]
        b_pre = bp - bs
        s1.append(abs(shells["1"].delta_b(Z, A - Z, b_pre) - prod_shell.delta_b(Z, A - Z, b_pre)))
    s2 = abs(coulomb_ball(82, 208, C_FCC) / coulomb_ball(82, 208, Q0 ** 2) - Q0 ** 2 / C_FCC)
    s2k = abs(eps_f_at(C_FCC) / eps_f_at(1) - 1 / C_FCC ** 2)

    # AME comparison sets
    ame = json.loads(AME.read_text(), parse_float=str)["entries"]
    b_ame, meas_q, has_b = {}, {}, set()
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            has_b.add((a, z))
        if a >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None \
                and (a, z) in rows:
            b_ame[(a, z)] = mpf(str(e["binding_energy_total_keV"])) / 1000
        if a >= 2 and not e.get("beta_decay_energy_estimated") and e.get("beta_decay_energy_keV") is not None:
            q = mpf(str(e["beta_decay_energy_keV"])) / 1000
            if q > mpf("0.01"):
                meas_q[(a, z)] = q
    keys = sorted(b_ame)
    q_n = mpf(json.loads(T3D.read_text())["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    trans = sorted((a, z) for (a, z) in rows if (a, z + 1) in rows and (a, z) in meas_q
                   and (a, z) in has_b and (a, z + 1) in has_b)
    mirrors = sorted((a, z) for (a, z) in b_ame if a % 2 == 1 and (a, z + 1) in b_ame and a - z == z + 1)

    out = {"id": "one-density-three-radii", "prereg": "PREREGISTRATION.md", "engine": "mpmath 50 dps; shell term float64-intentional",
           "c_fcc": mp.nstr(C_FCC, 20), "q0_sq": mp.nstr(Q0 ** 2, 20), "lambda_pi_fm": mp.nstr(LAM, 15),
           "sanity": {"S1_shell_c1_equals_production_max_MeV": mp.nstr(max(s1), 5),
                      "S2_coulomb_scales_as_1_over_c": mp.nstr(s2, 5), "S2_a_kin_scales_as_1_over_c2": mp.nstr(s2k, 5)},
           "sets": {"binding": len(keys), "qbeta": len(trans), "mirror_T_half": len(mirrors)}, "variants": {}}
    print(json.dumps(out["sanity"], default=_mpfj), out["sets"], flush=True)

    only = [a for a in sys.argv[1:] if a in variants]
    parts = HERE / "parts"
    parts.mkdir(exist_ok=True)
    key = _inputs_key()
    for name, v in variants.items():
        part = parts / f"{name}.json"
        if only and name not in only:
            continue
        if not only and part.exists():
            cached = json.loads(part.read_text())
            if cached.pop("_inputs_key", None) == key:
                out["variants"][name] = cached
                continue
            print(name, "cached part is stale (inputs changed); recomputing", flush=True)
        B, Bl, shell_rms, ec208 = {}, {}, [], None
        sh = shells[v["shell"]]
        for (A, Z), (bp, ec, bs) in rows.items():
            b_strong = bp - bs + ec
            ecv = v["coul"](Z, A)
            b_pre = b_strong - ecv
            bsv = sh.delta_b(Z, A - Z, b_pre)
            B[(A, Z)] = b_pre + bsv
            Bl[(A, Z)] = B[(A, Z)] - ladder_shift(A - Z, Z, v["eps"](A))
            shell_rms.append((bsv - bs) ** 2)
            if (A, Z) == (208, 82):
                ec208 = ecv
            if name == "Vf_production":
                assert abs(B[(A, Z)] - bp) < mpf("2e-5"), (A, Z, B[(A, Z)], bp)
        res = {"E_C_208Pb_MeV": mp.nstr(ec208, 8), "shell_change_rms_MeV": mp.nstr(mp.sqrt(mean(shell_rms)), 6)}
        for lab, table in (("production_row", B), ("ladder_row", Bl)):
            errs = [abs(table[k] - b_ame[k]) / b_ame[k] for k in keys]
            res[f"binding_{lab}_mean_abs_pct"] = mp.nstr(mean(errs) * H, 6)
            res[f"binding_{lab}_median_abs_pct"] = mp.nstr(median(errs) * H, 6)
            res[f"binding_{lab}_signed_mean_pct_by_band"] = {
                n: mp.nstr(mean([(table[k] - b_ame[k]) / b_ame[k] for k in keys if lo <= k[0] <= hi]) * H, 5)
                for n, lo, hi in BANDS}
            qe = [abs(q_n + table[(a, z + 1)] - table[(a, z)] - meas_q[(a, z)]) / meas_q[(a, z)] for a, z in trans]
            res[f"qbeta_{lab}_median_abs_pct"] = mp.nstr(median(qe) * H, 6)
        merr, mrows = [], []
        for a, z in mirrors:
            split = b_ame[(a, z)] - b_ame[(a, z + 1)]
            d = v["coul"](z + 1, a) - v["coul"](z, a)
            merr.append(abs(d / split - 1))
            mrows.append({"A": a, "Z_lo": z, "err_pct": mp.nstr((d / split - 1) * H, 5)})
        res["mirror_median_abs_pct"] = mp.nstr(median(merr) * H, 6)
        res["mirror_median_abs_pct_A_ge_19"] = mp.nstr(median([e for (a, _), e in zip(mirrors, merr) if a >= 19]) * H, 6)
        res["mirror_rows"] = mrows
        if name in ("V4_one_density", "V5_one_density_site_sum"):
            gs = {A: g_yukawa(A) for A in sorted({k[0] for k in trans})}
            res["g_yukawa"] = {"min": mp.nstr(min(gs.values()), 8), "max": mp.nstr(max(gs.values()), 8),
                               "monotone_increasing": all(gs[x] < gs[y] for x, y in zip(sorted(gs), sorted(gs)[1:])),
                               "A_16_56_208": [mp.nstr(g_yukawa(A), 8) for A in (16, 56, 208)],
                               "a_eff_mean_on_qbeta_rows_MeV": mp.nstr(mean([eps_fcc * gs[a] / 3 for a, _ in trans]), 8)}
        out["variants"][name] = res
        _awj(part, {**res, "_inputs_key": key}, indent=1)
        print(name, {k: v_ for k, v_ in res.items() if k != "mirror_rows"}, flush=True)

    if only:
        return 0
    # Post-hoc diagnostic (not a preregistered variant): change ONLY the Coulomb term, keep the production shell
    # values and the production ladder, to split each variant's binding change into Coulomb and shell parts.
    diag = {}
    for name, coul in (("coulomb_ball_c_fcc", lambda Z, A: coulomb_ball(Z, A, C_FCC)),
                       ("coulomb_one_density", coulomb_one_density), ("coulomb_site_sum", coulomb_site_sum)):
        T = {k: bp + ec - coul(k[1], k[0]) for k, (bp, ec, bs) in rows.items()}
        errs = [abs(T[k] - b_ame[k]) / b_ame[k] for k in keys]
        qe = [abs(q_n + T[(a, z + 1)] - T[(a, z)] - meas_q[(a, z)]) / meas_q[(a, z)] for a, z in trans]
        diag[name] = {"binding_mean_abs_pct": mp.nstr(mean(errs) * H, 6),
                      "binding_signed_mean_pct_by_band": {
                          n: mp.nstr(mean([(T[k] - b_ame[k]) / b_ame[k] for k in keys if lo <= k[0] <= hi]) * H, 5)
                          for n, lo, hi in BANDS},
                      "qbeta_production_row_median_abs_pct": mp.nstr(median(qe) * H, 6)}
    out["diagnostic_coulomb_only_post_hoc"] = diag
    print("diagnostic", json.dumps(diag, default=_mpfj), flush=True)

    V = out["variants"]
    f = lambda n, k: mpf(V[n][k])  # noqa: E731
    out["predictions"] = {
        "P1_V1_binding_mean_worse_by_2pts": bool(f("V1_one_c_fcc", "binding_production_row_mean_abs_pct")
                                                 - f("Vf_production", "binding_production_row_mean_abs_pct") > 2),
        "P2_V4_mirror_below_V0_and_6pct": bool(f("V4_one_density", "mirror_median_abs_pct")
                                               < min(f("Vf_production", "mirror_median_abs_pct"), mpf(6))),
        "P3_V4_binding_mean_within_2pts_of_V0": bool(abs(f("V4_one_density", "binding_production_row_mean_abs_pct")
                                                     - f("Vf_production", "binding_production_row_mean_abs_pct")) <= 2),
        "P4_V4_ladder_qbeta_below_V0": bool(f("V4_one_density", "qbeta_ladder_row_median_abs_pct")
                                            < f("Vf_production", "qbeta_ladder_row_median_abs_pct")),
        "P5_g_in_0p6_1_increasing": bool(mpf(V["V4_one_density"]["g_yukawa"]["min"]) > mpf("0.6")
                                         and mpf(V["V4_one_density"]["g_yukawa"]["max"]) < 1
                                         and V["V4_one_density"]["g_yukawa"]["monotone_increasing"]),
        "P6_shell_change_c1_to_cfcc_rms_below_5MeV": bool(f("V1_one_c_fcc", "shell_change_rms_MeV") < 5),
    }
    out["predictions"]["P7_V5_mirror_below_V4_and_binding_within_3pts_of_V0"] = bool(
        f("V5_one_density_site_sum", "mirror_median_abs_pct") < f("V4_one_density", "mirror_median_abs_pct")
        and abs(f("V5_one_density_site_sum", "binding_production_row_mean_abs_pct")
                - f("Vf_production", "binding_production_row_mean_abs_pct")) <= 3)
    print(json.dumps(out["predictions"], indent=1, default=_mpfj))
    from qou_substrate.witness import q0_stamped
    out = q0_stamped(out, "proton")
    from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402 -- provenance stamp: the staleness gate needs scriptHash (bean qou-agvb)
    _awj(HERE / "one-density-three-radii.witness.json", _WB.stamp_staleness_metadata(out, script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
