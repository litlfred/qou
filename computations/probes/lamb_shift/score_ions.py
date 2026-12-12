import mpmath as mp
mp.mp.dps=30
a=1/mp.mpf('137.035999177'); Ry=mp.mpf('109737.31568157'); mc2=2*Ry/a**2
lk={1:mp.mpf('2.984128556'),2:mp.mpf('2.811769893')}
def E(Z,n,o):
    za=Z*a; L=mp.log(1/za**2)
    t=mp.mpf(10)/9-mp.mpf(4)/3*lk[n]-mp.mpf(4)/15+mp.mpf(4)/3*L
    if o>=5: t+=za*(4*mp.pi*(mp.mpf(139)/128-mp.log(2)/2)+5*mp.pi/48)
    if o>=6 and n==1: t+=za**2*(-L**2+(28*mp.log(2)/3-mp.mpf(21)/20)*L-mp.mpf('30.924'))
    return a*za**4*mc2/(mp.pi*n**3)*t
for Z,n,tg,nm in [(6,1,196.0,'C VI 1s'),(8,1,545.98,'O VIII 1s'),(17,2,977,'Cl XVII 2s')]:
    print(nm,[ (o,mp.nstr(E(Z,n,o),6)) for o in (4,5,6)],'target',tg,'ratio(o6 for 1s, o5 for 2s)',mp.nstr(E(Z,n,6 if n==1 else 5)/tg,5))
