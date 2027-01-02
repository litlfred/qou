import re,sys
txt=open(sys.argv[1]).read()
for line in txt.strip().split('\n'):
    m=re.match(r'(\d+) (\d+) positive \[(.*?)\] degenerate (\d+) counterexamples \[(.*?)\]',line)
    if not m: continue
    p,n=int(m[1]),int(m[2]); pos=[int(x) for x in m[3].split(',') if x.strip()]
    pw={pow(2,e,p) for e in range(-6*n-8,6*n+9)}; pw|={(-x)%p for x in pw}
    red=lambda x:any(pow(x,k,p) in pw for k in (1,2,3,4,6))
    intr=[x for x in pos if not red(x)]
    c=pow(2,n-1,p); img=lambda x:c*pow(x,-1,p)%p
    bad=[x for x in intr if img(x) not in intr]
    print(p,n,'positive',len(pos),'reducibility-type',len(pos)-len(intr),'intrinsic',len(intr),'intrinsic not closed:',bad)
