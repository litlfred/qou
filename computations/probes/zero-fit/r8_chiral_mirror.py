import itertools, math
def prof(q):
    qi=1/q; HA=q-qi; z=q**3/(q**2+1)
    def cd(ti,tj,same):
        if same:
            if {ti[0],tj[0]}=={'p','e'}: return 1.0, -((q**5-qi**5)-HA)
            return 0.0,1.0
        if ti[0]==tj[0]: return 1.0,0.0
        return 1.0,-HA
    lab=[('p',1),('e',1),('p',2),('e',2)]
    res={0:[],1:[],2:[]}
    for perm in itertools.permutations(range(4)):
        Phi=0.0
        for i in range(4):
            for j in range(i+1,4):
                si,sj=lab[perm[i]],lab[perm[j]]
                c,d=cd(si[0]+str(si[1]),sj[0]+str(sj[1]),si[1]==sj[1])
                if c==0.0 and d==1.0: continue
                a,b=0.0,1.0
                for _ in range(j-i): a,b=a*(c*HA+d)+b*c, a*c+b*d
                Phi+=math.log(abs(z*a+b))
        pp=[k for k in range(4) if lab[perm[k]][0]=='p']
        res[pp[1]-pp[0]-1].append(Phi)
    return res
q0=1.10997858275
A,B=prof(q0),prof(1/q0)
agg={"min":min,"mean":lambda v:sum(v)/len(v)}
for rname,sides in (("R8a",(A,A,B)),("R8b",(B,A,A))):
    for an,f in agg.items():
        P=[f(sides[s][s]) for s in range(3)]
        out=f"{rname} {an}: Phi(s)={[round(x,5) for x in P]}"
        if P[1]<P[0] and P[1]<P[2]:
            a=0.5*math.log((P[0]-P[1])/(P[2]-P[1])); out+=f"  a={a:+.4f} pred {a*a:.4f} vs H2 1.994"
        else: out+="  no minimum at s=1 -> FAIL"
        print(out)
