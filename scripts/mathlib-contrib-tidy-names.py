#!/usr/bin/env python3
"""Propose tidy, semantically grouped module names for MathlibContrib (epic qou-tcvs).

Owner 2026-12-29: names must be "tidy, organized names w/ approparite smenatic grouping",
checked by scripts/mathlib-contrib-naming-audit.py. This script proposes the names:

  1. Drop folders that name a qou paper chapter or a qou bucket (MassTheory, Nuclear,
     StandardModel, Core, Analytic, ...).
  2. File names become UpperCamelCase (Mathlib's file style).
  3. A file left directly in a Mathlib area gets the Mathlib topic it builds on: the
     `Mathlib.<Area>.<Topic>` it imports, weighted by how rare that topic is in the
     package (inverse document frequency) and inherited a third at a time through its
     MathlibContrib imports. A file that imports only tactics is grouped by what its
     statements use (Polynomial, Matrix, sums, ℝ, ℂ, ℤ, ℕ, ...). A theme area
     (LowDimTopology, QuantumAlgebra) groups by keyword families of the file name.
  4. A topic folder that would hold fewer than three files is not created.

Usage: python3 scripts/mathlib-contrib-tidy-names.py <dir holding MathlibContrib.lean> [map.json]
                                                    [--only modules.txt]
Writes {old module: new module} for the modules whose name changes. The move itself is
`git mv` in the fork plus an import rewrite there and in qou's shims.

A whole-package run is NOT idempotent: a second pass over already tidied names still
proposes moves, because the topic weights change as the package grows. So after the
first tidy, every batch runs with `--only`, a file listing the batch's modules (one per
line). Those are named; every other module keeps its name, counts toward the
small-folder rule under that name, and is checked for collisions.
"""
import collections, json, math, os, re, sys

_args = sys.argv[1:]
ONLY = None
if "--only" in _args:
    _i = _args.index("--only")
    ONLY = {l.strip() for l in open(_args[_i + 1]) if l.strip()}
    del _args[_i:_i + 2]
SRC = _args[0] if len(_args) > 0 else "."
OUTMAP = _args[1] if len(_args) > 1 else "/dev/stdout"
_print = print
print = lambda *a, **k: _print(*a, file=sys.stderr)  # noqa: E731  (report on stderr)
PF=frozenset("""Analytic Core MassTheory Nuclear StandardModel BraidsAndKnots BringsSurface Observations
FluidDynamics PreTranscription EightfoldWay Confinement LiftingDescent Gravity
QuantumObservableUniverses Molecular QBeta Probes Audit DiscussionReview Electromagnetism
LeastAction MathlibExt Mathlib Chemistry Cosmology Leptons Spacetime Units Interactions
Transcendental MathlibInfra BraidKnot Photon GaugeGroups
BraidKnotOctonion HeckeTemperleyLieb QCalculus ToricConicOpt TwistedFrobeniusHopf
CompactQuantumMetrics Electrical""".split())
MATHAREAS={"Algebra","RingTheory","LinearAlgebra","GroupTheory","RepresentationTheory","FieldTheory","NumberTheory","Analysis","MeasureTheory","Probability","Topology","AlgebraicTopology","Geometry","AlgebraicGeometry","CategoryTheory","Combinatorics","Data","Order","Logic","SetTheory","Dynamics","Computability"}
SKIPTOP={"Basic","Defs","Lemmas","Instances","Tactic","Notation"}
mods={}
for dp,ds,fs in sorted(os.walk(os.path.join(SRC,'MathlibContrib'))):
    for f in sorted(fs):
        if f.endswith('.lean'): mods[os.path.relpath(os.path.join(dp,f),SRC)[:-5].replace(os.sep,'.')]=os.path.join(dp,f)
imp={m:re.findall(r'^\s*(?:public\s+)?import\s+([\w.]+)',open(p).read(),re.M) for m,p in mods.items()}
def direct(m):
    out=set()
    for x in imp[m]:
        q=x.split('.')
        if q[0]=='Mathlib' and len(q)>=4 and q[1] in MATHAREAS and q[2] not in SKIPTOP: out.add((q[1],q[2]))
    return out
