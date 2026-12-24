#!/usr/bin/env python3
"""Binding -> scored nuclear rest mass propagation (scope a, diagnostic, nothing wired).

Scored mass: m_pred = Z*m_p_pred + N*m_n_pred - B_pred  (mass-table-comprehensive witness,
column m_symbolic_MeV); m_exp = Z*m_p_exp + N*m_n_exp - B_AME (scripts/generate-accuracy-scorecard.py).
So  m_pred - m_exp = N*d_n - (B_pred - B_AME)   with d_n = m_n_pred - m_n_exp  (+ Z*d_p, d_p ~ 0).
Exact arithmetic on committed numbers; run: python3 -I computations/probes/binding_to_mass_propagation/propagation_probe.py
"""
import json, statistics as st
from pathlib import Path
C = Path(__file__).resolve().parents[2]
mt = json.loads((C / "mass-table-comprehensive.witness.json").read_text())["data"]
ame = json.loads((C / "data/ame2020.json").read_text())["entries"]
ob = json.loads((C / "master-atlas-80dps.witness.json").read_text())["data"]["observables"]
mpx, mnx = float(ob["m_p_MeV"]["exp"]), float(ob["m_n_MeV"]["exp"])
mpp, mnp = float(ob["m_p_MeV"]["pred"]), float(ob["m_n_MeV"]["pred"])
dn, dp = mnp - mnx, mpp - mpx
rows = {(int(r["Z"]), int(r["N"])): r for r in mt["rows"]}
R = []
for e in ame:
    z, n, a = e["Z"], e["N"], e["A"]
    if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    r = rows.get((z, n))
    if not r or r["B_pred_MeV"] is None: continue
    bx = e["binding_energy_total_keV"] / 1e3
    R.append((z, n, a, float(r["m_symbolic_MeV"]), float(r["B_pred_MeV"]), bx, z * mpx + n * mnx - bx))
ident = max(abs(m - (z * mpp + n * mnp - bp)) for z, n, a, m, bp, bx, mx in R)
pct = lambda f: 100 * st.mean(f(*r) for r in R)
out = {
 "N_nuclides": len(R), "d_n_MeV": dn, "d_n_ppm": dn / mnx * 1e6, "d_p_MeV": dp,
 "identity_residual_MeV": ident,
 "mass_mean_pct": pct(lambda z,n,a,m,bp,bx,mx: abs(m-mx)/mx),
 "binding_mean_pct": pct(lambda z,n,a,m,bp,bx,mx: abs(bp-bx)/bx),
 "mean_B_over_M_pct": pct(lambda z,n,a,m,bp,bx,mx: bx/mx),
 "mass_if_binding_exact_pct": pct(lambda z,n,a,m,bp,bx,mx: abs(n*dn+z*dp)/mx),
 "mass_if_neutron_exact_pct": pct(lambda z,n,a,m,bp,bx,mx: abs(bp-bx)/mx),
 "same_sign_count": sum(1 for z,n,a,m,bp,bx,mx in R if (n*dn)*(bx-bp) > 0),
}
print(json.dumps(out, indent=1))
