import mpmath as mp
mp.mp.dps=60
rpe=mp.mpf('1836.152673426'); mmu_exp=mp.mpf('206.7682827')
def Fbor(q):
    h=q-1/q; tr=(4+h**2-3*h**4-h**6)/(h**2+4)
    return tr*(q+1/q)*(q**2+1+q**-2)/q**3
R=lambda q:(q**8+q**4-q**2+1)/(q**6*(q**4+1))
hb=lambda q:1-1/q
V=2*mp.clsin(2,mp.pi/3)
carriers={'Vol (check)':lambda q:V/hb(q)**2}
for n in (0,1,2): carriers[f'n={n}']=(lambda n: lambda q:R(q)/hb(q)**(2*n))(n)
for name,X in carriers.items():
    f=lambda q:2*X(q)*Fbor(q)-12-rpe
    grid=[1+mp.mpf(i)/2000 for i in range(1,4001)]
    roots=[]
    for a,b in zip(grid,grid[1:]):
        fa,fb=f(a),f(b)
        if fa*fb<0: roots.append(mp.findroot(f,(a,b),solver='anderson'))
    print(name, 'roots in (1,3]:', len(roots))
    for r in roots:
        p=X(r); print('  q0=',mp.nstr(r,15),' Fbor=',mp.nstr(Fbor(r),10),' mu/e=',mp.nstr(p,12),' rel=',mp.nstr(p/mmu_exp-1,6))
