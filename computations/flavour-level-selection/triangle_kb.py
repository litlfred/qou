# Knuth-Bendix (shortlex) for monoid <x,y | xx, yyy, (xy)^N> with proof tracking.
# Words are strings over 'x','y'. Proof of rule: list of steps (word_i -> word_{i+1}), step=(rule_id, prefix, suffix, dir)
import sys, json
def key(w): return (len(w), w)
def build(N):
    rules=[]  # (l, r, proof) proof = list of steps from l to r
    def add(l,r,proof):
        rules.append((l,r,proof)); return len(rules)-1
    add('xx','',('H',0)); add('yyy','',('H',1)); add('xy'*N,'',('H',2))
    def reduce(w):
        steps=[]
        changed=True
        while changed:
            changed=False
            for i,(l,r,_) in enumerate(rules):
                if l is None: continue
                k=w.find(l)
                if k>=0:
                    p,s=w[:k],w[k+len(l):]
                    steps.append((i,p,s,+1)); w=p+r+s; changed=True; break
        return w,steps
    done=set()
    while True:
        new=False
        n=len(rules)
        for i in range(n):
            for j in range(n):
                if (i,j) in done: continue
                done.add((i,j))
                li,ri,_=rules[i]; lj,rj,_=rules[j]
                if li is None or lj is None: continue
                # overlaps: suffix of li = prefix of lj, proper
                for k in range(1,min(len(li),len(lj))):
                    if li[-k:]==lj[:k]:
                        A=li[:-k]; C=lj[k:]; u=li+C
                        a=ri+C; b=A+rj
                        na,sa=reduce(a); nb,sb=reduce(b)
                        if na!=nb:
                            # chain u->a (rule i at p='',s=C), a->*na ; u->b (rule j at p=A,s=''), b->*nb
                            pa=[(i,'',C,+1)]+sa; pb=[(j,A,'',+1)]+sb
                            if key(na)>key(nb): l,r,chain=na,nb,('pair',pa,pb,u)
                            else: l,r,chain=nb,na,('pair',pb,pa,u)
                            add(l,r,chain); new=True
                # also containment: lj inside li (i!=j)
                if i!=j and lj in li and li!=lj:
                    pass
        # interreduce: drop rules whose lhs contains another rule's lhs (keep proofs; just mark unused for reduction)
        if not new: break
        if len(rules)>400: raise Exception("too many")
    # normal forms
    nf=['']; seen={''}; fr=['']
    while fr:
        nfr=[]
        for w in fr:
            for g in 'xy':
                v,_=reduce(w+g)
                if v not in seen: seen.add(v); nf.append(v); nfr.append(v)
        fr=nfr
    return rules,nf,reduce
if __name__=='__main__':
    for N in (2,3,4,5):
        rules,nf,red=build(N); print(N,len(rules),len(nf))
