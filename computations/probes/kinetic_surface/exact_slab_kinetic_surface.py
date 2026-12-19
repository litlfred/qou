"""Exact 1D quantum slab: kinetic surface energy of a Fermi-shaped well (sign audit for PR 13430).

Exploratory float64 probe, not production. Inputs are named (computations/named_inputs.json);
eps_F is the corpus Fermi energy (2/9)(9 pi^4/2)^(1/3) m_pi^2/m_p.
"""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import numpy as np
from scipy.linalg import eigh_tridiagonal
hc=_NI.HBAR_C_MEV_FM_CODATA2022; m=_NI.M_P_MEV_3DP; mpi=_NI.M_PI_PM_MEV_VALIDATION; h2m=hc**2/(2*m); g=4
eF=(2/9)*(9*np.pi**4/2)**(1/3)*mpi**2/m; S=8.0; V0=eF+S; mu=-S
def sigma(aV, L=24.0, pad=12.0, dz=0.02):
    z=np.arange(-L/2-pad, L/2+pad+dz/2, dz); n=len(z)
    if aV==0: V=np.where(np.abs(z)<=L/2,-V0,1e5)
    else: V=-V0/(1+np.exp((np.abs(z)-L/2)/aV))
    d=2*h2m/dz**2+V; e=-h2m/dz**2*np.ones(n-1)
    w,vec=eigh_tridiagonal(d,e,select='v',select_range=(-V0-1,mu))
    vec=vec/np.sqrt(dz)
    N=0;T=0;rho=np.zeros(n)
    for en,psi in zip(w,vec.T):
        kp2=(mu-en)/h2m
        wgt=g*kp2/(4*np.pi)
        lap=np.gradient(np.gradient(psi,dz),dz)
        Tz=np.sum(-h2m*psi*lap)*dz
        N+=wgt; T+=wgt*Tz + g*h2m*kp2**2/(8*np.pi); rho+=wgt*psi**2
    rho0=rho[n//2]
    # kinetic excess at fixed N relative to bulk kinetic per particle of the central density
    kF0=(6*np.pi**2*rho0/g)**(1/3); e0=0.6*h2m*kF0**2
    # density 10-90 thickness
    r=rho/rho0; zr=z[z>0]; rr=r[z>0]
    t=zr[np.flatnonzero(rr<0.1)[0]]-zr[np.flatnonzero(rr<0.9)[0]]  # first crossings outward
    return (T-e0*N)/2, t, rho0
for aV in [0,0.2,0.4,0.526,0.65,0.8]:
    s,t,r0=sigma(aV); print(f"aV={aV:5.3f} kinetic surface {s:+.3f} MeV/fm2  density thickness {t:.2f} fm rho0 {r0:.3f}")
