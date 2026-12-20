import heapq, json, sys
import sympy as sp
W_=sp.Symbol('w')
def mul(p,q):a,b=p;c,d=q;return (a*c-b*d,a*d+b*c-b*d)
def add(p,q):return (p[0]+q[0],p[1]+q[1])
def neg(p):return (-p[0],-p[1])
def nrm(p):a,b=p;return a*a-a*b+b*b
def mm(X,Y):return (add(mul(X[0],Y[0]),mul(X[1],Y[2])),add(mul(X[0],Y[1]),mul(X[1],Y[3])),add(mul(X[2],Y[0]),mul(X[3],Y[2])),add(mul(X[2],Y[1]),mul(X[3],Y[3])))
def inv(X):a,b,c,d=X;return (d,neg(b),neg(c),a)
def size(X):return sum(nrm(e) for e in X)
o=(0,0);e=(1,0);m1=(-1,0);w=(0,1)
I=(e,o,o,e);NEGI=(m1,o,o,m1)
GEN={'T':(e,e,o,e),'U':(e,w,o,e),'A':(o,m1,e,o),'L':(w,o,o,mul(w,w))}
for k in list(GEN): GEN[k+'i']=inv(GEN[k])
RG={'x':GEN['T'],'xi':GEN['Ti'],'y':(e,o,(0,-1),e)}; RG['yi']=inv(RG['y'])
def ev(word,tab):
    M=I
    for k in word: M=mm(M,tab[k])
    return M
N=4
def m4(X):return tuple((p[0]%N,p[1]%N) for p in X)
# K = image mod 4 of <x,y,-1> (raw, with sign)
K={m4(I)};fr=[m4(I)]
for g in [RG['x'],RG['xi'],RG['y'],RG['yi'],NEGI]: pass
while fr:
    nf=[]
    for X in fr:
        for g in [RG['x'],RG['xi'],RG['y'],RG['yi'],NEGI]:
            Y=m4(mm(X,g))
            if Y not in K:K.add(Y);nf.append(Y)
    fr=nf
print('K',len(K))
def lkey(M):  # left coset M*H ; key = sorted? use min over k in K of M*k mod 4
    Mm=m4(M); return min(m4(mm(Mm,k)) for k in K)
reps={lkey(I):([],I)};fr=[([],I)]
while fr:
    nf=[]
    for wd,M in fr:
        for k in ['T','U','A','L','Ti','Ui','Ai','Li']:
            M2=mm(GEN[k],M);kk=lkey(M2)
            if kk not in reps:reps[kk]=([k]+wd,M2);nf.append(([k]+wd,M2))
    fr=nf
keys=list(reps);print('cosets',len(keys))
def solve(h,maxn=400000):
    # find word V in x,y,(-1) with V = h : right-reduce h by multiplying generators on the right
    pq=[(size(h),h,[])];seen={h}
    while pq and len(seen)<maxn:
        sz,M,wd=heapq.heappop(pq)
        if M==I:return list(reversed(wd)),False
        if M==NEGI:return list(reversed(wd)),True
        for k,g in RG.items():
            M2=mm(M,g)
            if M2 not in seen:seen.add(M2);heapq.heappush(pq,(size(M2),M2,wd+[k]))
    return None,None
inv_name={'x':'xi','xi':'x','y':'yi','yi':'y'}
cert=[]
for ii,kk in enumerate(keys):
    wi,ri=reps[kk]
    for s in ['T','U','A','L','Ti','Ui','Ai','Li']:
        M=mm(GEN[s],ri);kj=lkey(M);j=keys.index(kj);wj,rj=reps[kj]
        h=mm(inv(rj),M)   # r_j^{-1} s r_i in H
        red,sgn=solve(h)
        assert red is not None,(ii,s)
        # h * g_{k1} ... g_{kn} = +-I  =>  h = +-(g_k1...g_kn)^{-1} = +- inv(g_kn)...inv(g_k1)
        Wd=[inv_name[k] for k in red]
        chk=ev(Wd,RG); 
        if sgn: chk=mm(chk,NEGI)
        assert chk==h
        assert mm(GEN[s],ri)==mm(rj,chk)
        cert.append(dict(i=ii,s=s,j=j,W=Wd,neg=sgn))
# distinctness mod 4
for a in range(12):
    for b in range(12):
        if a!=b: assert m4(mm(inv(reps[keys[a]][1]),reps[keys[b]][1])) not in K
json.dump(dict(reps=[reps[k][0] for k in keys],cert=cert,K=sorted(K)),open('index_certificate.json','w'))
print('ok', max(len(c['W']) for c in cert), sum(c['neg'] for c in cert), [reps[k][0] for k in keys])
