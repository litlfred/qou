import mpmath as mp, json
mp.mp.dps=40
q=mp.mpf('1.1099785827513808'); o=(q**2-1)/(q**2+1)
Freq=mp.mpf('0.824946708')
c={'(1+o)^-2':(1+o)**-2,'(1+o)^-3':(1+o)**-3,'(1+o)^-4':(1+o)**-4,'(1-o^2)^-2 (E.F product)':(1-o**2)**-2,'1/(1+2o)':1/(1+2*o),'(1-o)^-2 (F)':(1-o)**-2}
res={'q0':mp.nstr(q,12),'o':mp.nstr(o,8),'F_req':mp.nstr(Freq,8),
 'T_V1_F_over_E':mp.nstr(((1-o)**-2)/((1+o)**-2),10),'T_V1_q4':mp.nstr(q**4,10),
 'T_V3':{k:{'amp':mp.nstr(v,8),'rate(amp^2)':mp.nstr(v**2,8),'dev_vs_Freq_pct':mp.nstr((v/Freq-1)*100,4)} for k,v in c.items()}}
print(json.dumps(res,indent=1)); json.dump(res,open('computations/probes/gibbs_two_leg_gap_survey/probe3_out.json','w'),indent=1)
