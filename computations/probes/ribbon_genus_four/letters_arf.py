"""Why a chain of 2N-2 arrows of N letters needs N = 0 or 1 mod 4: the quadratic form mod 2 that is 1 on all arrows."""
from itertools import product
def count(Q, n): return sum(Q(v) for v in product((0, 1), repeat=n))
chain = lambda v: (sum(v)+sum(a*b for a, b in zip(v, v[1:]))) % 2
for N in range(2, 9):
    m = 2*N-2
    ones = count(chain, m); arf_chain = int(ones > 2**(m-1))
    # arrows: Q(x, y) = x.y + sum x on sum x = sum y, modulo the all-ones vector
    k = sum((sum(a*b for a, b in zip(v[:N], v[N:]))+sum(v[:N])) % 2 for v in product((0, 1), repeat=2*N) if sum(v) % 2 == 0)//2
    print("letters", N, "Arf of the chain", arf_chain, "Arf of the arrows", int(k > 2**(m-1)))
