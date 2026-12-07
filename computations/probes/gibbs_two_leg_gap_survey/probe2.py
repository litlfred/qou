import sympy as sp, json, mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
from qou_substrate.witness import atomic_write_json, _mpf_strict_json_default  # noqa: E402
q,b=sp.symbols('q b',positive=True)
o=(q**2-1)/(q**2+1); zD=q**3/(q**2+1)
res={}
pp=q/(q+1/q); pm=1/(q*(q+1/q))
# R eigenvalues q (x3: e11, e22, sym), -1/q ; diag entries of Rcheck in basis e1e1,e1e2,e2e1,e2e2: q,(0 or q-1/q),0,q ; trace=q+q+(q-1/q)
trR=2*q+(q-1/q)
res['T6_uniform_mean']=str(sp.factor((trR/4)))
res['T6_zD_minus_uniform']=str(sp.factor(sp.simplify(zD-trR/4)))
w=[pp*pp,pp*pm,pm*pp,pm*pm]; dg=[q,q-1/q,0,q]
gm=sp.simplify(sum(a*c for a,c in zip(w,dg)))
res['T6_gibbs_product_mean']=str(sp.factor(gm)); res['T6_zD_minus_gibbs']=str(sp.factor(sp.simplify(zD-gm)))
q0=Q_MP
f=lambda e: mp.nstr(sp.N(e.subs(q,sp.Float(mp.nstr(q0,40),40)),12) if hasattr(e,'subs') else e,12)
res['T6_numeric_at_q0']={'zD':f(zD),'uniform_mean':f(trR/4),'gibbs_mean':f(gm),'1/[2]':f(q/(q**2+1))}
# T7
res['T7_F_ratio_equals_(1-o)^-2']=sp.simplify((sp.Rational(1,4))/(pm**2)-(1-o)**-2)==0
res['T7_beta_ratio']=str(sp.simplify(((1+o)**-2)/((1-o)**-2)))  # beta-/beta+ (E over F)
res['T7_F_over_E']=str(sp.simplify(((1-o)**-2)/((1+o)**-2)))
res['T7_F_over_E_at_q0']=f(sp.simplify(((1-o)**-2)/((1+o)**-2)))
# T8
c=(q+1/q)/2
res['T8_e1_ratio']=sp.simplify(c/q-1/(1+o))==0; res['T8_e2_ratio']=sp.simplify(c*q-1/(1-o))==0
# Markov scalar for D=diag(q^b,q^-b) with Rcheck
a_,b_=q**b,q**-b
# scalar iff a=b q^2 (from earlier audit): q^(2b)=q^2
res['T8_beta_solutions']=str(sp.solve(sp.Eq(2*b,2),b))
# T9
res["T9_colour_singlet_ratio"]=str(sp.factor(((q**2+1+q**-2)/3)**3))
print(json.dumps(res,indent=1,default=str)); atomic_write_json("computations/probes/gibbs_two_leg_gap_survey/probe2_out.json",res,indent=1,default=str)
