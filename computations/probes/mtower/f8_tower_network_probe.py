"""Front F8: the tower as an electrical network (Bratteli conductances; nucleus bond graph).

Owner, 2026-11-30: "Define conductance on the Bratteli tower from the Markov walk and check that
1/R_k equals the Kron energy ratio ... Then put derived bond conductances on the nucleus graph and
compute the Kirchhoff-index binding for chain vs tetrahedral 4He. No fitting."  And: "can we get the
values of conducive from transfer matices somewhow?  should be an egiencalue somewhere".
Research only; production stays on S. AME is a diagnostic only.

PRE-REGISTERED (posted to the owner and lead before computing):
C1  Bratteli walk at convention D on the two-row (TL) diagram: per-minimal-idempotent Ocneanu
    weights w_lam = s_lam(1,q^2)/(1+q^2)^|lam| (F3c C.wt), walk p(mu->lam) = w_lam/w_mu, edge
    conductance c(mu,lam) = d_mu w_lam (trace mass through the edge; Kirchhoff-conserved since
    w_mu = Sum_{lam > mu} w_lam).  Claim (exact): for y = E_k(x) with GT blocks y_lam,
        ||y||^2 - ||E_{k-1} y||^2 = E_Kron + E_off,
    E_Kron = Sum_mu Sum_{lam<lam'} (w_lam w_lam'/w_mu) ||(y_lam)_{mu mu} - (y_lam')_{mu mu}||^2
    (the star-mesh / Kron reduction eliminating the level-(k-1) vertex mu: E_{k-1} IS the harmonic
    extension), E_off = Sum_lam w_lam Sum_{mu != mu'} ||(y_lam)_{mu mu'}||^2 (GT off-diagonal leakage).
    Hence sin^2 theta_k = 1 - 1/R_k = (E_Kron + E_off)/||y||^2.
T2  One rung (2-strand bond letter, eigenvalues l+, l-):  R_bond - 1 = w2 w11 (l+ - l-)^2 / <l>_w^2,
    i.e. the bond resistance excess is the Kron mesh conductance w2 w11 between the two eigen-colours
    times the squared spectral gap.
C4  Nucleus bond graph, edge resistance r_e = R_bond (derived, F3c/F2b), conductance cos^2 theta_e.
    Functionals: Kf = Sum_{i<j} R_eff(i,j); B_edge = Sum_e -g(1/R_eff(e)) (= current bond binding on a
    tree); B_pair = Sum_{i<j} -g(1/R_eff(i,j)).  Graphs: 2H edge; 3H/3He path vs triangle;
    4He chain p-p-n-n (current word), ring p-p-n-n-p, K4 (tetrahedron).  Foster sanity:
    Sum_e c_e R_eff(e) = |V| - 1 on every connected graph.
T1  Ladder J_{k+1} = A J_k - B J_{k-1}: as a grounded ladder (unit series conductance, shunt A-2,
    B = 1) its semi-infinite Kron (DtN) conductance is the Moebius fixed point G = 1 - lambda_min.
    Unknot A = [2]: lambda = q^{+-1}, G = 1 - 1/q, [k+1]/[k] -> q.
T3  Chain transfer matrix for the current tree words: piece locality (F3c P3) makes it 1x1, so
    "B/A -> ln lambda_max" holds trivially; only cyclic graphs carry a nontrivial transfer matrix.

Run from the repository root:
    python3 computations/probes/mtower/f8_tower_network_probe.py
"""
import sys
from itertools import combinations
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402
import f3c_colour_characters_probe as C  # noqa: E402
import f3c_colour_branching_probe as CB  # noqa: E402
import f3b_low_hadron_impact_probe as L  # noqa: E402

mp, X, M = G.mp, G.X, G.M
q, h = X.q, X.h
f1 = G.f(mp.mpf(1))
g = lambda x: G.f(x) - f1
E0 = L.E0
w3, w21, w2, w11 = CB.w3, CB.w21, CB.w2, CB.w11
S0, S1 = CB.S0, CB.S1
qi = lambda n: (q ** n - q ** (-n)) / (q - 1 / q)


# ---------------------------------------------------------------- C1 / T2
def energies3(word):
    """3-strand piece: return (N3, N2, N1, EKron3, Eoff3, EKron2) from the GT colour data."""
    a = mp.mpf(1); B = mp.eye(2)
    for c, d, gi in word:
        a = a * (c * q + d)
        B = B * (c * (S0 if gi == 0 else S1) + d * mp.eye(2))
    N3 = w3 * a ** 2 + w21 * C.hs2(B)
    # level 3 -> 2: mu = (2) has leaves (3) [pot a] and (2,1) [pot B11]; mu = (1,1) has leaf (2,1) only
    EK3 = (w3 * w21 / w2) * (a - B[0, 0]) ** 2
    Eoff3 = w21 * (B[0, 1] ** 2 + B[1, 0] ** 2)
    u = (w3 * a + w21 * B[0, 0]) / w2
    v = (w21 * B[1, 1]) / w11
    N2 = w2 * u ** 2 + w11 * v ** 2
    # level 2 -> 1: mu = (1) has leaves (2) [pot u] and (1,1) [pot v]; all blocks 1x1, no leakage
    EK2 = (w2 * w11 / 1) * (u - v) ** 2
    N1 = (w2 * u + w11 * v) ** 2
    return N3, N2, N1, EK3, Eoff3, EK2


