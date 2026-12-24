#!/usr/bin/env python3
"""Red-team of the free-neutron Q_beta near hits (ACCURACY.md Table 3.4a) and the 3H 15-strand row.

Preregistration: preregistration.md in this directory (written before this script).
mpmath at 60 dps, proton q0 from qou_substrate.constants.q_at. No float arithmetic.
Measured values (CODATA, AME2020) enter only the comparison columns and the 3H identity check;
section C shows that row (c) itself carries a measured value in its predicted column.
Writes nothing to the repo; prints a report (tee it to near_hit_redteam_probe.out.txt).
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[4]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402

sys.path.insert(0, str(_ROOT / "computations" / "substrate"))
from knot_volumes import vol_at  # noqa: E402 — canonical volume registry
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(60)
M6 = mp.mpf(10) ** 6


def cd(name):
    e = codata(name)
    return mp.mpf(e.value_str), mp.mpf(e.uncertainty_str if e.has_uncertainty else "0")


def ns(x, n=12):
    return mp.nstr(x, n)


q = q_at(70)
qi = 1 / q
L = mp.log(q)
s = mp.sqrt(q)
me, me_sig = cd("electron mass energy equivalent in MeV")
G = mp.catalan
G8 = 8 * G
hb = 1 - qi

# ---------------- comparison boundary: nothing above this line reads a measured value except m_e (CAL-1) ----
dnp_exp, dnp_sig = cd("neutron-proton mass difference energy equivalent in MeV")
mp_exp, _ = cd("proton mass energy equivalent in MeV")
mn_exp, _ = cd("neutron mass energy equivalent in MeV")
Qexp = dnp_exp - me


def rel(x, ref=None):
    ref = Qexp if ref is None else ref
    return x / ref - 1


def _sum_atan_geom(start_val, ratio):
    """Sum_{r>=0} atan(start_val * ratio^r) with proved tail bound <= start_val * ratio^{R+1} / (1 - ratio)."""
    tol = mp.mpf(10) ** (-(mp.dps + 5))
    total = mp.mpf(0)
    x = start_val
    while True:
        total += mp.atan(x)
        x *= ratio
        if x / (1 - ratio) < tol:
            break
    return total


def _sum_neg_half_log1p_geom(start_val, ratio):
    """Sum_{r>=0} -log(1 + start_val * ratio^r) / 2 with proved tail bound <= start_val * ratio^{R+1} / (2 (1 - ratio))."""
    tol = mp.mpf(10) ** (-(mp.dps + 5))
    total = mp.mpf(0)
    x = start_val
    while True:
        total -= mp.log(1 + x) / 2
        x *= ratio
        if x / (2 * (1 - ratio)) < tol:
            break
    return total


print("=== A. Recompute the two near hits ===")
Qa = 2 * (G8 * me) * L
weyl = _sum_atan_geom(q ** (-mp.mpf(1) / 2), qi)
Gs = (s - 1 / s) * weyl
Qb = 2 * (8 * Gs * me) * L
print(f"q0 = {ns(q, 20)}   ln q0 = {ns(L, 15)}   s - 1/s = {ns(s - 1/s, 15)}")
print(f"(a) 2*8G*m_e*ln q0          = {ns(Qa, 15)} MeV  err {ns(rel(Qa)*M6, 8)} ppm  [ACCURACY 0.78140, -0.12 %]")
print(f"    G_q^sinh = {ns(Gs, 15)}  (G = {ns(G, 15)}, ratio {ns(Gs/G, 12)})")
print(f"(b) 2*8*G_q^sinh*m_e*ln q0  = {ns(Qb, 15)} MeV  err {ns(rel(Qb)*M6, 8)} ppm  [ACCURACY 0.78156, -988.65 ppm]")
print(f"    (b)/(a) - 1 = {ns(Qb/Qa - 1, 8)}  -> the q-deformation moves the residual by {ns((Qb-Qa)/Qexp*M6, 6)} ppm of 1194")
# Exact closed form via u = e^{-y}: int_0^inf atan(e^-y) dy = int_0^1 atan(u)/u du = Im(Li_2(i)) = G
print(f"    classical-limit check: int_0^inf atan(e^-y) dy = {ns(mp.im(mp.polylog(2, 1j)), 15)} (= G)")

print("\n=== B. Normaliser family for (b), conditional on 8G and the Weyl midpoint shift ===")
tau = L
norms = {
    "s - 1/s  (2 sinh tau/2) [SCORED]": (s - 1 / s, True),
    "ln q     (tau)": (tau, True),
    "(q - 1/q)/2  (sinh tau)": ((q - qi) / 2, True),
    "2 tanh(tau/2)": (2 * mp.tanh(tau / 2), True),
    "q - 1": (q - 1, False),
    "1 - 1/q": (1 - qi, False),
}
rows = []
for k, (N, barodd) in norms.items():
    Qn = 16 * N * weyl * me * L
    rows.append((abs(rel(Qn)), k, Qn, barodd))
for d, k, Qn, bo in sorted(rows):
    print(f"  {k:36s} bar-odd={str(bo):5s} Q={ns(Qn, 10)}  err {ns(rel(Qn)*100, 6)} %")
bo_sorted = [k for d, k, Qn, bo in sorted(rows) if bo]
print(f"  rank of scored arm among bar-odd normalisers by |err|: {bo_sorted.index('s - 1/s  (2 sinh tau/2) [SCORED]') + 1} of {len(bo_sorted)}")
# arms computed in PR #10880 (producer section 5)
im_p = mp.pi / 4 + _sum_atan_geom(qi, qi)
re_p = -mp.log(2) / 2 + _sum_neg_half_log1p_geom(qi ** 2, qi ** 2)
ab_p = mp.sqrt(re_p ** 2 + im_p ** 2)
pr = {
    "Weyl, s-1/s [scored]": 16 * (s - 1 / s) * weyl * me * L,
    "Weyl, tau": 16 * tau * weyl * me * L,
    "classical G (= row a)": Qa,
    "PExp Im, s-1/s ['refuted']": 16 * (s - 1 / s) * im_p * me * L,
    "PExp Im, q-1 ['refuted']": 16 * (q - 1) * im_p * me * L,
    "PExp |.|, s-1/s ['refuted']": 16 * (s - 1 / s) * ab_p * me * L,
    "PExp |.|, sinh tau ['refuted']": 16 * ((q - qi) / 2) * ab_p * me * L,
}
print("  Arms actually computed in PR #10880 (producer section 5):")
for k, v in sorted(pr.items(), key=lambda kv: abs(rel(kv[1]))):
    print(f"    {k:32s} Q={ns(v, 10)} err {ns(rel(v)*100, 6)} %")

print("\n=== C. Look-elsewhere (log-uniform null) ===")


def lee(name, vals, eps):
    vals = [v for v in vals if v > 0]
    W = mp.log(max(vals) / min(vals))
    w = 2 * mp.log(1 + eps)
    N = len(vals)
    p = 1 - (1 - w / W) ** N
    hits = sum(1 for v in vals if abs(rel(v)) <= eps)
    print(f"  {name}: N={N} log-range W={ns(W, 5)} window w={ns(w, 5)}  P(>=1 lands)={ns(p*100, 4)} %  hits in window={hits}")
    return p


E0o = me / (q * (q - 1))
E0t = E0o / (1 - hb ** 2)
tau_e = q ** 3 * (q ** 4 + 1) / (q ** 2 + 1) ** 2
lam_ruled = me / (-mp.log(tau_e))
Vtet = mp.im(mp.polylog(2, mp.exp(1j * mp.pi / 3)))
scales = {"8G": G8 * me, "E0_tower": E0t, "E0_order0": E0o, "m_e": me}
epsA = abs(rel(Qa))
epsB = abs(rel(Qb))
# M1: scales compared at selection time, C9-H on/off, plus V_tet counterfactuals
M1 = []
for v in scales.values():
    M1 += [2 * v * L, 2 * v * L - me]
M1 += [2 * 8 * Vtet * me * L, 2 * 6 * Vtet * me * L]
print(f"  window eps(a) = {ns(epsA*M6, 6)} ppm, eps(b) = {ns(epsB*M6, 6)} ppm")
lee("M1 (a): selection-time scales x C9-H, + 8/6 V_tet", M1, epsA)
# M2: garden: scales x rules x C9-H x observable assignment
kms = json.loads((_ROOT / "computations/qbeta/qbeta-nine-strand-kms-amplitude.witness.json").read_text(),
                 parse_float=str)
rr = kms["C9F_extra_rule_candidates"]["release_over_Lambda"]
rules = {"R1": 2 * L, "R2": mp.mpf(rr["R2_conserved_K_charge"]), "R3": mp.mpf(rr["R3_sector_trace_no_K_weight"])}
sc2 = dict(scales, ruled=lam_ruled, dressed=G8 * me / hb ** 2)
M2 = []
for v in sc2.values():
    for r in rules.values():
        for hopf in (0, 1):
            rel_q = r * v - hopf * me
            M2.append(rel_q)            # assignment: compared to Q_beta
            M2.append(rel_q - me)       # assignment: same number compared to Dm_np <=> Q = number - m_e
print(f"  (R1 = 2 ln q0 = {ns(rules['R1'], 10)}; R2 = {ns(rules['R2'], 10)}; R3 = {ns(rules['R3'], 10)} release/Lambda, read from the KMS witness)")
lee("M2 (a): 6 scales x 3 rules x C9-H x {Q_beta, Dm_np}", M2, epsA)
# Knot volumes from the canonical registry (computations/substrate/knot_volumes.py, SnapPy HP 50 dps);
# the Whitehead link is not in the registry and stays a decimal string.
vols = [vol_at(k, mp.dps) for k in ("4_1", "5_2", "6_1", "6_2", "6_3", "7_4")] + [mp.mpf("3.6638623767088760602"), G8]
M3 = [2 * f * v * me * L for v in vols for f in (mp.mpf(1) / 2, 1, 2)]
lee("M3 (a): corpus volumes x {1/2,1,2} (8G-derivation menu)", M3, epsA)
M23 = M2 + [x for x in M3 if x not in M2]
lee("M2+M3 (a): union", M23, epsA)
# Stage 2 for (b): given 8G, the scored arm improves the residual from 1194 to 989 ppm. The relevant LEE is for
# the 8G stage; the normaliser stage moves the residual by <= 0.2 %, at the scale of the residual itself.
fam = [16 * N * weyl * me * L for N, _ in norms.values()]
lee("M4 (b) stage 2: 6 normalisers given 8G", fam, epsB)

print("\n=== D. Identity Q_beta(n) = Dm_np - m_e, m_n = m_p + m_e + Q ===")
for name, Q, dnp_q, mn_q in (("(a) backup 8G", Qa, "1.292398", None),
                              ("(b) G_q^sinh", Qb, "1.292559", "939.564648")):
    dnp = Q + me
    print(f"  {name}: Q+m_e = {ns(dnp, 10)} (row quotes {dnp_q}); Dm_np err {ns(rel(dnp, dnp_exp)*M6, 6)} ppm")
    if mn_q:
        mn = mp_exp + me + Q
        print(f"     m_n = m_p(CODATA) + m_e + Q = {ns(mn, 12)} (row quotes {mn_q}); err {ns(rel(mn, mn_exp)*M6, 5)} ppm"
              f" = Q error {ns((Q-Qexp), 6)} MeV / m_n; m_p is the measured CODATA value")
print(f"  ppm on Dm_np = ppm on Q x Q/Dm_np = {ns(rel(Qb)*M6 * Qexp/dnp_exp, 6)} (identity, no new content)")

print("\n=== E. 3H 15-strand row ===")
ame = json.loads((_ROOT / "qou-mass/src/qou_mass/data/ame2020.json").read_text(), parse_float=str)
h3 = next(e for e in ame["entries"] if e["Z"] == 1 and e["N"] == 2)
he3 = next(e for e in ame["entries"] if e["Z"] == 2 and e["N"] == 1)
dB = (mp.mpf(h3["binding_energy_per_A_keV"]) - mp.mpf(he3["binding_energy_per_A_keV"])) * 3 / 1000
Q3 = mp.mpf(h3["beta_decay_energy_keV"]) / 1000
Q3pred = Qb - dB
print(f"  Delta E_Coul used = AME B(3H) - B(3He) = {ns(dB, 10)} MeV  (a MEASURED total binding difference)")
print(f"  Q3 pred = Qb - dB = {ns(Q3pred, 10)} MeV vs AME {ns(Q3, 10)} -> err {ns(rel(Q3pred, Q3)*100, 6)} %")
ident = Qexp - dB
print(f"  identity with measured Q_n: Q_n,exp - dB = {ns(ident, 10)} MeV vs AME Q3 {ns(Q3, 10)}:"
      f" residual {ns((ident - Q3)*M6, 6)} eV (atomic-electron / rounding term)")
amp = (Qb - Qexp) / Q3
print(f"  (Qb - Q_n,exp)/Q3 = {ns(amp*100, 6)} %  + identity residual/Q3 = {ns((ident-Q3)/Q3*100, 6)} %"
      f"  -> sum {ns((amp + (ident-Q3)/Q3)*100, 6)} % = the row's error")
print(f"  amplification factor Q_n/Q3 = {ns(Qexp/Q3, 6)}")
print("\nDone.")
