# The coupling as the second variation of the minimised action (qou-vwl3, part 3)

Owner, 2027-01-02, relayed by swarm manager #2: *"keep pushing the tetrahedra w/ stoke and the minimization of the categorcial action"*. Changed question: do not count cells; ask for the response of the minimised action to the boundary holonomy.

## 1. Rule (committed before any value)

- **Definition of K.** Take a stationary point of the action. Remove the interior variables by stationarity. What is left, S(u), depends only on the boundary holonomy u. K is its second derivative at u = 0: S(u) = S(0) + ½ K u² + …. For a U(1) holonomy, 1/α would be K in the normalisation of the action. No other use of K is made.
- **Scalar Schur complement.** For a quadratic form in a boundary variable b and an interior variable i, eliminating i at the minimum gives K = K_bb − K_bi K_ii⁻¹ K_ib. This is algebra over a commutative ring and is proved in Lean. The block (matrix) version is standard and is cited, not re-proved.
- **"No free factor" means both of the following.** (i) The axioms fix the overall unit of the action. (ii) The axioms fix the normalisation of the U(1) generator whose holonomy is u. Either one left open is a free factor, and the verdict is then "the axioms give ratios of couplings, not α".
- **What would change the verdict.** A corpus result fixing (i) and (ii) for the categorical action. Evaluating K once is allowed only if both are fixed.
- **Forbidden.** Choosing a normaliser or prefactor by comparing with 137. K for the figure-eight (order 1 in these units) is quoted, not tuned.

## 2. (a) Triangulated piece: the algebraic core is proved

[`MinimisedActionSchur.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/MinimisedActionSchur.lean): lean-direct exit 0; axioms `propext`, plus `Quot.sound` for the last three.

- `ordered_telescope`. In any group, not necessarily commutative, the ordered product of the face terms f_k f_{k+1}⁻¹ is f_0 f_n⁻¹. The interior faces cancel in pairs and only the boundary survives. This is the cancellation step of discrete non-abelian Stokes.
- `schur_stationary`, `schur_value`. Eliminating an interior variable at the minimum leaves a form in the boundary variable alone, with coefficient K = K_bb − K_bi² K_ii⁻¹ (the Schur complement). Here K_ii is a unit in a commutative ring.
- `schur_scale`. Multiplying the whole action by c multiplies K by c. So ratios of such Hessians do not depend on c, and each one separately does.
- **Figure-eight, quoted from the corpus** (`figure-eight-leading-complex-volume`): the minimised function is Vol(4₁) + i(√3/4)u², so K = i√3/2 with u = log M². It is the Hessian of the volume of the deformed hyperbolic structure. That volume is a geometric invariant, so K does not change under a 2–3 move (Neumann–Zagier 1985, cited; not re-proved).
- **Not established here:** that the categorical action, restricted to a triangulation, *is* this volume functional. `categorical-action-vs-chern-simons` says that the bulk categorical action does not recover Chern–Simons, so the identification is not made silently.

## 3. (b) The categorical action itself

From `prop:qou-canonical-action`: S_q = q·tr(R_∫) + tr(𝒟²) + ∫_A S(ψ)·𝒟ψ, with tr(𝒟²) = q⁻² tr X² + 2q⁻¹ħ_q tr XY + ħ_q² tr Y², X = ∇ and Y = ι_ξ∇. Vary ∇ by a·ℓ, for ℓ an endomorphism in the L direction.

- **Only tr(𝒟²) has a second variation.** R_∫ is built from ∇_∫ (made from ∫_A and the coproduct), not from ∇, so it does not move. The state term is linear in 𝒟, hence linear in a. The a² coefficient is therefore tr(E²) with E = q⁻¹ℓ + ħ_q ι_ξℓ, so K_L = 2 tr(E²) for general q.
- **Which object is the boundary?** None. The categorical trace closes every strand (ev ∘ (–) ∘ coev), so tr(L_q) has no boundary holonomy to hold fixed. The only open strands are those of the state ψ and of ∫_A. A minimised S(u) in the coordinator's sense is not defined for tr(L_q) without adding a boundary by hand, which would be a named choice.
- **Free factor 1: the generator.** K(sℓ) = s² K(ℓ). Nothing in the corpus fixes the scale of the L generator: a search for a charge lattice, charge quantisation or a normalised U(1) generator found none. A normalisation by "the electron has charge 1" would import the thing being computed.
- ~~**Free factor 2: the unit of the action.**~~ *(Withdrawn in §6: `volume-form-stationary` is about a different action.)* `volume-form-stationary`, items 3 and 5: multiplying the action by a unit changes no stationarity condition, and the laws fix the action only up to a unit multiple. The coefficient 1 in S_q = tr(L_q) is therefore a convention as far as stationarity goes. The scale λ of ∫_A (`qou-canonical-action-scale`) does *not* enter K_L, because tr is built from the duality alone. It rescales only the state term.
- **Decoupling.** At second order the L direction couples to a V or W direction through 2 tr(E_L E_V). It decouples exactly when the trace pairing makes them orthogonal. This is not settled here. If it holds, K_L still carries free factors 1 and 2, in agreement with the claim session_01EucfRm6QEdDzqJjxFoTDu5 is proving about the crossing of L.
- **Not a Yang–Mills term.** tr(𝒟²) is linear in curvature (`prop:qou-canonical-action`). The first F² term is q⁻⁴ tr X⁴, in tr(𝒟⁴), which S_q does not contain. So K_L is quadratic in the connection variation without being a curvature-squared coupling.

## 4. Verdict

(c) is not reached: K_L has two free factors, the scale of the generator and the unit of the action. So the honest result is the one the rule names: **the axioms give ratios of couplings, not α.** Ratios of two directions' K at the same point do not depend on the unit of the action (`schur_scale`). They still depend on the relative normalisation of the two generators. No value was compared with 137.

## 5. The twist by θ·a, following the coordinator's first pass (checked 2027-01-02)

Set-up: `module-connection-twist` item 4 gives 𝒟 → 𝒟 + hθr, with h = 1 − q⁻¹ and r right multiplication by ι(a). The action is tr 𝒟² + λ⟨ψ, 𝒟ψ⟩, with λ the scale of ∫_A. Lean: [`TwistedActionContactTerm.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/TwistedActionContactTerm.lean) (exit 0; standard axioms only).

