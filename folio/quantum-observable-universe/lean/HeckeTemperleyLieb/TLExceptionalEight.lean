import HeckeTemperleyLieb.TLPathSign

/-!
# The algebra of type `E₈` is commutative and separable

* `comm_separable_eight`: at level `28`, over any commutative ring with the hypotheses of the
  modular category, `V_0 ⊕ V_10 ⊕ V_18 ⊕ V_28` carries a commutative separable algebra structure.

The braidings of `V_10`, `V_18` and `V_28` with themselves are trivial on the channels in use. The
summand `V_28` is invertible and `[11] - 1` is a unit, so `V_28` commutes with `V_10`
(`com_sign`); the elements over `V_18` are products of the two, which settles the other pairs.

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

/-- The values of `[11]`, `[19]` and `[29]` at level `28`. -/
theorem qint_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0) :
    qint δ 11 = δ ^ 4 - 2 * δ ^ 2 + 1 ∧ qint δ 19 = δ ^ 4 - 2 * δ ^ 2 + 1 ∧ qint δ 29 = 1 := by
  have hp := poly_eight hg h0
  have r0 : qint δ 0 = 0 := rfl
  have r1 : qint δ 1 = 1 := rfl
  have r2 : qint δ 2 = δ := by
    rw [show qint δ 2 = δ * qint δ 1 - qint δ 0 from rfl, r1, r0]
    linear_combination (0 : K) * hp
  have r3 : qint δ 3 = δ ^ 2 - 1 := by
    rw [show qint δ 3 = δ * qint δ 2 - qint δ 1 from rfl, r2, r1]
    linear_combination (0 : K) * hp
  have r4 : qint δ 4 = δ ^ 3 - 2 * δ := by
    rw [show qint δ 4 = δ * qint δ 3 - qint δ 2 from rfl, r3, r2]
    linear_combination (0 : K) * hp
  have r5 : qint δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 := by
    rw [show qint δ 5 = δ * qint δ 4 - qint δ 3 from rfl, r4, r3]
    linear_combination (0 : K) * hp
  have r6 : qint δ 6 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ := by
    rw [show qint δ 6 = δ * qint δ 5 - qint δ 4 from rfl, r5, r4]
    linear_combination (0 : K) * hp
  have r7 : qint δ 7 = δ ^ 6 - 5 * δ ^ 4 + 6 * δ ^ 2 - 1 := by
    rw [show qint δ 7 = δ * qint δ 6 - qint δ 5 from rfl, r6, r5]
    linear_combination (0 : K) * hp
  have r8 : qint δ 8 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 4 * δ := by
    rw [show qint δ 8 = δ * qint δ 7 - qint δ 6 from rfl, r7, r6]
    linear_combination (0 : K) * hp
  have r9 : qint δ 9 = δ ^ 4 - 2 * δ ^ 2 := by
    rw [show qint δ 9 = δ * qint δ 8 - qint δ 7 from rfl, r8, r7]
    linear_combination (1 : K) * hp
  have r10 : qint δ 10 = -δ ^ 7 + 7 * δ ^ 5 - 12 * δ ^ 3 + 4 * δ := by
    rw [show qint δ 10 = δ * qint δ 9 - qint δ 8 from rfl, r9, r8]
    linear_combination (0 : K) * hp
  have r11 : qint δ 11 = δ ^ 4 - 2 * δ ^ 2 + 1 := by
    rw [show qint δ 11 = δ * qint δ 10 - qint δ 9 from rfl, r10, r9]
    linear_combination (-1 : K) * hp
  have r12 : qint δ 12 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 3 * δ := by
    rw [show qint δ 12 = δ * qint δ 11 - qint δ 10 from rfl, r11, r10]
    linear_combination (0 : K) * hp
  have r13 : qint δ 13 = δ ^ 6 - 5 * δ ^ 4 + 7 * δ ^ 2 - 2 := by
    rw [show qint δ 13 = δ * qint δ 12 - qint δ 11 from rfl, r12, r11]
    linear_combination (1 : K) * hp
  have r14 : qint δ 14 = δ ^ 5 - 3 * δ ^ 3 + δ := by
    rw [show qint δ 14 = δ * qint δ 13 - qint δ 12 from rfl, r13, r12]
    linear_combination (0 : K) * hp
  have r15 : qint δ 15 = 2 * δ ^ 4 - 6 * δ ^ 2 + 2 := by
    rw [show qint δ 15 = δ * qint δ 14 - qint δ 13 from rfl, r14, r13]
    linear_combination (0 : K) * hp
  have r16 : qint δ 16 = δ ^ 5 - 3 * δ ^ 3 + δ := by
    rw [show qint δ 16 = δ * qint δ 15 - qint δ 14 from rfl, r15, r14]
    linear_combination (0 : K) * hp
  have r17 : qint δ 17 = δ ^ 6 - 5 * δ ^ 4 + 7 * δ ^ 2 - 2 := by
    rw [show qint δ 17 = δ * qint δ 16 - qint δ 15 from rfl, r16, r15]
    linear_combination (0 : K) * hp
  have r18 : qint δ 18 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 3 * δ := by
    rw [show qint δ 18 = δ * qint δ 17 - qint δ 16 from rfl, r17, r16]
    linear_combination (0 : K) * hp
  have r19 : qint δ 19 = δ ^ 4 - 2 * δ ^ 2 + 1 := by
    rw [show qint δ 19 = δ * qint δ 18 - qint δ 17 from rfl, r18, r17]
    linear_combination (1 : K) * hp
  have r20 : qint δ 20 = -δ ^ 7 + 7 * δ ^ 5 - 12 * δ ^ 3 + 4 * δ := by
    rw [show qint δ 20 = δ * qint δ 19 - qint δ 18 from rfl, r19, r18]
    linear_combination (0 : K) * hp
  have r21 : qint δ 21 = δ ^ 4 - 2 * δ ^ 2 := by
    rw [show qint δ 21 = δ * qint δ 20 - qint δ 19 from rfl, r20, r19]
    linear_combination (-1 : K) * hp
  have r22 : qint δ 22 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 4 * δ := by
    rw [show qint δ 22 = δ * qint δ 21 - qint δ 20 from rfl, r21, r20]
    linear_combination (0 : K) * hp
  have r23 : qint δ 23 = δ ^ 6 - 5 * δ ^ 4 + 6 * δ ^ 2 - 1 := by
    rw [show qint δ 23 = δ * qint δ 22 - qint δ 21 from rfl, r22, r21]
    linear_combination (1 : K) * hp
  have r24 : qint δ 24 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ := by
    rw [show qint δ 24 = δ * qint δ 23 - qint δ 22 from rfl, r23, r22]
    linear_combination (0 : K) * hp
  have r25 : qint δ 25 = δ ^ 4 - 3 * δ ^ 2 + 1 := by
    rw [show qint δ 25 = δ * qint δ 24 - qint δ 23 from rfl, r24, r23]
    linear_combination (0 : K) * hp
  have r26 : qint δ 26 = δ ^ 3 - 2 * δ := by
    rw [show qint δ 26 = δ * qint δ 25 - qint δ 24 from rfl, r25, r24]
    linear_combination (0 : K) * hp
  have r27 : qint δ 27 = δ ^ 2 - 1 := by
    rw [show qint δ 27 = δ * qint δ 26 - qint δ 25 from rfl, r26, r25]
    linear_combination (0 : K) * hp
  have r28 : qint δ 28 = δ := by
    rw [show qint δ 28 = δ * qint δ 27 - qint δ 26 from rfl, r27, r26]
    linear_combination (0 : K) * hp
  have r29 : qint δ 29 = 1 := by
    rw [show qint δ 29 = δ * qint δ 28 - qint δ 27 from rfl, r28, r27]
    linear_combination (0 : K) * hp
  exact ⟨r11, r19, r29⟩

