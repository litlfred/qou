import BraidKnotOctonion.MixedTensor.Frobenius
import BraidKnotOctonion.MixedTensor.Density
import BraidKnotOctonion.MixedTensor.Bend
import BraidKnotOctonion.QuantumGLHWDimEq
import HeckeTemperleyLieb.NumSYTPos

/-!
# Highest-weight vectors of the mixed tensor space

`q ≠ 0` is not a root of unity. For a weight `μ` let `μ⁺ = μ − n` and `μ⁻ = n − μ` (truncated subtraction), so that the
staircase `μ − n` is `μ⁺ − μ⁻`.

* `hw_word_ne_bot`, `hw_dword_ne_bot`: `V^{⊗k}` has highest-weight vectors of each dominant weight of size `k`, and `W^{⊗l}`
  of each weight `l − β`, `β` antidominant of size `l`.
* `hw_mixed_ne_bot`: if `μ⁺` has size `k` and `μ⁻` size `l`, then `V^{⊗k} ⊗ W^{⊗l}` has highest-weight vectors of weight
  `μ⁺ + l − μ⁻`, and `V^{⊗(k+s)} ⊗ W^{⊗(l+s)}` of weight `μ⁺ + l + s − μ⁻`.
* `rows_of_top`: if `μ⁺` has size `m`, the highest-weight vectors of weight `μ` in `V^{⊗m} ⊗ W^{⊗n}` are highest-weight vectors
  in each of the two factors.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL QOU.SchurWeyl
open GenericParameter

variable {K : Type*} [Field K] {d : ℕ} {m n : ℕ}

/-! ## Reversal of the letters -/

theorem lowerEnd_rev {R : Type*} [CommRing R] (q qi : R) {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    ∀ {n : ℕ} (v : Tensor R d n) (a : Fin n → Fin d),
      lowerEnd qi q n i j (fun b => v (Fin.rev ∘ b)) a = raiseEnd q qi n j.rev i.rev v (Fin.rev ∘ a)
  | 0, v, a => by rw [lowerEnd, raiseEnd, endOf_lowerOp_zero, endOf_raiseOp_zero]; rfl
  | n + 1, v, a => by
    obtain ⟨⟨a, x⟩, rfl⟩ := (snocE d n).surjective a
    have h : ∀ (b : Fin n → Fin d) y, (Fin.rev ∘ (Fin.snoc b y : Fin (n + 1) → Fin d) : Fin (n + 1) → Fin d) =
        Fin.snoc (Fin.rev ∘ b) y.rev := fun b y => by
      funext k
      refine Fin.lastCases ?_ (fun k => ?_) k
      · simp only [Function.comp_apply, Fin.snoc_last]
      · simp only [Function.comp_apply, Fin.snoc_castSucc]
    have hk : kap qi q i j x = kap q qi j.rev i.rev x.rev := by
      have := ne_of_succ hij
      simp only [kap, Fin.rev_inj]
      split_ifs <;> simp_all
    rw [snocE_apply, h, lowerEnd_snoc', raiseEnd_snoc', hk]
    simp only [h, Fin.rev_inj]
    rw [lowerEnd_rev q qi hij fun b => v (Fin.snoc b x.rev)]

theorem content_rev (b : Fin n → Fin d) (x : Fin d) : content (Fin.rev ∘ b) x = content b x.rev := by
  rw [content_eq_sum, content_eq_sum]
  exact sum_congr rfl fun k _ => by rw [Function.comp_apply]; simp only [Fin.rev_eq_iff]

theorem exponent_eq (b : Fin n → Fin d) (x : Fin d) : (∑ k, if x = b k then 0 else 1) = n - content b x := by
  have h : (∑ k, if x = b k then 0 else 1) + content b x = n := by
    rw [content_eq_sum, ← sum_add_distrib]
    refine (sum_congr rfl fun k _ => ?_).trans (by rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]; rfl : ∑ _k : Fin n, 1 = n)
    by_cases h : x = b k
    · rw [if_pos h, if_pos h.symm]
    · rw [if_neg h, if_neg (Ne.symm h)]
  omega

theorem content_le (a : Fin n → Fin d) (x : Fin d) : content a x ≤ n := by
  rw [content]; exact (card_filter_le _ _).trans (by rw [card_univ, Fintype.card_fin])

/-! ## The two factors -/

section Field

variable {q : K} (hq : q ≠ 0) (hgen : NotRootOfUnity q)

include hq hgen

