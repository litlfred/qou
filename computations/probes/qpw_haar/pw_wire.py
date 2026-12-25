from fractions import Fraction as F
def qi(m,q): return sum(q**(m-1-2*i) for i in range(m))
def dim3(a,b,q): return qi(a+1,q)*qi(b+1,q)*qi(a+b+2,q)/qi(2,q)
ok=True
def chk(name,x,y):
    global ok
    good = x==y; ok&=good; print(("PASS " if good else "FAIL ")+name)
for q in (F(2),F(3),F(5,4)):
    for n in (2,3,4):
        for j in range(1,n+1):
            w=q**(2*(j-1))/sum(q**(2*(k-1)) for k in range(1,n+1))
            chk(f"su{n} w_{j} q={q}", w, q**(2*j-n-1)/qi(n,q))
rec={(1,0,2):F(1,21),(2,0,2):F(1,357),(3,0,2):F(1,5797),(1,1,2):F(1,425),(2,1,2):F(1,7161),(2,1,3):F(1,671671)}
for (a,b,q),v in rec.items(): chk(f"su3 ({a},{b}) q={q}", F(q)**(-2*(a+b))/dim3(a,b,F(q)), v)
print("ALL PASS" if ok else "SOME FAIL")