D={m:direct(m) for m in mods}
df=collections.Counter(t for s in D.values() for t in s)
idf={t:math.log(len(mods)/(1+n)) for t,n in df.items()}
memo={}
def topics(m,depth=0):
    if m in memo: return memo[m]
    memo[m]=collections.Counter(); c=collections.Counter()
    for t in D[m]: c[t]+=idf[t]
    for x in imp[m]:
        if x in mods:
            for k,v in topics(x).items(): c[k]+=v/3
    memo[m]=c; return c
_GREEK = {
    "α": "Alpha", "β": "Beta", "γ": "Gamma", "δ": "Delta", "ε": "Epsilon",
    "ζ": "Zeta", "η": "Eta", "θ": "Theta", "ι": "Iota", "κ": "Kappa",
    "λ": "Lambda", "μ": "Mu", "ν": "Nu", "ξ": "Xi", "π": "Pi", "ρ": "Rho",
    "σ": "Sigma", "ς": "Sigma", "τ": "Tau", "υ": "Upsilon", "φ": "Phi",
    "χ": "Chi", "ψ": "Psi", "ω": "Omega",
    "Α": "Alpha", "Β": "Beta", "Γ": "Gamma", "Δ": "Delta", "Ε": "Epsilon",
    "Ζ": "Zeta", "Η": "Eta", "Θ": "Theta", "Ι": "Iota", "Κ": "Kappa",
    "Λ": "Lambda", "Μ": "Mu", "Ν": "Nu", "Ξ": "Xi", "Π": "Pi", "Ρ": "Rho",
    "Σ": "Sigma", "Τ": "Tau", "Υ": "Upsilon", "Φ": "Phi", "Χ": "Chi",
    "Ψ": "Psi", "Ω": "Omega",
}
def camel(s):
    if any(ch in _GREEK for ch in s):
        s = "".join(("_" + _GREEK[ch] + "_") if ch in _GREEK else ch for ch in s)
    if '_' in s or s[:1].islower():
        return ''.join(w[:1].upper()+w[1:] for w in s.split('_') if w)
    return s
CONTENT=[("Algebra","Polynomial",r"\bPolynomial\b|\bX\s*\^|Polynomial\.(eval|C|X)"),
 ("LinearAlgebra","Matrix",r"\bMatrix\b|!!\["),
 ("Algebra","BigOperators",r"∑|∏|Finset\.(sum|prod)"),
 ("Analysis","Calculus",r"\bderiv\b|HasDerivAt|\bintegral\b|∫"),
 ("Data","Complex",r"ℂ|Complex\."),
 ("Data","Real",r"ℝ|Real\."),
 ("Data","Rat",r"ℚ"),
 ("Data","Int",r"ℤ|Int\."),
 ("Data","Nat",r"ℕ|Nat\."),
 ("Algebra","Ring",r"\[\s*(Comm)?Ring\b|\[\s*Field\b")]
THEMEKW={"LowDimTopology":[("Braids",r"Braid"),("Knots",r"Knot|Jones|Writhe|Skein|Trefoil|FigureEight|Twist|Torus|Seifert|Alexander|Vassiliev"),
   ("Links",r"Link|Linking|Hopf|Milnor"),("Hyperbolic",r"Hyperbolic|Cusp|Ideal|Tetrahedr|Angle|Volume|Bloch|Gromov|Schlafli|Lobachevsky"),
   ("Homotopy",r"Kan|Singular|Horn|Path|Loop|Covering|Cover|Excision|Fibration|Plus")],
 "QuantumAlgebra":[("Hecke",r"Hecke|Iwahori|ArikiKoike|Yokonuma|Markov|Plancherel|Wenzl|Ocneanu"),("TemperleyLieb",r"TemperleyLieb|TL|JonesWenzl"),
   ("HopfAlgebras",r"Hopf|Comodule|Antipode|Bialgebra|Frobenius|Drinfeld"),("Crystals",r"Crystal|KLR|PBW|MisraMiwa|Kashiwara"),
   ("SchurWeyl",r"SchurWeyl|SkewHowe|SixJ|ClebschGordan|Casimir|Tilting|KZ|Cluster"),
   ("QuantumPlanes",r"QuantumPlane|QuantumAffine|QuantumSpace|QuantumTorus|QuantumMatrix|QuantumSL"),
   ("QuantumWeights",r"QuantumWeight|QuantumModular"),
   ("QuantumGroups",r"Quantum")],
 "ArithmeticGeometry":[("EllipticAndModular",r"Elliptic|Weierstrass|Tate|Modular|Eisenstein|Siegel|Theta|Bring|Curve|Jacobian"),
   ("ZetaAndPolylog",r"Zeta|Dirichlet|Polylog|Coleman|Padic|BostConnes|Gelfond|Hermite|Lindemann|Frobenius|Galois")],
 "ElectricalNetworks":[("KronAndResistance",r"Kron|Schur|Laplacian|Conductance|Effective|Resistance|Rayleigh|Kirchhoff|Thomson|Harmonic"),
   ("PlanarNetworks",r"YDelta|StarMesh|Tet|Planar|Circular|Network|Graph|Grid|Ladder")],
 "QSeries":[("PochhammerAndBinomial",r"Pochhammer|Binomial|Gaussian|QInt|QFactorial|Jackson|Thomae"),
   ("ThetaAndRogers",r"Theta|Rogers|Ramanujan|Habiro|Dilogarithm|Faddeev|Partition|Lambert")]}
