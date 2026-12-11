import QOU.BraidsAndKnots.ConfinedParticle
import QOU.BraidsAndKnots.ElectronShell
import QOU.BraidsAndKnots.DressedParticle
import QOU.Confinement.ConfinementSDP

/-!
# Shell-Closure Stability

Along the dressing chain `P_bare → P^(1) → ⋯ → P^(Z_max)` in the confinement
category, the Frobenius stability index `σ_F(P, q) := n_target · u₀*(P, q)` is
non-decreasing under dual-feasible cabling lifts (Claim 1). Its marginal
increment `Δσ_F(Z) = σ_F(P^(Z), q) − σ_F(P^(Z-1), q)` attains strict local
maxima at categorical shell closures without violating cumulative monotonicity
of `σ_F`, and at noble-gas closures the active dual support satisfies
`μ(S_Z, q) ≥ 2` (Claim 2). Any outgoing one-step dressing from a closed shell
must simultaneously break `μ ≥ 2` tight dual blocks, facing an energetic
barrier `μ · ΔE_shell ≥ 2 · ΔE_shell` (Claim 3).

## Structural Proof Audit Notes (`12zf`, `qou-x60n`, `qou-z9ws`)

1. **Non-trivial `ℝ` order (`2026-09-02`):** `HasFrobeniusStability.sigma` takes
   values in `ℝ` (as an SDP dual objective) rather than installing a fabricated
   order on `R_q = ℤ[q, q⁻¹]`.
2. **Elimination of vacuous `D = D` instance and self-assuming projection
   (`2026-11-28`):**
   - `isOneStepDressing` strictly increments `nElectrons` (`isOneStepDressing_irrefl`)
     and increments total cabled strand count (`isOneStepDressing_cabling_succ`),
     so a reflexive `isOneStepDressing D D` premise was impossible (`False`).
   - `ShellClosureMonotone` now carries the explicit dual-lift witness
     `(nTarget, u0Prev, u0Next)` with `0 ≤ nTarget`, objective factorisations
     `σ_F(D_prev) = nTarget * u0Prev` and `σ_F(D) = nTarget * u0Next`, and shadow-price
     relaxation `u0Prev ≤ u0Next`, from which `shell_closure_monotone` derives
     `σ_F(D_prev) ≤ σ_F(D)` via `mul_le_mul_of_nonneg_left`.
   - `dualLift_zero_multiplier_iff` and `dualLift_positive_multiplier_tightens`
     formalise the exact matrix/ordered-group scope note in
     `prf:shell-closure-stability` Step 1 (`u_new = 0` requires `u₀ I ≤ T_new`,
     while adding a positive semidefinite term `0 ≤ P_new` tightens `A + P_new ≤ 0`).

## References

- [prop:shell-closure-stability]
- [prf:shell-closure-stability]
- [def:dressed-particle]
- [def:electron-shell]
- [prop:confinement-sdp]
- [boyd-vandenberghe-2004] §5.6
-/

namespace QOU.BraidKnot

open QOU.Archimedean

/-- Frobenius stability data — class-supplied evaluation of the real-valued SDP
dual objective `σ_F(D, q) = n_target · u₀*(D, q)` at parameter `q : R_q`. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability
class HasFrobeniusStability (D : DressedParticle) where
  /-- The real-valued Frobenius stability index `σ_F(D, q)`. -/
  sigma : R_q → ℝ

/-- Frobenius stability accessor backed by `HasFrobeniusStability`. -/
def frobeniusStability (D : DressedParticle) [h : HasFrobeniusStability D]
    (q : R_q) : ℝ :=
  h.sigma q

/-- Marginal Frobenius stability increment `Δσ_F = σ_F(D, q) − σ_F(D_prev, q)`. -/
def marginalStabilityGain (D_prev D : DressedParticle)
    [HasFrobeniusStability D_prev] [HasFrobeniusStability D] (q : R_q) : ℝ :=
  frobeniusStability D q - frobeniusStability D_prev q

