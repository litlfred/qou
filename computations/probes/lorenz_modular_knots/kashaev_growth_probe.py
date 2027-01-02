#!/usr/bin/env python3
"""Kashaev invariant growth of the hyperbolic Lorenz knots (bean qou-lz7k).

Preregistration: PREREGISTRATION_kashaev.md (committed before this file).

Colored Jones J_N(K; q) from the U_q(sl2) R-matrix (Kirby-Melvin) on the
N-dimensional module, braid letter by braid letter, closed as a (1,1)-tangle:
strand 1 stays open and the other strands are closed with the quantum trace,
so no division by [N] (which vanishes at q = e^{2 pi i/N}) is needed.

All arithmetic is python-flint acb ball arithmetic (certified radii), never
float64. Variable: s = q^{1/4}. The braid group acts sector by sector (total
weight is conserved), and only the columns with strand 1 in state 0 are kept.

Usage: kashaev_growth_probe.py gates
       kashaev_growth_probe.py run NMAX [KNOT ...]
"""
from __future__ import annotations

import json
import sys
import time
from itertools import product
from pathlib import Path

import flint
from flint import acb, acb_mat, fmpq
from qou_substrate.witness import atomic_write_json

HERE = Path(__file__).resolve().parent
flint.ctx.prec = 320

KNOTS = {
    "12n242": {"snappy": "m016", "word": "LLRLRLLRR", "vol": "2.82812208833078",
               "strands": 3, "braid": [1, 2, 2, 1, 2, 1, 2, 2, 1, 2, 2, 1]},
    "K5_10": {"snappy": "m211", "word": "LLRLRLRLLRR", "vol": "4.08209138609008",
              "strands": 4, "braid": [1, 1, 1, 1, 2, 2, 1, 2, 2, 3, 2, 1, 2, 1, 2, 3, 2, 1, 3, 2, 2]},
    "14n6022": {"snappy": "m223", "word": "LLLRLRLLLRR", "vol": "4.12490325181107",
                "strands": 3, "braid": [1, 1, 1, 2, 1, 2, 1, 2, 2, 2, 2, 1, 2, 1]},
    "12n725": {"snappy": "v2642", "word": "LLRLLRRLRR", "vol": "5.91674573518341",
               "strands": 3, "braid": [1, 2, 2, 2, 1, 1, 1, 1, 2, 1, 1, 2]},
}
TEST_KNOTS = {
    "4_1": {"strands": 3, "braid": [1, -2, 1, -2]},
    "3_1": {"strands": 2, "braid": [1, 1, 1]},
}


# ---------------------------------------------------------------- R-matrix
class RMat:
    """Braiding on V_N (x) V_N at s = q^{1/4}: R(e_i (x) e_j) = sum_n c * e_{i-n} (x) e_{j+n},
    c = q^{n(n-1)/4} (q^{1/2} - q^{-1/2})^n / [n]! * [i]...[i-n+1] [m-j]...[m-j-n+1]
        * q^{H(x)H/4} on the result, then swap. Of the variants of the
    n-dependent Cartan factor, this is the one that satisfies the braid
    relation at N = 3 (checked numerically before the gates). Basis e_0..e_m, m = N - 1, H e_i = (m - 2i) e_i,
    E e_i = [i] e_{i-1}, F e_j = [m - j] e_{j+1}, [n] = (s^{2n} - s^{-2n})/(s^2 - s^{-2})."""

    def __init__(self, N: int, s: acb):
        self.N, self.s = N, s
        m = N - 1
        self.m = m
        d = s ** 2 - s ** (-2)
        br = [acb(0)] + [(s ** (2 * n) - s ** (-2 * n)) / d for n in range(1, N + 1)]
        fact = [acb(1)]
        for n in range(1, N):
            fact.append(fact[-1] * br[n])
        self.br, self.fact, self.d = br, fact, d

    def spow(self, k: int) -> acb:
        return self.s ** k

    def entries(self, i: int, j: int):
        """Nonzero (i', j', coef) with Rcheck(e_i (x) e_j) = sum coef * e_{i'} (x) e_{j'} (after swap)."""
        m, br = self.m, self.br
        out = []
        for n in range(0, min(i, m - j) + 1):
            c = self.spow(n * (n - 1)) * self.d ** n / self.fact[n]
            e = acb(1)
            for t in range(n):
                e *= br[i - t] * br[m - j - t]
            c *= e
            a, b = i - n, j + n
            c *= self.spow((m - 2 * a) * (m - 2 * b))
            out.append((b, a, c))  # swap
        return out


