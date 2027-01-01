import sympy as s
q=s.symbols('q',positive=True);h=q-1/q;K=s.kronecker_product;I=s.eye(2)
S=s.Matrix([[q,0,0,0],[0,0,1,0],[0,1,h,0],[0,0,0,q]]);f=lambda m:m.applyfunc(s.factor)
P1=f((q*s.eye(4)-S)/(q+1/q));P2=f(s.eye(4)-P1)
sg=s.Matrix([0,q,-1,0]);d=s.Matrix([0,1]);Z=lambda m:f(m)==s.zeros(*m.shape)
assert Z(S*S-h*S-s.eye(4)) and Z(S*sg+sg/q) and Z(P2*sg)
show=lambda v,n:{f'{i:0{n}b}'.replace('0','u').replace('1','d'):x for i,x in enumerate(v) if x!=0}
print('emit  ',show(f(K(I,P2)*K(S,I)*K(d,sg)),3))
print('absorb',show(f(K(P1,P2)*K(I,K(S,I))*K(K(d,d),sg)),4))
r={'':{'0':{'0':1},'1':{'1':1}},'0':{'0':{'':1,'0':h},'1':{'01':1}},'1':{'1':{'':1,'1':h},'0':{'10':1}},'01':{'1':{'0':1,'01':h},'0':{'010':1}},'10':{'0':{'1':1,'10':h},'1':{'010':1}},'010':{'0':{'01':1,'010':h},'1':{'10':1,'010':h}}}
# 010*1 = 101*1 = 10(1)(1) = 10 + h 101 ; 010*0 = 01 + h 010
def nf(w):
    a={'':s.Integer(1)}
    for g,e in w:
        b={}
        for k,c in a.items():
            for x,y in r[k][g].items(): b[x]=b.get(x,0)+c*y
            if e<0: b[k]=b.get(k,0)-h*c
        a={k:s.factor(v) for k,v in b.items() if s.factor(v)!=0}
    return a
p=lambda g,n,e=1:[(g,e)]*n
for k,x in dict(e=p('0',1)+p('1',1)+p('0',1),mu=p('0',4)+p('1',1,-1),tau=p('0',6)+p('1',1,-1),pi=p('0',2),W=p('0',4),Z=p('0',6),H=p('0',8),N=(p('0',1)+p('1',1,-1))*3,T35=(p('0',1)+p('1',1))*5).items():
    n=nf(x);print(k,len(x),'longest',max(map(len,n)),'terms',len(n),sorted(n))
a=s.Matrix([[1,1],[0,1]]);b=s.Matrix([[1,0],[-1,1]]);D=a*b*a;assert D==b*a*b;print(D.tolist(),(D**2).tolist(),(D**4).tolist())
