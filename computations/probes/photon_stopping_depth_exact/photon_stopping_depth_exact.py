#!/usr/bin/env python3
"""Exact five-strand photon stopping depth over Q(q). Preregistered in PREREGISTRATION.md.

H_n(q) in the rescaled T-basis T'_w = q^{l(w)} T_w, where T'_s^2 = (q^2 - 1) T'_s + q^2, so every
coefficient is in Z[q]. Generators, up to nonzero scalars in Q(q) (which do not change spans):
  sigma_i       ~ T'_i
  sigma_i sigma_{i+1}^{-1} ~ T'_i (T'_{i+1} - (q^2 - 1))
F_k = span of words of length <= k in these generators.

Upper bound: 120 words of length <= 6 whose exact integer determinant at q = q0 is nonzero.
Lower bound: functionals phi in Z[q]^120 with phi . v_w = 0 identically in Z[q] for EVERY word w
of length <= 5. Modular arithmetic is used only to FIND certificates; every certificate is
checked exactly over Z / Z[q]. No floating point. Never reads q0 of the paper."""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import itertools, json, sys, random
from pathlib import Path
from flint import fmpz_poly, fmpz_mat, nmod_mat, fmpz

N_STRANDS = int(sys.argv[1]) if len(sys.argv) > 1 else 5
n = N_STRANDS
W = list(itertools.permutations(range(n)))
IDX = {w: i for i, w in enumerate(W)}
DIM = len(W)
LEN = [sum(1 for i in range(n) for j in range(i + 1, n) if w[i] > w[j]) for w in W]
SWAP = [[IDX[tuple(w[:s] + (w[s + 1], w[s]) + w[s + 2:])] for s in range(n - 1)] for w in W]
GENS = [('s', i) for i in range(n - 1)] + [('V', i) for i in range(n - 2)]


def make_ring(zero, q2m1, q2):
    """Right multiplication in H_n for a coefficient ring given by its constants."""
    def rmul_s(vec, s):
        out = [zero] * DIM
        for j, c in enumerate(vec):
            if c == 0:
                continue
            k = SWAP[j][s]
            if LEN[k] > LEN[j]:
                out[k] = out[k] + c
            else:  # T'_w T'_s = (q^2-1) T'_w + q^2 T'_{ws}
                out[j] = out[j] + q2m1 * c
                out[k] = out[k] + q2 * c
        return out

    def rmul(vec, g):
        if g[0] == 's':
            return rmul_s(vec, g[1])
        a = rmul_s(vec, g[1])
        b = rmul_s(a, g[1] + 1)
        return [x - q2m1 * y for x, y in zip(b, a)]
    return rmul


def unit(one, zero):
    v = [zero] * DIM
    v[IDX[tuple(range(n))]] = one
    return v


def modular_basis(kmax, p, qv):
    """Frontier search mod p: words (as generator-index tuples) independent at q = qv."""
    rmul = make_ring(0, (qv * qv - 1) % p, (qv * qv) % p)
    piv = {}

    def insert(v):
        v = [x % p for x in v]
        for c, r in piv.items():
            if v[c]:
                f = v[c]
                v = [(a - f * b) % p for a, b in zip(v, r)]
        nz = [i for i, x in enumerate(v) if x]
        if not nz:
            return False
        c = nz[0]
        inv = pow(v[c], p - 2, p)
        v = [(x * inv) % p for x in v]
        for c2 in list(piv):
            r = piv[c2]
            if r[c]:
                f = r[c]
                piv[c2] = [(a - f * b) % p for a, b in zip(r, v)]
        piv[c] = v
        return True

    e = unit(1, 0)
    insert(e)
    frontier = [((), e)]
    chosen = [()]
    ranks = [1]
    for k in range(1, kmax + 1):
        new = []
        for word, x in frontier:
            for gi, g in enumerate(GENS):
                y = rmul(x, g)
                if insert(y):
                    new.append((word + (gi,), y))
        chosen += [w for w, _ in new]
        ranks.append(len(piv))
        frontier = new
    return chosen, ranks


def word_vec(word, rmul, one, zero):
    v = unit(one, zero)
    for gi in word:
        v = rmul(v, GENS[gi])
    return v


def exact_rank_at(words, q0):
    rmul = make_ring(0, q0 * q0 - 1, q0 * q0)
    M = fmpz_mat([word_vec(w, rmul, 1, 0) for w in words])
    return M.rank()


