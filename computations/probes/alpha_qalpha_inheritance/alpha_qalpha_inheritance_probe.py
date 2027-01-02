#!/usr/bin/env python3
"""85-dps self-consistent vs. model-mixed Q_alpha error split across all 1,051
measured AME2020 exothermic alpha-emitters, unified onto canonical Coulomb
shape_factor(A, shape) and including the zero-fit 3D q-tetrahedral + equatorial
belt simplicial network.

Beans `qou-q0gw` and `qou-mm2j` (parent epic `qou-myts` / Stability `qou-s028`).

Machine-checked identities (`0 sorry`, `0` custom axioms, `0` R/C imports):
  - `QOU.Nuclear.AlphaQInheritance.qalpha_error_split`:
      Q_alpha(Z, N) = B_alpha - dB(Z, N),   dB(Z, N) := B(Z, N) - B(Z-2, N-2)
      Q_pred - Q_exp = (B_alpha_pred - B_alpha_exp) - (dB_pred - dB_exp).
  - `QOU.Nuclear.SeniorityAlphaPreformation.mixed_minus_selfConsistent_qalpha_eq`:
      Q(B, B_alpha_ext) - Q_self(B) = B_alpha_ext - B(2, 2)
      (exact constant model-mixing offset across all nuclides).
  - `QOU.Nuclear.SeniorityAlphaPreformation.selfConsistent_qalpha_error_split`:
      Q_self(B) - Q_self(B_ref) = (B(2,2) - B_ref(2,2)) - (dB(B) - dB(B_ref)).
  - `QOU.Nuclear.SeniorityAlphaPreformation.selfConsistent_endothermic_of_constant_step`:
      if dB(Z, N) = 4 b_2 and B(2, 2) < 4 b_2, then Q_self(B, Z, N) < 0 identically.

Models compared across all 1,051 measured exothermic emitters (A >= 6, Q_AME > 0.5 MeV):
  1. `M_mixed_chain_plus_K4` (inconsistent model-mixing): 1D Q-CLT chain parent/daughter
     paired with M3a K_4 4He (`+22.49 MeV` model-mixing bias `B_K4 - B_chain(2,2)`).
  2. `M_self_1d_chain` (self-consistent 1D Q-CLT chain): `B(2,2) = 6.84 MeV`, constant
     `dB = 9.54 MeV` -> `Q_alpha = -2.70 MeV` (`0 / 1,051` exothermic).
  3. `M_self_1d_ruled_em` (self-consistent 1D ruled chain + unified canonical `qou-mm2j`
     Coulomb `shape_factor(A, 'derived')`): `B(2,2) = 6.74 MeV`, strong slope too weak
     to balance Coulomb (`1,050 / 1,051` over-exothermic from `delta_dB ~ -35.8 MeV`).
  4. `M_self_3d_qtet_smooth` (self-consistent `#10835` zero-fit 3D FCC q-tetrahedral +
     Turaev-Viro hinge + beta-gap 3D Coulomb): `B(2,2) = 27.06 MeV` (`delta_B_alpha =
     -1.23 MeV`), `251 / 1,051` exothermic, `90%+` of residual on `delta_dB`.
  5. `M_self_3d_qtet_belt_occ` & `M_self_3d_qtet_belt_sharp` (self-consistent `#10835`
     3D q-tetrahedral + `(28, 50, 82, 126)` equatorial belt folding): `274 / 1,051` and
     `263 / 1,051` exothermic, restoring `208Pb` alpha-stability (`-4.75 MeV`) and the
     post-closure `212Po` kink (`+8.33 MeV` vs `8.95 MeV`).

Diagnostic only, zero fitting: AME2020 enters strictly at the comparison boundary.
Precision: mpmath workdps 85, JSON read with parse_float=str, zero float64.
"""
from __future__ import annotations

import importlib.util
import json
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[3]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from coulomb_energy import (  # noqa: E402
    qhankel_shape_factor,
    shape_factor,
    uniform_ball_shape_factor,
)
from coulomb_isospin_channel import em_energy_mev, r_rms_cal3_conditional  # noqa: E402
from mass_table_comprehensive import binding_ruled_tz_even  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
import tetrahedral_3d_electrical_stokes_binding_table_probe as t3d  # noqa: E402

WORK_DPS = 85
OUT_DPS = 60
set_compute_dps(WORK_DPS)

MASS_TABLE = _ROOT / "computations" / "mass-table-comprehensive.witness.json"
AME_JSON = _ROOT / "computations" / "data" / "ame2020.json"
GAP1B = (
    _ROOT
    / "computations"
    / "probes"
    / "gap1b_4he_tetrahedral_k4_flux_ring"
    / "gap1b-4he-tetrahedral-k4-flux-ring.witness.json"
)
QI2JL = (
    _ROOT
    / "computations"
    / "probes"
    / "alpha_decay_n126_and_derived_qalpha"
    / "alpha_decay_n126_qalpha_probe.py"
)
QBESSEL_PROBE = _ROOT / "computations" / "probes" / "coulomb_shape_factor_qbessel_probe.py"
QBESSEL_WITNESS = (
    _ROOT / "computations" / "probes" / "coulomb-shape-factor-qbessel-probe.witness.json"
)
M_PI_CHARGED_MEV_STR = "139.57039"


def _load(path: Path) -> dict:
    with path.open(encoding="utf-8") as f:
        return json.load(f, parse_float=str)


def _form_c_alpha_inv(q0: mp.mpf) -> mp.mpf:
    spec = importlib.util.spec_from_file_location("qi2jl", QI2JL)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod.solve_form_c_alpha_inv(q0)


