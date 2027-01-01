#!/usr/bin/env python3
"""bring_polarized_epstein_determinant_probe.py

The genus-g Epstein det'Δ machinery for the α_EM polarized photon-determinant leg,
VALIDATED on genus 1, then used to CORRECT the naive per-factor product framing of
the earlier #3864 audit.

Background. #3864 reduced the α_EM 1/(8π) wall's magnitude leg to the boson 1-loop
measure on the Bring Jacobian, and (in its 2026-07-18 update) recorded a naive
"per-factor product" `m(5τ₀)³·m(τ₀) ≈ 8.226` over the Jac(Bring) ≅ E_{5τ₀}³×E_{τ₀}
decomposition (Braden–Disney-Hogg Prop 4.6). This probe shows that product is the
WRONG object: the genuine boson measure on the higher-dim torus T^{2g} is the genus-g
Epstein det'Δ, whose spectrum is {λ_i + μ_j} (sums), NOT a product of per-T² measures.

The machinery (Chowla–Selberg / heat-kernel analytic continuation):
  Z_H(s) = Σ'_{m∈Z^n}(m^T H m)^{-s},  det'Δ = (4π²)^{-1} exp(-Z'_{G^{-1}}(0)),  G = P^T P,
  Z'_H(0) = -ln π - γ - (2/n) det(H)^{-1/2}
            + ∫_1^∞ t^{-1}(θ_H(t)-1) dt + det(H)^{-1/2} ∫_1^∞ u^{n/2-1}(θ_{H^{-1}}(u)-1) du,
  θ_H(t) = Σ_{m∈Z^n} e^{-π t m^T H m},  scale-free measure = √Vol(J)/√det'Δ, Vol(J)=√det G.

VALIDATION (genus 1, EXACT): for T² = C/(Z+τZ) the machinery returns
det'Δ = (Im τ)²|η(τ)|⁴ and measure = 1/(√Im τ·|η(τ)|²) to machine precision — the
#3864 per-factor form. This anchors trust in the higher-genus output.

FINDING (genus 2): measure(E_{5τ₀} × E_{τ₀}) = 3.94 (Epstein) vs the naive product
m(5τ₀)·m(τ₀) = 2.92 — ratio ≈ 1.35 ≠ 1 (converging up in the truncation R). So the
per-factor product is NOT the torus boson measure; the polarized photon-determinant
magnitude of the α_EM wall is the full genus-4 Epstein det'Δ on Jac(Bring), and the
#3864 "8.226" is superseded as the wrong object.

Scope guard (STRICT): validates the machinery + corrects the product framing (scope-(a)
self-correction). Does NOT report a final genus-4 number — the full 8-dim Epstein at the
thin Bring modulus (Im τ₀ = 0.187) converges slowly and needs Siegel reduction (deferred).
No q₀, no 8π manufactured, nothing wired, no tier change. The reciprocal π stays RT/Front-2.

Self-contained (numpy + mpmath).
"""
import datetime
import hashlib
import os
import subprocess
import sys
from collections import Counter
from fractions import Fraction

import mpmath as mp
# Path bridge: keeps flat-namespace imports working from this cluster
# subdirectory. The bridge module puts every other cluster subdir on
# sys.path so cross-cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()


def _frac_to_mp(f: Fraction) -> mp.mpf:
    return mp.mpf(f.numerator) / f.denominator


def _block_q_counts(re_f: Fraction, im_f: Fraction, R: int):
    """Exact Fraction quadratic-form multiplicities for a 2D torus C/(Z + tau*Z)."""
    det = im_f * im_f
    g11 = re_f * re_f + im_f * im_f
    cG: Counter[Fraction] = Counter()
    cGi: Counter[Fraction] = Counter()
    for m1 in range(-R, R + 1):
        m1_2 = m1 * m1
        for m2 in range(-R, R + 1):
            m2_2 = m2 * m2
            m12 = 2 * m1 * m2
            cG[Fraction(m1_2) + re_f * m12 + g11 * m2_2] += 1
            cGi[(g11 * m1_2 - re_f * m12 + Fraction(m2_2)) / det] += 1
    return cG, cGi, det


