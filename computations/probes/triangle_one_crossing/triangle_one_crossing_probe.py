"""Is a triangle ONE crossing on a fresh strand?  Preregistered in PREREGISTRATION.md. Scope (a). mpf only."""
import sys, json, itertools
from pathlib import Path
MYDIR = Path(__file__).resolve().parent
HERE = MYDIR
sys.path.insert(0, str(MYDIR.parent / "edge_share_triangle_count"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import q0_stamped  # noqa: E402
set_compute_dps(30)
from tl_core import *            # mp, q, delta, zD, ev, apply_sig, letter, ident, tau, compose
TOL = mp.mpf(10) ** -20

def lt(vec, i, k, n, inv=False):
    for j in range(k - 1, i, -1): vec = apply_sig(vec, j, n, False)
    vec = apply_sig(vec, i, n, inv)
    for j in range(i + 1, k): vec = apply_sig(vec, j, n, True)
    return vec
def apply_word(vec, w, n):
    for (i, k, inv) in w: vec = lt(vec, i, k, n, inv)
    return vec
def inv_word(w): return [(i, k, not v) for (i, k, v) in reversed(w)]
def vec_of(w, n): return apply_word({ident(n): mp.mpf(1)}, w, n)
def eq(a, b):
    return all(abs(a.get(d, 0) - b.get(d, 0)) < TOL for d in set(a) | set(b))
def ex(rho, nt): return mp.log(abs(rho)) / (nt * mp.log(zD))
def s(x, d=12): return mp.nstr(x, d)

out = {"R1": [], "R2": [], "R3": [], "C3": [], "pachner": None}
# ---- R1 / P1a, P2: BKL triangle relation among the edge letters; relation leaves tau unchanged
for A in range(3, 9):
    comp = ev.complex_for_a(A); n = A
    T = sorted({tuple(sorted(t[:3])) for t in comp["tri_caps"]})
    res = []
    for (i, j, k) in T:
        L = {"a": (i, j, False), "b": (j, k, False), "c": (i, k, False)}
        prods = {x + y: vec_of([L[x], L[y]], n) for x in "abc" for y in "abc" if x != y}
        names = sorted(prods); classes = []
        for nm in names:
            for cl in classes:
                if eq(prods[cl[0]], prods[nm]): cl.append(nm); break
            else: classes.append([nm])
        big = [cl for cl in classes if len(cl) >= 3]
        taus = {cl[0]: tau(prods[cl[0]], n) for cl in classes}
        res.append({"tri": [i, j, k], "classes": classes, "has_triple_class": len(big) == 1 and len(big[0]) == 3})
    out["R1"].append({"A": A, "n_t": len(T), "all_triangles_have_triple_class": all(r["has_triple_class"] for r in res), "example": res[0]})
    print("R1", A, len(T), out["R1"][-1]["all_triangles_have_triple_class"], res[0]["classes"], flush=True)

# ---- R2: star = one fresh crossing times two edge letters (exact vector search), A = 3, 4, 5
for A in (3, 4, 5):
    comp = ev.complex_for_a(A)
    E = sorted({(min(u, v), max(u, v)) for u, v, _ in comp["edge_caps"]}, key=lambda e: (e[1], e[0]))
    T = sorted({tuple(sorted(t[:3])) for t in comp["tri_caps"]}); nt = len(T); n = A + nt
    We = [(u, v, False) for u, v in E]
    row = {"A": A, "n_e": len(E), "n_t": nt, "strands": n, "faces": []}
    rho = {}
    for m, (i, j, k) in enumerate(T):
        f = A + m
        star = [(i, f, False), (j, f, False), (k, f, False)]
        sv = vec_of(star, n)
        edges3 = [(i, j), (i, k), (j, k)]
        hits = []
        for a in (i, j, k):
            for e1, e2 in itertools.permutations(edges3, 2):
                w2 = [(*e1, False), (*e2, False)]
                for order, w in (("fresh_first", [(a, f, False)] + w2), ("edges_first", w2 + [(a, f, False)])):
                    if eq(sv, vec_of(w, n)): hits.append({"order": order, "fresh": [a, f], "edges": [list(e1), list(e2)]})
        face = {"tri": [i, j, k], "star_equals_fresh_times_two_edges": hits}
        # trace level, appended to the edge word (as in PR 12264 for comparison)
        te = tau(vec_of(We, n), n)
        D = [(i, j, False), (i, k, False), (j, k, False)]
        two = [(*hits[0]["edges"][0], False), (*hits[0]["edges"][1], False)] if hits else None
        face["tau_ratio_star"] = s(tau(vec_of(We + star, n), n) / te)
        face["tau_ratio_lone"] = s(tau(vec_of(We + [(k, f, False)], n), n) / te)
        face["tau_ratio_star_Dinv"] = s(tau(vec_of(We + star + inv_word(D), n), n) / te)
        if two: face["tau_ratio_star_twoinv"] = s(tau(vec_of(We + star + inv_word(two), n), n) / te)
        row["faces"].append(face)
    # per-complex exponents, all faces stacked
    def stacked(kind):
        w = list(We)
        for m, (i, j, k) in enumerate(T):
            f = A + m; star = [(i, f, False), (j, f, False), (k, f, False)]; D = [(i, j, False), (i, k, False), (j, k, False)]
            if kind == "lone": w += [(k, f, False)]
            elif kind == "star": w += star
            elif kind == "star_Dinv": w += star + inv_word(D)
            elif kind == "star_Dinv_first": w += inv_word(D) + star
        return w
    te = tau(vec_of(We, n), n)
    row["e"] = {kind: s(ex(tau(vec_of(stacked(kind), n), n) / te, nt), 8) for kind in ("lone", "star", "star_Dinv", "star_Dinv_first")}
    row["two_edge_cancellers_available"] = (2 * nt <= len(E))
    out["R2"].append(row); print("R2", A, row["e"], row["two_edge_cancellers_available"],
                               [len(f["star_equals_fresh_times_two_edges"]) for f in row["faces"]], flush=True)

# ---- A=3 in-place Y-Delta: tau(star)/tau(D) and 1-3 Pachner move on the triangle
n = 4; D = [(0, 1, False), (0, 2, False), (1, 2, False)]; star = [(0, 3, False), (1, 3, False), (2, 3, False)]
td, ts = tau(vec_of(D, n), n), tau(vec_of(star, n), n)
tl = tau(vec_of(D + [(2, 3, False)], n), n)
out["pachner"] = {"tau_D": s(td), "tau_star": s(ts), "inplace_ratio_over_zD": s(ts / td / zD), "inplace_ratio": s(ts / td),
                  "tau_D_then_star_over_tau_D": s(tau(vec_of(D + star, n), n) / td), "tau_D_then_lone_over_tau_D": s(tl / td), "zD": s(zD)}
print("pachner", out["pachner"], flush=True)

# ---- C3: does an integer combination of n_e, n_t, V reproduce L = ln|tau(W_e)| / ln z_D ?
rows = []
for A in range(3, 9):
    comp = ev.complex_for_a(A)
    E = sorted({(min(u, v), max(u, v)) for u, v, _ in comp["edge_caps"]}, key=lambda e: (e[1], e[0]))
    nt = len({tuple(sorted(t[:3])) for t in comp["tri_caps"]})
    t = tau(vec_of([(u, v, False) for u, v in E], A), A)
    rows.append((A, len(E), nt, mp.log(abs(t)) / mp.log(zD), int(mp.sign(t))))
    print("C3", rows[-1][:3], s(rows[-1][3], 10), rows[-1][4], flush=True)
sol = []
for a, b, c in itertools.product(range(-2, 3), repeat=3):
    if all(abs(L - (a * ne + b * nt + c * A)) < mp.mpf(10) ** -6 for A, ne, nt, L, _ in rows): sol.append([a, b, c])
out["C3"] = {"rows": [{"A": A, "n_e": ne, "n_t": nt, "L": s(L, 12), "sign": sg} for A, ne, nt, L, sg in rows],
             "integer_combinations_found(a n_e + b n_t + c V)": sol,
             "residual_L_minus_n_e": [s(L - ne, 8) for A, ne, nt, L, _ in rows], "residual_L_minus_n_t": [s(L - nt, 8) for A, ne, nt, L, _ in rows]}
print("C3 solutions", sol, flush=True)
json.dump(q0_stamped(out, 'proton'), open(MYDIR / "triangle-one-crossing.witness.json", "w"), indent=1)
