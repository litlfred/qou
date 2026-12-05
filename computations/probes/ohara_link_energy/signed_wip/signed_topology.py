#!/usr/bin/env python3
"""Exact topology of the 8 SIGNED nucleon braid terms (no geometry, no floats).

Words: taken from computations/probes/bring_route2/signed_candidates_probe.py
(proton_terms / neutron_terms), imported verbatim, and checked against
pyhecke.atom.build_nucleon_nf_mp via that probe's expansion_matches_builder
(sum of the 4 terms with weight 1/4 == builder NF in H_3(q0), 50 dps).

Letters are (gen, sign), gen 0-based on 3 strands. Computes, exactly:
  * free reduction and verbatim/reduced-word duplicates;
  * braid equality in B_3 via the reduced Burau representation (faithful on B_3);
  * conjugacy in B_3 by explicit search for a conjugator (Burau-verified), plus
    conjugacy invariants (exponent sum, Burau char poly) to PROVE non-conjugacy;
  * permutation, components, strands/component, signed linking number,
    per-component signed self-crossing sum (2-strand component: T(2,k)),
  * Kauffman-bracket Jones polynomial and Burau (single-variable) Alexander polynomial
    of the closure, signed letters handled (braid_topology.py handles positive only).
No energy, no Q_beta / CODATA / mass input.
"""
import itertools, json, sys
from pathlib import Path
import sympy as sp

HERE = Path(__file__).resolve().parent
QOU = Path("/home/user/qou-main")
sys.path.insert(0, str(QOU / "computations/probes/bring_route2"))
sys.path.insert(0, str(QOU / "computations/probes/ohara_link_energy"))

A, t = sp.symbols('A t')


# ------------------------------------------------------------------ words
def corpus_terms():
    import signed_candidates_probe as S
    pt, nt = S.proton_terms(), S.neutron_terms()
    okp, devp = S.expansion_matches_builder(pt, "uud")
    okn, devn = S.expansion_matches_builder(nt, "udd")
    terms = {}
    for k, w in pt.items():
        terms["P" + k.split("term")[1].replace(" ", "").replace("^", "")] = dict(src=k, word=[tuple(x) for x in w])
    for k, w in nt.items():
        terms["N" + k.split("term")[1].replace(" ", "").replace("^", "")] = dict(src=k, word=[tuple(x) for x in w])
    return terms, dict(proton=(okp, devp), neutron=(okn, devn))


def fmt(w):
    return " ".join(f"s{g}" + ("" if e == 1 else "^-1") for g, e in w)


def free_reduce(w):
    out = []
    for x in w:
        if out and out[-1][0] == x[0] and out[-1][1] == -x[1]:
            out.pop()
        else:
            out.append(x)
    return out


def cyc_reduce(w):
    w = free_reduce(w)
    while len(w) >= 2 and w[0][0] == w[-1][0] and w[0][1] == -w[-1][1]:
        w = w[1:-1]
    return w


def inv_word(w):
    return [(g, -e) for g, e in reversed(w)]


# ------------------------------------------------------------------ Burau (reduced, 3 strands)
def burau_gen(i, n=3):
    M = sp.eye(n - 1)
    if i > 0:
        M[i - 1, i - 1] = 1; M[i - 1, i] = 0
    M[i, i] = -t
    if i > 0: M[i, i - 1] = t
    if i < n - 2: M[i, i + 1] = 1
    return M


_G = {}
def burau(w, n=3):
    key = n
    if key not in _G:
        _G[key] = {}
        for i in range(n - 1):
            g = burau_gen(i, n)
            _G[key][(i, 1)] = g
            _G[key][(i, -1)] = sp.simplify(g.inv())
    B = sp.eye(n - 1)
    for x in w:
        B = B * _G[key][x]
    return B.applyfunc(lambda e: sp.expand(sp.cancel(e)))


def mat_eq(M1, M2):
    return all(sp.simplify(a - b) == 0 for a, b in zip(M1, M2))


def alexander(w, n=3):
    B = burau(w, n)
    return sp.factor(sp.cancel((sp.eye(n - 1) - B).det() * (1 - t) / (1 - t ** n)))


