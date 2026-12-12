import sys,json
sys.path.insert(0,'computations/standard_model')
import weinberg_threshold_inversion_probe as P
from mpmath import mp
base=P.base
w=json.load(open('computations/standard_model/weinberg-threshold-inversion.witness.json'))
rows=[r for r in w['data']['rows'] if r['primary']] if 'data' in w else [r for r in w['rows'] if r['primary']]
mp.dps=60
d,_=base.run_probe(); mp.dps=60
cal=d['calibration_and_electroweak_scales']
inv_aem=mp.mpf(cal['inv_alpha_EM_MZ_qou_internal_85dps']); inv_au=mp.mpf(cal['inv_alpha_U_kashaev_85dps'])
mz=mp.mpf(cal['MZ_qou_onshell_GeV_85dps'])
a_s=[mp.mpf(r['alpha_s_arm']) for r in []]
arms=w['data']['meta']['arms'] if 'data' in w else w['meta']['arms']
k=[x for x in arms if x.startswith('type_b_gluon') and 'midpoint' in x][0]
inv_as=1/mp.mpf(arms[k])
for name,(nphi,nchi,nd) in P.LR_MODELS.items():
  for nh in (1,2):
    bu,bi=P._b1(nphi,nchi,nd),P._b1_ir(nh)
    b2u=base._lr_effective_two_loop_matrix(nphi,nchi,nd); b2i=base._sm_two_loop_matrix(nh)
    l_ir,l_uv,s2=P.invert(inv_aem,inv_as,inv_au,bu,bi)
    # one perturbative step: two-loop shift at one-loop scales, then re-solve
    res=[]
    li,lu=l_ir,l_uv
    for it in range(2):
      amr1,amr2=base._two_loop_leading_log_shift([inv_au]*3,bu,b2u,lu)
      amz1,_=base._two_loop_leading_log_shift(amr1,bi,b2i,li)
      _,amz2=base._two_loop_leading_log_shift(amr2,bi,b2i,li)
      dl=[amz2[j]-amz1[j] for j in range(3)]
      li,lu,s2c=P.invert(inv_aem-(mp.mpf(5)/3*dl[0]+dl[1]),inv_as-dl[2],inv_au,bu,bi)
      res.append((mp.nstr(mz*mp.e**(2*mp.pi*li),4),mp.nstr(mz*mp.e**(2*mp.pi*(li+lu)),4),mp.nstr(s2c,5)))
    print(name,nh,'1L s2',mp.nstr(s2,5),'| pert steps (MR,MU,s2):',res)
