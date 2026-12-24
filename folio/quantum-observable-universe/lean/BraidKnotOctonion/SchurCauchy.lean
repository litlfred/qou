import BraidKnotOctonion.HeckeMurnaghanNakayama
import HeckeTemperleyLieb.JacobiTrudi
import Mathlib.Data.Fin.Tuple.Sort

/-!
# QOU.Mathlib.SchurCauchy — complete symmetric polynomials in the Schur polynomials

For `K` variables over a commutative ring and `ρ_1 + ⋯ + ρ_K = d`,

`∏_a h_{ρ_a}(x) = ∑_{λ ⊢ d} K_{λ ρ} s_λ(x)`,

where `K_{λ ρ}` is the coefficient of `y^ρ` in `s_λ(y)`, the number of semistandard tableaux of shape
`λ` and weight `ρ` (`prod_hsym`). This is Cauchy's identity, one coefficient at a time.

* `jt_expo`: the Jacobi–Trudi formula `det (h_{(λ+δ)_i − j}(x)) = s_λ(x)`.

Proof. Compare the polynomials `G = ∑_ρ h_ρ(x) y^ρ` and `F = ∑_λ s_λ(x) s_λ(y)` in `y`. After
multiplying by the Vandermonde alternant `a_δ(y)`, which is not a zero divisor, the coefficient of
`y^β` is `det (h_{β_i − j}(x))` for `G`. For `F` it is `s_λ(x)` up to sign when `β` is a rearrangement
of some `λ + δ`, and `0` when two entries of `β` agree. By Jacobi–Trudi the two are equal.

-- Ref: [macdonald1995] I.3 (3.4), I.4 (4.3), I.6.
-/

set_option autoImplicit false

namespace QOU.Mathlib.SchurCauchy

open Finset QOU.Mathlib QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk
open QOU.Mathlib.AlternantDiagram QOU.Mathlib.RSSYTSchur QOU.Mathlib.JacobiTrudi
open QOU.SchurWeyl.HeckeFrobenius

variable {R : Type*} [CommRing R] {N : ℕ}

theorem altOf_eq_bsum (x : Fin N → R) (lam : YoungDiagram) :
    altOf x lam = alt x (stair N) * bsum lam N x := by rw [altOf_eq, ← bsum_eq_ite]

/-- **The Jacobi–Trudi formula.** -/
theorem jt_expo (x : Fin N → R) (lam : YoungDiagram) (h : lam.rowLen N = 0) :
    jt x (expo N lam) = bsum lam N x := by
  have h1 : jt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (expo N lam) =
      bsum lam N MvPolynomial.X := by
    refine isRegular_alt_stair.left ?_
    show _ * _ = _ * _
    rw [← alt_eq_jt, ← altOf_eq_bsum, altOf, if_pos h]
  have h2 := congrArg (MvPolynomial.aeval x : MvPolynomial (Fin N) R →ₐ[R] R).toRingHom h1
  rw [map_jt, map_bsum] at h2
  simpa using h2

