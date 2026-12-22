"""Post hoc: which piece of M = conj(flipA c0) . Delta . Phi breaks the walk class?
Runs the main probe for its objects; exact F2. Audit section 2c of
docs/audits/2026-12-13-braid-mirror-vs-bring-reflection.md."""
import sys,runpy,io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    g=runpy.run_path(sys.argv[1])
for k in 'mul inv hstep GENS alpha_t D tauB OrbB classes push LEFT r_star_raw a_star_raw Phi conj_t deltaPhi flipA c0 red'.split(): globals()[k]=g[k]
O=sorted(OrbB)
h=mul(flipA,c0)
def delta(t):
    for s in ['s0','s1','s0']: t=hstep(s,t)
    return t
def cmp(name,f,act):
    eq=sum(1 for t in O if push(act,classes(t))==classes(f(t)))
    meet=sum(1 for t in O if push(act,classes(t))&classes(f(t)))
    print(f'{name:40s} equal {eq:4d}/720  meet {meet:4d}')
ident=lambda c:c
cmp('Phi  vs id',Phi,ident)
cmp('Delta vs id',delta,ident)
for s in GENS: cmp(f'{s} vs id',lambda t,s=s:hstep(s,t),ident)
cmp('conj_h vs L_h',lambda t:conj_t(h,t),LEFT[h])
cmp('conj_h vs id',lambda t:conj_t(h,t),ident)
cmp('conj_flipA vs L_flipA',lambda t:conj_t(flipA,t),LEFT[flipA])
cmp('conj_c0 vs L_c0',lambda t:conj_t(c0,t),LEFT[c0])
cmp('alpha vs alpha_*',alpha_t,a_star_raw)
# is the class set braid-invariant at all? size of union of classes over orbit
allc=set().union(*[classes(t) for t in O])
print('distinct classes over orbit',len(allc))
# full-orbit invariant: union class set of whole orbit is braid-invariant by construction; is it r-invariant?
print('orbit union r-invariant', push(r_star_raw,frozenset(allc))==frozenset(allc), 'alpha-invariant', push(a_star_raw,frozenset(allc))==frozenset(allc))
# conj-equivariance on all triples of orders 2,4,5
