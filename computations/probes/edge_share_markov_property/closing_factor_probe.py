"""Closing-triangle factor: tau(e)=1/[2] vs z_D (see PREREGISTRATION_CLOSING.md). mpmath + sympy exact identity, scope (a), nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import os, sys, json, sympy as sp, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
q = sp.symbols("q", positive=True); zD_s = q**3 / (q**2 + 1); te = sp.simplify(q - zD_s); br2 = q + 1 / q
ident = {"tau_e_minus_1_over_[2]": sp.simplify(te - 1 / br2), "zD_over_tau_e_minus_q2": sp.simplify(zD_s / te - q**2)}
assert all(v == 0 for v in ident.values()), ident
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
from qou_substrate.constants import q_at
q0 = q_at(30)  # same q0 the rows use; consistency with zD asserted below
assert abs(q0**3 / (q0**2 + 1) - zD) < mp.mpf(10) ** -20
w1 = q0 - zD; assert abs(w1 - 1 / (q0 + 1 / q0)) < mp.mpf(10) ** -25
def share(r, w):
    A = r["Z"] + r["N"]; nt, ne = r["n_t"], r["n_e"]; v = min(nt, max(A - 2, 0)); c = nt - v
    return zD ** (F(v) / ne) * w ** (F(c) / ne)
def stat(w, cond):
    e = []; ep = []; bs = []
    for r in rows:
        A = r["Z"] + r["N"]
        if not cond(A): continue
        b = share(r, w) * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"]) - PL.ladder_shift(r["N"], r["Z"], epsF)
        Ba = F(r["Bame"]); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
    n = len(ep); sp_ = sorted(ep)
    return {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 5), "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 5), "median_signed_pct": mp.nstr(100 * sp_[n // 2], 4)}
CL = {"all": lambda A: True, "light A<=8": lambda A: A <= 8, "A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
out = {"identities_exact_zero": {k: str(v) for k, v in ident.items()}, "q0": mp.nstr(q0, 15), "zD": mp.nstr(zD, 15), "w1_tau_e": mp.nstr(w1, 15), "ratio_w1_over_zD": mp.nstr(w1 / zD, 10), "q^-2": mp.nstr(q0**-2, 10),
       "bulk_share_W0": mp.nstr(zD ** (mp.mpf(4) / 3), 6), "bulk_share_W1": mp.nstr(zD ** (mp.mpf(1) / 6) * w1 ** (mp.mpf(7) / 6), 6)}
for nm, w in (("W0", zD), ("W1", w1)):
    for cn, f in CL.items(): out[f"{nm}|{cn}"] = stat(w, f)
    print(nm, {k: v for k, v in out.items() if k.startswith(nm)}, flush=True)
print({k: out[k] for k in ("q0", "w1_tau_e", "ratio_w1_over_zD", "q^-2", "bulk_share_W0", "bulk_share_W1")})
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "closing-factor.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
