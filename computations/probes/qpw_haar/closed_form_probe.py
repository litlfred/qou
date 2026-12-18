from fractions import Fraction as F
def dq(q,n): return (q**n-q**-n)/(q-q**-1)
def h(q,a,b): return q**(-2*(a+b))/(dq(q,a+1)*dq(q,b+1)*dq(q,a+b+2)/dq(q,2))
data=[(2,1,0,F(1,21)),(2,2,0,F(1,357)),(2,3,0,F(1,5797)),(2,1,1,F(1,425)),(2,2,1,F(1,7161)),(3,1,0,F(1,91)),(3,2,1,F(1,671671)),(5,1,0,F(1,651))]
bad=0
for q,a,b,v in data:
    p=h(F(q),a,b); ok=p==v; bad+=not ok; print(q,a,b,v,p,ok)
print("mismatches",bad)
print("predictions q=2: (2,2)",h(F(2),2,2),"(3,1)",h(F(2),3,1))
