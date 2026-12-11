import sympy as sp, json
q=sp.symbols('q',positive=True)
o=(q**2-1)/(q**2+1)
def qi(n): return sp.simplify((q**n-q**-n)/(q-1/q))
res={}
# T1: spin (d-1)/2 rep, weights q^(d-1-2m), Gibbs p_m = q^(d-1-2m)/[d]
def ratio_extremal(d, power=1):
    w=[q**(power*(d-1-2*m)) for m in range(d)]
    Z=sum(w); top=w[0]/Z; bot=w[-1]/Z
    # E = e_top (x) e_bot^*: on V* the bottom vector carries top Gibbs weight
    g=top*top
    return sp.simplify((sp.Rational(1,d)**2)/g)
r2=ratio_extremal(2); res['T1_d2_ratio']=str(sp.factor(r2))
res['T1_d2_equals_(1+o)^-2']=sp.simplify(r2-(1+o)**-2)==0
res['T1_d3_ratio']=str(sp.factor(ratio_extremal(3)))
res['T1_d3_is_square_of_perleg']=sp.simplify(ratio_extremal(3)-(qi(3)/(3*q**2))**2)==0
res['T1_d3_equals_d2_form']=sp.simplify(ratio_extremal(3)-(1+o)**-2)==0
# neutral H = diag: e1(x)e1* + e2(x)e2*: weights p+p- each -> ratio (1/4)/(p+p-)
pp=q/(q+1/q); pm=1/(q*(q+1/q))
rH=sp.simplify(sp.Rational(1,4)/(pp*pm)); res['T1_neutral_ratio']=str(sp.factor(rH))
res['T1_neutral_equals_1/(1-o^2)']=sp.simplify(rH-1/(1-o**2))==0
res['T1_neutral_differs_from_charged']=sp.simplify(rH-(1+o)**-2)!=0
# decoy K^2 state
w2=[q**2,q**-2]; Z2=sum(w2); r2d=sp.simplify((sp.Rational(1,4))/((w2[0]/Z2)**2))
res['T1_K2_ratio_differs']=sp.simplify(r2d-(1+o)**-2)!=0
# T2
zD=q**3/(q**2+1)
res['T2_2zD_over_(1+o)']=str(sp.simplify(2*zD/(1+o)))
res['T2_k_tests']={k:bool(sp.simplify((1+o)**k-2*zD)==0) for k in (1,2,3)}
res['T2_equals_q(1+o)']=sp.simplify(2*zD-q*(1+o))==0
# T3 rank r Markov
def markov(r,D,inv=False):
    n=r*r
    def idx(i,j): return i*r+j
    R=sp.zeros(n,n)
    for i in range(r):
        for j in range(r):
            # Rcheck(e_i x e_j) = sum ... Jimbo, basis e_i x e_j -> e_j x e_i structure
            if i==j: R[idx(i,i),idx(i,i)]=q
            elif i<j:
                R[idx(j,i),idx(i,j)]=1            # e_i e_j -> e_j e_i
            else:
                R[idx(j,i),idx(i,j)]=1
                R[idx(i,j),idx(i,j)]=q-1/q       # e_i e_j (i>j) -> e_j e_i + (q-1/q) e_i e_j
    if inv: R=R.inv()
    # partial trace over 2nd factor with D inserted on 2nd factor
    M=sp.zeros(r,r)
    for a in range(r):
        for b in range(r):
            s=0
            for j in range(r):
                for k in range(r):
                    # <e_a e_j| R |e_b e_k> * D_kj  (D diagonal)
                    if j==k: s+=R[idx(a,j),idx(b,k)]*D[k]
            M[a,b]=sp.simplify(s)
    return M
def scalar(M):
    M=sp.simplify(M)
    return M[0,0] if all(sp.simplify(M[i,j]-(M[0,0] if i==j else 0))==0 for i in range(M.rows) for j in range(M.cols)) else None
for r in (2,3,4):
    out={}
    for name,D in {'pivotal':[q**(r+1-2*(i+1)) for i in range(r)],'pivotal_inv':[q**(-(r+1-2*(i+1))) for i in range(r)],
                   'uniform':[1]*r,'pivotal_sq':[q**(2*(r+1-2*(i+1))) for i in range(r)]}.items():
        s=scalar(markov(r,D)); out[name]=None if s is None else str(sp.factor(s))
        if name=='pivotal' and s is not None:
            out['pivotal_over_[r]']=str(sp.factor(sp.simplify(s/qi(r))))
    res['T3_r%d'%r]=out
r=2
sinv=scalar(markov(2,[q**(-(3-2*(i+1))) for i in range(2)],inv=True))
res['T4_Rinv_Kinv_scalar']=None if sinv is None else str(sp.factor(sinv))
sinv2=scalar(markov(2,[q**(3-2*(i+1)) for i in range(2)],inv=True))
res['T4_Rinv_K_scalar']=None if sinv2 is None else str(sp.factor(sinv2))
# T5
res['T5_pp_plus_pm']=sp.simplify(pp+pm)==1
res['T5_pp_minus_half']=str(sp.factor(sp.simplify(pp-sp.Rational(1,2))))
print(json.dumps(res,indent=1,default=str))
json.dump(res,open('computations/probes/gibbs_two_leg_gap_survey/probe_out.json','w'),indent=1,default=str)
