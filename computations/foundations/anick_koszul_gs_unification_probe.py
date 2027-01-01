#!/usr/bin/env python3
"""Exact symbolic, integer, and 85-dps canonical-q0 witness for Anick-Koszul Homological Unification.

Paper reference: thm:anick-koszul-homological-and-cubic-braid-unification
                 rem:anick-koszul-homological-and-cubic-braid-comparison
Lean module:     QOU.GrobnerShirshov.AnickKoszulUnification

Computes and certifies (zero floating-point literals, zero root-finding, zero quadrature,
zero fitted parameters):
  1. Regime I (Quadratic monic GS -> Anick = Koszul):
     - Exact Anick n-chain tables and Hilbert series for the braided quantum plane A_q^2 (r_V = 2),
       3-generator colour quantum space A_q^3 (r_W = 3), and combined 5-generator sector (r_V, r_W) = (2, 3),
       verifying every Anick n-chain sits strictly on the Koszul diagonal d = n + 1 and exact
       Euler-Hilbert identities (1 - t)^r * H_r(t) = 1.
  2. Regime II (Cubic/quartic monic GS -> non-Koszul survival via Anick resolution):
     - Exact Bokut-Shiao monic GS obstruction sets O_n, normal-word Hilbert polynomials H_{NC_n}(t),
       Anick n-chain bidegree tables, and quadratic-quotient degree-3 Hilbert drops for NC_3, NC_4, NC_5.
     - Exact Froberg-Anick inverse power series 1 / H(-t) obstructions for NC_3 (b_4 = b_5 = 0, b_6 = 1),
       NC_4, NC_5, and U_q^+(sl_3) q-Serre (1 / H(-t) = (1 + t)^2 (1 - t^2) = 1 + 2t - 2t^3 - t^4,
       strictly negative at t^3 and t^4).
     - Exact integer verification of the NC_3 Anick complex (d_1, d_2, d_3) and contracting homotopy
       (s_0, s_1, s_2): d_1 d_2 = 0, d_2 d_3 = 0, d_1 s_0 = I_aug, d_2 s_1 + s_0 d_1 = I_12,
       d_3 s_2 + s_1 d_2 = I_18.
  3. Cubic braid spectral quantization on lambda = (2, 1) of H_3(R, q) / TL_3(R, q):
     - Exact symbolic verification over Z[delta, c, b, b'] that (e_1 + e_2 - delta I)^2 = (delta^2 c) I,
       that e_1 e_2 e_1 = e_1 iff delta^2 c = 1 (cos^2 theta = 1/[2]_q^2 = s_4^2), and that
       delta^2 c = 1 quantizes (e_1 + e_2 - (delta + 1) I)(e_1 + e_2 - (delta - 1) I) = 0,
       evaluated at the canonical proton-anchored substrate parameter q_0 to 85 decimal places.
"""
from __future__ import annotations

import sys
from pathlib import Path
from typing import Dict, List, Sequence, Tuple

import mpmath as mp
import sympy as sp

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
OUT_DPS = 85

Word = Tuple[int, ...]
WordList = List[Word]
ChainList = List[WordList]
ChainMap = Dict[int, ChainList]
InnerCountMap = Dict[str, int]
BidegreeMap = Dict[str, InnerCountMap]
ObjMap = Dict[str, object]


def has_obstruction_suffix(obs: Sequence[Word], w: Word) -> bool:
    return any(len(v) <= len(w) and w[-len(v) :] == v for v in obs)


def is_normal_word(obs: Sequence[Word], w: Word) -> bool:
    for v in obs:
        lv = len(v)
        for i in range(len(w) - lv + 1):
            if w[i : i + lv] == v:
                return False
    return True


def normal_word_hilbert_counts(alphabet: Sequence[int], obs: Sequence[Word], max_deg: int) -> List[int]:
    cur: WordList = [()]
    counts = [1]
    for _ in range(1, max_deg + 1):
        nxt = [w + (x,) for w in cur for x in alphabet if is_normal_word(obs, w + (x,))]
        counts.append(len(nxt))
        cur = nxt
    return counts


