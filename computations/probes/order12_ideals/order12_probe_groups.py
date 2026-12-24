"""Part A, B, D of the order-12 probe. Exact (ints, finite fields, sympy). No float. See PREREGISTRATION.md."""
import itertools, hashlib, sys
from collections import Counter
from sympy.combinatorics import Permutation, PermutationGroup

print("prereg sha256", hashlib.sha256(open("PREREGISTRATION.md","rb").read()).hexdigest()[:16])
R = {}
def chk(name, cond, detail=""):
    R[name] = bool(cond); print(("PASS " if cond else "FAIL ") + name, detail)

# ---------- generic finite group helpers on permutation tuples ----------
def pmul(a, b):  # (a*b)(i) = a(b(i))
    return tuple(a[i] for i in b)
def pinv(a):
    r = [0]*len(a)
    for i, x in enumerate(a): r[x] = i
    return tuple(r)
def closure(gens, e):
    S = {e}; fr = [e]
    while fr:
        n = []
        for x in fr:
            for g in gens:
                y = pmul(g, x)
                if y not in S: S.add(y); n.append(y)
        fr = n
    return S
def order(x, e, mul):
    k, y = 1, x
    while y != e: y = mul(y, x); k += 1
    return k
def typ(S, mul, e, inv):
    """histogram of element orders + abelian flag -> name for order 12"""
    h = Counter(order(x, e, mul) for x in S)
    ab = all(mul(x, y) == mul(y, x) for x in S for y in S)
    key = (tuple(sorted(h.items())), ab)
    names = {(((1,1),(2,3),(3,8)),False):"A4",
             (((1,1),(2,7),(3,2),(6,2)),False):"D6",
             (((1,1),(2,1),(3,2),(4,6),(6,2)),False):"Dic3",
             (((1,1),(2,1),(3,2),(4,2),(6,2),(12,4)),True):"Z12",
             (((1,1),(2,3),(3,2),(6,6)),True):"Z2xZ6"}
    return names.get(key, str(key))

# ---------- A1 ----------
def subs12(n):
    e = tuple(range(n)); els = [tuple(p) for p in itertools.permutations(range(n))]
    found = {}
    for g in els:
        for h in els:
            if g > h: continue
            # quick order test via closure with cap
            S = closure([g, h], e)
            if len(S) == 12: found[frozenset(S)] = typ(S, pmul, e, pinv)
    return found
for n in (3, 4, 5):
    f = subs12(n); c = Counter(f.values())
    print(f"A1 S_{n}: subgroups of order 12:", dict(c))
    R[f"A1_S{n}"] = dict(c)
chk("A1_S3_none", R["A1_S3"] == {})
chk("A1_S4_only_A4_once", R["A1_S4"] == {"A4": 1})
chk("A1_S5_A4x5_D6x10", R["A1_S5"] == {"A4": 5, "D6": 10})

# ---------- A2/A3: groups of order 12 as multiplication structures ----------
def mk_perm_group(gens, n):
    e = tuple(range(n)); S = sorted(closure(gens, e))
    return dict(S=S, e=e, mul=pmul, inv=pinv)
def c(*cyc, n):
    p = list(range(n))
    for cy in cyc:
        for i in range(len(cy)): p[cy[i]] = cy[(i+1) % len(cy)]
    return tuple(p)
G = {}
G["A4"] = mk_perm_group([c((0,1,2),n=4), c((0,1),(2,3),n=4)], 4)
G["D6"] = mk_perm_group([c((0,1),n=5), c((0,1,2),n=5), c((3,4),n=5)], 5)
G["Z12"] = mk_perm_group([c((0,1,2),(3,4,5,6),n=7)], 7)
G["Z2xZ6"] = mk_perm_group([c((0,1),n=8), c((2,3,4,5,6,7),n=8)], 8)
# Dic3 = Z3 : Z4, (x,k)(y,l) = (x + (-1)^k y, k+l)
class Dic3: pass
D = [(x,k) for x in range(3) for k in range(4)]
G["Dic3"] = dict(S=D, e=(0,0), mul=lambda a,b: ((a[0]+(-1)**a[1]*b[0])%3, (a[1]+b[1])%4),
                 inv=None)
