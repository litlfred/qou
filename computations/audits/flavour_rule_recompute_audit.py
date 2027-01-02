#!/usr/bin/env python3
"""Recompute every published number that reads down-down as the inverse crossing.

Old reading: up-up = sigma, down-down = sigma - h, mixed = sigma - h/2, with
h = q - q^-1. Ruled reading (def:nuclear-isospin, owner 2026-12-03 and by card
2027-01-01): flavour is the weight on a second doublet F, every quark strand
crosses alike, so all three typed letters are the same letter.

Each published value is reproduced FIRST with the old letters; the script
asserts that reproduction, and only then replaces the letters. Nothing is
chosen by its error against a measured value, and no measured value is read
except the AME2020 masses the published Q_alpha rows are already scored on.

The ruled reading used for numbers: one letter sigma for every pair and the
parameter p of F set to q. "proton = neutron" does not use p = q; the sizes do.
Two more columns keep the average: for every mixed pair, and (section chain) for
the proton-neutron pair only, with all quark pairs sigma.

Sections (run one with --section NAME):
  algebra    the two rules in H_2, H_3 and on F (x) F, exact
  nucleon    nucleon words, the three Q_beta(n) readings, the census, exact + 50 digits
  chain      1D chain slots and the Q_alpha rows
  beta       the six beta baselines, both readouts
  typed      light-nucleus "typed_uud_udd" trace ratios, full strands

Run:  python3 computations/audits/flavour_rule_recompute_audit.py
Report: docs/audits/2027-01-01-flavour-rule-audit.md
"""
from __future__ import annotations

import argparse
import json
import statistics as st
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
for _p in ("computations", "computations/hecke", "tools/qou-substrate/python", "tools/pyhecke/python"):
    sys.path.insert(0, str(ROOT / _p))

import mpmath as mp  # noqa: E402
import sympy as s  # noqa: E402

from qou_substrate.constants import _E_MEV, q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

DPS = set_compute_dps(70)
Q0 = q_at(DPS)  # proton pin
ME = mp.mpf(_E_MEV.value_str)
q = s.symbols("q", positive=True)
h = q - 1 / q
z = q**3 / (q**2 + 1)

OUT: dict = {}
CHECKS: list[tuple[str, str, str, str]] = []


def num(e) -> mp.mpf:
    """Evaluate an exact rational function of q at the proton pin."""
    return mp.mpf(s.lambdify(q, s.sympify(e), "mpmath")(Q0))


def show(x, n=12) -> str:
    return mp.nstr(x, n)


def check(name: str, got, want: str, tol: str) -> None:
    """Reproduce a printed value `want` to within `tol` (half a printed unit)."""
    assert abs(mp.mpf(got) - mp.mpf(want)) <= mp.mpf(tol), (name, show(got), want)
    CHECKS.append((name, fmt(mp.mpf(got)), want, tol))


def exact(name: str, a, b) -> None:
    """Prove a = b as rational functions, then record both sides at the proton pin."""
    assert s.simplify(s.together(a - b)) == 0, name
    at = lambda e: num(s.sympify(e).subs({x: q for x in s.sympify(e).free_symbols if x != q}))  # noqa: E731
    CHECKS.append((name, fmt(at(a)), fmt(at(b)), "1e-55"))


def row(sec: str, name: str, old, new, avg=None) -> None:
    """old letters; same letter for every pair; same letter for like pairs, mixed pairs still averaged."""
    avg = new if avg is None else avg
    f = lambda v: v if isinstance(v, (str, int)) else fmt(mp.mpf(v))  # noqa: E731
    OUT.setdefault(sec, []).append({"quantity": name, "old": f(old), "same_letter": f(new), "average_kept": f(avg)})
    g = lambda v: v if isinstance(v, (str, int)) else show(mp.mpf(v), 9)  # noqa: E731
    print(f"  {name:<58} {g(old):>16}  ->  {g(new):>14}  |  {g(avg)}")