def compute_anick_chains(alphabet: Sequence[int], obs: Sequence[Word], max_n: int) -> ChainMap:
    """Exact Anick n-chain generator (Anick 1986, Def. 1.1)."""
    chains: ChainMap = {0: [[(x,)] for x in alphabet]}
    for n in range(max_n):
        nxt: ChainList = []
        for ch in chains[n]:
            last = ch[-1]
            cands = set()
            for v in obs:
                for ov in range(1, min(len(last), len(v) - 1) + 1):
                    if last[-ov:] == v[:ov]:
                        u = v[ov:]
                        minimal = True
                        for k in range(1, len(u)):
                            if has_obstruction_suffix(obs, last + u[:k]):
                                minimal = False
                                break
                        if minimal:
                            cands.add(u)
            for u in sorted(cands):
                nxt.append(ch + [u])
        chains[n + 1] = nxt
    return chains


def chain_bidegree_table(chains: ChainMap) -> BidegreeMap:
    out: BidegreeMap = {}
    for n, cs in chains.items():
        deg_counts: Dict[int, int] = {}
        for ch in cs:
            d = sum(len(w) for w in ch)
            deg_counts[d] = deg_counts.get(d, 0) + 1
        out[str(n)] = {str(d): c for d, c in sorted(deg_counts.items())}
    return out


def bokut_shiao_obs(n: int) -> WordList:
    """Completed Bokut-Shiao monic GS obstructions for NC_n / H_n(R, q) on generators 0..n-2."""
    m = n - 1
    obs: WordList = []
    for i in range(m):
        obs.append((i, i))
    for i in range(m):
        for j in range(i - 1):
            obs.append((i, j))
    for i in range(1, m):
        for j in range(i):
            obs.append(tuple(range(i, j - 1, -1)) + (i,))
    return sorted(obs, key=lambda w: (len(w), w))


def poincare_nc_coeffs(n: int) -> List[int]:
    """Exact coefficients of H_{NC_n}(t) = prod_{k=1}^n (1 + t + ... + t^{k-1})."""
    t = sp.Symbol("t")
    poly = sp.Integer(1)
    for k in range(1, n + 1):
        poly *= sum(t**j for j in range(k))
    p = sp.Poly(sp.expand(poly), t)
    return [int(p.nth(d)) for d in range(p.degree() + 1)]


def inverse_signed_series(h_coeffs: Sequence[int], order: int) -> List[int]:
    """Exact integer coefficients b_0..b_order of 1 / H(-t)."""
    a = [((-1) ** j) * int(c) for j, c in enumerate(h_coeffs)]
    assert a[0] == 1
    b: List[int] = [1]
    for d in range(1, order + 1):
        s = sum(a[j] * b[d - j] for j in range(1, min(d, len(a) - 1) + 1))
        b.append(-s)
    return b


