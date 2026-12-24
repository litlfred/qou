#!/usr/bin/env python3
"""χ_λ of the A = 4 atom word, exactly (ℚ[q^{±1/2}]) and as certified Arb balls (bean qou-fmoi).

Preregistration: PREREGISTRATION.md in this directory (committed before this file).

W = atom_braid_word_3A(2, 2) is 47 letters σ_g + d_k·1 with d_k ∈ {0, −h, −h/2, −h(1/2 − δ/4)}.
Every d_k is a Laurent polynomial in q over ℚ, so χ_λ(W) is one too. Two routes:

  E  exact: W = Σ over 2^9 signed braid words β_b with weights w_b ∈ ℚ[q^±]; the integer
     Laurent χ_λ(T_β) per word comes from the Rust Geck–Pfeiffer kernel
     `pyhecke_native.chi_lambdas_via_gp`; the sum is done in `Fraction`. No float anywhere.
  C  certified: q = q0_ball(prec) (the proton pin as a certified ball); every Hoefsmit entry and
     every letter is computed in Arb from it; the product is propagated column by column.
     No input enters with radius zero, so the output radius is a proof.

Writes chi-a4-certified.witness.json beside this file. Audit only: changes no producer.
"""
from __future__ import annotations

import sys
import time
from fractions import Fraction
from itertools import product
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in (ROOT / "computations", ROOT / "computations" / "probes",
          ROOT / "tools" / "pyhecke" / "python", ROOT / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))

import mpmath as mp  # noqa: E402
from flint import arb, arb_mat, ctx, fmpq  # noqa: E402

import _path_bridge  # noqa: E402, F401
import mass_at_3A_proper as m3  # noqa: E402
import pyhecke_native as ph  # noqa: E402
from _li_2_q_util import flavor_split_leading  # noqa: E402
from hecke_characters import standard_young_tableaux  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.exact import q0_ball  # noqa: E402
from syt_prefix_cache import BlockCache, build_seminormal_matrices_cached  # noqa: E402

PREC = 400                       # Arb working precision, bits
N_STRANDS = 12
# The ten λ ⊢ 12 of e_4[h_3] (su4_1111_markov_trace_probe.schur_multiplicities(4)), all m_λ = 1.
SHAPES = [(6, 6), (9, 1, 1, 1), (3, 3, 3, 3), (8, 3, 1), (7, 4, 1), (5, 5, 1, 1),
          (6, 3, 3), (7, 3, 1, 1), (6, 4, 2), (5, 3, 3, 1)]
# This probe's short names for the canonical ctypes. KINDS is DERIVED from
# CTYPES (bean qou-odkf), so a ctype added upstream raises a KeyError here
# instead of being silently unrepresentable.
from canonical_braid_crossings import CTYPES, d_for_ctype  # noqa: E402

KIND_OF_CTYPE = {"sigma": "sigma", "sigma_inv": "sigma_inv",
                 "averaged": "avg", "averaged_weighted": "avg_delta"}
KINDS = tuple(KIND_OF_CTYPE[ct] for ct in CTYPES)


# ── the word as templates ───────────────────────────────────────────────
def word_templates() -> list[tuple[str, int]]:
    """Read the production word as (kind, g). Identified at two q values; must agree."""
    out = None
    for q_str in (None, "1.41421356237309504880168872420969807856967187537694807317667973799"):
        with mp.workdps(85):
            q = q_at(85) if q_str is None else mp.mpf(q_str)
            h = q - 1 / q
            dl = flavor_split_leading(q)
            ref = {KIND_OF_CTYPE[ct]: d_for_ctype(ct, h, delta=dl) for ct in CTYPES}
            word = m3.atom_braid_word_3A(2, 2, q=q)
            kinds = []
            for c, d, g in word:
                hit = [k for k, v in ref.items() if abs(mp.mpf(d) - v) < mp.mpf(10) ** -70]
                assert c == 1 and len(hit) == 1, (c, d, g, hit)
                kinds.append((hit[0], int(g)))
        assert out is None or out == kinds, "template reading depends on q"
        out = kinds
    return out


# ── Laurent polynomials in q^{1/2}: {half_exp: Fraction} ────────────────
def lmul(a, b):
    out = {}
    for e1, c1 in a.items():
        for e2, c2 in b.items():
            out[e1 + e2] = out.get(e1 + e2, 0) + c1 * c2
    return {e: c for e, c in out.items() if c != 0}


def ladd(a, b, s=1):
    out = dict(a)
    for e, c in b.items():
        out[e] = out.get(e, 0) + s * c
    return {e: c for e, c in out.items() if c != 0}


def lscale(a, s):
    return {e: c * s for e, c in a.items() if c * s != 0}


Q1, QM1, ONE = {2: Fraction(1)}, {-2: Fraction(1)}, {0: Fraction(1)}
DELTA = lscale(lmul(lmul(ladd(Q1, ONE, -1), ladd(Q1, ONE, -1)),
                    ladd(ONE, lmul(lmul(QM1, QM1), lmul(QM1, QM1)), -1)), Fraction(1, 3))


