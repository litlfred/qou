import sys, itertools, collections
from fractions import Fraction as F

def run(n, h, perm, D):
    g = n-1
    rank = {i+1: perm[i] for i in range(g)}  # generator -> rank
    key = lambda w: (len(w), tuple(rank[x] for x in w))
    def lm(p): return max(p, key=key)
    def add(p, q, c=1):
        r = dict(p)
        for w, v in q.items():
            r[w] = r.get(w, 0) + c*v
            if r[w] == 0: del r[w]
        return r
    def mk(p):
        m = lm(p); c = p[m]
        return m, {w: v/c for w, v in p.items()}
    rules = {}
    def addrule(p):
        m, q = mk(p)
        rules[m] = {w: -v for w, v in q.items() if w != m}  # m -> tail
    for i in range(1, g+1):
        addrule({(i,i):F(1),(i,):F(-h),():F(-1)})
        for j in range(1, g+1):
            if j == i+1: addrule({(i,j,i):F(1),(j,i,j):F(-1)})
            if j > i+1: addrule({(i,j):F(1),(j,i):F(-1)})
    def reduce(p):
        p = dict(p)
        while True:
            hit = None
            for w in sorted(p, key=key, reverse=True):
                for L in range(2, len(w)+1):
                    for s in range(len(w)-L+1):
                        if w[s:s+L] in rules:
                            hit = (w, s, L); break
                    if hit: break
                if hit: break
            if not hit: return p
            w, s, L = hit; c = p.pop(w)
            for t, v in rules[w[s:s+L]].items():
                nw = w[:s]+t+w[s+L:]
                p[nw] = p.get(nw, 0) + c*v
                if p[nw] == 0: del p[nw]
    changed = True
    while changed:
        changed = False
        ms = list(rules)
        # minimal-ize
        for m in ms:
            for m2 in ms:
                if m2 != m and m in rules and m2 in rules and any(m[s:s+len(m2)] == m2 for s in range(len(m)-len(m2)+1)):
                    del rules[m]; break
        ms = list(rules)
        comps = []
        for a in ms:
            for b in ms:
                for k in range(1, min(len(a), len(b))):
                    if a[-k:] == b[:k] and len(a)+len(b)-k <= D:
                        comps.append(a+b[k:] and (a, b, k))
                if a != b and len(b) < len(a):
                    for s in range(1, len(a)-len(b)):
                        if a[s:s+len(b)] == b: comps.append((a, b, -s))
        for a, b, k in comps:
            if a not in rules or b not in rules: continue
            if k > 0:
                w = a+b[k:]
                p1 = {w[:0]+t+b[k:]: v for t, v in rules[a].items()}
                p2 = {a[:-k]+t: v for t, v in rules[b].items()}
                x = add(p1, p2, -1)
            else:
                s = -k
                w = a
                p1 = dict(rules[a])
                p2 = {a[:s]+t+a[s+len(b):]: v for t, v in rules[b].items()}
                x = add(p1, p2, -1)
            x = reduce(x)
            if x:
                addrule(x); changed = True
    lms = sorted(rules, key=key)
    # normal words up to length D
    normal = []
    layer = [()]
    for L in range(0, D+1):
        nl = []
        for w in layer:
            normal.append(w)
            for x in range(1, g+1):
                nw = w+(x,)
                if not any(nw[len(nw)-len(m):] == m for m in rules if len(m) <= len(nw)):
                    nl.append(nw)
        layer = nl
    hs = collections.Counter(len(w) for w in normal)
    return lms, normal, [hs[i] for i in range(max(hs)+1)]

if __name__ == "__main__":
    n = int(sys.argv[1]); D = int(sys.argv[2]); HS = (3,) if n>=5 else (3,5)
    allsets = {}
    for h in HS:
        for perm in itertools.permutations(range(n-1)):
            lms, normal, hs = run(n, F(h), perm, D)
            allsets[(h, perm)] = set(lms)
            print(f"n={n} h={h} order(rank of s1..)={perm} #lead={len(lms)} #normal<=D={len(normal)} hilbert={hs}")
            print("   lead:", [''.join(map(str, m)) for m in lms])
    inter = set.intersection(*allsets.values())
    uni = set.union(*allsets.values())
    print("intersection:", sorted(''.join(map(str, m)) for m in inter), "union size", len(uni))
    for h in [x for x in (3,5) if x in HS]:
        print("h", h, "same lead sets across h:", (len(HS)==1 or all(allsets[(3,p)] == allsets[(5,p)] for p in itertools.permutations(range(n-1)))))