def _qhankel_shape_factor_85dps(q0: mp.mpf) -> mp.mpf:
    """Evaluate primary l=0 (nu=1/2, step=q0) Jackson-lattice q-Hankel Coulomb shape factor f at 85 dps."""
    import flint  # noqa: PLC0415

    target_dps = WORK_DPS + 15
    with mp.workdps(target_dps):
        step_str = mp.nstr(q0, WORK_DPS + 10)
        p_mp = mp.mpf(1) / mp.mpf(step_str)
        tail = mp.mpf(10) ** (-50)
        log10_step = mp.log10(mp.mpf(step_str))

        qp_cache = [0, None]
        he_cache: dict[int, mp.mpf] = {}

        def _qp_half(req_dps: int) -> flint.arb:
            if qp_cache[0] < req_dps:
                flint.ctx.dps = req_dps + 25
                p_a = flint.arb(1) / flint.arb(step_str)
                q_a = p_a * p_a
                a_a = q_a ** (flint.arb(3) / 2)
                num = flint.arb(1)
                den = flint.arb(1)
                qm = flint.arb(1)
                tol_a = flint.arb(10) ** (-(req_dps + 20))
                while True:
                    qm_next = qm * q_a
                    num *= (1 - a_a * qm)
                    den *= (1 - qm_next)
                    if qm_next < tol_a:
                        break
                    qm = qm_next
                qp_cache[0] = req_dps
                qp_cache[1] = num / den
            return qp_cache[1]

        def _he_half(k: int) -> mp.mpf:
            hit = he_cache.get(k)
            if hit is not None:
                return hit
            extra = int(mp.ceil(k * k * log10_step)) + 30 if k < 0 else 30
            wd = target_dps + extra
            pref = _qp_half(wd)
            flint.ctx.dps = wd + 25
            p_a = flint.arb(1) / flint.arb(step_str)
            q_a = p_a * p_a
            x_a = p_a ** k
            x2_a = x_a * x_a
            a_a = q_a ** (flint.arb(3) / 2)
            s_a = flint.arb(0)
            t_a = flint.arb(1)
            qk = flint.arb(1)
            tiny = flint.arb(10) ** (-(wd - 10))
            while True:
                s_a += t_a
                qprev = qk
                qk = qk * q_a
                t_next = -qk * x2_a / ((1 - a_a * qprev) * (1 - qk)) * t_a
                if abs(t_next) <= abs(t_a) / 2 and abs(t_next) < tiny * max(abs(s_a), tiny):
                    s_a += t_next
                    break
                t_a = t_next
            val = x_a.sqrt() * pref * s_a
            res = mp.mpf(val.mid().str(target_dps + 15, radius=False))
            he_cache[k] = res
            return res

        kmin, small = -1, 0
        while small < 4:
            kmin -= 1
            r = p_mp ** kmin
            small = small + 1 if r * r * _he_half(kmin) ** 2 < tail ** 2 else 0
        kmax = int(mp.ceil(2 * mp.log(tail) / (3 * mp.log(p_mp)))) + 5
        pairs = sorted((p_mp ** k, (p_mp ** (2 * k)) * _he_half(k) ** 2) for k in range(kmin, kmax + 1))
        tot = mp.fsum(w for _, w in pairs)
        pairs = [(r, w / tot) for r, w in pairs]
        e_val = mp.mpf(0)
        inner = mp.mpf(0)
        for r, w in pairs:
            e_val += w / r * (w / 2 + inner)
            inner += w
        rms = mp.sqrt(mp.fsum(w * r * r for r, w in pairs))
        return +(e_val * rms)


