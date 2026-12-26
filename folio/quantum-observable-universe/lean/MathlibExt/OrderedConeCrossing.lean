import MathlibExt.OrderedConeCocyclePerm
import Mathlib.GroupTheory.Perm.Fin

/-!
# How the degree changes along a segment

Let `V` have dimension `n + 1` over an ordered commutative ring, with a volume form `ω`, and let `X` be a tuple of
`n + 1` vectors. `deg ω X y` is the sign of `ω X` when `y` is in the cone on `X`, and `0` when it is not. For `n`
vectors `t` the *crossing number* `cross ω y' t y` is the sign with which the segment from `y'` to `y` meets the cone
on `t`: it is the degree at `y` of the tuple `(-y', t)`, because `y` is in the cone on `-y'` and `t` exactly when some
`r y + c y'` with `r > 0` and `c ≥ 0` is in the cone on `t`.

For generic `y` and `y'` the difference `deg ω X y - deg ω X y'` is the alternating sum of the crossing numbers of the
faces of `X` (`deg_sub_deg`). The crossing number is alternating in `t` (`cross_perm`).

**Why.** If `y'` is not in the cone on `X`, a linear functional is positive on `X` and on `-y'`, and the statement is
the cocycle identity `sum_deg_faces` for the `n + 2` vectors `(-y', X)`. If `y` is not in the cone, exchange `y` and
`y'`: both sides change sign. If both are in the cone, the segment is in its interior and meets no face.

No division is used: every statement is over a linearly ordered commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrderedConeCocycle

open Finset Module

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  {V : Type*} [AddCommGroup V] [Module K V] {n : ℕ}

