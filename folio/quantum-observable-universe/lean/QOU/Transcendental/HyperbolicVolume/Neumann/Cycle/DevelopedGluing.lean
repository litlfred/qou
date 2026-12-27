import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexCross.ExpLogParam
import QOU.Core.QuaternionPoincareExtension
import QOU.Core.SlTwoEntries
import QOU.Core.VectorAction

/-!
# Glued ideal simplices in `ℍ³/Γ`

Every ideal simplex has four different vertices on the sphere at infinity, given by vectors in `ℂ²`. The faces are glued by elements of `Γ`. The
simplices can be flat, or can have the opposite orientation, so the shape parameters are any complex numbers except `0` and `1`.

Archimedean step: T3 DevelopedGluing.shape_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.MobiusDivisionRing Equiv
open QOU.Core.QuaternionPoincare QOU.Core.SlTwoEntries QOU.Core.VectorAction

variable {n : ℕ} {G : Gluing n}

/-- The cross ratio of the four vertices `u 0`, `u 1`, `u 2`, `u 3` of an ideal simplex. -/
noncomputable def crossRatio (u : Fin 4 → Fin 2 → ℂ) : ℂ := br (u 1) (u 3) * br (u 0) (u 2) / (br (u 1) (u 2) * br (u 0) (u 3))

/-- **Ideal simplices that are glued as `G` says, developed with the group `Γ`.** Nothing is assumed on the orientation of the simplices, and they
can be flat. -/
structure DevelopedGluing (G : Gluing n) (Γ : Subgroup SL2C) where
  /-- The ideal vertices of the simplices. -/
  U : Fin n → Fin 4 → Fin 2 → ℂ
  /-- The four vertices of a simplex are different. -/
  ne : ∀ i a b, a ≠ b → br (U i a) (U i b) ≠ 0
  /-- The elements that glue the faces. -/
  γ : Fin n → Fin 4 → Γ
  cross : ∀ i k a, a ≠ k → ∃ c : ℂ, act (γ i k : SL2C) (U i a) = c • U (G.partner i k).1 (G.perm i k a)
  /-- The shape parameters multiply to `1` around every edge. -/
  edge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → exp (edgeSum G (logParam fun i => crossRatio (U i)) φ) = 1
  /-- Every vertex is fixed by an element of `Γ` that is not trivial. -/
  stab : ∀ i a, ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) (U i a) = c • U i a

variable {Γ : Subgroup SL2C}

/-- The shape parameters. -/
noncomputable def DevelopedGluing.shape (T : DevelopedGluing G Γ) (i : Fin n) : ℂ := crossRatio (T.U i)

