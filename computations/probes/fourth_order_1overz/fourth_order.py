#!/usr/bin/env python3
"""Fourth-order 1/Z energy for 1s^2 nl and 1s^2, by direct work in the
antisymmetric n-electron space (n = 2 or 3).

Preregistration: PREREGISTRATION.md beside this file, committed before this
script produced any number. Model: Z = 1 hydrogenic H0, V = sum_{i<j} 1/r_ij,
Rayleigh-Schrodinger perturbation theory on the determinant of the reference
occupied orbitals (1s a, 1s b[, nl0 a]). No measured value enters the model.

    psi1 = R0 V psi0,   chi = Q (V - E1) psi1,
    E2 = <psi0|V|psi1>,  E3 = <psi1|V - E1|psi1>,
    E4 = <chi|R0|chi> - E2 <psi1|psi1>,          R0 = Q/(E0 - H0).

A state is a first-quantised antisymmetric coefficient tensor
c[p1, ..., pn] over spin orbitals. The spin orbitals are split into the
reference occupied ones (a slot ("o", i)) and, for each channel (l, m, spin),
the remaining radial orbitals of that channel (a slot ("v", l, m, s), the
occupied radial index masked). A block of c is keyed by its slot tuple and
holds a radial tensor over the free (virtual) slots. Only sorted slot tuples
are stored; the other orderings follow by antisymmetry. V acts as the
first-quantised pair sum

    (V c)[p] = sum_{i<j} sum_{s,t} <p_i p_j|s t> c[p with s, t at i, j],

so singles, doubles and triples of chi, and every Pauli exclusion among them,
come out of the same contraction with no diagram algebra. Radial integrals
over the monomials r^(l+1+p) e^(-z r) are exact rationals (he_third_order.K);
everything after is python-flint arb ball arithmetic. No float64.

Usage: python3 fourth_order.py --val he|2s|2p --N 3 --L 2 [--rates 1,1/2,2] [--prec 200]
"""
import itertools
import sys
import time
from collections import OrderedDict, defaultdict
from fractions import Fraction as Fr
from functools import lru_cache
import os

import flint
import mpmath as mpm
import numpy as np
from flint import arb, arb_mat

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "third_order_1overz"))
sys.path.insert(0, os.path.join(HERE, "..", "one_valence_second_order"))
from he_third_order import K, Channel  # noqa: E402
from one_valence_second_order import ck as ck_mp  # noqa: E402

mpm.mp.dps = 110
LOG = lambda *a: print(*a, file=sys.stderr, flush=True)  # noqa: E731


def to_arb(x):
    return arb(mpm.nstr(x, 105, strip_zeros=False))


@lru_cache(None)
def ck(k, l, m, lp, mp_):
    v = ck_mp(k, l, m, lp, mp_)
    return None if v == 0 else to_arb(v)


@lru_cache(None)
def Ka(k, P1, Z1, P2, Z2):
    return arb(K(k, P1, Z1, P2, Z2))


def perm_sign(p):
    s, seen = 1, [False] * len(p)
    for i in range(len(p)):
        if seen[i]:
            continue
        j, L = i, 0
        while not seen[j]:
            seen[j] = True
            j = p[j]
            L += 1
        if L % 2 == 0:
            s = -s
    return s


def to_mat(a2):
    return arb_mat(a2.tolist())


def from_mat(m, shape):
    return np.array(m.tolist(), dtype=object).reshape(shape)


