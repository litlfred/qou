# Preregistration: the β⁻ electron as an excited state held up by the quantum pressure (pass 4)

Issue #12625. The owner chose "Yes: model, Lean, second anchor" on a card, 2026-12-07 01:29Z. Owner seeds (verbatim, 01:25 to 01:29Z): *"The ride one should come from the Dirac operator"*; *"It's what's gone up the tower that wants to come back down"*; *"the rate at which it comes down should be related to the quantum pressure … a result of the pressure not being zero"*; *"we can divide by the pressure and then we've got a way to get the rate of decay"*; *"The electron has been put into an excited state … by being raised a degree. It wants to come down"*; *"We need to figure out what was the operation that put the electron there. There was a gamma gamma interaction or derivative one and there is a particle that's involved and a vertex operation"*.

Written and pushed before `probe.py` exists. Scope (a), Conditional, nothing wired. Comparison target only: F_req = 0.824946708.

## Step 0: the operation that raised the electron (exact, Hecke algebra H₃(q), basis T_w, w ∈ S₃)
Corpus: the pair-production step V = σ₀σ₁⁻¹ = σ₀σ₁ − hσ₀ (`intro-gg-hadron-highlights`), the electron e⁻ = σ₀σ₁σ₀, the neutron core V³.
Compute the expansions of V, V² and V³ in the T_w basis, and the coefficient of T_{σ₀σ₁σ₀} (the electron word) in each.
Predictions (hand algebra while writing, disclosed): V = T₀₁ − hT₀ is a degree-raising part plus −h times a degree-lowering ("derivative") part, which is the Hecke analogue of 𝒟 = q⁻¹∇ + ℏ_q ι_ξ∇. The electron word first appears in V² (two γγ steps) through the mixed term (raise·lower), with coefficient −h. Report the V³ coefficient as found.

## Step 1: the excited representative (exact)
The electron's Hopf class has the minimal 2-braid representative σ₁² and, inside the neutron's B₃, the representative σ₁²σ₂: one positive stabilisation, writhe +1. Class mass is framing-corrected, so it is the same for both (`hopf_class_mass_indep`). Reading under test (H4): the energy released in β⁻ is read on the excited (stabilised) representative before the framing correction, so it carries one framing factor a = q⁻². That is the 𝒟² horizontal weight (pass 3), and the "come down" is the destabilisation. Statement only: H4 is a reading, not a theorem.

## Step 2: pressure in the denominator (exact, Lean `NeutronPressureUnit`)
P = [2] − 2 = (q−1)²/q, P = 0 ⟺ q = 1, and E₀ = m_e·q⁻¹ℏ_q/P. No new prediction.

## Step 3: second anchor (scored, comparison only)
Variants: F = q⁻²(1 + κP)-type closed forms with κ ∈ {1, 3/2, 2}, namely q⁻²([2]/2)², q⁻²([2]/2)³ and q⁻²(q²+q⁻²)/2 (product, cubic and composed). Plus q⁻² alone.
- (a) The bound β⁻ table (1009 transitions; `computations/probes/vertex_variants_impact` method): mean and median errors for each variant.
- (b) τ_n phase-space sensitivity: d ln f / d ln Δ, and the relative τ_n shift implied by each variant's Δ = m_n − m_p (no-Coulomb Fermi integral, as in the weak-vertex audit).
Predictions: (a) the variants differ by less than 0.5 percentage points in the β⁻ median (binding-dominated at about 82 %), so this anchor **cannot** discriminate κ. (b) τ_n reads Δ, the same datum as m_n, so it is **not independent**: it reorders the variants exactly as m_n does. So no independent anchor in the corpus separates κ = 1, 3/2, 2. If confirmed, the honest outcome is that the neutron gives one constraint (κ ≈ 1.50) and the model must be derived, not selected.

Failure of any prediction is reported as found.