/-- **The shape parameters at the edges are cross ratios of the vertices.** -/
theorem DevelopedGluing.shape_eq (T : DevelopedGluing G Γ) (i : Fin n) :
    (T.shape i ≠ 0 ∧ T.shape i ≠ 1) ∧ ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → exp (logParam T.shape (edgeKey (edgeFlag (i, σ)))) *
      (br (T.U i (σ 1)) (T.U i (σ 2)) * br (T.U i (σ 0)) (T.U i (σ 3))) =
        br (T.U i (σ 1)) (T.U i (σ 3)) * br (T.U i (σ 0)) (T.U i (σ 2)) := by
  have hne := T.ne i
  have sw : ∀ a b, br (T.U i a) (T.U i b) = -br (T.U i b) (T.U i a) := fun a b => by unfold br; ring
  have pl : br (T.U i 0) (T.U i 1) * br (T.U i 2) (T.U i 3) - br (T.U i 0) (T.U i 2) * br (T.U i 1) (T.U i 3) +
      br (T.U i 0) (T.U i 3) * br (T.U i 1) (T.U i 2) = 0 := by unfold br; ring
  have n01 := hne 0 1 (by decide)
  have n02 := hne 0 2 (by decide)
  have n03 := hne 0 3 (by decide)
  have n12 := hne 1 2 (by decide)
  have n13 := hne 1 3 (by decide)
  have n23 := hne 2 3 (by decide)
  have s10 := sw 1 0
  have s20 := sw 2 0
  have s30 := sw 3 0
  have s21 := sw 2 1
  have s31 := sw 3 1
  have s32 := sw 3 2
  have hd := mul_ne_zero n12 n03
  have hz : T.shape i * (br (T.U i 1) (T.U i 2) * br (T.U i 0) (T.U i 3)) = br (T.U i 1) (T.U i 3) * br (T.U i 0) (T.U i 2) := div_mul_cancel₀ _ hd
  have h0 : T.shape i ≠ 0 := div_ne_zero (mul_ne_zero n13 n02) hd
  have hz1 : (1 - T.shape i) * (br (T.U i 1) (T.U i 2) * br (T.U i 0) (T.U i 3)) = -(br (T.U i 0) (T.U i 1) * br (T.U i 2) (T.U i 3)) := by
    linear_combination -hz + pl
  have h1 : 1 - T.shape i ≠ 0 := fun e => by
    rw [e, zero_mul] at hz1
    exact neg_ne_zero.2 (mul_ne_zero n01 n23) hz1.symm
  have e0 : exp (logParam T.shape (i, 0)) = T.shape i := exp_log h0
  have e1 : exp (logParam T.shape (i, 1)) * (1 - T.shape i) = 1 := by
    show exp (-log (1 - T.shape i)) * _ = 1
    rw [Complex.exp_neg, exp_log h1, inv_mul_cancel₀ h1]
  have e2 : exp (logParam T.shape (i, 2)) * T.shape i = -(1 - T.shape i) := by
    show exp (log (1 - T.shape i) - log (T.shape i) + Real.pi * I) * _ = _
    rw [Complex.exp_add, Complex.exp_sub, exp_log h0, exp_log h1, exp_pi_mul_I, mul_neg_one, neg_mul, div_mul_cancel₀ _ h0]
  have f0 : exp (logParam T.shape (i, 0)) * (br (T.U i 1) (T.U i 2) * br (T.U i 0) (T.U i 3)) = br (T.U i 1) (T.U i 3) * br (T.U i 0) (T.U i 2) := by
    rw [e0, hz]
  have f1 : exp (logParam T.shape (i, 1)) * (br (T.U i 0) (T.U i 1) * br (T.U i 2) (T.U i 3)) = -(br (T.U i 1) (T.U i 2) * br (T.U i 0) (T.U i 3)) := by
    linear_combination exp (logParam T.shape (i, 1)) * hz1 - br (T.U i 1) (T.U i 2) * br (T.U i 0) (T.U i 3) * e1
  have f2 : exp (logParam T.shape (i, 2)) * (br (T.U i 1) (T.U i 3) * br (T.U i 0) (T.U i 2)) = br (T.U i 0) (T.U i 1) * br (T.U i 2) (T.U i 3) := by
    linear_combination -exp (logParam T.shape (i, 2)) * hz + br (T.U i 1) (T.U i 2) * br (T.U i 0) (T.U i 3) * e2 - hz1
  refine ⟨⟨h0, fun e => h1 (by rw [e, sub_self])⟩, fun σ hσ => ?_⟩
  have k0 : ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → edgeLabel (σ 2) (σ 3) = 0 → (σ 0, σ 1, σ 2, σ 3) = (0, 1, 2, 3) ∨ (σ 0, σ 1, σ 2, σ 3) = (1, 0, 3, 2) ∨
      (σ 0, σ 1, σ 2, σ 3) = (2, 3, 0, 1) ∨ (σ 0, σ 1, σ 2, σ 3) = (3, 2, 1, 0) := by decide
  have k1 : ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → edgeLabel (σ 2) (σ 3) = 1 → (σ 0, σ 1, σ 2, σ 3) = (0, 2, 3, 1) ∨ (σ 0, σ 1, σ 2, σ 3) = (2, 0, 1, 3) ∨
      (σ 0, σ 1, σ 2, σ 3) = (3, 1, 0, 2) ∨ (σ 0, σ 1, σ 2, σ 3) = (1, 3, 2, 0) := by decide
  have k2 : ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → edgeLabel (σ 2) (σ 3) = 2 → (σ 0, σ 1, σ 2, σ 3) = (0, 3, 1, 2) ∨ (σ 0, σ 1, σ 2, σ 3) = (3, 0, 2, 1) ∨
      (σ 0, σ 1, σ 2, σ 3) = (1, 2, 0, 3) ∨ (σ 0, σ 1, σ 2, σ 3) = (2, 1, 3, 0) := by decide
  have kc : ∀ c : Fin 3, c = 0 ∨ c = 1 ∨ c = 2 := by decide
  have hk : edgeKey (edgeFlag (i, σ)) = (i, edgeLabel (σ 2) (σ 3)) := rfl
  rw [hk]
  obtain c | c | c := kc (edgeLabel (σ 2) (σ 3))
  · have h := k0 σ hσ c
    rw [c]
    obtain h | h | h | h := h
    all_goals
      simp only [Prod.mk.injEq] at h
      obtain ⟨a0, a1, a2, a3⟩ := h
      simp only [a0, a1, a2, a3, s20, s30, s21, s31]
      linear_combination f0
  · have h := k1 σ hσ c
    rw [c]
    obtain h | h | h | h := h
    all_goals
      simp only [Prod.mk.injEq] at h
      obtain ⟨a0, a1, a2, a3⟩ := h
      simp only [a0, a1, a2, a3, s10, s30, s21, s32]
      linear_combination f1
  · have h := k2 σ hσ c
    rw [c]
    obtain h | h | h | h := h
    all_goals
      simp only [Prod.mk.injEq] at h
      obtain ⟨a0, a1, a2, a3⟩ := h
      simp only [a0, a1, a2, a3, s10, s20, s31, s32]
      first | linear_combination f2 | linear_combination -f2

end QOU.HyperbolicVolume.Neumann