def energies2(word):
    lp = mp.mpf(1); lm = mp.mpf(1)
    for c, d, _ in word:
        lp *= c * q + d; lm *= d - c / q
    N2 = w2 * lp ** 2 + w11 * lm ** 2
    N1 = (w2 * lp + w11 * lm) ** 2
    return N2, N1, w2 * w11 * (lp - lm) ** 2, lp, lm


def c1_check():
    print("== C1: Bratteli conductances; 1 - 1/R_k = (E_Kron + E_off)/||y||^2 ==")
    print(f"  weights (per minimal idempotent): w3 {mp.nstr(w3, 15)}  w21 {mp.nstr(w21, 15)}  "
          f"w2 {mp.nstr(w2, 15)}  w11 {mp.nstr(w11, 15)}")
    print(f"  Kirchhoff (trace compatibility) at each vertex: w2 - (w3 + w21) = {mp.nstr(w2 - w3 - w21, 3)}, "
          f"w11 - w21 = {mp.nstr(w11 - w21, 3)}, 1 - (w2 + w11) = {mp.nstr(1 - w2 - w11, 3)}")
    print("  edge conductances c(mu,lam) = d_mu w_lam: (1)-(2) %s, (1)-(1,1) %s, (2)-(3) %s, (2)-(2,1) %s, "
          "(1,1)-(2,1) %s" % tuple(mp.nstr(v, 12) for v in (w2, w11, w3, w21, w21)))
    print("  mesh (Kron) conductances: level 1 [(2)~(1,1)] w2 w11 = %s;  level 2 [(3)~(2,1) via (2)] "
          "w3 w21/w2 = %s" % (mp.nstr(w2 * w11, 15), mp.nstr(w3 * w21 / w2, 15)))
    worst = mp.mpf(0); worst2 = mp.mpf(0); seen = {}
    for nm, Z_, N_ in [("p", 1, 0), ("n", 0, 1)] + list(X.NUCLEI):
        n = 3 * (Z_ + N_)
        for inter in (True, False):
            w = M.atom_braid_word_3A(Z_, N_, q=q, include_inter=inter)
            Ra = G.R_factored(w, n)
            R = [mp.mpf(1)] * n
            for p in X.pieces(w):
                s, m = X.shift(p)
                k = X.strands(s)
                if k == 3:
                    N3, N2, N1, EK3, Eo3, EK2 = energies3(s)
                    worst = max(worst, abs((N3 - N2) - (EK3 + Eo3)) / N3, abs((N2 - N1) - EK2) / N2)
                    R[m + 2] = N3 / (N3 - EK3 - Eo3)
                    R[m + 1] = N2 / (N2 - EK2)
                    key = ("nucleon", mp.nstr(N3, 20))
                    if key not in seen:
                        seen[key] = (nm if Z_ + N_ == 1 else None, N3, N2, EK3, Eo3, EK2)
                else:
                    N2, N1, EK, lp, lm = energies2(s)
                    worst = max(worst, abs((N2 - N1) - EK) / N2)
                    R[m + 1] = N2 / (N2 - EK)
                    # T2: R_bond - 1 = w2 w11 (l+ - l-)^2 / <l>^2
                    t2 = w2 * w11 * (lp - lm) ** 2 / (w2 * lp + w11 * lm) ** 2
                    worst2 = max(worst2, abs(R[m + 1] - 1 - t2))
            worst = max(worst, max(abs(a - b) for a, b in zip(R, Ra)))
    print(f"  max rel. dev. of ||y||^2-||Ey||^2 = E_Kron+E_off, and of R_k(network) vs R_k(algebra), over p, n,"
          f" 11 nuclei, atom+free: {mp.nstr(worst, 3)}")
    print(f"  T2: max |R_bond - 1 - w2 w11 (l+ - l-)^2/<l>^2| over all bond pieces: {mp.nstr(worst2, 3)}")
    print("  nucleon slots (the only k with leakage is k = 3):")
    print("| nucleon | 1/R_2 (pure Kron) | 1/R_3 | E_Kron/(E_Kron+E_off) at k=3 | 1/R_3 if E_off dropped |")
    print("|---|---|---|---|---|")
    for key, (nm, N3, N2, EK3, Eo3, EK2) in seen.items():
        if nm is None:
            continue
        print(f"| {nm} | {mp.nstr(1 - EK2 / N2, 12)} | {mp.nstr(1 - (EK3 + Eo3) / N3, 12)} | "
              f"{mp.nstr(EK3 / (EK3 + Eo3), 12)} | {mp.nstr(1 - EK3 / N3, 12)} |")


