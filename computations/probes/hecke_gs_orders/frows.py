import itertools, sys
from fractions import Fraction as F
q = F(2); h = q - 1/q; z = q**3/(q**2+1)

def hmul_gen(vec, i, n):            # right multiply by sigma_i (i in 0..n-2)
    out = {}
    for w, c in vec.items():
        w2 = list(w); w2[i], w2[i+1] = w2[i+1], w2[i]; w2 = tuple(w2)
        # right multiplication by s_i swaps positions i,i+1 of one-line notation
        if w[i] < w[i+1]:
            out[w2] = out.get(w2, 0) + c
        else:
            out[w2] = out.get(w2, 0) + c
            out[w] = out.get(w, 0) + h*c
    return {k: v for k, v in out.items() if v != 0}

def word_vec(word, n):
    v = {tuple(range(n)): F(1)}
    for i in word: v = hmul_gen(v, i, n)
    return v

def hmul(a, b, n):                    # a * b with b given by T_w expansions: need reduced words
    out = {}
    for w, c in b.items():
        rw = reduced_word(w, n)
        v = dict(a)
        for i in rw: v = hmul_gen(v, i, n)
        for k, x in v.items(): out[k] = out.get(k, 0) + c*x
    return {k: v for k, v in out.items() if v != 0}

def reduced_word(w, n):
    w = list(w); word = []
    # bubble sort to identity; word of w is reverse of swaps (right mult convention)
    changed = True
    while changed:
        changed = False
        for i in range(n-1):
            if w[i] > w[i+1]:
                w[i], w[i+1] = w[i+1], w[i]; word.append(i); changed = True
    return word[::-1]

def trace(vec, n):
    # Markov trace on H_n in T_w basis, recursion w = u * (s_{n-1} s_{n-2} ... s_j)
    if n == 1: return sum(vec.values())
    tot = F(0)
    for w, c in vec.items():
        # find position of n-1 ... decompose: w = u * c_j in one-line right-mult convention
        pos = w.index(n-1)
        if pos == n-1:
            u = w[:n-1]
            tot += c * trace({u: F(1)}, n-1)
        else:
            # w = u' with n-1 moved to end: right-multiplying by s_{n-2},...,s_pos moves letter n-1 from pos to end
            cj = list(range(pos, n-1))        # s_pos ... s_{n-2} applied to u-tilde
            rest = list(w); rest.remove(n-1); u = tuple(rest)   # u in S_{n-1}
            # T_w = T_u sigma_{n-1}... (using n-1 as top generator index n-2): x = s_{n-3}...s_pos part
            # w = u * s_{n-2} * s_{n-3} ... s_pos  (rightmost moves n-1 to pos)
            x = list(range(pos, n-2))[::-1]   # s_{n-3}, ..., s_pos
            # right-multiplying u (in S_{n-1}, extended) by s_{n-2} puts n-1 at position n-2 then swaps leftwards
            vx = {tuple(range(n-1)): F(1)}
            for i in x: vx = hmul_gen(vx, i, n-1)
            prod = hmul({u: F(1)}, vx, n-1)
            tot += c * z * trace(prod, n-1)
    return tot

def span_reduce(vecs_basis, v):
    # basis: list of (pivotkey, vec) echelon; return residual
    v = dict(v)
    for pk, b in vecs_basis:
        if pk in v and v[pk] != 0:
            f = v[pk]/b[pk]
            for k, x in b.items():
                v[k] = v.get(k, 0) - f*x
                if v[k] == 0: del v[k]
    return v

def nf_words(n, rank, maxlen):
    gens = sorted(range(n-1), key=lambda g: rank[g])
    basis = []; kept = []
    for L in range(0, maxlen+1):
        for word in itertools.product(gens, repeat=L):   # lexicographic in rank order
            v = word_vec(word, n)
            r = span_reduce(basis, v)
            if r:
                pk = min(r); basis.append((pk, r)); kept.append((word, v))
    return kept

if __name__ == "__main__":
    for n in (3, 4):
        maxlen = {3: 3, 4: 6}[n]
        grams = []
        for rank in itertools.permutations(range(n-1)):
            kept = nf_words(n, rank, maxlen)
            assert len(kept) == len(list(itertools.permutations(range(n)))), len(kept)
            nonred = [w for w, v in kept if len(v) != 1 or list(v.values())[0] != 1]
            depth = sorted(len(w) for w, v in kept)
            n2 = len(kept)
            G = [[trace(hmul(kept[i][1], kept[j][1], n), n) for j in range(n2)] for i in range(n2)]
            ms = sorted(tuple(sorted(row)) for row in G)
            grams.append(ms)
            print(f"n={n} rank={rank} kept={n2} nonreduced_images={len(nonred)} depths={depth} G_hash={hash(tuple(ms))%10**8}")
        print(f"n={n} all sorted-Gram multisets equal: {all(g == grams[0] for g in grams)}")