def content(m):
    b=open(mods[m]).read()
    sc={(a,t):len(re.findall(rx,b)) for a,t,rx in CONTENT}
    best=max(sc,key=lambda k:(sc[k], -[x[:2] for x in CONTENT].index(k)))
    return best if sc[best] else ("Logic","Basic")
new={}
if ONLY is not None:
    _miss = sorted(ONLY - set(mods))
    if _miss: sys.exit(f"--only names {len(_miss)} module(s) not in the package: {_miss[:5]}")
for m in sorted(mods):
    if ONLY is not None and m not in ONLY:
        new[m] = m.split('.'); continue
    q=m.split('.'); area=q[1]; mid=[x for x in q[2:-1] if x not in PF]; f=camel(q[-1])
    if not mid:
        t=topics(m) if area in MATHAREAS else None
        if t:
            (a,tp),_=t.most_common(1)[0]
            if area in MATHAREAS: area=a
            mid=[tp]
        elif area in THEMEKW:
            for nm,rx in THEMEKW[area]:
                if re.search(rx,q[-1]): mid=[nm]; break
        elif area in MATHAREAS:
            a,tp=content(m)
            if area in MATHAREAS: area=a
            mid=[tp] if tp!="Basic" else []
    new[m]=['MathlibContrib',area]+mid+[f]
cnt=collections.Counter(tuple(v[:-1]) for v in new.values())
for m,v in list(new.items()):
    if ONLY is not None and m not in ONLY: continue
    if len(v)==4 and cnt[tuple(v[:-1])]<3 and not [x for x in m.split('.')[2:-1] if x not in PF]:
        new[m]=v[:2]+[v[-1]]
N={m:('.'.join(v) if ONLY is not None and m not in ONLY else
     '.'.join(x for i,x in enumerate(v) if i==0 or x!=v[i-1])) for m,v in new.items()}
# A tidied name that is already taken (by a module that keeps its name, or by another
# module of the batch) keeps a marker of where it came from: the Analytic marker of the
# transcendental tree, else its first dropped folder. Mathlib does the same with
# `Basic`/`Defs` splits; a remaining clash is reported and stops the batch.
def _marker(m):
    dropped=[x for x in m.split('.')[2:-1] if x in PF]
    return 'Analytic' if 'Analytic' in dropped else (dropped[0] if dropped else 'Alt')
if ONLY is not None:
    taken=collections.Counter(N.values())
    for m in sorted(ONLY):
        if taken[N[m]]>1 and N[m]!=m:
            taken[N[m]]-=1
            N[m]=N[m]+_marker(m)
            taken[N[m]]+=1
dup=[k for k,c in collections.Counter(N.values()).items() if c>1]
print('modules',len(mods),'changed',sum(N[m]!=m for m in mods),'collisions',len(dup),dup[:8])
dr=collections.Counter('.'.join(v.split('.')[:-1]) for v in N.values())
print('folders',len(dr),'over60',[(k,c) for k,c in dr.most_common(15) if c>60])
print('areas',collections.Counter(v.split('.')[1] for v in N.values()).most_common(12))
json.dump({m:n for m,n in N.items() if m!=n},open(OUTMAP,'w'),indent=0,sort_keys=True)
print('wrote',OUTMAP)
if dup: sys.exit(f"{len(dup)} name collision(s): {dup[:8]}")
