"""Framing-weight substitutions on the binding table (see PREREGISTRATION.md). mpmath only; q0 from the table's zD. Scope (a)."""
import os, sys, json, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps()
from codata_constants import U_MEV  # noqa: E402  (CODATA 2022 atomic mass unit, MeV)
HBAR_C_MEV_FM = mp.mpf("197.3269804152"); R0_FM = HBAR_C_MEV_FM / mp.mpf("139.57039")  # as coulomb_energy.py (import blocked by qou_substrate)
class PL:  # verbatim from pauli_ladder_conditional.py
    @staticmethod
    def ladder(n, d):
        m = n // 2
        return d * m * (m - 1) if n % 2 == 0 else d * m * m
    @staticmethod
    def ladder_shift(n_n, z, eps_f):
        a = n_n + z; d = 8 * eps_f / (3 * a); m_ref = mp.mpf(a) / 4
        return PL.ladder(n_n, d) + PL.ladder(z, d) - 2 * d * m_ref * (m_ref - 1)
F = lambda x: mp.mpf(str(x))
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
# q0 is the pinned substrate parameter the table was built at (rows_cache: zD = q^3/(q^2+1) at q_at(30)); no inversion
from qou_substrate.constants import q_at
q0 = q_at(30)
assert abs(q0**3 / (q0**2 + 1) - zD) < mp.mpf(10) ** -25, "rows_cache zD is not the pinned q"
br = lambda n: (q0**n - q0**-n) / (q0 - 1 / q0)
bases = {"zD": zD, "1/[2]": 1 / br(2) * 1, "1/2": mp.mpf(1) / 2}
b2 = q0 + 1 / q0; bases["1/[2]"] = 1 / b2
ball = {"3/5": mp.mpf(3) / 5, "[3]/[5]": br(3) / br(5), "Jackson": q0**-2 * br(3) / br(5)}
U = U_MEV
def run(base, m, cond_cc):
    e = []; ep = []; bs = []; dm = mp.mpf(0)
    for r in rows:
        A = r["Z"] + r["N"]; x = F(r["n_t"]) / F(r["n_e"])
        cc = F(r["Cc"]) * (m / mp.mpf(3) * 5 if cond_cc(A) else 1)
        b = base ** x * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - cc + F(r["shell"]) - PL.ladder_shift(r["N"], r["Z"], epsF)
        Ba = F(r["Bame"]); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
    n = len(ep)
    return (mp.fsum(abs(x) for x in ep) / n * 100, mp.fsum(abs(x) for x in e) / mp.fsum(bs) * 100, mp.fsum(x for x in ep) / n * 100), ep, e
out = {"q0": mp.nstr(q0, 15), "bases": {k: mp.nstr(v, 8) for k, v in bases.items()}, "ball": {k: mp.nstr(v, 8) for k, v in ball.items()}}
ctrl, epc, ec = run(zD, mp.mpf(3) / 5, lambda A: False)
out["control"] = [mp.nstr(v, 5) for v in ctrl]
res = {}
for k, v in bases.items():
    s, ep, e = run(v, mp.mpf(3) / 5, lambda A: False); res[f"A:{k}"] = s
for k, m in ball.items():
    for nm, c in (("all", lambda A: True), ("A>16", lambda A: A > 16)):
        s, ep, e = run(zD, m, c); res[f"B:{k}|{nm}"] = s
        # relative mass shift
        # (dB = e - ec); mass shift = dB/(A*U)
        mx = max(abs(e[i] - ec[i]) / ((rows[i]["Z"] + rows[i]["N"]) * U) for i in range(len(rows)))
        res[f"B:{k}|{nm}"] = s + (mx,)
out["tests"] = {k: [mp.nstr(x, 5) for x in v] for k, v in res.items()}
_awj(os.path.join(H, "framing-binding.witness.json"), q0_stamped(out, "proton"), indent=1)
print("columns: mean|err|%, weighted|err|%, mean signed err%, (max rel mass shift)")
print("control zD,3/5:", out["control"])
for k, v in out["tests"].items(): print(k, v)
