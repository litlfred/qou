"""Exact check for docs/audits/2027-01-02-share-of-one-pair.md (sympy, no float).

H_n with basis sigma_w, sigma_i^2 = (q - 1/q) sigma_i + 1, symmetrising trace tau(sigma_w) = delta_{w,1},
conditional expectation E: H_{N+1} -> H_{N-1}, E(sigma_w) = sigma_w if w fixes the last two strands, else 0.
"""
import itertools
import sympy as sp

q = sp.symbols('q', positive=True)
h = q - 1/q


def length(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def smul(i, w):  # s_i * w : swap values i, i+1 in the one-line word of w (left action)
    return tuple(i + 1 if x == i else i if x == i + 1 else x for x in w)


def gen_times(i, elt):  # sigma_i * elt
    out = {}
    for w, c in elt.items():
        v = smul(i, w)
        if length(v) > length(w):
            out[v] = out.get(v, 0) + c
        else:
            out[v] = out.get(v, 0) + c
            out[w] = out.get(w, 0) + h * c
    return out


def reduced_word(w):
    w = list(w); word = []
    while True:
        for i in range(len(w) - 1):
            if w[i] > w[i + 1]:
                w[i], w[i + 1] = w[i + 1], w[i]; word.append(i); break
        else:
            return word[::-1]


def mul(a, b):
    out = {}
    for w, c in a.items():
        elt = dict(b)
        for i in reversed(reduced_word_left(w)):
            elt = gen_times(i, elt)
        for v, d in elt.items():
            out[v] = sp.expand(out.get(v, 0) + c * d)
    return {k: v for k, v in out.items() if v != 0}


def reduced_word_left(w):
    # word i_1..i_k with w = s_{i_1} ... s_{i_k} (left actions on values)
    w = tuple(w); word = []
    while length(w) > 0:
        for i in range(len(w) - 1):
            v = smul(i, w)
            if length(v) < length(w):
                word.append(i); w = v; break
    return word


def sym(n):
    return {w: q ** length(w) for w in itertools.permutations(range(n))}


def qint(k):
    return sp.simplify((q ** k - q ** (-k)) / (q - 1 / q))


for N in (2, 3, 4):
    n = N + 1
    x = sym(n)
    c = sp.factor(sp.simplify(sum(q ** (2 * length(w)) for w in x)))
    x2 = mul(x, x)
    ok = all(sp.simplify(x2[w] - c * x[w]) == 0 for w in x)
    c_small = sp.simplify(sum(q ** (2 * length(w)) for w in itertools.permutations(range(N - 1))))
    # E(e_{N+1}) = E(x)/c ; E(x) = x_{N-1} embedded ; so E(e_{N+1}) = (c_small / c) e_{N-1}
    ratio = sp.simplify(c_small / c)
    target = sp.simplify(q ** (-(2 * N - 1)) / (qint(N) * qint(N + 1)))
    # tau-preservation of E on a sample: tau(x * sigma_w) for w in S_{N-1}
    sample = list(itertools.permutations(range(N - 1)))[-1] + (N - 1, N)
    lhs = mul(x, {sample: 1}).get(tuple(range(n)), 0)
    Ex = {w: v for w, v in x.items() if w[-2:] == (N - 1, N)}
    rhs = mul(Ex, {sample: 1}).get(tuple(range(n)), 0)
    # candidate 1: sigma_i x = q x for every i, so [w, e] = 0 for every probe w
    comm = all(sp.simplify(mul({tuple(range(n)): 0} if False else gen_times(i, x), {tuple(range(n)): 1}).get(w, 0) - q * x[w]) == 0
               for i in range(n - 1) for w in x)
    print(f"N={N}: x^2 = c x: {ok}; c = {c}; E(e_(N+1)) / e_(N-1) = {sp.factor(ratio)}; "
          f"equals q^-(2N-1)/([N][N+1]): {sp.simplify(ratio - target) == 0}; "
          f"tau-preserving on sample: {sp.simplify(lhs - rhs) == 0}; sigma_i e = q e for all i: {comm}")
