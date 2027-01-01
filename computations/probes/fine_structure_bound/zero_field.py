"""Tests for the response of one spin 1/2 strand at vanishing field.  Rules: zero-field-rules.md.
Run: zero_field.py Z1 | Z23 | Z4.  Floating point: a test, not a proof."""
import itertools
import sys

import numpy as np

SX = np.array([[0, 1], [1, 0]], complex)
SY = np.array([[0, -1j], [1j, 0]])
SZ = np.diag([1.0 + 0j, -1.0])


def polarisation(ks, m, n):
    """X(k), D = 4, momentum (k,0,0,0), field along axis 1, infinite box.
    Gauss-Legendre in each momentum with p = pi u^3, which refines the mesh at p = 0."""
    x, w = np.polynomial.legendre.leggauss(n)
    u, w = (x + 1) / 2, w / 2
    p, jac = np.pi * u**3, 3 * u**2 * w                 # sum of jac = 1: average over (0, pi)
    ax = lambda v, i: v.reshape([-1 if j == i else 1 for j in range(4)])
    s2 = [ax(np.sin(p) ** 2, i) for i in range(4)]
    w3 = m + sum(ax(1 - np.cos(p), i) for i in range(1, 4))
    s1, c1 = ax(np.sin(p), 1), ax(np.cos(p), 1)
    meas = ax(jac, 0) * ax(jac, 1) * ax(jac, 2) * ax(jac, 3)
    sp = s2[1] + s2[2] + s2[3]

    def parts(p0):
        s0, W = ax(np.sin(p0), 0), w3 + ax(1 - np.cos(p0), 0)
        return s0, W, 1 / (s0**2 + sp + W**2)

    def trace(a, b):
        (s0, W, d), (r0, V, e) = a, b
        rest = s0 * r0 + s2[2] + s2[3]                  # the components other than 1
        scal = s1**2 * (W + c1) * (V + c1)
        vec = s1**2 * rest + (W * c1 - s2[1]) * (V * c1 - s2[1])
        return 4 * (scal - vec - c1**2 * rest) * d * e

    out = []
    base = parts(p)
    zero = trace(base, base)
    for k in ks:
        shifted = (trace(base, parts(p + k)) + trace(base, parts(p - k))) / 2
        out.append(float(np.sum(meas * (shifted - zero)) / (2 - 2 * np.cos(k))))
    return out


def z1():
    ks = [2.0**-j for j in range(1, 8)]
    target = np.log(2) / (6 * np.pi**2)
    for n in (32, 44):
        X = polarisation(ks, 0.0, n)
        inc = np.diff(X)
        print(f"Z1 n={n} X:", " ".join(f"{v:.5f}" for v in X))
        print(f"   increments / (log2/6pi^2):", " ".join(f"{v / target:.4f}" for v in inc))
    print("Z1", "pass" if min(inc) > 0 and abs(inc[-1] / target - 1) < 0.1 else "FAIL")


def shift(L):
    T = np.roll(np.eye(L), 1, axis=1).astype(complex)   # (T f)(x) = f(x+1)
    T[L - 1, 0] = -1                                    # antiperiodic
    return T


def fock(L, orbitals):
    states = [sum(1 << i for i in c) for c in itertools.combinations(range(orbitals), L)]
    return states, {s: i for i, s in enumerate(states)}


def second_quantise(k, states, index):
    n = k.shape[0]
    out = np.zeros((len(states),) * 2, complex)
    for col, s in enumerate(states):
        for j in range(n):
            if not s >> j & 1:
                continue
            r = s ^ (1 << j)
            sj = bin(r & ((1 << j) - 1)).count("1")
            for i in np.nonzero(np.abs(k[:, j]) > 1e-15)[0]:
                if r >> int(i) & 1:
                    continue
                si = bin(r & ((1 << int(i)) - 1)).count("1")
                out[index[r | (1 << int(i))], col] += k[i, j] * (-1) ** (sj + si)
    return out


