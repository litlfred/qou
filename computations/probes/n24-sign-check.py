# Exact sanity checks for the N24 sign test (rational q, Fractions; no measured values).
from fractions import Fraction as R
def qn(n,q): return sum(q**(n-1-2*i) for i in range(n))
Q = [R(1,3),R(1,2),R(9,10),R(1),R(11,10),R(2),R(3),R(7)]
for q in Q:
    assert all(qn(n+1,q) > qn(n,q) for n in range(1,40)), q          # [n]_q strictly increasing
    assert qn(2,q) >= 2                                                # so 1 - x/[2] >= 1/2 on [0,1]
    s = [sum(R((-1)**(n-1))/qn(n,q) for n in range(1,N+1)) for N in (30,31)]
    assert min(s) > 0, (q, s)                                          # f'(1) bracketed above 0
    assert all(qn(n,q) == qn(n,1/q) for n in range(1,10))             # bar invariance
    assert all(qn(k+1,q)/qn(2,q)**k > 0 for k in range(10))            # w_k > 0
print("H1/H2 sanity checks pass for q in", [str(q) for q in Q])
for q in [R(2),R(3),R(5,4)]:
    h = q-1/q
    for n in range(1,8):
        assert h*q**(-n)/(1-q**(-2*n)) == 1/qn(n,q)                    # c_n = 1/[n]_q
print("level-sum identity c_n = 1/[n]_q pass")