G["Dic3"]["inv"] = lambda a: next(b for b in D if G["Dic3"]["mul"](a,b)==(0,0))
G["A5"] = mk_perm_group([c((0,1,2,3,4),n=5), c((0,1,2),n=5)], 5)
# SL(2,3) as 2x2 matrices mod 3
def mm(a,b): return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(2))%3 for j in range(2)) for i in range(2))
SL = [((a,b),(cc,d)) for a in range(3) for b in range(3) for cc in range(3) for d in range(3) if (a*d-b*cc)%3==1]
G["SL(2,3)"] = dict(S=SL, e=((1,0),(0,1)), mul=mm, inv=lambda a: next(b for b in SL if mm(a,b)==((1,0),(0,1))))

def ordr(x, g): return order(x, g["e"], g["mul"])
res23 = {}
for name, g in G.items():
    S, e, mul, inv = g["S"], g["e"], g["mul"], g["inv"]
    homs = 0; surj = Counter()
    for a in S:
        for b in S:
            if mul(mul(a,b),a) != mul(mul(b,a),b): continue
            homs += 1
            # generated subgroup
            gens = [a, b]; H = {e}; fr=[e]
            while fr:
                nn=[]
                for x in fr:
                    for s in gens:
                        y = mul(s, x)
                        if y not in H: H.add(y); nn.append(y)
                fr = nn
            if len(H) == len(S):
                V = mul(a, inv(b)); V3 = mul(V, mul(V, V)); Dl = mul(mul(a,b), mul(mul(a,b), mul(a,b)))
                surj[(ordr(a,g), ordr(V,g), ordr(V3,g), ordr(Dl,g))] += 1
    res23[name] = (homs, sum(surj.values()), dict(surj))
    print(f"A2/A3 {name}: |Hom(B3,G)|={homs}, surjective pairs={sum(surj.values())}; (ord s0, ord V, ord V^3, ord Delta^2)->count {dict(surj)}")
chk("A2_Z12_yes", res23["Z12"][1] > 0)
chk("A2_Z2xZ6_no", res23["Z2xZ6"][1] == 0)
chk("A2_A4_yes", res23["A4"][1] > 0)
chk("A2_D6_yes", res23["D6"][1] > 0)
chk("A2_Dic3_yes", res23["Dic3"][1] > 0)
chk("A2_A5_yes_SL23_yes", res23["A5"][1] > 0 and res23["SL(2,3)"][1] > 0)
oc = lambda n, idx: sorted({k[idx] for k in res23[n][2]})
chk("A3_Z12_V_V3_trivial", oc("Z12",1)==[1] and oc("Z12",2)==[1])
chk("A3_D6_ordV3_V3trivial", oc("D6",1)==[3] and oc("D6",2)==[1], f"ordV {oc('D6',1)} ordV3 {oc('D6',2)}")
chk("A3_A4_ordV2_V3_ne1", oc("A4",1)==[2] and oc("A4",2)==[2], f"ordV {oc('A4',1)} ord V^3 {oc('A4',2)}")
print("A3 Dic3 (no prediction): ord V", oc("Dic3",1), "ord V^3", oc("Dic3",2), " A5: ord V", oc("A5",1), "ord V^3", oc("A5",2), " SL(2,3): ord V", oc("SL(2,3)",1), "ord V^3", oc("SL(2,3)",2))

# ---------- A4 coset enumeration ----------
from sympy.combinatorics.free_groups import free_group
from sympy.combinatorics.fp_groups import FpGroup
F, a, b = free_group("a b")
rel_braid = a*b*a*(b*a*b)**-1
cosetres = {}
for n in range(2, 7):
    Gn = FpGroup(F, [rel_braid, (a*b**-1)**n])
    try:
        cosetres[n] = str(Gn.order())   # sympy returns oo when enumeration does not terminate: NOT a proof of infinite
    except Exception as ex:
        cosetres[n] = "error " + type(ex).__name__
