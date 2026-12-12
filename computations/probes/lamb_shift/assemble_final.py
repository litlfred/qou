import mpmath as mp
mp.mp.dps=25
a=1/mp.mpf('137.035999177'); Ry=mp.mpf('109737.31568157'); mc2=2*Ry/a**2
lk_lat=mp.mpf('2.90768'); lk_lit=mp.mpf('2.984128556')
for Z,tg,high in ((6,196.0,195.62-183.242),(8,545.98,543.986-493.832)):
    za=Z*a; pref=4*a*za**4*mc2/(3*mp.pi); L0=mp.log(1/za**2)
    lit=pref*(L0-lk_lit+mp.mpf(19)/30)
    nr_lat=pref*(L0-lk_lat+mp.log(2))        # NR loop, K=mc^2, Richardson lattice ln k0
    nr_litlk=pref*(L0-lk_lit+mp.log(2))
    print('Z',Z,'order4: lit Bethe',mp.nstr(lit,6),' NR loop with lattice lnk0',mp.nstr(nr_lat,6),' NR loop with lit lnk0',mp.nstr(nr_litlk,6))
    print('   plus literature higher orders (same increment):',mp.nstr(nr_lat+high,6),'ratio to target',mp.nstr((nr_lat+high)/tg,5))
