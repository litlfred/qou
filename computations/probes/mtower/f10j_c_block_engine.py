"""Block-factorised coloured traces for the F10j(c) whole-nucleus words (bean qou-5a9z).

Register: briefs/f10j_c_block_register.md (committed before this file).

Both nucleus couplers are central or block-central: T1 = Delta^2_n . prod_i Delta^-2_(block i) and T2 = prod_i R33(3i)^2
(the double braiding of adjacent 3-cables). Reversal (the dagger here) fixes all three. In the block-tree basis of
V_k^(x)n (each 3-strand block coupled to a channel c_i with multiplicity space M_(c_i), the channels then coupled
sequentially e_1 = c_0 (x) c_1 -> ..., e_(A-1) = J), every nucleus word W = base . coup acts as
(block-local operator on (x)_i M_(c_i)) (x) (coupler on the outer fusion paths), so

    J_k(W) = A_k^n Sum_(c) prod_i t_i(c_i) . Sum_J [J+1] tr_(Outer(c -> J))(coupler),

t_i(c) = tr_(M_c) of block word i with the definition's per-letter unframing (F7 engine normalisation). Outer operators
come from balancing: double braiding on channel x of V_a (x) V_b is theta_x/(theta_a theta_b), the full twist on n
strands is theta_J/theta_k^n, theta_j = q^(j(j+2)/2) (doubled labels; any sign (-1)^j cancels by parity), and the engine
scale sigma_engine = s_k sigma_true, s_k = q^(k(k+2)/2), so each unframed coupler letter carries kappa^(+-1), kappa = B_k s_k.
Recoupling between sequential outer paths uses the orthogonal q-6j matrix (checked orthogonal at run time).

F7's engine (computations/mtower_fusion_engine.py, PR #10545) supplies qint, sixj, _ops (3-strand path operators) and
framing(k); it is loaded from computations/ or from $QOU_F7_ENGINE_DIR. Arithmetic: arb balls, no float64.
"""
import os
import sys
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
if os.environ.get("QOU_F7_ENGINE_DIR"):
    sys.path.insert(0, os.environ["QOU_F7_ENGINE_DIR"])
import mtower_fusion_engine as E  # noqa: E402
from flint import arb, arb_mat  # noqa: E402


def theta(j):
    return E.Q() ** (arb(j * (j + 2)) / 2)


@lru_cache(maxsize=None)
def kappa(k):
    _, B = E.framing(k)
    return B * E.Q() ** (arb(k * (k + 2)) / 2)


def block_traces(word3, k, h):
    """{c: tr_(M_c)(unframed word)} for a 3-strand Hecke word [(c=1, d (arb), g in {0,1})]."""
    _, B = E.framing(k)
    letters = []
    for c, d, g in word3:
        beta = -d / h
        alpha = 1 - beta
        letters.append((g, alpha * B, beta / B))
    out = {}
    for J, plist in E._paths(k, 3).items():
        dim = len(plist)
        P = None
        for g, cp, cm in letters:
            L = E._ops(k, 3, g, 1)[J] * cp + E._ops(k, 3, g, -1)[J] * cm
            P = L if P is None else P * L
        out[J] = arb(dim) if P is None else sum((P[i, i] for i in range(dim)), arb(0))
    return out


def _tri(a, b, c):
    return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b


def outer_paths(cs):
    ps = [(cs[0],)]
    for c in cs[1:]:
        ps = [p + (e,) for p in ps for e in range(abs(p[-1] - c), p[-1] + c + 1, 2)]
    return ps


ORTHO_ERR = [arb(0)]


