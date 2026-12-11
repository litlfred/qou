"""z_D in the Geck-Lambropoulou family. See PREREGISTRATION.md. Exact mpq."""
from gmpy2 import mpq as F
q = F("1.1099785827513808"); qi = 1/q; zD = q**3/(q**2+1)
def hooks(lam):
    conj = [sum(1 for x in lam if x > j) for j in range(lam[0])]
    return [(lam[i]-j-1)+(conj[j]-i-1)+1 for i in range(len(lam)) for j in range(lam[i])]
def y(lam, z):
    num = F(1); den = F(1)
    for i in range(len(lam)):
        for j in range(lam[i]): num *= q**(2*i)*(q**2-1-q*z)+q**(2*j+1)*z
    for h in hooks(lam): den *= q**(2*h)-1
    return num/den
# T1: skein consistency, symbolic in t via several exact t values. qh^{1/2} = q.
def c(t): return (1+q*t)/(1-q**2)
ok_printed = ok_corrected = True
for t in (F(-1), F(2), F(7, 3), -q**3, F(1, 5)):
    lhs = (-t - q**1)           # Tr(s a)-Tr(s^-1 a)/Tr(a') with printed q_h^{1/2}=q
    lhs_corr = (-t - q**-1)     # with q_h^{-1/2}
    rhs = (q - qi)*c(t)         # (q_h^{1/2}-q_h^{-1/2}) * c   [s - s^-1 = q - 1/q]
    ok_printed &= (lhs == rhs); ok_corrected &= (lhs_corr == rhs)
print("T1 printed q_h^{1/2} consistent:", ok_printed, "| corrected q_h^{-1/2} consistent:", ok_corrected)
# T2/T3
z_of_t = lambda t: -t/c(t)
t_D = zD/(q**2-1-q*zD)
print("T2 z(t_D)==z_D:", z_of_t(t_D) == zD, "| T3 t_D == -q^3:", t_D == -q**3)
# T4
print("T4 y(1,1,1)=0:", y((1,1,1), zD) == 0)
f = {(3,): 1, (2,1): 2, (1,1,1): 1}
print("   sum f y(n=3) =", sum(f[l]*y(l, zD) for l in f), " y(3)=%.12g y(2,1)=%.12g" % (float(y((3,), zD)), float(y((2,1), zD))))
# T5
print("T5 q^-1/c(t_D) == z_D-(q-1/q):", qi/c(t_D) == zD-(q-qi), "| printed q/c:", q/c(t_D) == zD-(q-qi))
