import QOU.Transcendental.MassTheory.FormCTwoLoopStructure
import QOU.MassTheory.EmPerLoopMeasureConditional
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Fin

/-!
# Form C, hypothesis H-fact: is the per-loop normalisation applied once per loop?

Bean `qou-l4t2`. Audit `docs/audits/2026-12-04-formc-hfact.md`. Follows
`FormCTwoLoopStructure` (part (i): two loops give `a₀² · U⁻¹`). H-fact has two parts:
(1) the step `a₀ ↦ μ₁` (Φ: `channelCount · μ₁ = a₀`) applies once to each independent loop;
(2) `Δ_{B₃}` sits in the graph value, not in a connected part of the measure.

This file adds **no instance or term of `GermPeriodShare`**, no axiom, no change to Form C or
any core definition, and wires nothing into compute. The Φ equation enters only as an
explicit hypothesis `hΦ : channelCount * μ₁ = a₀`. No measured value enters.

## Part (1): the channel share

* `symanzik_basis_invariant`: the graph value `det A = U` does not depend on the basis of
  `H₁` of the graph (a unimodular change `A ↦ Mᵀ A M` keeps `det A`). So the number of
  per-loop factors, `b₁ = rank H₁`, is intrinsic.
* `thetaFlows_card`: the channel labels of the θ graph that are conserved at both vertices
  (Kirchhoff rule, values in a finite abelian group `G`) number `|G|^2 = |G|^{b₁}`.
  Unconstrained edge labels number `|G|^3 = |G|^{#edges}` (`thetaEdgeLabels_card`).
* `const_of_perLoop_invariant`, `perLoop_share`: if the channel weight on `C^L`
  (one channel per loop) is unchanged when the channel of **one** loop is changed
  (per-loop channel symmetry), every channel carries `total / |C|^L`.
* `twoLoop_share_eq_mu1_sq`: with `|C| = channelCount`, `hΦ`, and the channel-summed two-loop
  total `a₀²` (the two Gaussian loops of `twoLoop_plane_factor`), the selected channel is
  `μ₁²`, i.e. the measure factorises (`twoLoop_factorizes_of_perLoop`).
* `diagonal_share`, `diagonal_not_enough`: the corpus ρ (`PerLoopMeasureShadowAssembly`)
  acts on one loop. Applied **diagonally** on two loops (`ρ ⊗ ρ`), it forces only
  `w(++) = w(−−)`, `w(+−) = w(−+)`; then `w(++) = T/2 − w(+−)`, and the share `T/4` holds iff
  the mixed channels weigh the same as the pure ones. A diagonal-symmetric weight with
  share `T/2` exists. So diagonal ρ does not give `μ₁²`: the step needed is per-loop symmetry.

## Part (2): the thermal factor separates

* `reeb_plane_separate`: if the thermal weight `F n` depends only on the Reeb charge `n` and
  the plane Gaussian does not depend on `n`, the charge sum of the normalised two-loop
  integrand is `(1/(4π))² · (Σ' F) / U`: measure `a₀²` times a graph value.
* `separation_iff_charge_independent`: for a plane coefficient `c n` that may depend on the
  charge, `Σ F n · c n = c₀ · Σ F n` for all finitely supported thermal weights iff
  `c n = c₀` for every `n`. The defect `Σ F n (c n − c₀)` is a connected part
  (`chargeDependent_split`).
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCTwoLoopNormalisation

open Real MeasureTheory
open QOU.Archimedean.FormCTwoLoopStructure
open QOU.MassTheory.EmPerLoopMeasureConditional (channelCount channelCount_eq_two)
open QOU.MassTheory.EmTwoLoopMeasureConnected (LoopMeasure Factorizes)

/-! ## Part (1a): the loop number and the graph value are basis-free -/

/-- **Basis independence of the Symanzik determinant.** A change of `H₁`-basis
`A ↦ Mᵀ A M` with `(det M)² = 1` (an integral unimodular change) keeps `det A`. -/
theorem symanzik_basis_invariant {n : Type*} [Fintype n] [DecidableEq n]
    (A M : Matrix n n ℝ) (hM : M.det ^ 2 = 1) :
    (M.transpose * A * M).det = A.det := by
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
  linear_combination A.det * hM