# ---------------------------------------------------------------- C4
def bond_R():
    """Exact R_bond for pp, pn, nn from the 4He atom word (chain p-p-n-n), via the colour form."""
    w = M.atom_braid_word_3A(2, 2, q=q)
    Rs = []
    for p in X.pieces(w):
        s, m = X.shift(p)
        if X.strands(s) == 2:
            N2, N1, _, _, _ = energies2(s)
            Rs.append(N2 / N1)
    labs = {"pp": "3.00513830639828", "pn": "3.91408959993093", "nn": "5.62020373073422"}
    out = {}
    for lab, ref in labs.items():
        r = min(Rs, key=lambda x: abs(x - mp.mpf(ref)))
        assert abs(r - mp.mpf(ref)) < mp.mpf("1e-12"), (lab, r)
        out[lab] = r
    return out


# ---- exact Laplacian moves (milestone qou-sdx0): no matrix inverse, no numeric eigensolver ----
# Literature (standard, pointers): series/parallel reduction and Y-Delta (Kennelly 1899, Rosen 1924);
# Kron reduction = Schur complement = star-mesh elimination (Kron 1939; Dorfler-Bullo 2013);
# rank-one edge update = Sherman-Morrison (1949-50) applied to L^+ ; Foster's first theorem
# (Foster 1949): Sum_e c_e R_eff(e) = |V| - 1.  The graph weights are the algebraic-in-q values R_bond, so all
# moves are rational functions of them, evaluated at the working precision.
from fractions import Fraction as _Fr  # noqa: E402


def _tree_resistances(nv, edges):
    """BFS spanning tree from vertex 0; returns (R matrix of the tree = path sums, non-tree edges)."""
    adj = {i: [] for i in range(nv)}
    for k, (i, j, r) in enumerate(edges):
        adj[i].append((j, r, k)); adj[j].append((i, r, k))
    seen, order, tree_ids = {0}, [0], set()
    for u in order:
        for v, r, k in adj[u]:
            if v not in seen:
                seen.add(v); order.append(v); tree_ids.add(k)
    assert len(seen) == nv, "graph not connected"
    R = [[mp.mpf(0)] * nv for _ in range(nv)]
    for s in range(nv):                       # series reduction: tree distance = sum of r along the path
        dist, stack = {s: mp.mpf(0)}, [s]
        while stack:
            u = stack.pop()
            for v, r, k in adj[u]:
                if k in tree_ids and v not in dist:
                    dist[v] = dist[u] + r; stack.append(v)
        for v, d in dist.items():
            R[s][v] = d
    return R, [edges[k] for k in range(len(edges)) if k not in tree_ids]


