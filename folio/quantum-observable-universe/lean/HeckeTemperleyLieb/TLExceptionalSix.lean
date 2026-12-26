import HeckeTemperleyLieb.TLPathCommutative

/-!
# The algebra of type `E₆` is commutative and separable

* `comm_separable_six`: at level `10`, over any commutative ring with the hypotheses of the modular
  category, `V_0 ⊕ V_6` carries a commutative separable algebra structure.

The two summands commute because the braiding of `V_6` is trivial on the channels `V_0` and `V_6`.
The sum of the dimensions is `δ² + 1`, a divisor of `6`.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §6
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open QOU.HeckeTemperleyLieb.TLExceptional IdempotentRankAtStalk

variable {K : Type*} [CommRing K] {δ ε : K}

/-- The dimension of `V_0 ⊕ V_6` is a unit. -/
theorem dim_six (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) (h0 : qint δ 12 = 0)
    (hℓ : IsUnit (2 * (((10 : ℕ) : K) + 2))) :
    ∃ d : K, d * ∑ l : Fin (10 + 1), (((if (l : ℕ) = 0 ∨ (l : ℕ) = 6 then 1 else 0 : ℕ)) : K) *
      qint δ (l + 1) = 1 := by
  obtain ⟨c, hc⟩ := hℓ.exists_left_inv
  have hp := poly_six hg h0
  refine ⟨4 * c * (5 - δ ^ 2), ?_⟩
  simp only [Fin.sum_univ_succ, Fin.val_zero, Fin.val_succ, Finset.univ_eq_empty,
    Finset.sum_empty]
  norm_num [qint] at hc ⊢
  linear_combination hc + (4 * c * (5 - δ ^ 2) * (δ ^ 2 - 1) - 4 * c) * hp

/-- The same algebra with its universal element: the object represents the closed functions at the
vertex `0` of the graph. -/
theorem exists_rep_six (T : MarkovTower δ ε) (hε : δ * ε = 1)
    (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) {q ι : K} (hq : IsUnit q)
    (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (10 + 2) = 0)
    (hz : (-q ^ 2) ^ (10 + 2) = -1) (hℓ : IsUnit (2 * (((10 : ℕ) : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (R : (pathAlg (actionSix T hε hg h0) hε 0 (μ := vecSix hg)
      (fun _ _ _ => rfl)).Rep B), IsSumOf (fun l : Fin (10 + 1) =>
      obj T hε hg l (by omega)) B (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 6 then 1 else 0) ∧
        letI := R.monObj
        IsCommMonObj B ∧ SeparableAlgebra.Separable B := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  have hB : (ι * q) ^ 24 = -1 := by
    rw [← hz, show 24 = 2 * (10 + 2) from rfl, pow_mul]; congr 1; linear_combination q ^ 2 * hι
  let H := actionSix T hε hg h0
  have hμ : ∀ a x, Adj (m := 6) edgesSix a x → weightSix hg a x =
    ((vecSix hg x * (vecSix hg a)⁻¹ : Kˣ) : K) := fun _ _ _ => rfl
  let t : ℕ → ℕ := fun i => if i = 0 ∨ i = 6 then 1 else 0
  have ht : ∀ i, t i ≤ 1 := fun i => by dsimp only [t]; split_ifs <;> omega
  have ht' : ∀ i, t i ≠ 0 → i = 0 ∨ i = 6 := fun i h => by
    by_contra h'; exact h (if_neg h')
  have he : ∀ i ≤ 10, i % 2 = 1 → t i = 0 := fun i _ hi => if_neg (by omega)
  have hr : ∀ n < 10, rk (cutE H.symm (· = (0 : Fin 6)) 0 H.inv H.sum n (jw δ n)) =
      fun _ => t (n + 1) := fun n hn => by
    refine (rk_end_six hg h0 n (by omega) 0).trans ?_
    funext _
    rw [ends_six n (by omega)]
    exact if_congr (by omega) rfl rfl
  have hF := free_elems_obj H hε 0 hg t rfl (fun i _ => ht i) hr
  obtain ⟨B, hB', ⟨R⟩⟩ := exists_monObj H hε 0 hg hq hδ hι h0 hz hℓ hμ t rfl (fun i _ => ht i) he
    (by decide) hr
  obtain ⟨d, hd⟩ := dim_six hg h0 hℓ
  refine ⟨B, R, hB', comm_and_separable H hε 0 hμ hg hq hδ hι h0 hz hℓ hF (by omega) rfl
    (fun i _ => ht i) (fun l _ hl => ?_) (fun i hi j hj hti htj x y => ?_) hd hB' R⟩
  · obtain rfl | rfl := ht' l hl
    · exact ⟨rfl, pow_zero _⟩
    · exact ⟨rfl, by rw [show 6 * (6 + 2) = 24 * 2 from rfl, pow_mul, hB]; norm_num⟩
  · obtain rfl | rfl := ht' i hti
    · exact (com_zero H hε 0 hμ hq hδ hι y x).2
    obtain rfl | rfl := ht' j htj
    · exact (com_zero H hε 0 hμ hq hδ hι x y).1
    refine com_same H hε 0 hμ hg hq hδ hι h0 hz hℓ hF (by omega) he (by omega) hi (ht _)
      (fun m hm hm' htm => ?_) x y
    rw [show 6 * (6 + 2) = 24 * 2 from rfl, pow_mul (ι * q) 24, hB]
    obtain h | h := ht' _ htm
    · obtain rfl : m = 0 := by omega
      norm_num
    · obtain rfl : m = 3 := by omega
      rw [show 2 * 3 * (3 + 1) = 24 from rfl, hB]; norm_num

/-- **The algebra of type `E₆` is commutative and separable.** -/
theorem comm_separable_six (T : MarkovTower δ ε) (hε : δ * ε = 1)
    (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) {q ι : K} (hq : IsUnit q)
    (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (10 + 2) = 0)
    (hz : (-q ^ 2) ^ (10 + 2) = -1) (hℓ : IsUnit (2 * (((10 : ℕ) : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (_ : MonObj B), IsSumOf (fun l : Fin (10 + 1) =>
      obj T hε hg l (by omega)) B (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 6 then 1 else 0) ∧
        IsCommMonObj B ∧ SeparableAlgebra.Separable B := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  obtain ⟨B, R, hB, h⟩ := exists_rep_six T hε hg hq hδ hι h0 hz hℓ
  exact ⟨B, R.monObj, hB, h⟩

end QOU.HeckeTemperleyLieb.TLPathPresheaf
