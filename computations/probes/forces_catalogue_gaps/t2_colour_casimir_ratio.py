"""T2 probe: colour Casimir exponents from the GL(n) content formula with the SU(n) quotient. Exact (Fraction)."""
from fractions import Fraction as F

def c_u(a, n):
    return F(1, 2) * sum(ai * (ai + n + 1 - 2 * (i + 1)) for i, ai in enumerate(a))

def c_su(a, n):
    return c_u(a, n) - F(sum(a) ** 2, 2 * n)

def dual(a):
    return tuple(-x for x in reversed(a))

def run(n):
    fund = tuple([1] + [0] * (n - 1))
    adj = tuple([1] + [0] * (n - 2) + [-1])
    sing = tuple([0] * n)
    cf, ca = c_su(fund, n), c_su(adj, n)
    # q qbar channels: singlet and adjoint in V x V*
    e_sing = c_su(sing, n) - 2 * cf
    e_adj = ca - 2 * cf
    return cf, ca, e_sing, e_adj

if __name__ == "__main__":
    cf, ca, es, ea = run(3)
    print("n=3  C(fund)=%s  C(adj)=%s" % (cf, ca))
    print("n=3  singlet exponent %s, octet exponent %s, ratio %s" % (es, ea, es / ea))
    assert (cf, ca) == (F(4, 3), F(3)), "P1"
    assert (es, ea) == (F(-8, 3), F(1, 3)) and es / ea == -8, "P2"
    for n in range(2, 8):
        cf, ca, es, ea = run(n)
        assert es / ea == -(n * n - 1), "P3 fails at n=%d" % n
        print("n=%d  ratio %s  = -(n^2-1) = %d" % (n, es / ea, -(n * n - 1)))
    # q q channels at n=3
    n = 3
    cf = c_su((1, 0, 0), n)
    sext, atrip = c_su((2, 0, 0), n) - 2 * cf, c_su((1, 1, 0), n) - 2 * cf
    print("n=3  sextet %s, antitriplet %s" % (sext, atrip))
    assert (sext, atrip) == (F(2, 3), F(-4, 3)), "P4"
    # the content-sum exponent (section 6c) differs from the SU exponent by the constant -1/n on V x V:
    for lam, c in (((2, 0, 0), 1), ((1, 1, 0), -1)):
        assert c_su(lam, n) - 2 * cf == c - F(1, n)
    print("content-sum exponent c(lambda) minus 1/n equals the SU(3) exponent on V x V: OK")
    print("ALL PREREGISTERED PREDICTIONS HELD (P1-P4)")
