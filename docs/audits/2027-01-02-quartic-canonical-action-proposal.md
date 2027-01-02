# Proposal: the canonical action to fourth order in the twisted Dirac operator, or a smaller correction

Owner, 2027-01-02, relayed by swarm manager #2:
- *"fix where yo only had secomnd order..."*
- *"i thought there was D^4 on twisted? The book's action uses only the square of the Dirac operator."*
- *"always need to keep prior entaglemet/antimatter.."*
- *"quarks, protons etc all need to follow generic QOU model rules that are then applied to SM"*

**Status: for an owner card. No content page changes until the owner has seen the before/after text.** Revised after an independent read (session_01EucfRqcjydQ5w8ygtVgAs8, at head 01c4c54). Its four required changes are made below, and the claims it corrected are withdrawn here, not kept.

## 0. What the owner must know first

1. **Two new free numbers, not one.**
   - The gravity summand has the fixed coefficient q and the state coupling has 1. So c₂ and c₄ are two new free numbers.
   - No overall unit absorbs either of them: `qou-canonical-action-scale` says the action is not unique up to a scalar.
   - I earlier counted one, citing `volume-form-stationary`. That page is about the form of a strand evaluated at a point, not about 𝔖_q, so the count was wrong.
   - **Overlap with N73.** N73 already assumes −μ²H†H with μ² > 0 and a positive quartic on the Higgs strand, with neither derived. The proposal asserts the same sign pattern for the whole Dirac operator. If it is adopted, N73 should either be replaced by it or say how the two relate.
2. **The sign of the present 𝒟² term would have to flip.**
   - A stationary point with 𝒟² = μ > 0 needs c₂ and c₄ of opposite sign.
   - The present action has c₂ = +1. So either the existing 𝒟² term changes sign (c₂ < 0, c₄ > 0), or c₄ < 0 and the action is unbounded below for self-adjoint 𝒟.
   - It is not "the present action plus a term".
3. **`categorical-hamiltonian` loses its closed form.**
   - **What the page does now.** It builds the clock polynomial L_clock(ω) = a₂ω² + a₁ω + a₀ from the degrees in the Reeb contraction and defines H_can = (Π − a₁)²/(4a₂) − a₀. Over an ordered field with a₂ > 0 this equals sup_ω(Πω − L_clock(ω)), attained uniquely. The page also says every energy observable is a projection of H_can.
   - **With c₄ ≠ 0.** L_clock becomes a quartic, a₄ω⁴ + a₃ω³ + a₂ω² + a₁ω + a₀.
     - Over the real numbers (or a real-closed field; over a general ordered field the cubic below may have no root), the supremum exists when a₄ > 0 and is +∞ when a₄ < 0. Here a₄ = κ₄ħ_q⁴τ((ι_ξ∇)⁴), so its sign depends on that trace as well as on κ₄.
     - It is attained at a real root of the cubic Π = L_clock′(ω).
     - The maximiser is unique for every Π exactly when L_clock is convex, i.e. 3a₃² ≤ 8a₂a₄ (with a₄ > 0).
     - There is no closed form like (Π − a₁)²/(4a₂) − a₀.
   - **With c₂ < 0 and c₄ = 0.** a₂ can be negative and the supremum is +∞.
   - So the Legendre transform survives only as a supremum under a sign condition, and the definition of energy, with every energy observable that projects from it, changes.
4. **The "massless" direction is a rotation, not a photon.** If 𝒟² = μ is invertible, 2 is invertible and r anticommutes with 𝒟, then r = [K, 𝒟] with K = ½ r 𝒟⁻¹ (Lean `anticomm_is_commutator`). So r is tangent to the conjugation orbit of 𝒟, along which every cyclic trace of powers of 𝒟 is constant, **for any c₂ and c₄**. At this level the direction is flat because it is a gauge or Goldstone rotation, not because of the fourth order. The reading "evidence for a massless photon" is withdrawn. A physical statement needs position-dependent variations and the kinetic term tr [𝒟, r]².
5. **The match with the spectral action is an analogy, not a derivation.**
   - The pages use 𝒟_∇ = q⁻¹∇ + ħ_q ι_ξ∇ in End(A). No page defines a twisted Dirac operator on M ⊕ M*; `module-connection-twist` gives one on a general module E, but this instance is not written down.
   - `dirac-power-expansion-action-terms` item 2 says "𝒟_∇ carries no Clifford action". In the spectral action the anticommuting direction comes from that Clifford factor.
   - Item 5 of `thm:generic-qou-completeness` names f₂, f₄ and a₄; f₀ appears only in its Lean file.
   - The Einstein–Hilbert term sits in a₂ next to the scalar mass, so matching c₂ with f₂Λ² would tie it to gravity, which the proposal keeps as a separate summand.

