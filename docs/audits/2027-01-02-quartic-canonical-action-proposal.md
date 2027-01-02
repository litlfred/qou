# Proposal: the canonical action to fourth order in the twisted Dirac operator

Owner, 2027-01-02, relayed by swarm manager #2:
- *"fix where yo only had secomnd order..."*
- *"i thought there was D^4 on twisted? The book's action uses only the square of the Dirac operator."*
- *"always need to keep prior entaglemet/antimatter.."*

**Status: a proposal for an owner card. No page changes until the owner has seen the before/after table.**

## 1. Rule (committed before any value)

- **The action.** The proposed action is A(c₂, c₄) = q·tr(R_∫) + c₂·tr(𝒟²) + c₄·tr(𝒟⁴) + (state coupling), with 𝒟 the twisted Dirac operator on E = M ⊕ M*. c₂ and c₄ are symbols in R, named as free. Nothing is fitted. The book's present action is the case c₂ = 1, c₄ = 0.
- **Proof obligations.** Every algebraic claim below is proved in Lean over a ring (non-commutative where operators are involved), or cited with a page. Claims about the book's setting that are not proved are marked "to show".
- **No comparison with a measured number.** No coefficient is chosen by its effect on a coupling.
- **The ratio c₂ : c₄.** It is a free ratio unless a page derives it. If no page does, it is counted as one named free number, alongside the overall unit of the action.

## 2. The algebra (Lean)

