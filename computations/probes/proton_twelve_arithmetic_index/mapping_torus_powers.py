import snappy, warnings, json
warnings.filterwarnings("ignore")
from snappy import Link
out={}
for n in range(1,5):
    L=Link(braid_closure=[1,-2]*n+[3,2,1,1,2,3]); M=L.exterior()
    M.canonize()
    for t in range(200):
        if M.num_tetrahedra()==4*n and M.solution_type()=='all tetrahedra positively oriented':
            sh=M.tetrahedra_shapes('rect')
            if all(abs(z-complex(0.5,3**0.5/2))<1e-9 for z in sh): break
        M.randomize(); 
    sh=M.tetrahedra_shapes('rect')
    ok=M.num_tetrahedra()==4*n and all(abs(z-complex(0.5,3**0.5/2))<1e-9 for z in sh)
    G=[list(map(int,r)) for r in M.gluing_equations().data]
    sums=[sum(r)%6 for r in G]
    print(n, M.num_tetrahedra(), M.num_cusps(), ok, 'rows',len(G),'sums mod 6',set(sums))
    out[n]=dict(tets=M.num_tetrahedra(),cusps=M.num_cusps(),regular=ok,gluing=G)
json.dump(out,open('mapping_torus_powers.json','w'))