# ------------------------------------------------------------------ combinatorics
def perm_end(w, n=3):
    end = {}
    for s in range(n):
        pos = s
        for g, _ in w:
            if pos == g: pos = g + 1
            elif pos == g + 1: pos = g
        end[s] = pos
    return end


def components(w, n=3):
    end = perm_end(w, n)
    seen, comps = set(), []
    for s in range(n):
        if s in seen: continue
        c, x = [], s
        while x not in seen:
            seen.add(x); c.append(x); x = end[x]
        comps.append(c)
    return comps


def crossings(w, n=3):
    comps = components(w, n)
    lab = {s: ci for ci, c in enumerate(comps) for s in c}
    cur = list(range(n))
    out = []
    for g, e in w:
        out.append((lab[cur[g]], lab[cur[g + 1]], e))
        cur[g], cur[g + 1] = cur[g + 1], cur[g]
    return comps, out


def lk_and_self(w, n=3):
    comps, cr = crossings(w, n)
    nc = len(comps)
    lk = {}
    for a, b in itertools.combinations(range(nc), 2):
        s = sum(e for x, y, e in cr if {x, y} == {a, b})
        assert s % 2 == 0
        lk[f"{a}-{b}"] = s // 2
    selfw = [sum(e for x, y, e in cr if x == y == k) for k in range(nc)]
    return comps, lk, selfw


# ------------------------------------------------------------------ Jones (Kauffman bracket, signed)
def bracket(w, n=3):
    m = len(w)
    def nid(k, p): return (k % m) * n + p
    d = -A ** 2 - A ** -2
    total = 0
    for state in itertools.product((0, 1), repeat=m):
        parent = list(range(m * n))
        def f(x):
            while parent[x] != x:
                parent[x] = parent[parent[x]]; x = parent[x]
            return x
        def u(a, b): parent[f(a)] = f(b)
        expo = 0
        for k, (i, e) in enumerate(w):
            for p in range(n):
                if p not in (i, i + 1): u(nid(k, p), nid(k + 1, p))
            if state[k] == 0:   # vertical smoothing
                u(nid(k, i), nid(k + 1, i)); u(nid(k, i + 1), nid(k + 1, i + 1))
                expo += e       # A for a positive crossing, A^-1 for a negative one
            else:               # horizontal smoothing
                u(nid(k, i), nid(k, i + 1)); u(nid(k + 1, i), nid(k + 1, i + 1))
                expo -= e
        loops = len({f(x) for x in range(m * n)})
        total += A ** expo * d ** (loops - 1)
    return sp.expand(total)


def jones(w, n=3):
    wr = sum(e for _, e in w)
    V = sp.expand((-A ** 3) ** (-wr) * bracket(w, n))
    return sp.expand(V.subs(A, t ** sp.Rational(-1, 4)))  # t = A^-4


def laurent_key(P, x):
    P = sp.expand(P)
    num, den = sp.fraction(sp.together(P))
    c = sp.Poly(sp.expand(num), x).all_coeffs()
    while c and c[-1] == 0: c.pop()
    if c and c[0] < 0: c = [-z for z in c]
    return tuple(int(z) for z in c)


# ------------------------------------------------------------------ conjugacy search in B_3
LETTERS = [(0, 1), (0, -1), (1, 1), (1, -1)]


def reduced_words(maxlen):
    yield []
    frontier = [[]]
    for _ in range(maxlen):
        nf = []
        for w in frontier:
            for x in LETTERS:
                if w and w[-1][0] == x[0] and w[-1][1] == -x[1]: continue
                nf.append(w + [x]); yield w + [x]
        frontier = nf


def find_conjugator(a, b, maxlen=6):
    """Return x with x a x^-1 == b in B_3 (Burau-verified, Burau faithful on B_3), or None."""
    Bb = burau(b)
    Ba = burau(a)
    for x in reduced_words(maxlen):
        Bx = burau(x)
        if mat_eq(Bx * Ba * Bx.inv().applyfunc(sp.cancel), Bb):
            return x
    return None