def verify_nc3_anick_complex() -> ObjMap:
    """Exact integer verification of (d_1, d_2, d_3) and homotopy (s_0, s_1, s_2) on NC_3."""
    r0 = {0: 1, 1: -1, 2: 4, 3: 5, 4: -1, 5: -1}
    r1 = {0: 2, 1: 3, 2: -1, 3: -1, 4: 5, 5: -1}

    def rmul(idx: int, gen: int) -> int:
        if idx < 0:
            return -1
        return r0[idx] if gen == 0 else r1[idx]

    def rword(idx: int, word: Sequence[int]) -> int:
        cur = idx
        for g in word:
            cur = rmul(cur, g)
        return cur

    d1 = sp.zeros(6, 12)
    for a in range(6):
        for g in (0, 1):
            res = rmul(a, g)
            if res >= 0:
                d1[res, 6 * g + a] += 1

    d2 = sp.zeros(12, 18)
    for a in range(6):
        r = rmul(a, 0)
        if r >= 0:
            d2[6 * 0 + r, 6 * 0 + a] += 1
        r = rmul(a, 1)
        if r >= 0:
            d2[6 * 1 + r, 6 * 1 + a] += 1
        ra = rword(a, (0, 1))
        if ra >= 0:
            d2[6 * 0 + ra, 6 * 2 + a] -= 1
        rb = rword(a, (1, 0))
        if rb >= 0:
            d2[6 * 1 + rb, 6 * 2 + a] += 1

    d3 = sp.zeros(18, 30)
    for a in range(6):
        r = rmul(a, 0)
        if r >= 0:
            d3[6 * 0 + r, 6 * 0 + a] += 1
        r = rmul(a, 1)
        if r >= 0:
            d3[6 * 1 + r, 6 * 1 + a] += 1
        ra = rmul(a, 1)
        if ra >= 0:
            d3[6 * 2 + ra, 6 * 2 + a] += 1
        rb = rword(a, (0, 1))
        if rb >= 0:
            d3[6 * 0 + rb, 6 * 2 + a] += 1
        rc = rword(a, (1, 0))
        if rc >= 0:
            d3[6 * 1 + rc, 6 * 3 + a] += 1
        rd = rmul(a, 0)
        if rd >= 0:
            d3[6 * 2 + rd, 6 * 3 + a] -= 1
        re_ = rword(a, (1, 0))
        if re_ >= 0:
            d3[6 * 2 + re_, 6 * 4 + a] += 1

    s0 = sp.zeros(12, 6)
    for a, (pa, pg) in {1: (0, 0), 2: (0, 1), 3: (1, 1), 4: (2, 0), 5: (3, 0)}.items():
        s0[6 * pg + pa, a] = 1

    s1 = sp.zeros(18, 12)
    for (a, g), (pa, pf) in {
        (1, 0): (0, 0),
        (4, 0): (2, 0),
        (5, 0): (3, 0),
        (2, 1): (0, 1),
        (3, 1): (1, 1),
        (4, 1): (0, 2),
        (5, 1): (1, 2),
    }.items():
        s1[6 * pf + pa, 6 * g + a] = 1

    s2 = sp.zeros(30, 18)
    for (pf, a), (coeff, pg, pa) in {
        (0, 1): (1, 0, 0),
        (0, 4): (1, 0, 2),
        (0, 5): (1, 0, 3),
        (1, 2): (1, 1, 0),
        (1, 3): (1, 1, 1),
        (1, 4): (1, 3, 0),
        (1, 5): (1, 1, 4),
        (2, 2): (1, 2, 0),
        (2, 3): (1, 2, 1),
        (2, 4): (-1, 3, 2),
        (2, 5): (1, 2, 4),
    }.items():
        s2[6 * pg + pa, 6 * pf + a] = coeff

    d1_d2_zero = (d1 * d2) == sp.zeros(6, 18)
    d2_d3_zero = (d2 * d3) == sp.zeros(12, 30)
    h0_exact = (d1 * s0) == sp.diag(0, 1, 1, 1, 1, 1)
    h1_exact = (d2 * s1 + s0 * d1) == sp.eye(12)
    h2_exact = (d3 * s2 + s1 * d2) == sp.eye(18)

    assert d1_d2_zero and d2_d3_zero and h0_exact and h1_exact and h2_exact
    rk1 = int(d1.rank())
    rk2 = int(d2.rank())
    rk3 = int(d3.rank())
    return {
        "d1_d2_zero": d1_d2_zero,
        "d2_d3_zero": d2_d3_zero,
        "d1_s0_eq_aug_id": h0_exact,
        "d2_s1_add_s0_d1_eq_id": h1_exact,
        "d3_s2_add_s1_d2_eq_id": h2_exact,
        "ranks": {"d1": rk1, "d2": rk2, "d3": rk3},
        "rank_sum": rk1 + rk2 + rk3,
    }


