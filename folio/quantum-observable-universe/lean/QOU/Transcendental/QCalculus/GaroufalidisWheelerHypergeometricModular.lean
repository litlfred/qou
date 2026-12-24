import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricModular.EntryModular

/-!
# QCalculus.GaroufalidisWheelerHypergeometricModular — the monodromy matrix (18) is modular

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.4, eqs. (6), (18).

`Mexp_modular`: the explicit monodromy matrix (18) of the generalised `q`-hypergeometric equation
satisfies the modular law (6), `Δ_{κ_V,γ} (M|_{κ_U} γ) = M`, for every `γ ∈ SL(2, ℤ)`, with
`κ_U = (0, 1, …, 1)` and `κ_V = 0`. This is the second clause of `GWTheorem14`, and it holds for
every value of the parameters, not only generic ones.

The first column of (18) is constant. Every other entry is a quotient of theta functions times
`(q; q)_∞³` (step 2), of weight `1` under inversion and invariant under translation, and inversion
and translation generate `SL(2, ℤ)`.

`GaroufalidisWheelerHypergeometricModular.CocycleEq` draws the consequence for the cocycles. The two
clauses of `GWTheorem14` that stay cited are the connection formula `V⁻¹U = M` and the modularity
(Definition 1.1) of the cocycle.

Archimedean step: T3 Mexp_modular
-/

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometric

open MathlibExt.QPochhammerTheta QOU.QCalculus.GaroufalidisWheelerSlash Complex
open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)
open ModularGroup (S T)
open scoped MatrixGroups

noncomputable section

variable {n : ℕ}

/-- **The modular law (6) for the monodromy matrix (18)**, for every `γ ∈ SL(2, ℤ)` and every
parameter vector. -/
theorem Mexp_modular (γ : SL(2, ℤ)) (z : ℂ) (p : Param n) {τ : ℂ} (hτ : 0 < τ.im) :
    MonodromyLawAt kappaU kappaV Mexp γ z p τ := by
  have hj : ∀ (γ : SL(2, ℤ)) {σ : ℂ}, 0 < σ.im → jfac γ σ ≠ 0 :=
    fun γ σ hσ => by
      simpa [UpperHalfPlane.denom, jfac] using
        UpperHalfPlane.denom_ne_zero (γ : GL (Fin 2) ℝ) ⟨σ, hσ⟩
  have him : ∀ (γ : SL(2, ℤ)) {σ : ℂ}, 0 < σ.im → 0 < (actT γ σ).im :=
    fun γ σ hσ => by
      have := (γ • UpperHalfPlane.mk σ hσ).im_pos
      rwa [← UpperHalfPlane.coe_im, UpperHalfPlane.coe_specialLinearGroup_apply] at this
  -- the weight `1` law of an entry, for all of `SL(2, ℤ)`
  have law : ∀ (γ : SL(2, ℤ)) (z α β σ : ℂ), 0 < σ.im →
      entry (z / jfac γ σ) (α / jfac γ σ) (β / jfac γ σ) (actT γ σ) =
        jfac γ σ * entry z α β σ := by
    intro γ
    have hγ : γ ∈ Subgroup.closure ({S, T} : Set SL(2, ℤ)) := by
      rw [SpecialLinearGroup.SL2Z_generators]; trivial
    induction hγ using Subgroup.closure_induction with
    | mem x hx =>
      intro z α β σ hσ
      rcases hx with rfl | rfl
      · rw [show jfac S σ = σ by simp [jfac, S], show actT S σ = -1 / σ by simp [actT, nfac, jfac, S]]
        exact entry_S z α β hσ
      · rw [show jfac T σ = 1 by simp [jfac, T], show actT T σ = σ + 1 by simp [actT, nfac, jfac, T]]
        have hq : e (σ + 1) = e σ := by rw [e_add, e_one, mul_one]
        simp only [div_one, one_mul, entry, th, hq]
    | one =>
      intro z α β σ _
      simp [jfac, nfac, actT]
    | mul x y _ _ hx hy =>
      intro z α β σ hσ
      rw [jfac_mul x y (hj y hσ), actT_mul x y (hj y hσ), mul_comm (jfac x _), ← div_div, ← div_div, ← div_div,
        hx _ _ _ _ (him y hσ), hy _ _ _ _ hσ]
      ring
    | inv x _ hx =>
      intro z α β σ hσ
      have h1 : jfac x (actT x⁻¹ σ) * jfac x⁻¹ σ = 1 := by
        rw [← jfac_mul x x⁻¹ (hj _ hσ)]; simp [jfac]
      have h2 : actT x (actT x⁻¹ σ) = σ := by
        rw [← actT_mul x x⁻¹ (hj _ hσ)]; simp [actT, nfac, jfac]
      have hy := hj x⁻¹ hσ
      have hx' := hx (z / jfac x⁻¹ σ) (α / jfac x⁻¹ σ) (β / jfac x⁻¹ σ) _ (him x⁻¹ hσ)
      rw [h2, div_div, div_div, div_div, mul_comm (jfac x⁻¹ σ), h1, div_one, div_one,
        div_one] at hx'
      rw [hx', ← mul_assoc, mul_comm (jfac x⁻¹ σ), h1, one_mul]
  have hM : ∀ (z : ℂ) (p : Param n) (τ : ℂ) (i : Fin (n + 1)) (j : Fin n),
      Mexp z p τ i j.succ = entry z (p.1 i) (p.2 j) τ := by
    intro z p τ i j
    have hdiv : e (p.1 i) / e (p.2 j) = e (p.1 i - p.2 j) := by
      rw [div_eq_iff (e_ne_zero _), ← e_add, sub_add_cancel]
    have h : Mexp z p τ i j.succ = if j.succ = 0 then 1 else
        qPochInf (e τ) (e τ) ^ 3 * jacobiTheta (b τ p j.succ * e z) (e τ) *
            jacobiTheta (a p i / b τ p j.succ * e z) (e τ) * jacobiTheta (a p i) (e τ) /
          (jacobiTheta (e z) (e τ) * jacobiTheta (a p i * e z) (e τ) *
            jacobiTheta (b τ p j.succ) (e τ) * jacobiTheta (a p i / b τ p j.succ) (e τ)) := rfl
    rw [h, if_neg (Fin.succ_ne_zero j)]
    simp only [a, b, Fin.cons_succ, hdiv, ← e_add, entry, th]
  rw [monodromyLawAt_iff]
  intro i j
  refine Fin.cases ?_ (fun j => ?_) j
  · have hM0 : ∀ (z : ℂ) (p : Param n) (τ : ℂ), Mexp z p τ i 0 = 1 := by
      intro z p τ; simp [Mexp]
    simp [hM0, kappaU, kappaV]
  · rw [hM, hM]
    simp only [kappaU, kappaV, zpow_zero, one_mul, Fin.succ_ne_zero, if_false, zpow_neg, zpow_one]
    have h := law γ z (p.1 i) (p.2 j) τ hτ
    have hne := hj γ hτ
    have e1 : ((jfac γ τ)⁻¹ • p).1 i = p.1 i / jfac γ τ := by
      simp [div_eq_inv_mul]
    have e2 : ((jfac γ τ)⁻¹ • p).2 j = p.2 j / jfac γ τ := by
      simp [div_eq_inv_mul]
    rw [e1, e2, h, mul_comm (jfac γ τ), mul_assoc, mul_inv_cancel₀ hne, mul_one]

end

end QOU.QCalculus.GaroufalidisWheelerHypergeometric