def z23():
    rng = np.random.default_rng(5)
    worst, base = np.inf, 0.0
    for L in (3, 4, 5, 6):
        T = shift(L)
        states, index = fock(L, 2 * L)
        occ = np.array([[(s >> (2 * x) & 1) + (s >> (2 * x + 1) & 1) - 1 for x in range(L)] for s in states], float)
        lap = 2 * np.eye(L) - np.roll(np.eye(L), 1, 0) - np.roll(np.eye(L), -1, 0)
        coul = np.einsum("si,ij,sj->s", occ, np.linalg.pinv(lap), occ) / 2
        for m in (0.5, 0.2, -0.3, -0.7):
            h = np.kron((m + 1) * np.eye(L) - (T + T.conj().T) / 2, SZ) + np.kron((T - T.conj().T) / 2j, SX)
            e, v = np.linalg.eigh(h)
            hf = second_quantise(h, states, index)
            for name, a in (("wave", np.cos(2 * np.pi * np.arange(L) / L)), ("random", rng.normal(size=L))):
                norm = np.sum((np.roll(a, -1) - a) ** 2)
                am = v.conj().T @ np.kron(np.diag(a), np.eye(2)) @ v
                pair = np.sign(e)[:, None] != np.sign(e)[None, :]
                gap = np.abs(e)[:, None] + np.abs(e)[None, :]
                X1 = np.sum(np.abs(am) ** 2 * pair / gap) / norm
                sgn = np.where(e[:, None] > 0, -1j, 1j)
                G = second_quantise(v @ (sgn * am * pair / gap) @ v.conj().T, states, index)
                X = np.diag(occ @ a).astype(complex)
                for t in (0.0, 0.05, 0.2, 1.0):
                    H = hf + t * np.diag(coul)
                    E, U = np.linalg.eigh(H)
                    psi = U[:, 0]
                    x = U.conj().T @ (X @ psi)
                    P = 2 * np.sum(np.abs(x[1:]) ** 2 / (E[1:] - E[0])) / norm
                    gp = 1j * (G @ psi)
                    O = 2 * (2 * np.vdot(gp, X @ psi).real - np.vdot(gp, H @ gp - E[0] * gp).real) / norm
                    if t == 0:
                        base = max(base, abs(O - X1), abs(P - X1))
                        continue
                    worst = min(worst, P - O)
                    if name == "wave":
                        r = np.sqrt(t)
                        print(f"L={L} m={m:4.1f} t={t:4.2f} X={X1:.5f} P={P:.5f} O={O:.5f} "
                              f"(X-P)/rt={(X1 - P) / r:.4f} (X-O)/rt={(X1 - O) / r:.4f}")
    print(f"Z2 smallest P-O = {worst:.3e}; at t=0 largest |O-X|,|P-X| = {base:.1e}",
          "pass" if worst > -1e-9 and base < 1e-9 else "FAIL")


def z4():
    rng = np.random.default_rng(7)
    al = [np.kron(SX, s) for s in (SX, SY, SZ)]
    be = np.kron(SZ, np.eye(2))
    for L in (3, 4):
        n = L**3
        grid = np.array(list(itertools.product(range(L), repeat=3)))
        idx = lambda y: ((y[:, 0] % L) * L + y[:, 1] % L) * L + y[:, 2] % L
        fwd, sign = [], []
        for i in range(3):
            y = grid.copy()
            y[:, i] += 1
            fwd.append(idx(y))
            sign.append(np.where(grid[:, i] == L - 1, -1.0, 1.0))

        def sea(A, m):
            h = np.kron((m + 3) * np.eye(n), be).astype(complex)
            for i in range(3):
                T = np.zeros((n, n), complex)
                T[np.arange(n), fwd[i]] = sign[i] * np.exp(1j * A[i])
                h += np.kron(T, -be / 2 + al[i] / 2j)
                h += np.kron(T.conj().T, -be / 2 - al[i] / 2j)
            return np.abs(np.linalg.eigvalsh(h)).sum()

        for m in (0.5, -0.5, -0.9):
            ref = sea(np.zeros((3, n)), m)
            res = {}
            for kind in ("random", "smooth"):
                best = -np.inf
                for amp in (0.05, 0.3, 1.0):
                    for _ in range(6):
                        if kind == "random":
                            A = rng.normal(size=(3, n))
                        else:
                            q = np.eye(3)[rng.integers(3)] * 2 * np.pi / L
                            A = rng.normal(size=(3, 1)) * np.cos(grid @ q + rng.uniform(0, 6))
                        A = amp * (A - A.mean(axis=1, keepdims=True))
                        F2 = sum(np.sum((A[i] + A[j][fwd[i]] - A[i][fwd[j]] - A[j]) ** 2)
                                 for i, j in ((0, 1), (0, 2), (1, 2)))
                        if F2 > 1e-12:
                            best = max(best, (sea(A, m) - ref) / (2 * F2))
                res[kind] = best
            print(f"Z4 L={L} m={m:4.1f} largest ratio: random {res['random']:.5f} smooth {res['smooth']:.5f}")


if __name__ == "__main__":
    {"Z1": z1, "Z23": z23, "Z4": z4}[sys.argv[1]]()