# ── H_3(q) as vectors over the basis T_w ───────────────────────────────────
_R = {((), 0): {(0,): 1}, ((), 1): {(1,): 1}, ((0,), 0): {(): 1, (0,): h}, ((0,), 1): {(0, 1): 1},
      ((1,), 0): {(1, 0): 1}, ((1,), 1): {(): 1, (1,): h}, ((0, 1), 0): {(0, 1, 0): 1},
      ((0, 1), 1): {(0,): 1, (0, 1): h}, ((1, 0), 0): {(1,): 1, (1, 0): h}, ((1, 0), 1): {(0, 1, 0): 1},
      ((0, 1, 0), 0): {(0, 1): 1, (0, 1, 0): h}, ((0, 1, 0), 1): {(1, 0): 1, (0, 1, 0): h}}


def word(letters):
    """Product of letters (g, d) meaning sigma_g + d."""
    x = {(): s.Integer(1)}
    for g, d in letters:
        o: dict = {}
        for b, c in x.items():
            o[b] = o.get(b, 0) + c * d
            for bb, cc in _R[(b, g)].items():
                o[bb] = o.get(bb, 0) + c * cc
        x = {k: s.together(s.expand(v)) for k, v in o.items()}
    return x


def tr(x, zz=z):
    w = {(): 1, (0,): zz, (1,): zz, (0, 1): zz**2, (1, 0): zz**2, (0, 1, 0): zz * (h * zz + 1)}
    return s.factor(s.together(sum(c * w[b] for b, c in x.items())))


def coord_sum(x):
    return s.factor(s.together(sum(x.values())))


UU, UD, DD = s.Integer(0), -h / 2, -h
CORE = [(0, 0), (1, -h)] * 3
STAB = [(0, 0), (0, 0)]
TWIST = [(0, 0), (1, 0)] * 3
P_OLD = [(0, UU), (0, UD), (1, UD)]
N_OLD = [(0, UD), (0, UD), (1, DD)]
ALL_S = [(0, 0), (0, 0), (1, 0)]
N_AVG = [(0, UD), (0, UD), (1, UU)]  # like pair sigma, mixed pairs averaged; the proton word is P_OLD


def sec_algebra() -> None:
    print("algebra")
    # old rule: uu - dd = h; old letter = (sigma - h/2) + (h/2)(t1 + t2)
    for t1, t2, d in ((1, 1, UU), (1, -1, UD), (-1, -1, DD)):
        exact(f"old letter at t=({t1}/2,{t2}/2)", -h / 2 + (h / 2) * s.Rational(t1 + t2, 2), d)
    exact("trace of sigma^-1 is z - h = 1/(q(q^2+1))", z - h, 1 / (q * (q**2 + 1)))
    # ruled rule: one Hecke braiding on F (x) F
    p = s.symbols("p", positive=True)
    g = p - 1 / p
    M = s.Matrix([[p, 0, 0, 0], [0, 0, 1, 0], [0, 1, g, 0], [0, 0, 0, p]])
    assert s.simplify(M * M - g * M - s.eye(4)) == s.zeros(4)
    k3 = s.kronecker_product
    r1, r2 = k3(M, s.eye(2)), k3(s.eye(2), M)
    assert s.simplify(r1 * r2 * r1 - r2 * r1 * r2) == s.zeros(8)
    K = s.diag(p, 1 / p)
    exact("normalised quantum trace of c_F is p^3/(p^2+1)",
          (k3(K, K) * M).trace() / (p + 1 / p) ** 2, p**3 / (p**2 + 1))
    exact("uu entry = dd entry", M[0, 0], M[3, 3])
    print("  c_F is a Hecke braiding; uu = dd = p; {ud,du} block eigenvalues", s.Matrix(M[1:3, 1:3]).eigenvals())