class Engine:
    def __init__(self, val, N, L, rates, rk_cache=None):
        self.L = L
        self._rk = OrderedDict()
        # cache budget in matrix entries (about 90 bytes each at 300 bits)
        self.rk_cache = rk_cache or int(Fr(os.environ.get("RK_CACHE_ENTRIES", "15000000")))
        self._rk_size = 0
        self.ch = [Channel(l, N, rates) for l in range(L + 1)]
        self.M = [c.M for c in self.ch]
        self.C = [[[to_arb(c.C[u, r]) for r in range(c.M)] for u in range(c.M)] for c in self.ch]
        self.f = [c.f for c in self.ch]
        self.e = [[to_arb(x) for x in c.e] for c in self.ch]
        occ = [(0, 1, 0, 0), (0, 1, 0, 1)]  # (l, n, m, spin)
        if val is not None:
            occ.append((val[1], val[0], 0, 0))
        self.occ = []
        for l, n, m, s in occ:
            r = self.find(l, mpm.mpf(-1) / (2 * n * n))
            self.occ.append((l, r, m, s))
        self.n = len(self.occ)
        self.E0 = sum((self.e[o[0]][o[1]] for o in self.occ), arb(0))
        self.vslots = [(1, l, m, s) for l in range(L + 1) for m in range(-l, l + 1) for s in (0, 1)]
        self.oslots = [(0, i) for i in range(self.n)]
        self.Mtot = sum(o[2] for o in self.occ)
        self.Stot = sum(o[3] for o in self.occ)

    def find(self, l, energy):
        for r, x in enumerate(self.ch[l].e):
            if abs(x - energy) < mpm.mpf(10) ** -60:
                return r
        raise SystemExit(f"exact orbital l={l} e={energy} is not in the span")

    # ------------------------------------------------------------- slots
    def lab(self, sl):
        """(l, m, spin) of a slot."""
        if sl[0] == 0:
            o = self.occ[sl[1]]
            return (o[0], o[2], o[3])
        return sl[1:]

    def dim(self, sl):
        return 1 if sl[0] == 0 else self.M[sl[1]]

    def rspec(self, sl):
        if sl[0] == 0:
            o = self.occ[sl[1]]
            return ("o", o[0], o[1])
        return ("v", sl[1])

    @lru_cache(None)
    def mask(self, sl):
        """radial indices of a virtual slot that are occupied (to be zeroed)."""
        l, m, s = sl[1:]
        return tuple(o[1] for o in self.occ if o[0] == l and o[2] == m and o[3] == s)

    @lru_cache(None)
    def energies(self, key):
        """array of E_K over the block entries."""
        arrs = []
        for sl in key:
            if sl[0] == 0:
                o = self.occ[sl[1]]
                arrs.append(np.array([self.e[o[0]][o[1]]], dtype=object))
            else:
                arrs.append(np.array(self.e[sl[1]], dtype=object))
        out = arrs[0]
        for a in arrs[1:]:
            out = np.add.outer(out, a)
        return out

    @lru_cache(None)
    def multiplicity(self, key):
        cnt = defaultdict(int)
        for sl in key:
            cnt[sl] += 1
        m = 1
        for i in range(2, len(key) + 1):
            m *= i
        for v in cnt.values():
            for i in range(2, v + 1):
                m //= i
        return m

    # ----------------------------------------------------------- integrals
    @lru_cache(None)
    def dens(self, sx, sy):
        """orbital-pair density -> monomial-product keys; arb_mat rows (x, y), cols keys."""
        def cols(sp):
            l = sp[1]
            rs = [sp[2]] if sp[0] == "o" else list(range(self.M[l]))
            return l, rs
        lx, rx = cols(sx)
        ly, ry = cols(sy)
        acc = []
        keys = {}
        for a in rx:
            for b in ry:
                d = defaultdict(lambda: arb(0))
                for u, (pu, zu) in enumerate(self.f[lx]):
                    cu = self.C[lx][u][a]
                    for v, (pv, zv) in enumerate(self.f[ly]):
                        d[(pu + pv, zu + zv)] += cu * self.C[ly][v][b]
                acc.append(d)
                for kk in d:
                    keys.setdefault(kk, len(keys))
        klist = sorted(keys)
        idx = {kk: i for i, kk in enumerate(klist)}
        D = arb_mat(len(acc), len(klist))
        for i, d in enumerate(acc):
            for kk, c in d.items():
                D[i, idx[kk]] = c
        return D, tuple(klist), (len(rx), len(ry))

    @lru_cache(maxsize=4096)
    def Kmat(self, k, k1, k2):
        return arb_mat([[Ka(k, P1, Z1, P2, Z2) for (P2, Z2) in k2] for (P1, Z1) in k1])

    def Rk(self, k, s1, s2, s3, s4):
        """R^k radial part of <x y|z w> (x=s1, y=s2, z=s3, w=s4) as an arb_mat
        with rows (x, y) and cols (z, w).  Bounded LRU cache (memory)."""
        key = (k, s1, s2, s3, s4)
        hit = self._rk.get(key)
        if hit is not None:
            self._rk.move_to_end(key)
            return hit
        D1, k1, (dx, dz) = self.dens(s1, s3)
        D2, k2, (dy, dw) = self.dens(s2, s4)
        R = D1 * self.Kmat(k, k1, k2) * D2.transpose()  # rows (x, z), cols (y, w)
        a = from_mat(R, (dx, dz, dy, dw))
        out = to_mat(np.transpose(a, (0, 2, 1, 3)).reshape(dx * dy, dz * dw))
        self._rk[key] = out
        self._rk_size += out.nrows() * out.ncols()
        while self._rk_size > self.rk_cache and len(self._rk) > 1:
            _, old = self._rk.popitem(last=False)
            self._rk_size -= old.nrows() * old.ncols()
        return out

    @lru_cache(maxsize=1 << 16)
    def ang(self, P, Q, S, T):
        """[(k, c^k c^k)] for <P Q|S T>; empty when forbidden."""
        lp, lq, ls_, lt = (self.lab(x) for x in (P, Q, S, T))
        if lp[2] != ls_[2] or lq[2] != lt[2] or lp[1] + lq[1] != ls_[1] + lt[1]:
            return ()
        out = []
        lo = max(abs(lp[0] - ls_[0]), abs(lq[0] - lt[0]))
        hi = min(lp[0] + ls_[0], lq[0] + lt[0])
        for k in range(lo, hi + 1):
            if (lp[0] + ls_[0] + k) % 2 or (lq[0] + lt[0] + k) % 2:
                continue
            a = ck(k, lp[0], lp[1], ls_[0], ls_[1])
            if a is None:
                continue
            b = ck(k, lt[0], lt[1], lq[0], lq[1])
            if b is None:
                continue
            out.append((k, a * b))
        return tuple(out)

    def G(self, P, Q, S, T):
        """<P Q|S T> as arb_mat rows (p, q), cols (s, t); None if zero."""
        out = None
        sp = (self.rspec(P), self.rspec(Q), self.rspec(S), self.rspec(T))
        for k, w in self.ang(P, Q, S, T):
            R = self.Rk(k, *sp)
            out = R * w if out is None else out + R * w
        return out

    # -------------------------------------------------------------- states
    def get(self, state, key):
        """block of `state` at an ordered key (None if absent)."""
        idx = sorted(range(len(key)), key=lambda a: key[a])
        can = tuple(key[i] for i in idx)
        blk = state.get(can)
        if blk is None:
            return None
        inv = [0] * len(idx)
        for m, j in enumerate(idx):
            inv[j] = m
        out = np.transpose(blk, inv)
        return out if perm_sign(idx) == 1 else -out

    def valid(self, key):
        os_ = [sl[1] for sl in key if sl[0] == 0]
        if len(set(os_)) != len(os_):
            return False
        labs = [self.lab(sl) for sl in key]
        return sum(x[1] for x in labs) == self.Mtot and sum(x[2] for x in labs) == self.Stot

    def all_keys(self):
        slots = self.oslots + self.vslots
        out = []
        for key in itertools.combinations_with_replacement(sorted(slots), self.n):
            if self.valid(key):
                out.append(key)
        return out

    def apply_V(self, state, targets):
        """(V c) at the canonical target keys."""
        out = {}
        slots = self.oslots + self.vslots
        n = self.n
        for key in targets:
            acc = None
            for i, j in itertools.combinations(range(n), 2):
                P, Q = key[i], key[j]
                spec = [x for x in range(n) if x not in (i, j)]
                lp, lq = self.lab(P), self.lab(Q)
                for S in slots:
                    ls_ = self.lab(S)
                    if ls_[2] != lp[2]:
                        continue
                    for T in slots:
                        lt = self.lab(T)
                        if lt[2] != lq[2] or ls_[1] + lt[1] != lp[1] + lq[1]:
                            continue
                        src = list(key)
                        src[i], src[j] = S, T
                        c = self.get(state, tuple(src))
                        if c is None:
                            continue
                        g = self.G(P, Q, S, T)
                        if g is None:
                            continue
                        # move axes: source (.., s at i, .., t at j, ..) -> (s, t, spec...)
                        cs = np.transpose(c, [i, j] + spec)
                        ds, dt = cs.shape[0], cs.shape[1]
                        rest = cs.shape[2:]
                        nrest = int(np.prod(rest)) if rest else 1
                        dp, dq = self.dim(P), self.dim(Q)
                        Y = g * to_mat(cs.reshape(ds * dt, nrest))
                        y = from_mat(Y, (dp, dq) + tuple(rest))
                        # back to target axis order
                        order = [i, j] + spec
                        inv = [0] * n
                        for m, x in enumerate(order):
                            inv[x] = m
                        y = np.transpose(y, inv)
                        acc = y if acc is None else acc + y
            if acc is not None:
                out[key] = self.apply_mask(key, acc)
        return out

    def apply_mask(self, key, blk):
        blk = np.array(blk, dtype=object)
        for ax, sl in enumerate(key):
            if sl[0] == 1:
                for r in self.mask(sl):
                    idx = [slice(None)] * len(key)
                    idx[ax] = r
                    blk[tuple(idx)] = arb(0)
        return blk

    def dot(self, a, b):
        s = arb(0)
        for key, x in a.items():
            y = b.get(key)
            if y is None:
                continue
            s += self.multiplicity(key) * sum((u * v for u, v in zip(x.ravel(), y.ravel())), arb(0))
        return s

    def resolvent(self, state, tol=arb(10) ** -30):
        """R0 = Q/(E0 - H0) applied entrywise; degenerate entries must vanish."""
        out = {}
        for key, blk in state.items():
            E = self.energies(key)
            r = np.empty(blk.shape, dtype=object)
            for ix in np.ndindex(blk.shape):
                d = self.E0 - E[ix]
                if abs(d) < tol:
                    r[ix] = arb(0)
                else:
                    r[ix] = blk[ix] / d
            out[key] = r
        return out

    def degenerate_weight(self, state, tol=arb(10) ** -30):
        """largest |component| on entries with E_K = E0 (should be only psi0)."""
        w = arb(0)
        for key, blk in state.items():
            if key == tuple(self.oslots):
                continue
            E = self.energies(key)
            for ix in np.ndindex(blk.shape):
                if abs(self.E0 - E[ix]) < tol and abs(blk[ix]) > w:
                    w = abs(blk[ix])
        return w

    def run(self):
        t0 = time.time()
        keys = self.all_keys()
        ref = tuple(self.oslots)
        fact = 1
        for i in range(2, self.n + 1):
            fact *= i
        c0 = {ref: np.full((1,) * self.n, arb(1) / arb(fact).sqrt(), dtype=object)}
        V0 = self.apply_V(c0, keys)
        E1 = self.dot(c0, V0)
        dw = self.degenerate_weight(V0)
        c1 = self.resolvent(V0)
        c1.pop(ref, None)
        c1 = {k: v for k, v in c1.items() if any(abs(x) > arb(10) ** -80 for x in v.ravel())}
        LOG(f"psi1: {len(c1)} blocks ({time.time()-t0:.0f}s); degenerate |V psi0| {dw.str(5)}")
        E2 = self.dot(V0, c1)
        V1 = self.apply_V(c1, keys)
        LOG(f"V psi1: {len(V1)} blocks ({time.time()-t0:.0f}s)")
        n11 = self.dot(c1, c1)
        E3 = self.dot(c1, V1) - E1 * n11
        chi = {}
        for key, blk in V1.items():
            c = c1.get(key)
            chi[key] = blk - E1 * c if c is not None else blk
        chi.pop(ref, None)
        dw4 = self.degenerate_weight(chi)
        R = self.resolvent(chi)
        E4 = self.dot(chi, R) - E2 * n11
        # split <chi|R0|chi> by excitation level (number of virtual slots)
        lev = defaultdict(lambda: arb(0))
        for key, blk in chi.items():
            nv = sum(1 for sl in key if sl[0] == 1)
            lev[nv] += self.multiplicity(key) * sum((u * v for u, v in zip(blk.ravel(), R[key].ravel())), arb(0))
        LOG(f"done ({time.time()-t0:.0f}s); degenerate |chi| {dw4.str(5)}")
        return E1, E2, E3, E4, n11, dict(lev)


if __name__ == "__main__":
    a = sys.argv
    v = a[a.index("--val") + 1] if "--val" in a else "he"
    val = None if v == "he" else (int(v[0]), "spdf".index(v[1]))
    N = int(a[a.index("--N") + 1]) if "--N" in a else 2
    L = int(a[a.index("--L") + 1]) if "--L" in a else 1
    rates = tuple(Fr(x) for x in (a[a.index("--rates") + 1] if "--rates" in a else "1,1/2,2").split(","))
    flint.ctx.prec = int(a[a.index("--prec") + 1]) if "--prec" in a else 200
    eng = Engine(val, N, L, rates)
    E1, E2, E3, E4, n11, lev = eng.run()
    print(v, "N", N, "L", L, "rates", ",".join(map(str, rates)), "prec", flint.ctx.prec)
    print("E1", E1.str(25))
    print("E2", E2.str(25))
    print("E3", E3.str(25))
    print("E4", E4.str(25))
    print("  <psi1|psi1>", n11.str(20))
    for nv in sorted(lev):
        print("  <chi|R0|chi> level", nv, lev[nv].str(20))