## 0b. Two options, and a recommendation

- **Option 1 (full).**
  - What it means: restate the action as q·tr(R_∫) + c₂·tr(𝒟²) + c₄·tr(𝒟⁴) + state coupling (§7 table).
  - What it costs: about 25 pages, including a new item for `dirac-action-minimum` and a rewrite of `categorical-hamiltonian`.
  - What it risks: the energy definition loses its closed form (point 3); the sign flip (point 2).
  - What it commits to: two named free numbers, and a decision about N73 (point 1).
- **Option 2 (smaller).**
  - What it means: leave the action as it is. Correct only the pages that claim a Yang–Mills term the action does not have, and point to item 5 of `thm:generic-qou-completeness` (the a₄ term of the spectral action of the finite triple) as the place where a Yang–Mills-type term appears in the book.
  - What it costs: about 8 to 11 pages (table in §0c).
  - What it risks: nothing computed changes.
  - What it commits to: nothing new; the book keeps two actions, and each page says which one it means.
- **Default (no-op).** If neither is chosen, nothing changes, and the contradiction the owner flagged, between "the action has no Yang–Mills term" and "its image contains Yang–Mills", stays.
- **Recommendation (my judgement, not a finding): Option 2.** The motivation for Option 1, a massless direction at a non-zero minimum, turned out to be a rotation that is flat for any c₂, c₄ (point 4). Option 1 then buys two free numbers, a sign flip and the loss of the closed-form Hamiltonian for no derived gain. Option 2 removes the contradiction and keeps everything else.

## 0c. Option 2: before/after