@lru_cache(maxsize=None)
def recoupling(a, b, cc, Jp):
    """Orthogonal U[e, x]: ((a b)e cc)Jp -> (a (b cc)x)Jp."""
    es = [e for e in range(abs(a - b), a + b + 1, 2) if _tri(e, cc, Jp)]
    xs = [x for x in range(abs(b - cc), b + cc + 1, 2) if _tri(a, x, Jp)]
    assert len(es) == len(xs)
    U = arb_mat(len(es), len(xs))
    for i, e in enumerate(es):
        for j, x in enumerate(xs):
            sg = -1 if ((a + b + cc + Jp) // 2) % 2 else 1
            U[i, j] = sg * (E.qint(e + 1) * E.qint(x + 1)).sqrt() * E.sixj(a, b, e, cc, Jp, x)
    UU = U * U.transpose()
    for i in range(len(es)):
        for j in range(len(es)):
            dev = abs(UU[i, j] - (1 if i == j else 0))
            if dev.upper() > ORTHO_ERR[0].upper():
                ORTHO_ERR[0] = arb(dev.upper())
    return es, xs, U


def double_braid_matrix(cs, i, paths):
    """Matrix of the double braiding of fat strands i, i+1 on the outer paths (all with the same cs)."""
    idx = {p: t for t, p in enumerate(paths)}
    d = len(paths)
    M = arb_mat(d, d)
    for p in paths:
        if i == 0:
            M[idx[p], idx[p]] = theta(p[1]) / (theta(cs[0]) * theta(cs[1]))
            continue
        a, Jp = p[i - 1], p[i + 1]
        es, xs, U = recoupling(a, cs[i], cs[i + 1], Jp)
        for e2 in es:
            p2 = p[:i] + (e2,) + p[i + 1:]
            ie, ie2 = es.index(p[i]), es.index(e2)
            val = arb(0)
            for jx, x in enumerate(xs):
                val += U[ie2, jx] * theta(x) / (theta(cs[i]) * theta(cs[i + 1])) * U[ie, jx]
            M[idx[p2], idx[p]] = val
    return M


def outer_trace(cs, coupler, n, k, dagger_too):
    """Sum_J [J+1] tr(outer coupler) for block channels cs; coupler 'T1' or 'T2'.
    dagger_too: the W^+W word (coupler reversed then coupler), else W."""
    A = len(cs)
    paths = outer_paths(cs)
    byJ = {}
    for p in paths:
        byJ.setdefault(p[-1], []).append(p)
    kap = kappa(k)
    tot = arb(0)
    if coupler == "T1":
        nlet = n * (n - 1) - 6 * A
        pw = 2 if dagger_too else 1
        base = kap ** (nlet * pw)
        den = arb(1)
        for c in cs:
            den *= theta(c)
        for J, pl in byJ.items():
            tot += E.qint(J + 1) * len(pl) * base * (theta(J) / den) ** pw
        return tot
    nlet = 18 * (A - 1) * (2 if dagger_too else 1)
    for J, pl in byJ.items():
        Ds = [double_braid_matrix(cs, i, pl) for i in range(A - 1)]
        seq = (list(reversed(Ds)) + Ds) if dagger_too else Ds
        P = None
        for D in seq:
            P = D if P is None else P * D
        d = len(pl)
        tr = arb(d) if P is None else sum((P[t, t] for t in range(d)), arb(0))
        tot += E.qint(J + 1) * tr
    return tot * kap ** nlet


def _J_T1(tr, n, k, dagger_too):
    """T1 outer is the scalar kappa^m theta_J^pw / prod theta_(c_i)^pw: fuse block channels one at a time."""
    A = len(tr)
    pw = 2 if dagger_too else 1
    v = {c: t / theta(c) ** pw for c, t in tr[0].items()}
    for i in range(1, A):
        nv = {}
        for e, ve in v.items():
            for c, t in tr[i].items():
                x = ve * t / theta(c) ** pw
                for e2 in range(abs(e - c), e + c + 1, 2):
                    nv[e2] = nv.get(e2, arb(0)) + x
        v = nv
    tot = sum((E.qint(J + 1) * theta(J) ** pw * vJ for J, vJ in v.items()), arb(0))
    return tot * kappa(k) ** ((n * (n - 1) - 6 * A) * pw)


@lru_cache(maxsize=None)
def dmat(a, b, cc, Jp, power):
    """Double braiding of fat strands (b, cc) inside ((a b)e cc)Jp, on the e-basis: U diag(theta_x/theta_b theta_cc) U^T,
    raised to `power`; returns ({e: index}, matrix)."""
    es, xs, U = recoupling(a, b, cc, Jp)
    d = len(es)
    Dg = arb_mat(d, d)
    for j, x in enumerate(xs):
        Dg[j, j] = theta(x) / (theta(b) * theta(cc))
    M = U * Dg * U.transpose()
    if power == 2:
        M = M * M
    return {e: i for i, e in enumerate(es)}, M


def _fuse(a, b):
    return range(abs(a - b), a + b + 1, 2)


def _J_T2(tr, k, dagger_too):
    """Chain of adjacent double braidings D01 D12 ... in the sequential outer basis. Each D_(i,i+1) changes only e_i,
    so tr(W) = Sum_paths prod_i D_(i,i+1)[diag]; for W^+W the cyclic form D01^2 D12^2 (A = 3) or
    D01^2 D12 D23^2 D12 (A = 4) is used."""
    A = len(tr)
    pw = 2 if dagger_too else 1
    th = theta
    tot = arb(0)
    if A == 2:
        for c0, t0 in tr[0].items():
            for c1, t1 in tr[1].items():
                for J in _fuse(c0, c1):
                    tot += t0 * t1 * E.qint(J + 1) * (th(J) / (th(c0) * th(c1))) ** pw
        return tot
    if A == 3:
        for c0, t0 in tr[0].items():
            for c1, t1 in tr[1].items():
                for c2, t2 in tr[2].items():
                    x = t0 * t1 * t2
                    for e1 in _fuse(c0, c1):
                        d01 = (th(e1) / (th(c0) * th(c1))) ** pw
                        for J in _fuse(e1, c2):
                            ix, M = dmat(c0, c1, c2, J, pw)
                            tot += x * d01 * E.qint(J + 1) * M[ix[e1], ix[e1]]
        return tot
    assert A == 4
    # G(e1, c2, e2) = Sum_c3 t3(c3) Sum_J [J+1] D23^pw(e1, c2, c3, J)[e2, e2]
    G = {}

    def g(e1, c2, e2):
        key = (e1, c2, e2)
        if key not in G:
            v = arb(0)
            for c3, t3 in tr[3].items():
                for J in _fuse(e2, c3):
                    ix, M = dmat(e1, c2, c3, J, pw)
                    v += t3 * E.qint(J + 1) * M[ix[e2], ix[e2]]
            G[key] = v
        return G[key]

    for c0, t0 in tr[0].items():
        for c1, t1 in tr[1].items():
            for c2, t2 in tr[2].items():
                x = t0 * t1 * t2
                for e1 in _fuse(c0, c1):
                    d01 = (th(e1) / (th(c0) * th(c1))) ** pw
                    for e2 in _fuse(e1, c2):
                        ix, M = dmat(c0, c1, c2, e2, 1)
                        if not dagger_too:
                            tot += x * d01 * M[ix[e1], ix[e1]] * g(e1, c2, e2)
                        else:
                            i1 = ix[e1]
                            s = arb(0)
                            for e1p, ip in ix.items():
                                s += M[i1, ip] * M[ip, i1] * g(e1p, c2, e2)
                            tot += x * d01 * s
    return tot


def J_nucleus(blocks, coupler, k, h, dagger_too=False):
    """blocks: list of 3-strand Hecke words (one per nucleon); returns unframed J_k of base.coup (or its W^+W)."""
    A = len(blocks)
    n = 3 * A
    Akf, _ = E.framing(k)
    tr = []
    for w in blocks:
        tr.append(block_traces((list(reversed(w)) + w) if dagger_too else w, k, h))
    if coupler == "T1":
        return Akf ** n * _J_T1(tr, n, k, dagger_too)
    if coupler == "T2" and not os.environ.get("QOU_BLOCK_SLOW"):
        return Akf ** n * _J_T2(tr, k, dagger_too) * kappa(k) ** (18 * (len(blocks) - 1) * (2 if dagger_too else 1))
    chans = sorted(tr[0].keys())
    tot = arb(0)

    def rec(i, cs, prod):
        nonlocal tot
        if i == A:
            tot += prod * outer_trace(tuple(cs), coupler, n, k, dagger_too)
            return
        for c in chans:
            rec(i + 1, cs + [c], prod * tr[i][c])

    rec(0, [], arb(1))
    return Akf ** n * tot


def rhat_nucleus(blocks, coupler, k, h):
    n = 3 * len(blocks)
    J1 = J_nucleus(blocks, coupler, k, h)
    J2 = J_nucleus(blocks, coupler, k, h, dagger_too=True)
    return E.qint(k + 1) ** n * J2 / (J1 * J1)


def rhat_single(word3, k, h):
    _, B = E.framing(k)
    Akf, _ = E.framing(k)
    t1 = block_traces(word3, k, h)
    t2 = block_traces(list(reversed(word3)) + word3, k, h)
    J1 = Akf ** 3 * sum((E.qint(c + 1) * v for c, v in t1.items()), arb(0))
    J2 = Akf ** 3 * sum((E.qint(c + 1) * v for c, v in t2.items()), arb(0))
    return E.qint(k + 1) ** 3 * J2 / (J1 * J1)
