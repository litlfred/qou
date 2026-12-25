# What still separates the Lean area law from confinement as the paper claims it

Date: 2026-12-25. Thread: Derive confinement (S6, epic `qou-f2xg`). This doc follows
[`2026-12-18-confinement-gap-map.md`](2026-12-18-confinement-gap-map.md).

## Where things stand

Lean now proves the following, with no measured values and no fitting:

* `ColourWilsonLoopAreaLaw` (#15670): the area law ⟨W⟩(A) = d·c^A, the exact Creutz ratio, and the SU(3)_q twist exponents (fundamental 8, adjoint 18, decuplet 36).
* `ColourScreeningTriality` (#15670): the fundamental is never screened by gluons, the adjoint is screened, and the strong-coupling leading term.
* `ColourStringTensionValuation` (this branch): the `u`-adic string tension. The order of the Wilson polynomial is exactly Rt·Rx, with no logarithm.
* `CubicalMinimalSurface` (this branch): on the cubic lattice in any dimension, over any nontrivial commutative ring of coefficients (ℤ oriented, ZMod 3 for SU(3) triality, ZMod 2), the flat disc is the unique minimal spanning surface. The proof projects onto the plane.
* `ColourCharacterExpansionOrder` (this branch): gap 1 below. The order stays exactly 8·Rt·Rx after every plaquette is allowed its own colour channel.

## The gaps, in order

1. **Beyond the leading order in the plaquette weight (closed here, over any commutative ring).** The `u`-adic order is not changed by higher terms in a uniform weight. The real question was the full character expansion, where each plaquette carries its own channel λ_p with weight s^{k(λ_p)}. `character_expansion_order` proves ord_s W = 8·Rt·Rx for any finite family of coloured spanning surfaces with non-singlet channels, provided the leading coefficient is nonzero. `leading_terms_are_flat_fundamental` proves that only the flat disc with every plaquette fundamental or antifundamental reaches that order. The nonzero leading coefficient remains a named hypothesis (`hlead`). It fails only if the 2^{Rt·Rx} fundamental/antifundamental colourings of the flat disc cancel.
2. **Is the weight the paper's weight? (open, ring-statable).** The Lean weight is the ribbon twist θ_λ⁻¹ = s^{k(λ)}. The paper's confinement level (`def:confinement-level`, #18797/#18930, `HeckeTemperleyLieb/BlockEnergyLevel.lean`) is read from the Wedderburn block energies E(λ, q) through the Markov trace. To close the gap, prove that the block-energy ordering on SU(3) channels agrees with the order by k(λ), or else state the area law directly with E(λ, q). Both statements make sense over a commutative ring. This is the next target.
3. **The `hlead` non-cancellation (ring-statable).** Over ℤ the fundamental and antifundamental flat-disc terms carry dimension [3]_q with the same sign, so no cancellation is expected. Over ZMod 3 they could cancel. A lemma that settles this per coefficient ring is small and ring-statable.
4. **Roughening and the continuum limit (open, not ring-statable).** The strong-coupling series has a finite radius, and the roughening transition (Drouffe–Zuber §5; Itzykson–Peskin–Zuber 1980) sits inside it. Nothing here is algebraic, so it stays out of formal proofs.
5. **Physical scale (open).** `PhysicalStringTensionScalePremise` has no instance. Converting s-adic units to GeV² would need a measured value, which may not enter a proof.
6. **Wiring to the colour W centre (blocked).** This waits on the W epic. Λ³W ≅ 𝟙 stays a named hypothesis (Carl, Dec 4).

## Literature

* J.-M. Drouffe and J.-B. Zuber, "Strong coupling and mean field methods in lattice gauge theories", Phys. Rep. 102 (1983) 1–119. §3 covers the character expansion and its minimal-surface leading term.
* K. G. Wilson, "Confinement of quarks", Phys. Rev. D 10 (1974) 2445. Area law at strong coupling.
* M. Aganagic, H. Ooguri, N. Saulina and C. Vafa, "Black holes, q-deformed 2d Yang–Mills, and non-perturbative topological strings", Nucl. Phys. B 715 (2005) 304, arXiv:hep-th/0411280. Twist weight q^{C₂(λ)} on plaquettes.
* C. Itzykson, M. Peskin and J.-B. Zuber, "Roughening of Wilson's surface", Phys. Lett. B 95 (1980) 259.

None of these states the minimal-surface uniqueness over an arbitrary coefficient ring, and none proves that the order is exactly 8·Rt·Rx with a classification of the leading colourings. Those two results are formalised here for the first time, as far as this survey finds.
