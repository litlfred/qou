# Coulomb shape for A ≥ 5: the FCC site sum on all 36 measured mirror pairs

**Date:** 2026-12-07 · **Issue:** #12608 · **Follows:** PR #11819 ([`2026-12-05-coulomb-site-sum-heavy-drift.md`](2026-12-05-coulomb-site-sum-heavy-drift.md))
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/coulomb_site_sum_all_mirror/PREREGISTRATION.md), committed (`9131327b1`) before the probe.
**Probe:** [`site_sum_all_mirror_probe.py`](../../computations/probes/coulomb_site_sum_all_mirror/site_sum_all_mirror_probe.py), output `probe.out.txt`, witness `site-sum-all-mirror.witness.json`. mpmath 50 dps, proton pin, no float64.
**Lean:** `QOU.Nuclear.CoulombSiteSum.SitePackedCharge` (class, no instance). **Nothing is wired.** AME2020 is the comparison boundary only.

## Question

PR #11819 found that putting the charge on the packed FCC sites (spacing d = (3/2)λ̄_π, Yukawa range λ̄_π/2) removes the heavy-pair drift of the production ball on 8 mirror pairs. Does that hold on every measured T = ½ mirror pair with A ≥ 5, with the arm unchanged?

## Literature

Nolen–Schiffer (1969) and Auerbach (Phys. Rep. 98, 1983): uniform-ball direct terms miss the mirror displacement energies, most at small A, and exchange lowers them. Bethe–Weizsäcker counts Z(Z−1) pairs (no self-repulsion). Charge radii fall from r₀ ≈ 1.5–1.7 fm at A ≤ 4 to ≈ 1.2 fm (Angeli–Marinova 2013). The site sum is a lattice version of the direct term with no self-pair; it has no exchange term.

## Result (36 pairs, A = 5..75)

| arm | median abs error, A = 7..75 (35 pairs) | Spearman ρ(error, A), A ≥ 11 |
|---|---|---|
| production (shape derived, cell c = q₀²) | 23.2 % | −0.85 |
| **site sum, d = (3/2)λ̄_π, a = λ̄_π/2 (main)** | **1.8 %** | +0.57 |
| site sum, point charges | 4.2 % | +0.13 |
| production shape at the FCC Wigner-Seitz cell c = 0.829 | 14.2 % | −0.85 |

Per pair (main arm): A = 7 −2.4 %, A = 9 +10.4 %, A = 11 −10.5 %, A = 13..17 −6.4 to +3.6 %, and **every pair from A = 19 to 75 within ±5.2 %** (29 pairs). The spacing each pair would need (measured inverse, comparison only) sits at 1.41–1.55 λ̄_π for A ≥ 19, median **1.491 λ̄_π**, against the preregistered 1.5.

Preregistered checks:

* **H1 holds.** Site sum 1.8 % against production 23.2 %.
* **H2 fails.** Production drifts (ρ = −0.85), but the site sum is not flat by the preregistered gate: ρ = +0.57 > 0.4. The residual trend is small in size (from about −4 % near A = 25 to +3 % at A = 75; the needed spacing rises from 1.43 to 1.55 λ̄_π), but it is there.
* **H3 holds.** Every pair with A ≥ 23 is within ±10 % (in fact ±5.2 %).
* **H4 fails.** Point charges are worse here (4.2 %), the reverse of the 8-pair result; the main arm was fixed in advance either way.
* **H5 holds.** The ball at the FCC Wigner-Seitz radius overshoots by 13.9 % (median), so the drift is the ball's self-term, not its radius.
* **H6.** ⁵He/⁵Li (unbound): main arm −7.8 %, production +3.8 %.

## Reading

