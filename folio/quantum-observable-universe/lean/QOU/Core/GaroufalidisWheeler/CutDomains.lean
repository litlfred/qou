/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QCalculus.GaroufalidisWheelerSlash
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.ReImTopology
import Mathlib.Topology.Algebra.Order.Archimedean

set_option autoImplicit false

/-!
# The action of `SL(2, ℤ)` on `(z, τ)`, and the cut planes

`γ(z, τ) = (z/(cτ + d), (aτ + b)/(cτ + d))` (`moebius`), the points with `τ` not real (`offReal`), the cut plane `C_γ` (`cutDom`), and
the larger set of the `τ` that are not real with `cτ + d ≤ 0` (`halfDom`). On `halfDom` the factor `cτ + d` is not zero.

-- Ref: [garoufalidis-wheeler-modular] §1.3.
-/

open MatrixGroups
open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul entries_det)

namespace MeroRing

/-- `γ (z, τ) = (z / (cτ + d), (aτ + b) / (cτ + d))`. -/
noncomputable def moebius (γ : SL(2, ℤ)) (p : ℂ × ℂ) : ℂ × ℂ := (p.1 / jfac γ p.2, actT γ p.2)

/-- `ℂ × (ℂ ∖ ℝ)`. -/
def offReal : Set (ℂ × ℂ) := {p | p.2.im ≠ 0}

/-- `ℂ × (ℂ ∖ {x real : c x + d ≤ 0})`. -/
def halfDom (γ : SL(2, ℤ)) : Set (ℂ × ℂ) := {p | p.2.im ≠ 0 ∨ 0 < (γ 1 0 : ℝ) * p.2.re + γ 1 1}

theorem offReal_subset (γ : SL(2, ℤ)) : offReal ⊆ halfDom γ := fun _ h => Or.inl h

theorem jfac_ne {γ : SL(2, ℤ)} {p : ℂ × ℂ} (h : p ∈ halfDom γ) : jfac γ p.2 ≠ 0 := by
  intro h0
  have e1 : (γ 1 0 : ℝ) * p.2.re + γ 1 1 = 0 := by simpa [jfac] using congrArg Complex.re h0
  have e2 : (γ 1 0 : ℝ) * p.2.im = 0 := by simpa [jfac] using congrArg Complex.im h0
  rcases h with h | h
  · have c0 : (γ 1 0 : ℝ) = 0 := (mul_eq_zero.1 e2).resolve_right h
    rw [c0, zero_mul, zero_add] at e1
    have hd := QOU.QCalculus.GaroufalidisWheelerSlash.entries_det γ
    rw [show γ 1 0 = 0 by exact_mod_cast c0, show γ 1 1 = 0 by exact_mod_cast e1] at hd
    simp at hd
  · exact h.ne' e1

theorem jfac_one (τ : ℂ) : jfac (1 : SL(2, ℤ)) τ = 1 := by simp [jfac]

theorem moebius_one (p : ℂ × ℂ) : moebius 1 p = p := by simp [moebius, actT, nfac, jfac_one]

theorem moebius_mul (a b : SL(2, ℤ)) {p : ℂ × ℂ} (h : jfac b p.2 ≠ 0) : moebius (a * b) p = moebius a (moebius b p) := by
  refine Prod.ext ?_ (actT_mul a b h)
  change p.1 / jfac (a * b) p.2 = p.1 / jfac b p.2 / jfac a (actT b p.2)
  rw [jfac_mul a b h, div_div, mul_comm]

theorem jfac_inv_moebius (γ : SL(2, ℤ)) {τ : ℂ} (h : jfac γ τ ≠ 0) : jfac γ⁻¹ (actT γ τ) * jfac γ τ = 1 := by
  rw [← jfac_mul _ _ h, inv_mul_cancel, jfac_one]

