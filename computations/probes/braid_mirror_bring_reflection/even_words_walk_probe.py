"""Post hoc (owner question 2026-12-13, "what about even braid relations?"): the walk class
under even-length words, and the mirror test restricted to even braids. Exact F2.
Usage: python3 even_words_walk_probe.py braid_mirror_bring_reflection_probe.py"""
import sys,runpy,io,contextlib,itertools
with contextlib.redirect_stdout(io.StringIO()):
    g=runpy.run_path(sys.argv[1])
hstep,OrbB,classes,push,r,a,MIRROR=[g[k] for k in 'hstep OrbB classes push r_star_raw a_star_raw MIRROR'.split()]
O=sorted(OrbB); ident=lambda c:c
G=['s0','s0Inv','s1','s1Inv']
for w in itertools.product(G,repeat=2):
    if w[1]==MIRROR[w[0]]: continue
    f=lambda t:hstep(w[1],hstep(w[0],t))
    eq=sum(1 for t in O if classes(f(t))==classes(t))
    print(w,eq)
# mirror test restricted to even words: pair orbit of (beta.tau, mirror(beta).tau) with beta even
tau=g['tauB']; start=(tau,tau); seen={start}; st=[start]
while st:
    p=st.pop()
    for w in itertools.product(G,repeat=2):
        q=(hstep(w[1],hstep(w[0],p[0])),hstep(MIRROR[w[1]],hstep(MIRROR[w[0]],p[1])))
        if q not in seen: seen.add(q); st.append(q)
print('even pair orbit',len(seen))
print('even: mirror vs r equal',sum(1 for u,v in seen if push(r,classes(u))==classes(v)),'vs alpha',sum(1 for u,v in seen if push(a,classes(u))==classes(v)))
