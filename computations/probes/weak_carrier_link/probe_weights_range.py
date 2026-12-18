import sympy as sp
from decimal import Decimal
# Inputs as exact decimal strings (no float literals):
#   q0   the substrate q quoted to 12 significant digits (qou_substrate.constants.q_at);
#   MEAS measured masses in MeV, PDG Review of Particle Physics (W boson, charged pion),
#        used only for the one recalled ratio printed at the end.
Q0 = sp.Rational('1.10997858275')
MEAS = {'m_W_MeV': '80377', 'm_pi_pm_MeV': '139.57'}
def fx(x, d):
    # fixed-point print of an exact sympy number: evaluate to 60 digits, round to d places
    return str(Decimal(str(sp.N(x, 60))).quantize(Decimal(1).scaleb(-d)))
q=sp.symbols('q',positive=True); h=q-1/q
s=sp.Matrix([[q,0,0,0],[0,0,1,0],[0,1,h,0],[0,0,0,q]])
def op(M,i,n):
    I=sp.eye(2); out=sp.Matrix([[1]])
    k=0
    mats=[]
    # M acts on sites i,i+1 (0-based)
    idx=0
    out=None
    blocks=[]
    left=sp.eye(2**i); right=sp.eye(2**(n-i-2))
    return sp.kronecker_product(sp.kronecker_product(left,M),right)
def vec(labels):
    v=sp.zeros(2**len(labels),1); idx=0
    for l in labels: idx=idx*2+(0 if l=='u' else 1)
    v[idx]=1; return v
def show(name,labels,P):
    v=vec(labels); w=sp.simplify(P*v)
    n=len(labels); out=[]
    for idx in range(2**n):
        if w[idx]!=0:
            lab=''.join('u' if (idx>>(n-1-k))&1==0 else 'd' for k in range(n))
            out.append((lab,sp.factor(w[idx])))
    print(name,''.join(labels),'->',out)
# two strands
P2=s*s
for a,b in [('u','u'),('u','d'),('d','d'),('d','u')]: show('pair',[a,b],P2)
# strand 3 around bundle (1,2): P = s2 s1 s1 s2 on V^3
S1=op(s,0,3); S2=op(s,1,3); P3=S2*S1*S1*S2
for lab in [('u','u','u'),('u','u','d'),('d','d','u'),('d','d','d')]: show('W-bundle around strand',list(lab),P3)
print('\nq0 values: q^2=%s q^4=%s h=%s'%(fx(Q0**2,5),fx(Q0**4,5),fx(Q0-1/Q0,5)))
print('\nT3 labels: u:+,d:-, e-: -, e+ (dual): +, nu:+, nubar:-, ubar:-, dbar:+, quark Q: u 2/3, d -1/3, e -1, nu 0')
print('example classes: nu-u like T3 -> phase q^2 although Q(nu)=0 ; e- -- d like T3 phase q^2 ; e- - e+ unlike -> exchange')
# range
q0=Q0; k=sp.log(q0)  # exact: log of a rational; 2 sinh(k/2) = sqrt(q0) - 1/sqrt(q0)
print('\nkappa=ln q0=%s ; mass 2sinh(k/2)=%s ; g=q+1/q-2=%s'%(fx(k,6),fx(sp.sqrt(q0)-1/sp.sqrt(q0),6),fx(q0+1/q0-2,6)))
for kk in (1,2,3,4):
    print(' k=%d strands: ratio q0^%d, kappa=%s, range=%s steps'%(kk,kk,fx(kk*k,5),fx(1/(kk*k),4)))
rWpi=sp.Rational(MEAS['m_W_MeV'])/sp.Rational(MEAS['m_pi_pm_MeV'])
print(' pion/W mass ratio recalled %s/%s=%s ; strands needed at fixed q0 for that range ratio ~ %s'%(MEAS['m_W_MeV'],MEAS['m_pi_pm_MeV'],fx(rWpi,1),fx(rWpi,0)))