| Page | Before | After (draft) |
|---|---|---|
| models-of-qous/categorical-action-vs-chern-simons | "The archimedean image of 𝔖_q = tr(𝓛_q) is the sum of the Einstein–Hilbert, Yang–Mills, and Dirac actions." | "The gravity summand of 𝔖_q has an Einstein–Hilbert reading (named choice N28), and the state coupling is of Dirac type. 𝔖_q contains no term quadratic in the curvature. In this book a Yang–Mills-type term appears in the coefficient a₄ of the spectral action of the finite spectral triple ([completeness theorem](#thm:generic-qou-completeness), item 5)." |
| mass-archimedean-realisation/chern-simons-as-knot-invariant | "Its archimedean image recovers Einstein--Hilbert, Yang--Mills, and Dirac." | "Its archimedean reading has an Einstein–Hilbert term (named choice N28) and a Dirac-type coupling. A Yang–Mills-type term appears in the spectral action of item 5 of the completeness theorem; named choice N64 also assumes quadratic gauge actions, and the instanton pages use the functional itself." |
| models-of-qous/physicist-translation | The display "𝔖_q → (1/16πG)∫R − (1/4g²)∫Tr(F∧⋆F) + ∫ψ̄D̸ψ", then "the Einstein–Hilbert + Yang–Mills + Dirac action, with q → 1. The coupling constants G, g emerge from … They are not free parameters of the categorical theory." | Remove the −(1/4g²) term from the display of 𝔖_q, with the sentence: "𝔖_q contains no term quadratic in the curvature; a Yang–Mills term −(1/4g²)∫Tr(F∧⋆F) appears in the spectral action of item 5 of the completeness theorem, where its coefficient carries the free moment f₀ of the cutoff function (f₀ is named in that theorem's Lean file, not in its text). So g is not fixed by 𝔖_q." The sentence on G stays, restricted to the gravity summand: "G comes from the normalization of ∫_A through the gravity summand (named choice N28)." The limit of the remaining two terms is stated as a reading, not as a proved limit. |
| quantum-observable-universes/instanton-intro | "On each topological class the Yang--Mills term attached to the canonical action is bounded below by a topological term." | "On each topological class the Yang–Mills functional ∫_A F∧_q⋆_qF is bounded below by a topological term. It is not a summand of the canonical action. A term quadratic in the curvature, without a star, first appears in tr(𝒟⁴); the Yang–Mills term itself appears in the spectral action of item 5 of the completeness theorem." |
| quantum-observable-universes/instanton-on-shell | "reducing the gauge sector to the topological term 𝒟_∇² = c₂(A)"; "𝓛_q\|_instanton = c₂(A) + ψ*⊗𝒟_∇ψ" | To check with the owner: this page identifies 𝒟_∇² with ‖F‖² on instantons, which treats tr(𝒟²) as quadratic in the curvature, contrary to `prop:qou-canonical-action`. It is flagged, with no after text proposed until that is settled. |
| nuclear-interactions/skein-binding-lagrangian-derivation | Part 2: "The Coulomb term is modelled by the q-deformed wedge product in the gauge sector of 𝔖_q", with the display ∫_A tr_A(F ∧_q ⋆_q F). | The clearest case in the book. "The Coulomb term is modelled by ∫_A tr_A(F ∧_q ⋆_q F). This term is not a summand of 𝔖_q = tr(𝓛_q); a term of this type appears in the spectral action of item 5 of the completeness theorem." |
| nuclear-interactions/hadron-q-self-correction | "The q-deformed wedge product ∧_q of the canonical action weights proton–proton crossings by q, neutron–neutron crossings by q⁻¹ …" | "of the canonical action" is removed: 𝔖_q contains no such product. The neutron weight is the old flavour rule handled in PR #22783 (session_01EucfRnEmnZw1188mv9C5Em), so this page is coordinated with that PR, not rewritten here. |
| predicted-spectra/reidemeister-action-table, -reading; quantum-observable-universes/wavefront-propagation | "𝔖_q = grav + gauge + matter, gauge = sum over crossings"; "leaving only the topological gauge sector" | To check: whether "gauge sector" means a curvature-squared term of 𝔖_q. wavefront-propagation depends on instanton-on-shell, which is flagged. **Open; the card should say so.** |
| appendix-standard-model/weak-mixing-angle-what-is-missing | "The canonical action is not shown to have such a quadratic part. … first appears in the traced fourth power …, which is not part of the action." | Correct as it stands under Option 2. Add: "A Yang–Mills-type term appears in the spectral action of item 5 of the completeness theorem." |

Under Option 2 no new free number is introduced, no sign changes, and `categorical-hamiltonian` and `dirac-action-minimum` are untouched.

## 1. Rule (committed before any value)

- **The action.** The proposed action is A(c₂, c₄) = q·tr(R_∫) + c₂·tr(𝒟²) + c₄·tr(𝒟⁴) + (state coupling), with 𝒟 the twisted Dirac operator on E = M ⊕ M*. c₂ and c₄ are symbols in R, named as free. Nothing is fitted. The book's present action is the case c₂ = 1, c₄ = 0.
- **Proof obligations.** Every algebraic claim below is proved in Lean over a ring (non-commutative where operators are involved), or cited with a page. Claims about the book's setting that are not proved are marked "to show".
- **No comparison with a measured number.** No coefficient is chosen by its effect on a coupling.
- **The ratio c₂ : c₄.** It is a free ratio unless a page derives it. *(Superseded by §0, point 1: c₂ and c₄ are two new free numbers, and there is no free overall unit.)*

## 2. The algebra (Lean)

