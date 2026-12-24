"""Charge-symmetric per-conversion strong step for composite beta-minus Q (comparison only).

Preregistration: PREREGISTRATION.md beside this file (committed d20751a58 before any number).
Nothing fitted or wired; AME2020 is the comparison target only. The measured Q_n isolates the binding part.
Run from the repo root: python3 computations/probes/beta_conversion_charge_symmetric/probe.py
"""
from __future__ import annotations
import itertools, json, statistics as st, sys
from fractions import Fraction
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV, M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from pauli_ladder_conditional import ladder_shift, pair_count, t1_pair_bonus  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
PAIR = float(t1_pair_bonus()["P_MeV"].mid())

W = json.loads((ROOT / "computations/mass-table-comprehensive.witness.json").read_text())
EPS_F = mp.mpf(json.loads((ROOT / "computations/pauli-ladder-conditional.witness.json").read_text())["data"]["inputs"]["eps_F_MeV"])
M_P = mp.mpf(W["data"]["summary"]["m_p_pred_MeV"])
rows = {(int(r["Z"]), int(r["N"])): r for r in W["data"]["rows"]}
B = {}
for e in json.loads((ROOT / "computations/data/ame2020.json").read_text())["entries"]:
    z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
    if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    r = rows.get((z, n))
    if r and r["B_pred_MeV"] is not None:
        B[(z, n)] = (float(e["binding_energy_total_keV"]) / 1000, float(r["E_C_corpus_MeV"] or 0))
ev = TetrahedralSimplicialEvaluator(q_at(30), mp.mpf(str(M_E_MEV)), M_P, max_a=300)
_cache: dict[int, dict] = {}


def ff(x: int, k: int) -> int:
    out = 1
    for i in range(k):
        out *= x - i
    return out


def sums(a: int) -> dict:
    """Cap sums per cell type, grouped so the S_A average is a polynomial in (Z, N)."""
    if a in _cache:
        return _cache[a]
    comp = ev.complex_for_a(a)
    s = {"edge": mp.fsum(c for _u, _v, c in comp["edge_caps"]),
         "tri": mp.fsum(c for *_x, c in comp["tri_caps"]),
         "tet": mp.fsum(c for *_x, c in comp["tet_caps"]),
         "hinge": {}}
    # a hinge is two cells t1, t2 sharing the edge (u, v); group caps by the shape (|t1|, |t2|, |t1 & t2|)
    for _u, _v, t1, t2, c in comp["hinge_caps"]:
        k = (len(set(t1)), len(set(t2)), len(set(t1) & set(t2)))
        s["hinge"][k] = s["hinge"].get(k, 0) + c
    s["comp"] = comp
    _cache[a] = s
    return s


def prob(z: int, n: int, j: int, k: int) -> Fraction:
    """Probability that k given distinct sites carry a fixed labelling with j protons (S_A average)."""
    den = ff(z + n, k)
    return Fraction(ff(z, j) * ff(n, k - j), den) if den else Fraction(0)


def hinge_prob(z: int, n: int, shape: tuple[int, int, int]) -> Fraction:
    """Both cells exactly 2 protons; sites 0..m-1 shared, then t1's own, then t2's own."""
    n1, n2, m = shape
    k = n1 + n2 - m
    tot = Fraction(0)
    for lab in itertools.product((0, 1), repeat=k):
        c1 = sum(lab[:n1])
        c2 = sum(lab[:m]) + sum(lab[n1:])
        if c1 == 2 and c2 == 2:
            tot += prob(z, n, sum(lab), k)
    return tot


def sym_strong(z: int, n: int) -> float:
    a = z + n
    s = sums(a)
    bl = ev.b_pair_mev * ev.w_like_ratio
    p_mixed_edge = 2 * prob(z, n, 1, 2)
    p_face = 3 * prob(z, n, 1, 3) + 3 * prob(z, n, 2, 3)
    p_tet = 6 * prob(z, n, 2, 4)
    pn = (ev.b_pair_mev - bl) * s["edge"] * mp.mpf(p_mixed_edge.numerator) / p_mixed_edge.denominator
    f = ev.b_pair_mev * ev.rho_q1 * s["tri"] * mp.mpf(p_face.numerator) / p_face.denominator
    t = ev.b_pair_mev * ev.rho_q1**2 * s["tet"] * mp.mpf(p_tet.numerator) / p_tet.denominator
    h = mp.fsum(ev.w_hinge * c * mp.mpf(hinge_prob(z, n, k).numerator) / hinge_prob(z, n, k).denominator
                for k, c in s["hinge"].items())
    return float(pn + f + t + h)