def sec_nucleon() -> None:
    print("nucleon")
    E0 = ME / (Q0 * (Q0 - 1))
    Et = E0 / (1 - (1 - 1 / Q0) ** 2)
    tp, tn, tf = (tr(word(CORE + x + STAB)) for x in (P_OLD, N_OLD, ALL_S))
    check("tr proton word (old)", num(tp), "0.629328402", "5e-10")
    check("tr neutron word (old)", num(tn), "0.475133517", "5e-10")
    closed = (2*q**14 - 3*q**12 + 5*q**10 - 5*q**8 + 5*q**6 - 4*q**4 + 3*q**2 - 1) / (q**5 * (q**2 + 1) ** 2)
    exact("closed form of the common nucleon trace", tf, closed)
    ta = tr(word(CORE + N_AVG + STAB))
    row("nucleon", "tr proton word", num(tp), num(tf), num(tp))
    row("nucleon", "tr neutron word", num(tn), num(tf), num(ta))
    print("  average kept: tr neutron - tr proton =", s.factor(s.together(ta - tp)))
    a, b, c = (tr(word(CORE + x)) for x in (P_OLD, N_OLD, ALL_S))
    check("four-term proton trace (old)", num(a), "0.544", "5e-4")
    check("four-term neutron trace (old)", num(b), "0.415", "5e-4")
    row("nucleon", "four-term proton trace", num(a), num(c), num(a))
    row("nucleon", "four-term neutron trace", num(b), num(c), num(tr(word(CORE + N_AVG))))
    # neutron-qvalue-symbolic: single wrap
    sp, sn = word([(0, UU), (1, UD)]), word([(0, UD), (1, DD)])
    d = s.factor(tr(sn) - tr(sp))
    v = abs(num(d)) * Et
    check("single-wrap Q_beta(n), tower scale (old)", v, "0.4491", "5e-5")
    check("single-wrap Q_beta(n), order-zero scale (old)", abs(num(d)) * E0, "0.4447", "5e-5")
    sa = word([(0, UD), (1, UU)])
    exact("average kept: single-wrap difference is 0 in the trace", tr(sa) - tr(sp), 0)
    row("nucleon", "single-wrap Q_beta(n) [MeV]", v, 0)
    # fault a: the code that cites the page computes the coordinate sum instead
    cs = abs(num(coord_sum(sn) - coord_sum(sp))) * E0
    exact("fault a: code formula is the coordinate sum",
          -(coord_sum(sn) - coord_sum(sp)) / (q * (q - 1)), (q + 1) * (1 + 2*q - q**2) / (2*q**3))
    check("fault a: value computed by the code [MeV]", cs, "0.78365", "5e-6")
    row("nucleon", "fault a: coordinate sum computed by the code [MeV]", cs, 0, abs(num(coord_sum(sa) - coord_sum(sp))) * E0)
    # qbeta-counit family: fifteen crossings
    for nm, f, want in (("coordinate sum", coord_sum, "1.4285"), ("Markov trace", tr, "0.9294"),
                        ("augmentation", lambda x: tr(x, q), None)):
        D = num(f(word(CORE + N_OLD + TWIST)) - f(word(CORE + P_OLD + TWIST))) * E0
        if want:
            check(f"fifteen-crossing {nm} (old)", abs(D), want, "5e-5")
        Da = num(f(word(CORE + N_AVG + TWIST)) - f(word(CORE + P_OLD + TWIST))) * E0
        row("nucleon", f"fifteen-crossing difference, {nm} [MeV]", abs(D), 0, Da)
    # interface census
    Z, H = num(z), num(h)
    row("nucleon", "census tritium z(z-h)", Z * (Z - H), Z * Z)
    row("nucleon", "census helium-4 z^2(z-h)", Z * Z * (Z - H), Z**3)
    row("nucleon", "per-bond log asymmetry L_nn/L_pp - 1", mp.log(Z - H) / mp.log(Z) - 1, 0)
    exact("nn/pp weight ratio is q^4", z / (z - h), q**4)


def quarks_same(name: str, value) -> None:
    """Record a chain value with every quark pair sigma and the proton-neutron pair averaged."""
    print(f"    quarks sigma, pn averaged: {name}: {show(value, 7)}")
    OUT.setdefault("chain_quarks_sigma_pn_averaged", []).append({"quantity": name, "value": fmt(mp.mpf(value))})


