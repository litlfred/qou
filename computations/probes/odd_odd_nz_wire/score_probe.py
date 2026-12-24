"""Full-table score of F1 (charge-symmetric strong labelling) and F2 (SU(4) P-label in the ladder): W1-W5 of
PREREGISTRATION.md. Before = the committed mass-table witness; after = recomputed with the production evaluator.
Scope: comparison; AME2020 is the comparison side only.
Decision record for #12717 (8c523c6ef2), which wired F1. It reproduces byte-identically only on the pre-wiring tree,
commit 2a7eb6415f (`git archive 2a7eb6415f computations tools/qou-substrate tools/pyhecke`, add this file, run it there).
On a tree with F1 wired, "before" is already the wired mass table and the evaluator labels proton-rich rows by
min(Z, N) either way, so before == after and W2 (strict) reads false. The guard below refuses to overwrite score.json then."""
import os, sys, json
from fractions import Fraction
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
R = os.path.abspath(os.path.join(COMP, ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(R, "tools", "qou-substrate", "python"), os.path.join(R, "tools", "pyhecke", "python")]
import _path_bridge  # noqa: F401
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps(30)
from flint import arb, ctx as flint_ctx
from q_parameter import q_at
from codata_constants import M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
from nuclear_shell_term import ShellTerm
from coulomb_energy import coulomb_energy_mev, HBAR_C_MEV_FM, R0_FM
from mass_table_comprehensive import borromean_mass_prediction
import pauli_ladder_conditional as PL
import certified_cut as cc

mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]
wit = {(int(r["Z"]), int(r["N"])): r for r in mt["rows"] if r.get("B_pred_MeV") is not None}
ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
Bame = {}
for e in ame:
    Z, N = int(e["Z"]), int(e["N"])
    if Z + N < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None or (Z, N) not in wit: continue
    Bame[(Z, N)] = Fraction(str(e["binding_energy_total_keV"])) / 1000

q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0); mpp = nuc["m_p_pred_MeV"]
ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), mpp, max_a=430)
sh = ShellTerm(mpp, q)
def b_prod(Z, N, sym):
    A = Z + N; zz, nn = (min(Z, N), max(Z, N)) if sym else (Z, N)
    pre = ev.strong_contact_budget_mev(zz, nn) - mp.mpf(coulomb_energy_mev(Z, A))
    return pre + sh.delta_b(Z, N, pre)

before = {k: mp.mpf(str(wit[k]["B_pred_MeV"])) for k in Bame}
# reproduction check on a spread sample, then recompute only proton-rich rows (others unchanged by F1)
sample = sorted(Bame)[::150]
repro = max(abs(b_prod(*k, False) - before[k]) for k in sample)
after = dict(before)
pr = [k for k in Bame if k[0] > k[1]]
if all(b_prod(*k, False) == b_prod(*k, True) for k in pr[::40]):
    sys.exit("score_probe: F1 is already wired on this tree (unsymmetrised == symmetrised on proton-rich rows); "
             "score.json is the pre-wiring decision record and is left unchanged. Reproduce at 2a7eb6415f.")
for k in pr: after[k] = b_prod(*k, True)

flint_ctx.prec = 256
pi, sqrt2 = arb.pi(), arb(2).sqrt()
summ = mt["summary"]; mn = (cc.fr(summ["m_p_pred_MeV"]) + cc.fr(summ["m_n_pred_MeV"])) / 2
r0f = (3 / (4 * pi * sqrt2)).root(3) * cc.ball(Fraction(3, 2) * cc.fr(R0_FM))
eps_f = (9 * pi / 8).root(3) ** 2 * cc.ball(cc.fr(HBAR_C_MEV_FM) ** 2) / (2 * cc.ball(mn) * r0f ** 2)
epsF = mp.mpf(eps_f.mid().str(40, radius=False))
def lad_coeff(N, Z, P_label):
    a = N + Z; d = Fraction(8, 3 * a); mr = Fraction(a, 4)
    c = PL.ladder(N, d) + PL.ladder(Z, d) - 2 * d * mr * (mr - 1)
    if P_label and Z == N and Z % 2: c += d * (4 - 0) / 8  # 2P = 2 instead of N - Z = 0
    return c
def cond(tab, P_label): return {k: tab[k] - epsF * mp.mpf(lad_coeff(k[1], k[0], P_label).numerator) / lad_coeff(k[1], k[0], P_label).denominator for k in tab}

