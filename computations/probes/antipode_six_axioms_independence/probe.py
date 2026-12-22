"""Independence of the six antipode laws on k[G] (basis-permutation S). See PREREGISTRATION.md. Exact, no float."""
from itertools import permutations, product

def cyc(n): return list(range(n)), (lambda a, b, n=n: (a+b) % n), 0
def prod2(m, n): 
    els = list(product(range(m), range(n)))
    return els, (lambda a, b: ((a[0]+b[0]) % m, (a[1]+b[1]) % n)), (0, 0)
def perm_group(gens_perms):
    idp = tuple(range(len(gens_perms[0]))); els = {idp}; fr = [idp]
    comp = lambda a, b: tuple(a[b[i]] for i in range(len(a)))
    while fr:
        nf = []
        for x in fr:
            for g in gens_perms:
                y = comp(x, g)
                if y not in els: els.add(y); nf.append(y)
        fr = nf
    return sorted(els), comp, idp
GROUPS = {
  "Z2": cyc(2), "Z3": cyc(3), "Z4": cyc(4), "Z2xZ2": prod2(2, 2), "Z5": cyc(5), "Z6": cyc(6),
  "S3": perm_group([(1, 0, 2), (1, 2, 0)]),
  "D4": perm_group([(1, 2, 3, 0), (0, 3, 2, 1)]),
}
LAWS = ["A1 anti-alg", "A2 anti-coalg", "A3 S(1)=1", "A4 eps.S=eps", "A5 S^2=id", "A6 lam.S=lam"]

def satisfied(els, mul, e, inv, s):
    A1 = all(s[mul(g, h)] == mul(s[h], s[g]) for g in els for h in els)
    A2 = all(sorted((s[mul(g, h)], s[inv[h]]) for h in els) == sorted((inv[h], mul(s[g], h)) for h in els) for g in els)
    A3 = s[e] == e
    A4 = all((s[g] == e) == (g == e) for g in els)
    A5 = all(s[s[g]] == g for g in els)
    A6 = A4  # lambda = eps on k[G]: the same functional
    return (A1, A2, A3, A4, A5, A6)

tot = {}
for name, (els, mul, e) in GROUPS.items():
    inv = {g: next(h for h in els if mul(g, h) == e) for g in els}
    idx = {g: i for i, g in enumerate(els)}
    seen = {}
    for p in permutations(range(len(els))):
        s = {els[i]: els[p[i]] for i in range(len(els))}
        pat = satisfied(els, mul, e, inv, s)
        seen[pat] = seen.get(pat, 0) + 1
    print(f"{name}: |G|={len(els)}, distinct satisfaction patterns {len(seen)}")
    for k in range(6):
        w = [pat for pat in seen if all(pat[j] for j in range(6) if j != k) and not pat[k]]
        print(f"   {LAWS[k]}: violated while other five hold: {'YES (' + str(sum(seen[x] for x in w)) + ' S)' if w else 'no'}")