/-! ## Part (1b): channel labels on the θ graph -/

/-- Channel labels on the three edges of the θ graph (all oriented from one vertex to the
other) that are conserved at the vertices: `x₀ + x₁ + x₂ = 0`. -/
def ThetaFlows (G : Type*) [AddCommGroup G] : Type _ :=
  {x : Fin 3 → G // x 0 + x 1 + x 2 = 0}

/-- Conserved labels are fixed by their values on two edges (a basis of `H₁`). -/
def thetaFlowsEquiv (G : Type*) [AddCommGroup G] : ThetaFlows G ≃ G × G where
  toFun x := (x.1 0, x.1 1)
  invFun p := ⟨![p.1, p.2, -(p.1 + p.2)], by show p.1 + p.2 + -(p.1 + p.2) = 0; abel⟩
  left_inv x := by
    obtain ⟨x, hx⟩ := x
    apply Subtype.ext
    funext i
    fin_cases i
    · rfl
    · rfl
    · show -(x 0 + x 1) = x 2
      rw [neg_eq_iff_add_eq_zero, add_comm]
      rw [← hx]; abel
  right_inv p := rfl

instance (G : Type*) [AddCommGroup G] [Fintype G] [DecidableEq G] :
    Fintype (ThetaFlows G) :=
  Fintype.ofEquiv (G × G) (thetaFlowsEquiv G).symm

/-- **Conserved channel labels on θ number `|G|^{b₁} = |G|²`.** -/
theorem thetaFlows_card (G : Type*) [AddCommGroup G] [Fintype G] [DecidableEq G] :
    Fintype.card (ThetaFlows G) = Fintype.card G ^ 2 := by
  rw [Fintype.card_congr (thetaFlowsEquiv G), Fintype.card_prod, sq]

/-- Unconstrained edge labels on θ number `|G|^{#edges} = |G|³`. -/
theorem thetaEdgeLabels_card (G : Type*) [Fintype G] [DecidableEq G] :
    Fintype.card (Fin 3 → G) = Fintype.card G ^ 3 := by
  simp

/-! ## Part (1c): per-loop channel symmetry gives the share `1/|C|^L` -/

/-- **Per-loop invariance forces a constant weight.** If changing the channel of one loop
never changes the weight, the weight is constant on `C^L`. -/
theorem const_of_perLoop_invariant {L : ℕ} {C : Type*} [DecidableEq C] (w : (Fin L → C) → ℝ)
    (hloc : ∀ x i c, w (Function.update x i c) = w x) (x y : Fin L → C) : w x = w y := by
  classical
  have key : ∀ S : Finset (Fin L), w (fun i => if i ∈ S then y i else x i) = w x := by
    intro S
    induction S using Finset.induction_on with
    | empty => simp
    | @insert a S ha ih =>
      have e : (fun i => if i ∈ insert a S then y i else x i) =
          Function.update (fun i => if i ∈ S then y i else x i) a (y a) := by
        funext i
        by_cases hi : i = a
        · subst hi; simp
        · simp [hi]
      rw [e, hloc, ih]
  have h := key Finset.univ
  simp only [Finset.mem_univ, if_true] at h
  exact h.symm

/-- **The share of one channel.** Under per-loop invariance, each of the `|C|^L` channels
carries `total / |C|^L`. -/
theorem perLoop_share {L : ℕ} {C : Type*} [Fintype C] [DecidableEq C]
    (w : (Fin L → C) → ℝ) (hloc : ∀ x i c, w (Function.update x i c) = w x)
    (x : Fin L → C) :
    (Fintype.card C : ℝ) ^ L * w x = ∑ y, w y := by
  rw [Finset.sum_congr rfl (fun y _ => const_of_perLoop_invariant w hloc y x)]
  simp [Finset.sum_const, Finset.card_univ]

/-- **Two loops: the selected channel is `μ₁²`.** Channels per loop: `|C| = channelCount`.
Per-loop symmetry, the Φ equation `channelCount · μ₁ = a₀` (a hypothesis, not an instance),
and the channel-summed total `a₀²` (two Gaussian loops) give `w x = μ₁²`. -/
theorem twoLoop_share_eq_mu1_sq {C : Type*} [Fintype C] [DecidableEq C]
    (hC : (Fintype.card C : ℝ) = channelCount) (μ₁ a₀ : ℝ)
    (hΦ : (channelCount : ℝ) * μ₁ = a₀)
    (w : (Fin 2 → C) → ℝ) (hloc : ∀ x i c, w (Function.update x i c) = w x)
    (htot : ∑ y, w y = a₀ ^ 2) (x : Fin 2 → C) : w x = μ₁ ^ 2 := by
  have h := perLoop_share w hloc x
  rw [htot, hC, channelCount_eq_two] at h
  rw [channelCount_eq_two] at hΦ
  have : (2 : ℝ) ^ 2 * (w x - μ₁ ^ 2) = 0 := by rw [← hΦ] at h; linear_combination h
  have h4 : (2 : ℝ) ^ 2 ≠ 0 := by norm_num
  linear_combination (mul_eq_zero.mp this).resolve_left h4

/-- **(1) under per-loop symmetry: the two-loop measure factorises.** -/
theorem twoLoop_factorizes_of_perLoop {C : Type*} [Fintype C] [DecidableEq C]
    (hC : (Fintype.card C : ℝ) = channelCount) (μ₁ a₀ : ℝ)
    (hΦ : (channelCount : ℝ) * μ₁ = a₀)
    (w : (Fin 2 → C) → ℝ) (hloc : ∀ x i c, w (Function.update x i c) = w x)
    (htot : ∑ y, w y = a₀ ^ 2) (x : Fin 2 → C) :
    Factorizes (LoopMeasure.mk μ₁ (w x)) :=
  twoLoop_share_eq_mu1_sq hC μ₁ a₀ hΦ w hloc htot x

/-- The same with the Gaussian total from `twoLoop_plane_factor` (`a₀ = 1/(4π)`): with
`μ₁ = 1/(8π)` the selected channel of the normalised two-loop θ integral is `μ₁² / U`. -/
theorem theta_selected_channel {C : Type*} [Fintype C] [DecidableEq C]
    (hC : (Fintype.card C : ℝ) = channelCount) {t₁ t₂ t₃ : ℝ}
    (h₁ : 0 < t₁ + t₃) (hU : 0 < (t₁ + t₃) * (t₂ + t₃) - t₃ ^ 2)
    (w : (Fin 2 → C) → ℝ) (hloc : ∀ x i c, w (Function.update x i c) = w x)
    (htot : ∑ y, w y = ((1 / (2 * π)) ^ 2 *
        ∫ y : ℝ, ∫ x : ℝ, exp (-((t₁ + t₃) * x ^ 2 + 2 * t₃ * x * y + (t₂ + t₃) * y ^ 2))) ^ 2)
    (x : Fin 2 → C) :
    w x = mu1 ^ 2 * (1 / (t₁ * t₂ + t₁ * t₃ + t₂ * t₃)) := by
  have hU' : 0 < t₁ * t₂ + t₁ * t₃ + t₂ * t₃ := by rw [← theta_symanzik]; exact hU
  rw [twoLoop_plane_factor h₁ hU, theta_symanzik] at htot
  set U := t₁ * t₂ + t₁ * t₃ + t₂ * t₃
  -- rescale the weight by `U` and apply the share theorem with `a₀ = 1/(4π)`.
  have hloc' : ∀ x i c, (fun z => w z * U) (Function.update x i c) = (fun z => w z * U) x := by
    intro x i c; simp only [hloc]
  have htot' : ∑ y, (fun z => w z * U) y = (1 / (4 * π)) ^ 2 := by
    simp only
    rw [← Finset.sum_mul, htot]; field_simp
  have hΦ : (channelCount : ℝ) * mu1 = 1 / (4 * π) := by
    rw [channelCount_eq_two]; unfold mu1; field_simp; ring
  have h := twoLoop_share_eq_mu1_sq hC mu1 (1 / (4 * π)) hΦ (fun z => w z * U) hloc' htot' x
  simp only at h
  field_simp
  linear_combination h

/-- **Diagonal ρ only.** On two loops with channels `Bool` (`true` = holomorphic), a weight
invariant under flipping **both** channels at once satisfies `w(tt) = T/2 − w(tf)`. -/
theorem diagonal_share (w : Bool → Bool → ℝ) (hdiag : ∀ a b, w (!a) (!b) = w a b) :
    w true true = (w true true + w true false + w false true + w false false) / 2 -
      w true false := by
  have h1 := hdiag true true
  have h2 := hdiag true false
  simp only [Bool.not_true, Bool.not_false] at h1 h2
  linear_combination (-1 / 2 : ℝ) * h1 - (1 / 2 : ℝ) * h2

/-- Under diagonal ρ, the share `T/4` holds iff the mixed channel weighs as the pure one. -/
theorem diagonal_quarter_iff (w : Bool → Bool → ℝ) (hdiag : ∀ a b, w (!a) (!b) = w a b) :
    w true true = (w true true + w true false + w false true + w false false) / 4 ↔
      w true false = w true true := by
  have h1 := hdiag true true
  have h2 := hdiag true false
  simp only [Bool.not_true, Bool.not_false] at h1 h2
  constructor
  · intro h; linear_combination (-2 : ℝ) * h - (1 / 2 : ℝ) * h1 - (1 / 2 : ℝ) * h2
  · intro h; linear_combination (-1 / 2 : ℝ) * h - (1 / 4 : ℝ) * h1 - (1 / 4 : ℝ) * h2

/-- **Diagonal ρ does not force `μ₁²`.** A nonnegative diagonal-invariant weight on the four
two-loop channels with selected share `T/2`, not `T/4`. -/
theorem diagonal_not_enough :
    ∃ w : Bool → Bool → ℝ, (∀ a b, 0 ≤ w a b) ∧ (∀ a b, w (!a) (!b) = w a b) ∧
      w true true = (w true true + w true false + w false true + w false false) / 2 ∧
      w true true ≠ (w true true + w true false + w false true + w false false) / 4 := by
  refine ⟨fun a b => if a = b then 1 else 0, ?_, ?_, ?_, ?_⟩
  · intro a b; dsimp only; split_ifs <;> norm_num
  · intro a b; cases a <;> cases b <;> simp
  · norm_num
  · norm_num

/-! ## Part (2): the Reeb–charge factor separates from the plane Gaussian -/

/-- **Separation.** If the thermal weight `F n` depends only on the Reeb charge `n`, the
charge sum of (normalised two-loop plane Gaussian) × `F n` is `a₀² · (Σ' F) / U`:
the measure `a₀² = (1/(4π))²` times a graph value that carries all of the thermal content. -/
theorem reeb_plane_separate (F : ℕ → ℝ) {a b c : ℝ} (ha : 0 < a) (hD : 0 < a * c - b ^ 2) :
    ∑' n, F n * ((1 / (2 * π)) ^ 2 *
        ∫ y : ℝ, ∫ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2))) ^ 2 =
      (1 / (4 * π)) ^ 2 * ((∑' n, F n) * (1 / (a * c - b ^ 2))) := by
  rw [twoLoop_plane_factor ha hD, tsum_mul_right]
  ring

/-- **A charge-dependent plane coefficient splits into product + connected.** -/
theorem chargeDependent_split (s : Finset ℕ) (F c : ℕ → ℝ) (c₀ : ℝ) :
    ∑ n ∈ s, F n * c n = c₀ * ∑ n ∈ s, F n + ∑ n ∈ s, F n * (c n - c₀) := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun n _ => by ring)

/-- **Separation holds for every thermal weight iff the plane coefficient is
charge-independent.** -/
theorem separation_iff_charge_independent (c : ℕ → ℝ) (c₀ : ℝ) :
    (∀ (s : Finset ℕ) (F : ℕ → ℝ), ∑ n ∈ s, F n * c n = c₀ * ∑ n ∈ s, F n) ↔
      ∀ n, c n = c₀ := by
  constructor
  · intro h n
    have := h {n} (fun _ => 1)
    simpa using this
  · intro h s F
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun n _ => by rw [h n]; ring)

end FormCTwoLoopNormalisation
end QOU.Archimedean
