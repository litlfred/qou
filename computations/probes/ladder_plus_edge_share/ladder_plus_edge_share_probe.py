"""Arms P, L, E, LE of PREREGISTRATION.md on the 2542-nuclide table. mpmath only, scope (a), nothing wired by this script.
Needs binding_error_budget/rows_cache.json (run binding_error_budget_probe.py first)."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import os, sys, json, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import pauli_ladder_conditional as PL
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
F = lambda x: mp.mpf(str(x))
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
sys.path.insert(0, os.path.join(H, "..", "binding_error_budget"))
from other_side import sides  # noqa: E402 -- a nucleus takes the better-bound of its two placements (owner card 2027-01-01 20:19Z)
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
CL = {"all": lambda A: True, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60,
      # owner card 2026-12-07 01:36Z ("Do all of these"): the row's domain is A >= 4; the ladder's 1/A odd-odd step is untested at A <= 3 (PRs 12659, 12670)
      "all A>=4": lambda A: A >= 4, "light 4<=A<=20": lambda A: 4 <= A <= 20}
def B(r, arm): return max(B_side(s, arm) for s in sides(r))
def B_side(r, arm):
    s = mp.mpf(1) / 2 if arm in ("P", "L") else (zD ** min(mp.mpf(1), F(r["n_t"]) / F(r["n_e"])) if arm.endswith("1") else zD ** (F(r["n_t"]) / F(r["n_e"])))
    b = s * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
    if arm in ("L", "LE", "LE1"): b -= PL.ladder_shift(r["N"], r["Z"], epsF)
    return b
out = {"eps_F_MeV": mp.nstr(epsF, 10), "a_kin_MeV": mp.nstr(epsF / 3, 10), "coulomb": "coulomb_energy_mev default cell"}
for arm in ("P", "L", "E", "LE", "E1", "LE1"):
    for cn, f in CL.items():
        e = []; ep = []; bs = []
        for r in rows:
            if not f(r["Z"] + r["N"]): continue
            Ba = F(r["Bame"]); b = B(r, arm); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        n = len(ep); sp = sorted(ep)
        out[f"{arm}|{cn}"] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4),
            "median_signed_pct": mp.nstr(100 * sp[n // 2], 4), "rms_MeV": mp.nstr(mp.sqrt(mp.fsum(x * x for x in e) / n), 4)}
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402 -- provenance stamp: the staleness gate needs scriptHash (bean qou-agvb)
json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), open(os.path.join(H, "ladder-plus-edge-share.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, v in out.items(): print(k, v)
