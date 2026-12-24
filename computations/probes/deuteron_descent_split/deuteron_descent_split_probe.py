#!/usr/bin/env python3
"""deuteron_descent_split_probe.py — split channel of the master block sum vs the Markov trace.

Beans qou-3q7t, qou-5m4f.  Audit: docs/audits/2026-12-05-deuteron-descent-split-and-split-channel.md.
Lean: QOU/MassTheory/DeuteronDescentSplit.lean.  AUDIT ONLY, zero fit, nothing wired.

For the canonical 3A-strand words (convention D, proton pin) compute, for two functionals

    tr(x)  = Σ_λ y_λ χ^λ(x)                       (Ocneanu–Markov trace, tr(1) = 1)
    Φ(x)   = Σ_λ y_λ (−1)^{n(λ)} f^λ χ^λ(x)       (the master block sum S of C_knot)

the split ratio F(W_free)/(F(W_p)·F(W_n)) and the interface ratio F(W_atom)/F(W_free).
`tr` is split-multiplicative; `Φ` is not.  In convention D the Wenzl parameter is Q^r = Q²
(Lean `wenzl_parameter_conventionD`), so only two-row partitions carry weight; the probe asserts
this and evaluates characters only on two-row shapes.

Usage:  python3 deuteron_descent_split_probe.py          # deuteron only (seconds)
        python3 deuteron_descent_split_probe.py --all    # + T, 3He, 4He (⁴He is slow: dim-132 blocks in mpmath)
"""
from __future__ import annotations

import json
import math
import sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / "qou-mass/src/qou_mass/_internal"), str(ROOT / "computations"),
                str(ROOT / "qou-mass/src")]

import mpmath as mm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(40)
from q_parameter import Q_MP  # noqa: E402
from qou_mass._internal.canonical_braid_crossings import (  # noqa: E402
    atom_canonical_crossings as acc, d_for_ctype)

q0 = mm.mpf(Q_MP)
h = q0 - 1 / q0
Qq = q0 ** 2
z = q0 ** 3 / (q0 ** 2 + 1)
zw = q0 * z
QR = zw / (1 - Qq + zw)


def parts(n, m=None):
    m = n if m is None else m
    if n == 0:
        yield ()
        return
    for k in range(min(n, m), 0, -1):
        for p in parts(n - k, k):
            yield (k,) + p


def hooks(lam):
    hs, cs = [], []
    for i in range(len(lam)):
        for j in range(lam[i]):
            hs.append(lam[i] - j + sum(1 for r in range(i + 1, len(lam)) if lam[r] > j))
            cs.append(j - i)
    return hs, cs


def f(lam):
    p = 1
    for x in hooks(lam)[0]:
        p *= x
    return math.factorial(sum(lam)) // p


def nst(lam):
    return sum(i * lam[i] for i in range(len(lam)))


def schur(lam):
    hs, cs = hooks(lam)
    num = den = mm.mpf(1)
    for a, c in zip(hs, cs):
        num *= 1 - QR * Qq ** c
        den *= 1 - Qq ** a
    return Qq ** nst(lam) * num / den


def _syts(lam):
    n, out = sum(lam), []

    def rec(fill, k):
        if k > n:
            out.append(tuple(tuple(r) for r in fill))
            return
        for i in range(len(lam)):
            if len(fill[i]) < lam[i] and (i == 0 or len(fill[i - 1]) > len(fill[i])):
                fill[i].append(k)
                rec(fill, k + 1)
                fill[i].pop()
    rec([[] for _ in lam], 1)
    return out


def _diag(r):
    """Seminormal diagonal entry for axial distance r: q (r = 1), −q⁻¹ (r = −1)."""
    return (q0 - 1 / q0) / (1 - q0 ** (-2 * r))


_MAT = {}


def seminormal(lam):
    """Hoefsmit seminormal matrices of σ_1..σ_{n−1} on shape λ, (σ − q)(σ + q⁻¹) = 0.
    Off-diagonal entries are normalised b = 1, c = d(r)d(−r) + 1; characters do not depend on it."""
    if lam in _MAT:
        return _MAT[lam]
    Ts = _syts(lam)
    idx = {T: i for i, T in enumerate(Ts)}
    d, n, ms = len(Ts), sum(lam), []
    for k in range(1, n):
        M = mm.zeros(d, d)
        for T in Ts:
            p = {v: (i, j) for i, row in enumerate(T) for j, v in enumerate(row)}
            (a, b), (c, e) = p[k], p[k + 1]
            r = (e - c) - (b - a)
            i = idx[T]
            M[i, i] = _diag(r)
            if a != c and b != e:
                S = tuple(tuple(k + 1 if v == k else k if v == k + 1 else v for v in row) for row in T)
                M[idx[S], i] = 1 if r > 0 else _diag(r) * _diag(-r) + 1
        ms.append(M)
    _MAT[lam] = (ms, d)
    return _MAT[lam]


