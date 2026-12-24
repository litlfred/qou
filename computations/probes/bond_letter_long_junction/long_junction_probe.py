#!/usr/bin/env python3
"""Junction bond words of 7-8 vertices: reading 3 at q0, q = 1, and a grid on (1, q0]. See preregistration.md."""
from fractions import Fraction
import itertools, json, sys, time
from pathlib import Path
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json
from sympy import symbols
from sympy.combinatorics import Permutation as Pm
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_options"))
sys.path.insert(0, str(HERE.parents[1] / "substrate"))
from hecke_exact import Rep, V, y as hecke_y  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
set_compute_dps(50)
Q0 = +Q_MP
qs = symbols("q")
R = Rep(6)
F = V(0) * 3 + V(3) * 3
GRID = [1 + (Q0 - 1) * mp.mpf(k) / 40 for k in range(1, 41)]


def _eval_k(elem, qv, zero, one):
    """Evaluate an element of QQ(q) exactly (Fraction) or at high precision (mpf)."""
    if isinstance(elem, int):
        return Fraction(elem) if isinstance(qv, Fraction) else mp.mpf(elem)
    num_d = elem.numer.to_dict()
    den_d = elem.denom.to_dict()
    num = zero
    for (deg,), c in num_d.items():
        cf = Fraction(int(c.numerator), int(c.denominator))
        num = num + (cf if isinstance(qv, Fraction) else mp.mpf(cf.numerator) / cf.denominator) * (qv ** deg)
    den = zero
    for (deg,), c in den_d.items():
        cf = Fraction(int(c.numerator), int(c.denominator))
        den = den + (cf if isinstance(qv, Fraction) else mp.mpf(cf.numerator) / cf.denominator) * (qv ** deg)
    return num / den


def _matmul(A, B, zero):
    n = len(A)
    out = [[zero] * n for _ in range(n)]
    for i in range(n):
        Ai = A[i]
        Oi = out[i]
        for k in range(n):
            aik = Ai[k]
            if aik == zero:
                continue
            Bk = B[k]
            for j in range(n):
                bkj = Bk[j]
                if bkj != zero:
                    Oi[j] = Oi[j] + aik * bkj
    return out


class _EvalRep:
    """Block-matrix evaluator of Rep(6) specialised at a single scalar q value."""

    def __init__(self, qv):
        is_frac = isinstance(qv, Fraction)
        zero = Fraction(0) if is_frac else mp.mpf(0)
        one = Fraction(1) if is_frac else mp.mpf(1)
        self.zero = zero
        self.one = one
        self.blocks = []
        self.y_inv = {}
        for m in range(1, R.n + 1):
            self.y_inv[m] = [one / _eval_k(hecke_y(m, r), qv, zero, one) for r in range(m // 2 + 1)]
        for (r, T, gens) in R.blocks:
            d = len(T)
            yl = _eval_k(hecke_y(R.n, r), qv, zero, one)
            gen_mats = []
            for g in range(R.n - 1):
                M = [[zero] * d for _ in range(d)]
                for i in range(d):
                    for j, cc in gens[g][i]:
                        M[j][i] = M[j][i] + _eval_k(cc, qv, zero, one)
                gen_mats.append(M)

            def word_mat(word):
                M = [[one if i == j else zero for j in range(d)] for i in range(d)]
                for alpha, g, beta in reversed(word):
                    a = _eval_k(alpha, qv, zero, one)
                    b = _eval_k(beta, qv, zero, one)
                    G = gen_mats[g]
                    L = [[(a if i == j else zero) + b * G[i][j] for j in range(d)] for i in range(d)]
                    M = _matmul(L, M, zero)
                return M

            mf = word_mat(F)
            mv = {1: word_mat(V(1)), 2: word_mat(V(2))}
            # Precompute which (m, rm) each diagonal index t0 contributes to.
            t_idx = [[sum(t[:m]) for m in range(1, R.n + 1)] for t in T]
            self.blocks.append((yl, mf, mv, t_idx))

    def min_chi(self, w):
        zero = self.zero
        ws = {m: [zero] * (m // 2 + 1) for m in range(1, R.n + 1)}
        for yl, mf, mv, t_idx in self.blocks:
            M = mf
            for s in w:
                M = _matmul(M, mv[s], zero)
            for t0, rms in enumerate(t_idx):
                wtt = M[t0][t0]
                if wtt == zero:
                    continue
                contrib = yl * wtt
                for m_idx, rm in enumerate(rms):
                    ws[m_idx + 1][rm] = ws[m_idx + 1][rm] + contrib
        return min(ws[m][r] * self.y_inv[m][r] for m in ws for r in range(m // 2 + 1))


def perm(w):
    r = Pm(list(range(6)))
    for s in w:
        r = r * (Pm([[s, s + 1]], size=6) * Pm([[s + 1, s + 2]], size=6))
    return tuple(r.array_form)


def main():
    import os
    shard = os.environ.get("SHARD")  # "i/n": process words with index % n == i
    si, sn = (int(x) for x in shard.split("/")) if shard else (0, 1)
    lengths = [int(a) for a in sys.argv[1:]] or [7, 8]
    out, t0 = [], time.time()
    with mp.workdps(max(80, mp.mp.dps)):
        ev_q0 = _EvalRep(Q0)
        ev_q1 = _EvalRep(Fraction(1))
        ev_grid = None
        for L in lengths:
            for n, w in enumerate(itertools.product([1, 2], repeat=L)):
                if n % sn != si:
                    continue
                m0 = ev_q0.min_chi(w)
                m1 = ev_q1.min_chi(w)
                p0 = bool(m0 >= -mp.mpf(10) ** -40)
                ident = perm(w) == tuple(range(6))
                grid = None
                if p0 and not ident:
                    if ev_grid is None:
                        ev_grid = [_EvalRep(q) for q in GRID]
                    grid = min(ev.min_chi(w) for ev in ev_grid)
                rec = dict(word="".join(map(str, w)), len=L, identity_q1=ident, pass_q0=p0,
                           min_q0=mp.nstr(m0, 12), min_q1=str(m1),
                           min_grid=None if grid is None else mp.nstr(grid, 12))
                out.append(rec)
                if p0 and not ident:
                    print(rec, flush=True)
                if n % 32 == 0:
                    print(f"L={L} {n} words, {time.time()-t0:.0f}s", flush=True)
    full = [r for r in out if r["pass_q0"] and not r["identity_q1"] and float(r["min_q1"]) >= 0
            and float(r["min_grid"]) >= -1e-40]
    summary = {L: dict(words=sum(r["len"] == L for r in out),
                       pass_q0=sum(r["len"] == L and r["pass_q0"] for r in out),
                       nontrivial_pass_q0=sum(r["len"] == L and r["pass_q0"] and not r["identity_q1"] for r in out))
               for L in lengths}
    print("summary", summary)
    print("non-trivial words passing at q0, q = 1 and the grid:", [r["word"] for r in full])
    print(("PASS" if not full else "FAIL"), "P1 no non-trivial word passes at q = 1 and on the grid")
    print(("PASS" if any(v["nontrivial_pass_q0"] for v in summary.values()) else "FAIL"),
          "P2 some non-trivial word passes at q0")
    atomic_write_json(HERE / (f"long-junction-{'-'.join(map(str,lengths))}" + (f"-shard{si}of{sn}" if shard else "") + ".result.json"),
                      dict(summary=summary, full_interval_passers=[r["word"] for r in full], words=out), indent=1)
if __name__ == "__main__":
    main()