1. **The expansion, S(θ) = c + h(2d + λJ)θ + h²tθ².** Here d = tr(𝒟r), t = tr r² and J = ⟨ψ, rψ⟩. Correct; `trace_sq_expand` proves it for any cyclic additive trace.
2. **The stationary value, c − (2d + λJ)²/(4t).** Correct (`quadratic_stationary`, `quadratic_value`; 2 and t units). The factor h cancels, and so does the scale of the one-form (`square_over_square`). The part quadratic in the charge is −λ²J²/(4t); λ does *not* cancel. **Addition to the first pass:** the same value contains −λ d J/t and −d²/t, so it is a pure J² term only when tr(𝒟r) = 0 at the background. This is also a Schur complement (§2) with θ as the interior variable and J as its source.
3. **tr Q = 0 and tr Q² = 16 on three generations of 1 ⊕ 10 ⊕ 5̄.** Correct, with ordinary multiplicities (`sm_charge_sums`). **Caveats:**
   - S2 fixes only the number three; the multiplets are S1.
   - A categorical trace weights each simple by its quantum dimension. It would give a q-dependent value, and Q = T₃ + Y is not an intertwiner of the q-deformed doublet. Which trace applies is not settled, so 16 is a q = 1 statement.
   - Reading the contact coefficient as α, as e², or as e²/4π is a further convention. Whether E is M or M ⊕ M* is a choice.
   - No value was compared with a measured coupling.
4. **Contact term: tr 𝒟² has no curvature-squared term.** Correct per `prop:qou-canonical-action` and `dirac-power-expansion-action-terms` item 2. **But the book is not consistent on this:** `categorical-action-vs-chern-simons` says the archimedean image of tr(L_q) is "the sum of the Einstein–Hilbert, Yang–Mills, and Dirac actions", and `instanton-intro` speaks of "the Yang–Mills term attached to the canonical action". This is an owner question; no page was edited.
5. **Second order in θ of tr 𝒟⁴: h²(6 tr(𝒟²r²) + tr([𝒟, r]²)).** Correct. It equals h²(4 tr(𝒟²r²) + 2 tr(𝒟r𝒟r)) (`fourth_power_words`), the same weights as the corpus's traced fourth power (`dirac-power-expansion` item 3). The Chamseddine–Connes comparison is cited in the corpus (`chamseddine-connes-1997`), but the paper is not held in `library/`, so it was not checked against its text.

**Answers to the coordinator's questions.**
- **(i) Is λ = 1 forced?** No. `qou-canonical-action-scale` leaves λ free. The O_q(SU(2)) model fixes h(1) = 1 as part of its data (`comodule-universe` item 1), which is a property of that model, not an axiom. The normalisation of ψ is not forced either, and J² scales as the fourth power of it.
- **(ii) Is E = M forced?** Not derived. The state term pairs through the antipode S(ψ), so the dual enters somewhere; which module is twisted is a choice.
- **(iii) Does the tetrahedral K equal tr(r²)?** Both are Schur complements, but they are responses of different things: the charge of a state here, the boundary holonomy of a cusp there. No identification is made.
- **(iv) No propagating photon at second order?** True of tr 𝒟² alone, and the book says so itself in two places. But it contradicts the archimedean reading quoted in item 4 of this section.

## 6. Correction (2027-01-02, after the independent read of PR #22791)

- **§3 free factor 2 ("the unit of the action") is withdrawn.** It cited `volume-form-stationary` items 3 and 5. That page is about the form of a strand evaluated at a point, not about 𝔖_q. In 𝔖_q the coefficients are fixed by the definition: q on the gravity summand, 1 on tr(𝒟²), and 1 on the state coupling. The page that does treat a rescaling, `qou-canonical-action-scale`, says the action is not unique up to a scalar. So no overall unit of 𝔖_q is free, and K_L = 2 tr(E²) carries its coefficient as defined.
- **What still stands.**
  - Free factor 1, the scale of the generator ℓ, with K ∝ s².
  - The absence of a boundary.
  - In the twisted contact term of §5, the free scale λ of ∫_A.
  - So the verdict "the axioms give ratios of couplings, not α" stands on free factor 1 and on λ, not on an overall unit.
- **`schur_scale` (§2) is unaffected.** It is algebra about a rescaled form, not a claim that 𝔖_q can be rescaled.