def _rank_one_update(R, a, b, r):
    """Add edge (a, b) of resistance r (conductance c = 1/r): Sherman-Morrison on L^+,
    R'(i,j) = R(i,j) - c d_ij^2 / (1 + c R(a,b)),  d_ij = (R(i,b)+R(j,a)-R(i,a)-R(j,b))/2."""
    n = len(R)
    den = 1 + R[a][b] / r
    new = [[mp.mpf(0)] * n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            d = (R[i][b] + R[j][a] - R[i][a] - R[j][b]) / 2
            new[i][j] = R[i][j] - (d * d / r) / den
    return new


def _reff3(cab, cac, cbc):
    """3-vertex piece (Y-Delta / series-parallel closed form), conductances cab, cac, cbc >= 0."""
    D = cab * cac + cab * cbc + cac * cbc
    return {(0, 2): (cab + cbc) / D, (1, 2): (cab + cac) / D, (0, 1): (cac + cbc) / D}


def _kron_check(nv, edges, R):
    """nv = 4: eliminate vertex 3 (star-mesh, Kron), then the exact 3-vertex form must reproduce R on {0,1,2}."""
    c = {}
    for i, j, r in edges:
        c[(min(i, j), max(i, j))] = c.get((min(i, j), max(i, j)), 0) + 1 / r
    nb = {i: c[(i, 3)] for i in range(3) if (i, 3) in c}
    S = mp.fsum(nb.values())
    red = {k: c.get(k, mp.mpf(0)) for k in ((0, 1), (0, 2), (1, 2))}
    for i in nb:
        for j in nb:
            if i < j:
                red[(i, j)] += nb[i] * nb[j] / S
    Y = _reff3(red[(0, 1)], red[(0, 2)], red[(1, 2)])
    for (i, j), v in Y.items():
        assert abs(v - R[i][j]) < mp.mpf(10) ** (-(mp.mp.dps - 12)), ("Kron check", i, j)


def reff_all(nv, edges):
    """Effective resistances by exact Laplacian moves. edges: list of (i, j, r).
    Spanning tree by series reduction, then each remaining edge by a rank-one (Sherman-Morrison) update;
    Foster's identity is asserted; for 4 vertices a Kron (star-mesh) elimination re-derives 3 pairs."""
    R, rest = _tree_resistances(nv, edges)
    for i, j, r in rest:
        R = _rank_one_update(R, i, j, r)
    tol = mp.mpf(10) ** (-(mp.mp.dps - 12))
    assert abs(mp.fsum(R[i][j] / r for i, j, r in edges) - (nv - 1)) < tol, "Foster identity"
    if nv == 3 and len(edges) == 3:
        c = {(min(i, j), max(i, j)): 1 / r for i, j, r in edges}
        for (i, j), v in _reff3(c[(0, 1)], c[(0, 2)], c[(1, 2)]).items():
            assert abs(v - R[i][j]) < tol, "Y-Delta check"
    if nv == 4:
        _kron_check(nv, edges, R)
    Lm = [[mp.mpf(0)] * nv for _ in range(nv)]
    for i, j, r in edges:
        c = 1 / r
        Lm[i][i] += c; Lm[j][j] += c; Lm[i][j] -= c; Lm[j][i] -= c
    return (lambda i, j: R[i][j]), Lm


def lap_spectrum_exact(L):
    """Closed-form Laplacian spectrum for n <= 4 vertices: 0 plus the roots of the characteristic cofactor
    polynomial (linear / quadratic formula / trigonometric cubic, three real roots as L is PSD).
    Certified by Newton sums against tr L, tr L^2, tr L^3 formed from the matrix itself."""
    n = len(L)
    tr = lambda M: mp.fsum(M[i][i] for i in range(len(M)))
    mm = lambda A, B: [[mp.fsum(A[i][k] * B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
    L2 = mm(L, L); L3 = mm(L2, L)
    p1, p2, p3 = tr(L), tr(L2), tr(L3)
    e1 = p1
    e2 = (e1 * p1 - p2) / 2
    e3 = (e2 * p1 - e1 * p2 + p3) / 3          # Newton identities; e_n = 0 for a Laplacian
    if n == 2:
        roots = [e1]
    elif n == 3:
        s = mp.sqrt(e1 * e1 - 4 * e2)
        roots = [(e1 - s) / 2, (e1 + s) / 2]
    elif n == 4:
        a, b, c = -e1, e2, -e3
        p = b - a * a / 3
        qq = 2 * a ** 3 / 27 - a * b / 3 + c
        m = 2 * mp.sqrt(-p / 3)
        arg = (3 * qq / (2 * p)) * mp.sqrt(-3 / p)
        arg = max(mp.mpf(-1), min(mp.mpf(1), arg))
        th = mp.acos(arg) / 3
        roots = [m * mp.cos(th - 2 * mp.pi * k / 3) - a / 3 for k in range(3)]
    else:
        raise ValueError("closed form only for n <= 4")
    ev = [mp.mpf(0)] + sorted(roots)
    tol = mp.mpf(10) ** (-(mp.mp.dps - 12))
    assert abs(mp.fsum(ev) - p1) < tol and abs(mp.fsum(x ** 2 for x in ev) - p2) < tol \
        and abs(mp.fsum(x ** 3 for x in ev) - p3) < tol, "spectrum certificate"
    return ev


def reff_unit_exact(nv, el):
    """Unit-weight graph: exact rational R_eff matrix (Fraction), grounded-Laplacian inverse by Gauss-Jordan over Q.
    A uniform-r graph has R_eff = r * R_unit exactly. Foster is asserted exactly."""
    n = nv - 1
    A = [[_Fr(0)] * n + [_Fr(1) if i == j else _Fr(0) for j in range(n)] for i in range(n)]
    for i, j in el:
        for u, v, s in ((i, i, 1), (j, j, 1), (i, j, -1), (j, i, -1)):
            if u and v:
                A[u - 1][v - 1] += s
    for col in range(n):
        piv = next(r for r in range(col, n) if A[r][col] != 0)
        A[col], A[piv] = A[piv], A[col]
        pv = A[col][col]
        A[col] = [x / pv for x in A[col]]
        for r in range(n):
            if r != col and A[r][col] != 0:
                f = A[r][col]
                A[r] = [x - f * y for x, y in zip(A[r], A[col])]
    Gm = [[_Fr(0)] * nv for _ in range(nv)]
    for i in range(n):
        for j in range(n):
            Gm[i + 1][j + 1] = A[i][n + j]
    R = [[Gm[i][i] + Gm[j][j] - 2 * Gm[i][j] for j in range(nv)] for i in range(nv)]
    assert sum(R[i][j] for i, j in el) == nv - 1, "Foster identity (exact)"
    return R


def graph_row(name, flav, edgelist, Rb):
    nv = len(flav)
    typ = lambda i, j: "".join(sorted(flav[i] + flav[j], key=lambda c: "pn".index(c)))
    edges = [(i, j, Rb[typ(i, j)]) for i, j in edgelist]
    Rf, Lm = reff_all(nv, edges)
    foster = mp.fsum(Rf(i, j) / r for i, j, r in edges)
    Kf = mp.fsum(Rf(i, j) for i, j in combinations(range(nv), 2))
    Be = mp.fsum(-g(1 / Rf(i, j)) for i, j, _ in edges)
    Bp = mp.fsum(-g(1 / Rf(i, j)) for i, j in combinations(range(nv), 2))
    minR = min(Rf(i, j) for i, j in combinations(range(nv), 2))
    ev = lap_spectrum_exact(Lm)
    return dict(name=name, foster=foster - (nv - 1), Kf=Kf, Be=Be, Bp=Bp, minR=minR,
                lam2=ev[1], edges=len(edges))


def c4_graphs():
    Rb = bond_R()
    print("\n== C4: nucleus bond graph, r_e = R_bond (derived), conductance cos^2 theta_e ==")
    for k, v in Rb.items():
        print(f"  R_{k} = {mp.nstr(v, 20)}   c_{k} = 1/R = {mp.nstr(1 / v, 15)}   -g(1/R) = {mp.nstr(-g(1 / v), 15)}")
    cases = [
        ("2H", "pn", [("edge", [(0, 1)])]),
        ("3H", "pnn", [("path p-n-n (current)", [(0, 1), (1, 2)]), ("triangle", [(0, 1), (1, 2), (0, 2)])]),
        ("3He", "ppn", [("path p-p-n (current)", [(0, 1), (1, 2)]), ("triangle", [(0, 1), (1, 2), (0, 2)])]),
        ("4He", "ppnn", [("chain p-p-n-n (current)", [(0, 1), (1, 2), (2, 3)]),
                         ("ring p-p-n-n-p", [(0, 1), (1, 2), (2, 3), (3, 0)]),
                         ("K4 tetrahedron", list(combinations(range(4), 2)))]),
    ]
    print("| nucleus | graph | #edges | Foster dev | Kf = Sum R_eff | min R_eff | lambda_2(L) | "
          "B_edge (E0 units) | B_pair (E0 units) | B_edge MeV | B_pair MeV | B_AME MeV |")
    print("|---|---|---|---|---|---|---|---|---|---|---|---|")
    for nm, flav, gl in cases:
        BA = mp.mpf(X.BA_REF[nm]) * len(flav)
        for gname, el in gl:
            r = graph_row(gname, flav, el, Rb)
            print(f"| {nm} | {gname} | {r['edges']} | {mp.nstr(r['foster'], 3)} | {mp.nstr(r['Kf'], 12)} | "
                  f"{mp.nstr(r['minR'], 10)} | {mp.nstr(r['lam2'], 10)} | {mp.nstr(r['Be'], 12)} | "
                  f"{mp.nstr(r['Bp'], 12)} | {mp.nstr(E0 * r['Be'], 8)} | {mp.nstr(E0 * r['Bp'], 8)} | "
                  f"{mp.nstr(BA, 6)} |")
    print("  note: -g(1/R) > 0 (binds) iff R > 1; an edge with R_eff < 1 anti-binds in the g(1/R) chart.")


# ---------------------------------------------------------------- T1 / T3
def t1_t3():
    print("\n== T1: ladder transfer matrix eigenvalue = Kron (DtN) conductance ==")
    A2 = q + 1 / q
    T = mp.matrix([[A2, -1], [1, 0]])
    ev = sorted(mp.eig(T)[0], key=lambda z: abs(z))
    print(f"  unknot T = [[[2], -1], [1, 0]]: eigenvalues {mp.nstr(ev[0].real, 20)}, {mp.nstr(ev[1].real, 20)}"
          f"  (1/q = {mp.nstr(1 / q, 20)}, q = {mp.nstr(q, 20)})")
    print(f"  [k+1]/[k] at k = 200: {mp.nstr(qi(201) / qi(200), 20)}  -> q")
    s = A2 - 2
    Gfp = (-s + mp.sqrt(s * s + 4 * s)) / 2
    Gi = mp.mpf(0)
    for _ in range(4000):
        Gi = (s + Gi) / (1 + s + Gi)   # one rung = one Kron (series-of-shunt) elimination
    print(f"  grounded ladder (series 1, shunt [2]-2 = (q-1)^2/q = {mp.nstr(s, 15)}):")
    print(f"    Moebius fixed point G = {mp.nstr(Gfp, 20)};  iterated rungs {mp.nstr(Gi, 20)};  "
          f"1 - lambda_min = 1 - 1/q = {mp.nstr(1 - 1 / q, 20)};  dev {mp.nstr(Gfp - (1 - 1 / q), 3)}")
    print("  dictionary: J_{k+1} = A J_k - J_{k-1}  <=>  (J_{k+1}-J_k) + (J_{k-1}-J_k) = (A-2) J_k (Kirchhoff at"
          " node k with shunt A-2);\n    decaying solution lambda_min^k gives DtN conductance 1 - lambda_min;"
          " growth lambda_max = 1/lambda_min (det T = B = 1).")
    print("\n== T3: chain transfer matrix for the current (tree) nucleus words ==")
    # piece locality: Z(nucleus) = Z(p)^Z Z(n)^N prod_bonds 1/R_b  (F3c P3) -> 1x1 transfer per period
    worst = mp.mpf(0)
    Rb = bond_R()
    Zp = mp.fprod(1 / r for r in G.R_factored(M.atom_braid_word_3A(1, 0, q=q), 3))
    Zn = mp.fprod(1 / r for r in G.R_factored(M.atom_braid_word_3A(0, 1, q=q), 3))
    for nm, Z_, N_ in X.NUCLEI:
        n = 3 * (Z_ + N_)
        w = M.atom_braid_word_3A(Z_, N_, q=q)
        R = G.R_factored(w, n)
        lnZ = mp.fsum(-mp.log(r) for r in R)
        bonds = [r for p in X.pieces(w) for s, m in [X.shift(p)] if X.strands(s) == 2
                 for r in [energies2(s)[0] / energies2(s)[1]]]
        pred = Z_ * mp.log(Zp) + N_ * mp.log(Zn) - mp.fsum(mp.log(b) for b in bonds)
        worst = max(worst, abs(lnZ - pred))
    print(f"  ln Z(nucleus) - [Z ln Z_p + N ln Z_n - Sum_bonds ln R_b], max over 11 nuclei: {mp.nstr(worst, 3)}")
    print("  => along the chain the transfer 'matrix' is the scalar Z_nucleon/R_bond (rank one): per-nucleon"
          " free energy\n     = ln of that scalar exactly, at every A; no eigenvalue problem until the graph has a cycle.")


# ---------------------------------------------------------------- L (owner card: probe the k=3 leakage)
def leak_section():
    print("\n== L: the k = 3 leakage E_off (owner card 'Chain + C1 Lean') ==")
    print("  L1: E_off = w21 ||[rho_(2,1)(y), P_(2)]||^2 = w21 ||[rho_(2,1)(y), s0]||^2 / [2]^2  (P_(2) is the H_2 central idempotent)")
    print("  L2: dependence on the presentation: all cyclic rotations of the 11-letter nucleon word (conjugation by a prefix)")
    print("| nucleon | rotation | 1/R_3 | E_Kron/N3 | E_off/N3 | L1 dev |")
    print("|---|---|---|---|---|---|")
    A2 = q + 1 / q
    for nm, Z_, N_ in (("p", 1, 0), ("n", 0, 1)):
        w = M.atom_braid_word_3A(Z_, N_, q=q)
        s = [X.shift(p)[0] for p in X.pieces(w)][0]
        vals = []
        for r in range(len(s)):
            sr = s[r:] + s[:r]
            N3, N2, N1, EK3, Eo3, EK2 = energies3(sr)
            B = mp.eye(2)
            for c, d, gi in sr:
                B = B * (c * (S0 if gi == 0 else S1) + d * mp.eye(2))
            l1 = abs(Eo3 - w21 * C.hs2(B * S0 - S0 * B) / A2 ** 2)
            vals.append((1 - (EK3 + Eo3) / N3, EK3 / N3, Eo3 / N3))
            if r in (0, 1, 2) or r == len(s) - 1:
                print(f"| {nm} | {r} | {mp.nstr(vals[-1][0], 12)} | {mp.nstr(vals[-1][1], 12)} | "
                      f"{mp.nstr(vals[-1][2], 12)} | {mp.nstr(l1, 3)} |")
        for j, lab in ((0, "1/R_3"), (1, "E_Kron/N3"), (2, "E_off/N3")):
            print(f"  {nm}: {lab} over the {len(s)} rotations: min {mp.nstr(min(v[j] for v in vals), 12)}"
                  f"  max {mp.nstr(max(v[j] for v in vals), 12)}")
    print("  reading: E_off measures how far the nucleon fails to commute with the H_2 centre (s0) inside the"
          " (2,1) block;\n  it is invariant under conjugation by H_2 but not by s1, so it is presentation"
          " (GT-flag) dependent, like R_3 itself.")


# ---------------------------------------------------------------- S5 (claim register row S5)
from itertools import product as _prod  # noqa: E402
from math import comb as _comb  # noqa: E402  # float64-ok: integer binomial only
_NN = [v for v in _prod((-1, 0, 1), repeat=3) if sorted(map(abs, v)) == [0, 1, 1]]


def fcc_tet(R):
    return sorted({(a + b, a + c, b + c) for a in range(R + 1) for b in range(R + 1) for c in range(R + 1)
                   if a + b + c <= R})


def fcc_cub(R):
    return sorted(p for p in _prod(range(-R, R + 1), repeat=3) if sum(p) % 2 == 0 and sum(map(abs, p)) <= 2 * R)


def fcc_edges(S):
    idx = {p: i for i, p in enumerate(S)}
    return [(idx[p], idx[t]) for p in S for v in _NN
            for t in [tuple(a + b for a, b in zip(p, v))] if t in idx and idx[p] < idx[t]]


def s5_section():
    print("\n== S5: FCC (A3 root lattice) sites/bonds in the P^3 simplex and the cuboctahedron ==")
    print("| R | A_tet | C(R+3,3) | E_tet | R(R+1)(R+2) | 12A-2E tet | 6(R+1)(R+2) | A_cub | (10R^3+15R^2+11R+3)/3 |"
          " E_cub | 20R^3+12R^2+4R | 12A-2E cub | 12(3R^2+3R+1) |")
    print("|---|---|---|---|---|---|---|---|---|---|---|---|---|")
    ok = True
    for R in range(7):
        T, Cb = fcc_tet(R), fcc_cub(R)
        Et, Ec = len(fcc_edges(T)), len(fcc_edges(Cb))
        row = (R, len(T), _comb(R + 3, 3), Et, R * (R + 1) * (R + 2), 12 * len(T) - 2 * Et, 6 * (R + 1) * (R + 2),
               len(Cb), (10 * R ** 3 + 15 * R ** 2 + 11 * R + 3) // 3, Ec, 20 * R ** 3 + 12 * R ** 2 + 4 * R,
               12 * len(Cb) - 2 * Ec, 12 * (3 * R * R + 3 * R + 1))
        ok &= row[1] == row[2] and row[3] == row[4] and row[5] == row[6] and row[7] == row[8] \
            and row[9] == row[10] and row[11] == row[12]
        print("| " + " | ".join(map(str, row)) + " |")
    print(f"  all closed forms match enumeration for R = 0..6: {ok}")

    print("\n  Derived bond resistance on FCC edges. Occupancy/flavour assignment is an OWNER CALL; shown here with a")
    print("  UNIFORM r = R_bond (one flavour per row, placeholder, not adopted). Foster: Sum_e R_eff(e) = r (A-1) exactly,")
    print("  so the mean edge R_eff is r (A-1)/E -> r/6; the g(1/R) edge chart binds only where R_eff(e) > 1.")
    Rb = bond_R()
    print("| polytope | R | A | E | r | mean R_eff(e) = r(A-1)/E | min R_eff(e) | #edges R_eff<1 | B_edge (E0) |"
          " B_edge chain same A (E0) | Kf/A^2 | Kf/A^2 chain |")
    print("|---|---|---|---|---|---|---|---|---|---|---|---|")
    for pname, fn, Rs in (("simplex", fcc_tet, (1, 2, 3)), ("cuboct", fcc_cub, (1, 2))):
        for R in Rs:
            S = fn(R); el = fcc_edges(S); A_ = len(S)
            Ru = reff_unit_exact(A_, el)           # exact Q; uniform r scales it
            Um = [[mp.mpf(x.numerator) / x.denominator for x in row] for row in Ru]
            for lab in ("pp", "pn", "nn"):
                r = Rb[lab]
                Rf = (lambda i, j, r=r: r * Um[i][j])
                re = [Rf(i, j) for i, j in el]
                Be = mp.fsum(-g(1 / x) for x in re)
                Kf = mp.fsum(Rf(i, j) for i in range(A_) for j in range(i + 1, A_))
                Bc = (A_ - 1) * (-g(1 / r))
                Kc = r * mp.mpf(A_ - 1) * A_ * (A_ + 1) / 6
                print(f"| {pname} | {R} | {A_} | {len(el)} | {lab} {mp.nstr(r, 6)} | {mp.nstr(r * (A_ - 1) / len(el), 8)} | "
                      f"{mp.nstr(min(re), 8)} | {sum(1 for x in re if x < 1)} | {mp.nstr(Be, 10)} | {mp.nstr(Bc, 10)} | "
                      f"{mp.nstr(Kf / A_ ** 2, 8)} | {mp.nstr(Kc / A_ ** 2, 8)} |")


# ---------------------------------------------------------------- C4-gg (lead relay: F2c P4 piece values as the record)
def c4_gg_section():
    print("\n== C4-gg: gamma-gamma bond-piece values (F2c P4, 'Piece by piece', 1/r f reading) on the nucleus graph ==")
    print("  Source: claude/mtower-f2c_gg_bond_links @ eea23ed80, f2c_gg_bond_links_probe.out.txt lines 152-153 (quoted,")
    print("  not recomputed here). Piece-by-piece makes the mass additive over bond pieces, so the binding on a graph is")
    print("  Sum_edges b_e: topology enters only through the edge count (no R_eff; b is a mass, not a resistance).")
    b = {"p": ["0.000188688684304", "0.00286480223396", "0.00789913597748"],
         "n": ["0.000140678334148", "0.00428786698976", "0.016986218616"]}
    print("| 4He graph | #edges (into p, into n) | B (E0 units) K=1 | K=2 | K=3 | B MeV K=3 | B_AME MeV |")
    print("|---|---|---|---|---|---|---|")
    # chain p-p-n-n: newer nucleon of each bond = p, n, n; K4 on ppnn: 1 pp (into p), 4 pn + 1 nn (into n)
    for gname, npn in (("chain p-p-n-n", (1, 2)), ("K4", (1, 5))):
        Bk = [npn[0] * mp.mpf(b["p"][k]) + npn[1] * mp.mpf(b["n"][k]) for k in range(3)]
        print(f"| {gname} | {npn[0] + npn[1]} ({npn[0]}, {npn[1]}) | " + " | ".join(mp.nstr(x, 6) for x in Bk)
              + f" | {mp.nstr(E0 * Bk[2], 6)} | 28.296 |")
    print("  (edge orientation 'into' = the later nucleon in the word order, as in F2c; for K4 the assignment of the pn")
    print("   edges' orientation is ambiguous, shown with every pn edge 'into n'. Either way B < 0.08 MeV: ~0 binding.)")


# ---------------------------------------------------------------- K (lead test: Kron-only ratio)
def kron_only_section():
    print("\n== K: Kron-only ratio R_k^Kron = 1/(1 - E_Kron/||y_k||^2) (E_off dropped); lead test (a)-(c) ==")
    print("  PRE-REGISTERED: (a) Sum_k f(1/R_k^Kron) invariant under all 11 cyclic cuts of p and n (conjugation)?")
    print("  (b) Markov-move shift universal? (only if (a) holds).  (c) piece locality and binding.")
    print("| nucleon | cut | 1/R_2^Kron | 1/R_3^Kron | Sum_k f(1/R_k^Kron) | Sum_k f(1/R_k) (full) |")
    print("|---|---|---|---|---|---|")
    for nm, Z_, N_ in (("p", 1, 0), ("n", 0, 1)):
        w = M.atom_braid_word_3A(Z_, N_, q=q)
        s = [X.shift(p)[0] for p in X.pieces(w)][0]
        SK, SF = [], []
        for r in range(len(s)):
            sr = s[r:] + s[:r]
            N3, N2, N1, EK3, Eo3, EK2 = energies3(sr)
            iK = [1 - EK2 / N2, 1 - EK3 / N3]
            iF = [1 - EK2 / N2, 1 - (EK3 + Eo3) / N3]
            sk = G.f(mp.mpf(1)) + mp.fsum(G.f(x) for x in iK)
            sf = G.f(mp.mpf(1)) + mp.fsum(G.f(x) for x in iF)
            SK.append(sk); SF.append(sf)
            print(f"| {nm} | {r} | {mp.nstr(iK[0], 10)} | {mp.nstr(iK[1], 10)} | {mp.nstr(sk, 12)} | {mp.nstr(sf, 12)} |")
        print(f"  {nm}: spread over cuts, Kron-only {mp.nstr(max(SK) - min(SK), 6)}   full {mp.nstr(max(SF) - min(SF), 6)}")
    print("  (a) braid-relation rewrites leave the algebra element x unchanged, so every functional of x (hence of the")
    print("      fixed-flag GT blocks) is invariant under them; the open question is conjugation, tested above.")
    print("  (c) bonds are pure Kron (E_off = 0 for 2-strand pieces, Lean bond_defect), so R_bond^Kron = R_bond and the")
    print("      bond binding is unchanged: Kron-only = current chain binding for 2H, 4He, 12C; piece locality is inherited")
    print("      (R^Kron is computed piece by piece).")


def main():
    print(f"q = {mp.nstr(q, 25)}  h = {mp.nstr(h, 20)}  f(1) = {mp.nstr(f1, 20)}  Q_beta(n) = {mp.nstr(E0, 12)} MeV (CAL-2 unit; not E0)"
          f"  dps = {mp.mp.dps}\n")
    c1_check()
    c4_graphs()
    t1_t3()
    leak_section()
    s5_section()
    c4_gg_section()
    kron_only_section()


if __name__ == "__main__":
    main()