def sec_chain() -> None:
    print("chain")
    import _path_bridge  # noqa: F401
    import pyhecke.atom as A
    alpha = ME * 8 * mp.catalan
    f = lambda c: -alpha * mp.log(abs(mp.mpmathify(A._eval_slot_volume_chain(c)["full"])))  # noqa: E731
    u0, u1 = A.nucleon_gen_chains(["u", "u", "u"])
    old = dict(p=f(A._PROTON_G0) + f(A._PROTON_G1), n=f(A._NEUTRON_G0) + f(A._NEUTRON_G1),
               pp=f([(1, 0)]), nn=f([(1, -A.h)]), pn=f([(1, A.D_PN)]))
    new = dict(p=f(u0) + f(u1), n=f(u0) + f(u1), pp=f([(1, 0)]), nn=f([(1, 0)]), pn=f([(1, 0)]))
    avg = dict(old, nn=old["pp"], n=f(A._NEUTRON_G0) + f(u1))  # u1 has the letter sigma at the like pair
    pnavg = dict(new, pn=old["pn"])  # quark pairs all sigma, the proton-neutron pair averaged
    B = lambda t, Z, N: (Z*t["p"] + N*t["n"] + max(0, Z-1)*t["pp"] + max(0, N-1)*t["nn"]  # noqa: E731
                         + (t["pn"] if Z and N else 0))
    rows = json.loads((ROOT / "computations/mass-table-comprehensive.witness.json").read_text())["data"]["rows"]
    have = {(r["Z"], r["N"]): r["B_sym_1d_MeV"] for r in rows if r.get("B_sym_1d_MeV")}
    dev = max(abs(B(old, *k) - mp.mpf(str(v))) for k, v in have.items())
    print("  largest deviation from the published B_sym_1d column:", show(dev, 3), "MeV over", len(have), "rows")
    check("B_sym_1d column reproduced, largest deviation [MeV]", dev, "0", "1e-3")
    for nm, k in (("2H", (1, 1)), ("3H", (1, 2)), ("3He", (2, 1)), ("4He", (2, 2))):
        row("chain", f"B_sym_1d {nm} [MeV]", B(old, *k), B(new, *k), B(avg, *k))
        quarks_same(f"B_sym_1d {nm} [MeV]", B(pnavg, *k))
    ame = json.loads((ROOT / "computations/data/ame2020.json").read_text())["entries"]
    ab = {(int(e["Z"]), int(e["N"])): e for e in ame}
    ok = lambda e: e and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None  # noqa: E731
    be = lambda e: mp.mpf(str(e["binding_energy_total_keV"])) / 1000  # noqa: E731
    g1 = next(p for p in sorted((ROOT / "computations").glob("**/*.witness.json")) if "gap1b" in p.name)
    M3 = mp.mpf(json.loads(g1.read_text())["data"]["part2a_fixed_radius_plaquette_summary"]["models"]
                ["M3a_kA_plaquette_pos"]["per_A"]["A=4"]["bind_exact_in_Eosc_MeV"])
    in_table = {(r["Z"], r["N"]) for r in rows}
    res = {}
    for nm, t in (("old", old), ("new", new), ("avg", avg), ("pnavg", pnavg)):
        b4 = 2 * B(t, 4, 4) - B(t, 6, 6)
        R = []
        for e in ame:
            Z, N = int(e["Z"]), int(e["N"])
            d = ab.get((Z - 2, N - 2))
            if Z < 2 or N < 2 or Z + N < 6 or not ok(e) or not ok(d) or not {(Z, N), (Z-2, N-2)} <= in_table:
                continue
            Q = be(d) + be(ab[(2, 2)]) - be(e)
            if Q > mp.mpf("0.5"):
                dB = B(t, Z - 2, N - 2) - B(t, Z, N)
                R.append((Z + N, Q, dB + M3, dB + b4))
        o = {"N": len(R), "chain deltaB_alpha [MeV]": b4 - be(ab[(2, 2)])}
        for lab, c, sel in (("chain only", 3, lambda A: True), ("mixed 57<=A<=150", 2, lambda A: 57 <= A <= 150),
                            ("mixed A>=151", 2, lambda A: A >= 151), ("mixed, all", 2, lambda A: True)):
            x = [r for r in R if sel(r[0])]
            rel = [100 * abs(r[c] - r[1]) / r[1] for r in x]
            o[f"Q_alpha {lab}: median Q [MeV]"] = st.median(r[c] for r in x)
            o[f"Q_alpha {lab}: median error [%]"] = st.median(rel)
            o[f"Q_alpha {lab}: mean error [%]"] = sum(rel) / len(rel)
            o[f"Q_alpha {lab}: exothermic count"] = sum(r[c] > 0 for r in x)
        res[nm] = o
    check("Q_alpha chain-only median error (published)", res["old"]["Q_alpha chain only: median error [%]"], "157.3", "0.05")
    check("Q_alpha mixed, all, median error (published)", res["old"]["Q_alpha mixed, all: median error [%]"], "320.3", "0.05")
    for k in res["old"]:
        row("chain", k, res["old"][k], res["new"][k], res["avg"][k])
        quarks_same(k, res["pnavg"][k])