/-- One-step electron dressing predicate: `D` shares the bare nuclear core of
`D_prev` and carries exactly one additional electron. -/
-- Ref: [leitner2026] braids-and-knots/dressed-particle
def isOneStepDressing (D_prev D : DressedParticle) : Prop :=
  D_prev.bare = D.bare ∧
  D.shell.nElectrons = D_prev.shell.nElectrons + 1

/-- A one-step dressing is strictly irreflexive (`Z ≠ Z + 1`). -/
theorem isOneStepDressing_irrefl (D : DressedParticle) :
    ¬ isOneStepDressing D D := by
  intro ⟨_, hZ⟩
  omega

/-- A one-step dressing increments the total cabled Hecke strand count `A + Z`
by exactly one strand (`H_{A+Z-1}(q) ↪ H_{A+Z}(q)`). -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability-proof
theorem isOneStepDressing_cabling_succ (D_prev D : DressedParticle)
    (h : isOneStepDressing D_prev D) :
    D.shell.nStrandsTotal = D_prev.shell.nStrandsTotal + 1 := by
  rcases h with ⟨hbare, hZ⟩
  rw [D.shell.cabling, D_prev.shell.cabling, D.shell_on_bare, D_prev.shell_on_bare,
    ← hbare, hZ]
  omega

/-! ## §1  Claim (1) — Dual-lift relaxation and monotone non-decrease -/

/-- Ordered-group formalisation of the Step 1 scope note in
`prf:shell-closure-stability`: on a newly opened Wedderburn block, setting the
new dual multiplier contribution to `0` satisfies `u0_id + 0 - tNew ≤ 0` if and
only if the block-domination bound `u0_id ≤ tNew` holds. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability-proof
theorem dualLift_zero_multiplier_iff {M : Type*} [AddCommGroup M] [PartialOrder M]
    [IsOrderedAddMonoid M] (u0_id tNew : M) :
    u0_id + 0 - tNew ≤ 0 ↔ u0_id ≤ tNew := by
  rw [add_zero, sub_nonpos]

/-- Ordered-group formalisation of why positive multipliers tighten rather than
relax the dual LMI `A + pNew ≤ 0`: if `0 ≤ pNew` and `aBlock + pNew ≤ 0`, then
`aBlock ≤ 0` was already satisfied at `pNew = 0`. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability-proof
theorem dualLift_positive_multiplier_tightens {M : Type*} [AddCommGroup M]
    [PartialOrder M] [IsOrderedAddMonoid M] (aBlock pNew : M)
    (hp : 0 ≤ pNew) (hfeas : aBlock + pNew ≤ 0) :
    aBlock ≤ 0 := by
  calc
    aBlock = aBlock + 0 := (add_zero aBlock).symm
    _ ≤ aBlock + pNew := add_le_add_left hp aBlock
    _ ≤ 0 := hfeas

/-- **Shell-closure dual-lift monotonicity witness (`Pattern 4`).**

Packages the conditional Step 1 SDP dual-lift data for a specific one-step
dressing `D_prev → D` at parameter `q`: non-negative normalisation target
`nTarget`, optimal dual shadow prices `u0Prev` and `u0Next` realising
`σ_F = nTarget · u₀*`, and shadow-price non-decrease `u0Prev ≤ u0Next` from
feasibility of the lifted dual point under block domination. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability
-- Ref: [boyd-vandenberghe-2004] §5.6
class ShellClosureMonotone
    (D_prev D : DressedParticle)
    [HasFrobeniusStability D_prev] [HasFrobeniusStability D]
    (q : R_q)
    (_h : isOneStepDressing D_prev D) where
  /-- Normalisation target `n_target ≥ 0` of the confinement SDP. -/
  nTarget : ℝ
  /-- Optimal dual shadow price `u₀*(D_prev, q)` before dressing. -/
  u0Prev : ℝ
  /-- Optimal dual shadow price `u₀*(D, q)` after one-step dressing. -/
  u0Next : ℝ
  /-- Non-negativity of the trace normalisation target. -/
  nTarget_nonneg : 0 ≤ nTarget
  /-- Dual objective representation at `D_prev`. -/
  sigma_prev_eq : frobeniusStability D_prev q = nTarget * u0Prev
  /-- Dual objective representation at `D`. -/
  sigma_next_eq : frobeniusStability D q = nTarget * u0Next
  /-- Dual-relaxation inequality `u₀*(D_prev, q) ≤ u₀*(D, q)` induced by a
      feasible dual lift into the `(A + Z)`-strand SDP. -/
  dual_lift_shadow_le : u0Prev ≤ u0Next

