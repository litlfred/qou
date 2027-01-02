from qou_substrate.witness import _mpf_strict_json_default
from fractions import Fraction
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB
import itertools, json
import mpmath as mp
from qou_substrate.precision import set_compute_dps, fmt
set_compute_dps(40)
R=8
pts=[(x,y,z) for x in range(-R,R+1) for y in range(-R,R+1) for z in range(-R,R+1) if (x+y+z)%2==0]
pts.sort(key=lambda p:(p[0]**2+p[1]**2+p[2]**2,p))
nn=[(a,b,c) for a in (-1,0,1) for b in (-1,0,1) for c in (-1,0,1) if a*a+b*b+c*c==2]
rows=[];S=set()
E=0
for n,p in enumerate(pts[:600],1):
    for d in nn:
        if (p[0]+d[0],p[1]+d[1],p[2]+d[2]) in S: E+=1
    S.add(p)
    rows.append((n,E,mp.mpf(6*n-E)/mp.mpf(n)**(mp.mpf(2)/3)))
sel=[r for r in rows if 2<=r[0]<=500]
p1=all(mp.mpf(926)/1000<=r[2]<=mp.mpf(7862)/1000 for r in sel)
p2=all(r[2]>mp.mpf(3665)/1000 for r in sel)
tail=[r[2] for r in rows if 200<=r[0]<=500]
p3=bool((max(tail)-min(tail))/min(tail)<mp.mpf('0.10'))
print("P1",p1,"P2",p2,"P3",p3,"tail min/max",mp.nstr(min(tail),10),mp.nstr(max(tail),10))
for n in (3,13,55,100,200,500): print((rows[n-1][0],rows[n-1][1],mp.nstr(rows[n-1][2],10)))
print("min k",mp.nstr(min(r[2] for r in sel),10),"max k",mp.nstr(max(r[2] for r in sel),10))
json.dump(_WB.stamp_staleness_metadata(q0_stamped({"P1":bool(p1),"P2":bool(p2),"P3":p3,"rows":[[r[0],r[1],fmt(r[2])] for r in rows if r[0] in (2,3,4,13,55,100,200,300,400,500)]}, "independent", "pure fcc lattice contact-count geometry; never reads q0"), script_path=__file__, engine="mpmath", q0_anchor=False),open("fcc-contact.witness.json","w"),indent=1, default=_mpf_strict_json_default)
