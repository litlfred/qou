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

The two clauses of `GWTheorem14` that stay cited are the connection formula `V⁻¹U = M` and the
modularity (Definition 1.1) of the cocycle.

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
  have hdet : ∀ γ : SL(2, ℤ), ((γ 0 0 : ℤ) : ℝ) * (γ 1 1 : ℤ) - (γ 0 1 : ℤ) * (γ 1 0 : ℤ) = 1 :=
    fun γ => by exact_mod_cast entries_det γ
  have hj : ∀ (γ : SL(2, ℤ)) {σ : ℂ}, 0 < σ.im → jfac γ σ ≠ 0 := by
    intro γ σ hσ h
    have him := congrArg Complex.im h
    have hre := congrArg Complex.re h
    simp [jfac] at him hre
    rcases him with hc | hc
    · have hd := hdet γ
      simp [hc] at hre hd
      simp [hre] at hd
    · exact hσ.ne' hc
  have him : ∀ (γ : SL(2, ℤ)) {σ : ℂ}, 0 < σ.im → 0 < (actT γ σ).im := by
    intro γ σ hσ
    have : (actT γ σ).im = σ.im / Complex.normSq (jfac γ σ) := by
      rw [actT, Complex.div_im, ← sub_div]
      congr 1
      simp [jfac]
      linear_combination σ.im * hdet γ
    rw [this]; exact div_pos hσ (Complex.normSq_pos.mpr (hj γ hσ))
  have hmul : ∀ (a b : SL(2, ℤ)) (i k : Fin 2), (a * b) i k = a i 0 * b 0 k + a i 1 * b 1 k :=
    fun a b i k => Fin.sum_univ_two (fun l => a i l * b l k)
  have hjmul : ∀ (a b : SL(2, ℤ)) {σ : ℂ}, 0 < σ.im →
      jfac (a * b) σ = jfac a (actT b σ) * jfac b σ := by
    intro a b σ hσ
    rw [jfac, jfac, add_mul, mul_assoc, actT, div_mul_cancel₀ _ (hj b hσ), hmul, hmul, jfac]
    push_cast; ring
  have hact : ∀ (a b : SL(2, ℤ)) {σ : ℂ}, 0 < σ.im → actT (a * b) σ = actT a (actT b σ) := by
    intro a b σ hσ
    have h := hj b hσ
    have hnum : (((a * b) 0 0 : ℤ) : ℂ) * σ + ((a * b) 0 1 : ℤ) =
        ((a 0 0 : ℤ) * actT b σ + (a 0 1 : ℤ)) * jfac b σ := by
      rw [actT, add_mul, mul_assoc, div_mul_cancel₀ _ h, hmul, hmul, jfac]
      push_cast; ring
    rw [actT, hjmul a b hσ, hnum, mul_div_mul_right _ _ h]; rfl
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
      · rw [show jfac S σ = σ by simp [jfac, S], show actT S σ = -1 / σ by simp [actT, jfac, S]]
        exact entry_S z α β hσ
      · rw [show jfac T σ = 1 by simp [jfac, T], show actT T σ = σ + 1 by simp [actT, jfac, T]]
        have hq : e (σ + 1) = e σ := by rw [e_add, e_one, mul_one]
        simp only [div_one, one_mul, entry, th, hq]
    | one =>
      intro z α β σ _
      simp [jfac, actT]
    | mul x y _ _ hx hy =>
      intro z α β σ hσ
      rw [hjmul x y hσ, hact x y hσ, mul_comm (jfac x _), ← div_div, ← div_div, ← div_div,
        hx _ _ _ _ (him y hσ), hy _ _ _ _ hσ]
      ring
    | inv x _ hx =>
      intro z α β σ hσ
      have h1 : jfac x (actT x⁻¹ σ) * jfac x⁻¹ σ = 1 := by
        rw [← hjmul x x⁻¹ hσ]; simp [jfac]
      have h2 : actT x (actT x⁻¹ σ) = σ := by
        rw [← hact x x⁻¹ hσ]; simp [actT, jfac]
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

/-- **The two cocycles of Theorem 1.4 agree** wherever the connection formula (18) holds at
`(z, p, τ)` and at its `γ`-image: the modular law is no longer a hypothesis. -/
theorem cocycles_eq_of_connection {γ : SL(2, ℤ)} {z : ℂ} {p : Param n} {τ : ℂ}
    (hL : BothLoci γ z p τ)
    (hmono : ∀ (z' : ℂ) (p' : Param n) (τ' : ℂ), ULocus z' p' τ' → VLocus z' p' τ' →
      (V z' p' τ')⁻¹ * U z' p' τ' = Mexp z' p' τ') :
    cocycle kappaU U γ z p τ = cocycle kappaV V γ z p τ := by
  have hτ : 0 < τ.im := hL.1.1
  refine cocycles_eq_of_monodromy (fun h => ?_) hL hmono (Mexp_modular γ z p hτ)
  have h1 := hL.2.2.1.1
  simp [img, actT, h] at h1

end

end QOU.QCalculus.GaroufalidisWheelerHypergeometric