1. **The shape problem above A = 4 is the ball, not the radius.** On the same FCC lattice, the same density, a ball gives +14 % and the site sum gives under 2 %. The production drift to −21..−26 % is the ball at cell q₀².
2. **One length serves Coulomb and the Pauli ladder's FCC density.** The site sum's spacing (3/2)λ̄_π is the spacing whose Wigner-Seitz radius 0.829 λ̄_π is the ladder's FCC r₀ (PR #12567, c² = 0.687248). The mirror data put the needed spacing at 1.49 λ̄_π for A ≥ 19. This is a comparison, not a derivation of d (bean `qou-mbfv` stays open).
3. **By the preregistered reading rule, no Conditional column is proposed from this test,** because H2 failed. The trend is a few percent across A = 19..75; candidate sources are the missing exchange term (Auerbach) and proton-neutron radial segregation (the isospin average puts protons uniformly over the sites). Both are leads, not results.
4. **Light pairs stay open.** A = 9 (+10 %) and A = 11 (−10 %) bracket zero; the p-shell needs more than a rigid cluster.

Scope (a): the site sum is a far better zero-fit Coulomb shape than production over every measured mirror pair from A = 7 to 75; it is not shown to be the right one, and its small residual trend is not explained.

## Lead 1: Coulomb exchange (preregistered addendum, negative)

[`PREREGISTRATION-exchange.md`](../../computations/probes/coulomb_site_sum_all_mirror/PREREGISTRATION-exchange.md) (committed before code), probe `exchange_probe.py`, output `exchange.out.txt`, witness `site-sum-exchange.witness.json`.

Slater local exchange at the same lattice proton density gives a constant ΔE_x = −0.596 MeV for every pair (at A = 2Z+1 the Z^{4/3}/A^{1/3} difference is constant). Added to the main arm: median 1.8 % → **8.4 %**, trend ρ +0.57 → **+0.94**. X1 and X2 hold as predicted: exchange makes the trend worse, not better. Reading: on a site sum the self-pair is already absent, and most of a local-density exchange is the correction for that self-pair, so adding it double counts. The trend's source is still open; the next leads are the finite spread of each site (zero-point motion, as for A = 3 in PR #12053/#12055) and the cluster's surface ordering.

## Both densities (owner, 2026-12-07 01:04Z: "With both. Reconciliation") and the Conditional column

Added after the preregistered run as a comparison arm only (no check uses it): the same site sum at the λ̄_π sphere density, i.e. the FCC spacing whose Wigner-Seitz radius is λ̄_π, d = (4π√2/3)^{1/3} λ̄_π = 1.809 λ̄_π. Median |error| over A = 7..75: **15.9 %** (every pair undershoots), against 1.8 % at d = (3/2)λ̄_π. At fixed shape the Coulomb energy scales as 1/d, so the two densities differ by exactly c = 0.829 on the length, the same factor the Pauli ladder sees as c² = 0.687 on a_kin. The mirror data sit at the FCC density; the ladder data (thread "Derive the symmetry energy from G2", PR 12599) sit at λ̄_π. Reconciling them is a derivation question owned by that thread; this audit supplies the Coulomb side.

Owner card 2026-12-07 01:03Z ("Do both: column and trend probes"): ACCURACY.md now has a Conditional comparison row for the 36-pair site sum, on `conj:site-packed-charge` (`SitePackedCharge`, no instance). Production Coulomb is unchanged.

## Lead 2: cluster centring (preregistered addendum 2, negative, and a robustness check)

[`PREREGISTRATION-centring.md`](../../computations/probes/coulomb_site_sum_all_mirror/PREREGISTRATION-centring.md) (committed before code), probe `centring_probe.py`, output `centring.out.txt`, witness `site-sum-centring.witness.json`.

| centre of the A-site cluster | median abs error, A = 7..75 | ρ(error, A), A ≥ 11 |
|---|---|---|
| lattice site (main arm) | 1.78 % | +0.57 |
| octahedral hole | 1.40 % | +0.50 |
| tetrahedral hole | 1.69 % | +0.55 |
| mean of the three | 1.60 % | +0.54 |

C1 and C2 hold as predicted. The result does not depend on how the cluster is centred (1.4 to 1.8 % for every choice; no centre is selected), and the trend is not a surface-ordering artefact of one centre. Remaining leads for the trend: the zero-point spread of the site positions (which grows in relative size as the cluster's surface fraction falls, opposite to what is needed, so a weak lead), and a density that relaxes with A (the needed spacing rises from 1.43 to 1.55 λ̄_π), which is the same question as the reconciliation of the FCC and λ̄_π densities owned by the ladder thread.