theorem im_actT (γ : SL(2, ℤ)) (τ : ℂ) : (actT γ τ).im * Complex.normSq (jfac γ τ) = τ.im := by
  by_cases h : jfac γ τ = 0
  · by_contra hn
    exact jfac_ne (γ := γ) (p := (0, τ)) (Or.inl fun h1 => hn (by rw [h, h1, map_zero, mul_zero])) h
  · have hd : (γ 0 0 : ℝ) * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by exact_mod_cast QOU.QCalculus.GaroufalidisWheelerSlash.entries_det γ
    rw [actT, Complex.div_im, sub_mul, div_mul_cancel₀ _ (by simpa using h), div_mul_cancel₀ _ (by simpa using h)]
    simp only [jfac, nfac, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.intCast_re, Complex.intCast_im]
    linear_combination τ.im * hd

theorem subset_closure (W : Set (ℂ × ℂ)) : W ⊆ closure offReal := fun p _ => by
  have : offReal = (Set.univ : Set ℂ) ×ˢ {τ : ℂ | τ.im ≠ 0} := by ext x; simp [offReal]
  rw [this, closure_prod_eq, closure_univ]
  refine ⟨trivial, ?_⟩
  have h : Dense {τ : ℂ | τ.im ≠ 0} := (dense_compl_singleton (0 : ℝ)).preimage Complex.isOpenMap_im
  exact h p.2

theorem pos_right {a b : ℝ} (h : 0 < a * b) (ha : 0 ≤ a) : 0 < b := by
  by_contra hn; push_neg at hn; linarith [mul_nonpos_of_nonneg_of_nonpos ha hn]

/-- `ℂ × C_γ`, where `C_γ` is `ℂ ∖ (-∞, -d/c]` if `c > 0`, `ℂ ∖ [-d/c, ∞)` if `c < 0` and `ℂ ∖ ℝ` if `c = 0`. -/
def cutDom (γ : SL(2, ℤ)) : Set (ℂ × ℂ) :=
  if 0 < γ 1 0 then {p | ¬ (p.2.im = 0 ∧ p.2.re ≤ -(γ 1 1 : ℝ) / γ 1 0)}
  else if γ 1 0 < 0 then {p | ¬ (p.2.im = 0 ∧ -(γ 1 1 : ℝ) / γ 1 0 ≤ p.2.re)}
  else {p | p.2.im ≠ 0}

theorem offReal_subset_cut (γ : SL(2, ℤ)) : offReal ⊆ cutDom γ := fun p hp => by
  have hp : p.2.im ≠ 0 := hp
  unfold cutDom; split_ifs <;> simp [hp]

/-- `C_γ` is contained in `ℂ ∖ {x real : c x + d ≤ 0}`. -/
theorem cutDom_subset (γ : SL(2, ℤ)) : cutDom γ ⊆ halfDom γ := fun p hp => by
  by_cases h : p.2.im = 0
  · right
    unfold cutDom at hp
    split_ifs at hp with h1 h2
    · have h1 : (0 : ℝ) < γ 1 0 := by exact_mod_cast h1
      have := lt_of_not_ge fun h3 => hp ⟨h, h3⟩
      rw [div_lt_iff₀ h1] at this; linarith
    · have h2 : (γ 1 0 : ℝ) < 0 := by exact_mod_cast h2
      have := lt_of_not_ge fun h3 => hp ⟨h, h3⟩
      rw [lt_div_iff_of_neg h2] at this; linarith
    · exact absurd h hp
  · exact Or.inl h

theorem jfac_real (γ : SL(2, ℤ)) {τ : ℂ} (h : τ.im = 0) : jfac γ τ = (((γ 1 0 : ℝ) * τ.re + γ 1 1 : ℝ) : ℂ) := by
  have : τ = (τ.re : ℂ) := Complex.ext rfl (by simpa using h)
  rw [jfac, this]; push_cast; simp

theorem halfDom_subset {g h : SL(2, ℤ)} (H : ∀ x : ℝ, 0 < (g 1 0 : ℝ) * x + g 1 1 → 0 < (h 1 0 : ℝ) * x + h 1 1) : halfDom g ⊆ halfDom h :=
  fun _ hp => hp.imp id (H _)

end MeroRing
