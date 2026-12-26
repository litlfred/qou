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

## Premises the string-tension result still rests on

Added after PR #19365 merged. `character_expansion_order` is proved, and these are its inputs:

1. **The plaquette weight is the twist** s^{k(λ)} with k = `twistExp3`. This is a modelling choice and the subject of gap 2. It is not yet tied to the paper's block energies E(λ, q).
2. **The Wilson loop is a sum over coloured spanning surfaces.** For central idempotents the sewing rule is derived (#15670). The general surface sum, with a channel per plaquette, is taken as the form of the strong-coupling expansion (Drouffe–Zuber §3) and not derived from the paper's trace.
3. **The family of surfaces is finite.** The order is exact for every finite truncation. The statement for the full formal power series (an infinite sum in ℤ⟦s⟧) is not written yet.
4. **The leading colourings do not cancel (`hlead`).** `lead_ne_zero_of_uniform` discharges it whenever the N leading terms share one weight w₀ with N•w₀ ≠ 0. That covers ℤ, and any ring with no zero divisors of characteristic 0. `two_pow_smul_eq_zero_char_two` shows that it really fails in characteristic 2. With 2^A equal-weight colourings over ZMod 2, the leading term vanishes. Over ZMod 3, 2^A is a unit, so only w₀ matters.
5. **Triality uses the colour W hypothesis** Λ³W ≅ 𝟙. This is a named hypothesis, per Carl's ruling of Dec 4.
6. **Units.** The tension is measured in orders of s = q⁻¹. A physical scale would need a measured value, and none enters a proof.

## Premise 1: twist weight against the paper's block energy (Dec 25, later)

`ColourPlaquetteWeightBridge.lean`. The paper's block energy (`def:knot-operator-energy`) is E(λ, q) = |u_λ|, with [k]_q!·u_λ = d_λ − 1, where d_λ is the quantum dimension.

* **Derived:** for an SU(3) channel (a, b), the q-degree of the quantum dimension [a+1][b+1][a+b+2]/[2] is 2(a+b) (`natDegree_qdim`, stated without division). This degree exponent is ≥ 2 off the singlet, with equality exactly at the fundamental and antifundamental, which is the same shape as the twist exponent (≥ 8, equality at the same two channels). `same_leading_terms`: a coloured spanning surface is of minimal order for the twist weight if and only if it is of minimal order for the dimension-degree weight. Both give the flat disc in fundamental/antifundamental channels. **The leading-order area law and its leading surfaces do not depend on which of the two weights is used**; only the unit changes (8 versus 2 per plaquette).
* **Not equivalent beyond leading order:** the adjoint and the sextet tie in dimension degree but not in twist (`adj_sextet_tie`). (5,5) is below (9,0) in twist but above it in dimension degree (`twist_qdim_order_reverse`). So no monotone map converts one weight into the other.
* **Identifications still needed to use E(λ, q) itself as a plaquette weight:**
  * (I1) rank-three Schur–Weyl, λ ⊢ k with at most three rows ↦ (λ₁−λ₂, λ₂−λ₃), and d_λ read as the U_q(sl₃) quantum dimension (and not the Hecke generic degree);
  * (I2) a rule for the [k]_q! factor, which depends on k = |λ| and not only on the channel, since adding a column of three boxes changes k but not (a, b);
  * (I3) a rule turning u_λ into a plaquette weight (for instance, its s-adic order).

  Each of these is a modelling choice, so it is listed here and not adopted.

## Premise 3: the full series (Dec 25, later)

`ColourStrongCouplingSeries.lean`: `order_series` proves the order theorem for the strong-coupling series as an element of K⟦s⟧, summed over an arbitrary (possibly infinite) family of coloured spanning surfaces. The only condition is that each exponent fibre is finite. Premise 3 is closed.

## Premise 2: can the coloured-surface sum be derived from the paper's trace? (Dec 25, later)

`ColourTwistContentBridge.lean`.

* **Derived for planar surfaces.** The full twist Δ² is central in H_n(R, q). On block λ it acts by θ_λ θ_V^{-n}, by the balancing argument of `T0FullTwist.full_twist_on_hom`. `twistExp3_content` proves twistExp3(λ₁−λ₂, λ₂−λ₃) + n² = 3·2c(λ) + 9n, where c(λ) is the content sum, the Jucys–Murphy exponent of the full twist. So within one strand number n, the twist order of channels *is* the content order (`twist_order_eq_content_order`). Take the plaquette weight to be the inverse full twist, a central element of the paper's Hecke algebra, and glue by multiplication in the centre (#15670). Then the Markov trace in Wedderburn form gives ∑_λ y_λ d_λ s^{A(twistExp3 λ − 8n)}, which is the twist-weighted single-channel disc sum up to the common factor s^{−8nA}. For a flat disc, the surface sum follows from the paper's trace, with one choice: the plaquette is the inverse full twist.
* **Missing identification for non-planar surfaces (dimension ≥ 3).** Coloured surfaces with different channels on different plaquettes arise where three or more plaquettes share a link. Gluing them needs a link functional on tensor products of several blocks: the quantum Haar state on O_q(SL₃) with its Peter–Weyl decomposition, giving 6j / Clebsch–Gordan couplings at such links. The Markov trace on a single H_n does not supply it. The exact statement still needed is a Haar state h on O_q(SL₃) whose restriction to matrix coefficients of V^{⊗n} is the normalised Markov trace through rank-three Schur–Weyl (Jimbo; for the Markov-trace and quantum-trace match see Turaev 1988, Invent. Math. 92, 527). This is a cited-result escalation, not a modelling choice.
* **[k]_q!-type dependence again.** The full-twist exponent depends on (channel, n) and not on the channel alone. Adding a column of three boxes shifts it by −24 (`fullTwist_exponent_column`). This is the same kind of dependence as identification (I2).

### Premise 2a: the plaquette is the inverse full twist (named premise, not forced by the core)

The core fixes the scalar of the full twist on each block: the Jucys–Murphy elements act on the seminormal basis by q^{2c_T(m)} (`braids-and-knots/feynman-eigenbasis.md`, citing Hoefsmit 1974 and Okounkov–Vershik 1996). The core does **not** say that a lattice plaquette carries that element. `brings-surface/lattice-qcd-from-qou.md` states that the state-sum / lattice-gauge correspondence "is a structural observation, not a theorem" and "remains open". So "plaquette = (Δ²)⁻¹" is a premise of the derivation, named here and not adopted. Changing the core to force it would be a core-definition change and needs Carl's own tap.

### Premise 2b: the link integral, as a named hypothesis (`ColourHaarLinkGluing.lean`)

`QuantumHaarGluing R Λ` (over a commutative ring, no matrices) lists exactly what the gluing uses:
* a count `inv` of couplings at a link: 1 for an empty link, 0 for one non-trivial channel, and 1 for a pair exactly when it is dual;
* reduction by fusion for three or more channels (`inv_fuse`);
* quantum dimensions that are units;
* `markov_compat`: y_λ · d_V^{|λ|} = d_λ, which ties the Haar state to the paper's Markov trace.

Proved from it: `free_edge_trivial` (open surfaces do not contribute), `two_link_eq` and `chain_constant` (on a planar disc the channel is constant, so the coloured sum reduces to the single-channel sum derived from the trace, consistent with 2a).

**Library check:**
* The library has the Haar state and Peter–Weyl basis for O_q(SU(2)) over a commutative ring (`CompactQuantumMetrics/OqSU2PeterWeylPerfect.lean`, `OqSU2HaarDiagonal.lean`; FluidDynamics `q_ns_peter_weyl_haar_complete.lean` over a field).
* It has no O_q(SL₃) / SU_q(3) Haar state, and no Ocneanu-trace or KMS result that gives one. The SU_q(3) files found (`KuperbergA2SpiderCoendAndQcdScaleBridge.lean`) count coend dimensions only, and their premise has zero instances.
* **No instance exists in the library.**

**Cited theorems that would fill it, with their hypotheses:**
* S. L. Woronowicz, "Compact matrix pseudogroups", Comm. Math. Phys. 111 (1987) 613–665, doi:10.1007/BF01219077. A compact matrix quantum group (a unital C*-algebra over ℂ) has a unique Haar state. This applies to SU_q(3) for real 0 < q ≤ 1. Hypotheses: C*-algebra over ℂ, and q real.
* A. Klimyk and K. Schmüdgen, *Quantum Groups and Their Representations*, Texts and Monographs in Physics, Springer, Berlin 1997, doi:10.1007/978-3-642-60896-4, Ch. 11. A cosemisimple Hopf algebra has a unique normalised Haar functional, and O_q(SL_N) is cosemisimple. Hypotheses: a field of characteristic 0, with q not a root of unity.
* M. Jimbo, "A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation", Lett. Math. Phys. 11 (1986) 247–252, doi:10.1007/BF00400222. Quantum Schur–Weyl duality between U_q(gl_N) and H_n on V^{⊗n}. Hypotheses: a field, with q generic.
* V. F. R. Jones, "Hecke algebra representations of braid groups and link polynomials", Ann. of Math. 126 (1987) 335–388, doi:10.2307/1971403, and H. Wenzl, "Hecke algebras of type A_n and subfactors", Invent. Math. 92 (1988) 349–383, doi:10.1007/BF01404457. At the Ocneanu parameter for N, the Markov weights of the blocks are the normalised U_q(sl_N) quantum dimensions, which is `markov_compat`. Hypotheses: a field, with q generic or at the stated roots of unity.
* V. G. Turaev, "The Yang–Baxter equation and invariants of links", Invent. Math. 92 (1988) 527–553, doi:10.1007/BF01393746. The Markov trace equals the quantum trace on V^{⊗n}.

**What remains over a commutative ring:** all of these theorems need a field, with q not a root of unity. Over a domain one can pass to the fraction field. Over a general commutative ring, an instance needs the d_λ to be units (`qdim_unit`), and no cited theorem supplies one as stated. This is a cited-result escalation, and the instance stays open.
