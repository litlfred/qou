"""Round 2 step 4: C1-C4 of attackA-prereg.md with c+- in Park closed form. No new identifications.
q0 and delta* enter only in the comparison (never in a proof)."""
import mpmath as mp
mp.mp.dps = 50
Vol = 2*mp.clsin(2, mp.pi/3); s3 = mp.sqrt(3)
A = (9+7*s3)/mp.sqrt(2); B = 4*(2+s3)
cp = Vol/(6*mp.pi) + mp.log(mp.cbrt(2)*(A-B))/4
cm = Vol/(6*mp.pi) + mp.log(mp.cbrt(2)*(A+B))/4
print("closed form c+ =", mp.nstr(cp, 40)); print("closed form c- =", mp.nstr(cm, 40))
print("c+ + c- =", mp.nstr(cp+cm, 30), " vs Vol/(3pi)+log2/6-log(2+sqrt3)/4 =", mp.nstr(Vol/(3*mp.pi)+mp.log(2)/6-mp.log(2+s3)/4, 30))
q0 = mp.mpf('1.1099785827513808076'); h = 1-1/q0
tgt = mp.mpf('-2.112e-7'); sig = mp.mpf('0.22e-7')
print("hbar =", mp.nstr(h, 20))
for name, c in (('+', cp), ('-', cm)):
    d1 = (-Vol+4*mp.pi*c)*h**2/Vol
    d2 = 2*h + 4*mp.pi*c*h**2/Vol
    d4 = h**2*(-Vol/(4*mp.pi)+c)/(mp.pi*Vol)
    print(f"lift {name}: C1 delta={mp.nstr(d1,8)} ({mp.nstr(d1/tgt,4)}x)  C2 delta={mp.nstr(d2,8)} ({mp.nstr(d2/tgt,4)}x)  C4 delta={mp.nstr(d4,8)} ({mp.nstr(d4/tgt,4)}x)")
    # constant part as a relative term at N=1/h and N=2pi/h, decomposed
    print(f"   C1 pieces: -h^2 = {mp.nstr(-h**2,6)}, 4pi*Vol/(6pi)*h^2/Vol = 2h^2/3 = {mp.nstr(2*h**2/3,6)}, theta/eta piece = {mp.nstr(4*mp.pi*(c-Vol/(6*mp.pi))*h**2/Vol,6)}")
# exp-small tail size under the charts: |eps(N)| envelope ~ 2*sum over the 2 shortest geodesics e^{-l0 (N+1)/2}
l0 = mp.mpf('1.0870701449957')
for lab, N in (('C1 N=1/h', 1/h), ('C2 N=1/h+1', 1/h+1), ('C4 N=2pi/h', 2*mp.pi/h)):
    env = 4*mp.e**(-l0*(N+1)/2)
    # relative to the leading Vol*N^2/(4pi) (C1/C2/C4 normalise the leading term to Vol/h^2)
    print(f"  tail envelope at {lab} (N={mp.nstr(N,6)}): |eps| <~ {mp.nstr(env,4)}; relative to leading Vol N^2/4pi: {mp.nstr(env/(Vol*N**2/(4*mp.pi)),4)} = {mp.nstr(env/(Vol*N**2/(4*mp.pi))/abs(tgt),4)} x |delta*|")