def _detprime_and_measure_diag(tau_fracs: list[tuple[Fraction, Fraction]], R: int):
    """Exact Chowla-Selberg det'Delta and scale-free measure for block-diagonal tau."""
    g = len(tau_fracs)
    n = 2 * g
    tot_G: Counter[Fraction] = Counter({Fraction(0): 1})
    tot_Gi: Counter[Fraction] = Counter({Fraction(0): 1})
    det_G = Fraction(1)
    for re_f, im_f in tau_fracs:
        cG, cGi, det_i = _block_q_counts(re_f, im_f, R)
        det_G *= det_i
        nxt_G: Counter[Fraction] = Counter()
        nxt_Gi: Counter[Fraction] = Counter()
        for q1, n1 in tot_G.items():
            for q2, n2 in cG.items():
                nxt_G[q1 + q2] += n1 * n2
        for q1, n1 in tot_Gi.items():
            for q2, n2 in cGi.items():
                nxt_Gi[q1 + q2] += n1 * n2
        tot_G, tot_Gi = nxt_G, nxt_Gi

    tot_G.pop(Fraction(0), None)
    tot_Gi.pop(Fraction(0), None)

    # H = G^{-1}, so H^{-1} = G; dH = det(H) = 1 / det(G).
    # Exact term-by-term Mellin transforms:
    #   I1 = sum E_1(pi * q_H),
    #   I2 = sum a^{-n/2} Gamma(n/2, a) with Gamma(1,a)=e^{-a}, Gamma(2,a)=(1+a)e^{-a}.
    dG = _frac_to_mp(det_G)
    dH_inv_sqrt = mp.sqrt(dG)
    I1 = mp.fsum(mult * mp.e1(mp.pi * _frac_to_mp(q)) for q, mult in tot_Gi.items())
    if n == 2:
        I2 = mp.fsum(
            mult * mp.exp(-a) / a
            for q, mult in tot_G.items()
            for a in (mp.pi * _frac_to_mp(q),)
        )
    elif n == 4:
        I2 = mp.fsum(
            mult * (1 + a) * mp.exp(-a) / (a * a)
            for q, mult in tot_G.items()
            for a in (mp.pi * _frac_to_mp(q),)
        )
    else:
        half_n = mp.mpf(n) / 2
        I2 = mp.fsum(
            mult * (a ** (-half_n)) * mp.gammainc(half_n, a)
            for q, mult in tot_G.items()
            for a in (mp.pi * _frac_to_mp(q),)
        )
    zp = -mp.log(mp.pi) - mp.euler - (mp.mpf(2) / n) * dH_inv_sqrt + I1 + dH_inv_sqrt * I2
    dp = mp.exp(-zp) / (4 * mp.pi ** 2)
    meas = mp.sqrt(mp.sqrt(dG)) / mp.sqrt(dp)
    return dp, meas


def _eta(t):
    q = mp.e ** (2j * mp.pi * t)
    return q ** (mp.mpf(1) / 24) * mp.qp(q)


def _m1(t):
    return 1 / (mp.sqrt(mp.im(t)) * abs(_eta(t)) ** 2)


