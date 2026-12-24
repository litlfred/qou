#!/usr/bin/env python3
"""Pauli (Wigner SU(4)) column cap on the connected channel of #11772 (bean qou-3q7t).

Preregistration: /mnt/project-files/a3-pauli-column-cap/preregistration.md (written before any
A >= 5 number under this rule). Rule: tr_D = sum_lambda y_lambda chi^lambda; keep only blocks with
lambda_1 <= 4 (block lambda read as spatial symmetry; 4 internal spin-isospin states force the
conjugate shape to have <= 4 rows). Word c^(A+1), connected projection, scale E+(A), z_D unchanged.

Numeric at the proton pin (mpmath 50 dps); no measured value enters the computation, AME numbers
are used only in the printed comparison.
"""
import json
import sys
from itertools import permutations
from pathlib import Path

import mpmath as mm
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import a3_connected_channel_forward as F  # noqa: E402
sys.path.insert(0, str(HERE.parents[1]))
from codata_constants import ame_binding_mev  # noqa: E402  (vendored AME2020 table, one source)

set_compute_dps(50)
q, h, z = F.q, F.h, F.z


def partitions(n, mx=None):
    mx = n if mx is None else mx
    if n == 0:
        yield ()
        return
    for k in range(min(n, mx), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def tableaux(lam):
    """Standard Young tableaux as tuples pos[k] = (row, col) of entry k."""
    n = sum(lam)
    out = []

    def rec(filled, pos):
        if len(pos) == n:
            out.append(tuple(pos))
            return
        for r in range(len(lam)):
            c = filled[r]
            if c < lam[r] and (r == 0 or filled[r - 1] > c):
                filled[r] += 1
                pos.append((r, c))
                rec(filled, pos)
                pos.pop()
                filled[r] -= 1

    rec([0] * len(lam), [])
    return out


def qn(d):
    return (q**d - q**(-d)) / (q - 1 / q)


def gens(lam):
    """Seminormal matrices of T_i (T^2 = h T + 1, eigenvalues q, -1/q)."""
    T = tableaux(lam)
    idx = {t: k for k, t in enumerate(T)}
    n, m = sum(lam), len(T)
    G = []
    for i in range(n - 1):
        M = mm.zeros(m, m)
        for t in T:
            (r1, c1), (r2, c2) = t[i], t[i + 1]
            d = (c2 - r2) - (c1 - r1)  # content(i+1) - content(i)
            a = q**d / qn(d)
            M[idx[t], idx[t]] = a
            s = list(t); s[i], s[i + 1] = s[i + 1], s[i]; s = tuple(s)
            if s in idx:  # 2-dim block; b on one side, 1 - 1/[d]^2 on the other
                if d > 0:
                    M[idx[s], idx[t]] = 1
                else:
                    M[idx[s], idx[t]] = 1 - 1 / qn(d) ** 2
        G.append(M)
    return G


def rho(w, G, m):
    """Matrix of T_w via a reduced word (bubble sort), w as tuple image."""
    w = list(w); word = []
    # find reduced word: w = s_{i1}...s_{ik}; sort w by adjacent swaps recording positions
    v = w[:]
    changed = True
    while changed:
        changed = False
        for i in range(len(v) - 1):
            if v[i] > v[i + 1]:
                v[i], v[i + 1] = v[i + 1], v[i]
                word.append(i)
                changed = True
    # v = w * s_word  => w = s_{word[-1]} ... wait: right action; rebuild by applying in reverse
    M = mm.eye(m)
    for i in reversed(word):
        M = M * G[i]
    return M


def check_rep(G):
    m = G[0].rows
    err = mm.mpf(0)
    for i, A in enumerate(G):
        err = max(err, mm.mnorm(A * A - h * A - mm.eye(m), 1))
        if i + 1 < len(G):
            B = G[i + 1]
            err = max(err, mm.mnorm(A * B * A - B * A * B, 1))
        for j in range(i + 2, len(G)):
            err = max(err, mm.mnorm(A * G[j] - G[j] * A, 1))
    return err


def coxeter_rep(mu):
    """Permutation (as image tuple) equal to the product of consecutive cycles of sizes mu."""
    n = sum(mu); w = list(range(n)); start = 0
    word = []
    for k in mu:
        word += list(range(start, start + k - 1)); start += k
    x = tuple(range(n))
    for i in word:
        x = F.smul(x, i)
    return x, word


def run(A):
    lams = list(partitions(A))
    reps = {lam: gens(lam) for lam in lams}
    rep_err = max(check_rep(G) for G in reps.values() if G)
    # element X = P_conn W_A in the T_w basis
    x = {tuple(range(A)): mm.mpf(1)}
    for i in list(range(A - 1)) * (A + 1):
        x = F.mul_T(x, i)
    full = set(range(A - 1))
    X = {w: v for w, v in x.items() if F.support(w) == full}
    conn_ref = sum(v * F.tr_T(w) for w, v in X.items())
    # characters of X and of the class representatives (for y_lambda)
    chiX, chiMu = {}, {}
    for lam in lams:
        G = reps[lam]; m = len(tableaux(lam))
        if not G:  # A = 1 not used
            continue
        chiX[lam] = sum(v * mm.fsum(rho(w, G, m)[k, k] for k in range(m)) for w, v in X.items())
    mus = lams
    Mat = mm.matrix(len(mus), len(lams)); rhs = mm.matrix(len(mus), 1)
    for a, mu in enumerate(mus):
        wmu, word = coxeter_rep(mu)
        rhs[a] = F.tr_T(wmu)
        for b, lam in enumerate(lams):
            G = reps[lam]; m = len(tableaux(lam))
            M = mm.eye(m)
            for i in word:
                M = M * G[i]
            Mat[a, b] = mm.fsum(M[k, k] for k in range(m))
    y = mm.lu_solve(Mat, rhs)
    yl = {lam: y[b] for b, lam in enumerate(lams)}
    total = mm.fsum(yl[l] * chiX[l] for l in lams)
    capped = mm.fsum(yl[l] * chiX[l] for l in lams if l[0] <= 4)
    j = mm.mpf(3 * A) / 2
    Ep = mm.mpf(str(F.M_E_MEV)) * F.qint(j) * F.qint(j + 1) / 3
    zA = z ** (A - 1)
    return {
        "rep_relation_err": mm.nstr(rep_err, 5),
        "block_sum_minus_ref": mm.nstr(total - conn_ref, 5),
        "y_lambda": {str(l): mm.nstr(yl[l], 12) for l in lams},
        "block_terms_over_zA": {str(l): mm.nstr(yl[l] * chiX[l] / zA, 12) for l in lams},
        "C_full": mm.nstr(total / zA, 15),
        "C_capped": mm.nstr(capped / zA, 15),
        "E_plus_MeV": mm.nstr(Ep, 12),
        "B_full_MeV": mm.nstr(Ep * total / zA, 12),
        "B_capped_MeV": mm.nstr(Ep * capped / zA, 12),
    }


# Comparison boundary: total binding energy (MeV) from the vendored AME2020 table, (Z, A) per nuclide.
_AME_ZA = {2: {"2H": (1, 2)}, 3: {"3H": (1, 3), "3He": (2, 3)}, 4: {"4He": (2, 4)},
           5: {"5He": (2, 5), "5Li": (3, 5)}, 6: {"6He": (2, 6), "6Li": (3, 6)},
           7: {"7Li": (3, 7), "7Be": (4, 7)}, 8: {"8Be": (4, 8)}}
AME = {A: {nm: ame_binding_mev(*za) for nm, za in d.items()} for A, d in _AME_ZA.items()}

if __name__ == "__main__":
    Amax = int(sys.argv[1]) if len(sys.argv) > 1 else 6
    res = {}
    for A in range(2, Amax + 1):
        r = run(A)
        Bc = mm.mpf(r["B_capped_MeV"])
        r["miss_vs_AME_pct"] = {k: mm.nstr(100 * (Bc / v - 1), 6) for k, v in AME[A].items()}
        res[A] = r
        print(A, json.dumps(r, indent=1, default=_mpf_json_default), flush=True)
    Path(__file__).with_name("a3_pauli_column_cap.witness.json").write_text(json.dumps(
        {"schema": "witness/v1", "scriptFile": "computations/probes/a3_connected_channel/a3_pauli_column_cap.py",
         "audit_only": True, "free_parameters": 0, "q0Anchor": "proton", "convention": "D",
         "preregistration": "/mnt/project-files/a3-pauli-column-cap/preregistration.md",
         "reads_measured_values": False, "note": "AME values used only for the printed comparison",
         "result": res}, indent=1, default=_mpf_json_default) + "\n")
