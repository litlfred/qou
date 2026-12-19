import re,glob,json,sys
from fractions import Fraction
import sympy as sp
# Exact rational arithmetic throughout: the NIST text numbers are read as exact
# Fractions of their decimal strings; the B_e-r_e cross-check compares squares,
# so no square root is ever taken in floating point.
# Measured inputs, labelled exact decimal strings (most-abundant-isotope atomic
# masses in u, AME2020 / IUPAC, to the digits preregistered; C = 12 exactly by definition).
MASS_U = dict(H="1.00783",Li="7.01600",B="11.00931",C="12.0",N="14.00307",O="15.99491",F="18.99840",Na="22.98977",Si="27.97693",P="30.97376",S="31.97207",Cl="34.96885",K="38.96371",Se="79.91652",Br="78.91834",Te="129.90622",I="126.90447")
M={k: Fraction(v) for k,v in MASS_U.items()}
# h/(8 pi^2 c) in u*Angstrom^2*cm^-1 (B_e = C_ROT/(mu r_e^2)), CODATA-derived, as preregistered
C_ROT=Fraction("16.857630")
TOL=Fraction(15,10000)   # 0.15 % agreement between r and sqrt(C_ROT/(mu B))
def short(tok):
    """the shortest decimal text of an exact decimal token (what str(float(tok)) prints)"""
    neg=tok.startswith("-"); a,b=tok.lstrip("-").split(".")
    a=a.lstrip("0") or "0"; b=b.rstrip("0") or "0"; return ("-" if neg else "")+a+"."+b
def ser(x):
    """exact rational -> JSON number (serialisation only)"""
    return float(sp.N(sp.Rational(x.numerator,x.denominator),60))
FILES={"HF":"hydrogen_fluoride","OH":"Hydroxyl_radical","NH":"Imidogen","CH":"Methylidyne","CS":"Carbon_monosulfide","SO":"Sulfur_monoxide","PN":"Phosphorus_mononitride","CN":"Cyano_radical","C2":"2878889e-Dicarbon","S2":"ce911b75-Sulfur_dimer","BrCl":"8dca9637-bromine_chloride","ClF":"bf450962-chlorine_fluoride","IBr":"ffa20296-iodine_bromide","Se2":"97412c1b-Selenium_dimer","Te2":"5465b695-Ditellurium","BH":"652eb6ac-Borane1","LiH":"3c353ac1-lithium_hydride","NaH":"509b4ff8-Sodium_hydride","NaCl":"8a64cb07-sodium_chloride","SiO":"bf426d47-silicon_monoxide","LiF":"4d00b2d6-Lithium_fluoride","KCl":"c4294e6b-potassium_chloride","B2":"f1af5350-Boron","Si2":"15913565-Silicon_dimer"}
ATOMS={"HF":("H","F"),"OH":("O","H"),"NH":("N","H"),"CH":("C","H"),"CS":("C","S"),"SO":("S","O"),"PN":("P","N"),"CN":("C","N"),"C2":("C","C"),"S2":("S","S"),"BrCl":("Br","Cl"),"ClF":("Cl","F"),"IBr":("I","Br"),"Se2":("Se","Se"),"Te2":("Te","Te"),"BH":("B","H"),"LiH":("Li","H"),"NaH":("Na","H"),"NaCl":("Na","Cl"),"SiO":("Si","O"),"LiF":("Li","F"),"KCl":("K","Cl"),"B2":("B","B"),"Si2":("Si","Si")}
res={}
for k,f in FILES.items():
    t=open(f"computations/data/nist-blind27-text/{f}.txt").read().split("\n")
    has=any("Constants of diatomic molecules" in l for l in t)
    end=([i for i,l in enumerate(t) if re.match(r"\s*Notes\s*$",l)] or [len(t)])[-1]
    xs=[i for i,l in enumerate(t[:end]) if re.match(r"\s*X\b",l) or re.match(r"\s*X\s*\d",l)]
    if not has or not xs: res[k]=dict(status="UNTESTED",has=has); continue
    a,b=ATOMS[k]; mu=M[a]*M[b]/(M[a]+M[b]); found=[]; i=None
    for i in reversed(xs):
      for w in (3,5,8,12):
        reg=" ".join(t[max(0,i-w):i+w])
        toks=re.findall(r"(?<![\d.])-?\d+\.\d+(?![\d])",reg)
        nums=[(Fraction(x),x) for x in toks]
        found=[]
        for B,Bs in nums:
            if B<=0: continue
            rr2=C_ROT/(mu*B)                        # rr^2, exact
            for r,rs in nums:
                # |r-rr|/rr < TOL  <=>  ((1-TOL) rr)^2 < r^2 < ((1+TOL) rr)^2  (r, rr > 0)
                if Fraction(1,2)<r<5 and (1-TOL)**2*rr2<r*r<(1+TOL)**2*rr2:
                    rel=abs(sp.Rational(r.numerator,r.denominator)/sp.sqrt(sp.Rational(rr2.numerator,rr2.denominator))-1)
                    found.append((r,B,sp.N(rel,60),rs,Bs))
        found=sorted({(f[0],f[1]):f for f in reversed(found)}.values())   # dedupe on (r,B)
        if found: break
      if found: break
    if found:
        near=" ".join(t[max(0,i-1):i+2])
        pref=[f for f in found if short(f[4]) in near or short(f[3]) in near]
        found=pref or sorted(found,key=lambda f:f[2])
        found=[tuple(ser(Fraction(str(x))) if isinstance(x,sp.Float) else ser(x) for x in f[:3]) for f in found]
        found=found[:1]+[("alt",)+f for f in found[1:]]
    res[k]=dict(status="ok" if found else "NOPAIR",pairs=found,line=(t[i].strip()[:80] if i is not None else ""))
for k,v in res.items(): print(k,v)
json.dump(res,open("docs/audits/diatomic/2026-12-12-qspiral-blind27-parsed.json","w"))