def all_words(kmax):
    """DFS over all words of length <= kmax, yielding (word, polynomial vector)."""
    q = fmpz_poly([0, 1])
    rmul = make_ring(fmpz_poly(0), q * q - 1, q * q)
    stack = [((), unit(fmpz_poly(1), fmpz_poly(0)))]
    while stack:
        word, v = stack.pop()
        yield word, v
        if len(word) < kmax:
            for gi, g in enumerate(GENS):
                stack.append((word + (gi,), rmul(v, g)))


def find_annihilator(words, D, p):
    """phi_j(q) = sum_{d<=D} c_{j,d} q^d with phi . v_w = 0 for w in words; exact over Z."""
    q = fmpz_poly([0, 1])
    rmul = make_ring(fmpz_poly(0), q * q - 1, q * q)
    vecs = [word_vec(w, rmul, fmpz_poly(1), fmpz_poly(0)) for w in words]
    maxdeg = max(max((c.degree() for c in v if c != 0), default=0) for v in vecs)
    rows = []
    for v in vecs:
        for t in range(maxdeg + D + 1):
            row = [0] * (DIM * (D + 1))
            for j, c in enumerate(v):
                if c == 0:
                    continue
                for e in range(c.degree() + 1):
                    d = t - e
                    if 0 <= d <= D:
                        ce = int(c[e])
                        if ce:
                            row[j * (D + 1) + d] += ce
            if any(row):
                rows.append(row)
    A = fmpz_mat(rows)
    X, nullity = A.nullspace()
    sols = []
    for col in range(nullity):
        phi = []
        for j in range(DIM):
            phi.append(fmpz_poly([int(X[j * (D + 1) + d, col]) for d in range(D + 1)]))
        sols.append(phi)
    return sols


def main():
    random.seed(20261215)
    p = 2147483629
    qv = random.randrange(2, p - 1)
    out = {'q0Anchor': 'independent', 'q0AnchorReason': 'exact arithmetic over Z[q]; never reads q0',
           'n': n, 'kmax': n * n // 4}
    kmax = n * n // 4
    chosen, ranks = modular_basis(kmax, p, qv)
    out['modular_ranks'] = ranks
    print('modular ranks', ranks, flush=True)
    by_len = {}
    for w in chosen:
        by_len.setdefault(len(w), []).append(w)
    # exact lower bounds on dim F_k: rank at integer q0 of the chosen words of length <= k
    lower = []
    for k in range(kmax + 1):
        ws = [w for w in chosen if len(w) <= k]
        r = max(exact_rank_at(ws, q0) for q0 in (2, 3))
        lower.append(r)
    out['dim_lower_exact'] = lower
    print('exact lower bounds on dim F_k', lower, flush=True)
    out['F_kmax_full_rank_certified'] = lower[kmax] == DIM
    # annihilator of F_{kmax-1}
    k = kmax - 1
    ws = [w for w in chosen if len(w) <= k]
    sols = []
    for D in range(0, 31, 2):
        sols = find_annihilator(ws, D, p)
        print('D', D, 'candidate annihilators', len(sols), flush=True)
        if len(sols) >= DIM - lower[k]:
            out['ansatz_degree'] = D
            break
    if not sols:
        out['P2'] = 'undecided'
    else:
        # independence over Q(q) of the candidate functionals: rank at integer points
        def evalp(c, x):
            return int(c(x)) if c != 0 else 0
        r = max(fmpz_mat([[evalp(c, x) for c in phi] for phi in sols]).rank() for x in (2, 3, 5))
        out['annihilator_rank_over_Qq_lower'] = r
        # exact verification against every word of length <= k
        count = 0
        bad = 0
        for word, v in all_words(k):
            count += 1
            for phi in sols:
                s = fmpz_poly(0)
                for a, b in zip(phi, v):
                    if a != 0 and b != 0:
                        s += a * b
                if s != 0:
                    bad += 1
                    break
        out['words_checked'] = count
        out['words_failing'] = bad
        print('words checked', count, 'failing', bad, 'annihilator rank', r, flush=True)
        if bad == 0:
            out['dim_upper_exact_F_kmax_minus_1'] = DIM - r
            out['P2'] = 'pass' if DIM - r == lower[k] else 'partial'
            out['annihilators'] = [[str(c) for c in phi] for phi in sols[:r]]
        else:
            out['P2'] = 'fail-verification'
    out['L_exact'] = kmax if (out['F_kmax_full_rank_certified'] and out.get('words_failing') == 0) else None
    Path(__file__).with_name(f'photon-stopping-depth-exact-n{n}.witness.json').write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine=None, q0_anchor=False), indent=1))
    print(json.dumps({k: v for k, v in out.items() if k != 'annihilators'}), flush=True)


if __name__ == '__main__':
    main()