print("A4 sympy |B3/<<V^n>>| (oo = enumeration did not terminate; undecided, not a proof of infinite):", cosetres)
if cosetres[3] not in ("oo",) and not cosetres[3].startswith("error"):
    chk("A4_n3_order_divisible_by_12", int(cosetres[3]) % 12 == 0, cosetres[3])
else:
    print("A4 n=3: undecided; prediction conditional on finiteness is vacuous. Rigorous fact: Z12 is a quotient (V^3 -> 1), so IF finite, 12 | order.")

# ---------- A5: FCC set ----------
import itertools as it
nn = sorted({tuple(v) for v in it.product((-1,0,1), repeat=3) if sorted(map(abs,v))==[0,1,1]})
assert len(nn) == 12
def mat_apply(M, v): return tuple(sum(M[i][j]*v[j] for j in range(3)) for i in range(3))
def mat_mul(A,B): return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(3)) for j in range(3)) for i in range(3))
Oh = []
for p in it.permutations(range(3)):
    for s in it.product((1,-1), repeat=3):
        Oh.append(tuple(tuple(s[i] if j==p[i] else 0 for j in range(3)) for i in range(3)))
assert len(Oh) == 48
I3 = ((1,0,0),(0,1,0),(0,0,1))
def det(M):
    return (M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1]) - M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0]) + M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))
def mclos(gens):
    S={I3}; fr=[I3]
    while fr:
        n_=[]
        for x in fr:
            for g in gens:
                y=mat_mul(g,x)
                if y not in S: S.add(y); n_.append(y)
        fr=n_
    return S
subs = set()
for g in Oh:
    for h in Oh:
        if g > h: continue
        S = mclos([g,h])
        if len(S) == 12: subs.add(frozenset(S))
rows = []
for S in subs:
    orb = {mat_apply(M, nn[0]) for M in S}
    stab = [M for M in S if mat_apply(M, nn[0]) == nn[0]]
    allrot = all(det(M)==1 for M in S)
    rows.append((allrot, len(orb), len(stab)))
print("A5 order-12 subgroups of O_h: (all proper rotations?, orbit size of (-1,-1,0)-type vector, stabiliser order) counts:", dict(Counter(rows)))
chk("A5_exactly_T_regular", Counter(r for r in rows if r[1]==12)== Counter({(True,12,1):1}) , "regular ones: " + str(Counter(r for r in rows if r[1]==12)))
chk("A5_nonregular_exist_D3d", any((not r[0]) and r[1]<12 for r in rows) or any(r[1]<12 for r in rows))
# T regular + A3 roots = ordered pairs (i,j): A4 2-transitive
print("A5 A4 on ordered pairs of 4 points: regular =", len({(g[0],g[1]) for g in G['A4']['S']})==12)

# ---------- B1/B2: finite images of the 2-dim Hecke irrep ----------
import sympy as sp
q = sp.symbols('q')
x = sp.symbols('x')
S1 = sp.Matrix([[q,1],[0,-1/q]]); S2 = sp.Matrix([[-1/q,0],[x,q]])
eqs = [sp.simplify(e_) for e_ in (S1*S2*S1 - S2*S1*S2) if sp.simplify(e_)!=0]
sol = sp.solve(eqs[0], x, dict=True)
print("B braid relation solved for x:", sol)
xs = sp.simplify(sol[0][x])
S2 = S2.subs(x, xs)
chk("B_braid_and_hecke", sp.simplify(S1*S2*S1 - S2*S1*S2) == sp.zeros(2) and sp.simplify((S1-q*sp.eye(2))*(S1+sp.eye(2)/q)) == sp.zeros(2) and sp.simplify((S2-q*sp.eye(2))*(S2+sp.eye(2)/q)) == sp.zeros(2), f"x={xs}")
chk("B2_eigenvalue_ratio_minus_q2", sp.simplify(q/(-1/q) + q**2) == 0)
def isprime(n):
    return n>1 and all(n%d for d in range(2,int(n**.5)+1))
