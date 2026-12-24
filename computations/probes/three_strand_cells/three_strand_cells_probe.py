"""
three_strand_cells_probe.py — Möbius cell factors of the Jones–Ocneanu trace with three strands per nucleon.

Preregistered in PREREGISTRATION.md (same directory). Exploration only. Exact Hecke arithmetic over mpmath at 60 dps:
an element of H_n(q) is a dict {permutation: coefficient} in the basis T_w; the trace uses the Markov rule
tr(T_a g_{n-1} T_b) = z tr(T_a T_b) recursively.
"""
from __future__ import annotations

import sys
from itertools import combinations, permutations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
sys.path.insert(0, str(HERE.parent.parent / "substrate"))

import mpmath as mp

from _precision import set_compute_dps, fmt
from _li_2_q_util import load_q_50dps
from witness_base import WitnessBuilder

set_compute_dps(60)
Q, QI, Z = load_q_50dps()
H = Q - QI
ONE = mp.mpf(1)


def mul_gen(elem: dict, i: int, c, d) -> dict:
    """elem · (c g_i + d)."""
    out: dict = {}
    for w, a in elem.items():
        if d != 0:
            out[w] = out.get(w, 0) + a * d
        if c != 0:
            ws = list(w); ws[i], ws[i + 1] = ws[i + 1], ws[i]; ws = tuple(ws)
            if w[i] < w[i + 1]:
                out[ws] = out.get(ws, 0) + a * c
            else:
                out[ws] = out.get(ws, 0) + a * c
                out[w] = out.get(w, 0) + a * c * H
    return {k: v for k, v in out.items() if v != 0}


_TR: dict = {}


def tr_perm(w: tuple):
    n = len(w)
    while n > 1 and w[n - 1] == n - 1:
        n -= 1
        w = w[:n]
    if n <= 1:
        return ONE
    if w in _TR:
        return _TR[w]
    L = n - 1
    p = w.index(L)
    wa = list(w)
    right = []
    for k in range(p, L - 1):           # move value L right to position L-1
        wa[k], wa[k + 1] = wa[k + 1], wa[k]
        right.append(k)
    right.reverse()                      # w = w_a · s_{L-2} ... s_p
    wa[L - 1], wa[L] = wa[L], wa[L - 1]  # w_b = w_a s_{L-1}, fixes L
    wb = tuple(wa[:L])
    el = {wb: ONE}
    for k in right:
        el = mul_gen(el, k, ONE, 0)
    val = Z * mp.fsum(a * tr_perm(u) for u, a in el.items())
    _TR[w] = val
    return val


def tr(elem: dict):
    return mp.fsum(a * tr_perm(w) for w, a in elem.items())


SIG = (ONE, mp.mpf(0))
SIG_INV = (ONE, -H)
SIG_AVG = (ONE, -H / 2)
LETTERS = {"sigma": SIG, "sigma_inv": SIG_INV, "average": SIG_AVG}


def borromean(offset: int):
    return [(offset + 0, SIG), (offset + 1, SIG_INV)] * 3


def bond_letters(a: int, b: int, letter, over: bool):
    """Crossing of strands a < b, conjugated across the strands between them."""
    conj = SIG if over else SIG_INV
    conj_inv = SIG_INV if over else SIG
    pre = [(k, conj) for k in range(b - 1, a, -1)]   # bring strand b next to a
    post = [(k, conj_inv) for k in range(a + 1, b)]
    return pre + [(a, letter)] + post


def word_trace(n: int, letters):
    el = {tuple(range(n)): ONE}
    for i, (c, d) in letters:
        el = mul_gen(el, i, c, d)
    return tr(el)


_WT: dict = {}


def cell_factor(k: int, edges, ports, letter, over):
    n = 3 * k
    blocks = [x for v in range(k) for x in borromean(3 * v)]
    logs = {}
    for r in range(len(edges) + 1):
        for T in combinations(range(len(edges)), r):
            lets = list(blocks)
            pairs = []
            for e in T:
                (u, v) = edges[e]
                a, b = 3 * u + ports[(u, e)], 3 * v + ports[(v, e)]
                pairs.append((min(a, b), max(a, b)))
                lets += bond_letters(min(a, b), max(a, b), letter, over)
            key = (n, tuple(pairs), letter, over)
            if key not in _WT:
                _WT[key] = mp.log(mp.fabs(word_trace(n, lets)))
            logs[T] = _WT[key]
    full = tuple(range(len(edges)))
    lnpsi = mp.fsum((-1) ** (len(full) - len(T)) * v for T, v in logs.items())
    edge_ln = logs[(0,)] - logs[()]
    return lnpsi, edge_ln