# ---------------------------------------------------------------- sector engine
def tangle_scalar(N: int, s: acb, strands: int, braid, mu_sign: int):
    """Diagonal entries (0 and 1) of the open-strand operator T = (id (x) tr_q)(B)
    with tr_q using mu = q^{mu_sign * H/2} on strands 2..b."""
    R = RMat(N, s)
    m = N - 1
    states = list(product(range(N), repeat=strands))
    sectors = {}
    for st in states:
        sectors.setdefault(sum(st), []).append(st)
    # positive and negative letter tables on a pair (i, j)
    pos = {(i, j): R.entries(i, j) for i in range(N) for j in range(N)}
    neg = None
    if any(x < 0 for x in braid):
        neg = {}
        # inverse of the 2-strand braiding per pair-sector
        for w in range(2 * N - 1):
            pairs = [(i, w - i) for i in range(N) if 0 <= w - i < N]
            ix = {p: k for k, p in enumerate(pairs)}
            M = acb_mat(len(pairs), len(pairs))
            for p in pairs:
                for (a, b, c) in pos[p]:
                    M[ix[(a, b)], ix[p]] += c
            Mi = M.inv()
            for p in pairs:
                neg[p] = [(q[0], q[1], Mi[ix[q], ix[p]]) for q in pairs]
    diag = {}
    for target in (0, 1):
        total = acb(0)
        for w, S in sectors.items():
            cols = [st for st in S if st[0] == target]
            if not cols:
                continue
            ix = {st: k for k, st in enumerate(S)}
            X = acb_mat(len(S), len(cols))
            for k, st in enumerate(cols):
                X[ix[st], k] = 1
            mats = {}
            for g in braid:
                key = g
                if key not in mats:
                    k0 = abs(g) - 1
                    tab = pos if g > 0 else neg
                    M = acb_mat(len(S), len(S))
                    for st in S:
                        col = ix[st]
                        for (a, b, c) in tab[(st[k0], st[k0 + 1])]:
                            nst = st[:k0] + (a, b) + st[k0 + 2:]
                            M[ix[nst], col] += c
                    mats[key] = M
                X = mats[key] * X
            for k, st in enumerate(cols):
                wt = acb(1)
                for t in st[1:]:
                    wt *= R.spow(mu_sign * 2 * (m - 2 * t))
                total += X[ix[st], k] * wt
        diag[target] = total
    return diag


def framing_unit(N, s, writhe, sign):
    return s ** (-sign * writhe * (N * N - 1))


# ---------------------------------------------------------------- gates
def jones_from_dict(dct, t: acb) -> acb:
    v = acb(0)
    for e, c in dct.items():
        v += c * t ** int(e)
    return v


def gate_k0():
    """N = 2 against the TL Jones polynomial at three generic q; fixes mu_sign and framing."""
    rows = {}
    for f in ("lorenz-modular-knots.result.json", "lorenz-modular-knots-n10-11.result.json"):
        for r in json.loads((HERE / f).read_text())["rows"]:
            rows[r["word"]] = r
    pts = [acb(fmpq(11, 10), fmpq(3, 10)), acb(fmpq(7, 10), fmpq(-1, 5)), acb(fmpq(-13, 10), fmpq(2, 5))]
    result = {}
    for mu in (1, -1):
        for fr in (1, -1):
            ok = True
            worst = None
            for name, K in KNOTS.items():
                J = rows[K["word"]]["jones_tl"]
                for s in pts:
                    q = s ** 4
                    d = tangle_scalar(2, s, K["strands"], K["braid"], mu)
                    val = d[0] * framing_unit(2, s, len(K["braid"]), fr)
                    ref1, ref2 = jones_from_dict(J, q), jones_from_dict(J, 1 / q)
                    good = any(abs(val - r).upper() < 1e-60 for r in (ref1, ref2))
                    if not good:
                        ok = False
                        worst = (name, str(val)[:40], str(ref1)[:40], str(ref2)[:40])
                        break
                if not ok:
                    break
            result[f"mu={mu},framing={fr}"] = {"pass": ok, "first_failure": worst}
    return result