def primitive_root_of_order(N, p):
    for g in range(2, p):
        # element of order exactly N: g^((p-1)/N)
        t = pow(g, (p-1)//N, p)
        if all(pow(t, N//r, p) != 1 for r in range(2, N+1) if N % r == 0 and isprime(r)) and pow(t,N,p)==1:
            return t
def pgl_order(N, p):
    t = primitive_root_of_order(N, p)
    ti = pow(t, p-2, p)
    # xs as rational function of q: evaluate mod p
    num, den = sp.fraction(sp.together(xs))
    xv = int(num.subs(q, t)) * pow(int(den.subs(q, t)) % p, p-2, p) % p
    A = ((t, 1), (0, (-ti) % p)); B_ = (((-ti) % p, 0), (xv % p, t))
    def mm_(A_,B__): return tuple(tuple(sum(A_[i][k]*B__[k][j] for k in range(2)) % p for j in range(2)) for i in range(2))
    def norm(M):
        f = next(v for v in (M[0][0],M[0][1],M[1][0],M[1][1]) if v)
        fi = pow(f, p-2, p)
        return tuple(tuple(v*fi % p for v in r) for r in M)
    I2 = ((1,0),(0,1)); Sx = {I2}; fr=[I2]
    while fr:
        nn_ = []
        for M in fr:
            for g in (A, B_):
                y = norm(mm_(g, M))
                if y not in Sx: Sx.add(y); nn_.append(y)
        fr = nn_
        if len(Sx) > 5000: return None
    return len(Sx)
def prime_1_mod(N, start):
    p = start
    while not (isprime(p) and p % N == 1): p += 1
    return p
img = {}
for N in range(2, 31):
    o1 = pgl_order(N, prime_1_mod(N, 1009)); o2 = pgl_order(N, prime_1_mod(N, 20011))
    img[N] = (o1, o2)
print("B1 projective image order of H_3 2-dim irrep, q of order N in F_p (two primes):", img)
chk("B1_primes_agree", all(v[0]==v[1] for v in img.values()))
chk("B1_finite_exactly_N_2_8_12_20", [N for N,v in img.items() if v[0] is not None]==[2,8,12,20] and [img[N][0] for N in (2,8,12,20)]==[6,24,12,60], "PREREG ERROR: B1 predicted finite for every N; actual finite only where -q^2 has order 2,3,4,5 (S3,A4,S4,A5); None = group mod p > 5000, i.e. infinite complex image for N<=30")
print("B1 N giving order 12:", [N for N,v in img.items() if v[0]==12], " order 24:", [N for N,v in img.items() if v[0]==24], " order 60:", [N for N,v in img.items() if v[0]==60])
chk("B1_A4_occurs", any(v[0]==12 for v in img.values()))

# ---------- D: T6 fibre ----------
A_, B_s = sp.symbols('A B')
def xs3(a_,b_): return (a_, b_, 1/(a_*b_))
def Delta(a_,b_):
    x1,x2,x3 = xs3(a_,b_)
    return (x1/x3)*(1-x2/x1)*(1-x3/x2)*(1-x3/x1)
chi1 = lambda a_,b_: sum(xs3(a_,b_))
chi2 = lambda a_,b_: sum(1/t for t in xs3(a_,b_))
# D2 symmetry
x1,x2,x3 = sp.symbols('x1 x2 x3')
def Dx(y): return (y[0]/y[2])*(1-y[1]/y[0])*(1-y[2]/y[1])*(1-y[2]/y[0])
def O_of(y): 
    d = Dx(y); return (sp.simplify(d/sum(y)), sp.simplify(d/sum(1/t for t in y)))
base = (x1,x2,x3)
O0 = O_of(base)
rows_sym = {}
# restrict to prod=1 torus: substitute x3 = 1/(x1 x2) at the end
sub = {x3: 1/(x1*x2)}
O0t = tuple(sp.simplify(t.subs(sub)) for t in O0)
for perm in it.permutations(range(3)):
    for inv_ in (False, True):
        y = tuple(base[perm[i]] for i in range(3))
        if inv_: y = tuple(1/t for t in y)
        Oy = tuple(sp.simplify(t.subs(sub)) for t in O_of(y))
        lab = (perm, inv_)
        kinds = []
        if all(sp.simplify(Oy[i]-O0t[i])==0 for i in range(2)): kinds.append("+O")
        if all(sp.simplify(Oy[i]+O0t[i])==0 for i in range(2)): kinds.append("-O")
        if sp.simplify(Oy[0]-O0t[1])==0 and sp.simplify(Oy[1]-O0t[0])==0: kinds.append("swap")
        if sp.simplify(Oy[0]+O0t[1])==0 and sp.simplify(Oy[1]+O0t[0])==0: kinds.append("-swap")
        rows_sym[lab] = kinds
stab = [k for k,v in rows_sym.items() if "+O" in v]
print("D2 elements of S3 x {inversion} with O(gx)=O(x):", stab)
print("D2 full table:", rows_sym)
chk("D2_stabiliser_is_Z3_cyclic", sorted(stab) == sorted([((0,1,2),False),((1,2,0),False),((2,0,1),False)]))
# D1 mixed volume
def newton_pts(expr):
    P = sp.Poly(sp.expand(sp.numer(sp.together(expr))), A_, B_s)
    return [m for m in P.monoms()], P
def hull(pts):
    pts = sorted(set(pts))
    def cross(o,a,b): return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
    lo=[]; 
    for p_ in pts:
        while len(lo)>=2 and cross(lo[-2],lo[-1],p_)<=0: lo.pop()
        lo.append(p_)
    up=[]
    for p_ in reversed(pts):
        while len(up)>=2 and cross(up[-2],up[-1],p_)<=0: up.pop()
        up.append(p_)
    return lo[:-1]+up[:-1]
def area2(poly):
    s=0
    for i in range(len(poly)):
        x0,y0=poly[i]; x1_,y1_=poly[(i+1)%len(poly)]
        s+=x0*y1_-x1_*y0
    return abs(s)  # twice area
c1, c2 = sp.Rational(2,5), sp.Rational(-3,7)   # generic rational constants (not data)
F1 = sp.together(Delta(A_,B_s) - c1*chi1(A_,B_s)); F2 = sp.together(Delta(A_,B_s) - c2*chi2(A_,B_s))
P1,_ = newton_pts(F1); P2,_ = newton_pts(F2)
H1 = hull(P1); H2 = hull(P2)
Msum = hull([(a_[0]+b_[0], a_[1]+b_[1]) for a_ in H1 for b_ in H2])
MV = (area2(Msum) - area2(H1) - area2(H2)) / 2
print("D1 Newton polygons:", H1, H2, " mixed volume (BKK bound) =", MV)
# quotient dimension at rational points via groebner
w = sp.symbols('w')
def fibre_dim(a0, b0):
    t1 = sp.simplify(Delta(a0,b0)/chi1(a0,b0)); t2 = sp.simplify(Delta(a0,b0)/chi2(a0,b0))
    e1 = sp.numer(sp.together(Delta(A_,B_s) - t1*chi1(A_,B_s))); e2 = sp.numer(sp.together(Delta(A_,B_s) - t2*chi2(A_,B_s)))
    GB = sp.groebner([e1, e2, w*A_*B_s-1], w, A_, B_s, order='grevlex', domain=sp.QQ)
    # count standard monomials
    lms = [sp.Poly(g_, w, A_, B_s).monoms(order='grevlex')[0] for g_ in GB.exprs]
    # enumerate monomials up to degree bound
    cnt = 0
    for i in range(0,30):
        for j in range(0,30):
            for k in range(0,30):
                if i+j+k>40: continue
                if not any(all(m[t]<= (i,j,k)[t] for t in range(3)) for m in lms): cnt += 1
    return cnt, GB
for pt in [(2,3),(sp.Rational(3,2),sp.Rational(5,7)),(5,sp.Rational(1,3)),(7,11)]:
    d,_ = fibre_dim(*pt)
    print("D1 quotient dimension at", pt, "=", d)
    R[f"D1_dim_{pt}"] = d
chk("D1_MV_12", MV == 12)
chk("D1_dims_all_12", all(R[k]==12 for k in R if k.startswith("D1_dim_")))
print("SUMMARY", {k:v for k,v in R.items() if isinstance(v,bool)})
