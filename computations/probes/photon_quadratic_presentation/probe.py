"""gr H_3 as the quadratic algebra on the photons, over Z[h]. See PREREGISTRATION.md.

Exact sympy arithmetic. H_3 in the basis T_w, w in (e, 0, 1, 01, 10, 010), with
sigma^2 = h sigma + 1 and sigma^{-1} = sigma - h. Writes probe.json.
"""
import itertools, json
import sympy as sp

h = sp.symbols("h")
WORDS = ["e", "0", "1", "01", "10", "010"]
IDX = {w: i for i, w in enumerate(WORDS)}
# s_i * w as (result word, length goes up?)
LEFT = {
    "0": {"e": ("0", 1), "0": ("e", 0), "1": ("01", 1), "01": ("1", 0), "10": ("010", 1), "010": ("10", 0)},
    "1": {"e": ("1", 1), "0": ("10", 1), "1": ("e", 0), "01": ("010", 1), "10": ("0", 0), "010": ("01", 0)},
}


def gen_left(i, x):
    """sigma_i * x for a coefficient vector x."""
    y = [sp.Integer(0)] * 6
    for w, c in zip(WORDS, x):
        if c == 0:
            continue
        v, up = LEFT[i][w]
        y[IDX[v]] += c
        if not up:  # sigma * sigma T_w' = h sigma T_w' + T_w'
            y[IDX[w]] += h * c
    return [sp.expand(t) for t in y]


def mul(x, y):
    out = [sp.Integer(0)] * 6
    for w, c in zip(WORDS, x):
        if c == 0:
            continue
        z = list(y)
        for letter in reversed("" if w == "e" else w):
            z = gen_left(letter, z)
        out = [sp.expand(a + c * b) for a, b in zip(out, z)]
    return out


def basis(w):
    v = [sp.Integer(0)] * 6
    v[IDX[w]] = sp.Integer(1)
    return v


s0, s1 = basis("0"), basis("1")
V = [sp.expand(a - h * b) for a, b in zip(basis("01"), basis("0"))]
W = [s0, s1, V]
Wname = ["s0", "s1", "V"]

# sanity: Hecke, braid, V = s0 * s1^{-1}
one = basis("e")
s1inv = [sp.expand(a - h * b) for a, b in zip(s1, one)]
checks = {
    "hecke0": mul(s0, s0) == [sp.expand(h * a + b) for a, b in zip(s0, one)],
    "hecke1": mul(s1, s1) == [sp.expand(h * a + b) for a, b in zip(s1, one)],
    "braid": mul(mul(s0, s1), s0) == mul(mul(s1, s0), s1),
    "V_def": mul(s0, s1inv) == V,
}

# mu: W (x) W -> gr_2 = H_3/F_1, coordinates (T_10, T_010)
def mu(a, b):
    p = mul(W[a], W[b])
    return [p[IDX["10"]], p[IDX["010"]]]

pairs = list(itertools.product(range(3), repeat=2))
MU = sp.Matrix([mu(a, b) for a, b in pairs]).T  # 2 x 9
# section: T_10 -> s1(x)s0, T_010 -> s1(x)V + h s1(x)s0
sec = {
    0: {(1, 0): sp.Integer(1)},
    1: {(1, 2): sp.Integer(1), (1, 0): h},
}
def section_vec(c):
    v = [sp.Integer(0)] * 9
    for k in (0, 1):
        for pr, coef in sec[k].items():
            v[pairs.index(pr)] += coef * c[k]
    return [sp.expand(t) for t in v]

# check the section is a right inverse
sec_ok = all(sp.expand(t) == 0 for t in (MU * sp.Matrix([section_vec([1, 0]), section_vec([0, 1])]).T - sp.eye(2)))

R = []
for j, pr in enumerate(pairs):
    e = [sp.Integer(0)] * 9
    e[j] = sp.Integer(1)
    r = [sp.expand(a - b) for a, b in zip(e, section_vec(list(MU[:, j])))]
    if any(t != 0 for t in r):
        R.append(r)
Rm = sp.Matrix(R).T  # 9 x k
q1 = {
    "mu_onto_Zh": bool(sec_ok),
    "R_generators": len(R),
    "R_rank_Qh": Rm.rank(),
    "mu_R_zero": all(sp.expand(t) == 0 for t in MU * Rm),
    "R_basis": [{f"{Wname[a]}{Wname[b]}": str(c) for (a, b), c in zip(pairs, r) if c != 0} for r in R],
}

# degree 3: W(x)R + R(x)W inside W^{(x)3}, index (a,b,c) -> 9a+3b+c
def tensor_left(a, r):  # e_a (x) r
    v = [sp.Integer(0)] * 27
    for j, (b, c) in enumerate(pairs):
        v[9 * a + 3 * b + c] += r[j]
    return v
def tensor_right(r, c):  # r (x) e_c
    v = [sp.Integer(0)] * 27
    for j, (a, b) in enumerate(pairs):
        v[9 * a + 3 * b + c] += r[j]
    return v
cols = [tensor_left(a, r) for a in range(3) for r in R] + [tensor_right(r, c) for r in R for c in range(3)]
M = sp.Matrix(cols).T  # 27 x 42
q2_rank = M.rank()

# Q3: elimination over Z[h] with unit pivots only (+-1)
A = [list(M.row(i)) for i in range(27)]
ncol = len(cols)
used_rows, pivots = set(), 0
progress = True
while progress:
    progress = False
    for j in range(ncol):
        piv = None
        for i in range(27):
            if i not in used_rows and A[i][j] in (1, -1):
                piv = i
                break
        if piv is None:
            continue
        # clear column j in all other rows (row ops = invertible over Z[h])
        pv = A[piv][j]
        for i in range(27):
            if i != piv and A[i][j] != 0:
                f = sp.expand(A[i][j] * pv)  # pv^-1 = pv
                A[i] = [sp.expand(x - f * y) for x, y in zip(A[i], A[piv])]
        # clear row piv in other columns (column ops)
        for k in range(ncol):
            if k != j and A[piv][k] != 0:
                f = sp.expand(A[piv][k] * pv)
                for i in range(27):
                    A[i][k] = sp.expand(A[i][k] - f * A[i][j])
        used_rows.add(piv)
        pivots += 1
        progress = True
remaining = [[str(A[i][j]) for j in range(ncol) if A[i][j] != 0] for i in range(27) if i not in used_rows]
q3 = {"unit_pivots": pivots, "rows_left": len(remaining), "remaining_entries": remaining[:5]}

# Q4: flip stability
tau = lambda r: [r[pairs.index((b, a))] for (a, b) in pairs]
tR = sp.Matrix([tau(r) for r in R]).T
both = Rm.row_join(tR)
q4 = {"rank_R": Rm.rank(), "rank_R_plus_tauR": both.rank(),
      "dim_R_cap_tauR": Rm.rank() + tR.rank() - both.rank()}

out = {"checks": {k: bool(v) for k, v in checks.items()}, "Q1": q1,
       "Q2": {"rank_WR_plus_RW_Qh": q2_rank, "target": 27},
       "Q3": q3, "Q4": q4}
json.dump(out, open("probe.json", "w"), indent=1, ensure_ascii=False)
print(json.dumps(out, indent=1, ensure_ascii=False))
