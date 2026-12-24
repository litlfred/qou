#!/usr/bin/env python3
"""Units analysis probe (docs/audits/2026-12-07-units-analysis-folding-and-groebner.md). Run from computations/. mpmath only."""
import sys; sys.path.insert(0,'.')
import _path_bridge
import mpmath as mp

def main():
    from q_parameter import q_at
    from codata_constants import M_E_MEV
    import coulomb_energy as ce
    q=mp.mpf(q_at(90)); me=mp.mpf(M_E_MEV)
    print("q0",mp.nstr(q,20),"me",me)
    hc=ce.HBAR_C_MEV_FM; lpi=ce.LAMBDA_BAR_PI_FM
    from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
    import json
    import json, pathlib
    SUMM=json.loads(pathlib.Path("mass-table-comprehensive.witness.json").read_text())["data"]["summary"]
    mp_mev=mp.mpf(SUMM["m_p_pred_MeV"])  # predicted proton mass, as production
    ev=T(q,me,mp_mev,max_a=20)
    hb=1-1/q
    print("hbar_q",mp.nstr(hb,15),"E0=me/(q(q-1))",mp.nstr(me/(q*(q-1)),15),"E0[3]",mp.nstr(me/(q*(q-1))*(q*q+1+1/q/q),15))
    print("b_pair",mp.nstr(ev.b_pair_mev,15),"w_like",mp.nstr(ev.w_like_ratio,15),"rho",mp.nstr(ev.rho_q1,15),"alpha^-1",mp.nstr(1/ev.alpha_em,15),"f_s",mp.nstr(ev.f_s_hankel,15))
    for nm,rad in (("beta",ev.rad_beta),("cas",ev.rad_cas)):
        lnn=hc*rad/(ev.f_s_hankel*mp_mev)   # E = alpha hc / l_nn * sum
        lnn_nofs=hc*rad/mp_mev
        r0=(mp.mpf(3)/(4*mp.pi*mp.sqrt(2)))**(mp.mpf(1)/3)*lnn
        print(nm,"rad",mp.nstr(rad,12),"l_NN(eff, incl f_s) fm",mp.nstr(lnn,12),"l_NN(no f_s)",mp.nstr(lnn_nofs,12),"r0_ws",mp.nstr(r0,12), "l/lpi",mp.nstr(lnn/lpi,12))
    print("lambda_pi",mp.nstr(lpi,12))
    print("Coulomb sphere r0=q0^2 lpi",mp.nstr(q*q*lpi,12))
    l_lad=mp.mpf(3)/2*lpi; r0f=(mp.mpf(3)/(4*mp.pi*mp.sqrt(2)))**(mp.mpf(1)/3)*l_lad
    print("ladder bond l=1.5 lpi",mp.nstr(l_lad,12),"r0_FCC",mp.nstr(r0f,12),"(r0f/lpi)^2",mp.nstr((r0f/lpi)**2,12), "c^2?",mp.nstr((r0f/lpi)**2,10))
    print("FCC packing r0/l", mp.nstr((mp.mpf(3)/(4*mp.pi*mp.sqrt(2)))**(mp.mpf(1)/3),12))
    print("geom-mean compton hc/sqrt(mp me)",mp.nstr(hc/mp.sqrt(mp_mev*me),12))


if __name__ == "__main__":
    with mp.workdps(85):
        main()