/-- **Shell-closure stability, claim (1) — monotone non-decrease.**
Derived from the dual objective factorisation `σ_F = n_target · u₀*`,
`0 ≤ n_target`, and shadow-price relaxation `u0Prev ≤ u0Next`. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability
-- Ref: [boyd-vandenberghe-2004] §5.6
theorem shell_closure_monotone
    (D_prev D : DressedParticle)
    [HasFrobeniusStability D_prev] [HasFrobeniusStability D]
    (q : R_q)
    (h : isOneStepDressing D_prev D)
    (hi : ShellClosureMonotone D_prev D q h) :
    frobeniusStability D_prev q ≤ frobeniusStability D q := by
  rw [hi.sigma_prev_eq, hi.sigma_next_eq]
  exact mul_le_mul_of_nonneg_left hi.dual_lift_shadow_le hi.nTarget_nonneg

/-- Non-negativity of the marginal stability gain `Δσ_F ≥ 0` under a dual-lift
witness `ShellClosureMonotone`. -/
theorem marginalStabilityGain_nonneg
    (D_prev D : DressedParticle)
    [HasFrobeniusStability D_prev] [HasFrobeniusStability D]
    (q : R_q)
    (h : isOneStepDressing D_prev D)
    (hi : ShellClosureMonotone D_prev D q h) :
    0 ≤ marginalStabilityGain D_prev D q :=
  sub_nonneg.mpr (shell_closure_monotone D_prev D q h hi)

/-- Two-step dressing chain telescoping and monotonicity:
`σ_F(D₂) − σ_F(D₀) = Δσ_F(D₀, D₁) + Δσ_F(D₁, D₂)` and `σ_F(D₀) ≤ σ_F(D₂)`. -/
theorem shell_closure_two_step_chain
    (D₀ D₁ D₂ : DressedParticle)
    [HasFrobeniusStability D₀] [HasFrobeniusStability D₁] [HasFrobeniusStability D₂]
    (q : R_q)
    (h01 : isOneStepDressing D₀ D₁) (h12 : isOneStepDressing D₁ D₂)
    (hi01 : ShellClosureMonotone D₀ D₁ q h01)
    (hi12 : ShellClosureMonotone D₁ D₂ q h12) :
    frobeniusStability D₂ q - frobeniusStability D₀ q =
      marginalStabilityGain D₀ D₁ q + marginalStabilityGain D₁ D₂ q ∧
    frobeniusStability D₀ q ≤ frobeniusStability D₂ q := by
  refine ⟨?_, le_trans (shell_closure_monotone D₀ D₁ q h01 hi01)
    (shell_closure_monotone D₁ D₂ q h12 hi12)⟩
  unfold marginalStabilityGain
  ring

/-! ## §2  Claim (2) — Marginal gain peaks and noble-gas multiplicity -/