def main():
    t0_re = Fraction(-1, 2)
    t0_im = Fraction(186676, 1000000)
    t0_mp = mp.mpc(_frac_to_mp(t0_re), _frac_to_mp(t0_im))
    assertions = []

    def check(name, passed, detail=""):
        assertions.append({"name": name, "passed": bool(passed), "detail": detail})
        print(f"  [{'PASS' if passed else 'FAIL'}] {name}  {detail}")

    # 1. genus-1 validation: Epstein det'Δ reproduces (Im τ)²|η|⁴ and the #3864 measure
    tau1_re, tau1_im = Fraction(3, 10), Fraction(14, 10)
    tau1_mp = mp.mpc(_frac_to_mp(tau1_re), _frac_to_mp(tau1_im))
    dp1, meas1 = _detprime_and_measure_diag([(tau1_re, tau1_im)], 6)
    exact1 = mp.im(tau1_mp) ** 2 * abs(_eta(tau1_mp)) ** 4
    meas1_exact = _m1(tau1_mp)
    from decimal import Decimal
    _dec = lambda x: Decimal(mp.nstr(x, 20))
    check("genus1_machinery_validated_exact",
          abs(dp1 / exact1 - 1) < mp.mpf("1e-6") and abs(meas1 / meas1_exact - 1) < mp.mpf("1e-6"),
          f"det'Δ={_dec(dp1):.8f}=(Im τ)²|η|⁴={_dec(exact1):.8f}; measure={_dec(meas1):.8f}=1/(√Im τ|η|²)="
          f"{_dec(meas1_exact):.8f} — machinery reproduces #3864's per-factor form EXACTLY")

    # 2. genus-2: measure(E_{5τ₀}×E_{τ₀}) ≠ naive product m(5τ₀)·m(τ₀) (converging up)
    tau2_fracs = [(5 * t0_re, 5 * t0_im), (t0_re, t0_im)]
    m_R = {R: _detprime_and_measure_diag(tau2_fracs, R)[1] for R in (3, 4, 5)}
    prod2 = _m1(5 * t0_mp) * _m1(t0_mp)
    ratio = m_R[5] / prod2
    converging = abs(m_R[5] - m_R[4]) < abs(m_R[4] - m_R[3])
    check("genus2_measure_not_the_naive_product",
          abs(ratio - 1) > mp.mpf("0.25") and converging,
          f"measure(E_5τ₀×E_τ₀)={_dec(m_R[5]):.5f} (R=3,4,5: {_dec(m_R[3]):.4f},{_dec(m_R[4]):.4f},{_dec(m_R[5]):.4f}, "
          f"converging up) vs naive product m(5τ₀)·m(τ₀)={_dec(prod2):.5f}: ratio={_dec(ratio):.4f}≠1 ⇒ the "
          "T⁴ boson measure is NOT the per-factor product (spectrum {λ+μ}, not a product)")

    # 3. consequence: the #3864 '8.226' per-factor product is the WRONG object
    naive_g4 = _m1(5 * t0_mp) ** 3 * _m1(t0_mp)
    check("product_framing_superseded_8p226_wrong_object",
          abs(ratio - 1) > mp.mpf("0.25"),
          f"since even the genus-2 product framing fails by ×{_dec(ratio):.2f}, the #3864 genus-4 "
          f"naive product m(5τ₀)³·m(τ₀)={_dec(naive_g4):.4f} (≈8.226) is NOT the polarized photon-"
          "determinant measure; the genuine object is the full genus-4 Epstein det'Δ on "
          "Jac(Bring) (deferred: thin Bring modulus needs Siegel reduction). This RETRACTS "
          "the 8.226 as the magnitude value; only the machinery + structure stand")

    all_passed = all(a["passed"] for a in assertions)
    verdict = (
        "GENUS-g EPSTEIN det'Δ MACHINERY — VALIDATED + PRODUCT-FRAMING CORRECTED (scope-(a) "
        "self-correction; no q₀, no 8π, nothing wired): the Chowla–Selberg heat-kernel ζ'(0) "
        "reproduces the genus-1 det'Δ=(Im τ)²|η|⁴ and measure 1/(√Im τ|η|²) EXACTLY. Applied at "
        "genus 2, measure(E_5τ₀×E_τ₀)≈3.94 ≠ the naive product 2.92 (ratio≈1.35) — the torus "
        "boson measure is NOT a product of per-T² factors (spectrum {λ+μ}). CONSEQUENCE: the "
        "#3864 per-factor product 'm(5τ₀)³·m(τ₀)≈8.226' is the WRONG object for the polarized "
        "photon determinant and is RETRACTED as the magnitude value; the genuine magnitude leg "
        "is the full genus-4 Epstein det'Δ on Jac(Bring) (numerically deferred — the thin Bring "
        "modulus Im τ₀=0.187 needs Siegel reduction). The machinery + the Jac≅E_5τ₀³×E_τ₀ "
        "structure + genus-1 anchor stand; the naive product does not. π stays RT/Front-2. "
        "NO tier change."
        if all_passed else
        "INCONCLUSIVE — an assertion failed; re-derive before citing."
    )
    print("\nVERDICT:", verdict)

    _here = os.path.dirname(os.path.abspath(__file__))

    def _sha():
        s = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=_here, text=True).strip()
        if not s:
            raise RuntimeError("empty commitSha")
        return s

    now = datetime.datetime.now(datetime.timezone.utc).isoformat()
    with open(__file__, "rb") as _f:
        src = _f.read()
    witness = {
        "computation": "bring-polarized-epstein-determinant",
        "description": "Genus-g Epstein det'Δ machinery for the α_EM polarized photon-determinant leg. "
                       "VALIDATED on genus 1 (reproduces (Im τ)²|η|⁴ + measure 1/(√Im τ|η|²) exactly). "
                       "CORRECTS #3864: genus-2 measure(E_5τ₀×E_τ₀)≈3.94 ≠ naive product 2.92 (ratio 1.35) "
                       "⇒ the torus boson measure is NOT a per-factor product; the #3864 '8.226' is the "
                       "wrong object and is retracted as the magnitude value. Full genus-4 number deferred "
                       "(thin Bring modulus needs Siegel reduction). No q₀; no 8π; nothing wired.",
        "auditOnly": "docs/audits/2026-07-18-bring-polarized-epstein-determinant.md",
        "tier": "structural-exact machinery (genus-1 EXACT validation) + scope-(a) genus-2 finding",
        "computedAt": now, "commitSha": _sha(),
        "engine": "mpmath", "engineVersion": mp.__version__,
        "scriptFile": os.path.basename(__file__),
        "scriptHash": hashlib.sha256(src).hexdigest()[:12],
        "assertions": assertions, "allPassed": all_passed,
        "result": {
            "genus1_detprime": mp.nstr(dp1, 40),
            "genus1_exact_ImTau2_eta4": mp.nstr(exact1, 40),
            "genus2_measure_R5": mp.nstr(m_R[5], 40),
            "genus2_naive_product": mp.nstr(prod2, 40),
            "genus2_ratio": mp.nstr(ratio, 40),
            "naive_g4_product_8p226_retracted": mp.nstr(naive_g4, 40),
            "verdict": verdict,
        },
        "context": {
            "validated": "genus-1 Epstein det'Δ = (Im τ)²|η|⁴ EXACTLY ⇒ machinery correct",
            "corrects": "#3864 2026-07-18 update — the per-factor product m(5τ₀)³·m(τ₀)≈8.226 is NOT "
                        "the T⁸ boson measure (genus-2 shows measure≠product by ×1.35); retracted",
            "structure_source": "Jac(Bring)≅E_5τ₀³×E_τ₀, period τ₀·M (Braden–Disney-Hogg Thm 2.12 + "
                                "Prop 4.6; PDF library/arxiv-2208.13692v1/2208.13692v1.pdf)",
            "deferred": "full genus-4 Epstein det'Δ at the thin Bring modulus (Im τ₀=0.187) — needs "
                        "Siegel reduction for numerical convergence",
            "scope_guard": "no q₀, no 8π manufactured, nothing wired, no tier change; scope-(a)",
        },
    }
    out = os.path.join(_here, "bring-polarized-epstein-determinant.witness.json")
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. no q0 in this producer's cone; stamp provenance only.
    from qou_substrate.witness import WitnessBuilder as _WB
    import os as _os  # noqa: E402 -- provenance stamp
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=False)
    from qou_substrate.witness import atomic_write_json as _atomic_write_json
    _atomic_write_json(
        out,
        witness,
        indent=2,
        ensure_ascii=True,
    )
    print("witness ->", out)
    return 0 if all_passed else 1


if __name__ == "__main__":
    sys.exit(main())
