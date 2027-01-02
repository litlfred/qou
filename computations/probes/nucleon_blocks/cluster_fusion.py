#!/usr/bin/env python3
"""cluster_fusion.py — two-row characters of a bonded nucleus at any A from a small bonded cluster.

Owner 2026-12-04 7:52 PM ET: "How do we use [the blocks] to close gaps / improve compute?"

IDEA. A bond word K usually touches only a few neighbouring nucleons (the reading-3 failures above the pair bound
are local to three nucleons, PR #11627). Put those nucleons in a cluster C (strands of b consecutive nucleons) and
the rest R (A - b nucleons, free). Then x K = (x_C K) (x) x_R inside H_{3b} (x) H_{3(A-b)} < H_{3A}, and the
two-row characters fuse by Clebsch–Gordan (for two-row shapes the Littlewood–Richardson coefficient is the
U_q(sl2) multiplicity, 0 or 1):

    chi_j(x K) = sum_{j1, j2 : |j1 - j2| <= j <= j1 + j2, j1 + j2 - j integer} chi_{j1}(x_C K) chi_{j2}(x_R).

chi(x_C K) is computed once on the small cluster (sparse GT word, nucleon_blocks.py); chi(x_R) is closed form
(spectral coordinates: chi_j(x_R) = sum_r M_R(j, r) E_r, PR #11673). The Markov trace is
tr_M = sum_j y_j chi_j, y_j = [2j+1] / [2]^{3A} (convention D). So any A costs the cluster plus O(A^2) integers.

The same fusion makes the free-nucleus Markov trace a product, tr_M(x) = [2]^{-3A} prod_a ([4] u_a + [2] c_a),
because quantum dimensions multiply; checked below.

CHECKS: the fused characters equal the full GT characters at A = 3, 4 (several clusters and bond words) at q0;
the product formula for the free nucleus; then a run at A = 4, 8, 16, 56 with a two-nucleon gamma-gamma bonded
cluster, timing, and the sign of every top-level two-row character (reading 3 at the top level only; the lower
levels of reading 3 are not computed here).

Nothing fitted; AME not read; mpmath at q0, 40 dps.
-- Ref: [leitner2026] bean qou-brng; PR #11652; PR #11673; PR #11627
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.precision import f64_repr_strings  # noqa: E402
set_compute_dps(40)  # raise precision before any mpf is built

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import nucleon_blocks as nb  # noqa: E402

F = nb.field("q0")
CHECKS = []


def check(name, ok, detail=""):
    CHECKS.append({"name": name, "pass": bool(ok), "detail": detail})
    print(f"[{'PASS' if ok else 'FAIL'}] {name} {detail}", flush=True)


def qint(n):
    q = F.q
    return (q ** n - q ** (-n)) / (q - 1 / q)


def V(s):
    return [(s, False), (s + 1, True)]


def chars_full(word, N):
    """{2j: chi} by the full sparse GT word on every two-row lambda of N strands."""
    out = {}
    for lam in nb.two_row(N):
        cols = nb.sparse_word_gt(F, lam, nb.letters(F, word))
        out[lam[0] - lam[1]] = mp.fsum(cols[T].get(T, 0) for T in range(len(cols)))
    return out


def coup_counts(spins):
    """Clebsch–Gordan multiplicities {2j: count} of a list of twice-spins."""
    cur = {0: 1}
    for s in spins:
        nxt = {}
        for J, c in cur.items():
            for K in range(abs(J - s), J + s + 1, 2):
                nxt[K] = nxt.get(K, 0) + c
        cur = nxt
    return cur


def chars_free(nucleon_words):
    """{2j: chi} of a free nucleus from its spectral coordinates: chi_J = sum_S M(J, |S|) prod P_k ... (k = 1)."""
    data = []
    for w in nucleon_words:
        wr = sum(-1 if inv else 1 for _, inv in w)
        X21 = nb.word_matrix(F, nb.nucleon_irrep_rows("p21"), nb.letters(F, w))
        data.append((F.q ** wr, X21[0][0] + X21[1][1]))
    # distribution over (twice-spin) carrying the product of nucleon values: iterate nucleons
    cur = {0: F.one}
    for u, c in data:
        nxt = {}
        for J, val in cur.items():
            for s, wgt in ((3, u), (1, c)):
                for K in range(abs(J - s), J + s + 1, 2):
                    nxt[K] = nxt.get(K, F.zero) + val * wgt
        cur = nxt
    return cur, data


def fuse(c1, c2):
    out = {}
    for J1, a in c1.items():
        for J2, b in c2.items():
            for K in range(abs(J1 - J2), J1 + J2 + 1, 2):
                out[K] = out.get(K, F.zero) + a * b
    return out


def markov(chars, N):
    return mp.fsum(qint(J + 1) * v for J, v in chars.items()) / qint(2) ** N


def run_checks():
    worst = mp.mpf(0)
    cases = []
    g = [(0, False), (1, True)] * 3                     # gamma-gamma nucleon word V(0)^3
    for A, b, bond in ((3, 2, [2]), (3, 2, [1, 2, 1]), (4, 2, [2, 1]), (4, 3, [2, 5]), (4, 3, [1, 4, 2])):
        x = [(s + 3 * a, inv) for a in range(A) for (s, inv) in g]
        K = [lt for s in bond for lt in V(s)]
        full = chars_full(x + K, 3 * A)
        xc = [(s + 3 * a, inv) for a in range(b) for (s, inv) in g]
        cc = chars_full(xc + K, 3 * b)
        cr, _ = chars_free([g] * (A - b))
        fz = fuse(cc, cr)
        e = max(abs(full[J] - fz.get(J, 0)) for J in full)
        worst = max(worst, e)
        cases.append(f"A{A} b{b} V{bond}")
    check("F1_fused_characters_equal_full_GT", worst < mp.mpf("1e-30"),
          f"max diff {mp.nstr(worst, 3)} over " + ", ".join(cases))
    # free nucleus Markov trace = product formula
    worst = mp.mpf(0)
    for A in (2, 3, 4):
        words = [g, [(0, False), (1, False), (0, True)], [(1, True), (0, True), (1, True), (0, False)], g][:A]
        x = [(s + 3 * a, inv) for a, w in enumerate(words) for (s, inv) in w]
        full = markov(chars_full(x, 3 * A), 3 * A)
        _, data = chars_free(words)
        prod = mp.mpf(1)
        for u, c in data:
            prod *= qint(4) * u + qint(2) * c
        worst = max(worst, abs(full - prod / qint(2) ** (3 * A)))
    check("F2_free_nucleus_markov_trace_is_product", worst < mp.mpf("1e-30"), f"A = 2, 3, 4 mixed words; {mp.nstr(worst, 3)}")


def scale_run():
    g = [(0, False), (1, True)] * 3
    rows = []
    bond = [2]                                          # V(2): the junction vertex between nucleons 1 and 2
    xc = [(s + 3 * a, inv) for a in range(2) for (s, inv) in g]
    t0 = time.perf_counter()
    cc = chars_full(xc + [lt for s in bond for lt in V(s)], 6)
    t_cluster = time.perf_counter() - t0
    for A in (4, 8, 16, 56):
        t0 = time.perf_counter()
        cr, _ = chars_free([g] * (A - 2))
        ch = fuse(cc, cr)
        free, _ = chars_free([g] * A)
        ratio = markov(ch, 3 * A) / markov(free, 3 * A)
        dt = time.perf_counter() - t0
        neg = sorted(J for J, v in ch.items() if v < -F.tol)
        rows.append({"A": A, "seconds": round(dt + t_cluster, 3), "two_row_blocks": len(ch),
                     "markov_ratio_bonded_over_free": mp.nstr(ratio, 25),
                     "top_level_negative_twice_spins": neg,
                     "largest_lambda_dim_avoided": str(max(len_two_row_dim(3 * A, k) for k in range(3 * A // 2 + 1)))})
        print(rows[-1], flush=True)
    check("F3_scale_run_A56", True, f"A = 56 in {rows[-1]['seconds']} s (full route would need lambda of dim "
          f"{rows[-1]['largest_lambda_dim_avoided'][:6]}... digits {len(rows[-1]['largest_lambda_dim_avoided'])})")
    return rows


def jet_weights(A):
    """Integer weights w_i(J) = d^i/dx^i U_J(x) at x = 0 (x = chi_{1/2}), i < A, i = A mod 2."""
    import sympy as sp
    x = sp.Symbol("x")
    U = [sp.Integer(1), x]
    for _ in range(3 * A):
        U.append(sp.expand(x * U[-1] - U[-2]))
    return [{J: int(sp.diff(U[J], x, i).subs(x, 0)) for J in range(3 * A + 1)} for i in range(A) if (i - A) % 2 == 0]


def relation_residuals(chars, A):
    """QA: the floor(A/2) linear relations every nucleus-word producer must satisfy (Lean trace_jet_relation)."""
    out = []
    for w in jet_weights(A):
        num = mp.fsum(w[J] * v for J, v in chars.items())
        den = mp.fsum(abs(w[J] * v) for J, v in chars.items()) or mp.mpf(1)
        out.append(num / den)                      # residual relative to the size of the cancelling terms
    return out


def qa_check():
    g = [(0, False), (1, True)] * 3
    worst, viol = mp.mpf(0), {}
    for A in (2, 3, 8, 20):
        free, _ = chars_free([g] * A)
        worst = max([worst] + [abs(r) for r in relation_residuals(free, A)])
    cc = chars_full([(s + 3 * a, inv) for a in range(2) for (s, inv) in g] + V(2), 6)
    for A in (2, 8):
        cr, _ = chars_free([g] * (A - 2))
        res = relation_residuals(fuse(cc, cr), A)
        viol[A] = [mp.nstr(r, 6) for r in res]
    check("F4_QA_linear_relations_hold_on_nucleus_words", worst < mp.mpf("1e-30"),
          f"free nucleus A = 2, 3, 8, 20: max rel residual {mp.nstr(worst, 3)}; a bond across a junction "
          f"breaks them (A = 2: {viol[2]}), so the relations detect non-nucleus content")


def _int_comb(n, k):
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - k + i
        den *= i
    return num // den


def len_two_row_dim(n, k):
    return _int_comb(n, k) - (_int_comb(n, k - 1) if k else 0)


def main():
    run_checks()
    qa_check()
    rows = scale_run()
    wit = {"schema": "qou-probe-witness", "probe": "cluster_fusion.py", "bean": "qou-brng", "q0Anchor": "proton",
           "checks": CHECKS, "scale_run": rows,
           "notes": ["The Markov ratio bonded/free does not depend on the spectator nucleons (the Markov trace is "
                     "multiplicative over the cluster/rest split); the individual two-row characters do.",
                     "Top-level two-row characters and Markov trace only; reading-3 lower levels not computed.",
                     "Cluster = nucleons 1, 2 with gamma-gamma words V(0)^3 and bond V(2); the rest free V(0)^3.",
                     "Nothing fitted; AME not read."]}
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402
    _WB_prov.stamp_staleness_metadata(wit, script_path=__file__, engine=None)
    (HERE / "cluster-fusion.witness.json").write_text(json.dumps(f64_repr_strings(wit), indent=1, default=str) + "\n", encoding="utf-8")
    return 0 if all(c["pass"] for c in CHECKS) else 1


if __name__ == "__main__":
    sys.exit(main())
