"""Rules T and M for the lepton connectors c_g = s1^(2g) s2^-1 (s1 s2 s1)^-1.  See PREREGISTRATION.md.
Exact integer SL2(Z) arithmetic for the monodromy; volumes from SnapPy (verified, interval arithmetic where available)."""
import itertools, sys
import snappy

R = ((1, 1), (0, 1)); L = ((1, 0), (1, 1))
def mul(a, b): return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(2)) for j in range(2)) for i in range(2))
def inv(a): return ((a[1][1], -a[0][1]), (-a[1][0], a[0][0]))
S1, S2 = R, inv(L)   # Birman-Hilden image: s1 -> [[1,1],[0,1]], s2 -> [[1,0],[-1,1]]
def phi(word):
    m = ((1, 0), (0, 1))
    for g in word:
        m = mul(m, {1: S1, -1: inv(S1), 2: S2, -2: inv(S2)}[g])
    return m

def positive_word(m):
    """Conjugate m into non-negative entries and factor it as a word in R, L (Anosov, trace > 2)."""
    gens = [R, L, inv(R), inv(L)]
    for n in range(0, 7):
        for p in itertools.product(gens, repeat=n):
            P = ((1, 0), (0, 1))
            for x in p: P = mul(P, x)
            c = mul(mul(P, m), inv(P))
            if min(c[0] + c[1]) < 0: continue
            w, cur = "", c
            while cur != ((1, 0), (0, 1)):
                (a, b), (cc, d) = cur
                if a >= cc and b >= d and (a, b) != (cc, d) or (cc == 0 and a == 1 and b > 0 and d == 1):
                    w += "R"; cur = mul(inv(R), cur)
                elif cc >= a and d >= b:
                    w += "L"; cur = mul(inv(L), cur)
                else: break
                if min(cur[0] + cur[1]) < 0: break
            if cur == ((1, 0), (0, 1)) and "R" in w and "L" in w:
                return w
    return None

def braid_axis_complement(word):
    """closure(word) union braid axis = closure of the 4-braid word * s3 s2 s1 s1 s2 s3."""
    return snappy.Link(braid_closure=list(word) + [3, 2, 1, 1, 2, 3]).exterior()

E = [1, 2, 1]
def connector(g): return [1]*(2*g) + [-2] + [-x for x in reversed(E)]

if __name__ == "__main__":
    v3 = snappy.Manifold("m004").volume() / 2
    print("v3 =", v3)
    for g in range(1, 9):
        c = connector(g); m = phi(c); tr = m[0][0] + m[1][1]
        w = positive_word(m) if tr > 2 else None
        VT = snappy.Manifold("b++" + w).volume() if w else 0
        MT = snappy.Manifold("b++" + w) if w else None
        ident = MT.identify() if w else []
        MM = braid_axis_complement(c); VM = MM.volume()
        print(f"g={g} trace={tr} monodromy={w} Vol_T={VT} id={ident[:2]} Vol_M={VM} M_id={MM.identify()[:2]} ratio={VM/VT if VT else None}")
