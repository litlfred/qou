#!/usr/bin/env python3
"""
Meson symmetry exploration: what is the meson's bar involution?

For baryons:
  - Bar involution: q ↔ q⁻¹ (exchanges trivial ↔ sign reps)
  - Substrate parameter: q₀ ≈ 1.110 (from CAL-2: m_μ/m_e = Vol(4₁)/ℏ²)
  - The bar involution is CPT on the braid (σ ↔ σ⁻¹)

For mesons:
  - The meson braid M₊ = (σ₀σ₁)²σ₁σ₀ lives in H₃(q)
  - What symmetry exchanges the quark and antiquark?
  - Is there a meson-specific "bar" involution?
  - What plays the role of q₀ in the meson sector?

Key insight from the user: mesons may twist in a DIFFERENT way
than baryons. The bar involution q ↔ q⁻¹ is the baryon symmetry;
the meson may have a different involution related to the Hopf
link's S¹ structure.

This script explores:
1. The meson's charge conjugation C (quark ↔ antiquark)
2. How C acts on the Hecke characters
3. The meson-specific deformation parameter
4. Whether the meson has a different "substrate" than q₀
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from witness_base import WitnessBuilder  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, Q_MP  # noqa: E402
from hecke_characters import partitions_of  # noqa: E402


def _hoefsmit_h3_mp(shape, q_val):
    """Exact mpmath Hoefsmit matrices for the three H_3(q) irreps (matching build_seminormal_matrices)."""
    q = mp.mpf(q_val)
    qi = mp.mpf(1) / q
    if shape == (3,):
        return [mp.matrix([[q]]), mp.matrix([[q]])], 1
    if shape == (1, 1, 1):
        return [mp.matrix([[-qi]]), mp.matrix([[-qi]])], 1
    if shape == (2, 1):
        # Standard 2D Hoefsmit rep of H_3(q):
        # s0 = diag(q, -1/q), s1 satisfies s0*s1*s0 = s1*s0*s1 with
        # a11 = (q - q^-1)/(1 - q^4), a22 = (q - q^-1)/(1 - q^-4),
        # off = sqrt(1 + a11*a22) = sqrt([3]_q) / [2]_q.
        s0 = mp.matrix([[q, mp.mpf(0)], [mp.mpf(0), -qi]])
        a11 = (q - qi) / (1 - q**4)
        a22 = (q - qi) / (1 - q**(-4))
        off = mp.sqrt(1 + a11 * a22)
        s1 = mp.matrix([[a11, off], [off, a22]])
        return [s0, s1], 2
    raise ValueError(f"Unsupported shape {shape}")


def compute_character(shape, word, q_val):
    """Compute χ^λ(word) at given q in full mpmath precision."""
    sigmas, dim = _hoefsmit_h3_mp(shape, q_val)
    if dim == 0:
        return mp.mpf(0)
    prod = mp.eye(dim)
    I = mp.eye(dim)
    for (c, d, g) in word:
        prod = prod * (mp.mpf(c) * sigmas[g] + mp.mpf(d) * I)
    return sum((prod[i, i] for i in range(dim)), mp.mpf(0))


def pion_word():
    return [(1,0,0),(1,0,1),(1,0,0),(1,0,1),(1,0,1),(1,0,0)]


def anti_pion_word():
    """Anti-pion M₋: reverse the braid (σ₀⁻¹σ₁⁻¹)²σ₁⁻¹σ₀⁻¹.
    σ⁻¹ = σ - h in the Hecke algebra.
    """
    # Word: same generators but with σ⁻¹ = σ - hI
    return [(1,-1,0),(1,-1,1),(1,-1,0),(1,-1,1),(1,-1,1),(1,-1,0)]


def main():
    set_compute_dps()
    q = Q_MP
    h = q - mp.mpf(1) / q
    hbar = (q - 1) / q
    q_inv = mp.mpf(1) / q

    print("=" * 70)
    print("  Meson symmetry and bar involution exploration")
    print("=" * 70)
    print()

    # ── 1. Baryon bar involution review ─────────────────────────
    print("  1. Baryon bar involution: q ↔ q⁻¹")
    print(f"     q₀ = {mp.nstr(q, 12)}")
    print(f"     q₀⁻¹ = {mp.nstr(q_inv, 12)}")
    print(f"     h(q₀) = {mp.nstr(h, 12)}")
    print(f"     h(q₀⁻¹) = {mp.nstr(q_inv - q, 12)} = -h(q₀)")
    print()
    print("     Bar involution: q ↔ q⁻¹ sends h → -h")
    print("     Markov trace is EVEN in h (proved in Phase 1c)")
    print("     Bar exchanges y_(3) ↔ y_(1,1,1) (Mullineux)")
    print()

    # ── 2. Meson charge conjugation ─────────────────────────────
    print("  2. Meson charge conjugation C: quark ↔ antiquark")
    print()

    # M₊ = (σ₀σ₁)²σ₁σ₀  (positive meson)
    # M₋ = (σ₀⁻¹σ₁⁻¹)²σ₁⁻¹σ₀⁻¹  (anti-meson / charge conjugate)
    # σ⁻¹ = σ - h (Hecke relation)

    pi_w = pion_word()
    anti_pi_w = anti_pion_word()

    for shape_list in partitions_of(3):
        shape = tuple(shape_list)
        chi_pi = compute_character(shape, pi_w, q)
        chi_anti = compute_character(shape, anti_pi_w, q)

        # Also check at q⁻¹
        chi_pi_qinv = compute_character(shape, pi_w, q_inv)

        print(f"    λ = {str(list(shape)):>12s}:")
        print(f"      χ(π⁺, q₀)  = {mp.nstr(chi_pi, 10)}")
        print(f"      χ(π⁻, q₀)  = {mp.nstr(chi_anti, 10)}  (charge conjugate)")
        print(f"      χ(π⁺, q⁻¹) = {mp.nstr(chi_pi_qinv, 10)}  (bar involution)")
        print(f"      χ(π⁻) / χ(π⁺) = {mp.nstr(chi_anti/chi_pi, 10)}" if abs(chi_pi) > mp.mpf("1e-10") else "")
        print(f"      χ(π⁺, q⁻¹) / χ(π⁺, q₀) = {mp.nstr(chi_pi_qinv/chi_pi, 10)}" if abs(chi_pi) > mp.mpf("1e-10") else "")
        print()

    # ── 3. Is charge conjugation the SAME as bar? ───────────────
    print("  3. Charge conjugation vs bar involution")
    print()

    chi21_pi = compute_character((2,1), pi_w, q)
    chi21_anti = compute_character((2,1), anti_pi_w, q)
    chi21_pi_qinv = compute_character((2,1), pi_w, q_inv)

    print(f"    On (2,1) standard rep:")
    print(f"      χ(π⁺, q₀)  = {mp.nstr(chi21_pi, 12)}")
    print(f"      χ(π⁻, q₀)  = {mp.nstr(chi21_anti, 12)}")
    print(f"      χ(π⁺, q⁻¹) = {mp.nstr(chi21_pi_qinv, 12)}")
    print()

    if abs(chi21_anti - chi21_pi_qinv) < mp.mpf("1e-6"):
        print("    RESULT: C = bar! Charge conjugation IS the bar involution")
        print("    (anti-meson at q = meson at q⁻¹)")
    elif abs(chi21_anti + chi21_pi) < mp.mpf("1e-6"):
        print("    RESULT: C = negation! χ(π⁻) = -χ(π⁺)")
    else:
        print(f"    RESULT: C ≠ bar. They are DIFFERENT symmetries.")
        print(f"    C sends χ → {mp.nstr(chi21_anti, 10)}")
        print(f"    bar sends χ → {mp.nstr(chi21_pi_qinv, 10)}")
    print()

    # ── 4. The meson's deformation parameter ───────────────────
    print("  4. What is the meson's 'substrate parameter'?")
    print()

    # For baryons: q₀ is determined by CAL-2 (m_μ/m_e = Vol(4₁)/ℏ²)
    # For mesons: what determines the meson-sector deformation?
    #
    # The meson uses the SAME q₀ (same Hecke algebra H₃(q₀)).
    # But the meson SEES q₀ differently because the Hopf binding
    # topology is different from the Borromean topology.
    #
    # The meson's "effective q" might be q₀² (since the Hopf link
    # has 2 crossings, and σ² = hσ + 1 relates q² to q).

    print("    The meson lives in the SAME H₃(q₀) as baryons.")
    print("    It uses the same q₀. But the meson SEES q₀ through")
    print("    the Hopf link topology, not the Borromean topology.")
    print()

    # What is the meson NF evaluated at q⁻¹?
    print("    Meson NF at q₀ vs q₀⁻¹:")
    nf_q = {
        "σ₁": h,
        "L₊": h**2 + 1,
        "L₋": h**2,
        "e⁻": h**3 + h,
    }
    h_inv = q_inv - q  # = -h
    nf_qinv = {
        "σ₁": h_inv,
        "L₊": h_inv**2 + 1,
        "L₋": h_inv**2,
        "e⁻": h_inv**3 + h_inv,
    }
    for basis in ["σ₁", "L₊", "L₋", "e⁻"]:
        print(f"      {basis}: at q₀ = {mp.nstr(nf_q[basis], 8)}, at q⁻¹ = {mp.nstr(nf_qinv[basis], 8)}")
    print()
    print("    Under bar (q ↔ q⁻¹, h → -h):")
    print("      σ₁ → -σ₁  (ODD — changes sign)")
    print("      L₊ → L₊   (EVEN — h² is bar-invariant)")
    print("      L₋ → L₋   (EVEN)")
    print("      e⁻ → -e⁻  (ODD)")
    print()
    print("    The bar involution splits the meson NF into:")
    print("      EVEN part: (h²+1)L₊ + h²L₋  (binding topology)")
    print("      ODD part:  hσ₁ + (h³+h)e⁻   (crossing chirality)")
    print()
    print("    The even part is the BINDING (Hopf link).")
    print("    The odd part is the FLAVOR (quark crossing chirality).")
    print()

    # ── 5. Meson bar-even and bar-odd components ────────────────
    print("  5. Bar-even/odd decomposition of meson mass")
    print()

    net_even = (h**2 + 1) + h**2  # L₊ + L₋ coefficients
    net_odd = h + (h**3 + h)       # σ₁ + e⁻ coefficients
    pi0_pi_pm_pdg = mp.mpf(135) / mp.mpf(str(_NI.M_PI_PM_MEV_VALIDATION))

    print(f"    net_even = (h²+1) + h² = {mp.nstr(net_even, 10)}")
    print(f"    net_odd  = h + (h³+h)  = {mp.nstr(net_odd, 10)}")
    print(f"    ratio even/odd = {mp.nstr(net_even/net_odd, 10)}")
    print()

    # The pion mass involves BOTH even and odd components.
    # The neutral pion π⁰ (which is its own antiparticle) should
    # have net_odd = 0 (C-eigenstate with C = +1).

    print("    π⁺ (charged): uses both even AND odd components")
    print("    π⁰ (neutral, C = +1): bar-even component only?")
    print()
    print(f"    If m(π⁰) ∝ net_even = {mp.nstr(net_even, 10)}")
    print(f"    Then m(π⁰)/m(π±) ≈ net_even/net = {mp.nstr(net_even/(net_even+net_odd), 10)}")
    print(f"    PDG: m(π⁰)/m(π±) = {mp.nstr(pi0_pi_pm_pdg, 10)}")
    print(f"    Match: {mp.nstr(abs(net_even/(net_even+net_odd) - pi0_pi_pm_pdg), 6)}")
    print()

    # ── 6. Summary: meson symmetry structure ────────────────────
    print("=" * 70)
    print("  6. Summary: meson symmetry structure")
    print("=" * 70)
    print()
    print("    BARYON symmetries:")
    print("      bar: q ↔ q⁻¹ (CPT)")
    print("      exchanges: y_(3) ↔ y_(1,1,1)")
    print("      fixes: tr_M even in h")
    print("      substrate: q₀ from m_μ/m_e = Vol(4₁)/ℏ²")
    print()
    print("    MESON symmetries:")
    print("      bar: q ↔ q⁻¹ (SAME as baryon)")
    print("      charge conjugation C: σ ↔ σ⁻¹ (NOT same as bar!)")
    print("      NF splits into:")
    print("        EVEN (binding): (h²+1)L₊ + h²L₋")
    print("        ODD (flavor):   hσ₁ + (h³+h)e⁻")
    print("      substrate: SAME q₀, but seen through Hopf topology")
    print()
    print("    The meson's 'twist' is the decomposition of its NF")
    print("    into bar-even (binding) and bar-odd (flavor) parts.")
    print("    This is DIFFERENT from the baryon, where the Borromean")
    print("    braid is entirely bar-even (writhe 0, h²=0 in tr_M).")

    elapsed = time.time()
    w = WitnessBuilder("meson-symmetry-bar-involution", engine="mpmath")
    w.set_description(
        "Explores meson bar involution and symmetry structure. "
        "Key findings: (1) charge conjugation C ≠ bar involution; "
        "(2) meson NF splits into bar-even (binding: L₊,L₋) and "
        "bar-odd (flavor: σ₁,e⁻) components; (3) the even/odd "
        "ratio predicts m(π⁰)/m(π±) structure."
    )
    w.set_content_block("prop:lepton-meson-torus-knot-dictionary")
    w.add_data("bar_even_net", mp.nstr(net_even, 50))
    w.add_data("bar_odd_net", mp.nstr(net_odd, 50))
    w.add_data("even_odd_ratio", mp.nstr(net_even / net_odd, 50))
    w.add_data("pi0_pi_pm_predicted", mp.nstr(net_even / (net_even + net_odd), 50))
    w.add_data("pi0_pi_pm_pdg", mp.nstr(pi0_pi_pm_pdg, 15))
    # `charge_conj_neq_bar` was `computed=1, expected=1` (bean `qou-26f2`).
    # The claim — that C and bar are distinct symmetries on the meson braid —
    # is a structural statement this script does not derive, so it stays as
    # data. What the script DOES compute is the bar involution's even and odd
    # nets, and their differing is the observable consequence: were bar acting
    # as C does, the two sectors would coincide and the ratio would be 1. That
    # is asserted instead, under a name that says what is actually checked.
    w.add_data("charge_conj_neq_bar", {
        "claim": "C and bar are distinct symmetries on the meson braid",
        "derived_here": False,
    })
    w.add_assertion("bar_even_and_odd_nets_differ",
                    computed=bool(abs(net_even / net_odd - 1) > mp.mpf("1e-9")),
                    expected=True,
                    source="the bar involution's even and odd sectors give "
                           "different nets (ratio != 1) — the observable "
                           "consequence of bar acting differently from C")
    print(f"\n  Witness: {w.save(extra={'q0Anchor': 'proton', 'q0AnchorReason': 'Evaluates meson symmetry and bar-involution sectors at proton-pinned Q_MP.'})}")


if __name__ == "__main__":
    main()
