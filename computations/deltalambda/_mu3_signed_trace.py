"""The trace object shared by the μ₃ probes: the signed cyclic Markov trace, convention D.

Owner ruling 2026-12-22 18:07Z, "Signed cyclic, rerun under D" (bean qou-8jq2;
preregistered in mu3-signed-trace-rerun.prereg.md). The μ₃ probes used to build the
A=3 binding curvature from the absolute-value per-block sum Σ_λ y_λ |χ_λ|. The
canonical object is now

    tr_M(w) = Σ_{λ ⊢ 9} y_λ(q₀) · χ_λ(w)        (signed, bare character)

with convention-D Markov weights, z = z_D = q³/(q²+1). Nothing here re-derives a weight
or a Markov parameter. It names and reuses the existing helpers:

  * weights   : schur_principal_mpmath.y_lambda_at_q0_mpmath   (convention D, live)
  * z_D       : closed_form_tau_M.markov_z                      (convention D)
  * production: tr_m_wenzl_bridge_mpfr.tr_M_via_wenzl_bridge_mpfr, an independent
                Σ y_λ χ_λ with its own character kernel and its own y_λ table. It is
                used as a GATE: a probe's own per-block sum must reproduce it.

The `|χ|` reading survives only as the comparison column of
mu3_abs_choice_robustness_probe.py and as labelled legacy values.
"""
from __future__ import annotations

import mpmath as mp

from closed_form_tau_M import markov_z as _markov_z_D
from tr_m_wenzl_bridge_mpfr import tr_M_via_wenzl_bridge_mpfr

TRACE_OBJECT = "signed cyclic tr_M"
TRACE_FORMULA = "tr_M(w) = sum_{lambda |- 9} y_lambda(q0) * chi_lambda(w)  (bare chi, no abs)"
TRACE_CONVENTION = "D"
WEIGHT_HELPER = "schur_principal_mpmath.y_lambda_at_q0_mpmath"
Z_HELPER = "closed_form_tau_M.markov_z"
PRODUCTION_HELPER = "tr_m_wenzl_bridge_mpfr.tr_M_via_wenzl_bridge_mpfr"
RULING = "owner 2026-12-22 18:07Z 'Signed cyclic, rerun under D' (bean qou-8jq2)"
PREREG = "computations/deltalambda/mu3-signed-trace-rerun.prereg.md"
PROD_TOL = mp.mpf("1e-25")


def z_D(q):
    """Convention-D Markov parameter at q, from the existing helper."""
    return _markov_z_D(mp.mpf(q))


def signed(chi):
    """The canonical transform on a character: none. Kept as a named function so a
    probe's trace object is legible at its call site (the comparison column is `abs`)."""
    return chi


def trace_sum(ymap, chimap):
    """Σ_λ y_λ χ_λ over the blocks both maps carry (signed)."""
    return sum(ymap[l] * chimap[l] for l in chimap if l in ymap)


def production_tr_M(word, q):
    """The production signed tr_M of `word` in H_9 at q (proton or muon pin)."""
    dps = mp.mp.dps
    return mp.mpf(tr_M_via_wenzl_bridge_mpfr(word, 9, mp.nstr(mp.mpf(q), dps + 10),
                                             dps=dps))


def check_production(word, ymap, chimap, q):
    """(ours, production, |diff|, ok) for one braid word."""
    ours = trace_sum(ymap, chimap)
    prod = production_tr_M(word, q)
    diff = abs(ours - prod)
    return ours, prod, diff, bool(diff < PROD_TOL)


def stamp(q):
    """Witness fields naming the trace object and convention."""
    return {
        "trace_object": TRACE_OBJECT,
        "trace_formula": TRACE_FORMULA,
        "trace_convention": TRACE_CONVENTION,
        "z_D": mp.nstr(z_D(q), 30),
        "weight_helper": WEIGHT_HELPER,
        "z_helper": Z_HELPER,
        "production_cross_check": PRODUCTION_HELPER,
        "ruling": RULING,
        "preregistration": PREREG,
    }


