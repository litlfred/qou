"""Markov-property reading of the edge-share exponent (see PREREGISTRATION.md). mpmath only, 30 dps, scope (a), nothing wired.
Needs ../binding_error_budget/rows_cache.json. Shares are mpf throughout."""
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
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
def derived(A, nt): return min(nt, max(A - 2, 0))  # strand-derived triangle count of a connected complex (2-tree bound)
def share(r, arm):
    A = r["Z"] + r["N"]; nt, ne = r["n_t"], r["n_e"]
    x = F(nt) / F(ne) if arm == "N3" else F(derived(A, nt)) / F(ne)
    return zD ** x
def stat(arm, cond):
    e = []; ep = []; bs = []
    for r in rows:
        A = r["Z"] + r["N"]
        if not cond(A): continue
        b = share(r, arm) * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"]) - PL.ladder_shift(r["N"], r["Z"], epsF)
        Ba = F(r["Bame"]); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
    n = len(ep); sp = sorted(ep)
    return {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 5), "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 5),
            "median_signed_pct": mp.nstr(100 * sp[n // 2], 4)}
CL = {"all": lambda A: True, "light A<=8": lambda A: A <= 8, "A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
out = {"zD": mp.nstr(zD, 15)}
for arm in ("N3", "D"):
    for cn, f in CL.items(): out[f"{arm}|{cn}"] = stat(arm, f)
    print(arm, {k: v for k, v in out.items() if k.startswith(arm)}, flush=True)
# derived fraction per band and 2-tree census (A = V; n_t = A-2 means the triangle count equals the strand count bound)
bands = {"A<=6": lambda A: A <= 6, "7-8": lambda A: 7 <= A <= 8, "9-20": lambda A: 9 <= A <= 20, "21-59": lambda A: 21 <= A < 60, ">=60": lambda A: A >= 60}
fr = {}
for bn, f in bands.items():
    s = [(r["Z"] + r["N"], r["n_t"]) for r in rows if f(r["Z"] + r["N"]) and r["n_t"] > 0]
    if s: fr[bn] = {"n": len(s), "mean_derived_fraction": mp.nstr(mp.fsum(F(derived(A, nt)) / F(nt) for A, nt in s) / len(s), 4),
                    "min": mp.nstr(min(F(derived(A, nt)) / F(nt) for A, nt in s), 4)}
out["derived_fraction_by_band"] = fr
two = [r for r in rows if r["n_t"] == r["Z"] + r["N"] - 2 and r["n_t"] > 0]
out["n_t_equals_A_minus_2"] = {"count": len(two), "of": len(rows), "max_A": max([r["Z"] + r["N"] for r in two], default=None),
                               "n_t_lt_A_minus_2_count": sum(1 for r in rows if 0 < r["n_t"] < r["Z"] + r["N"] - 2)}
out["bulk_analytic"] = {"N3": mp.nstr(zD ** (mp.mpf(4) / 3), 6), "D": mp.nstr(zD ** (mp.mpf(1) / 6), 6), "derived_fraction": "1/8"}
print(json.dumps(out["derived_fraction_by_band"], default=_mpf_strict_json_default), out["n_t_equals_A_minus_2"], out["bulk_analytic"])
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "markov-property.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