def verify_cubic_braid_spectral_quantization(q0_mp: mp.mpf) -> ObjMap:
    """Exact polynomial verification on 2D (2,1) representation over Z[delta, c, b, bp] + 85-dps q_0 readout."""
    delta, c, b, bp = sp.symbols("delta c b bp")
    e1 = sp.Matrix([[delta, 0], [0, 0]])
    e2 = sp.Matrix([[delta * c, delta * b], [delta * bp, delta * (1 - c)]])
    ident = sp.eye(2)
    sub_proj = {b * bp: c * (1 - c)}

    def simplify_proj(mat: sp.Matrix) -> sp.Matrix:
        return mat.applyfunc(lambda expr: sp.expand(sp.expand(expr).subs(sub_proj)))

    s_op = e1 + e2 - delta * ident
    s_sq_diff = simplify_proj(s_op * s_op - (delta**2 * c) * ident)
    assert s_sq_diff == sp.zeros(2, 2)

    braid121_entry = sp.expand((e1 * e2 * e1 - e1)[0, 0])
    braid_defect = sp.expand(braid121_entry - delta * (delta**2 * c - 1))
    assert braid_defect == 0

    h_op = e1 + e2
    spec_poly = simplify_proj((h_op - (delta + 1) * ident) * (h_op - (delta - 1) * ident))
    spec_at_lock = spec_poly.applyfunc(lambda expr: sp.expand(expr.subs(delta**2 * c, 1)))
    assert spec_at_lock == sp.zeros(2, 2)

    defect_entries = (
        sum(1 for x in list(s_sq_diff) if x != 0)
        + (0 if braid_defect == 0 else 1)
        + sum(1 for x in list(spec_at_lock) if x != 0)
    )

    q2_q0 = q0_mp + mp.mpf(1) / q0_mp
    s4_q0 = mp.mpf(1) / q2_q0
    c_overlap_q0 = s4_q0**2

    return {
        "unconstrained_band_identity": "(e1 + e2 - delta*I)^2 = (delta^2 * c) * I",
        "braid_121_top_left_defect": str(braid121_entry),
        "overlap_lock_equation": "delta^2 * c = 1 (cos^2(theta) = 1 / [2]_q^2 = s_4^2)",
        "quantized_spectral_polynomial": "(e1 + e2 - (delta + 1)*I)*(e1 + e2 - (delta - 1)*I) = 0",
        "symbolic_defect_count": defect_entries,
        "qTwo_q0_85dps": fmt(q2_q0, dps=OUT_DPS),
        "s4_q0_85dps": fmt(s4_q0, dps=OUT_DPS),
        "c_overlap_q0_85dps": fmt(c_overlap_q0, dps=OUT_DPS),
        "eig_plus_norm_q0_85dps": fmt(mp.mpf(1) + s4_q0, dps=OUT_DPS),
        "eig_minus_norm_q0_85dps": fmt(mp.mpf(1) - s4_q0, dps=OUT_DPS),
        "exact_symbolic_verified": True,
    }


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0_mp = q_at(WORK_DPS)

    # Regime I: Quadratic braided quantum spaces A_q^2 (r_V=2), A_q^3 (r_W=3), A_q^5 (r_V+r_W=5)
    regime1: ObjMap = {}
    total_regime1_chains = 0
    off_diag_defects = 0
    for label, r in [("r_V_2_quantum_plane", 2), ("r_W_3_colour_space", 3), ("r_5_coupled_VW", 5)]:
        alpha = list(range(r))
        obs_q = [(i, j) for i in range(r) for j in range(i)]
        chains_q = compute_anick_chains(alpha, obs_q, max_n=r)
        total_regime1_chains += sum(len(chains_q[n]) for n in range(r))
        bideg = chain_bidegree_table(chains_q)
        for n_str, dmap in bideg.items():
            for d_str, cnt in dmap.items():
                if int(d_str) != int(n_str) + 1:
                    off_diag_defects += cnt
        all_on_diagonal = off_diag_defects == 0
        assert all_on_diagonal
        koszul_betti = [int(sp.binomial(r, k)) for k in range(r + 1)]
        anick_counts = [1] + [len(chains_q[n]) for n in range(r)]
        assert anick_counts == koszul_betti
        hilb_counts = normal_word_hilbert_counts(alpha, obs_q, max_deg=6)
        expected_hilb = [int(sp.binomial(d + r - 1, r - 1)) for d in range(7)]
        assert hilb_counts == expected_hilb
        regime1[label] = {
            "rank": r,
            "obstruction_count": len(obs_q),
            "all_chains_on_koszul_diagonal": all_on_diagonal,
            "koszul_betti_numbers": koszul_betti,
            "hilbert_counts_deg_0_to_6": hilb_counts,
            "anick_chain_bidegrees": bideg,
        }

    # Regime II: Nil-Coxeter NC_3, NC_4, NC_5 (same leading monomials as H_3, H_4, H_5)
    regime2_nc: ObjMap = {}
    for n, max_chain_n in [(3, 4), (4, 3), (5, 2)]:
        alpha = list(range(n - 1))
        obs = bokut_shiao_obs(n)
        max_d = n * (n - 1) // 2 + 1
        hilb = normal_word_hilbert_counts(alpha, obs, max_deg=max_d)
        expected_poincare = poincare_nc_coeffs(n) + [0]
        assert hilb == expected_poincare
        quad_obs = [w for w in obs if len(w) == 2]
        quad_hilb = normal_word_hilbert_counts(alpha, quad_obs, max_deg=3)
        deg3_drop = quad_hilb[3] - hilb[3]
        assert deg3_drop == n - 2
        inv_signed = inverse_signed_series(poincare_nc_coeffs(n), order=12)
        chains = compute_anick_chains(alpha, obs, max_n=max_chain_n)
        bideg = chain_bidegree_table(chains)
        off_diag_chains = {
            str(k): {d: cnt for d, cnt in dmap.items() if int(d) != k + 1}
            for k, dmap in ((int(ks), dm) for ks, dm in bideg.items())
            if any(int(d) != k + 1 for d in dmap)
        }
        regime2_nc[f"NC_{n}"] = {
            "n": n,
            "top_coxeter_length": n * (n - 1) // 2,
            "factorial_dim": int(sp.factorial(n)),
            "obstruction_count": len(obs),
            "obstructions_by_degree": {
                str(deg): sum(1 for w in obs if len(w) == deg)
                for deg in sorted({len(w) for w in obs})
            },
            "hilbert_polynomial_coeffs": poincare_nc_coeffs(n),
            "quadratic_quotient_hilbert_deg_0_to_3": quad_hilb,
            "degree_3_cubic_braid_drop": deg3_drop,
            "inverse_signed_series_deg_0_to_12": inv_signed,
            "anick_chain_bidegrees": bideg,
            "off_diagonal_anick_chains": off_diag_chains,
        }

    nc3_dict = regime2_nc["NC_3"]
    assert isinstance(nc3_dict, dict)
    nc3_inv = nc3_dict["inverse_signed_series_deg_0_to_12"]
    assert isinstance(nc3_inv, list)
    assert nc3_inv[4] == 0 and nc3_inv[5] == 0 and nc3_inv[6] == 1

    t = sp.Symbol("t")
    qserre_inv_poly = sp.Poly(sp.expand((1 + t) ** 2 * (1 - t**2)), t)
    qserre_inv_coeffs = [int(qserre_inv_poly.nth(d)) for d in range(5)]
    assert qserre_inv_coeffs == [1, 2, 0, -2, -1]
    qserre_sl3 = {
        "hilbert_series_closed_form": "1 / ((1 - t)^2 * (1 - t^2))",
        "inverse_signed_polynomial": "1 + 2*t - 2*t^3 - t^4",
        "inverse_signed_coeffs_deg_0_to_4": qserre_inv_coeffs,
        "first_strictly_negative_degree": 3,
        "first_strictly_negative_value": -2,
        "froberg_koszul_refuted": True,
    }

    nc3_complex = verify_nc3_anick_complex()
    braid_spec = verify_cubic_braid_spectral_quantization(q0_mp)

    bring_lhs = sp.expand((1 - t) ** 3 * (1 + 2 * t + 2 * t**2 + t**3))
    bring_rhs = sp.expand((1 - t) * (1 - t**2) * (1 - t**3))
    assert bring_lhs == bring_rhs
    bring_hilbert_deg_0_to_8 = [1, 4] + [6 * d - 3 for d in range(2, 9)]
    conv = [
        bring_hilbert_deg_0_to_8[d]
        - (2 * bring_hilbert_deg_0_to_8[d - 1] if d >= 1 else 0)
        + (bring_hilbert_deg_0_to_8[d - 2] if d >= 2 else 0)
        for d in range(len(bring_hilbert_deg_0_to_8))
    ]
    target_conv = [1, 2, 2, 1, 0, 0, 0, 0, 0]
    bring_defect = (0 if bring_lhs == bring_rhs else 1) + sum(
        abs(a - b) for a, b in zip(conv, target_conv)
    )
    assert bring_defect == 0
    bring_hecke = {
        "polynomial_identity": "(1 - t)^3 * (1 + 2*t + 2*t^2 + t^3) = (1 - t)*(1 - t^2)*(1 - t^3)",
        "rational_form": "H_Bring(t) = (1 - t)(1 - t^2)(1 - t^3) / (1 - t)^5 = H_{H_3}(t) / (1 - t)^2",
        "bring_hilbert_deg_0_to_8": bring_hilbert_deg_0_to_8,
        "chiral_koszul_convolution_deg_0_to_8": conv,
        "degree": 6,
        "arithmetic_genus": 4,
        "exact_verified": True,
    }

    wb = WitnessBuilder(
        "anick-koszul-gs-unification",
        engine="sympy+mpmath",
        output_dir=ROOT / "computations" / "foundations",
    )
    wb.set_content_block("thm:anick-koszul-homological-and-cubic-braid-unification")
    wb.set_description(
        "Exact integer, SymPy polynomial, and 85-dps canonical-q0 witness for Anick-Koszul Homological "
        "Unification over [CommRing R]: Regime I quadratic Koszul collapse (r_V=2, r_W=3, r=5), Regime II "
        "non-Koszul Anick survival (NC_3, NC_4, NC_5, U_q^+(sl_3) q-Serre), Bring-Hecke Hilbert identity "
        "H_Bring(t) = H_{H_3}(t)/(1-t)^2, explicit NC_3 Anick resolution & contracting homotopy, and cubic-braid "
        "(2,1) spectral quantization at q_0."
    )
    wb.add_data("q0Anchor", "proton")
    wb.add_data("q0Value", fmt(q0_mp, dps=OUT_DPS))
    wb.add_data("selected", "none")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("lean_module", "QOU.GrobnerShirshov.AnickKoszulUnification")
    wb.add_data("regime_I_quadratic_koszul", regime1)
    wb.add_data("regime_II_nil_coxeter_and_hecke", regime2_nc)
    wb.add_data("regime_II_qserre_sl3", qserre_sl3)
    wb.add_data("bring_hecke_hilbert_unification", bring_hecke)
    wb.add_data("nc3_anick_resolution_homotopy", nc3_complex)
    wb.add_data("cubic_braid_spectral_quantization", braid_spec)
    wb.add_assertion(
        "regime_I_total_anick_chains_r2_r3_r5",
        computed=total_regime1_chains,
        expected=41,
        tolerance=0,
        source="Exact Anick chain counts (2+1) + (3+3+1) + (5+10+10+5+1) = 41 with 0 off-diagonal chains",
    )
    wb.add_assertion(
        "nc3_froberg_gap_b6",
        computed=int(nc3_inv[6]),
        expected=1,
        tolerance=0,
        source="Exact 1/H_{NC_3}(-t) power series (with b_4 = b_5 = 0)",
    )
    wb.add_assertion(
        "qserre_sl3_froberg_negative_b3",
        computed=qserre_inv_coeffs[3],
        expected=-2,
        tolerance=0,
        source="Exact (1+t)^2(1-t^2) Froberg coefficient at t^3",
    )
    wb.add_assertion(
        "bring_hecke_hilbert_identity_defect",
        computed=bring_defect,
        expected=0,
        tolerance=0,
        source="Exact identity (1-t)^3(1+2t+2t^2+t^3) = (1-t)(1-t^2)(1-t^3) and convolution check",
    )
    wb.add_assertion(
        "nc3_anick_differential_rank_sum",
        computed=int(nc3_complex["rank_sum"]),
        expected=23,
        tolerance=0,
        source="Exact integer differential matrix ranks rank(d1)+rank(d2)+rank(d3) = 5+7+11 = 23 on NC_3",
    )
    wb.add_assertion(
        "cubic_braid_spectral_lock_defect",
        computed=int(braid_spec["symbolic_defect_count"]),
        expected=0,
        tolerance=0,
        source="Exact SymPy polynomial verification over Z[delta,c,b,bp] on lambda=(2,1)",
    )
    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0Value": fmt(q0_mp, dps=OUT_DPS),
            "q0AnchorReason": (
                "Evaluates the cubic-braid (2,1) overlap cos^2(theta) = 1/[2]_{q_0}^2 = s_4^2 at the canonical proton-anchored substrate parameter q_0."
            ),
        }
    )
    print(f"Wrote exact witness: {out_path}")


if __name__ == "__main__":
    main()