def qpoch_abs2_sum(N):
    q = acb(fmpq(2, N)).exp_pi_i()
    tot, p = acb(0), acb(1)
    for k in range(N):
        tot += p * p.conjugate()
        p *= (1 - q ** (k + 1))
    return tot


def qpoch_sum(N):
    q = acb(fmpq(2, N)).exp_pi_i()
    tot, p = acb(0), acb(1)
    for k in range(N):
        tot += p
        p *= (1 - q ** (k + 1))
    return tot


def root_s(N):
    return acb(fmpq(1, 2 * N)).exp_pi_i()  # s = q^{1/4}, q = e^{2 pi i/N}


def kashaev_abs(N, K, mu):
    d = tangle_scalar(N, root_s(N), K["strands"], K["braid"], mu)
    return d, abs(d[0])


def gates(mu):
    out = {}
    k1 = []
    for N in range(2, 13):
        d, a = kashaev_abs(N, TEST_KNOTS["4_1"], mu)
        ref = abs(qpoch_abs2_sum(N))
        k1.append({"N": N, "computed": str(a)[:30], "ref": str(ref)[:30], "ok": bool(abs(a - ref).upper() < 1e-50)})
    out["K1"] = k1
    k2 = []
    for N in range(2, 13):
        d, a = kashaev_abs(N, TEST_KNOTS["3_1"], mu)
        ref = abs(qpoch_sum(N))
        k2.append({"N": N, "computed": str(a)[:30], "ref": str(ref)[:30], "ok": bool(abs(a - ref).upper() < 1e-50)})
    out["K2"] = k2
    return out


def main():
    mode = sys.argv[1]
    if mode == "gates":
        t0 = time.time()
        k0 = gate_k0()
        print("K0", k0, flush=True)
        good = [k for k, v in k0.items() if v["pass"]]
        out = {"K0": k0, "K0_pass_conventions": good}
        mus = sorted({int(k.split(",")[0].split("=")[1]) for k in good})
        if len(mus) != 1:
            out["stop"] = "K0 did not fix mu uniquely"
            atomic_write_json(HERE / "kashaev-gates.result.json", out)
            print(out["stop"])
            return
        mu = mus[0]
        out["mu"] = mu
        out.update(gates(mu))
        out["K1_pass"] = all(r["ok"] for r in out["K1"])
        out["K2_pass"] = all(r["ok"] for r in out["K2"])
        out["elapsed_s"] = round(time.time() - t0, 1)
        atomic_write_json(HERE / "kashaev-gates.result.json", out)
        print(json.dumps({k: out[k] for k in ("K0_pass_conventions", "mu", "K1_pass", "K2_pass", "elapsed_s")}))
        return
    nmax = int(sys.argv[2])
    names = sys.argv[3:] or list(KNOTS)
    g = json.loads((HERE / "kashaev-gates.result.json").read_text())
    assert g["K1_pass"] and g["K2_pass"], "gates did not pass"
    mu = g["mu"]
    for name in names:
        K = KNOTS[name]
        path = HERE / f"kashaev-{name}.result.json"
        rec = json.loads(path.read_text()) if path.exists() else {"knot": name, **K, "mu": mu, "rows": []}
        done = {r["N"] for r in rec["rows"]}
        redo = {r["N"] for r in rec["rows"] if not r["K3_scalar"]}
        rec["rows"] = [r for r in rec["rows"] if r["N"] not in redo]
        for N in range(2, nmax + 1):
            if N in done and N not in redo:
                continue
            t0 = time.time()
            d, a = kashaev_abs(N, K, mu)
            # K3: the two diagonal balls are consistent (their difference contains 0)
            # and certified to 25 relative digits. (First version used a fixed 1e-40
            # relative tolerance, which the ball radius itself exceeds by N = 31.)
            diff = d[0] - d[1]
            k3 = bool(diff.contains(0) and abs(diff).upper() < abs(d[0]).lower() * 1e-25)
            la = a.log()
            v = 2 * acb.pi() * la / N
            rec["rows"].append({"N": N, "abs": a.str(40, radius=True), "log_abs": la.str(40, radius=True),
                                "v_N": v.str(30, radius=True), "K3_scalar": k3,
                                "seconds": round(time.time() - t0, 2)})
            rec["rows"].sort(key=lambda r: r["N"])
            atomic_write_json(path, rec)
            print(name, N, v.str(15), k3, round(time.time() - t0, 1), "s", flush=True)


if __name__ == "__main__":
    main()
