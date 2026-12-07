# Production Coulomb moves to the FCC site sum (A ≥ 5); four routes to its open parts, all negative

**Date:** 2026-12-07 · **Issue:** #12889 · **Owner card:** 13:37:17Z, *"Coulomb only, show binding cost"* · **Lean:** `QOU.Nuclear.CoulombSiteSum.SitePackedCharge` (class, no instance) · **Follows:** [`2026-12-07-coulomb-site-sum-all-mirror-pairs.md`](2026-12-07-coulomb-site-sum-all-mirror-pairs.md), [`2026-12-07-one-density-three-radii.md`](2026-12-07-one-density-three-radii.md)

AME2020 is the comparison boundary only. No measured value is in any proof. Scope (a).

## 1. The change

`coulomb_energy.coulomb_energy_mev(Z, A)` with no `shape`/`cell` argument now returns, for A ≥ 5, the FCC site sum

E_C = Z(Z−1)·S(A)/(A(A−1)), S(A) = Σ_{i<j} (αħc/r_ij)[1 − e^{−r_ij/a}(1 + r_ij/2a)],

over the first A sites of the site-centred FCC ball, spacing d = (3/2)λ̄_π, Yukawa range a = λ̄_π/2, α_EM derived. It equals `one_density_probe.coulomb_site_sum` to every printed digit. A ≤ 4 keeps the derived 0s q-Hankel ball at c = q₀² (that derivation's scope is the filled 0s shell; the site sum gives ³H/³He −22 %, the ball +0.76 %). Explicit `shape=`/`cell=` callers get the old ball.

| | ball (pre-2026-12-07) | site sum (production) |
|---|---|---|
| 8 mirror pairs, A = 3..39: AME/pred mean ± rms | 1.150 ± 0.126 | 1.045 ± 0.035 |
| trend of that ratio in A (Pearson r, t on 6 dof) | +0.924, t = 5.9 | +0.126, t = 0.31 |
| 36 pairs, median abs error (A ≥ 7) | 23.2 % | 1.8 % |
| E_C(⁵⁶Fe), E_C(²⁰⁸Pb) | 84.3, 556.0 MeV | 111.0, 781.0 MeV |

**Cost (stated on the owner's card).** The production strong part does not carry the extra Coulomb, so the binding mean rises from about 6 % to about 16 % (one-density audit, V5). The earlier 6 % rested partly on an undersized Coulomb.

## 2. Literature

Nolen–Schiffer (1969) and Auerbach (Phys. Rep. 98, 1983): direct-term Coulomb with a realistic valence orbit falls 5–10 % short of mirror displacement energies (the Nolen–Schiffer anomaly). Jänecke (1969): odd–even staggering of Coulomb displacement energies. FCC nuclear models (Cook arXiv:1310.3338; Lezuo 1974; Dallacasa 1981) take the spacing from the measured density; none derives it. Kaiser–Fritsch–Weise (nucl-th/0105057): saturation is not fixed by m_π alone. Kenyon 2002 (critical isoradial conductances, 2-D); Baxter (Potts Q > 4 first order; Z-invariance); Lam–Pylyavskyy; Curtis–Ingerman–Morrow; Cserti 2000; Watson 1939.

## 3. Routes tried on the open parts (preregistered; scripts, outputs and witnesses in the project files `coulomb-shape-2026-12-07/`)

1. **Spacing d (bean `qou-mbfv`).** Not derived. Pinning the A = 3 folded-ball cell to q₀² gives d* = 1.4746 λ̄_π (36-pair median 1.62 % vs 1.78 % at 3/2), but the same condition on the discrete site sum gives 1.17, so d* depends on the A = 3 density model: Conditional, not adopted. d = ⟨r⟩_ρ₂ = 3a stays a Reading. q₀⁴ ≈ 1.518 is numerology.
2. **Electrical network / edge conductance.** In 3-D the network fixes only E_u/g (an energy): d/λ̄_π = 8√2π/f with f = (E_u/g)/(α m_π). A dimensionless q-weight cannot fix d; Kenyon's critical weights fix only ratios of edge classes, and FCC has one class. The Hecke generator gives 1 + δa = −q^{∓2} < 0, not Ohmic. Coulomb computed directly on the network with the exact FCC lattice Green function needs one constant, f ≈ 22.7 (≈ d = 1.568 λ̄_π); the smeared site sum wants 1.491, so the kernel choice must be settled before any g can be tested at percent level. Several near-hits (γ/δ, h², (2γ)², γ²/α) are at chance rate in a 1375-formula search: numerology.
3. **Light pairs A = 9 (+10 %), 11 (−10 %).** Negative. Errors split by parity of the added proton: pair-completing (A = 7, 11, 15) −6.4 %, orbit-opening (9, 13, 17) +3.9 %; heavy pairs show the same, smaller. A uniform charge cannot produce this (Jänecke staggering). q-Hankel per-site density, last-proton placement, orbital pairing + exchange and every cluster filling all fail the gate.
4. **Residual heavy trend (ρ = +0.57).** Negative. Putting the odd proton on the outer shell removes the trend (ρ → 0.07) but lowers every pair by about 11 %, the size and sign of the Nolen–Schiffer anomaly. Between uniform and surface lies a valence-orbit radius the model does not yet supply; choosing a mix against AME would be a fit.

## 4. What would move this

A derived saturation density (equivalently d, or the network's energy per unit conductance), a valence-orbit radius from the folded-Yukawa shell term (preregistered, no free parameter), and a derived charge-symmetry-breaking pairing term. And, for binding, the strong-part shortfall the larger Coulomb exposes.