[`QuarticActionMasslessDirection.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/QuarticActionMasslessDirection.lean): lean-direct exit 0, no `sorryAx`. The operator lemmas hold in any ring, commutative or not; the scalar lemmas are over a commutative ring.

- **Stationary point** (`stationary_sq`). On an eigenvalue d that is a unit, 2c₂d + 4c₄d³ = 0 gives d² = μ := −c₂/(2c₄), provided 2c₄ is a unit.
- **Direction that anticommutes with 𝒟** (`sq_of_anticomm`, `quartic_of_anticomm`). With 𝒟² = m commuting with s = θr: (𝒟 + s)² = m + s², and (𝒟 + s)⁴ = m² + 2ms² + s⁴. So there are no odd powers of θ. The θ² term of the action is (c₂ + 2c₄μ) tr r², which is 0 at the stationary point (`massless_of_anticomm`). What remains is c₄θ⁴ tr r⁴.
- **Direction that commutes with 𝒟** (`six_words_of_comm`). The six θ² words of the fourth power sum to 6𝒟²r². The θ² term is (c₂ + 6c₄μ) tr r² = −2c₂ tr r² (`massive_of_comm`).
- **Square alone (c₄ = 0).** The anticommuting direction keeps c₂ tr r², a term quadratic in the field with no curvature. So a direction with no θ² term at a non-zero minimum needs the fourth order.
- **Not shown, to show in the book's setting:** that the photon's direction anticommutes with 𝒟, and where the kinetic term tr [𝒟, r]² enters. For the latter, the weights 6 tr(𝒟²r²) + tr([𝒟, r]²) = 4 tr(𝒟²r²) + 2 tr(𝒟r𝒟r) are in `TwistedActionContactTerm.lean` (PR #22776) and match `dirac-power-expansion` item 3.

## 3. How c₂ and c₄ match the spectral action of `thm:generic-qou-completeness` item 5

- **Where the terms sit.** Item 5 writes the scalar mass term as −2f₂Λ²a_Y|H|² (order Λ², from a₂) and the Yang–Mills and Higgs-quartic terms as f₀·a₄ (order Λ⁰).
- **The correspondence.** A finite polynomial action c₂ tr 𝒟² + c₄ tr 𝒟⁴ corresponds to c₂ ↔ −f₂Λ² and c₄ ↔ f₀, each up to numerical factors fixed by the heat kernel in dimension 4. The signs agree: c₂ < 0 and c₄ > 0 ↔ f₂, f₀ > 0, which is also the sign pattern for which μ > 0.
- **What is cited, not proved here.** The heat-kernel factors come from Chamseddine–Connes (`chamseddine-connes-1997`), which is cited in the corpus but not held in `library/`, so they are not checked against the text.
- **Matter and antimatter.** The finite Hilbert space H_F of that item counts matter and antimatter (Lean `QOUSpectralActionHeatKernelExhaustionAndUnwantedTermsBridge.lean`, lines 61–63: "particle + antiparticle × N_g"; a₀ = 384). So E = M ⊕ M* is what the book already uses there.

## 4. Free numbers

- **c₂ : c₄.** It is free: no page derives it. At the minimum it fixes the scale μ of 𝒟², which is the same information as f₂Λ²/f₀. **This is one new named free number.** It could be retired only by deriving μ, for instance from the spectrum of 𝒟 that the book fixes elsewhere, in which case it becomes an identification of that spectrum, not a free choice.
- **The overall unit (≙ f₀).** This is free already: by `volume-form-stationary` items 3 and 5, stationarity fixes the action only up to a unit multiple. It is not new. Any coupling read from the c₄ tr 𝒟⁴ term (a Yang–Mills-type coefficient) is proportional to this unit. So the axioms give ratios of couplings, and one overall number stays free.
- **Nothing else.** No lattice or discrete action in the corpus fixes f₀; searching the corpus turned up none. This is stated as a finding of a search, not as a proof that none exists.

## 5. What happens to the book's numbers

None changes. No producer in `computations/` evaluates tr 𝒟² or tr 𝒟⁴ of the Dirac operator. A grep for the canonical or categorical action finds only provenance labels and comments: `build_markov_trace_assembly_neutron_chain.py`, `hecke_core_legacy.py` line 2906, `binding_wn_kernel_derive_refute.py` and `interface_factor_categorical_derivation_probe.py`. The proposal changes statements about which terms the action contains, not any computed value.

## 6. Pages

One line of reason each. **Affected** means the statement changes. **Wording** means the formula is restated with c₂, c₄ and the claim is unchanged. **Correct** means no change is needed.

| Page | Decision | Reason |
|---|---|---|
| dynamics-of-the-vacuum/categorical-lagrangian (def) | affected | The definition restates 𝓛_q; it becomes c₂𝒟² + c₄𝒟⁴ + ψ*⊗𝒟ψ (owner card). |
| dynamics-of-the-vacuum/categorical-lagrangian-exists, -exists-proof | wording | 𝒟⁴ is an endomorphism by composition, just as 𝒟² is. |
| dynamics-of-the-vacuum/categorical-lagrangian-intro | wording | Restates 𝓛_q. |
| dynamics-of-the-vacuum/lagrangian-degree-split | affected | It expands 𝒟² by degree in v; 𝒟⁴ adds degrees 3 and 4 (`dirac-power-expansion` item 3). |
| quantum-observable-universes/categorical-action-intro | wording | "computes 𝒟² and its traces": add 𝒟⁴. |
| quantum-observable-universes/categorical-hamiltonian | affected | The Legendre transform by Reeb degree (2, 1, 0) becomes degrees up to 4. The statement holds as the case c₄ = 0. |
| quantum-observable-universes/categorical-lagrangian-intro, -remark | wording | "𝒟² encodes the bosonic sector" becomes "c₂𝒟² + c₄𝒟⁴". |
| quantum-observable-universes/categorical-lagrangian-unique, -unique-proof | wording | Uniqueness by composition is unchanged. |
| quantum-observable-universes/dirac-action-minimum, -proof | affected (addition) | Items 1–3 are for the quadratic action and stay. Add item 5, the quartic case, with the Lean above. |
| quantum-observable-universes/qou-canonical-action-scale | wording | V(R_∫) gains c₄ tr 𝒟⁴; the statement is unchanged in form. |
| quantum-observable-universes/qou-canonical-action, -proof | affected | The action gains c₄ tr 𝒟⁴. The sentence "does not occur in tr(𝒟²) … first such term is q⁻⁴ tr(X⁴)" is kept, and the Yang–Mills term then enters through c₄. |
| quantum-observable-universes/dirac-power-expansion | correct | It already computes t(𝒟⁴). |
| quantum-observable-universes/dirac-power-expansion-action-terms | affected | "a Yang–Mills-type term … lies outside tr(𝒟²)" stays true, but it lies inside c₄ tr 𝒟⁴. |
| models-of-qous/categorical-action-vs-chern-simons | affected (correction) | "archimedean image … Einstein–Hilbert, Yang–Mills, and Dirac" is not supported with 𝒟² only. |
| standard-model/mass-archimedean-realisation/chern-simons-as-knot-invariant | affected (correction) | Same claim as the previous row. |
| models-of-qous/physicist-translation | affected (correction) | Same claim. |
| quantum-observable-universes/instanton-intro | wording | "the Yang–Mills term attached to the canonical action" becomes its c₄ tr 𝒟⁴ part. |
| annexes/appendix-standard-model/weak-mixing-angle-what-is-missing | affected | "…fourth power…, which is not part of the action" becomes "which enters with coefficient c₄". |
| quantum-observable-universes/variational-equations-intro, prop:yang-mills-twisted | correct | The Yang–Mills equation with the q-twist is reused. It now has a source in the action when c₄ ≠ 0; the statement does not change. |
| standard-model/nuclear-interactions/skein-binding-lagrangian-derivation | wording | It restates 𝓛_q = 𝒟² + ψ*⊗𝒟ψ and calls one summand the gauge sector; with c₄ = 0 that sector has no curvature-squared term. No number in it depends on c₄. |
| introduction/chapter-overview | correct | It cites prop:yang-mills-twisted for the equation, not for a term. |

## 7. Before/after table (for the owner card)

| Page | Before | After (draft) |
|---|---|---|
| def:categorical-lagrangian | 𝓛_q(∇, ψ) = 𝒟_∇² + ψ* ⊗ 𝒟_∇ψ | 𝓛_q(∇, ψ) = c₂𝒟_∇² + c₄𝒟_∇⁴ + ψ* ⊗ 𝒟_∇ψ, with c₂, c₄ ∈ R. "The ratio c₂ : c₄ is a named free number; the earlier Lagrangian is c₂ = 1, c₄ = 0." |
| prop:qou-canonical-action | "A Yang–Mills term quadratic in the curvature … does not occur in tr(𝒟²); the first such term is q⁻⁴ tr(X⁴) in tr(𝒟⁴)." | Same sentence, then: "It enters the action through c₄ tr(𝒟⁴), whose expansion is item 3 of the [powers of the Dirac operator]. With c₄ = 0 the action has no such term." |
| dirac-power-expansion-action-terms | "…a Yang–Mills-type term quadratic in curvature and a gravity term built from ∫_A both lie outside tr(𝒟²)." | "…a Yang–Mills-type term lies in c₄ tr(𝒟⁴), and a gravity term built from ∫_A lies outside both traces." |
| categorical-action-vs-chern-simons | "The archimedean image of 𝔖_q = tr(𝓛_q) is the sum of the Einstein–Hilbert, Yang–Mills, and Dirac actions." | "The gravity summand has an Einstein–Hilbert reading (named choice N28), the state coupling is of Dirac type, and a term of Yang–Mills type occurs only through c₄ tr(𝒟⁴). That its archimedean image is the Yang–Mills action is not proved here." |
| chern-simons-as-knot-invariant | "Its archimedean image recovers Einstein–Hilbert, Yang–Mills, and Dirac." | "Its archimedean reading has an Einstein–Hilbert term (named choice N28) and a Dirac-type coupling; a Yang–Mills-type term occurs only through c₄ tr(𝒟⁴)." |
| physicist-translation | "the Einstein–Hilbert + Yang–Mills + Dirac action, with q → 1." | Same, with "(the Yang–Mills term from c₄ tr 𝒟⁴)". |
| weak-mixing-angle-what-is-missing | "…first appears in the traced fourth power of the Dirac operator, which is not part of the action." | "…first appears in the traced fourth power of the Dirac operator, which enters the action with the coefficient c₄." |
| dirac-action-minimum | items 1–4 | Items 1–4 unchanged; a new item 5: "(Fourth order.) For 𝔖 = c₂τ(𝒟²) + c₄τ(𝒟⁴) with 2c₄ a unit, a stationary 𝒟 with invertible eigenvalues has 𝒟² = μ = −c₂/(2c₄). A variation r anticommuting with 𝒟 changes 𝔖 only at order four, c₄θ⁴τ(r⁴); a variation commuting with 𝒟 changes it at order two by −2c₂θ²τ(r²)." |

## 8. The principle "the antimatter partner and the earlier entanglement are always kept" — where it appears (list only)

No page states it in these words, and `docs/coordination/owner-rulings.md` has no row in these words. The nearest rows are 2026-12-27 ("The total number of strands is conserved: … no new ones appear"), 2026-12-29 (W0: "an antiparticle keeps the time of its particle") and the dual-process row ("The antiparticle is the dual process of axiom W0").

- **Uses it:**
  - beta-decay-skein ("The extra strands are not created. They are there from the start as inactive pairs");
  - nine-strand-saddle-factorises, nine-strand-saddle-release, nine-strand-conditional-discharge, lepton-pair-word-reduces-to-four-crossings, q-value-transition (the antineutrino is kept with value 0);
  - pair-activation, active-pairs-intro, active-pair-order, controlled-flip-inactive-pairs;
  - braid-closure-physical-reading ("Each return arc is the entangled partner of its strand"), virtual-subword (prior entangled pair);
  - antiparticle, positron-knot, antineutrino-knot, neutrino-knot, lepton-number-categorical-properties;
  - sm-constituents-complete and pieces-generation (the antimatter half), sm-completeness-as-qou-corollary (48 with antimatter involution; a₀ = 384);
  - gluon and pd-gluon-guide (no strand is created).
- **Drops it or conflicts with it:**
  - beta-decay-skein-separation ("Lepton emission needs strand creation, coev_V : ∅ → V ⊗ V*"), which contradicts the 2026-12-27 ruling and beta-decay-skein;
  - np-bound-electron-linking (one electron strand, no partner);
  - fixed-strand-q-ilp with p = 0;
  - accuracy-dashboard ("16 Weyl/gen", matter only);
  - generic-qou-completeness (.md), which does not say that the factor 2 is the antiparticles (implicit; only the Lean file says so);
  - qou-axioms-physical-reading ("coevaluation creates the pair from the vacuum"), which is consistent with W0 but worded as creation.
- A wording for the principle is for the owner, on a card.

## 9. Is E = M ⊕ M* derived? And tr Q² under the two traces (added after the coordinator's questions)

**Where the dual already enters without adding M* to E.**
- The categorical trace of an endomorphism f of E is ev_E ∘ (f ⊗ id_{E^∨}) ∘ coev_E. The closure runs through E^∨, the return arc, which `braid-closure-physical-reading` calls "the entangled partner of its strand".
- The state coupling pairs through the antipode: ψ*(a) = ∫_A S(ψ)·a (`def:categorical-lagrangian`). So it pairs the state with its conjugate.

**Consequence.** The partner is kept by the trace closure on E = M. Putting M* into E as well counts it a second time in an ordinary trace: tr over M ⊕ M* of Q² is twice tr over M, because the dual action −Qᵗ has the same square. **So E = M ⊕ M* is not derived by the antipode. There are two readings, and they differ by a factor 2 on tr Q²:**
- **(A)** E = M, with the partner as the return arc of the categorical trace: tr Q² = 16 (ordinary multiplicities).
- **(B)** E = M ⊕ M*, as in the finite Hilbert space H_F of `thm:generic-qou-completeness` (a₀ = 384), with the ordinary trace: tr Q² = 32.

In noncommutative geometry the redundancy of (B) is discussed in the literature as fermion doubling; that is recalled, not checked against a held source. Which reading the owner's principle intends is for the owner card.

**Which trace.**
- The completeness theorem counts states, with the ordinary trace: a₀ = 384 and Tr_gen(Y²) = 10/3 (its Lean file, line 252). Ordinary values: tr Q² = 16 on M and 32 on M ⊕ M*; tr Q = 0 on both.
- A categorical trace needs an endomorphism of the object. Q = T₃ + Y is not one on the q-deformed doublet, because T₃ does not commute with the raising and lowering operators.
  - What is a morphism: Y, which is a scalar on each multiplet, and the Casimir of each multiplet.
  - So the replacement for tr Q² is tr Y² plus the invariant (Casimir) form of tr T₃². The cross term tr T₃Y is 0 per generation.
- The categorical tr Y² per generation is (1/36)[3][2] + (4/9)[3] + (1/9)[3] + (1/4)[2] + 1, which is 10/3 at q = 1. This assumes colour and isospin are deformed with the same q. It is not evaluated at q₀.
- The q-Casimir form of tr T₃² is not computed here.

## 10. The statement for a general QOU; the Standard Model as the last substitution

Owner, 2027-01-02: *"quarks, protons etc all need to follow generic QOU model rules that are then applied to SM"*. The proposal is therefore stated in this order.

**General QOU.**
- Take a module E over A, with dual E^∨ (axiom W0), the twisted Dirac operator 𝒟 on E (`module-connection-twist` item 4), and a label charge r, a right multiplication by ι(a).
- The action is q·tr(R_∫) + c₂·tr(𝒟²) + c₄·tr(𝒟⁴) + ⟨ψ, 𝒟ψ⟩.
- At a stationary point 𝒟² = μ = −c₂/(2c₄), a direction r that anticommutes with 𝒟 has no θ² term, and a commuting one has −2c₂·tr(r²). This is §2, proved in any ring.
- tr(r²) stays a symbol. Which trace: the categorical trace on E, which closes through E^∨ (reading A), or the ordinary trace on E ⊕ E^∨ (reading B). Not both (§9).

**General ranks** (colour rank r_V, with r_W = 2, N_g generations and N_H Higgs doublets, as in `thm:generic-qou-completeness` item 5). With the charges of that theorem, cleared by 2r_V:
- Per generation on the matter module, tr Q = 0 and tr Q² = (r_V + 1)²/r_V. This is `generic_charge_sums`, in the same Lean file; it agrees with Tr_gen(T₃²) = (r_V + 1)/2 and Tr_gen(Y²) = (r_V + 1)(r_V + 2)/(2r_V) of that theorem's Lean, with Tr(T₃Y) = 0.
- So tr_M Q² = N_g(r_V + 1)²/r_V under reading A, and 2N_g(r_V + 1)²/r_V under reading B. N_H does not enter, because the Higgs is not in the fermion trace.
- These are ordinary traces. The categorical version replaces Q² by Y² plus the Casimir form of T₃² (§9).

**Standard Model, last:** r_V = 3, N_g = 3, N_H = 1 gives tr Q² = 16 (reading A) or 32 (reading B), and sin²θ_W = 3/8 at the scale of that theorem (`sm_charge_square`).
