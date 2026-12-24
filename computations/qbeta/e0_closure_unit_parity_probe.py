"""T7-T9 (preregistered: docs/audits/2026-12-04-electron-closure-unit-preregistration.md).

T7  parity of Markov traces under theta: sigma -> -sigma, q -> -q; which candidate units are
    theta-homogeneous; Q_beta classical limits at q -> +1 and q -> -1.
T8  component bookkeeping of the three closure steps of the electron sigma1 sigma2 sigma1.
T9  U-1's factor q: parity-sector decomposition of 1/(q(q-1)); Iwahori normalisation.

Exact sympy throughout. The q0 line at the end is comparison only and enters no claim.
"""
import itertools
import json
import sympy as sp

q = sp.symbols("q")
h = q - 1 / q
z = q**3 / (q**2 + 1)

# ---------- H_3 in the standard basis T_w, w in S_3 (tuples = images of 0,1,2) ----------
E = (0, 1, 2)
S = {1: (1, 0, 2), 2: (0, 2, 1)}


def compose(a, b):  # (a*b)(i) = a(b(i))
    return tuple(a[b[i]] for i in range(3))


def length(w):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if w[i] > w[j])


def mul_gen(i, x):
    """sigma_i * x, x a dict perm -> coeff. sigma^2 = h sigma + 1."""
    out = {}
    s = S[i]
    for w, c in x.items():
        sw = compose(s, w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[w] = out.get(w, 0) + h * c
            out[sw] = out.get(sw, 0) + c
    return out


def word_elt(word):  # word: list of +-1, +-2 ; sigma^-1 = sigma - h
    x = {E: sp.Integer(1)}
    for letter in reversed(word):
        i = abs(letter)
        y = mul_gen(i, x)
        if letter < 0:
            for w, c in x.items():
                y[w] = y.get(w, 0) - h * c
        x = y
    return x


TR = {E: sp.Integer(1), S[1]: z, S[2]: z,
      compose(S[1], S[2]): z**2, compose(S[2], S[1]): z**2,
      compose(compose(S[1], S[2]), S[1]): z * (h * z + 1)}


def tr(word):
    return sp.cancel(sum(c * TR[w] for w, c in word_elt(word).items()))


# T7a: parity of traces.
# Proof for H_3: (i) the basis traces satisfy tr(T_w)(-q) = (-1)^{l(w)} tr(T_w)(q) (checked below);
# (ii) sigma_i T_w = T_{s_i w} or h T_w + T_{s_i w}, and sigma^-1 = sigma - h, so by induction a word
# of length L is sum c_w T_w with c_w(-q) = (-1)^{L - l(w)} c_w(q) (h is odd). Hence
# tr(word)(-q) = (-1)^L tr(word)(q). The enumeration over all words of length <= 6 is a check.
basis_ok = all(sp.cancel(TR[w].subs(q, -q) - (-1) ** length(w) * TR[w]) == 0 for w in TR)
letters = [1, -1, 2, -2]
fails, count = 0, 0
for L in range(0, 7):
    for word in itertools.product(letters, repeat=L):
        t = tr(list(word))
        count += 1
        if sp.cancel(t.subs(q, -q) - (-1) ** L * t) != 0:
            fails += 1
t7a = {"basis_traces_parity": basis_ok, "words_checked_len_le_6": count, "failures": fails}

tau_e = sp.factor(tr([1, 2, 1]))
assert sp.simplify(tau_e - q**3 * (q**4 + 1) / (q**2 + 1)**2) == 0

# T7b: theta-homogeneity of units (as weights w with unit = m_e / w)
def parity(f):
    f = sp.together(f)
    if sp.simplify(f.subs(q, -q) - f) == 0:
        return "even"
    if sp.simplify(f.subs(q, -q) + f) == 0:
        return "odd"
    return "neither"


weights = {"E0 (U-1): q(q-1)": q * (q - 1), "Lambda_cl: h z^2": h * z**2, "Lambda_free: tau_e": tau_e}
t7b = {k: parity(v) for k, v in weights.items()}

# T7c: classical limits of Q_beta/m_e at q -> +1 and q -> -1
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)
assert parity(eps) == "even"
t7c = {k: {"q->+1": str(sp.limit(eps / v, q, 1)), "q->-1": str(sp.limit(eps / v, q, -1))}
       for k, v in weights.items()}