def sec_beta() -> None:
    print("beta")
    import spectral_decomposition_qvalue_d as T
    nuc = (("3H", 1, 2), ("14C", 6, 8), ("60Co", 27, 33), ("90Sr", 38, 52), ("137Cs", 55, 82), ("210Bi", 83, 127))
    published = ("0.03675", "0.14379", "0.08553", "0.05482", "0.15314", "0.52314")
    Qb = lambda Z, N, ro: T.delta_ln_p(Z, N, T.Z_D, T.HA, ro)[0] / T.LN_Q * T.HBAR_Q * T.M_E / 3  # noqa: E731
    oldv = {(n, ro): Qb(Z, N, ro) for n, Z, N in nuc for ro in ("first_column_RETIRED", "second_row")}
    keep = T.crossing_coeffs
    T.crossing_coeffs = lambda a, b, c: (mp.mpf(1), mp.mpf(0))
    try:
        newv = {(n, ro): Qb(Z, N, ro) for n, Z, N in nuc for ro in ("first_column_RETIRED", "second_row")}
        T.crossing_coeffs = lambda a, b, c: keep("p", "p" if a == b else "n", c)
        avgv = {(n, ro): Qb(Z, N, ro) for n, Z, N in nuc for ro in ("first_column_RETIRED", "second_row")}
    finally:
        T.crossing_coeffs = keep
    for (n, _, _), w in zip(nuc, published):
        check(f"beta baseline {n}, retired readout (published)", oldv[(n, "first_column_RETIRED")], w, "5.1e-6")
    for ro in ("first_column_RETIRED", "second_row"):
        for n, _, _ in nuc:
            row("beta", f"{n} baseline, {ro} [MeV]", oldv[(n, ro)], newv[(n, ro)], avgv[(n, ro)])


# ── full-strand traces on the two-row path modules ─────────────────────────
def _paths(n):
    """Two-row standard tableaux of n boxes as height paths, grouped by end height."""
    out: dict = {}
    def go(p):
        if len(p) == n + 1:
            out.setdefault(p[-1], []).append(tuple(p))
            return
        go(p + [p[-1] + 1])
        if p[-1] > 0:
            go(p + [p[-1] - 1])
    go([0])
    return out


def _qi(k):
    return (Q0**k - Q0**(-k)) / (Q0 - 1 / Q0)


def trace_word(w, n) -> mp.mpf:
    """Normalised quantum trace on V^(x)n of a word of letters (g, d): sigma_g + d."""
    import numpy as np
    H = Q0 - 1 / Q0
    total = mp.mpf(0)
    for m, paths in _paths(n).items():
        idx = {p: i for i, p in enumerate(paths)}
        gens = {}
        for g in range(n - 1):
            pairs, diag = [], [None] * len(paths)
            for i, p in enumerate(paths):
                a, b, c = p[g], p[g + 1], p[g + 2]
                if a != c:
                    diag[i] = Q0
                elif a == 0:
                    diag[i] = -1 / Q0
                else:
                    sw = idx[p[:g + 1] + (2 * a - b,) + p[g + 2:]]
                    k = a + 1 if b > a else -(a + 1)
                    diag[i] = -Q0**(-k) / _qi(k) if k > 0 else Q0**(-k) / _qi(-k)
                    if b > a:
                        pairs.append((i, sw))
            gens[g] = (diag, pairs)
        X = np.array([[mp.mpf(int(i == j)) for j in range(len(paths))] for i in range(len(paths))], dtype=object)
        for g, d in reversed(w):
            diag, pairs = gens[g]
            Y = np.array([(diag[i] + d) * X[i] for i in range(len(paths))], dtype=object)
            for i, j in pairs:
                # det of the 2x2 block is -1, trace is H: off-diagonal product is d1*d2 + 1
                off = mp.sqrt(diag[i] * diag[j] + 1)
                Y[i] = Y[i] + off * X[j]
                Y[j] = Y[j] + off * X[i]
            X = Y
        total += _qi(m + 1) * sum(X[i, i] for i in range(len(paths)))
    return total / (Q0 + 1 / Q0) ** n