/-- Compatibility of strict local maxima of the marginal gain `Δσ_F` with
cumulative monotonicity of `σ_F`: whenever pre-closure, closure, and post-closure
increments satisfy `0 ≤ Δ_prev < Δ_close` and `0 ≤ Δ_post < Δ_close`, the
cumulative stability sequence `σ₀ ≤ σ₁ < σ₂ ≤ σ₃` stays monotone while its
discrete derivative peaks strictly at the closure step. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability
theorem marginalPeak_compatible_with_monotone
    (s0 s1 s2 s3 : ℝ)
    (hprev_nonneg : 0 ≤ s1 - s0)
    (hpost_nonneg : 0 ≤ s3 - s2)
    (hpeak_left : s1 - s0 < s2 - s1)
    (hpeak_right : s3 - s2 < s2 - s1) :
    s0 ≤ s1 ∧ s1 < s2 ∧ s2 ≤ s3 ∧ (s3 - 2 * s2 + s1 < 0) := by
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- **Shell-closure stability, claim (2) — noble-gas multiplicity.**
At `Z ∈ nobleGasMagic`, the binding multiplicity satisfies `μ(S, q) ≥ 2`,
placing the closed shell in the multi-operator SDP regime. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability
theorem shell_closure_noble_multiplicity
    (D : DressedParticle) [HasBindingMultiplicity D.shell] (q : R_q)
    (h : D.shell.nElectrons ∈ nobleGasMagic)
    [NobleGasMultiOperator D.shell q h] :
    bindingMultiplicity D.shell q ≥ 2 :=
  noble_gas_multi_operator D.shell q h

/-! ## §3  Claim (3) — Multi-block terminality barrier -/

/-- **Multi-block energetic barrier at shell closure (`prf:shell-closure-stability`
Step 3):** breaking `μ(S, q) ≥ 2` tight dual blocks simultaneously costs at
least `2 · ΔE_shell`; whenever `2 · ΔE_shell` exceeds the electromagnetic
dressing scale `E_em`, `μ · ΔE_shell` strictly clears `E_em`. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability-proof
theorem shell_closure_terminality_barrier
    (D : DressedParticle) [HasBindingMultiplicity D.shell] (q : R_q)
    (deltaEshell emScale : ℝ)
    (h_noble : D.shell.nElectrons ∈ nobleGasMagic)
    [NobleGasMultiOperator D.shell q h_noble]
    (hdE : 0 ≤ deltaEshell)
    (hbarrier : emScale < 2 * deltaEshell) :
    emScale < (bindingMultiplicity D.shell q : ℝ) * deltaEshell := by
  have hmu_nat : 2 ≤ bindingMultiplicity D.shell q :=
    shell_closure_noble_multiplicity D q h_noble
  have hmu_real : (2 : ℝ) ≤ (bindingMultiplicity D.shell q : ℝ) := by
    exact_mod_cast hmu_nat
  calc
    emScale < 2 * deltaEshell := hbarrier
    _ ≤ (bindingMultiplicity D.shell q : ℝ) * deltaEshell :=
      mul_le_mul_of_nonneg_right hmu_real hdE

