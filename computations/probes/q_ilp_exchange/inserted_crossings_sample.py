import random,collections,sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from inserted_crossings import *
random.seed(1); R=Rep(fmpq(111,100))  # sample of words with 3 and 4 inserted crossings
for k in (3,4):
    W=[w for w in words(k)] if k==3 else None
    if k==3: W=random.sample(W,4000)
    else:
        W=[]; 
        while len(W)<4000:
            ra,rb=random.randint(0,1),random.randint(0,1); AA=(A*2)[ra:ra+6];BB=(B*2)[rb:rb+6]
            x=[0]+sorted(random.randint(0,6) for _ in range(k-1))+[6]; y=[0]+sorted(random.randint(0,6) for _ in range(k-1))+[6]
            pr=[]
            for j in range(k): pr+=[((2,random.choice((1,-1))),),tuple(AA[x[j]:x[j+1]]),tuple(BB[y[j]:y[j+1]])]
            W.append(tuple(pr))
    c=collections.Counter(); ac=collections.defaultdict(list)
    for p in W:
        w=sum(p,()); t=ctype(perm(w)); ch=R.chars(p); ps=all(v>=0 for v in ch); c[(t,home(w),ps)]+=1
        if ps: v=trM(ch,fmpq(111,100)); ac[t,home(w)].append(int(v.p)/int(v.q))
    print(k); [print(' ',a,c[a]) for a in sorted(c,key=str)]; [print('  action',a,round(min(v),4),round(max(v),4)) for a,v in ac.items()]