def prod_strong(z: int, n: int) -> float:
    a = z + n
    comp = sums(a)["comp"]
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]):
        is_p[idx] = True
    bl = ev.b_pair_mev * ev.w_like_ratio
    pn = mp.fsum(ce for u, v, ce in comp["edge_caps"] if is_p[u] != is_p[v])
    f = ev.b_pair_mev * ev.rho_q1 * mp.fsum(cf for i, j, k, cf in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    t = ev.b_pair_mev * ev.rho_q1**2 * mp.fsum(ct for i, j, k, m, ct in comp["tet_caps"] if (is_p[i] + is_p[j] + is_p[k] + is_p[m]) == 2)
    h = ev.w_hinge * mp.fsum(ch for _u, _v, t1, t2, ch in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    return float((ev.b_pair_mev - bl) * pn + f + t + h)


# E1: exact Z <-> N symmetry of the S_A average, A <= 40 (rational probabilities)
e1 = all(prob(z, a - z, j, k) == prob(a - z, z, k - j, k) for a in range(2, 41) for z in range(0, a + 1)
         for k in (2, 3, 4) for j in range(0, k + 1)) and all(
    hinge_prob(z, a - z, (4, 4, 2)) == hinge_prob(a - z, z, (4, 4, 2)) for a in range(4, 41) for z in range(a + 1))

QN = float(M_N_MEV_VALIDATION - M_P_MEV_VALIDATION) - float(M_E_MEV)  # measured Q_n, comparison only
out = []
for (z, n), (bp, cp) in sorted(B.items()):
    d = B.get((z + 1, n - 1))
    if not d or z + n > 300 or QN - bp + d[0] <= 0.01:
        continue
    q_ame = QN + d[0] - bp
    need = (d[0] - bp) + (d[1] - cp)
    lad = float(ladder_shift(n, z, EPS_F) - ladder_shift(n - 1, z + 1, EPS_F))
    prod = prod_strong(z + 1, n - 1) - prod_strong(z, n)
    sym = sym_strong(z + 1, n - 1) - sym_strong(z, n)
    pair = PAIR * (pair_count(n - 1, z + 1) - pair_count(n, z))
    steps = {"P0": prod + lad, "P1": lad, "P2": sym + lad, "P3": sym, "P5": sym + lad + pair}
    rec = {"Z": z, "N": n, "A": z + n, "Q_AME": q_ame, "need": need, "dC": d[1] - cp, "prod": prod, "sym": sym, "ladder": lad}
    for k, s in steps.items():
        rec[k] = s
        rec[k + "_relerr"] = abs((QN + s - (d[1] - cp)) - q_ame) / q_ame
    out.append(rec)


def summary(rs):
    res = {"n": len(rs), "need_mean": round(st.mean(o["need"] for o in rs), 3)}
    for k in ("P0", "P1", "P2", "P3", "P5"):
        res[k] = {"step_mean": round(st.mean(o[k] for o in rs), 3),
                  "rms_need_minus_step": round(st.mean((o["need"] - o[k]) ** 2 for o in rs) ** 0.5, 3),
                  "median_relerr_pct": round(100 * st.median(o[k + "_relerr"] for o in rs), 2)}
    return res


bands = {f"{lo}-{hi}": summary([o for o in out if lo <= o["A"] <= hi]) for lo, hi in ((2, 16), (17, 56), (57, 150), (151, 300), (2, 300))}
allb = bands["2-300"]
checks = {"E1_exact_ZN_symmetry_A_le_40": e1,
          "T1_P2_beats_P0": allb["P2"]["median_relerr_pct"] < allb["P0"]["median_relerr_pct"]
          and allb["P2"]["rms_need_minus_step"] < allb["P0"]["rms_need_minus_step"],
          "T2_P2_mean_within_1MeV": abs(allb["P2"]["step_mean"] - allb["need_mean"]) <= 1.0}
par = {k: summary([o for o in out if f(o)]) for k, f in (
    ("even_even", lambda o: o["Z"] % 2 == 0 and o["N"] % 2 == 0), ("odd_A", lambda o: o["A"] % 2 == 1),
    ("odd_odd", lambda o: o["Z"] % 2 == 1 and o["N"] % 2 == 1))}
split = lambda k: abs((par["even_even"]["need_mean"] - par["even_even"][k]["step_mean"]) - (par["odd_odd"]["need_mean"] - par["odd_odd"][k]["step_mean"]))  # noqa: E731
checks["T3_P5_beats_P2_and_parity_split"] = allb["P5"]["median_relerr_pct"] < allb["P2"]["median_relerr_pct"] and split("P5") < split("P2")
checks["parity_split_MeV"] = {"P2": round(split("P2"), 3), "P5": round(split("P5"), 3)}
res = {"description": "Charge-symmetric (S_A-averaged) per-conversion strong step vs production, beta-minus Q, comparison only",
       "preregistration": "PREREGISTRATION.md (d20751a58)", "checks": checks, "bands": bands, "parent_parity": par}
here = Path(__file__).parent
here.joinpath("result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")
here.joinpath("per_transition.json").write_text(json.dumps(out, default=_mpf_strict_json_default) + "\n")
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