[`QuarticActionMasslessDirection.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/QuarticActionMasslessDirection.lean): lean-direct exit 0, no `sorryAx`. The operator lemmas hold in any ring, commutative or not; the scalar lemmas are over a commutative ring. **No statement contains a trace of the action or θ. The reading in terms of the action is prose.** The independent read built it from source with the same result.

- `stationary_of_nondegenerate`: with a trace pairing that detects zero, all variations allowed, no state term, and 𝒟, c₄ units, stationarity gives 𝒟² = −c₄⁻¹c₂. These hypotheses are needed: with restricted variations, diag(d, −d) is stationary for every d. `stationary_sq` is the one-eigenvalue version.
- `comm_sq_of_anticomm`, `sq_of_anticomm`, `quartic_of_anticomm`: an anticommuting s commutes with 𝒟² = m, (𝒟 + s)² = m + s², and (𝒟 + s)⁴ = m² + 2ms² + s⁴.
- `anticomm_is_commutator`: such an s is [K, 𝒟], hence a rotation (§0, point 4).
- `six_words_of_comm`, `massive_of_comm`: a commuting r gives 6𝒟²r², and the coefficient −2c₂.
- `generic_charge_sums`, `sm_charge_square`: per generation, tr Q = 0 and tr Q² = (r_V + 1)²/r_V. `sm_charge_square` is only the arithmetic 576 = 576; that it means tr Q² = 16 on M is prose.

## 5. What happens to the book's numbers

Under either option, no number changes. No producer in `computations/` evaluates tr 𝒟² or tr 𝒟⁴ of the Dirac operator; a grep finds only provenance labels and comments. This was not checked by the independent read.

## 6. Pages under Option 1

One line of reason each. **Affected** means the statement changes. **Wording** means the formula is restated and the claim is unchanged. **Correct** means no change is needed. This is the table of the first draft, with the independent read's additions.

| Page | Decision | Reason |
|---|---|---|
| dynamics-of-the-vacuum/categorical-lagrangian (def) | affected | It restates 𝓛_q with c₂, c₄. |
| dynamics-of-the-vacuum/categorical-lagrangian-exists, -exists-proof, -intro | wording | 𝒟⁴ is an endomorphism by composition. |
| dynamics-of-the-vacuum/lagrangian-degree-split | affected | The degrees go up to 4. |
| quantum-observable-universes/categorical-action-intro | wording | Add 𝒟⁴. |
| quantum-observable-universes/categorical-hamiltonian | **affected, major** | See §0, point 3. |
| quantum-observable-universes/categorical-lagrangian-intro, -remark, -unique, -unique-proof | wording | Composition. |
| quantum-observable-universes/dirac-action-minimum, -proof | affected (addition) | Items 1–4 stay. A new item must carry the hypotheses of `stationary_of_nondegenerate`; the first draft's item 5 was false. |
| quantum-observable-universes/qou-canonical-action-scale | wording | V gains c₄ tr 𝒟⁴. |
| quantum-observable-universes/qou-canonical-action, -proof | affected | The action gains the term. |
| quantum-observable-universes/dirac-power-expansion | correct | It already computes t(𝒟⁴). |
| quantum-observable-universes/dirac-power-expansion-action-terms | affected | Item 2 (no Clifford action) must be addressed; see §0, point 5. |
| quantum-observable-universes/instanton-intro, instanton-on-shell | affected | See §0c. instanton-on-shell's c₂(A) collides with the symbol c₂, so rename the coefficient if Option 1 is taken. |
| introduction/intro-named-choices | affected | Two new named free numbers need rows (or N73 revised). |
| models-of-qous/categorical-action-vs-chern-simons, physicist-translation; chern-simons-as-knot-invariant | affected | As in §0c. |
| appendix-standard-model/weak-mixing-angle-what-is-missing | affected | Both sentences change. |
| mass-archimedean-realisation/isospin-mass-split-em-localisation | wording | It writes τ(𝓛_q) = τ(𝒟²) + …. |
| nuclear-interactions/tetrahedron-compact-vs-noncompact-duality, skein-binding-lagrangian-derivation | wording | They restate 𝓛_q. |
| information-theory/braid-inertial-mass-routes | affected | It uses a₂w² + a₁w + a₀ and m_in = 2a₂: the same quadratic assumption as categorical-hamiltonian. |
| predicted-spectra/reidemeister-action-table, nuclear-interactions/hadron-q-self-correction | to check | They rely on a gauge sector or ∧_q "of the canonical action". |
| quantum-observable-universes/variational-equations-intro | affected | It uses dirac-action-minimum for "a stationary connection has least action", a statement about the quadratic action. |
| quantum-observable-universes/stokes-least-action-remark | affected | It says "the action is quadratic in it". |
| prop:yang-mills-twisted; introduction/chapter-overview | correct | The equation is reused, not the term. |

## 7. Option 1: before/after (corrected after the independent read)

| Page | Before | After (draft) |
|---|---|---|
| def:categorical-lagrangian | 𝓛_q(∇, ψ) = 𝒟_∇² + ψ*⊗𝒟_∇ψ | 𝓛_q = κ₂𝒟_∇² + κ₄𝒟_∇⁴ + ψ*⊗𝒟_∇ψ, with κ₂, κ₄ ∈ R (renamed from c₂, c₄ to avoid the collision with c₂(A)). "κ₂ and κ₄ are two named free numbers; the earlier Lagrangian is κ₂ = 1, κ₄ = 0; a stationary point with 𝒟² = μ > 0 needs κ₂κ₄ < 0." |
| prop:qou-canonical-action | "A Yang–Mills term quadratic in the curvature, F∧_q⋆_qF, does not occur in tr(𝒟²); the first such term is q⁻⁴tr(X⁴) in tr(𝒟⁴)." | Same sentence, then: "A term quadratic in the curvature, q⁻⁴κ₄ tr(X⁴), enters the action through κ₄ tr(𝒟⁴). It contains no Hodge star, so it is not F∧_q⋆_qF without a further identification." |
| dirac-power-expansion-action-terms | "…both lie outside tr(𝒟²)." | "…a term quadratic in curvature lies in κ₄ tr(𝒟⁴); the gravity term built from ∫_A lies outside both traces." Item 2 is kept, and the absence of a Clifford action noted as a difference from the spectral action. |
| categorical-action-vs-chern-simons, chern-simons-as-knot-invariant, physicist-translation | as in §0c | As in §0c, with "in the spectral action of item 5" replaced by "in κ₄ tr(𝒟⁴) (and in the spectral action of item 5)". The physicist-translation sentence "They are not free parameters" is replaced by "κ₂ and κ₄ are free, so g is not fixed by the categorical theory". |
| weak-mixing-angle-what-is-missing | both sentences quoted in §0c | "The canonical action has a part quadratic in the curvature only through κ₄ tr(𝒟⁴)…" |
| dirac-action-minimum | items 1–4 | Items 1–4 unchanged. New item: "(Fourth order.) Let the trace pairing detect zero, let every variation be allowed, and let J = 0. For 𝔖 = κ₂τ(𝒟²) + κ₄τ(𝒟⁴) with 2κ₂ and 4κ₄ central and 4κ₄ a unit, a stationary 𝒟 that is a unit has 𝒟² = −κ₂/(2κ₄). A variation anticommuting with 𝒟 is a commutator [K, 𝒟], tangent to the conjugation orbit, along which the action is constant." |
| categorical-hamiltonian | (Π − a₁)²/(4a₂) − a₀ | Replaced by sup_ω(Πω − L_clock(ω)) for the quartic L_clock, defined when the ω⁴ coefficient is positive, with the convexity condition for a unique maximiser (§0, point 3). |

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
- At a stationary point, under the hypotheses of `stationary_of_nondegenerate` (the trace pairing detects zero, all variations allowed, J = 0, 𝒟 and c₄ units), 𝒟² = μ = −c₂/(2c₄). The operator identities of §2 hold in any ring; reading them as θ² terms of the action is prose. An anticommuting direction is a rotation (§0, point 4), and a commuting one gives −2c₂·tr(r²).
- tr(r²) stays a symbol. Which trace: the categorical trace on E, which closes through E^∨ (reading A), or the ordinary trace on E ⊕ E^∨ (reading B). Not both (§9).

**General ranks** (colour rank r_V, with r_W = 2, N_g generations and N_H Higgs doublets, as in `thm:generic-qou-completeness` item 5). With the charges of that theorem, cleared by 2r_V:
- Per generation on the matter module, tr Q = 0 and tr Q² = (r_V + 1)²/r_V. This is `generic_charge_sums`, in the same Lean file; it agrees with Tr_gen(T₃²) = (r_V + 1)/2 and Tr_gen(Y²) = (r_V + 1)(r_V + 2)/(2r_V) of that theorem's Lean, with Tr(T₃Y) = 0.
- So tr_M Q² = N_g(r_V + 1)²/r_V under reading A, and 2N_g(r_V + 1)²/r_V under reading B. N_H does not enter, because the Higgs is not in the fermion trace.
- These are ordinary traces. The categorical version replaces Q² by Y² plus the Casimir form of T₃² (§9).

**Standard Model, last:** r_V = 3, N_g = 3, N_H = 1 gives tr Q² = 16 (reading A) or 32 (reading B), and sin²θ_W = 3/8 at the scale of that theorem (`sm_charge_square`).

## 11. The factor 2/(3π): the same number from two unrelated places (checked 2027-01-02)

- **In the spectral action**, with the coordinator's normalisation: 1/(4e²) = f₀ tr Q²/(24π²) gives 1/e² = f₀ tr Q²/(6π²). With α = e²/(4π), 1/α = 4π/e² = (2/(3π))·f₀·tr Q². Here 2/(3π) = 4π/(6π²): the 1/(24π²) of the four-dimensional heat kernel times the 4π of α = e²/4π. It *multiplies* f₀ tr Q², where tr Q² is 16 or 32 by reading (§9) and f₀ is free.
- **On the fine-structure pages** (`alpha-em-derivation-open-problems`, reported by session_01EucfRqUgHj8WssG2gQj3in): 2/(3π) = b₁/Area = 2g/(4π(g − 1)) at g = 4, i.e. the number of harmonic 1-forms of Bring's surface over its Gauss–Bonnet area. It is an *additive* term in 1/α = q[9][10] + 2/(3π) + …, read as a photon zero-mode shift under `conj:photon-ir-zero-mode-bring`.
- **Verdict.** Different origins, and different roles (a factor against a summand). No link is claimed; the agreement of the numbers is not evidence of one.


## 12. Separate question for the card

The M or M ⊕ M* question (§9, the factor 2 in tr Q²) is a separate owner question. Option 2 does not need it.

## 13. Decision (owner card, 2027-01-02) and what was applied

The owner chose **Option 2, "Correct the pages (Recommended)"**: *"The action stays. Seven or eight pages point to the spectral action instead. No number or definition changes. The checker reads the edited pages before it lands."* It is recorded in `docs/coordination/owner-rulings.md`.

**Applied in this PR (§0c):** categorical-action-vs-chern-simons, chern-simons-as-knot-invariant, physicist-translation (the display loses its Yang–Mills term; g is no longer said to be fixed by the theory; G is tied to the gravity summand, N28), instanton-intro, weak-mixing-angle-what-is-missing, and skein-binding-lagrangian-derivation (part 2).

**Unchanged and open, as the coordinator told the owner:** instanton-on-shell, wavefront-propagation, reidemeister-action-table and reidemeister-action-reading. **Not here:** hadron-q-self-correction goes with PR #22783.

**Option 1 (the quartic action) is not adopted.** Its Lean (`QuarticActionMasslessDirection.lean`) moved to PR #22803, where it serves the research on the Yang–Mills gap. §§0–12 stay as the record of the proposal.

## 14. Prepared card: instanton-on-shell (separate question)

**Decision.** `instanton-on-shell` writes ‖F_∇‖² = c₂(A) + 2‖F_∇⁻‖², then "reducing the gauge sector to the topological term 𝒟_∇² = c₂(A)", and 𝓛_q|_instanton = c₂(A) + ψ*⊗𝒟_∇ψ. That identifies 𝒟_∇² with ‖F‖², a quantity quadratic in the curvature. `prop:qou-canonical-action` says 𝒟² is linear in the curvature and that the first curvature-squared term is in 𝒟⁴. The two cannot both stand as written.

- **Option (a): state the Yang–Mills functional as its own object.** The page would speak of ‖F_∇‖² (the functional of `instanton-intro` and `categorical-self-duality`), not of 𝒟_∇², and drop "𝓛_q|_instanton = c₂(A) + …".
  - Cost: one page, and wavefront-propagation, which cites it.
  - Risk: none to numbers.
  - Commits to: the instanton section being about a functional outside the canonical action.
- **Option (b): keep the identification as a named reading.** The page keeps 𝒟_∇² = c₂(A) on instantons, marked as a reading that holds only if 𝒟² is read through a Clifford action (none is defined on 𝒟_∇; bean qou-nt09).
  - Cost: one sentence.
  - Risk: it keeps a statement that contradicts `prop:qou-canonical-action` unless the reading is made precise.
  - Commits to: a new named reading.
- **Default (no answer):** the page stays as it is, flagged open.
- **Recommendation (my judgement): (a).** It removes the contradiction without a new reading, and `instanton-intro` already states the functional separately after this PR.