def conj_invariants(w):
    B = burau(w)
    lam = sp.symbols('lam')
    cp = sp.factor((B - lam * sp.eye(2)).det())
    return dict(exponent_sum=sum(e for _, e in w), burau_charpoly=str(sp.expand(cp)))


def main():
    terms, builder = corpus_terms()
    assert builder["proton"][0] and builder["neutron"][0], builder
    out = dict(builder_check={k: dict(match=v[0], max_dev=v[1]) for k, v in builder.items()}, terms={})
    for name, d in terms.items():
        w = d["word"]
        comps, lk, selfw = lk_and_self(w)
        knot_types = []
        for c, k in zip(comps, selfw):
            if len(c) == 1:
                knot_types.append("unknot (1 strand, no self-crossing)")
            elif len(c) == 2:
                knot_types.append("unknot" if abs(k) == 1 else f"T(2,{k})")
            else:
                knot_types.append(f"{len(c)}-strand component (not classified here)")
        V, D = jones(w), alexander(w)
        d.update(word_str=fmt(w), length=len(w), free_reduced=fmt(free_reduce(w)),
                 cyclically_reduced=fmt(cyc_reduce(w)),
                 permutation=[perm_end(w)[s] for s in range(3)], components=len(comps),
                 strands_per_component=[len(c) for c in comps], component_start_positions=comps,
                 linking_numbers=lk, self_crossing_sum=selfw, component_knot_types=knot_types,
                 jones_t=str(V), alexander_t=str(D), **conj_invariants(w))
        out["terms"][name] = d
        print(f"{name:12s} {d['word_str']}\n   reduced: {d['free_reduced']}  comps={len(comps)} sizes={[len(c) for c in comps]} lk={lk} self={selfw} {knot_types}\n   Jones={V}\n   Alex={D}  expsum={d['exponent_sum']}", flush=True)
    names = list(terms)
    # 1) identical words (verbatim) and equal braids (Burau)
    eq = {}
    for a, b in itertools.combinations(names, 2):
        wa, wb = terms[a]["word"], terms[b]["word"]
        eq[f"{a}|{b}"] = dict(verbatim=wa == wb, free_reduced_equal=free_reduce(wa) == free_reduce(wb),
                             burau_equal=mat_eq(burau(wa), burau(wb)))
    # distinct braids
    reps = []
    for n_ in names:
        if not any(eq.get(f"{r}|{n_}", eq.get(f"{n_}|{r}"))["burau_equal"] for r in reps):
            reps.append(n_)
    out["pairwise_equality"] = eq
    out["distinct_braids"] = reps
    # 2) conjugacy / link classes among distinct braids
    conj = {}
    for a, b in itertools.combinations(reps, 2):
        ia, ib = terms[a], terms[b]
        same_inv = (ia["exponent_sum"] == ib["exponent_sum"] and ia["burau_charpoly"] == ib["burau_charpoly"])
        rec = dict(conjugacy_invariants_equal=same_inv,
                   jones_equal=sp.simplify(sp.sympify(ia["jones_t"]) - sp.sympify(ib["jones_t"])) == 0,
                   jones_equal_up_to_mirror=sp.simplify(sp.sympify(ia["jones_t"]).subs(t, 1 / t) - sp.sympify(ib["jones_t"])) == 0,
                   alexander_equal_up_to_units=laurent_key(sp.sympify(ia["alexander_t"]), t) == laurent_key(sp.sympify(ib["alexander_t"]), t),
                   lk_abs_equal=sorted(abs(v) for v in ia["linking_numbers"].values()) == sorted(abs(v) for v in ib["linking_numbers"].values()),
                   component_types_equal=sorted(ia["component_knot_types"]) == sorted(ib["component_knot_types"]))
        if same_inv:
            x = find_conjugator(ia["word"], ib["word"], maxlen=6)
            rec["conjugator"] = fmt(x) if x is not None else None
        conj[f"{a}|{b}"] = rec
        print(a, b, rec, flush=True)
    out["pairwise_link_comparison"] = conj
    json.dump(out, open(HERE / "topology.json", "w"), indent=1, default=str)


if __name__ == "__main__":
    main()