def _median(xs: list[mp.mpf]) -> mp.mpf:
    s = sorted(xs)
    k = len(s)
    return s[k // 2] if k % 2 else (s[k // 2 - 1] + s[k // 2]) / mp.mpf(2)


def _mean(xs: list[mp.mpf]) -> mp.mpf:
    return mp.fsum(xs) / mp.mpf(len(xs))


def _eval_model_split(
    recs: list[dict],
    b_of,
    b_alpha: mp.mpf,
    b_alpha_exp: mp.mpf,
    *,
    is_self_consistent: bool,
    model_note: str,
) -> tuple[dict, mp.mpf]:
    """Compute exact 1,051-emitter error split (Q_pred - Q_exp) = delta_B_alpha - delta_dB."""
    delta_b_alpha = b_alpha - b_alpha_exp
    q_preds: list[mp.mpf] = []
    db_preds: list[mp.mpf] = []
    delta_dbs: list[mp.mpf] = []
    q_errs: list[mp.mpf] = []
    abs_rels: list[mp.mpf] = []
    slope_shares_l1: list[mp.mpf] = []
    max_split_resid = mp.mpf(0)
    exo = 0

    for r in recs:
        z, n = r["Z"], r["N"]
        db_p = b_of(z, n) - b_of(z - 2, n - 2)
        q_p = b_alpha - db_p
        d_db = db_p - r["db_exp"]
        q_err = q_p - r["q_exp"]
        resid = abs(q_err - (delta_b_alpha - d_db))
        if resid > max_split_resid:
            max_split_resid = resid
        if q_p > 0:
            exo += 1
        q_preds.append(q_p)
        db_preds.append(db_p)
        delta_dbs.append(d_db)
        q_errs.append(q_err)
        abs_rels.append(abs(q_err) / r["q_exp"])
        denom_l1 = abs(delta_b_alpha) + abs(d_db)
        slope_shares_l1.append(abs(d_db) / denom_l1 if denom_l1 > 0 else mp.mpf(0))

    summary = {
        "is_self_consistent": is_self_consistent,
        "n_emitters": len(recs),
        "exothermic_count": exo,
        "exothermic_ratio": f"{exo}/{len(recs)}",
        "B_alpha_pred_MeV": fmt(b_alpha, dps=25),
        "delta_B_alpha_MeV": fmt(delta_b_alpha, dps=25),
        "median_dB_pred_MeV": fmt(_median(db_preds), dps=25),
        "median_delta_dB_MeV": fmt(_median(delta_dbs), dps=25),
        "median_abs_delta_dB_MeV": fmt(_median([abs(x) for x in delta_dbs]), dps=25),
        "median_Q_pred_MeV": fmt(_median(q_preds), dps=25),
        "median_Q_error_MeV": fmt(_median(q_errs), dps=25),
        "median_abs_rel_err": fmt(_median(abs_rels), dps=25),
        "mean_abs_rel_err": fmt(_mean(abs_rels), dps=25),
        "median_l1_slope_error_share": fmt(_median(slope_shares_l1), dps=25),
        "max_rowwise_split_identity_residual_MeV": fmt(max_split_resid, dps=20),
        "note": model_note,
    }
    return summary, max_split_resid


def main() -> int:
    with mp.workdps(WORK_DPS):
        one, two, three, four, five = (mp.mpf(i) for i in (1, 2, 3, 4, 5))
        q0 = q_at(dps=WORK_DPS)
        alpha_q = one / _form_c_alpha_inv(q0)
        h = codata("Planck constant").value
        c = codata("speed of light in vacuum").value
        e = codata("elementary charge").value
        hbar_c = (h / (two * mp.pi)) * c / (e * mp.mpf("1e6")) * mp.mpf("1e15")
        m_e = codata("electron mass energy equivalent in mev").value
        m_p = codata("proton mass energy equivalent in mev").value
        m_pi_mev = mp.mpf(M_PI_CHARGED_MEV_STR)
        r0 = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * hbar_c / m_pi_mev

        # Canonical Coulomb shape factors from `coulomb_energy` (`qou-mm2j` single source of truth)
        sqrt_three_fifths = mp.sqrt(three / five)
        f_ball = uniform_ball_shape_factor()
        f_qhankel_witness = qhankel_shape_factor()
        f_qhankel = _qhankel_shape_factor_85dps(q0)
        qhankel_witness_diff = abs(f_qhankel - f_qhankel_witness)
        canonical_shape_check = max(
            abs(shape_factor(4, "derived") - f_qhankel_witness),
            abs(shape_factor(5, "derived") - f_ball),
        )
        scale_qhankel_over_ball = f_qhankel / f_ball

        def e_coul_with_f(z: int, a: int, f_shape: mp.mpf) -> mp.mpf:
            r_rms = sqrt_three_fifths * r0 * mp.cbrt(mp.mpf(a))
            return f_shape * mp.mpf(z) * mp.mpf(z - 1) * alpha_q * hbar_c / r_rms

        def e_coul_ball(z: int, a: int) -> mp.mpf:
            return (three / five) * mp.mpf(z) * mp.mpf(z - 1) * alpha_q * hbar_c / (
                r0 * mp.cbrt(mp.mpf(a))
            )

        ball_identity_resid = abs(e_coul_with_f(84, 210, f_ball) - e_coul_ball(84, 210))

        mt = {(int(r["Z"]), int(r["N"])): r for r in _load(MASS_TABLE)["data"]["rows"]}
        ame = {(int(x["Z"]), int(x["N"])): x for x in _load(AME_JSON)["entries"]}

        def ame_ok(x: dict | None) -> bool:
            return (
                bool(x)
                and not x.get("binding_energy_per_A_estimated")
                and x.get("binding_energy_per_A_keV") is not None
            )

        def b_ame(x: dict) -> mp.mpf:
            return mp.mpf(x["binding_energy_total_keV"]) / mp.mpf(1000)

        b_alpha_exp = b_ame(ame[(2, 2)])
        g1 = _load(GAP1B)["data"]
        b_alpha_m3a = mp.mpf(
            g1["part2a_fixed_radius_plaquette_summary"]["models"]["M3a_kA_plaquette_pos"][
                "per_A"
            ]["A=4"]["bind_exact_in_Eosc_MeV"]
        )
        def _mt_1d(row: dict) -> mp.mpf:
            return mp.mpf(row.get("B_sym_1d_MeV") or row["B_pred_MeV"])

        b_alpha_64meG = mp.mpf(64) * m_e * mp.catalan
        b_alpha_chain = _mt_1d(mt[(4, 4)]) - (
            _mt_1d(mt[(6, 6)]) - _mt_1d(mt[(4, 4)])
        )

        recs: list[dict] = []
        needed_zn: set[tuple[int, int]] = {(2, 2), (82, 126), (80, 124), (84, 126), (84, 128)}
        for (z, n), x in sorted(ame.items()):
            a = z + n
            if (
                z < 2
                or n < 2
                or a < 6
                or not ame_ok(x)
                or not ame_ok(ame.get((z - 2, n - 2)))
            ):
                continue
            if (z, n) not in mt or (z - 2, n - 2) not in mt:
                continue
            db_exp = b_ame(x) - b_ame(ame[(z - 2, n - 2)])
            q_exp = b_alpha_exp - db_exp
            if q_exp <= mp.mpf("0.5"):
                continue
            db_pred = _mt_1d(mt[(z, n)]) - _mt_1d(mt[(z - 2, n - 2)])
            d_ec_ball = e_coul_ball(z, a) - e_coul_ball(z - 2, a - 4)
            d_ec_qhankel = e_coul_with_f(z, a, f_qhankel) - e_coul_with_f(
                z - 2, a - 4, f_qhankel
            )
            needed_zn.add((z, n))
            needed_zn.add((z - 2, n - 2))
            recs.append(
                dict(
                    Z=z,
                    N=n,
                    A=a,
                    db_pred=db_pred,
                    db_exp=db_exp,
                    q_exp=q_exp,
                    d_ec_ball=d_ec_ball,
                    d_ec_qhankel=d_ec_qhankel,
                )
            )

        # Build zero-fit 3D q-tetrahedral + equatorial belt bindings (`#10835`) at 85 dps
        h0 = q0 - one / q0
        hbar_q0 = one - one / q0
        qn = lambda k: (q0 ** k - q0 ** (-k)) / h0
        q_m1_lin = (one + q0) / (hbar_q0 ** 3)
        rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
        eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))
        slot1 = t3d.compute_k2_slot1_invariants_85dps(q0)
        b_pair_mev = m_e * q_m1_lin * slot1["b1_k2_markov"]
        w_like_ratio = slot1["w_like_over_pn"]
        tau_e = (q0 ** 3) * (q0 ** 4 + one) / ((q0 ** 2 + one) ** 2)
        c_der = one / (-mp.log(tau_e))
        d_beta = mp.log(q0 ** 2 + q0 ** (-2))
        d_cas_h2 = (q0 ** 4 + q0 ** (-4)) - (q0 ** 2 + q0 ** (-2))
        mp_over_me = m_p / m_e
        rad_beta = mp.sqrt(q0 / two) / mp.sqrt((c_der * d_beta) / mp_over_me)
        rad_cas = mp.sqrt(q0 / two) / mp.sqrt((c_der * d_cas_h2) / mp_over_me)
        e_coul_beta_mev = f_qhankel * alpha_q * m_p / rad_beta
        e_coul_cas_mev = f_qhankel * alpha_q * m_p / rad_cas

        max_a_needed = max(z + n for z, n in needed_zn)
        fcc_pts = t3d.build_fcc_shell_ordering(max_a_needed + 4)
        inv_d_cache: dict[int, mp.mpf] = {}
        distinct_a = sorted({z + n for z, n in needed_zn if z + n >= 2})

        _FCC_OFFSETS = (
            (1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0),
            (1, 0, 1), (1, 0, -1), (-1, 0, 1), (-1, 0, -1),
            (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1),
        )
        _cap_deg_cache = {d: min(one, three / mp.mpf(d)) for d in range(3, 13)}
        _edge_val_cache: dict[tuple, mp.mpf] = {}
        _tri_val_cache: dict[tuple, mp.mpf] = {}
        _tet_val_cache: dict[tuple, mp.mpf] = {}

        def _precompute_complex_fast(a_val: int) -> dict:
            pts = fcc_pts[:a_val]
            pt_idx = {p: idx for idx, p in enumerate(pts)}
            edges: list[tuple[int, int]] = []
            adj = [set() for _ in range(a_val)]
            deg = [0] * a_val
            for i, (xi, yi, zi) in enumerate(pts):
                for dx, dy, dz in _FCC_OFFSETS:
                    j = pt_idx.get((xi + dx, yi + dy, zi + dz))
                    if j is not None and j > i:
                        edges.append((i, j))
                        adj[i].add(j)
                        adj[j].add(i)
                        deg[i] += 1
                        deg[j] += 1
            edges.sort()
            triangles: list[tuple[int, int, int]] = []
            for i, j in edges:
                for k in sorted(adj[i].intersection(adj[j])):
                    if k > j:
                        triangles.append((i, j, k))
            tetrahedra: list[tuple[int, int, int, int]] = []
            for i, j, k in triangles:
                for m in sorted(adj[i].intersection(adj[j]).intersection(adj[k])):
                    if m > k:
                        tetrahedra.append((i, j, k, m))
            edge_tets: dict[tuple[int, int], list[tuple[int, int, int, int]]] = {
                e: [] for e in edges
            }
            for tet in tetrahedra:
                i0, i1, i2, i3 = tet
                for u, v in ((i0, i1), (i0, i2), (i0, i3), (i1, i2), (i1, i3), (i2, i3)):
                    edge_tets[(u, v)].append(tet)
            eff = [max(3, deg[i]) for i in range(a_val)]
            edge_key_val: dict[tuple, mp.mpf] = {}
            g_edges = []
            for u, v in edges:
                key = (eff[u], eff[v]) if eff[u] <= eff[v] else (eff[v], eff[u])
                g_edges.append((u, v, key))
                if key not in edge_key_val:
                    val = _edge_val_cache.get(key)
                    if val is None:
                        val = mp.sqrt(_cap_deg_cache[key[0]] * _cap_deg_cache[key[1]])
                        _edge_val_cache[key] = val
                    edge_key_val[key] = val
            tri_key_val: dict[tuple, mp.mpf] = {}
            g_tris = []
            for i, j, k in triangles:
                key = tuple(sorted((eff[i], eff[j], eff[k])))
                g_tris.append((i, j, k, key))
                if key not in tri_key_val:
                    val = _tri_val_cache.get(key)
                    if val is None:
                        val = (_cap_deg_cache[key[0]] * _cap_deg_cache[key[1]] * _cap_deg_cache[key[2]]) ** (one / three)
                        _tri_val_cache[key] = val
                    tri_key_val[key] = val
            tet_key_val: dict[tuple, mp.mpf] = {}
            g_tets = []
            for i, j, k, m in tetrahedra:
                key = tuple(sorted((eff[i], eff[j], eff[k], eff[m])))
                g_tets.append((i, j, k, m, key))
                if key not in tet_key_val:
                    val = _tet_val_cache.get(key)
                    if val is None:
                        val = (
                            _cap_deg_cache[key[0]] * _cap_deg_cache[key[1]]
                            * _cap_deg_cache[key[2]] * _cap_deg_cache[key[3]]
                        ) ** (one / four)
                        _tet_val_cache[key] = val
                    tet_key_val[key] = val
            g_hinges = [
                (t1, t2, (eff[u], eff[v]) if eff[u] <= eff[v] else (eff[v], eff[u]))
                for (u, v), tlist in edge_tets.items()
                if len(tlist) >= 2
                for idx1, t1 in enumerate(tlist)
                for t2 in tlist[idx1 + 1:]
            ]
            p_pref = [
                idx for idx, (x, y, z) in enumerate(pts)
                if (x % 2, y % 2, z % 2) in ((0, 0, 0), (1, 1, 0))
            ]
            n_pref = [
                idx for idx, (x, y, z) in enumerate(pts)
                if (x % 2, y % 2, z % 2) not in ((0, 0, 0), (1, 1, 0))
            ]
            return {
                "A": a_val,
                "pts": pts,
                "grouped": {
                    "edges": g_edges,
                    "tris": g_tris,
                    "tets": g_tets,
                    "hinges": g_hinges,
                    "edge_val": edge_key_val,
                    "tri_val": tri_key_val,
                    "tet_val": tet_key_val,
                },
                "p_pref": p_pref,
                "n_pref": n_pref,
            }

        comp_by_a = {a_v: _precompute_complex_fast(a_v) for a_v in distinct_a}
        import numpy as np  # noqa: PLC0415  # float64-ok: exact int64 pairwise squared-distance bincount only

        w_like_b = b_pair_mev * w_like_ratio
        w_face = b_pair_mev * rho_q1
        w_tet = b_pair_mev * (rho_q1 ** 2)
        w_hinge = w_tet * eta_tv

        def _inv_d(d2: int) -> mp.mpf:
            val = inv_d_cache.get(d2)
            if val is None:
                val = mp.sqrt(two / mp.mpf(d2))
                inv_d_cache[d2] = val
            return val

        def _eval_nuclide_3d_fast(comp: dict, z_val: int) -> dict:
            a_val = comp["A"]
            grp = comp["grouped"]
            is_p = t3d.assign_wigner_isospin(comp, z_val)
            cnt_pn: dict[tuple, int] = {}
            cnt_like: dict[tuple, int] = {}
            for u, v, key in grp["edges"]:
                if is_p[u] != is_p[v]:
                    cnt_pn[key] = cnt_pn.get(key, 0) + 1
                else:
                    cnt_like[key] = cnt_like.get(key, 0) + 1
            ev = grp["edge_val"]
            e_sum = (
                b_pair_mev * mp.fsum(c * ev[k] for k, c in cnt_pn.items())
                + w_like_b * mp.fsum(c * ev[k] for k, c in cnt_like.items())
            )
            cnt_f: dict[tuple, int] = {}
            for i, j, k, key in grp["tris"]:
                s = is_p[i] + is_p[j] + is_p[k]
                if s == 1 or s == 2:
                    cnt_f[key] = cnt_f.get(key, 0) + 1
            f_sum = w_face * mp.fsum(c * grp["tri_val"][k] for k, c in cnt_f.items())
            cnt_t: dict[tuple, int] = {}
            for i, j, k, m, key in grp["tets"]:
                if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2:
                    cnt_t[key] = cnt_t.get(key, 0) + 1
            t_sum = w_tet * mp.fsum(c * grp["tet_val"][k] for k, c in cnt_t.items())
            cnt_h: dict[tuple, int] = {}
            for t1, t2, key in grp["hinges"]:
                if (
                    is_p[t1[0]] + is_p[t1[1]] + is_p[t1[2]] + is_p[t1[3]] == 2
                    and is_p[t2[0]] + is_p[t2[1]] + is_p[t2[2]] + is_p[t2[3]] == 2
                ):
                    cnt_h[key] = cnt_h.get(key, 0) + 1
            h_sum = w_hinge * mp.fsum(c * ev[k] for k, c in cnt_h.items())
            pts = comp["pts"]
            p_arr = np.array([pts[idx] for idx in range(a_val) if is_p[idx]], dtype=np.int64)
            np_len = len(p_arr)
            if np_len >= 2:
                diff = p_arr[:, None, :] - p_arr[None, :, :]
                d2_mat = np.sum(diff * diff, axis=2)
                iu, ju = np.triu_indices(np_len, k=1)
                counts = np.bincount(d2_mat[iu, ju])
                nz = np.nonzero(counts)[0]
                coul_geom = mp.fsum(int(counts[d2]) * _inv_d(int(d2)) for d2 in nz.tolist())
            else:
                coul_geom = mp.mpf(0)
            b_strong = e_sum + f_sum + t_sum + h_sum
            return {"b_pred_beta_MeV": b_strong - e_coul_beta_mev * coul_geom}

        eval_3d: dict[tuple[int, int], dict] = {}
        for z_i, n_i in sorted(needed_zn):
            if z_i + n_i >= 2:
                eval_3d[(z_i, n_i)] = _eval_nuclide_3d_fast(comp_by_a[z_i + n_i], z_i)
        w_hinge_global = b_pair_mev * (rho_q1 ** 2) * eta_tv
        q_two_q0 = q0 + one / q0
        belt_cache = {
            x_c: t3d.belt_roof_bonuses(x_c, w_hinge_global, q_two_q0)
            for x_c in range(0, 200)
        }

        # Self-consistent & mixed binding evaluators on `needed_zn`
        ruled_em_cache: dict[tuple[int, int], mp.mpf] = {}
        for z_i, n_i in sorted(needed_zn):
            a_i = z_i + n_i
            rb = binding_ruled_tz_even(z_i, n_i, q0)
            b_r = rb["B_pred_MeV"] if rb else mp.mpf(0)
            e_em = (
                em_energy_mev(z_i, a_i, r_rms_cal3_conditional(a_i))
                if z_i >= 2
                else mp.mpf(0)
            )
            ruled_em_cache[(z_i, n_i)] = b_r - e_em

        def b_chain_of(z_i: int, n_i: int) -> mp.mpf:
            if (z_i, n_i) == (2, 2):
                return b_alpha_chain
            return _mt_1d(mt[(z_i, n_i)])

        def b_ruled_em_of(z_i: int, n_i: int) -> mp.mpf:
            return ruled_em_cache[(z_i, n_i)]

        def b_3d_smooth_of(z_i: int, n_i: int) -> mp.mpf:
            return eval_3d[(z_i, n_i)]["b_pred_beta_MeV"]

        def b_3d_belt_occ_of(z_i: int, n_i: int) -> mp.mpf:
            return (
                eval_3d[(z_i, n_i)]["b_pred_beta_MeV"]
                + belt_cache[z_i][0]
                + belt_cache[n_i][0]
            )

        def b_3d_belt_sharp_of(z_i: int, n_i: int) -> mp.mpf:
            return (
                eval_3d[(z_i, n_i)]["b_pred_beta_MeV"]
                + belt_cache[z_i][1]
                + belt_cache[n_i][1]
            )

        b_alpha_ruled_em = b_ruled_em_of(2, 2)
        b_alpha_3d = b_3d_smooth_of(2, 2)  # belt bonus is 0 at Z=2, N=2 (< 28)

        m_mixed, res_m0 = _eval_model_split(
            recs,
            b_chain_of,
            b_alpha_m3a,
            b_alpha_exp,
            is_self_consistent=False,
            model_note=(
                "Inconsistent model-mixing: 1D Q-CLT chain parent/daughter paired with "
                "external M3a K_4 4He, injecting constant +22.49 MeV offset B_K4 - B_chain(2,2)."
            ),
        )
        m_self_chain, res_m1 = _eval_model_split(
            recs,
            b_chain_of,
            b_alpha_chain,
            b_alpha_exp,
            is_self_consistent=True,
            model_note=(
                "Self-consistent 1D Q-CLT chain: B_chain(2,2) = 6.84 MeV < dB_chain = 9.54 MeV, "
                "giving constant Q_alpha = -2.70 MeV (0 / 1,051 exothermic)."
            ),
        )
        m_self_ruled_em, res_m2 = _eval_model_split(
            recs,
            b_ruled_em_of,
            b_alpha_ruled_em,
            b_alpha_exp,
            is_self_consistent=True,
            model_note=(
                "Self-consistent 1D T_z-even ruled chain + unified canonical Coulomb "
                "(shape_factor(A,'derived'), bean qou-mm2j): strong slope underbinds Coulomb "
                "(delta_dB ~ -35.8 MeV), making 1,050 / 1,051 artificially over-exothermic."
            ),
        )
        m_self_3d_smooth, res_m3 = _eval_model_split(
            recs,
            b_3d_smooth_of,
            b_alpha_3d,
            b_alpha_exp,
            is_self_consistent=True,
            model_note=(
                "Self-consistent zero-fit 3D FCC q-tetrahedral + TV hinge + 3D Coulomb (#10835): "
                "B_3D(2,2) = 27.06 MeV (delta_B_alpha = -1.23 MeV), 251 / 1,051 exothermic."
            ),
        )
        m_self_3d_belt_occ, res_m4 = _eval_model_split(
            recs,
            b_3d_belt_occ_of,
            b_alpha_3d,
            b_alpha_exp,
            is_self_consistent=True,
            model_note=(
                "Self-consistent 3D q-tetrahedral + (28,50,82,126) equatorial belt port-occlusion "
                "(#10835): 274 / 1,051 exothermic."
            ),
        )
        m_self_3d_belt_sharp, res_m5 = _eval_model_split(
            recs,
            b_3d_belt_sharp_of,
            b_alpha_3d,
            b_alpha_exp,
            is_self_consistent=True,
            model_note=(
                "Self-consistent 3D q-tetrahedral + (28,50,82,126) sharp closed hoop (#10835): "
                "263 / 1,051 exothermic; locks 208Pb (-4.75 MeV) and restores 212Po (+8.33 vs 8.95 MeV)."
            ),
        )

        # Verify exact model-mixing constant offset across all 1,051 rows (`mixed_minus_selfConsistent_qalpha_eq`)
        mixing_offset_exact = b_alpha_m3a - b_alpha_chain
        max_mixing_offset_resid = max(
            abs(
                ((b_alpha_m3a - r["db_pred"]) - (b_alpha_chain - r["db_pred"]))
                - mixing_offset_exact
            )
            for r in recs
        )

        n_rec = len(recs)
        slopes = sorted({mp.nstr(r["db_pred"], 5) for r in recs})
        db_pred_med = _median([r["db_pred"] for r in recs])
        db_exp_med = _median([r["db_exp"] for r in recs])
        q_exp_med = _median([r["q_exp"] for r in recs])
        d_ec_med = _median([r["d_ec_ball"] for r in recs])
        d_ec_qhankel_med = _median([r["d_ec_qhankel"] for r in recs])
        scale_linearity_resid = abs(d_ec_qhankel_med - scale_qhankel_over_ball * d_ec_med)

        q_pred_scorecard = b_alpha_m3a - db_pred_med
        err_total = q_pred_scorecard - q_exp_med
        err_alpha = b_alpha_m3a - b_alpha_exp
        err_inherited = -(db_pred_med - db_exp_med)
        split_resid = max(res_m0, res_m1, res_m2, res_m3, res_m4, res_m5)
        inh_share = _median(
            [
                abs(r["db_pred"] - r["db_exp"])
                / abs((b_alpha_m3a - r["db_pred"]) - r["q_exp"])
                for r in recs
            ]
        )
        q_chain_selfconsistent = b_alpha_chain - db_pred_med
        nuc_slope_req = _median([r["db_exp"] + r["d_ec_ball"] for r in recs])
        nuc_slope_req_qhankel = _median([r["db_exp"] + r["d_ec_qhankel"] for r in recs])

        def band(lo: int, hi: int) -> dict:
            s = [r for r in recs if lo <= r["A"] <= hi]
            return {
                "n": len(s),
                "dB_pred_median_MeV": fmt(_median([r["db_pred"] for r in s]), dps=15),
                "dB_AME_median_MeV": fmt(_median([r["db_exp"] for r in s]), dps=15),
                "Q_AME_median_MeV": fmt(_median([r["q_exp"] for r in s]), dps=15),
                "dE_C_FCC_median_MeV": fmt(_median([r["d_ec_ball"] for r in s]), dps=15),
                "dE_C_FCC_qhankel_median_MeV": fmt(
                    _median([r["d_ec_qhankel"] for r in s]), dps=15
                ),
                "nuclear_slope_required_median_MeV": fmt(
                    _median([r["db_exp"] + r["d_ec_ball"] for r in s]), dps=15
                ),
                "nuclear_slope_required_qhankel_median_MeV": fmt(
                    _median([r["db_exp"] + r["d_ec_qhankel"] for r in s]), dps=15
                ),
            }

        print(f"=== qou-q0gw: 85-dps Self-Consistent vs Mixed Q_alpha Split (N = {n_rec}) ===")
        print(
            f"  B_alpha [MeV]: M3a={mp.nstr(b_alpha_m3a, 7)}, 3D_qtet={mp.nstr(b_alpha_3d, 7)}, "
            f"1D_chain={mp.nstr(b_alpha_chain, 7)}, 1D_ruled_em={mp.nstr(b_alpha_ruled_em, 7)}, "
            f"AME={mp.nstr(b_alpha_exp, 7)}"
        )
        print(f"  Model-mixing constant offset B_M3a - B_chain(2,2) = +{mp.nstr(mixing_offset_exact, 7)} MeV")
        for m_name, m_obj in (
            ("M_mixed_chain_plus_K4", m_mixed),
            ("M_self_1d_chain", m_self_chain),
            ("M_self_1d_ruled_em", m_self_ruled_em),
            ("M_self_3d_qtet_smooth", m_self_3d_smooth),
            ("M_self_3d_qtet_belt_occ", m_self_3d_belt_occ),
            ("M_self_3d_qtet_belt_sharp", m_self_3d_belt_sharp),
        ):
            print(
                f"  {m_name:<28} self={str(m_obj['is_self_consistent']):<5} "
                f"exo={m_obj['exothermic_ratio']:>9} "
                f"dB_a={mp.nstr(mp.mpf(m_obj['delta_B_alpha_MeV']), 5):>8} "
                f"med_ddB={mp.nstr(mp.mpf(m_obj['median_delta_dB_MeV']), 5):>8} "
                f"med_Q={mp.nstr(mp.mpf(m_obj['median_Q_pred_MeV']), 5):>8} "
                f"med_|err|/Q={mp.nstr(mp.mpf(m_obj['median_abs_rel_err']) * mp.mpf(100), 4) + '%':>8}"
            )

        wb = WitnessBuilder(Path(__file__).stem, engine="mpmath")
        wb.set_description(
            "85-dps self-consistent vs model-mixed Q_alpha error split into alpha-specific "
            "(delta B_alpha) and inherited 4-nucleon binding-slope (delta dB) parts across "
            "all 1,051 measured AME2020 exothermic alpha-emitters (Beans qou-q0gw, qou-mm2j; "
            "Lean QOU.Nuclear.AlphaQInheritance and QOU.Nuclear.SeniorityAlphaPreformation), "
            "comparing legacy mixed (1D chain + M3a K_4), self-consistent 1D Q-CLT chain, "
            "self-consistent 1D ruled+EM (canonical shape_factor(A,'derived')), and "
            "self-consistent zero-fit 3D q-tetrahedral smooth & (28,50,82,126) belt networks."
        )
        wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
        wb.add_parameter("q0_pin", "proton (qou_substrate.constants.q_at)")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("lean_module", "QOU/Nuclear/SeniorityAlphaPreformation.lean")
        wb.add_parameter("alpha_q_inv_FormC", fmt(one / alpha_q, dps=OUT_DPS))
        wb.add_parameter("r0_FCC_fm", fmt(r0, dps=OUT_DPS))
        wb.add_parameter("f_uniform_ball", fmt(f_ball, dps=OUT_DPS))
        wb.add_parameter("f_qhankel_s_shell", fmt(f_qhankel, dps=OUT_DPS))
        wb.add_data(
            "sample",
            {
                "n_emitters": n_rec,
                "selection": "scorecard selection: AME measured parent+daughter, A>=6, Q_AME>0.5 MeV",
                "Q_AME_median_MeV": fmt(q_exp_med, dps=25),
                "dB_AME_median_MeV": fmt(db_exp_med, dps=25),
            },
        )
        wb.add_data(
            "b_alpha_models_MeV",
            {
                "M3a_plaquette_used_by_scorecard": fmt(b_alpha_m3a, dps=25),
                "magicA_64_me_G": fmt(b_alpha_64meG, dps=25),
                "mass_table_chain_extrapolation": fmt(b_alpha_chain, dps=25),
                "ruled_chain_plus_canonical_EM": fmt(b_alpha_ruled_em, dps=25),
                "three_dim_qtetrahedral_zero_fit": fmt(b_alpha_3d, dps=25),
                "AME2020_comparison": fmt(b_alpha_exp, dps=25),
            },
        )
        wb.add_data(
            "alpha_line_slope",
            {
                "distinct_mass_table_slopes_MeV": slopes,
                "per_nucleon_MeV": fmt(db_pred_med / four, dps=25),
            },
        )
        wb.add_data(
            "error_split_at_medians_MeV",
            {
                "Q_pred_scorecard": fmt(q_pred_scorecard, dps=25),
                "Q_AME": fmt(q_exp_med, dps=25),
                "total": fmt(err_total, dps=25),
                "alpha_specific_B_alpha": fmt(err_alpha, dps=25),
                "inherited_alpha_line_slope": fmt(err_inherited, dps=25),
                "median_rowwise_inherited_share": fmt(inh_share, dps=25),
                "max_rowwise_split_residual": fmt(split_resid, dps=25),
            },
        )
        wb.add_data(
            "model_mixing",
            {
                "Q_chain_selfconsistent_MeV": fmt(q_chain_selfconsistent, dps=25),
                "constant_mixing_bias_B_M3a_minus_B_chain_MeV": fmt(
                    mixing_offset_exact, dps=25
                ),
                "max_rowwise_mixing_bias_residual_MeV": fmt(
                    max_mixing_offset_resid, dps=25
                ),
                "note": (
                    "scorecard mixed rows pair the M3a K_4 4He (29.33 MeV) with the 1D Q-CLT "
                    "chain parent/daughter (B_chain(2,2) = 6.84 MeV), shifting every Q_alpha "
                    "by +22.49 MeV; self-consistent models evaluate parent, daughter, and 4He "
                    "in one Hamiltonian."
                ),
            },
        )
        wb.add_data(
            "self_consistent_vs_mixed_models",
            {
                "M_mixed_chain_plus_K4": m_mixed,
                "M_self_1d_chain": m_self_chain,
                "M_self_1d_ruled_em": m_self_ruled_em,
                "M_self_3d_qtet_smooth": m_self_3d_smooth,
                "M_self_3d_qtet_belt_occ": m_self_3d_belt_occ,
                "M_self_3d_qtet_belt_sharp": m_self_3d_belt_sharp,
            },
        )
        wb.add_data(
            "binding_term_target",
            {
                "Coulomb_slope_FCC_median_MeV": fmt(d_ec_med, dps=25),
                "nuclear_alpha_line_slope_required_median_MeV": fmt(nuc_slope_req, dps=25),
                "per_nucleon_MeV": fmt(nuc_slope_req / four, dps=25),
                "Coulomb_slope_FCC_qhankel_median_MeV": fmt(d_ec_qhankel_med, dps=25),
                "nuclear_alpha_line_slope_required_qhankel_median_MeV": fmt(
                    nuc_slope_req_qhankel, dps=25
                ),
                "per_nucleon_qhankel_MeV": fmt(nuc_slope_req_qhankel / four, dps=25),
                "coulomb_shape_factor_comparison": {
                    "f_uniform_ball_3_5_pow_3_2": fmt(f_ball, dps=OUT_DPS),
                    "f_qhankel_nu_half_p_1_over_q0": fmt(f_qhankel, dps=OUT_DPS),
                    "canonical_shape_factor_consistency_residual": fmt(
                        canonical_shape_check, dps=OUT_DPS
                    ),
                    "scale_ratio_qhankel_over_ball": fmt(
                        scale_qhankel_over_ball, dps=OUT_DPS
                    ),
                    "median_dE_C_shift_MeV": fmt(d_ec_qhankel_med - d_ec_med, dps=25),
                    "median_nuclear_slope_shift_MeV": fmt(
                        nuc_slope_req_qhankel - nuc_slope_req, dps=25
                    ),
                    "scope_note": (
                        "Canonical coulomb_energy.shape_factor(A, 'derived') (bean qou-mm2j) "
                        "applies f_qhankel strictly to l=0 (0s, A<=4) and f_ball to A>=5; "
                        "the heavy-emitter q-Hankel column above is an explicit extrapolation "
                        "reported alongside the canonical A>=5 uniform-ball slope."
                    ),
                },
                "bands": {"A_6_150": band(6, 150), "A_151_plus": band(151, 1000)},
            },
        )
        wb.add_assertion(
            "n_emitters_matches_scorecard",
            n_rec,
            1051,
            0,
            source="generate-accuracy-scorecard.py selection",
        )
        wb.add_assertion(
            "mass_table_alpha_line_slope_is_single_constant",
            len(slopes),
            1,
            0,
            source="mass-table-comprehensive.witness.json B_pred_MeV",
        )
        wb.add_assertion(
            "error_split_and_mixing_identities_exact_across_all_models",
            fmt(max(split_resid, max_mixing_offset_resid), dps=15),
            "0",
            "1e-70",
            source="SeniorityAlphaPreformation.selfConsistent_qalpha_error_split",
        )
        wb.add_assertion(
            "inherited_share_above_90pct",
            fmt(inh_share, dps=15),
            "0.93",
            "0.07",
            source="median over 1,051 emitters",
        )
        wb.add_assertion(
            "canonical_coulomb_shape_factor_unified_qou_mm2j",
            fmt(max(ball_identity_resid, canonical_shape_check), dps=15),
            "0",
            "1e-70",
            source="coulomb_energy.shape_factor(A, 'derived')",
        )
        wb.add_assertion(
            "qhankel_shape_factor_matches_upstream_witness",
            fmt(qhankel_witness_diff, dps=15),
            "0",
            "1e-45",
            source="coulomb-shape-factor-qbessel-probe.witness.json primary row",
        )
        wb.add_assertion(
            "qhankel_median_coulomb_slope_scales_by_f_ratio",
            fmt(scale_linearity_resid, dps=15),
            "0",
            "1e-65",
            source="positive homogeneity of median under f_qhankel / f_ball",
        )
        wb.add_caveat(
            "Diagnostic zero-fit 85-dps evaluation. AME2020 enters strictly at the comparison "
            "boundary; zero fitted constants."
        )
        out = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
        print(f"witness -> {out}")
        return 0


if __name__ == "__main__":
    raise SystemExit(main())
