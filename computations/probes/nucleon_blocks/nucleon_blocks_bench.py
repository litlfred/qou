#!/usr/bin/env python3
"""nucleon_blocks_bench.py — self-test, exact cache and speedup of nucleon_blocks.py against the full-lambda route.

Usage: nucleon_blocks_bench.py [AMAX=5] [--no-full-charpoly-A5]

1. Self-test (exact, Q(q)): braid + quadratic relations of the rational seminormal generators; every local
   skew-module intertwiner; Hecke multiplicity = U_q spin-coupling count for every (lambda, mu), A <= 5; dimension sum.
2. Corpus agreement (q0): the prefix x = prod_a V(0)^3 built from blocks equals the GT sparse word; diag(x K) equals
   the corpus orthogonal kct.sparse_word diag for bond words at A = 2, 3; tr(x K) = sum_mu tr(X_mu K_mu,mu).
3. Exact char polys: per two-row lambda, prod_mu charpoly(X_mu)^m(lambda;mu) equals the directly computed exact
   charpoly of rho_lambda(x) (A = 2, all lambda; A = 3 on the smallest lambdas).
4. Speedup at A = 3, 4, 5 (q0, 40 dps): (a) building the nucleon prefix x on every lambda — corpus kct.sparse_word
   (the current route, PR #11467) vs Kronecker of cached local blocks; (b) all invariants (charpoly) of x on every
   lambda — full matrix (mpmath Hessenberg) vs the duality block formula.
Writes nucleon-blocks.witness.json and nucleon-block-cache.json (exact cached matrices). Nothing fitted; AME not read.
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.precision import f64_repr_strings, set_compute_dps  # noqa: E402
set_compute_dps()

HERE = Path(__file__).resolve().parent
PROBES = HERE.parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(PROBES / "binding_ceiling_q0"))
sys.path.insert(0, str(PROBES))
AMAX = int(sys.argv[1]) if len(sys.argv) > 1 and sys.argv[1].isdigit() else 5
_argv = sys.argv
sys.argv = [sys.argv[0], "1", "2"]
import binding_ceiling_q0_probe as b  # noqa: E402  (corpus helpers; A read from argv, unused here)
sys.argv = _argv
import mpmath as mp  # noqa: E402
import nucleon_blocks as nb  # noqa: E402

E = nb.field("exact")
FULL_DIM_CAP = 700      # full mpmath charpoly is O(d^3); at A = 5 the lambdas of dim 910..2002 are not run
F = nb.field("q0")
CHECKS = []


def check(name, ok, detail=""):
    CHECKS.append({"name": name, "pass": bool(ok), "detail": detail})
    print(f"[{'PASS' if ok else 'FAIL'}] {name} {detail}", flush=True)


def per_nucleon(Fx, A):
    return [nb.letters(Fx, b.V(0) * 3)] * A


def prefix_word(A):
    return [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]


# ------------------------------------------------------------------------------------------ 1. self-test
def selftest():
    mm = lambda X, Y: nb.mat_mul(E, X, Y)  # noqa: E731
    ok = True
    for lam in [(3, 2), (4, 2), (3, 3), (5, 1)]:
        rows = nb.gt_basis(lam)
        n = sum(lam)
        S = [nb.local_generator(E, rows, g) for g in range(n - 1)]
        d = len(rows)
        z = lambda M: all(E.is_zero(v) for r in M for v in r)  # noqa: E731
        for g in range(n - 2):
            l, r = mm(mm(S[g], S[g + 1]), S[g]), mm(mm(S[g + 1], S[g]), S[g + 1])
            ok &= z([[l[i][j] - r[i][j] for j in range(d)] for i in range(d)])
        for g in range(n - 1):
            X = [[S[g][i][j] - (E.q if i == j else E.zero) for j in range(d)] for i in range(d)]
            Y = [[S[g][i][j] + (1 / E.q if i == j else E.zero) for j in range(d)] for i in range(d)]
            ok &= z(mm(X, Y))
    check("S1_rational_seminormal_braid_and_quadratic_exact", ok, "lambda in (3,2),(4,2),(3,3),(5,1)")
    mods = nb.all_local_modules(E, 5)          # each constructor asserts P^-1 L_g P = (+)_t rho_t(sigma_g) exactly
    ok = all(sum(2 if t == "p21" else 1 for t in m.types) == len(m.rows) and m.types for m in mods)
    check("S2_local_intertwiners_exact", ok, f"{len(mods)} skew modules, each p3 and/or p21 (multiplicity free), no p111")
    ok, rows = True, []
    for A in range(1, 6):
        for lam in nb.two_row(3 * A):
            j = nb.Fraction(lam[0] - lam[1], 2)
            tot = 0
            for mu in nb.nucleon_type_tuples(A):
                m_u, m_h = nb.spin_paths(mu, j), nb.hecke_multiplicity(lam, mu)
                ok &= m_u == m_h
                tot += m_u * 2 ** mu.count("p21")
            ok &= tot == len(nb.gt_basis(lam))
    check("S3_duality_multiplicity_Uq_equals_Hecke_and_dims_sum", ok, "A = 1..5, every lambda and mu")


# ------------------------------------------------------------------------------------------ 2. corpus agreement
def corpus_agreement():
    worst_prefix, worst_diag, worst_tr = mp.mpf(0), mp.mpf(0), mp.mpf(0)
    for A, bonds in ((2, [(1,), (2,), (1, 2, 1), (2, 1, 3)]), (3, [(2, 5), (1, 4, 2), (2, 5, 3)])):
        N = 3 * A
        x = prefix_word(A)
        pw = per_nucleon(F, A)
        for lam in nb.two_row(N):
            blk, Pc = nb.prefix_columns_from_blocks(F, lam, A, pw)
            Pg = nb.sparse_word_gt(F, lam, nb.letters(F, x))
            worst_prefix = max(worst_prefix, max((abs(Pc[j].get(i, 0) - v) for j in range(len(Pg))
                                                  for i, v in Pg[j].items()), default=0))
            P = b.base.kct.sparse_word(b.corpus_letters(x), list(lam))
            trows = b.base.tableau_rows(lam)
            inv = nb.nucleus_invariants(F, pw, [lam], want_matrix=True)[lam]
            for bw in bonds:
                K = [lt for s in bw for lt in b.V(s)]
                Kc = nb.sparse_word_gt(F, lam, nb.letters(F, K))
                Ko = b.base.kct.sparse_word(b.corpus_letters(K), list(lam))
                mine = {blk.rows[T]: mp.fsum(Pc[j].get(T, 0) * v for j, v in Kc[T].items()) for T in range(len(Pc))}
                corp = {tuple(trows[T]): mp.fsum(P[j].get(T, 0) * v for j, v in Ko[T].items()) for T in range(len(P))}
                worst_diag = max(worst_diag, max(abs(mine[r] - corp[r]) for r in corp))
                dblk = nb.bond_diagonal_blocks(F, blk, Kc)
                trb = mp.mpf(0)
                for rec in inv:
                    X, B, d = rec["matrix"], dblk[rec["mu"]], rec["block_dim"]
                    for g in range(rec["multiplicity"]):
                        trb += mp.fsum(X[i][k] * B[g * d + k][g * d + i] for i in range(d) for k in range(d))
                worst_tr = max(worst_tr, abs(trb - mp.fsum(corp.values())))
    tol = mp.mpf("1e-30")
    check("C1_prefix_from_blocks_equals_gt_word", worst_prefix < tol, mp.nstr(worst_prefix, 3))
    check("C2_diag_xK_equals_corpus_orthogonal", worst_diag < tol, mp.nstr(worst_diag, 3) + " (A = 2, 3; 7 bond words)")
    check("C3_trace_xK_equals_sum_of_diagonal_nucleon_blocks", worst_tr < tol, mp.nstr(worst_tr, 3))


# ------------------------------------------------------------------------------------------ 3. exact char polys
def exact_charpolys():
    ok, done = True, []
    for A, lams in ((1, None), (2, None), (3, [(9, 0), (8, 1)])):
        pw = per_nucleon(E, A)
        blocks = nb.nucleus_invariants(E, pw, lams)
        for lam, bl in blocks.items():
            prod = nb.lambda_charpoly_from_blocks(E, bl)
            cols = nb.sparse_word_gt(E, lam, nb.letters(E, prefix_word(A)))
            d = len(cols)
            M = [[cols[j].get(i, E.zero) for j in range(d)] for i in range(d)]
            direct = E.charpoly(M)
            same = len(prod) == len(direct) and all(E.is_zero(a - c) for a, c in zip(prod, direct))
            ok &= same
            done.append(f"A{A}{lam}:{d}")
    check("X1_exact_charpoly_product_formula_equals_direct", ok, ", ".join(done))
    # sibling cross-check (flavour-C1 thread, Lean PR #11622 trace_VA_pow): chi_(2,1)(V^k) = C_k(t), t = -1 - h^2,
    # C_0 = 2, C_1 = t, C_{k+2} = t C_{k+1} - C_k; chi_(3)(V^k) = 1
    h = E.q - 1 / E.q
    t = -1 - h * h
    C = [E.num(2), t]
    for k in range(2, 9):
        C.append(t * C[-1] - C[-2])
    ok2 = True
    for k in range(9):
        w = nb.letters(E, b.V(0) * k)
        ok2 &= E.is_zero(nb.invariants(E, nb.word_matrix(E, nb.nucleon_irrep_rows("p21"), w))["trace"] - C[k]) if k else True
        ok2 &= E.is_zero(nb.invariants(E, nb.word_matrix(E, nb.nucleon_irrep_rows("p3"), w))["trace"] - 1) if k else True
    check("X2_p21_trace_of_V^k_is_Chebyshev_C_k(-1-h^2)_exact", ok2, "k = 1..8; agrees with Lean PR #11622")


def exact_cache(Amax):
    """Exact Q(q) data cached for compute: nucleon irreps of the generators and of the gamma-gamma nucleon word,
    their charpolys, every local skew module (rows, generators, intertwiner P, P^-1), and the multiplicity table."""
    show = E.show
    M2s = lambda M: [[show(v) for v in r] for r in M]  # noqa: E731
    xw = nb.letters(E, b.V(0) * 3)
    irreps = {}
    for t in nb.NUCLEON_TYPES:
        X = nb.word_matrix(E, nb.nucleon_irrep_rows(t), xw)
        inv = nb.invariants(E, X)
        irreps[t] = {"rows": nb.nucleon_irrep_rows(t), "sigma0": M2s(nb.nucleon_irrep(E, t, 0)),
                     "sigma1": M2s(nb.nucleon_irrep(E, t, 1)), "gg_word_V0^3": M2s(X),
                     "gg_charpoly": [show(c) for c in inv["charpoly"]], "gg_trace": show(inv["trace"]),
                     "gg_det": show(inv["det"])}
    mods = {}
    for m in nb.all_local_modules(E, Amax):
        mods[f"{m.start}->{m.end}"] = {"rows": m.rows, "types": m.types, "sigma0": M2s(m.L[0]), "sigma1": M2s(m.L[1]),
                             "P": M2s(m.P), "Pinv": M2s(m.Pinv)}
    mult = {}
    for A in range(1, Amax + 1):
        for lam in nb.two_row(3 * A):
            j = nb.Fraction(lam[0] - lam[1], 2)
            mult[f"A{A}:{lam}"] = {"".join(mu): nb.spin_paths(mu, j) for mu in nb.nucleon_type_tuples(A)
                                   if nb.spin_paths(mu, j)}
    return {"field": "Q(q), rational Young seminormal (GT) form", "nucleon_irreps": irreps,
            "local_skew_modules": mods, "multiplicities": mult}


# ------------------------------------------------------------------------------------------ 4. speedup
def bench(A, full_charpoly=True):
    N = 3 * A
    x = prefix_word(A)
    xs = b.corpus_letters(x)
    pw = per_nucleon(F, A)
    row = {"A": A, "N": N, "lambda_dims": {str(l): len(nb.gt_basis(l)) for l in nb.two_row(N)}}
    # (a) prefix build, current corpus route (dense seminormal setup + sparse word)
    b.base.kct.mjw._COLS.clear()
    b.base.kct.cf._SIG.clear()
    t0 = time.perf_counter()
    full = {lam: b.base.kct.sparse_word(xs, list(lam)) for lam in nb.two_row(N)}
    row["prefix_full_s"] = time.perf_counter() - t0
    nb.local_module.cache_clear()
    nb._LGC.clear()
    t0 = time.perf_counter()
    blocks = {lam: nb.prefix_columns_from_blocks(F, lam, A, pw)[1] for lam in nb.two_row(N)}
    row["prefix_blocks_s"] = time.perf_counter() - t0
    row["prefix_speedup"] = row["prefix_full_s"] / row["prefix_blocks_s"]
    # diag/trace agreement of the two prefixes (orthogonal vs rational GT: same diagonal)
    worst = mp.mpf(0)
    for lam in nb.two_row(N):
        trows = b.base.tableau_rows(lam)
        dfull = {tuple(trows[T]): full[lam][T].get(T, 0) for T in range(len(trows))}
        rows = nb.gt_basis(lam)
        dbl = {rows[T]: blocks[lam][T].get(T, 0) for T in range(len(rows))}
        worst = max(worst, max(abs(dfull[r] - dbl[r]) for r in dfull))
    row["prefix_diag_max_diff"] = mp.nstr(worst, 3)
    del full
    # (b) all invariants of x per lambda
    t0 = time.perf_counter()
    inv = nb.nucleus_invariants(F, pw)
    cps = {lam: nb.lambda_charpoly_from_blocks(F, bl) for lam, bl in inv.items()}
    row["invariants_blocks_s"] = time.perf_counter() - t0
    t0 = time.perf_counter()
    inv_e = nb.nucleus_invariants(E, per_nucleon(E, A))
    row["invariants_blocks_exact_s"] = time.perf_counter() - t0
    row["blocks_per_lambda"] = {str(l): [{"mu": "".join(r["mu"]), "m": r["multiplicity"], "dim": r["block_dim"]}
                                         for r in bl] for l, bl in inv.items()}
    if full_charpoly:
        t0 = time.perf_counter()
        worst = mp.mpf(0)
        per, skipped = {}, []
        blk_time = {}
        for lam in nb.two_row(N):                    # block-route time per lambda, for a like-for-like ratio
            t1 = time.perf_counter()
            nb.lambda_charpoly_from_blocks(F, nb.nucleus_invariants(F, pw, [lam])[lam])
            blk_time[lam] = time.perf_counter() - t1
        for lam in nb.two_row(N):
            cols = blocks[lam]
            d = len(cols)
            if d > FULL_DIM_CAP:
                skipped.append(str(lam))
                continue
            t1 = time.perf_counter()
            M = [[cols[j].get(i, F.zero) for j in range(d)] for i in range(d)]
            cp = nb.hessenberg_charpoly(M, F.zero, F.one)
            per[str(lam)] = {"dim": d, "full_s": round(time.perf_counter() - t1, 3),
                             "blocks_s": round(blk_time[lam], 4)}
            worst = max(worst, max(abs(a - c) / max(1, abs(c)) for a, c in zip(cp, cps[lam])))
            print(f"    full charpoly {lam} dim {d}: {per[str(lam)]}", flush=True)
        done = [l for l in nb.two_row(N) if str(l) in per]
        row["invariants_full_per_lambda"] = per
        row["invariants_full_skipped_dim_over_cap"] = skipped
        row["invariants_full_mpmath_s"] = sum(per[str(l)]["full_s"] for l in done)
        row["invariants_blocks_same_lambdas_s"] = sum(blk_time[l] for l in done)
        row["invariants_full_vs_blocks_max_rel_diff"] = mp.nstr(worst, 3)
        row["invariants_speedup_vs_mpmath"] = row["invariants_full_mpmath_s"] / row["invariants_blocks_same_lambdas_s"]
    print(json.dumps({k: (v if not isinstance(v, float) else round(v, 4)) for k, v in row.items()
                      if k not in ("blocks_per_lambda",)}, default=_mpf_json_default), flush=True)
    return row, inv_e


def main():
    selftest()
    corpus_agreement()
    exact_charpolys()
    rows, exact_blocks = [], {}
    for A in range(3, AMAX + 1):
        r, inv_e = bench(A)
        rows.append(r)
        exact_blocks[f"A{A}"] = {str(l): [{"mu": "".join(x["mu"]), "multiplicity": x["multiplicity"],
                                          "charpoly": [E.show(c) for c in x["charpoly"]]} for x in bl]
                                 for l, bl in inv_e.items()}
    cache = exact_cache(AMAX)
    cache["gg_prefix_block_charpolys"] = exact_blocks
    (HERE / "nucleon-block-cache.json").write_text(json.dumps(cache, indent=1, default=_mpf_json_default) + "\n", encoding="utf-8")
    wit = {"schema": "qou-probe-witness", "probe": "nucleon_blocks_bench.py", "bean": "qou-brng",
           "q0Anchor": "proton", "dps": mp.mp.dps, "checks": CHECKS, "bench": rows,
           "notes": ["Timings are single-process wall clock on the run machine; rational GT form is a diagonal "
                     "conjugate of the corpus orthogonal form (same diagonals, traces, charpolys).",
                     "p111 never occurs on a two-row lambda (no vertical 3-strip).", "Nothing fitted; AME not read."]}
    (HERE / "nucleon-blocks.witness.json").write_text(json.dumps(f64_repr_strings(wit), indent=1, default=str) + "\n", encoding="utf-8")
    return 0 if all(c["pass"] for c in CHECKS) else 1


if __name__ == "__main__":
    sys.exit(main())