/-- Weights of highest-weight vectors in `V^{⊗n}`. -/
theorem content_of_hw_word {μ : Fin d → ℕ} {v : Tensor K d n} (hv : v ∈ hw (word q q⁻¹ n) μ) {a : Fin n → Fin d}
    (ha : v a ≠ 0) : content a = μ := funext fun x => by
  have h1 := mul_right_cancel₀ ha (hv.1 (fun y => if y = x then q else 1) a)
  change ∏ k, (fun y => if y = x then q else (1 : K)) (a k) = _ at h1
  rw [prod_eq_prod_pow_content (fun y => if y = x then q else (1 : K)) a] at h1
  simp only [ite_pow, one_pow, prod_ite_eq', mem_univ, if_true] at h1
  exact pow_left_injective hq hgen h1

omit hq hgen in
theorem mem_hw_word {q qi : K} {μ : Fin d → ℕ} {v : Tensor K d n} (h : ∀ a, v a ≠ 0 → content a = μ)
    (h' : ∀ i j : Fin d, (j : ℕ) = i + 1 → raiseEnd q qi n i j v = 0) : v ∈ hw (word q qi n) μ := by
  refine ⟨fun g a => ?_, h'⟩
  by_cases ha : v a = 0
  · rw [ha, mul_zero, mul_zero]
  · change (∏ k, g (a k)) * _ = _
    rw [prod_eq_prod_pow_content, h a ha]

omit hq hgen in
theorem mem_hw_dword {q qi : K} {β : Fin d → ℕ} {v : Tensor K d n} (h : ∀ a, v a ≠ 0 → content a = β)
    (h' : ∀ i j : Fin d, (j : ℕ) = i + 1 → lowerEnd qi q n i j v = 0) : v ∈ hw (dword q qi n) fun x => n - β x := by
  refine ⟨fun g a => ?_, h'⟩
  by_cases ha : v a = 0
  · rw [ha, mul_zero, mul_zero]
  · rw [dword_wt]
    simp only [exponent_eq, h a ha]

theorem hw_word_ne_bot [NeZero d] {μ : Fin d → ℕ} (hμ : IsDom μ) (hs : ∑ x, μ x = n) : hw (word q q⁻¹ n) μ ≠ ⊥ := by
  cases n with
  | zero =>
    have h0 : μ = 0 := funext fun x => (sum_eq_zero_iff.1 hs) x (mem_univ x)
    subst h0
    rw [hw_word_zero (Summand.refl _)]
    intro h
    have h1 : (fun _ => 1 : (Fin 0 → Fin d) → K) ∈ (⊥ : Submodule K _) := h ▸ Submodule.mem_top
    exact one_ne_zero (congrFun ((Submodule.mem_bot K).1 h1) Fin.elim0)
  | succ M =>
    rw [hw_word_of hq hgen]
    intro h
    have h1 := finrank_hwSpace_eq_numSYT q hq hgen M μ hμ hs
    rw [h, finrank_bot] at h1
    exact (QOU.Mathlib.numStandardYoungTableaux_pos _).ne h1

theorem hw_dword_ne_bot [NeZero d] {β : Fin d → ℕ} (hβ : ∀ i j : Fin d, (j : ℕ) = i + 1 → β j ≤ β i) (hs : ∑ x, β x = n) :
    ∃ v ∈ hw (dword q q⁻¹ n) fun x => n - β x, v ≠ 0 := by
  have h1 : hw (word q q⁻¹ n) (fun x => β x.rev) ≠ ⊥ := hw_word_ne_bot hq hgen
    (fun i j hij => hβ j.rev i.rev (by rw [Fin.val_rev, Fin.val_rev]; omega))
    ((Equiv.sum_comp Fin.revPerm β).trans hs)
  obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h1
  refine ⟨fun b => v (Fin.rev ∘ b), mem_hw_dword (fun b hb => funext fun x => ?_) (fun i j hij => funext fun b => ?_), fun h => hv0 ?_⟩
  · have h2 := congrFun (content_of_hw_word hq hgen hv hb) x.rev
    rwa [content_rev, Fin.rev_rev] at h2
  · rw [lowerEnd_rev q q⁻¹ hij]
    exact congrFun (hv.2 j.rev i.rev (by rw [Fin.val_rev, Fin.val_rev]; omega)) _
  · funext b
    have h2 := congrFun h (Fin.rev ∘ b)
    simpa only [← Function.comp_assoc, Fin.rev_involutive.comp_self, Function.id_comp] using h2

/-! ## The mixed tensor space -/

theorem weight_of_mem {μ : Fin d → ℕ} {v : (Fin m → Fin d) × (Fin n → Fin d) → K} (hv : v ∈ hw (mixed q q⁻¹ m n) μ)
    {a : Fin m → Fin d} {b : Fin n → Fin d} (hab : v (a, b) ≠ 0) (x : Fin d) : μ x + content b x = content a x + n :=
  weight_of_mem_hw (q := Units.mk0 q hq) hgen hv hab x

omit hgen in
theorem cup_mem_hw {μ : Fin d → ℕ} {v : (Fin m → Fin d) × (Fin n → Fin d) → K} (hv : v ∈ hw (mixed q q⁻¹ m n) μ) :
    cup q m n v ∈ hw (mixed q q⁻¹ (m + 1) (n + 1)) fun x => μ x + 1 := by
  refine ⟨fun h p => ?_, fun i j hij => ?_⟩
  · have h1 := congrFun (cup_wt q q⁻¹ h v) p
    rw [show (fun p => (mixed q q⁻¹ m n).wt h p * v p) = (∏ x, h x ^ μ x) • v from funext fun p => hv.1 h p, map_smul] at h1
    refine h1.trans ?_
    change (∏ y, h y) * ((∏ x, h x ^ μ x) * _) = _
    rw [← mul_assoc, ← prod_mul_distrib]
    exact congrArg (· * _) (prod_congr rfl fun x _ => (pow_succ' _ _).symm)
  · rw [← cup_up (mul_inv_cancel₀ hq) hij, hv.2 i j hij, map_zero]

theorem cup_ne_zero [NeZero d] {v : (Fin m → Fin d) × (Fin n → Fin d) → K} (hv : v ≠ 0) : cup q m n v ≠ 0 := fun h => hv <| by
  have h1 := cap_cup (q := q) v
  rw [h, map_zero] at h1
  exact (eq_zero_or_eq_zero_of_smul_eq_zero h1.symm).resolve_left (sum_pow_ne_zero (q := Units.mk0 q hq) hgen (NeZero.ne d))

theorem hw_mixed_ne_bot [NeZero d] {α β : Fin d → ℕ} (hα : IsDom α) (hβ : ∀ i j : Fin d, (j : ℕ) = i + 1 → β j ≤ β i)
    (hm : ∑ x, α x = m) (hn : ∑ x, β x = n) : ∀ s, ∃ v ∈ hw (mixed q q⁻¹ (m + s) (n + s)) (fun x => α x + (n - β x) + s), v ≠ 0
  | 0 => by
    obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot (hw_word_ne_bot hq hgen hα hm)
    obtain ⟨w, hw', hw0⟩ := hw_dword_ne_bot hq hgen hβ hn
    refine ⟨fun p => v p.1 * w p.2, ⟨fun h p => ?_, fun i j hij => ?_⟩, fun h => ?_⟩
    · have h1 := hv.1 h p.1
      have h2 := hw'.1 h p.2
      change (word q q⁻¹ m).wt h p.1 * (dword q q⁻¹ n).wt h p.2 * (v p.1 * w p.2) = _
      simp only [add_zero, pow_add, prod_mul_distrib]
      linear_combination (dword q q⁻¹ n).wt h p.2 * w p.2 * h1 + (∏ x, h x ^ α x) * v p.1 * h2
    · funext ⟨a, b⟩
      have h1 : raiseEnd q q⁻¹ m i j v = 0 := hv.2 i j hij
      have h2 : lowerEnd q⁻¹ q n i j w = 0 := hw'.2 i j hij
      rw [mixed_up_apply (mul_inv_cancel₀ hq) hij]
      have h3 : raiseEnd q q⁻¹ m i j (fun a => v a * w b) = 0 := by
        rw [show (fun a => v a * w b) = w b • v from funext fun a => mul_comm _ _, map_smul, h1, smul_zero]
      have h4 : lowerEnd q⁻¹ q n i j (fun b => v a * w b) = 0 := by
        rw [show (fun b => v a * w b) = v a • w from rfl, map_smul, h2, smul_zero]
      exact (congrArg₂ (fun x y => _ * x + y) (congrFun h3 a) (congrFun h4 b)).trans (by simp)
    · obtain ⟨a, ha⟩ := Function.ne_iff.1 hv0
      obtain ⟨b, hb⟩ := Function.ne_iff.1 hw0
      exact mul_ne_zero ha hb (congrFun h (a, b))
  | s + 1 => by
    obtain ⟨v, hv, hv0⟩ := hw_mixed_ne_bot hα hβ hm hn s
    exact ⟨cup q (m + s) (n + s) v, cup_mem_hw hq hv, cup_ne_zero hq hgen hv0⟩

/-- `e` is not `0` on the highest-weight vectors of weight `μ` with `|μ⁺| ≤ m`. -/
theorem exists_e_ne_zero [NeZero d] {α β μ : Fin d → ℕ} (hα : IsDom α) (hβ : ∀ i j : Fin d, (j : ℕ) = i + 1 → β j ≤ β i) {s : ℕ}
    (hm : m = ∑ x, α x + s) (hn : n = ∑ x, β x + s) (hμ : ∀ x, μ x = α x + (∑ x, β x - β x) + s + 1) :
    ∃ x ∈ hw (mixed q q⁻¹ (m + 1) (n + 1)) μ, con0 K d q (m + 1) (n + 1) x ≠ 0 := by
  obtain rfl : μ = _ := funext hμ
  subst hm hn
  obtain ⟨v, hv, hv0⟩ := hw_mixed_ne_bot hq hgen hα hβ rfl rfl s
  refine ⟨_, cup_mem_hw hq hv, ?_⟩
  change cup q _ _ (cap q _ _ (cup q _ _ v)) ≠ 0
  rw [cap_cup, map_smul]
  exact smul_ne_zero (sum_pow_ne_zero (q := Units.mk0 q hq) hgen (NeZero.ne d)) (cup_ne_zero hq hgen hv0)

omit hq hgen in
theorem raise_ne_zero {q qi : K} {i j : Fin d} (hij : (j : ℕ) = i + 1) {v : Tensor K d n} {a : Fin n → Fin d}
    (h : raiseEnd q qi n i j v a ≠ 0) : ∃ c, v c ≠ 0 ∧ content a j = content c j + 1 := by
  rw [raiseEnd, endOf_apply] at h
  obtain ⟨c, -, hc⟩ := exists_ne_zero_of_sum_ne_zero h
  exact ⟨c, right_ne_zero_of_mul hc, (content_of_raiseOp_ne_zero q qi hij (left_ne_zero_of_mul hc)).1⟩

/-- Highest-weight vectors of weight `μ` with `|μ⁺| = m` are highest-weight vectors in each factor. -/
theorem rows_of_top {μ : Fin d → ℕ} (hs : ∑ x, (μ x - n) = m) {v : (Fin m → Fin d) × (Fin n → Fin d) → K}
    (hv : v ∈ hw (mixed q q⁻¹ m n) μ) :
    (∀ b, (fun a => v (a, b)) ∈ hw (word q q⁻¹ m) fun x => μ x - n) ∧
      ∀ a, (fun b => v (a, b)) ∈ hw (dword q q⁻¹ n) fun x => n - (n - μ x) := by
  have hc : ∀ a b, v (a, b) ≠ 0 → content a = fun x => μ x - n := fun a b hab => by
    have h1 : ∀ x ∈ univ, μ x - n ≤ content a x := fun x _ => by have := weight_of_mem hq hgen hv hab x; omega
    exact funext fun x => ((sum_eq_sum_iff_of_le h1).1 (hs.trans (sum_content a).symm) x (mem_univ x)).symm
  have hc' : ∀ a b, v (a, b) ≠ 0 → content b = fun x => n - μ x := fun a b hab => funext fun x => by
    have h1 := weight_of_mem hq hgen hv hab x
    have h2 := congrFun (hc a b hab) x
    simp only at h2
    omega
  have hu : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ a b, raiseEnd q q⁻¹ m i j (fun a => v (a, b)) a = 0 := fun i j hij a b => by
    by_contra h
    obtain ⟨c, h1, h2⟩ := raise_ne_zero hij h
    have h3 := congrFun (hv.2 i j hij) (a, b)
    rw [mixed_up_apply (mul_inv_cancel₀ hq) hij] at h3
    have h4 : lowerEnd q⁻¹ q n i j (fun b => v (a, b)) b ≠ 0 := fun h5 => by
      rw [h5, add_zero] at h3
      refine mul_ne_zero (prod_ne_zero_iff.2 fun k _ => ?_) h h3
      unfold kap; split_ifs <;> simp [hq]
    have h5 : ∃ c, v (a, c) ≠ 0 := by
      by_contra h6
      push_neg at h6
      exact h4 (by rw [show (fun b => v (a, b)) = 0 from funext h6, map_zero]; rfl)
    obtain ⟨c', h5⟩ := h5
    rw [hc a c' h5, hc c b h1] at h2
    simp only at h2
    omega
  refine ⟨fun b => mem_hw_word (fun a ha => hc a b ha) fun i j hij => funext fun a => hu i j hij a b,
    fun a => mem_hw_dword (β := fun x => n - μ x) (fun b hb => hc' a b hb) fun i j hij => funext fun b => ?_⟩
  have h3 := congrFun (hv.2 i j hij) (a, b)
  rwa [mixed_up_apply (mul_inv_cancel₀ hq) hij, hu i j hij, mul_zero, zero_add] at h3

end Field

end QOU.SchurWeyl.MixedTensor