/-- The dimension of `V_0 ⊕ V_10 ⊕ V_18 ⊕ V_28` is a unit. -/
theorem dim_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0)
    (hℓ : IsUnit (2 * (((28 : ℕ) : K) + 2))) :
    ∃ d : K, d * ∑ l : Fin (28 + 1), (((if (l : ℕ) = 0 ∨ (l : ℕ) = 10 ∨ (l : ℕ) = 18 ∨ (l : ℕ) = 28
      then 1 else 0 : ℕ)) : K) * qint δ (l + 1) = 1 := by
  obtain ⟨c, hc⟩ := hℓ.exists_left_inv
  have hp := poly_eight hg h0
  obtain ⟨h11, h19, h29⟩ := qint_eight hg h0
  have h1 : ∑ l : Fin (28 + 1), (((if (l : ℕ) = 0 ∨ (l : ℕ) = 10 ∨ (l : ℕ) = 18 ∨ (l : ℕ) = 28
      then 1 else 0 : ℕ)) : K) * qint δ (l + 1) = 2 * δ ^ 4 - 4 * δ ^ 2 + 4 := by
    rw [Fin.sum_univ_eq_sum_range (fun l => (((if l = 0 ∨ l = 10 ∨ l = 18 ∨ l = 28
      then 1 else 0 : ℕ)) : K) * qint δ (l + 1))]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, h11, h19, h29]
    norm_num [h11, h19, h29, qint_one]
    ring
  refine ⟨2 * c * (2 * δ ^ 6 - 13 * δ ^ 4 + 19 * δ ^ 2 + 6), ?_⟩
  rw [h1]
  push_cast at hc
  linear_combination hc + 2 * c * (4 * δ ^ 2 - 6) * hp