/-- Every strictly increasing vector is `λ + δ` for a diagram `λ` with at most `N` rows. -/
theorem exists_expo_eq (β : Fin N → ℕ) (hβ : StrictMono β) :
    ∃ lam : YoungDiagram, lam.rowLen N = 0 ∧ expo N lam = β := by
  have hge : ∀ (k : ℕ) (a b : Fin N), (b : ℕ) = a + k → β a + k ≤ β b := by
    intro k
    induction k with
    | zero => intro a b h; rw [show b = a from Fin.ext (by omega)]; exact le_rfl
    | succ k ih =>
      intro a b h
      have h1 := ih a ⟨a + k, by have := b.2; omega⟩ rfl
      have h2 := hβ (show (⟨a + k, by have := b.2; omega⟩ : Fin N) < b from by
        rw [Fin.lt_def]; simp only; omega)
      omega
  have hle : ∀ a : Fin N, (a : ℕ) ≤ β a := fun a => by
    have := hge a ⟨0, by have := a.2; omega⟩ a (by simp)
    omega
  let f : ℕ → ℕ := fun i => if h : i < N then β ⟨N - 1 - i, by omega⟩ - (N - 1 - i) else 0
  have hf : ∀ i j, i ≤ j → f j ≤ f i := by
    intro i j hij
    simp only [f]
    by_cases hj : j < N
    · rw [dif_pos hj, dif_pos (by omega)]
      have h1 := hge (j - i) ⟨N - 1 - j, by omega⟩ ⟨N - 1 - i, by omega⟩ (by simp only; omega)
      have h2 := hle ⟨N - 1 - j, by omega⟩
      simp only at h2
      omega
    · rw [dif_neg hj]; exact Nat.zero_le _
  let lam : YoungDiagram :=
    ⟨(range N ×ˢ range (f 0)).filter fun c => c.2 < f c.1, by
      rintro ⟨i, j⟩ ⟨i', j'⟩ ⟨h1, h2⟩ h
      simp only [coe_filter, mem_product, mem_range, Set.mem_setOf_eq] at h ⊢
      simp only at h1 h2
      have h3 := hf _ _ h1
      exact ⟨⟨by omega, by omega⟩, by omega⟩⟩
  have hrow : ∀ i, lam.rowLen i = f i := fun i => by
    have h1 : ∀ j, j < lam.rowLen i ↔ j < f i := fun j => by
      rw [← YoungDiagram.mem_iff_lt_rowLen, ← YoungDiagram.mem_cells]
      simp only [lam, mem_filter, mem_product, mem_range]
      constructor
      · exact fun h => h.2
      · intro h
        have h2 := hf 0 i (Nat.zero_le _)
        refine ⟨⟨?_, by omega⟩, h⟩
        by_contra hc
        simp only [f, dif_neg hc] at h
        omega
    exact le_antisymm (not_lt.1 fun h => lt_irrefl _ ((h1 _).1 h))
      (not_lt.1 fun h => lt_irrefl _ ((h1 _).2 h))
  refine ⟨lam, by rw [hrow]; simp [f], funext fun j => ?_⟩
  have hj := j.2
  have e : (⟨N - 1 - (N - 1 - (j : ℕ)), by omega⟩ : Fin N) = j := Fin.ext (by simp only; omega)
  rw [expo_apply, hrow]
  simp only [f]
  rw [dif_pos (by omega), e]
  have := hle j
  omega

/-- The coefficients of an alternant are alternating in the exponent. -/
theorem coeff_alt_comp (α β : Fin N → ℕ) (σ : Equiv.Perm (Fin N)) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm (β ∘ σ))
        (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) α) =
      ((Equiv.Perm.sign σ : ℤ) : R) * MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
        (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) α) := by
  simp only [alt_X, MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul, coeff_prod_X_pow]
  rw [mul_sum]
  refine Fintype.sum_equiv (Equiv.mulLeft σ) _ _ fun τ => ?_
  have h : ((fun i => α (τ.symm i)) = β ∘ σ) ↔ (fun i => α ((σ * τ).symm i)) = β := by
    constructor
    · intro h; funext i
      have := congrFun h (σ.symm i)
      simpa using this
    · intro h; funext i
      have := congrFun h (σ i)
      simpa [Equiv.Perm.mul_def] using this
  have hs : ((Equiv.Perm.sign σ : ℤ) : R) * ((Equiv.Perm.sign σ : ℤ) : R) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  simp only [Equiv.coe_mulLeft, h, Equiv.Perm.sign_mul, Units.val_mul, Int.cast_mul]
  rw [← mul_assoc, ← mul_assoc, hs, one_mul]

theorem coeff_alt_of_not_injective (α β : Fin N → ℕ) (hα : Function.Injective α)
    (hβ : ¬ Function.Injective β) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
      (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) α) = 0 := by
  rw [alt_X, MvPolynomial.coeff_sum]
  refine sum_eq_zero fun σ _ => ?_
  rw [MvPolynomial.coeff_C_mul, coeff_prod_X_pow, if_neg, mul_zero]
  exact fun e => hβ (e ▸ hα.comp σ.symm.injective)

/-- `∑_ρ h_ρ(x) y^ρ` in degree `d`. -/
noncomputable def cauchyG (x : Fin N → R) (d : ℕ) : MvPolynomial (Fin N) R :=
  ∑ ρ ∈ piAntidiag univ d, MvPolynomial.C (∏ a, hsym x (ρ a)) * ∏ i, MvPolynomial.X i ^ ρ i