/-- The crossing number of the segment from `y'` to `y` with the cone on `t`. -/
def cross (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (y' : V) (t : Fin n → V) (y : V) : ℤ :=
  deg ω (Fin.cons (-y') t : Fin (n + 1) → V) y

omit [IsStrictOrderedRing K] in
theorem mem_cone_cons {y y' : V} {t : Fin n → V} :
    y ∈ cone (K := K) (Fin.cons (-y') t : Fin (n + 1) → V) ↔
      ∃ r : K, 0 < r ∧ ∃ c : K, 0 ≤ c ∧ ∃ a : Fin n → K, (∀ i, 0 ≤ a i) ∧
        r • y + c • y' = ∑ i, a i • t i := by
  constructor
  · rintro ⟨r, hr, a, ha, h⟩
    refine ⟨r, hr, a 0, ha 0, fun i => a i.succ, fun i => ha _, ?_⟩
    rw [h, Fin.sum_univ_succ]
    simp
  · rintro ⟨r, hr, c, hc, a, ha, h⟩
    refine ⟨r, hr, Fin.cons c a, fun i => ?_, ?_⟩
    · refine Fin.cases ?_ (fun k => ?_) i
      · simpa using hc
      · simpa using ha k
    · rw [Fin.sum_univ_succ]
      simp only [Fin.cons_zero, Fin.cons_succ, ← h]
      module

omit [IsStrictOrderedRing K] in
/-- A tuple with a repeated vector is not crossed. -/
theorem cross_of_not_injective {S : Type*} (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (y' : V) (b : S → V) {t : Fin n → S}
    (ht : ¬ Function.Injective t) (y : V) : cross ω y' (b ∘ t) y = 0 := by
  have h : ω (Fin.cons (-y') (b ∘ t) : Fin (n + 1) → V) = 0 := by
    refine ω.map_eq_zero_of_not_injective _ fun h => ht ?_
    exact Function.Injective.of_comp (f := b) (h.comp (Fin.succ_injective n))
  rw [cross, deg_of_apply_eq_zero h, Pi.zero_apply]

/-- **The crossing number is alternating.** -/
theorem cross_perm (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (y' : V) (t : Fin n → V) (π : Equiv.Perm (Fin n)) (y : V) :
    cross ω y' (t ∘ π) y = (Equiv.Perm.sign π : ℤ) * cross ω y' t y := by
  have h : (Fin.cons (-y') (t ∘ π) : Fin (n + 1) → V) =
      (Fin.cons (-y') t : Fin (n + 1) → V) ∘ Equiv.Perm.decomposeFin.symm (0, π) := by
    funext i
    refine Fin.cases ?_ (fun k => ?_) i <;> simp
  rw [cross, h, deg_perm, Equiv.Perm.decomposeFin.symm_sign, if_pos rfl, one_mul, cross]

omit [AddCommGroup V] in
/-- The last `n + 1` faces of a tuple with a new first vector. -/
theorem cons_comp_succAbove (v : V) (X : Fin (n + 1) → V) (j : Fin (n + 1)) :
    (Fin.cons v X : Fin (n + 2) → V) ∘ j.succ.succAbove = Fin.cons v (X ∘ j.succAbove) := by
  funext i
  refine Fin.cases ?_ (fun k => ?_) i <;> simp

/-- The case where `y'` is separated from the cone. -/
theorem deg_eq_sum_cross (hV : TopDegree K V n) (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (X : Fin (n + 1) → V)
    (φ : V →ₗ[K] K) (hφ : ∀ k, 0 < φ (X k)) {y y' : V} (hy' : 0 < φ y')
    (hs : ∀ i j, i ≠ j → ¬ Special (K := K) (Fin.cons (-y') X : Fin (n + 2) → V) i j y)
    (χ : V →ₗ[K] K) (hχ : ∀ k, 0 ≤ χ (X k)) (hχ' : χ y' < 0) :
    deg ω X y = ∑ j : Fin (n + 1), (-1) ^ (j : ℕ) * cross ω y' (X ∘ j.succAbove) y := by
  have h := sum_deg_faces hV ω (Fin.cons (-y') X : Fin (n + 2) → V) ((φ y' + 1) • χ + (-χ y') • φ)
    (fun k => by
      refine Fin.cases ?_ (fun k => ?_) k
      · simp only [Fin.cons_zero, LinearMap.add_apply, LinearMap.smul_apply, map_neg, smul_eq_mul]
        nlinarith
      · simp only [Fin.cons_succ, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
        exact add_pos_of_nonneg_of_pos (mul_nonneg (by linarith) (hχ k)) (mul_pos (by linarith) (hφ k))) hs
  rw [Fin.sum_univ_succ] at h
  have e : (Fin.cons (-y') X : Fin (n + 2) → V) ∘ (0 : Fin (n + 2)).succAbove = X := by
    funext i; simp
  simp only [cons_comp_succAbove, e, Fin.val_zero, pow_zero, one_mul, Fin.val_succ] at h
  rw [eq_neg_of_add_eq_zero_left h, ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun j _ => by rw [cross, pow_succ]; ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- A generic point is not in the span of a face. -/
theorem ne_sum_of_not_special {v y : V} {X : Fin (n + 1) → V} {j : Fin (n + 1)}
    (hs : ¬ Special (K := K) (Fin.cons v X : Fin (n + 2) → V) 0 j.succ y) {r : K} (hr : r ≠ 0) (a : Fin n → K) :
    r • y ≠ ∑ i, a i • X (j.succAbove i) := fun h => by
  refine hs ⟨r, hr, Fin.cons 0 (Fin.insertNth j 0 a : Fin (n + 1) → K), by simp, by simp, ?_⟩
  rw [h, Fin.sum_univ_succ, Fin.cons_zero, zero_smul, zero_add]
  simp only [Fin.cons_succ]
  rw [Fin.sum_univ_succAbove _ j]
  simp

/-- The crossing number changes sign when the segment is reversed. -/
theorem cross_symm (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) {y y' : V} {t : Fin n → V}
    (h : ∀ r : K, r ≠ 0 → ∀ a : Fin n → K, r • y ≠ ∑ i, a i • t i)
    (h' : ∀ r : K, r ≠ 0 → ∀ a : Fin n → K, r • y' ≠ ∑ i, a i • t i) :
    cross ω y' t y = - cross ω y t y' := by
  -- a positive relation between `y`, `y'` and `t`
  have key : ∀ {y y' : V}, (∀ r : K, r ≠ 0 → ∀ a : Fin n → K, r • y ≠ ∑ i, a i • t i) →
      y ∈ cone (K := K) (Fin.cons (-y') t : Fin (n + 1) → V) →
      ∃ r : K, 0 < r ∧ ∃ c : K, 0 < c ∧ ∃ a : Fin n → K, (∀ i, 0 ≤ a i) ∧
        r • y + c • y' = ∑ i, a i • t i := fun {y y'} h hy => by
    obtain ⟨r, hr, c, hc, a, ha, e⟩ := mem_cone_cons.1 hy
    refine ⟨r, hr, c, hc.lt_of_ne fun h0 => h r hr.ne' a ?_, a, ha, e⟩
    rw [← e, ← h0, zero_smul, add_zero]
  by_cases hy : y ∈ cone (K := K) (Fin.cons (-y') t : Fin (n + 1) → V)
  · obtain ⟨r, hr, c, hc, a, ha, e⟩ := key h hy
    have hy2 : y' ∈ cone (K := K) (Fin.cons (-y) t : Fin (n + 1) → V) :=
      mem_cone_cons.2 ⟨c, hc, r, hr.le, a, ha, by rw [add_comm, e]⟩
    let f : V →ₗ[K] K := ω.toMultilinearMap.toLinearMap (Fin.cons 0 t) 0
    have hf : ∀ v, f v = ω (Fin.cons v t : Fin (n + 1) → V) := fun v => by
      show ω (Function.update (Fin.cons 0 t) 0 v) = _
      rw [Fin.update_cons_zero]
    have h1 : r * f y + c * f y' = 0 := by
      have := congrArg f e
      rw [map_add, map_smul, map_smul, map_sum, smul_eq_mul, smul_eq_mul] at this
      rw [this]
      refine Finset.sum_eq_zero fun i _ => ?_
      rw [map_smul, hf, ω.map_eq_zero_of_eq (i := 0) (j := i.succ) _ (by simp) (Fin.succ_ne_zero i).symm,
        smul_zero]
    have h2 : SignType.sign (f y) = - SignType.sign (f y') := by
      rcases lt_trichotomy (f y') 0 with h3 | h3 | h3
      · rw [sign_neg h3, neg_neg, sign_pos]
        by_contra h4; push_neg at h4; nlinarith
      · rw [h3, mul_zero, add_zero] at h1
        rw [h3, (mul_eq_zero.1 h1).resolve_left hr.ne']; simp
      · rw [sign_pos h3, sign_neg]
        by_contra h4; push_neg at h4; nlinarith
    rw [cross, cross, deg_of_mem hy, deg_of_mem hy2, ← hf, ← hf, map_neg f, map_neg f, Left.sign_neg, Left.sign_neg,
      h2]
    simp
  · have hy2 : y' ∉ cone (K := K) (Fin.cons (-y) t : Fin (n + 1) → V) := fun hy2 => hy <| by
      obtain ⟨r, hr, c, hc, a, ha, e⟩ := key h' hy2
      exact mem_cone_cons.2 ⟨c, hc, r, hr.le, a, ha, by rw [add_comm, e]⟩
    rw [cross, cross, deg_of_notMem hy, deg_of_notMem hy2, neg_zero]

/-- **The change of the degree along a segment** is the sum of the crossing numbers of the faces. -/
theorem deg_sub_deg (hV : TopDegree K V n) (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (X : Fin (n + 1) → V)
    (φ : V →ₗ[K] K) (hφ : ∀ k, 0 < φ (X k)) {y y' : V} (hy : 0 < φ y) (hy' : 0 < φ y')
    (hs : ∀ i j, i ≠ j → ¬ Special (K := K) (Fin.cons (-y') X : Fin (n + 2) → V) i j y)
    (hs' : ∀ i j, i ≠ j → ¬ Special (K := K) (Fin.cons (-y) X : Fin (n + 2) → V) i j y') :
    deg ω X y - deg ω X y' = ∑ j : Fin (n + 1), (-1) ^ (j : ℕ) * cross ω y' (X ∘ j.succAbove) y := by
  have o : ∀ j : Fin (n + 1), ∀ r : K, r ≠ 0 → ∀ a : Fin n → K, r • y ≠ ∑ i, a i • (X ∘ j.succAbove) i :=
    fun j r hr a => ne_sum_of_not_special (hs 0 j.succ (Fin.succ_ne_zero j).symm) hr a
  have o' : ∀ j : Fin (n + 1), ∀ r : K, r ≠ 0 → ∀ a : Fin n → K, r • y' ≠ ∑ i, a i • (X ∘ j.succAbove) i :=
    fun j r hr a => ne_sum_of_not_special (hs' 0 j.succ (Fin.succ_ne_zero j).symm) hr a
  by_cases hD : ω X = 0
  · rw [deg_of_apply_eq_zero hD]
    by_cases hall : ∀ j : Fin (n + 1), ω (Fin.cons (-y') (X ∘ j.succAbove) : Fin (n + 1) → V) = 0
    · rw [Finset.sum_eq_zero fun j _ => by rw [cross, deg_of_apply_eq_zero (hall j)]; simp]
      simp
    push_neg at hall
    obtain ⟨j, hj⟩ := hall
    let f : V →ₗ[K] K := ω.toMultilinearMap.toLinearMap (Fin.cons 0 (X ∘ j.succAbove)) 0
    have hf : ∀ v, f v = ω (Fin.cons v (X ∘ j.succAbove) : Fin (n + 1) → V) := fun v => by
      show ω (Function.update (Fin.cons 0 (X ∘ j.succAbove)) 0 v) = _
      rw [Fin.update_cons_zero]
    have hX : ∀ k, f (X k) = 0 := fun k => by
      rw [hf]
      rcases Fin.eq_self_or_eq_succAbove j k with rfl | ⟨a, rfl⟩
      · have e : (Fin.cons (X k) (X ∘ k.succAbove) : Fin (n + 1) → V) = X ∘ k.cycleRange.symm := by
          funext i
          refine Fin.cases ?_ (fun l => ?_) i <;> simp
        rw [e, ω.map_perm, hD, smul_zero]
      · exact ω.map_eq_zero_of_eq (i := 0) (j := a.succ) _ (by simp) (Fin.succ_ne_zero a).symm
    rw [← hf, map_neg, neg_ne_zero] at hj
    rw [← deg_of_apply_eq_zero (K := K) hD]
    have h0 : deg ω X y' = 0 := by rw [deg_of_apply_eq_zero hD, Pi.zero_apply]
    rw [h0, sub_zero]
    rcases hj.lt_or_gt with hj | hj
    · exact deg_eq_sum_cross hV ω X φ hφ hy' hs f (fun k => (hX k).ge) hj
    · exact deg_eq_sum_cross hV ω X φ hφ hy' hs (-f) (fun k => by simp [hX k]) (by simpa using hj)
  -- a point off the cone is separated from it by a Cramer coordinate
  have sep : ∀ {z : V}, z ∉ cone (K := K) X → ∃ χ : V →ₗ[K] K, (∀ k, 0 ≤ χ (X k)) ∧ χ z < 0 := fun {z} hz => by
    obtain ⟨i, hi⟩ := not_forall.1 ((mem_cone_iff hV hD).not.1 hz)
    refine ⟨ω X • ω.toMultilinearMap.toLinearMap X i, fun k => ?_, not_le.1 hi⟩
    show 0 ≤ ω X * ω (Function.update X i (X k))
    by_cases hk : k = i
    · rw [hk, Function.update_eq_self]; exact mul_self_nonneg _
    · rw [ω.map_update_self X (Ne.symm hk), mul_zero]
  by_cases h' : y' ∈ cone (K := K) X
  · by_cases h : y ∈ cone (K := K) X
    · rw [deg_of_mem h, deg_of_mem h', sub_self]
      refine (Finset.sum_eq_zero fun j _ => ?_).symm
      rw [cross, deg_of_notMem, mul_zero]
      intro hc
      obtain ⟨r, hr, c, hc, a, ha, e⟩ := mem_cone_cons.1 hc
      let f : V →ₗ[K] K := ω X • ω.toMultilinearMap.toLinearMap X j
      have h1 : 0 ≤ f y := (mem_cone_iff hV hD).1 h j
      have h2 : 0 ≤ f y' := (mem_cone_iff hV hD).1 h' j
      have h3 : f y ≠ 0 := fun h3 => by
        obtain ⟨r, hr, a, -, e⟩ := mem_cone_face hV hD h ((mul_eq_zero.1 h3).resolve_left hD)
        exact o j r hr.ne' a e
      have h4 : r * f y + c * f y' = 0 := by
        have := congrArg f e
        rw [map_add, map_smul, map_smul, map_sum, smul_eq_mul, smul_eq_mul] at this
        rw [this]
        refine Finset.sum_eq_zero fun i _ => ?_
        rw [map_smul]
        have : f ((X ∘ j.succAbove) i) = 0 := by
          show ω X * ω (Function.update X j (X (j.succAbove i))) = 0
          rw [ω.map_update_self X (Fin.succAbove_ne j i).symm, mul_zero]
        rw [this, smul_zero]
      have h5 := mul_pos hr (h1.lt_of_ne (Ne.symm h3))
      have h6 := mul_nonneg hc h2
      linarith
    · obtain ⟨χ, hχ, hχ'⟩ := sep h
      rw [deg_of_notMem h, zero_sub, deg_eq_sum_cross hV ω X φ hφ hy hs' χ hχ hχ', ← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun j _ => by rw [cross_symm ω (o j) (o' j)]; ring
  · obtain ⟨χ, hχ, hχ'⟩ := sep h'
    rw [deg_of_notMem h', sub_zero, deg_eq_sum_cross hV ω X φ hφ hy' hs χ hχ hχ']

omit [IsStrictOrderedRing K] in
/-- If `y'` is off the spans of the faces and `y` is generic for `(-y', X)`, then `y'` is generic for `(-y, X)`. -/
theorem not_special_symm {X : Fin (n + 1) → V} {y y' : V}
    (hs : ∀ i j, i ≠ j → ¬ Special (K := K) (Fin.cons (-y') X : Fin (n + 2) → V) i j y)
    (h0 : ∀ j : Fin (n + 1), ¬ Special (K := K) (Fin.cons 0 X : Fin (n + 2) → V) 0 j.succ y') :
    ∀ i j, i ≠ j → ¬ Special (K := K) (Fin.cons (-y) X : Fin (n + 2) → V) i j y' := by
  rintro i j hij ⟨r, hr, c, hi, hj, h⟩
  rw [Fin.sum_univ_succ] at h
  simp only [Fin.cons_zero, Fin.cons_succ] at h
  by_cases hc : c 0 = 0
  · obtain ⟨k, hk⟩ : ∃ k : Fin (n + 1), c k.succ = 0 := by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨k, rfl⟩
      · obtain ⟨k, rfl⟩ := Fin.exists_succ_eq.2 hij.symm
        exact ⟨k, hj⟩
      · exact ⟨k, hi⟩
    refine h0 k ⟨r, hr, c, hc, hk, ?_⟩
    rw [Fin.sum_univ_succ, h, hc]
    simp
  · have hi0 : i ≠ 0 := fun e => hc (e ▸ hi)
    have hj0 : j ≠ 0 := fun e => hc (e ▸ hj)
    refine hs i j hij ⟨c 0, hc, Function.update c 0 r, by rw [Function.update_of_ne hi0, hi],
      by rw [Function.update_of_ne hj0, hj], ?_⟩
    rw [Fin.sum_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, Function.update_self, ne_eq, Fin.succ_ne_zero, not_false_eq_true,
      Function.update_of_ne]
    rw [smul_neg, h]
    module

end MathlibExt.OrderedConeCocycle