def sec_typed() -> None:
    print("typed (light_nuclei_t3_rows, nucleon_cell = typed_uud_udd)")
    H = Q0 - 1 / Q0
    V3 = lambda k: [(k, 0), (k + 1, -H)] * 3  # noqa: E731
    cell = {"p": lambda k: V3(k) + [(k, 0), (k, -H/2), (k+1, -H/2), (k, 0), (k, 0)],
            "n": lambda k: V3(k) + [(k, -H/2), (k, -H/2), (k+1, -H), (k, 0), (k, 0)],
            "m": lambda k: V3(k) + [(k, -H/2), (k, -H/2), (k+1, 0), (k, 0), (k, 0)],
            "s": lambda k: V3(k) + [(k, 0), (k, 0), (k+1, 0), (k, 0), (k, 0)]}

    def bond(i, j, over):
        gs, a, b = range(3*i + 2, 3*j - 1), mp.mpf(0), -H
        up, dn = (a, b) if over else (b, a)
        return [(g, up) for g in gs] + V3(3*j - 1) + [(g, dn) for g in reversed(gs)]

    def atom(order, bonds, over):
        after, jm = [[] for _ in order], 0
        for i, j in bonds:
            jm = max(jm, j)
            after[jm] += bond(i, j, over)
        return [x for k, ch in enumerate(order) for x in cell[ch](3*k) + after[k]]

    wit = json.loads((ROOT / "computations/gg-hadron-datum-table.witness.json").read_text())["data"]["light_nuclei_t3_rows"]
    K3 = [(0, 1), (1, 2), (0, 2)]
    for nuc, order, bonds, var in (("2H", "pn", [(0, 1)], "-"), ("3H", "pnn", K3, "over"), ("3H", "pnn", K3, "under"),
                                   ("3He", "ppn", K3, "over"), ("3He", "ppn", K3, "under")):
        pub = next(r for r in wit if r["nuclide"] == nuc and r["nucleon_cell"] == "typed_uud_udd"
                   and r["transport_variant"] == var and r["n_bonds"] == len(bonds))
        ratio = lambda o: trace_word(atom(o, bonds, var != "under"), 3*len(o)) / trace_word(atom(o, [], True), 3*len(o))  # noqa: E731
        ro, rn = ratio(order), ratio("s" * len(order))
        ra = ratio(order.replace("n", "m"))
        check(f"typed ratio {nuc} {var} (published)", ro, pub["ratio"], "1e-50")
        row("typed", f"{nuc} bound/free trace ratio, {var}", ro, rn, ra)


SECTIONS = {"algebra": sec_algebra, "nucleon": sec_nucleon, "chain": sec_chain, "beta": sec_beta, "typed": sec_typed}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--section", choices=SECTIONS)
    a = ap.parse_args()
    for n, f in SECTIONS.items():
        if a.section in (None, n):
            f()
    print(f"{len(CHECKS)} checks passed")
    if a.section is None:
        w = WitnessBuilder("flavour-rule-recompute-audit", engine="mpmath")
        w.set_description("Published numbers that read down-down as the inverse crossing, reproduced with the old "
                          "letters and recomputed with the ruled flavour label.")
        w.set_audit_only("docs/audits/2027-01-01-flavour-rule-audit.md")
        w.add_parameter("q0", fmt(Q0))
        for k, v in OUT.items():
            w.add_data(k, v)
        for n, got, want, tol in CHECKS:
            w.add_assertion(n, got, want, tol)
        w.add_caveat("Sizes under the ruled reading use p = q on F; that proton = neutron does not.")
        w.save()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