# T8: components. Closure of a 3-braid: cycles of its permutation (sigma_i -> transposition).
def perm_of(word):
    p = E
    for letter in word:
        p = compose(p, S[abs(letter)])
    return p


def components(word):
    p, seen, n = perm_of(word), set(), 0
    for i in range(3):
        if i not in seen:
            n += 1
            j = i
            while j not in seen:
                seen.add(j)
                j = p[j]
    return n


def strand_components(word):
    """Label each strand position by its closure component."""
    p, lab, c = perm_of(word), {}, 0
    for i in range(3):
        if i not in lab:
            j = i
            while j not in lab:
                lab[j] = c
                j = p[j]
            c += 1
    return lab


def crossing_kinds(word):
    """For each letter, is it a crossing between two different components ('inter') or a self-crossing."""
    lab = strand_components(word)
    pos = list(range(3))  # pos[k] = strand currently at position k
    kinds = []
    for letter in word:
        i = abs(letter) - 1
        a, b = pos[i], pos[i + 1]
        kinds.append("inter" if lab[a] != lab[b] else "self")
        pos[i], pos[i + 1] = b, a
    return kinds


e_word, conj = [1, 2, 1], [1, 1, 2]
assert sp.simplify(tr(e_word) - tr(conj)) == 0
t8 = {
    "electron_components": components(e_word),
    "electron_crossings": crossing_kinds(e_word),
    "conjugate sigma1^2 sigma2 crossings": crossing_kinds(conj),
    "h-channel sigma1 sigma2: components": components([1, 2]),
    "1-channel sigma2: components": components([2]),
    "h-channel trace": str(sp.factor(h * tr([1, 2]))),
    "1-channel trace": str(sp.factor(tr([2]))),
    "tau_e(1)": str(tau_e.subs(q, 1)),
    "z(1)": str(z.subs(q, 1)),
}

# T9: parity sectors of 1/(q(q-1)) and Iwahori normalisation
even_part = sp.Rational(1) / (q**2 - 1)          # sum_{k>=1} q^{-2k}
odd_part = (1 / q) / (q**2 - 1)                    # sum_{k>=1} q^{-2k-1}
assert sp.simplify(even_part + odd_part - 1 / (q * (q - 1))) == 0
T = sp.symbols("T")
# T = q sigma: T^2 = q^2 (h sigma + 1) = q h T + q^2
iw_lin, iw_const = sp.expand(q * h), q**2
t9 = {
    "even sector": str(even_part), "even parity": parity(even_part),
    "odd sector": str(odd_part), "odd parity": parity(odd_part),
    "U-1 weight parity": parity(q * (q - 1)),
    "Iwahori T=q sigma: T^2 = (q^2-1) T + q^2; coefficient product": str(sp.factor(iw_lin * iw_const)),
    "g for closure unit": str(sp.factor(h * z**2 / (q - 1))),
    "g(-1) for closure unit": str(sp.factor(h * z**2 / (q - 1)).subs(q, -1)),
}

# comparison only: r(q) = Lambda_cl / E0 at q0 (every E0 row moves by this one factor)
r = sp.factor(q * (q - 1) / (h * z**2))
q0 = sp.Float("1.1099785827513808075916690956107688798744991218736", 50)
out = {"T7a": t7a, "T7b": t7b, "T7c": t7c, "T8": t8, "T9": t9,
       "r = Lambda_cl/E0": str(r), "r(1)": str(r.subs(q, 1)),
       "r(q0) (comparison only)": str(sp.N(r.subs(q, q0), 12))}
print(json.dumps(out, indent=1))