def chi(lam, cr):
    ms, d = seminormal(lam)
    M = mm.eye(d)
    for g, ct in cr:
        M = M * (ms[g] + d_for_ctype(ct, h) * mm.eye(d))
    return sum(M[i, i] for i in range(d))


def _cache_gate():
    """χ^λ(W_D) must reproduce the committed Rust/MPFR cache atom-chi-rust-d.witness.json."""
    a = json.loads((ROOT / "computations/atom-chi-rust-d.witness.json").read_text())["data"]["atom"]
    for e in a["by_partition"]:
        lam = tuple(e["partition"])
        assert abs(chi(lam, acc(1, 1)) - mm.mpf(e["chi_lambda"])) < mm.mpf(10) ** -25, lam


def functionals(cr, n):
    P = list(parts(n))
    Z = sum(schur(l) * f(l) for l in P)
    assert all(abs(schur(l)) < mm.mpf(10) ** -30 for l in P if len(l) > 2), "r = 2 expected"
    two = [l for l in P if len(l) <= 2]
    ch = {l: chi(l, cr) for l in two}
    tr = sum(schur(l) / Z * ch[l] for l in two)
    phi = sum(schur(l) / Z * ch[l] * (-1) ** nst(l) * f(l) for l in two)
    return tr, phi


def identity_phi(n):
    P = list(parts(n))
    Z = sum(schur(l) * f(l) for l in P)
    return sum(schur(l) / Z * f(l) ** 2 * (-1) ** nst(l) for l in P)


def main() -> int:
    s = lambda x: mm.nstr(x, 15)  # noqa: E731
    _cache_gate()
    isotopes = [("D", 1, 1)] + ([("T", 1, 2), ("3He", 2, 1), ("4He", 2, 2)] if "--all" in sys.argv else [])
    tp, Pp = functionals(acc(1, 0), 3)
    tn, Pn = functionals(acc(0, 1), 3)
    out = {"wenzl_QR_minus_Q2": s(QR - Qq ** 2),
           "nucleons": {"tr_p": s(tp), "tr_n": s(tn), "Phi_p": s(Pp), "Phi_n": s(Pn)},
           "identity": {"Phi_1_3": s(identity_phi(3)), "Phi_1_6": s(identity_phi(6)),
                        "Phi_1_6_over_Phi_1_3_sq": s(identity_phi(6) / identity_phi(3) ** 2)},
           "per_isotope": {}}
    for name, Z_, N_ in isotopes:
        n = 3 * (Z_ + N_)
        ta, Pa = functionals(acc(Z_, N_), n)
        tf, Pf = functionals(acc(Z_, N_, include_inter=False), n)
        row = {"Phi_atom": s(Pa), "Phi_free": s(Pf), "tr_atom": s(ta), "tr_free": s(tf),
               "markov_split_ratio": s(tf / (tp ** Z_ * tn ** N_)),
               "phi_split_ratio": s(Pf / (Pp ** Z_ * Pn ** N_)),
               "markov_interface_ratio": s(ta / tf), "phi_interface_ratio": s(Pa / Pf),
               "phi_connected_cumulant": s(Pa - Pp ** Z_ * Pn ** N_)}
        out["per_isotope"][name] = row
        print(name, json.dumps(row, indent=1, default=_mpf_json_default))
    out["z_D_plus_d_pn"] = s(z + d_for_ctype("averaged_weighted", h))
    witness = {"schema": "witness/v1",
               "scriptFile": "computations/probes/deuteron_descent_split/deuteron_descent_split_probe.py",
               "computation": "deuteron-descent-split", "audit_only": True, "free_parameters": 0,
               "reads_measured_values": False, "q0Anchor": "proton", "convention": "D",
               "result": out}
    Path(__file__).with_name("deuteron_descent_split_probe.witness.json").write_text(
        json.dumps(witness, indent=1, ensure_ascii=False, default=_mpf_json_default) + "\n")
    print(json.dumps(out["identity"], indent=1, default=_mpf_json_default))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