def leval(poly, sq: arb) -> arb:
    """Evaluate at q = sq² in Arb (exact rational coefficients)."""
    tot = arb(0)
    for e, c in poly.items():
        tot += arb(fmpq(c.numerator, c.denominator)) * sq ** e
    return tot


# ── route E: exact ──────────────────────────────────────────────────────
def _gp(word):
    return ph.chi_lambdas_via_gp([list(s) for s in SHAPES], N_STRANDS, word)


def exact_route(tmpl, workers=4):
    avg = [i for i, (k, _) in enumerate(tmpl) if k in ("avg", "avg_delta")]
    i_delta = [i for i, (k, _) in enumerate(tmpl) if k == "avg_delta"]
    assert len(i_delta) == 1
    n_avg = len(avg)
    words, dsign = [], []
    for signs in product((1, -1), repeat=n_avg):
        s = dict(zip(avg, signs))
        words.append([(1 if k == "sigma" else -1 if k == "sigma_inv" else s[i], g + 1)
                      for i, (k, g) in enumerate(tmpl)])
        dsign.append(s[i_delta[0]])
    t = time.time()
    with Pool(workers) as pool:
        res = pool.map(_gp, words, chunksize=4)
    secs = time.time() - t
    out = {}
    for li, lam in enumerate(SHAPES):
        sp, sm = {}, {}
        for r, ds in zip(res, dsign):
            tgt = sp if ds == 1 else sm
            for e, c in r[li]:
                tgt[int(e)] = tgt.get(int(e), 0) + Fraction(int(c))
        # weight per branch: 2^-(n_avg-1) · (1/2 ± δ/4)
        w = Fraction(1, 2 ** (n_avg - 1))
        chi = ladd(lscale(ladd(sp, sm), w / 2), lscale(lmul(DELTA, ladd(sp, sm, -1)), w / 4))
        out[lam] = chi
    return out, n_avg, secs


# ── route C: certified Arb ──────────────────────────────────────────────
def certified_route(lam, tmpl, q: arb):
    h = q - 1 / q
    delta = (q - 1) ** 2 * (1 - q ** -4) / 3
    # Kept as Arb literals, not `d_for_ctype`: the certified route needs every
    # template as a ball built in this order, so its radius is the one the
    # witness records. Keyed by KINDS; the assert pins it to the canonical set.
    dval = {"sigma": arb(0), "sigma_inv": -h, "avg": -h / 2, "avg_delta": -h * (arb(1) / 2 - delta / 4)}
    assert tuple(dval) == KINDS, (tuple(dval), KINDS)
    a_cache = {}

    def a(rho):
        if rho not in a_cache:
            a_cache[rho] = h / (1 - q ** (-2 * rho))
        return a_cache[rho]

    syts, _cells, contents = standard_young_tableaux(lam)
    dim = len(syts)
    idx = {tuple(sorted(T.items())): i for i, T in enumerate(syts)}
    gens = []
    for k in range(1, N_STRANDS):
        singles, pairs, seen = [], [], [False] * dim
        for i in range(dim):
            if seen[i]:
                continue
            rho = contents[syts[i][k + 1]] - contents[syts[i][k]]
            T = dict(syts[i])
            T[k], T[k + 1] = T[k + 1], T[k]
            j = idx.get(tuple(sorted(T.items())))
            seen[i] = True
            if j is None:
                singles.append((i, a(rho)))
            else:
                seen[j] = True
                pairs.append((i, j, a(rho), a(-rho), (1 + a(rho) * a(-rho)).sqrt()))
        gens.append((singles, pairs))
    cols = []
    for j in range(dim):
        c = arb_mat(dim, 1)
        c[j, 0] = 1
        cols.append(c)
    for kind, g in tmpl:
        d = dval[kind]
        singles, pairs = gens[g]
        for i, ai in singles:
            cols[i] = cols[i] * (ai + d)
        for i, j, ai, aj, b in pairs:
            ci, cj = cols[i], cols[j]
            cols[i] = ci * (ai + d) + cj * b
            cols[j] = ci * b + cj * (aj + d)
    tr = arb(0)
    for j in range(dim):
        tr += cols[j][j, 0]
    return tr, dim


def rel(x: arb, y: arb) -> arb:
    return abs(x - y) / abs(y)


def s(x: arb, n=70) -> str:
    return x.str(n, radius=False, more=True)


