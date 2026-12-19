"""Frozen rule from 2026-12-14-morse-heavy-atom-preregistration.md: a*a0 = q^{-(p-1)/2} (homonuclear: heavy/geo/mean coincide);
w_e x_e = hbar^2 a^2/(2 mu h c). Predictions only; run BEFORE targets are scored."""
import mpmath as mp
q=mp.mpf("1.1099785827513808"); a0=mp.mpf("0.529177210903e-10"); hbar=mp.mpf("1.054571817e-34"); amu=mp.mpf("1.66053906660e-27"); hc=mp.mpf("1.98644586e-23")
M=dict(Si=27.9769265,P=30.97376200,S=31.9720707,Se=79.9165218,Te=129.9062244)
per=dict(Si=3,P=3,S=3,Se=4,Te=5)
for X in ("Si","P","S","Se","Te"):
    mu=M[X]/2*amu; g=q**(-mp.mpf(per[X]-1)/2)
    print(X+"2", mp.nstr(hbar**2*(g/a0)**2/(2*mu)/hc,6))