def port_assignments_sampled(k: int, edges, n_random: int = 18, seed: int = 20261224):
    """Amendment 1: the six uniform assignments plus a seeded random sample."""
    import random
    inc = {v: [e for e, (a, b) in enumerate(edges) if v in (a, b)] for v in range(k)}
    perms = list(permutations(range(3), 3))
    combos = [tuple([p] * k) for p in perms]
    rnd = random.Random(seed)
    while len(combos) < 6 + n_random:
        c = tuple(rnd.choice(perms) for _ in range(k))
        if c not in combos:
            combos.append(c)
    for combo in combos:
        yield {(v, e): p for v in range(k) for e, p in zip(inc[v], combo[v])}


def port_assignments(k: int, edges):
    inc = {v: [e for e, (a, b) in enumerate(edges) if v in (a, b)] for v in range(k)}
    choices = []
    for v in range(k):
        opts = set()
        for perm in permutations(range(3), len(inc[v])):
            opts.add(perm)
        choices.append(sorted(opts))
    for combo in product(*choices):
        ports = {}
        for v in range(k):
            for e, p in zip(inc[v], combo[v]):
                ports[(v, e)] = p
        yield ports


def main() -> int:
    rho = mp.sqrt((Q**2 - QI**2) / H * (Q**3 - QI**3) / H / ((Q**4 - QI**4) / H))
    cells = {"path": (3, [(0, 1), (1, 2)]), "triangle": (3, [(0, 1), (0, 2), (1, 2)]),
             "tetrahedron": (4, [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)])}
    target = {"triangle": rho, "tetrahedron": rho**2}
    only = sys.argv[1:] or list(cells)
    wb = WitnessBuilder("three-strand-cells-" + "-".join(only))
    wb.set_description("Moebius cell factors of the Jones-Ocneanu trace, three Borromean strands per nucleon; "
                       "preregistered, exploration only.")
    wb.add_parameter("q0", fmt(Q)); wb.add_parameter("rho", fmt(rho))
    out = {}
    for name in only:
        k, edges = cells[name]
        out[name] = {}
        for lname, letter in LETTERS.items():
            for over in (True, False):
                rs, lps = [], []
                seen = set()
                gen = port_assignments_sampled(k, edges) if name == "tetrahedron" else port_assignments(k, edges)
                for ports in gen:
                    lnpsi, edge_ln = cell_factor(k, edges, ports, letter, over)
                    key = mp.nstr(lnpsi, 30)
                    if key in seen:
                        continue
                    seen.add(key)
                    lps.append(lnpsi)
                    rs.append(lnpsi / edge_ln if edge_ln != 0 else None)
                tag = f"{lname}/{'over' if over else 'under'}"
                out[name][tag] = {"ln_psi": [fmt(x) for x in lps], "r": [fmt(x) if x is not None else None for x in rs]}
                print(f"{name:<12}{tag:<18} distinct={len(lps):>3}  ln psi in [{float(min(lps)):.6g}, "
                      f"{float(max(lps)):.6g}]  r in [{float(min(r for r in rs if r is not None)):.4f}, "
                      f"{float(max(r for r in rs if r is not None)):.4f}]"
                      + (f"  target {float(target[name]):.4f}" if name in target else ""), flush=True)
    wb.add_data("cells", out)
    if "path" in out:
        p1 = all(abs(mp.mpf(x)) < mp.mpf("1e-40") for v in out["path"].values() for x in v["ln_psi"])
        wb.add_assertion("P1: a two-bond path has no cell term", computed=int(p1), expected=1, tolerance=0,
                         source="PREREGISTRATION.md prediction 1")
    if "triangle" in out and "tetrahedron" in out:
        p2 = all(abs(mp.mpf(x)) > mp.mpf("1e-6") for c in ("triangle", "tetrahedron")
                 for v in out[c].values() for x in v["ln_psi"])
        wb.add_assertion("P2: triangle and tetrahedron have a cell term", computed=int(p2), expected=1, tolerance=0,
                         source="PREREGISTRATION.md prediction 2")
        both = False
        for tag in out["triangle"]:
            rf = [mp.mpf(x) for x in out["triangle"][tag]["r"] if x is not None]
            rt = [mp.mpf(x) for x in out["tetrahedron"][tag]["r"] if x is not None]
            if any(abs(x / rho - 1) < mp.mpf("0.05") for x in rf) and any(abs(x / rho**2 - 1) < mp.mpf("0.05") for x in rt):
                both = True
        wb.add_assertion("P3: no arm matches both production ratios within 5 %", computed=int(not both), expected=1,
                         tolerance=0, source="PREREGISTRATION.md prediction 3")
    wb.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