def main() -> int:
    from witness_base import WitnessBuilder
    from su4_1111_markov_trace_probe import _chi as chi_old, schur_multiplicities
    assert sorted(schur_multiplicities(4)) == sorted(SHAPES)
    assert all(m == 1 for m in schur_multiplicities(4).values())

    wb = WitnessBuilder("chi-a4-certified", engine="python+flint.arb+pyhecke_native",
                        output_dir=HERE)
    wb.set_description(
        "Bean qou-fmoi. χ_λ(W) for the 47-letter ⁴He atom word W = atom_braid_word_3A(2,2) in "
        "H_12(q), for the ten λ of e_4[h_3]. Route E: exact Laurent polynomial in q^{1/2} over Q "
        "(512 signed braid words through the Rust Geck–Pfeiffer kernel, exact Fraction weights). "
        "Route C: certified Arb balls from the certified q0 ball, Hoefsmit entries and letters in "
        "Arb. Audit only; preregistered in PREREGISTRATION.md.")
    tmpl = word_templates()
    ctx.prec = PREC
    q = q0_ball(PREC)
    sq = q.sqrt()
    print(f"q0 ball = {q.str(30)}   |W| = {len(tmpl)}", flush=True)

    t0 = time.time()
    exact, n_avg, e_secs = exact_route(tmpl)
    print(f"E: {2 ** n_avg} braid words, {e_secs:.0f} s", flush=True)

    q85 = q_at(85)
    word85 = m3.atom_braid_word_3A(2, 2, q=q85)
    word_f = m3.atom_braid_word_3A(2, 2, q=q85)
    qf = float(q85)
    cache_f = BlockCache(qf, qf - 1 / qf)

    rows, ok_overlap, ok_rad, ok_old = [], True, True, True
    for lam in SHAPES:
        t = time.time()
        c_ball, dim = certified_route(lam, tmpl, q)
        c_secs = time.time() - t
        e_ball = leval(exact[lam], sq)
        overlap = c_ball.overlaps(e_ball)
        rrad = c_ball.rad() / abs(c_ball.mid())
        with mp.workdps(85):
            old = chi_old(lam, word85, N_STRANDS - 1)
        old_rel = rel(arb(mp.nstr(old, 90)), c_ball)
        sig_f, dim_f, _ = build_seminormal_matrices_cached(lam, cache=cache_f)
        assert dim_f == dim
        f64 = m3.chi_lambda_of_word(sig_f, dim_f, word_f, N_STRANDS - 1, exact=False)
        f64_rel = rel(arb(repr(float(f64))), c_ball)
        ok_overlap &= overlap
        ok_rad &= bool(rrad < arb("1e-60"))
        ok_old &= bool(old_rel < arb("1e-75"))
        print(f"{str(lam):>14} dim={dim:>5}  chi={c_ball.mid().str(25, radius=False)}  "
              f"relrad={rrad.mid().str(3, radius=False)}  E∩C={overlap}  "
              f"old={old_rel.mid().str(3, radius=False)}  f64={f64_rel.mid().str(3, radius=False)}  "
              f"C {c_secs:.1f} s", flush=True)
        rows.append({
            "lambda": list(lam), "dim": dim,
            "chi_certified_mid": s(c_ball.mid()),
            "chi_certified_radius": c_ball.rad().str(5, radius=False),
            "chi_certified_rel_radius": rrad.mid().str(5, radius=False),
            "chi_exact_laurent_half_exp": [[e, str(c)] for e, c in sorted(exact[lam].items())],
            "chi_exact_at_q0_ball_mid": s(e_ball.mid()),
            "chi_exact_at_q0_ball_radius": e_ball.rad().str(5, radius=False),
            "exact_and_certified_overlap": bool(overlap),
            "old_engine_85dps_rel_diff": old_rel.mid().str(5, radius=False),
            "float64_kernel_rel_err": f64_rel.mid().str(5, radius=False),
            "float64_correct_digits": int(-mp.log10(mp.mpf(f64_rel.mid().str(20, radius=False)))),
            "certified_seconds": f"{c_secs:.1f}",
        })
    wall = time.time() - t0
    wb.add_parameter("arb_prec_bits", PREC)
    wb.add_parameter("word_letters", len(tmpl))
    wb.add_parameter("averaged_letters", n_avg)
    wb.add_parameter("q0_ball", q.str(80))
    wb.add_data("word_templates", [[k, g] for k, g in tmpl])
    wb.add_data("delta_laurent_half_exp", [[e, str(c)] for e, c in sorted(DELTA.items())])
    wb.add_data("per_lambda", rows)
    wb.add_data("exact_route_seconds", f"{e_secs:.1f}")
    wb.add_data("wall_seconds", f"{wall:.1f}")
    wb.add_assertion("P1 exact and certified balls overlap for all ten λ", str(ok_overlap), "True")
    wb.add_assertion("P2 certified relative radius < 1e-60 for all ten λ", str(ok_rad), "True")
    wb.add_assertion("P3 old 85-dps engine within 1e-75 of certified midpoint", str(ok_old), "True")
    wb.add_caveat("P4 (float64 error) has no threshold: it answers the bean's open question.")
    wb.save({"q0Anchor": "proton", "q0Value": q85.__str__()})
    print(f"P1 {ok_overlap}  P2 {ok_rad}  P3 {ok_old}  wall {wall:.0f} s")
    return 0 if (ok_overlap and ok_rad and ok_old) else 1


if __name__ == "__main__":
    raise SystemExit(main())
