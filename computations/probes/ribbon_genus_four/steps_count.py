"""Steps between letters of two strands, and sums over linked loops of the colours that occur. Exact."""
import sympy as sp
from collections import Counter
s = sp.symbols("s", positive=True); q = s**2
br = lambda n, x=q: sum(x**(n-1-2*j) for j in range(n)); z = lambda e: sp.cancel(sp.together(e)) == 0
lad = lambda a: [a-1-2*i for i in range(a)]
def steps(a, b, c):
    L = [x+c for x in lad(a)]+lad(b)
    return {x-y for x in L for y in L}
def mult(w):
    """colours (dimensions) in a symmetric list of weights, highest weight first"""
    w = Counter(w); r = Counter()
    while +w:
        m = max(+w); k = (+w)[m]; r[m+1] += k
        for x in lad(m+1): w[x] -= k
    return dict(r)
if __name__ == "__main__":
    print("V and W, line weight c: number of steps", {str(c): len(steps(2, 3, c)) for c in (0, sp.Rational(1, 2), 1, 2, 3, 4, 5, 6, 7, 9)})
    for a in range(1, 7):
        for b in range(a, 9):
            S = steps(a, b, 0); gap = S != set(range(-max(S), max(S)+1))
            assert (not gap) == (b == a+1 or a == b == 1), (a, b)
            if b == a+1: assert len(S) == 2*(a+b)-1 and sorted(lad(a)+lad(b)) == list(range(-(b-1), b))
    print("no gap exactly for b = a + 1; then the letters together are one ladder with step 1, and there are 2(a+b) - 1 steps: a < 7, b < 9")
    print("c = a + b gives the ladder of a + b letters with step 2:", all(sorted([x+a+b for x in lad(a)]+lad(b)) == sorted(x+a for x in lad(a+b)) for a in range(1, 7) for b in range(1, 7)))
    d = lambda L: [x-y for x in L for y in L]
    bound = mult(d(lad(2))+d(lad(3))+[x-y for x in lad(2) for y in lad(3)]*2); joined = mult(d(lad(5)))
    print("colours in pairs, bound:", bound, " joined:", joined)
    h = lambda ks: sum(br(2*k) for k in ks)                                 # loop of colour 2 linked with colour k has the value [2k] up to sign
    print("sum over colours 1..9 = [9][10]:", z(h(range(1, 10))-br(9)*br(10)))
    print("bound, colours 1..5: [5][6]:", z(h(range(1, 6))-br(5)*br(6)))
    print("joined, colours 1,3,5,7,9: [10]^2/[2]:", z(h(range(1, 10, 2))-br(10)**2/br(2)), " at q = 1:", h(range(1, 10, 2)).subs(s, 1))
    print("joined with multiplicity one of each pair state (all of Z x Z*): value [2]-loop on 25 states at q = 1:", sum(2*k*m for k, m in joined.items()))
    print("trace over the nine steps, c = 0: [9] at half step:", z(sum(s**(2*x) for x in range(-4, 5)) - br(9, s)) )
    val = lambda x: s**(2*x)+s**(-2*x)                                         # loop of V round the step x
    print("values of a loop of V on the nine steps:", len({sp.expand(val(x)) for x in range(-4, 5)}))
    from itertools import combinations_with_replacement as cwr
    ok = 0
    for r in range(1, 5):
        for D in cwr(range(1, 8), r):
            X = [x for a in D for x in lad(a)]; t = max(D); St = {x-y for x in X for y in X}
            full = St == set(range(-2*(t-1), 2*t-1)); assert full == (t == 1 or t-1 in D); ok += 1
            if full: assert len(St) == 4*t-3
    print("families of up to four strands, degrees up to 7, no gap exactly with t = 1 or t - 1 present:", ok)
    L5 = lad(2)+lad(3)
    print("K^2 on the arrows, factor q^(2d): each step once gives [9]:", z(sum(q**(2*d) for d in range(-4, 5))-br(9)),
          "; all 25 arrows give [5]^2:", z(sum(q**(2*(x-y)) for x in L5 for y in L5)-br(5)**2))
    print("arrows for each step:", dict(sorted(Counter(x-y for x in L5 for y in L5).items())))
    four = Counter({0: 1})
    for _ in range(4): four = Counter({k: 0 for k in ()}) + sum((Counter({u+x: n}) for u, n in four.items() for x in L5), Counter())
    print("colours in four letters of V and W:", dict(sorted(mult(list(four.elements())).items())))
    e = lambda n: sp.expand(br(n)); k = sp.rem(sp.Poly(sp.expand(e(10)*s**18), s), sp.Poly(sp.cyclotomic_poly(40, s), s))
    print("with a top colour of nine set by a root of unity (q^20 = 1), [10] =", k.as_expr())
    R = sp.Rational; y, x, m = 3, -2, R(1, 30)          # exponents of q: charges of V and W, and the line's own crossing
    v, w = -R(1, 2), -R(1, 3); sc = v+m*y*y
    assert sc == w+m*x*x == m*x*y == -R(1, 5)
    print("bound to the line: unit q^(1/30), scale q^(-1/5); turn round charge n', V against W: q^(n'/", 1/(2*m*(y-x)), ")")
    tw = lambda d, r: r+d                              # curl of a strand of degree d and scale r is r q^d
    assert tw(2, v) == R(3, 2) and tw(3, w) == R(8, 3)
    print("one tick, V against W: q^", tw(2, sc)-tw(3, sc), "; weight + charge:", sorted([a+y for a in lad(2)]+[a+x for a in lad(3)]))
    print("nine steps = [5] + [4]:", z(sum(q**d for d in range(-4, 5))-br(5)-br(4)))
