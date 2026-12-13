import re,glob,math,json,sys
M=dict(H=1.00783,Li=7.01600,B=11.00931,C=12.0,N=14.00307,O=15.99491,F=18.99840,Na=22.98977,Si=27.97693,P=30.97376,S=31.97207,Cl=34.96885,K=38.96371,Se=79.91652,Br=78.91834,Te=129.90622,I=126.90447)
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
        nums=[float(x) for x in re.findall(r"(?<![\d.])-?\d+\.\d+(?![\d])",reg)]
        found=[]
        for B in nums:
            if B<=0: continue
            rr=math.sqrt(16.857630/(mu*B))
            for r in nums:
                if abs(r-rr)/rr<0.0015 and 0.5<r<5: found.append((r,B,abs(r-rr)/rr))
        found=sorted(set(found))
        if found: break
      if found: break
    if found:
        near=" ".join(t[max(0,i-1):i+2])
        pref=[f for f in found if str(f[1]) in near or str(f[0]) in near]
        found=pref or sorted(found,key=lambda f:f[2])
        found=found[:1]+[("alt",)+f for f in found[1:]]
    res[k]=dict(status="ok" if found else "NOPAIR",pairs=found,line=(t[i].strip()[:80] if i is not None else ""))
for k,v in res.items(): print(k,v)
json.dump(res,open("docs/audits/diatomic/2026-12-12-qspiral-blind27-parsed.json","w"))