/-- `[11] - 1` is a unit. -/
theorem isUnit_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0) :
    IsUnit (qint δ 11 - 1) := by
  have hp := poly_eight hg h0
  refine IsUnit.of_mul_eq_one (a := _) (-δ ^ 4 + 5 * δ ^ 2 - 4) ?_
  rw [(qint_eight hg h0).1]
  linear_combination -hp

/-- The same algebra with its universal element: the object represents the closed functions at the
vertex `0` of the graph. -/
theorem exists_rep_eight (T : MarkovTower δ ε) (hε : δ * ε = 1)
    (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) {q ι : K} (hq : IsUnit q)
    (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (28 + 2) = 0)
    (hz : (-q ^ 2) ^ (28 + 2) = -1) (hℓ : IsUnit (2 * (((28 : ℕ) : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (R : (pathAlg (actionEight T hε hg h0) hε 0 (μ := vecEight hg)
      (fun _ _ _ => rfl)).Rep B), IsSumOf (fun l : Fin (28 + 1) =>
      obj T hε hg l (by omega)) B
        (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 10 ∨ (l : ℕ) = 18 ∨ (l : ℕ) = 28 then 1 else 0) ∧
        letI := R.monObj
        IsCommMonObj B ∧ SeparableAlgebra.Separable B := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  have hB : (ι * q) ^ 60 = -1 := by
    rw [← hz, show 60 = 2 * (28 + 2) from rfl, pow_mul]; congr 1; linear_combination q ^ 2 * hι
  let H := actionEight T hε hg h0
  have hμ : ∀ a x, Adj (m := 8) edgesEight a x → weightEight hg a x =
    ((vecEight hg x * (vecEight hg a)⁻¹ : Kˣ) : K) := fun _ _ _ => rfl
  let t : ℕ → ℕ := fun i => if i = 0 ∨ i = 10 ∨ i = 18 ∨ i = 28 then 1 else 0
  have ht : ∀ i, t i ≤ 1 := fun i => by dsimp only [t]; split_ifs <;> omega
  have ht' : ∀ i, t i ≠ 0 → i = 0 ∨ i = 10 ∨ i = 18 ∨ i = 28 := fun i h => by
    by_contra h'; exact h (if_neg h')
  have he : ∀ i ≤ 28, i % 2 = 1 → t i = 0 := fun i _ hi => if_neg (by omega)
  have hr : ∀ n < 28, rk (cutE H.symm (· = (0 : Fin 8)) 0 H.inv H.sum n (jw δ n)) =
      fun _ => t (n + 1) := fun n hn => by
    refine (rk_end_eight hg h0 n (by omega) 0).trans ?_
    funext _
    rw [ends_eight n (by omega)]
    exact if_congr (by omega) rfl rfl
  have hF := free_elems_obj H hε 0 hg t rfl (fun i _ => ht i) hr
  obtain ⟨B, hB', ⟨R⟩⟩ := exists_monObj H hε 0 hg hq hδ hι h0 hz hℓ hμ t rfl (fun i _ => ht i) he
    (by decide) hr
  obtain ⟨d, hd⟩ := dim_eight hg h0 hℓ
  -- the twists of the summands
  have hθ : ∀ l ≤ 28, t l ≠ 0 → l % 2 = 0 ∧ (ι * q) ^ (l * (l + 2)) = 1 := fun l _ hl => by
    obtain rfl | rfl | rfl | rfl := ht' l hl
    · exact ⟨rfl, pow_zero _⟩
    · exact ⟨rfl, by rw [show 10 * (10 + 2) = 60 * 2 from rfl, pow_mul, hB]; norm_num⟩
    · exact ⟨rfl, by rw [show 18 * (18 + 2) = 60 * 6 from rfl, pow_mul, hB]; norm_num⟩
    · exact ⟨rfl, by rw [show 28 * (28 + 2) = 60 * 14 from rfl, pow_mul, hB]; norm_num⟩
  -- elements over the same summand
  have hself : ∀ i (hi : i ≤ 28), i = 10 ∨ i = 18 ∨ i = 28 →
      ∀ x y : (pathLinAlg H hε 0 hμ).obj (obj T hε hg i (by omega)),
        (pathLinAlg H hε 0 hμ).Com x y := fun i hi hi3 => by
    refine com_same H hε 0 hμ hg hq hδ hι h0 hz hℓ hF (by omega) he (by omega) hi (ht _)
      fun m hm hm' htm => ?_
    rw [(hθ i hi (by rw [show t i = 1 from if_pos (Or.inr hi3)]; exact one_ne_zero)).2]
    obtain h | h | h | h := ht' _ htm
    · obtain rfl : m = 0 := by omega
      obtain rfl | rfl | rfl := hi3 <;> norm_num
    · obtain rfl : m = 5 := by omega
      rw [show 2 * 5 * (5 + 1) = 60 from rfl, hB]
      obtain rfl | rfl | rfl := hi3 <;> first | omega | norm_num
    · obtain rfl : m = 9 := by omega
      rw [show 2 * 9 * (9 + 1) = 60 * 3 from rfl, pow_mul (ι * q) 60, hB]
      obtain rfl | rfl | rfl := hi3 <;> first | omega | norm_num
    · omega
  -- the pair `V_28`, `V_10`
  obtain ⟨hca, hgen⟩ := com_sign H hε 0 hμ hg hq hδ hι h0 hz hℓ hF (z := 28) (i := 10) (j := 18)
    (by omega) (by omega) (by omega) rfl rfl rfl (by decide)
    (fun m _ hm' => by unfold fusionN; rw [if_neg (by omega)])
    (fun l _ hl hf => by
      have h1 := ht' l hl
      unfold fusionN at hf
      have : l ≤ 10 + 10 := by by_contra h; exact hf (if_neg fun h' => h h'.1)
      omega)
    (fun c => hself 28 (by omega) (by omega) c c) (isUnit_eight hg h0)
    (loop_obj hε hg hq hδ hι h0 hz hℓ (by omega) (by omega) rfl (hθ 10 (by omega) one_ne_zero).2)
  have hall := com_all H hε 0 hμ hg hq hδ hι h0 hz hℓ hF hθ (z := 28) (i := 10) (j := 18)
    (by omega) (by omega) (by omega) hself hca hgen
  exact ⟨B, R, hB', comm_and_separable H hε 0 hμ hg hq hδ hι h0 hz hℓ hF (by omega) rfl
    (fun i _ => ht i) hθ (fun i hi j hj hti htj x y => hall i hi j hj (ht' i hti) (ht' j htj) x y)
    hd hB' R⟩

/-- **The algebra of type `E₈` is commutative and separable.** -/
theorem comm_separable_eight (T : MarkovTower δ ε) (hε : δ * ε = 1)
    (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) {q ι : K} (hq : IsUnit q)
    (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (28 + 2) = 0)
    (hz : (-q ^ 2) ^ (28 + 2) = -1) (hℓ : IsUnit (2 * (((28 : ℕ) : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (_ : MonObj B), IsSumOf (fun l : Fin (28 + 1) =>
      obj T hε hg l (by omega)) B
        (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 10 ∨ (l : ℕ) = 18 ∨ (l : ℕ) = 28 then 1 else 0) ∧
        IsCommMonObj B ∧ SeparableAlgebra.Separable B := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  obtain ⟨B, R, hB, h⟩ := exists_rep_eight T hε hg hq hδ hι h0 hz hℓ
  exact ⟨B, R.monObj, hB, h⟩

end QOU.HeckeTemperleyLieb.TLPathPresheaf
