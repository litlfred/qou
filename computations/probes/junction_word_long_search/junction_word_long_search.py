#!/usr/bin/env python3
"""Gap A: identity junction words up to LMAX vertices, w_T = 1 - r_T at one q.

Preregistration: preregistration.md (committed first). Same operators as
../identity_word_exchange_sign (Jimbo R, convention-D quantum trace, U_q Casimir projectors),
evaluated by depth-first search with prefix sharing: each node is one right multiplication of a
64x64 mpmath matrix by V(s) = sigma_s sigma_{s+1}^{-1} (column operations only).

Usage: junction_word_long_search.py {h6|h8|q0} [LMAX]  -> writes <mode>.json
mpmath only; no measured value enters.
"""
from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import mpmath as mp
import numpy as np

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP / "substrate"))
spec = importlib.util.spec_from_file_location(
    "edge", HERE.parent / "edge_isospin_channels" / "edge_isospin_channel_probe.py")
edge = importlib.util.module_from_spec(spec)
spec.loader.exec_module(edge)
from q_parameter import Q_MP  # noqa: E402  proton pin (registry)
from qou_substrate.witness import atomic_write_json  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(90, mp.mp.dps))
N_STR, N = 6, 64
MODE = sys.argv[1]
LMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 14


def q_of_h(h):
    return (h + mp.sqrt(h * h + 4)) / 2


q = {"h6": q_of_h(mp.mpf(10) ** -6), "h8": q_of_h(mp.mpf(10) ** -8), "q0": +Q_MP}[MODE]
h = q - 1 / q

# functional: ktrace(G_T X) = sum_ij K_i G_ij X_ji = sum(A_T * X), A_T = (K G_T)^T
Fw = edge.word_matrix(edge.V(0) * 3 + edge.V(3) * 3, N_STR, q)
Ct = edge.casimir(list(range(6)), N_STR, q)
PA = edge.projector(edge.casimir([0, 1, 2], N_STR, q), mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
PB = edge.projector(edge.casimir([3, 4, 5], N_STR, q), mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
Kw = [edge.kweight(i, N_STR, q) for i in range(N)]
A, NORM = {}, {}
for T in (0, 1):
    Pi = edge.projector(Ct, mp.mpf(T), [mp.mpf(t) for t in range(4) if t != T], q, N)
    G = Pi * PA * PB * Fw
    A[T] = np.array([[Kw[j] * G[j, i] for j in range(N)] for i in range(N)], dtype=object)
    NORM[T] = edge.ktrace(G, N_STR, q)


def cols(s):
    """column index groups by local state on strands (s, s+1)."""
    sh = N_STR - 2 - s
    g = {a: [] for a in range(4)}
    for j in range(N):
        g[(j >> sh) & 3].append(j)
    return [np.array(g[a]) for a in range(4)]  # g[1][k] and g[2][k] are partners


COLS = {s: cols(s) for s in range(5)}


def rmul(X, s, inv):
    """X * sigma_s^{+-1}; local R: R00=R33=q, R12=R21=1, R22=h; inverse = R - h I."""
    c0, c1, c2, c3 = COLS[s]
    Y = X.copy()
    if not inv:
        Y[:, c0] = X[:, c0] * q
        Y[:, c3] = X[:, c3] * q
        Y[:, c1] = X[:, c2]
        Y[:, c2] = X[:, c1] + X[:, c2] * h
    else:
        qi = 1 / q
        Y[:, c0] = X[:, c0] * qi
        Y[:, c3] = X[:, c3] * qi
        Y[:, c1] = X[:, c1] * (-h) + X[:, c2]
        Y[:, c2] = X[:, c1]
    return Y


def letter(X, v):
    return rmul(rmul(X, v, False), v + 1, True)


def perm_step(p, v):
    p = list(p)
    for s in (v, v + 1):
        p[s], p[s + 1] = p[s + 1], p[s]
    return tuple(p)


# self-check against the reference word_matrix on one word
w_chk = [1, 2, 2, 2, 1, 1]
Xr = edge.word_matrix(sum((edge.V(v) for v in w_chk), []), N_STR, q)
X = np.array([[mp.mpf(int(i == j)) for j in range(N)] for i in range(N)], dtype=object)
for v in w_chk:
    X = letter(X, v)
err = max(abs(X[i, j] - Xr[i, j]) for i in range(N) for j in range(N))
assert err < mp.mpf(10) ** -80, err

ID = tuple(range(N_STR))
out = []


def dfs(X, p, word):
    if word and p == ID:
        w = {T: 1 - mp.fsum((A[T] * X).flat) / NORM[T] for T in (0, 1)}
        out.append({"word": "".join(map(str, word)), "w0": mp.nstr(w[0], 40), "w1": mp.nstr(w[1], 40)})
    if len(word) == LMAX:
        return
    for v in (1, 2):
        dfs(letter(X, v), perm_step(p, v), word + [v])


X0 = np.array([[mp.mpf(int(i == j)) for j in range(N)] for i in range(N)], dtype=object)
dfs(X0, ID, [])
atomic_write_json(HERE / f"{MODE}.json", {"mode": MODE, "lmax": LMAX, "q": mp.nstr(q, 40),
                                         "selfcheck_err": mp.nstr(err, 5), "words": out}, indent=0)
print(MODE, len(out), "identity words written", flush=True)
