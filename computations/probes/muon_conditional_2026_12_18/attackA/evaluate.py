"""Evaluate the preregistered candidates C1-C4 (attackA-prereg.md). No fitting:
polynomial part Vol(N^2-1)/(4pi) is the theory form (Park 2019 / Mueller 2012) and is
checked on the exact data (third differences -> 0, no linear term); the constant c is read
as A_60 - Vol(59*61)/(4pi) (remainder < 1e-13)."""
import json, mpmath, sys, os
mpmath.mp.dps=50
D=os.path.dirname(os.path.abspath(__file__))
Vol=2*mpmath.clsin(2,mpmath.pi/3)
q0=mpmath.mpf('1.1099785827513808076'); h=1-1/q0
target=mpmath.mpf('-2.112e-7'); sig=mpmath.mpf('0.22e-7')
print("hbar_q0 =",mpmath.nstr(h,20)," 1/hbar =",mpmath.nstr(1/h,20)," 2pi/hbar =",mpmath.nstr(2*mpmath.pi/h,20))
w=mpmath.exp(2j*mpmath.pi/3); trz=2-w
cl=2*mpmath.acosh(trz/2); print("complex length of z=xy:",mpmath.nstr(cl,15))
for lift in ['tp','tm']:
    d=json.load(open(os.path.join(D,lift+'.json')))['data']
    A={int(k):-mpmath.mpf(v['L']) for k,v in d.items()}
    c=A[60]-Vol*(60**2-1)/(4*mpmath.pi)
    eps=lambda N: A[N]-Vol*(N*N-1)/(4*mpmath.pi)-c
    print(f"\n== lift {'+' if lift=='tp' else '-'}: c = {mpmath.nstr(c,15)}")
    # C1: N=1/h, M1=4pi*A_N(poly part) ; delta = (-Vol+4pi c) h^2 / Vol
    d1=(-Vol+4*mpmath.pi*c)*h**2/Vol
    # C2: N-1=1/h -> Vol((m+1)^2-1)=Vol(m^2+2m): delta = 2h + 4pi c h^2/Vol
    d2=2*h+4*mpmath.pi*c*h**2/Vol
    # C3: second difference at even N bracketing 1/h (10 and 12)
    Q=lambda N:(mpmath.pi/2)*(A[N-2]-2*A[N]+A[N+2])
    d3a=(Q(10)-Vol)/Vol; d3b=(Q(12)-Vol)/Vol
    # C4: N=2pi/h, M4=A_N/pi: delta = h^2(-Vol/(4pi)+c)/(pi Vol)
    d4=h**2*(-Vol/(4*mpmath.pi)+c)/(mpmath.pi*Vol)
    # sensitivity (NOT preregistered): MFP normalisation T_N/T_2 under C1: const -> -3Vol/(4pi) - eps(2)... 
    cM=c-A[2]; d1M=(-Vol+4*mpmath.pi*cM)*h**2/Vol
    for name,v in [("C1 N=1/h",d1),("C2 N-1=1/h",d2),("C3 Q_10",d3a),("C3 Q_12",d3b),("C4 N=2pi/h",d4),("C1 with MFP norm T_N/T_2 (sensitivity, not prereg)",d1M)]:
        ok = abs(v-target)<=sig
        print(f"  {name:50s} delta = {mpmath.nstr(v,6):>12s}   ratio to target = {mpmath.nstr(v/target,4):>10s}  {'PASS' if ok else 'FAIL'}")
    # what N would the C3 remainder need (diagnostic only, not a candidate)
    print("  |Q_N-Vol|/Vol for N=26..36:", [ (N, mpmath.nstr(abs(Q(N)-Vol)/Vol,3)) for N in range(26,38,2)])
    print("  remainder eps(N) N=20,30,40,50:",[mpmath.nstr(eps(N),3) for N in (20,30,40,50)])