/-- `∑_λ s_λ(x) s_λ(y)` in degree `d`. -/
noncomputable def cauchyF (x : Fin N → R) (d : ℕ) : MvPolynomial (Fin N) R :=
  ∑ lam : {lam : YoungDiagram // lam.cells.card = d},
    MvPolynomial.C (bsum lam.1 N x) * bsum lam.1 N MvPolynomial.X

theorem coeff_alt_mul_cauchyG (x : Fin N → R) (d : ℕ) (β : Fin N → ℕ) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
        (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (stair N) * cauchyG x d) =
      if ∑ i, β i = d + ∑ i : Fin N, (i : ℕ) then jt x β else 0 := by
  rw [cauchyG, ← alt_mul_sum (x := (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R))
    (fun κ => MvPolynomial.C (∏ a, hsym x (κ a))) (fun κ σ => by
      simp only [Function.comp_apply]; rw [Equiv.prod_comp σ fun a => hsym x (κ a)])]
  simp only [MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul, alt_X, coeff_prod_X_pow, mul_sum]
  rw [sum_comm]
  have key : ∀ τ : Equiv.Perm (Fin N),
      ∑ ρ ∈ piAntidiag univ d, (∏ a, hsym x (ρ a)) * (((Equiv.Perm.sign τ : ℤ) : R) *
        if (fun i => (stair N + ρ : Fin N → ℕ) (τ.symm i)) = β then 1 else 0) =
      if ∑ i, β i = d + ∑ i : Fin N, (i : ℕ) then ((Equiv.Perm.sign τ : ℤ) : R) *
        ∏ b, hz x ((β b : ℤ) - (τ.symm b : ℕ)) else 0 := by
    intro τ
    have hsum : ∀ ρ : Fin N → ℕ, (fun i => (stair N + ρ) (τ.symm i)) = β →
        ∑ i, β i = ∑ i, ρ i + ∑ i : Fin N, (i : ℕ) := fun ρ h => by
      rw [← h, Equiv.sum_comp τ.symm (stair N + ρ)]
      simp only [Pi.add_apply, sum_add_distrib, stair]
      exact add_comm _ _
    split_ifs with hd
    · by_cases hle : ∀ b, (τ.symm b : ℕ) ≤ β b
      · let ρ₀ : Fin N → ℕ := fun a => β (τ a) - a
        have h0 : (fun i => (stair N + ρ₀) (τ.symm i)) = β := by
          funext i
          have := hle i
          simp only [Pi.add_apply, stair, ρ₀, Equiv.apply_symm_apply]
          omega
        rw [sum_eq_single ρ₀]
        · rw [if_pos h0, mul_one, mul_comm]
          congr 1
          rw [← Equiv.prod_comp τ fun b => hz x ((β b : ℤ) - (τ.symm b : ℕ))]
          refine prod_congr rfl fun a _ => ?_
          have := hle (τ a)
          simp only [Equiv.symm_apply_apply] at this ⊢
          rw [hz_sub_of_le x this]
        · intro ρ _ hne
          rw [if_neg, mul_zero, mul_zero]
          intro h
          refine hne (funext fun a => ?_)
          have := congrFun h (τ a)
          simp only [Pi.add_apply, stair, Equiv.symm_apply_apply] at this
          simp only [ρ₀]
          omega
        · intro hn
          refine absurd (mem_piAntidiag.2 ⟨?_, fun _ _ => mem_univ _⟩) hn
          have := hsum ρ₀ h0
          show ∑ i, ρ₀ i = d
          omega
      · push_neg at hle
        obtain ⟨b, hb⟩ := hle
        rw [prod_eq_zero (mem_univ b) (hz_sub_of_lt x hb), mul_zero]
        refine sum_eq_zero fun ρ _ => ?_
        rw [if_neg, mul_zero, mul_zero]
        intro h
        have := congrFun h b
        simp only [Pi.add_apply, stair] at this
        omega
    · refine sum_eq_zero fun ρ hρ => ?_
      rw [if_neg, mul_zero, mul_zero]
      intro h
      have h1 := hsum ρ h
      rw [(mem_piAntidiag.1 hρ).1] at h1
      exact hd h1
  rw [sum_congr rfl fun τ _ => key τ]
  split_ifs
  · rw [jt_eq_sum]
    refine Fintype.sum_equiv (Equiv.inv _) _ _ fun τ => ?_
    simp only [Equiv.inv_apply, Equiv.Perm.sign_inv]
    rfl
  · simp

theorem coeff_alt_mul_cauchyF (x : Fin N → R) (d : ℕ) (β : Fin N → ℕ) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
        (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (stair N) * cauchyF x d) =
      if ∑ i, β i = d + ∑ i : Fin N, (i : ℕ) then jt x β else 0 := by
  have h0 : alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (stair N) * cauchyF x d =
      ∑ lam : {lam : YoungDiagram // lam.cells.card = d},
        MvPolynomial.C (bsum lam.1 N x) * altOf MvPolynomial.X lam.1 := by
    rw [cauchyF, mul_sum]
    exact sum_congr rfl fun lam _ => by rw [altOf_eq_bsum]; ring
  rw [h0, MvPolynomial.coeff_sum]
  simp only [MvPolynomial.coeff_C_mul]
  by_cases hinj : Function.Injective β
  · set σ := Tuple.sort β
    have hss : ((Equiv.Perm.sign σ : ℤ) : R) * ((Equiv.Perm.sign σ : ℤ) : R) = 1 := by
      rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
    have hs : StrictMono (β ∘ σ) :=
      (Tuple.monotone_sort β).strictMono_of_injective (hinj.comp σ.injective)
    obtain ⟨lam₀, hN, hexp⟩ := exists_expo_eq (β ∘ σ) hs
    have hcoef : ∀ lam : YoungDiagram, MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
        (altOf (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) lam) =
        ((Equiv.Perm.sign σ : ℤ) : R) * if lam = lam₀ then 1 else 0 := fun lam => by
      rw [← coeff_altOf N lam lam₀ hN, hexp]
      unfold altOf
      split_ifs
      · rw [coeff_alt_comp, ← mul_assoc, hss, one_mul]
      · simp
    have hjt : jt x β = ((Equiv.Perm.sign σ : ℤ) : R) * bsum lam₀ N x := by
      rw [← jt_expo x lam₀ hN, hexp, jt_perm, ← mul_assoc, hss, one_mul]
    have hd : ∑ i, β i = lam₀.cells.card + ∑ i : Fin N, (i : ℕ) := by
      rw [← sum_expo N lam₀ hN, hexp]
      exact (Equiv.sum_comp σ β).symm
    simp only [hcoef]
    split_ifs with hc
    · rw [sum_eq_single (⟨lam₀, by omega⟩ : {lam : YoungDiagram // lam.cells.card = d})
        (fun L _ hL => by rw [if_neg (fun e => hL (Subtype.ext e)), mul_zero, mul_zero]) (by simp),
        if_pos rfl, mul_one, hjt, mul_comm]
    · refine sum_eq_zero fun lam _ => ?_
      rw [if_neg, mul_zero, mul_zero]
      intro e
      have := lam.2
      rw [e] at this
      omega
  · have h1 : jt x β = 0 := by
      simp only [Function.Injective, not_forall] at hinj
      obtain ⟨a, b, h1, h2⟩ := hinj
      exact jt_of_tie x β h2 h1
    rw [h1, ite_self]
    refine sum_eq_zero fun lam _ => ?_
    unfold altOf
    split_ifs
    · rw [coeff_alt_of_not_injective _ _ (expo_strictMono N lam.1).injective hinj, mul_zero]
    · simp

theorem cauchyG_eq_cauchyF (x : Fin N → R) (d : ℕ) : cauchyG x d = cauchyF x d := by
  refine isRegular_alt_stair.left ?_
  show _ * _ = _ * _
  ext m
  obtain ⟨β, rfl⟩ := Finsupp.equivFunOnFinite.symm.surjective m
  rw [coeff_alt_mul_cauchyG, coeff_alt_mul_cauchyF]

/-- **Complete symmetric polynomials in the Schur polynomials**:
`∏_a h_{ρ_a}(x) = ∑_{λ ⊢ d} K_{λ ρ} s_λ(x)`. -/
theorem prod_hsym (x : Fin N → R) {d : ℕ} (ρ : Fin N → ℕ) (hρ : ∑ a, ρ a = d) :
    ∏ a, hsym x (ρ a) = ∑ lam : {lam : YoungDiagram // lam.cells.card = d},
      bsum lam.1 N x * MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm ρ)
        (bsum lam.1 N (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R)) := by
  have h := congrArg (MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm ρ)) (cauchyG_eq_cauchyF x d)
  simp only [cauchyG, cauchyF, MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul,
    coeff_prod_X_pow] at h
  rw [← h, sum_eq_single ρ (fun κ _ hne => by rw [if_neg hne, mul_zero])
    (fun hn => absurd (mem_piAntidiag.2 ⟨hρ, fun _ _ => mem_univ _⟩) hn), if_pos rfl, mul_one]

end QOU.Mathlib.SchurCauchy
