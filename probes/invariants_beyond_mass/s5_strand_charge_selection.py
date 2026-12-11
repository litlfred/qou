# Selection rules for one strand-charge quantum H^0(K) = [2,1^3] on Bring's curve:
# channel rho -> sigma allowed iff <rho (x) [2,1^3], sigma> > 0.
classes=['e','(12)','(12)(34)','(123)','(123)(45)','(1234)','(12345)']
size=[1,10,15,20,20,30,24]
chi={
 '[5]':     [1, 1, 1, 1, 1, 1, 1],
 '[1^5]':   [1,-1, 1, 1,-1,-1, 1],
 '[4,1]':   [4, 2, 0, 1,-1, 0,-1],
 '[2,1^3]': [4,-2, 0, 1, 1, 0,-1],
 '[3,2]':   [5, 1, 1,-1, 1,-1, 0],
 '[2^2,1]': [5,-1, 1,-1,-1, 1, 0],
 '[3,1^2]': [6, 0,-2, 0, 0, 0, 1],
}
ip=lambda a,b: sum(s*x*y for s,x,y in zip(size,a,b))//120
for a in chi:
  for b in chi: assert ip(chi[a],chi[b])==(a==b)
V=chi['[2,1^3]']
names=list(chi)
print('rho -> rho (x) [2,1^3]')
for r in names:
  prod=[x*y for x,y in zip(chi[r],V)]
  dec={s:ip(prod,chi[s]) for s in names if ip(prod,chi[s])}
  print(f'{r:8s}', ' + '.join(f'{m if m>1 else ""}{s}' for s,m in dec.items()))
# Symmetric square of H^0(K): quadratic differentials from products of 1-forms
sq=[(V[i]**2+v2)//2 for i,v2 in enumerate([4,4,4,1,1,0,-1])]  # chi(g^2) list below
# class of g^2 for each class: e,e,e,(123),(123),(12)(34),(12345)
sqidx=[0,0,0,3,3,2,6]
sym2=[(V[i]**2+V[sqidx[i]])//2 for i in range(7)]
alt2=[(V[i]**2-V[sqidx[i]])//2 for i in range(7)]
for nm,c in (('Sym^2 H0(K)',sym2),('Alt^2 H0(K)',alt2)):
  print(nm, c[0], {s:ip(c,chi[s]) for s in names if ip(c,chi[s])})
# H0(K^2) = Sym^2 - [5] (Max Noether; kernel = invariant quadric sum x_i^2)
h02=[a-b for a,b in zip(sym2,chi['[5]'])]
print('H0(K^2)', h02[0], {s:ip(h02,chi[s]) for s in names if ip(h02,chi[s])})
# cross-check with holomorphic Lefschetz/Chevalley-Weil-free check: dimension 3g-3 = 9