/-- **Shell-closure stability, claim (3) — terminality conjunction.**
Combines non-decrease along any admissible one-step outgoing dressing with
multi-operator tightness `μ(S, q) ≥ 2` and strand-count increment. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability
theorem shell_closure_terminality
    (D D' : DressedParticle)
    [HasFrobeniusStability D] [HasFrobeniusStability D']
    [HasBindingMultiplicity D.shell]
    (q : R_q)
    (h_noble : D.shell.nElectrons ∈ nobleGasMagic)
    (h_step : isOneStepDressing D D')
    (hi : ShellClosureMonotone D D' q h_step)
    [NobleGasMultiOperator D.shell q h_noble] :
    frobeniusStability D' q ≥ frobeniusStability D q ∧
    bindingMultiplicity D.shell q ≥ 2 ∧
    D'.shell.nStrandsTotal = D.shell.nStrandsTotal + 1 :=
  ⟨shell_closure_monotone D D' q h_step hi,
   shell_closure_noble_multiplicity D q h_noble,
   isOneStepDressing_cabling_succ D D' h_step⟩

/-! ## §4  Headline theorem -/

/-- **Shell-closure stability (headline).** For a noble-gas-dressed particle,
active-block multiplicity satisfies `μ ≥ 2`. -/
-- Ref: [leitner2026] nuclear-interactions/shell-closure-stability
theorem shell_closure_stability
    (D : DressedParticle) [HasBindingMultiplicity D.shell] (q : R_q)
    (h : D.shell.nElectrons ∈ nobleGasMagic)
    [NobleGasMultiOperator D.shell q h] :
    bindingMultiplicity D.shell q ≥ 2 :=
  shell_closure_noble_multiplicity D q h

/-! ## The dual-lift argument of claim 1, and the statement -/

/-- **Dual lift (claim 1).** The dual problem at the larger step has one constraint
`ok b u₀ u_b` per Wedderburn block `b ∈ new`, the blocks of the smaller step `old` keeping
their constraints (the cost splits as `ι_* T ⊕ T_new`; this is the cost-splitting hypothesis of
claim 1, encoded by using the same predicate `ok` at both steps). If `(u₀, u)` is feasible on the old
blocks and block domination holds, i.e. every newly opened block accepts `u₀` with multiplier
`0`, then the extension of `u` by `0` is feasible at the larger step, so its objective `n u₀`
is at most the optimum `σ_next` of the larger problem. -/
theorem dual_lift_le_optimum {R B : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [DecidableEq B]
    (old new : Finset B) (ok : B → R → R → Prop) (n u0 σnext : R) (u : B → R)
    (hu : ∀ b, 0 ≤ u b) (hold : ∀ b ∈ old, ok b u0 (u b))
    (hdom : ∀ b ∈ new, b ∉ old → ok b u0 0)
    (hopt : ∀ (v0 : R) (v : B → R), (∀ b, 0 ≤ v b) → (∀ b ∈ new, ok b v0 (v b)) →
      n * v0 ≤ σnext) :
    n * u0 ≤ σnext := by
  refine hopt u0 (fun b => if b ∈ old then u b else 0) (fun b => ?_) (fun b hb => ?_)
  · by_cases h : b ∈ old
    · simp only [h, if_true]; exact hu b
    · simp only [h, if_false]; exact le_refl 0
  · by_cases h : b ∈ old
    · simp only [h, if_true]; exact hold b h
    · simp only [h, if_false]; exact hdom b hb h

/-- **Proposition `prop:shell-closure-stability`** (resolving declaration).
(1) Under cost splitting (one constraint predicate `ok` per block, shared by both steps, so the
old blocks keep their constraints: hypothesis `hold`) and block domination (`hdom`), the dual
lift gives `σ_F(P^{(Z-1)}) = n u₀* ≤ σ_F(P^{(Z)})`;
(2) if the increments around a closure index are non-negative and the closure increment
exceeds both neighbours, `σ_F` still rises through the closure while its second difference
there is negative. -/
theorem shell_closure_stability_statement {R B : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] [DecidableEq B] :
    (∀ (old new : Finset B) (ok : B → R → R → Prop) (n u0 σnext : R) (u : B → R),
      (∀ b, 0 ≤ u b) → (∀ b ∈ old, ok b u0 (u b)) → (∀ b ∈ new, b ∉ old → ok b u0 0) →
      (∀ (v0 : R) (v : B → R), (∀ b, 0 ≤ v b) → (∀ b ∈ new, ok b v0 (v b)) →
        n * v0 ≤ σnext) →
      n * u0 ≤ σnext) ∧
    (∀ s0 s1 s2 s3 : R, 0 ≤ s1 - s0 → 0 ≤ s3 - s2 → s1 - s0 < s2 - s1 → s3 - s2 < s2 - s1 →
      s0 ≤ s1 ∧ s1 < s2 ∧ s2 ≤ s3 ∧ s3 - 2 * s2 + s1 < 0) := by
  refine ⟨fun old new ok n u0 σnext u hu hold hdom hopt =>
    dual_lift_le_optimum old new ok n u0 σnext u hu hold hdom hopt, ?_⟩
  intro s0 s1 s2 s3 h1 h2 h3 h4
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

end QOU.BraidKnot
