import sys, itertools, collections
from fractions import Fraction as F
from probe import run
P = 32003

def perm_mul(u, v):  # apply u then v as words: composition of one-line perms
    return tuple(v[u[i]] for i in range(len(u)))
def length(p):
    return sum(1 for i in range(len(p)) for j in range(i+1, len(p)) if p[i] > p[j])

def nilcox(n):
    els = [p for p in itertools.permutations(range(n))]
    L = {p: length(p) for p in els}
    ident = tuple(range(n))
    pos = [p for p in els if p != ident]
    def mul(u, v):
        w = perm_mul(u, v)
        return w if L[w] == L[u]+L[v] else None
    return pos, L, mul

def rank_mod(rows):
    # rows: list of dict col->val ; sparse Gaussian elimination mod P
    piv = {}
    r = 0
    for row in rows:
        row = dict(row)
        while row:
            c = min(row)
            if c in piv:
                pr = piv[c]; f = row[c]
                for k, v in pr.items():
                    nv = (row.get(k, 0) - f*v) % P
                    if nv: row[k] = nv
                    else: row.pop(k, None)
            else:
                inv = pow(row[c], P-2, P)
                row = {k: v*inv % P for k, v in row.items()}
                piv[c] = row; r += 1; break
    return r

def tor_dims(n, imax, dmax):
    pos, L, mul = nilcox(n)
    # tuples of positive elements grouped by (i, degree)
    cache = {}
    def tuples(i, d):
        key = (i, d)
        if key in cache: return cache[key]
        if i == 0:
            res = [()] if d == 0 else []
        else:
            res = []
            for a in pos:
                if L[a] <= d - (i-1):
                    for t in tuples(i-1, d-L[a]):
                        res.append((a,)+t)
        cache[key] = res; return res
    ranks = {}
    def rk(i, d):  # rank of d_i : B_i,d -> B_{i-1},d
        if (i, d) in ranks: return ranks[(i, d)]
        if i <= 1: ranks[(i,d)] = 0; return 0
        cols = {t: k for k, t in enumerate(tuples(i-1, d))}
        rows = []
        for t in tuples(i, d):
            row = {}
            for j in range(i-1):
                m = mul(t[j], t[j+1])
                if m is None: continue
                nt = t[:j]+(m,)+t[j+2:]
                c = cols[nt]
                row[c] = (row.get(c, 0) + (-1)**j) % P
            row = {k: v for k, v in row.items() if v}
            rows.append(row)
        ranks[(i, d)] = rank_mod(rows); return ranks[(i, d)]
    out = {}
    for i in range(1, imax+1):
        for d in range(i, dmax+1):
            dim = len(tuples(i, d))
            out[(i, d)] = dim - rk(i, d) - rk(i+1, d)
    return out

def anick(lms, g, kmax):
    O = [tuple(m) for m in lms]
    Oset = set(O)
    def has_obstruction_inside_except_suffix(w):
        # any obstruction occurring in w that is not a suffix ... returns list of (start,end)
        res = []
        for m in O:
            for s in range(len(w)-len(m)+1):
                if w[s:s+len(m)] == m: res.append((s, s+len(m)))
        return res
    chains = {1: [((x,), (x,)) for x in range(1, g+1)]}  # (word, last piece)
    for k in range(2, kmax+1):
        new = []
        for w, u in chains[k-1]:
            for tl in range(1, max(len(m) for m in O)+1):
                for t in itertools.product(range(1, g+1), repeat=tl):
                    ut = u+t
                    occ = has_obstruction_inside_except_suffix(ut)
                    ends = [e for s, e in occ]
                    # exactly one obstruction ends at the end, starting inside u (s< len(u)), and none ends earlier
                    if not occ: continue
                    if any(e < len(ut) for s, e in occ): continue
                    suf = [(s, e) for s, e in occ if e == len(ut)]
                    if len(suf) != 1 or suf[0][0] >= len(u): continue
                    if k == 2 and suf[0][0] != 0: continue
                    new.append((w+t, t if k > 1 else ut))
        chains[k] = list(dict.fromkeys(new))
    return chains

if __name__ == "__main__":
    n = int(sys.argv[1]); imax = int(sys.argv[2]); dmax = int(sys.argv[3])
    tor = tor_dims(n, imax, dmax)
    print("Tor_i,d(N_%d) nonzero:" % n, {k: v for k, v in tor.items() if v})
    tot = collections.Counter()
    for (i, d), v in tor.items(): tot[i] += v
    print("Tor_i totals (d<=%d):" % dmax, dict(tot))
    for perm in itertools.permutations(range(n-1)):
        lms, normal, hs = run(n, F(3), perm, 11)
        ch = anick(lms, n-1, imax)
        cnt = {}
        for k in range(1, imax+1):
            c = collections.Counter(len(w) for w, u in ch[k] if len(w) <= dmax)
            cnt[k] = sum(c.values())
        print("order", perm, "#lead", len(lms), "Anick counts (deg<=%d):" % dmax, cnt)
