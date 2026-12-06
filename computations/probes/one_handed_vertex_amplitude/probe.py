from mpmath import mp, mpf, tanh, log
mp.dps=40
q=mpf('1.1099785827513808'); o=tanh(log(q))
tau0=mpf('878.29'); tau_t=mpf('878.4')   # baseline (tau_n_rc_gA_matrix) vs its own target
Freq=mpf('0.824946708')
cands={'(1+o)^-2':(1+o)**-2,'1/(1+2o)':1/(1+2*o),'(1-o)^2':(1-o)**2,'q^-4 (2 vtx)':q**-4,'q^-2 (1 vtx)':q**-2,'uniform':mpf(1),'(1+o)^-1 (1 vtx)':1/(1+o)}
print('o',o,'(1+o)/(1-o)=q^2',(1+o)/(1-o),q**2)
for k,R in cands.items():
    tau=tau0/R   # rate factor R multiplies the rate
    print(f'{k:18s} R={mp.nstr(R,6)} tau={mp.nstr(tau,6)} err%={mp.nstr((tau/tau_t-1)*100,4)}  vs F_req {mp.nstr((R/Freq-1)*100,3)}%  Q-equiv R^(1/5)={mp.nstr(R**mpf('0.2'),6)}')