def borromean_c3(q, E0, chis_at_q):
    """The H₉ cabled-Borromean 3-body cluster of #4364, recomputed on the signed trace.

    c₃(iso) = E₀ · (tr_M(intra) − tr_M(intra + Borromean)), for T and ³He, with the SAME
    braid words as borromean_h9_magnitude_lift_probe.py (atom intra chains + the width-3
    cabled (Δ_A Δ_B⁻¹)³ inter word). `chis_at_q(word)` returns the per-block χ map at q.

    Returns {iso: {"c3_signed", "c3_abs_D", "prod_ok", "prod_diff"}} plus "mean_signed",
    "mean_abs_D". The `|χ|` column under D is reported so the C→D and |χ|→signed moves
    can be told apart from the legacy 0.297; it is NOT canonical.
    """
    from schur_principal_mpmath import y_lambda_at_q0_mpmath
    from mass_at_3A_proper import atom_braid_word_3A
    with mp.workdps(mp.mp.dps):   # the import sets a global dps; workdps restores ours
        import borromean_h9_magnitude_lift_probe as _borr
    # The Borromean producer writes σ⁻¹ as (1.0, float(−h), g): a float64 h. Re-express
    # each crossing exactly at q (σ → d = 0, σ⁻¹ → d = −h), so no float64 enters χ.
    h = mp.mpf(q) - 1 / mp.mpf(q)
    inter = []
    for c, d, g in _borr.borromean_inter_word():
        if d == 0:
            inter.append((1, 0, g))
        else:
            # class test only: the producer's float h is at ITS pin, so allow the
            # ~1e-8 muon-vs-proton difference; the value used is the exact −h at q.
            assert abs(mp.mpf(d) + h) < mp.mpf("1e-6"), "unexpected crossing class"
            inter.append((1, -h, g))
    Y = y_lambda_at_q0_mpmath(9, q)
    out, ok_all = {}, True
    for name, (Z, N) in {"T": (1, 2), "3He": (2, 1)}.items():
        full = atom_braid_word_3A(Z, N, include_inter=True)
        intra = [x for x in full if x[2] % 3 != 2]
        rows = {}
        for key, word in (("intra", intra), ("intra_borr", intra + inter)):
            ch = chis_at_q(word)
            ours, prod, diff, ok = check_production(word, Y, ch, q)
            ok_all = ok_all and ok
            rows[key] = {"signed": ours, "abs": sum(Y[l] * abs(ch[l]) for l in ch if l in Y),
                         "prod_diff": diff, "prod_ok": ok}
        out[name] = {
            "c3_signed": E0 * (rows["intra"]["signed"] - rows["intra_borr"]["signed"]),
            "c3_abs_D": E0 * (rows["intra"]["abs"] - rows["intra_borr"]["abs"]),
            "tr_M_intra": rows["intra"]["signed"],
            "tr_M_intra_borr": rows["intra_borr"]["signed"],
            "prod_ok": rows["intra"]["prod_ok"] and rows["intra_borr"]["prod_ok"],
            "prod_diff_max": max(rows["intra"]["prod_diff"], rows["intra_borr"]["prod_diff"]),
        }
    out["mean_signed"] = (out["T"]["c3_signed"] + out["3He"]["c3_signed"]) / 2
    out["mean_abs_D"] = (out["T"]["c3_abs_D"] + out["3He"]["c3_abs_D"]) / 2
    out["prod_ok"] = ok_all
    return out


def chis_at(q):
    """Per-block χ_λ(word) at q from pyhecke_native (mpfr), keyed by partition."""
    import pyhecke_native

    def _f(word):
        dps = mp.mp.dps
        f = [(mp.nstr(mp.mpf(c), dps + 5), mp.nstr(mp.mpf(d), dps + 5), int(g) + 1)
             for (c, d, g) in word]
        return {tuple(s): mp.mpf(c) for s, c in
                pyhecke_native.chi_q_atomic_all_partitions_mpfr(
                    9, f, mp.nstr(mp.mpf(q), dps + 5), dps)}
    return _f
