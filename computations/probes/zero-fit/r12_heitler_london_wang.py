from mpmath import mp, mpf, exp, log, euler, ei, diff, findroot
mp.dps=40
def parts(R):
    S=exp(-R)*(1+R+R**2/3); Sp=exp(R)*(1-R+R**2/3)
    J1=1/R-exp(-2*R)*(1+1/R); K1=exp(-R)*(1+R)
    J2=1/R-exp(-2*R)*(1/R+mpf(11)/8+3*R/4+R**2/6)
    K2=mpf(1)/5*(-exp(-2*R)*(-mpf(25)/8+23*R/4+3*R**2+R**3/3)+(6/R)*(S**2*(euler+log(R))+Sp**2*ei(-4*R)-2*S*Sp*ei(-2*R)))
    Q=1/R-2*J1+J2; A=S**2/R-2*S*K1+K2
    E=-1+(Q+A)/(1+S**2)
    T=(1+2*S*(K1-S/2))/(1+S**2)
    return E,T,E-T
def E_HL(R): return parts(R)[0]
def E_W(R):
    # minimise zeta^2 T(zR)+zeta V(zR)
    z=mpf(1.15)
    for _ in range(60):
        f=lambda zz: zz**2*parts(zz*R)[1]+zz*parts(zz*R)[2]
        z=findroot(lambda zz: diff(f,zz), z)
    return z**2*parts(z*R)[1]+z*parts(z*R)[2], z
for name,E in (("R12a HL",E_HL),("R12b Wang",lambda R:E_W(R)[0])):
    re=findroot(lambda R: diff(E,R), mpf(1.5))
    V2,V3,V4=[diff(E,re,k) for k in (2,3,4)]
    a1=V3*re/(3*V2); a2=V4*re**2/(12*V2)
    ratio=-mpf(3)/2*(a2-mpf(5)/4*a1**2)
    De=-1-E(re)
    mu=1836.15267343/2
    w=(V2/mu)**0.5*219474.63
    def m(p,o): return f"{float(p):.4f} (obs {o}, miss {100*(o/float(p)-1):+.1f} %)"
    print(f"{name}: r_e/a0 {m(re,1.401)}; D_e/Eh {m(De,0.1745)}; omega_e cm-1 {m(w,4401.2)}; omega_e x_e/B_e {m(ratio,1.994)}")
