import mpmath as mp, json
mp.mp.dps=50
w=json.load(open('computations/probes/type-b-higgs-pole-split-probe.witness.json'))['data']
q0=mp.mpf(w['calibration_inputs']['q0_proton_85dps']); vol=mp.mpf(w['calibration_inputs']['vol_4_1_85dps'])
rpe=mp.mpf(w['calibration_inputs']['mass_ratio_p_e'])
G8=8*mp.catalan
h4=w['h4_pole_split_at_q0']
def tv3(q): return abs(-(q**12-3*q**10+2*q**8-4*q**6+2*q**4-3*q**2+1)/(q**4*(q**2+1)**2))
bal=lambda q,n:(q**n-q**-n)/(q-1/q)
FB=lambda q: tv3(q)*q**-3*bal(q,2)*bal(q,3)
hb=lambda q:1-1/q
def mu_ratio(dk):
    f=lambda q:2*vol/hb(q)**2*FB(q)-(12-dk)-rpe
    qq=mp.findroot(f,q0)
    return vol/hb(qq)**2
# CODATA 2022 m_mu/m_e and its sigma
mr=mp.mpf('206.7682827'); smr=mp.mpf('0.0000046')
base=mu_ratio(0); print('bare ppb',(base/mr-1)*1e9, 'pull',(base-mr)/smr)
X={'trM':abs(mp.mpf(h4['trM4_canonical_P1'])),'chi31':abs(mp.mpf(h4['chi_31_P1'])),'chi22':abs(mp.mpf(h4['chi_22_P1'])),
   'chi211':abs(mp.mpf(h4['chi_211_P1'])),'chi211-31':abs(mp.mpf(h4['chi_211_minus_chi_31_P1'])),'flag':abs(mp.mpf(h4['flagpole_up_n_minus_p']))}
C={'1':1,'1/2':mp.mpf(1)/2,'1/3':mp.mpf(1)/3,'1/4':mp.mpf(1)/4,'1/6':mp.mpf(1)/6,'1/12':mp.mpf(1)/12,'2':2,'3':3}
S={'1':1,'2':2,'3':3,'6':6,'12':12,'Vol41':vol,'8G':G8,'FBor':FB(q0),'2FBor':2*FB(q0)}
# linearise: pull is linear in dk to good accuracy; check with exact solve for hits
d=mp.mpf('1e-6'); slope=(mu_ratio(d)-base)/d
target=(mr-base)/slope; print('target dk',target)
hits=[]
for xn,xv in X.items():
  for cn,cv in C.items():
    for sn,sv in S.items():
      dk=cv*sv*xv
      if abs(dk-target)/target<0.5:
        pull=(mu_ratio(dk)-mr)/smr
        if abs(pull)<1: hits.append((xn,cn,sn,mp.nstr(dk,12),mp.nstr(pull,12)))
print(len(X)*len(C)*len(S),'members;',len(hits),'hits')
for hh in hits: print(hh)
print('1sigma window in dk: +-',mp.nstr(smr/abs(slope),12), "relative", mp.nstr(smr/abs(slope)/target,12))