F = lambda x: mp.mpf(x.numerator) / x.denominator
def stats(tab, keys):
    rel = sorted(abs(tab[k] - F(Bame[k])) / F(Bame[k]) for k in keys); n = len(rel)
    return {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(rel) / n, 6), "median_abs_pct": mp.nstr(100 * rel[n // 2], 6),
            "rms_MeV": mp.nstr(mp.sqrt(mp.fsum((tab[k] - F(Bame[k])) ** 2 for k in keys) / n), 6)}
sets = {"all": lambda k: True, "proton-rich": lambda k: k[0] > k[1], "A<=16": lambda k: sum(k) <= 16,
        "17-56": lambda k: 17 <= sum(k) <= 56, "57-150": lambda k: 57 <= sum(k) <= 150, ">150": lambda k: sum(k) > 150}
tabs = {"prod_before": before, "prod_after": after, "cond_before": cond(before, False), "cond_after": cond(after, True)}
out = {"reproduction_max_abs_MeV": mp.nstr(repro, 5), "proton_rich_rows": len(pr), "eps_F_MeV": mp.nstr(epsF, 10)}
for tn, t in tabs.items():
    out[tn] = {sn: stats(t, [k for k in Bame if f(k)]) for sn, f in sets.items()}
# odd-odd N = Z four-point Delta on the conditional rows
pts = [((Z, Z), [(Z - 1, Z - 1), (Z + 1, Z + 1), (Z - 1, Z + 1), (Z + 1, Z - 1)]) for Z in range(1, 60, 2)]
pts = [p for p in pts if p[0] in Bame and all(x in Bame for x in p[1])]
D = lambda t, c, nb: t[c] - mp.fsum(t[x] for x in nb) / 4
ameT = {k: F(v) for k, v in Bame.items()}
dA = mp.fsum(D(ameT, c, nb) for c, nb in pts) / len(pts)
dB = mp.fsum(D(tabs["cond_before"], c, nb) for c, nb in pts) / len(pts)
dC = mp.fsum(D(tabs["cond_after"], c, nb) for c, nb in pts) / len(pts)
out["nz_odd_odd"] = {"n": len(pts), "mean_Delta_AME": mp.nstr(dA, 6), "cond_before": mp.nstr(dB, 6), "cond_after": mp.nstr(dC, 6)}
# Q_beta- (production frame of pauli_ladder_conditional)
t3d = json.load(open(os.path.join(COMP, "probes", "tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))["data"]["downstream_composite_qbeta_1009"]
qn = mp.mpf(str(t3d["qbeta_free_neutron_qou_MeV"]))
meas, hasb = {}, set()
for e in ame:
    Z, A = int(e["Z"]), int(e["A"])
    if e.get("binding_energy_total_keV") is not None: hasb.add((Z, A - Z))
    if A < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
    qv = Fraction(str(e["beta_decay_energy_keV"])) / 1000
    if qv > Fraction(1, 100): meas[(Z, A - Z)] = qv
trans = [k for k in meas if k in wit and (k[0] + 1, k[1] - 1) in wit and k in hasb and (k[0] + 1, k[1] - 1) in hasb]
def qtab(btab_fn):
    errs = sorted(abs(qn + btab_fn((Z + 1, N - 1)) - btab_fn((Z, N)) - F(meas[(Z, N)])) / F(meas[(Z, N)]) for Z, N in trans)
    return {"n": len(errs), "mean_abs_pct": mp.nstr(100 * mp.fsum(errs) / len(errs), 6), "median_abs_pct": mp.nstr(100 * errs[len(errs) // 2], 6)}
allB = {k: mp.mpf(str(wit[k]["B_pred_MeV"])) for k in wit}
allA = dict(allB)
for k in wit:
    if k[0] > k[1] and sum(k) >= 2: allA[k] = b_prod(*k, True)
cB, cA = cond(allB, False), cond(allA, True)
out["qbeta_cond_before"] = qtab(lambda k: cB[k]); out["qbeta_cond_after"] = qtab(lambda k: cA[k])
fl = lambda s: mp.mpf(s)
W1 = fl(out["prod_after"]["all"]["mean_abs_pct"]) <= fl(out["prod_before"]["all"]["mean_abs_pct"])
W2 = fl(out["prod_after"]["proton-rich"]["rms_MeV"]) < fl(out["prod_before"]["proton-rich"]["rms_MeV"])
W3 = fl(out["cond_after"]["all"]["mean_abs_pct"]) <= fl(out["cond_before"]["all"]["mean_abs_pct"])
W4 = abs(dC - dA) < abs(dB - dA)
W5 = fl(out["qbeta_cond_after"]["mean_abs_pct"]) - fl(out["qbeta_cond_before"]["mean_abs_pct"]) <= mp.mpf("0.5")
out["predictions"] = {"W1": bool(W1), "W2": bool(W2), "W3": bool(W3), "W4": bool(W4), "W5": bool(W5)}
out["wire"] = {"F1": bool(W1 and W2), "F2": bool(W3 and W4)}
_awj(os.path.join(H, "score.json"), out, indent=1)
for k, v in out.items(): print(k, v)
