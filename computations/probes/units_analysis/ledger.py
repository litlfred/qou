#!/usr/bin/env python3
"""Units analysis probe (docs/audits/2026-12-07-units-analysis-folding-and-groebner.md). Run from computations/. mpmath only."""
import sys; sys.path.insert(0,'.')
import _path_bridge
import mpmath as mp

def main():
    from q_parameter import q_at
    from codata_constants import M_E_MEV
    import coulomb_energy as ce
    q=mp.mpf(q_at(60)); me=mp.mpf(M_E_MEV); hc=ce.HBAR_C_MEV_FM; lpi=ce.LAMBDA_BAR_PI_FM
    mpi=hc/lpi
    cf=(mp.mpf(3)/(4*mp.pi*mp.sqrt(2)))**(mp.mpf(1)/3)*mp.mpf(3)/2
    c2=cf**2
    print("c_fcc",mp.nstr(cf,15),"c^2",mp.nstr(c2,15),"11/16",mp.mpf(11)/16,"rel gap",mp.nstr((mp.mpf(11)/16-c2)/c2,6))
    print("effective pion mass m_pi/c: Coulomb(q0^2)",mp.nstr(mpi/q**2,8),"shell(1)",mp.nstr(mpi,8),"ladder(c_fcc)",mp.nstr(mpi/cf,8))
    print("densities rho=3/(4pi r0^3) fm^-3: Coul",mp.nstr(3/(4*mp.pi*(q*q*lpi)**3),5),"shell",mp.nstr(3/(4*mp.pi*lpi**3),5),"ladder",mp.nstr(3/(4*mp.pi*(cf*lpi)**3),5))
    import json, pathlib
    SUMM=json.loads(pathlib.Path("mass-table-comprehensive.witness.json").read_text())["data"]["summary"]
    mN=(mp.mpf(SUMM["m_p_pred_MeV"])+mp.mpf(SUMM["m_n_pred_MeV"]))/2  # model nucleon mass, as pauli_ladder_conditional.py
    epsF=lambda r0:(9*mp.pi/8)**(mp.mpf(2)/3)*hc**2/(2*mN*r0**2)
    print("a_kin at r0=lpi",mp.nstr(epsF(lpi)/3,6),"at r0_fcc",mp.nstr(epsF(cf*lpi)/3,6),"ratio",mp.nstr(epsF(lpi)/epsF(cf*lpi),10))
    print("m_pi/m_e",mp.nstr(mpi/me,10),"m_pi^2/(m_N m_e)",mp.nstr(mpi**2/(mN*me),8))
    E0=me/(q*(q-1)); print("E0",mp.nstr(E0,10),"E0[3]_q/eps_F(fcc)",mp.nstr(E0*(q*q+1+1/q/q)/epsF(cf*lpi),6))
    def lad(Z,N,a):
        A=Z+N; d=8*a/A
        E=lambda n: d*(n//2)*(n//2-1) if n%2==0 else d*(n//2)**2
        return E(N)+E(Z)-2*d*mp.mpf(A)/4*(mp.mpf(A)/4-1)
    for nm,Z,N in (("Fe56",26,30),("Sn120",50,70),("Pb208",82,126)):
        A=Z+N
        EC=ce.coulomb_energy_mev(Z,A)
        L=lad(Z,N,epsF(cf*lpi)/3)
        print(nm,"E_C(q0^2)",mp.nstr(EC,6),"[k=1: dB/dln m_pi = -E_C]","ladder",mp.nstr(L,6),"[k=2: dB/dln m_pi = -2*ladder]","E_C if c=c_fcc",mp.nstr(EC*q*q/cf,6))


if __name__ == "__main__":
    with mp.workdps(50):
        main()
