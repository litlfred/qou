import QOU.BraidsAndKnots.RationalAssociator.GroupLikeK
import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominators
import QOU.LiftingDescent.ShuffleDividedPowers

/-!
# The `GRT` exponential has no integral form

Bean `qou-wka6` (DP-7). The exponential of the (5.16)-flow in a direction `y` is
`Exp(y) = Σ_k e_k`, `e_k = L_y^k(1)/k!` (`GRTFlow.lean`, `expTerm`). The question was whether the
`k!` can be absorbed into divided powers of `L_y` on the integral form `ℤ⟨X, Y⟩ ⊂ ℚ⟨X, Y⟩`
(`ZForm`), so that the flow could be written with no fraction. **It cannot**, for any direction:

* `eq_zero_of_expTerm_mem_ZForm`: if `y` is primitive (a Lie series) with no constant term and
  every `e_k` lies in `ℤ⟨X, Y⟩`, then `y = 0`.

**Why.** `Exp(y)` is group-like (`cop_expTerm`), so `S(w)`, its coefficient at the word `w`, is a
character of the shuffle algebra. In that algebra the `k`-th power of a nonempty word is `k!`
times an integral element, so `S(u)^k` is `k!` times an integer when all `S(w)` are integers
(`IsShuffleGroupLike.pow_eq`). This holds for every `k`, so `S(u) = 0`. On the lowest degree of
`y` the coefficients of `Exp(y)` are those of `y`, so `y` has no lowest degree.

What remains true over `ℤ` is `k! · e_k = L_y^k(1)` (`factorial_smul_expTerm`), so the natural
home of `Exp` is `ℚ⟨X, Y⟩`. The dual side does carry divided powers: the shuffle algebra
(`ShuffleDividedPowers.lean`).

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct Friedrichs Natural
open QOU.Torsion.ChenMultiplicativeIntegralBridge

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-! ### Coefficients -/

/-- The coefficient of the word `w`. -/
noncomputable def coeffW (w : List (Fin 2)) (p : F2) : ℚ :=
  (FreeAlgebra.equivMonoidAlgebraFreeMonoid p : MonoidAlgebra ℚ (FreeMonoid (Fin 2)))
    (FreeMonoid.ofList w)

theorem coeffW_add (w : List (Fin 2)) (p q : F2) :
    coeffW w (p + q) = coeffW w p + coeffW w q := by
  simp [coeffW]

theorem coeffW_smul (w : List (Fin 2)) (r : ℚ) (p : F2) :
    coeffW w (r • p) = r * coeffW w p := by
  simp [coeffW]

theorem coeffW_zero (w : List (Fin 2)) : coeffW w 0 = 0 := by simp [coeffW]

theorem equiv_word (v : List (Fin 2)) :
    (FreeAlgebra.equivMonoidAlgebraFreeMonoid (word v) : MonoidAlgebra ℚ (FreeMonoid (Fin 2))) =
      MonoidAlgebra.of ℚ _ (FreeMonoid.ofList v) := by
  induction v with
  | nil => simp [word]; rfl
  | cons i v ih =>
    have hw : word (i :: v) = FreeAlgebra.ι ℚ i * word v := by simp [word]
    rw [hw, map_mul, ih, FreeMonoid.ofList_cons, map_mul]
    congr 1
    simp [FreeAlgebra.equivMonoidAlgebraFreeMonoid]

theorem coeffW_word (w v : List (Fin 2)) : coeffW w (word v) = if v = w then 1 else 0 := by
  classical
  rw [coeffW, equiv_word, MonoidAlgebra.of_apply, MonoidAlgebra.single_apply]
  exact if_congr FreeMonoid.ofList.injective.eq_iff rfl rfl

theorem coeffW_nil_word_cons (i : Fin 2) (v : List (Fin 2)) : coeffW [] (word (i :: v)) = 0 := by
  rw [coeffW_word]; simp

theorem coeffW_cons_word_cons (a i : Fin 2) (u v : List (Fin 2)) :
    coeffW (a :: u) (word (i :: v)) = if i = a then coeffW u (word v) else 0 := by
  simp only [coeffW_word, List.cons.injEq]
  split_ifs <;> simp_all

theorem coeffW_nil_mul (i : Fin 2) (p : F2) : coeffW [] (Friedrichs.g i * p) = 0 := by
  induction p using word_induction with
  | hw v =>
    have hw : Friedrichs.g i * word v = word (i :: v) := by simp [word, Friedrichs.g]
    rw [hw, coeffW_nil_word_cons]
  | h0 => rw [mul_zero, coeffW_zero]
  | hadd p q hp hq => rw [mul_add, coeffW_add, hp, hq, add_zero]
  | hsmul r p hp => rw [mul_smul_comm, coeffW_smul, hp, mul_zero]

theorem coeffW_cons_mul (a i : Fin 2) (u : List (Fin 2)) (p : F2) :
    coeffW (a :: u) (Friedrichs.g i * p) = if i = a then coeffW u p else 0 := by
  induction p using word_induction with
  | hw v =>
    have hw : Friedrichs.g i * word v = word (i :: v) := by simp [word, Friedrichs.g]
    rw [hw, coeffW_cons_word_cons]
  | h0 => rw [mul_zero, coeffW_zero, coeffW_zero, ite_self]
  | hadd p q hp hq => rw [mul_add, coeffW_add, hp, hq, coeffW_add]; split_ifs <;> simp
  | hsmul r p hp => rw [mul_smul_comm, coeffW_smul, hp, coeffW_smul]; split_ifs <;> simp

/-- Words of length `≥ m` have no coefficient at a shorter word. -/
theorem coeffW_eq_zero_of_mem_FF {m : ℕ} {p : F2} (hp : p ∈ FF m) {w : List (Fin 2)}
    (hw : w.length < m) : coeffW w p = 0 := by
  unfold FF at hp
  induction hp using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨v, hv, rfl⟩ := hx
    refine (coeffW_word w v).trans (if_neg ?_)
    rintro rfl; omega
  | zero => exact coeffW_zero w
  | add x y _ _ hx hy => rw [coeffW_add, hx, hy, add_zero]
  | smul r x _ hx => rw [coeffW_smul, hx, mul_zero]

/-- An element of the integral form has integer coefficients. -/
theorem coeffW_int {p : F2} (hp : p ∈ ZForm) (w : List (Fin 2)) : ∃ n : ℤ, coeffW w p = n := by
  obtain ⟨x, rfl⟩ := hp
  have key : ∀ q : F2, (∀ w, ∃ n : ℤ, coeffW w q = n) →
      ∀ w, ∃ n : ℤ, coeffW w (FreeAlgebra.lift ℤ (fun i : Fin 2 => FreeAlgebra.ι ℚ i) x * q) = n := by
    induction x using FreeAlgebra.induction with
    | grade0 r =>
      intro q hq w
      obtain ⟨n, hn⟩ := hq w
      refine ⟨r * n, ?_⟩
      rw [AlgHom.commutes, ← Algebra.smul_def, ← Int.cast_smul_eq_zsmul ℚ, coeffW_smul, hn]
      push_cast; ring
    | grade1 i =>
      intro q hq w
      rw [FreeAlgebra.lift_ι_apply]
      cases w with
      | nil => exact ⟨0, by simpa using coeffW_nil_mul i q⟩
      | cons a u =>
        obtain ⟨n, hn⟩ := hq u
        refine ⟨if i = a then n else 0, (coeffW_cons_mul a i u q).trans ?_⟩
        split_ifs <;> simp [hn]
    | mul x y hx hy => intro q hq; rw [map_mul, mul_assoc]; exact hx _ (hy q hq)
    | add x y hx hy =>
      intro q hq w
      obtain ⟨n, hn⟩ := hx q hq w
      obtain ⟨m, hm⟩ := hy q hq w
      exact ⟨n + m, by rw [map_add, add_mul, coeffW_add, hn, hm]; push_cast; ring⟩
  have h1 := key 1 (fun w => ⟨if ([] : List (Fin 2)) = w then 1 else 0, by
    rw [show (1 : F2) = word [] from rfl, coeffW_word]; split_ifs <;> simp⟩) w
  rwa [mul_one] at h1

/-- Every element is the sum of its coefficients times words. -/
theorem exists_eq_sum_coeffW (p : F2) :
    ∃ s : Finset (List (Fin 2)), p = ∑ w ∈ s, coeffW w p • word w := by
  classical
  set e : F2 ≃ₐ[ℚ] MonoidAlgebra ℚ (FreeMonoid (Fin 2)) :=
    FreeAlgebra.equivMonoidAlgebraFreeMonoid with he
  refine ⟨(e p).support.image FreeMonoid.toList, e.injective ?_⟩
  rw [map_sum, Finset.sum_image (fun a _ b _ h => FreeMonoid.toList.injective h)]
  conv_lhs => rw [← Finsupp.sum_single (e p)]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [map_smul]
  have h := equiv_word (FreeMonoid.toList w)
  rw [show e (word (FreeMonoid.toList w)) = MonoidAlgebra.of ℚ _ w from h,
    MonoidAlgebra.of_apply, MonoidAlgebra.smul_single, smul_eq_mul, mul_one]
  rfl

/-- Vanishing of the coefficients at the words shorter than `m` puts `p` in `FF m`. -/
theorem mem_FF_of_coeffW {m : ℕ} {p : F2} (h : ∀ w, w.length < m → coeffW w p = 0) :
    p ∈ FF m := by
  obtain ⟨s, hs⟩ := exists_eq_sum_coeffW p
  rw [hs]
  refine Submodule.sum_mem _ fun w _ => ?_
  by_cases hw : w.length < m
  · rw [h w hw, zero_smul]; exact zero_mem _
  · exact Submodule.smul_mem _ _ (word_mem_FF w (not_lt.1 hw))

/-! ### The coproduct is dual to the shuffle product -/

/-- `⟨x, u ⊗ v⟩`. -/
noncomputable def pairW (u v : List (Fin 2)) : F2 ⊗[ℚ] F2 →+ ℚ :=
  TensorProduct.liftAddHom
    { toFun := fun p =>
        { toFun := fun q => coeffW u p * coeffW v q
          map_zero' := by rw [coeffW_zero, mul_zero]
          map_add' := fun q q' => by rw [coeffW_add, mul_add] }
      map_zero' := by ext q; simp [coeffW_zero]
      map_add' := fun p p' => by ext q; simp [coeffW_add, add_mul] }
    (fun r p q => by simp only [AddMonoidHom.coe_mk, ZeroHom.coe_mk, coeffW_smul]; ring)

@[simp] theorem pairW_tmul (u v : List (Fin 2)) (p q : F2) :
    pairW u v (p ⊗ₜ q) = coeffW u p * coeffW v q := rfl

theorem pairW_left_nil (i : Fin 2) (v : List (Fin 2)) (x : F2 ⊗[ℚ] F2) :
    pairW [] v ((Friedrichs.g i ⊗ₜ 1) * x) = 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeffW_nil_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, add_zero]

theorem pairW_left_cons (a i : Fin 2) (u v : List (Fin 2)) (x : F2 ⊗[ℚ] F2) :
    pairW (a :: u) v ((Friedrichs.g i ⊗ₜ 1) * x) = if i = a then pairW u v x else 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeffW_cons_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, map_add]; split_ifs <;> simp

theorem pairW_right_nil (i : Fin 2) (u : List (Fin 2)) (x : F2 ⊗[ℚ] F2) :
    pairW u [] ((1 ⊗ₜ Friedrichs.g i) * x) = 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeffW_nil_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, add_zero]

theorem pairW_right_cons (b i : Fin 2) (u v : List (Fin 2)) (x : F2 ⊗[ℚ] F2) :
    pairW u (b :: v) ((1 ⊗ₜ Friedrichs.g i) * x) = if i = b then pairW u v x else 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeffW_cons_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, map_add]; split_ifs <;> simp

theorem shuffleEval_zero (u v : List (Fin 2)) :
    shuffleEval (fun _ => (0 : ℚ)) u v = 0 := by
  simp [shuffleEval]

theorem sigShift_ite (a i : Fin 2) (z : List (Fin 2)) :
    sigShift a (fun t => coeffW t (word (i :: z))) =
      if i = a then (fun t => coeffW t (word z)) else fun _ => 0 := by
  funext t
  rw [sigShift, coeffW_cons_word_cons]
  split_ifs <;> rfl

theorem pairW_cop_word : ∀ z u v : List (Fin 2),
    pairW u v (cop (word z)) = shuffleEval (fun t => coeffW t (word z)) u v
  | [], u, v => by
    have h1 : cop (word []) = (1 : F2) ⊗ₜ[ℚ] (1 : F2) := cop_one
    have hw : (1 : F2) = word [] := rfl
    rw [h1, pairW_tmul, hw]
    cases u with
    | nil => simp [coeffW_word]
    | cons a u =>
      cases v with
      | nil => simp [coeffW_word]
      | cons b v =>
        have hz : ∀ c : Fin 2, sigShift c (fun t => coeffW t (word [])) = fun _ => (0 : ℚ) := by
          intro c; funext t; simp [sigShift, coeffW_word]
        rw [shuffleEval_cons_cons, hz, hz, shuffleEval_zero, shuffleEval_zero]
        simp [coeffW_word]
  | i :: z, u, v => by
    have hw : word (i :: z) = Friedrichs.g i * word z := by simp [word, Friedrichs.g]
    rw [hw, cop_g_mul, add_mul, map_add, ← hw]
    cases u with
    | nil =>
      rw [pairW_left_nil, zero_add, shuffleEval_nil_left]
      cases v with
      | nil => rw [pairW_right_nil, coeffW_nil_word_cons]
      | cons b v =>
        rw [pairW_right_cons, pairW_cop_word z, shuffleEval_nil_left, coeffW_cons_word_cons]
    | cons a u =>
      rw [pairW_left_cons]
      cases v with
      | nil =>
        rw [pairW_right_nil, add_zero, pairW_cop_word z, shuffleEval_nil_right,
          shuffleEval_nil_right, coeffW_cons_word_cons]
      | cons b v =>
        rw [pairW_right_cons, shuffleEval_cons_cons, sigShift_ite, sigShift_ite,
          pairW_cop_word z, pairW_cop_word z]
        congr 1 <;> split_ifs <;> simp [shuffleEval_zero]

/-- **Duality**: `⟨Δ p, u ⊗ v⟩ = ⟨p, u ⧢ v⟩`. -/
theorem pairW_cop (p : F2) (u v : List (Fin 2)) :
    pairW u v (cop p) = shuffleEval (fun t => coeffW t p) u v := by
  induction p using word_induction with
  | hw z => exact pairW_cop_word z u v
  | h0 => simp [coeffW_zero, shuffleEval_zero]
  | hadd p q hp hq =>
    rw [map_add, map_add, hp, hq, ← shuffleEval_add]; congr 1; funext t; rw [coeffW_add]
  | hsmul r p hp =>
    rw [map_smul, map_rat_smul, hp, smul_eq_mul, ← shuffleEval_const_mul]
    congr 1; funext t; rw [coeffW_smul]

/-! ### The character of `Exp(y)` -/

/-- The coefficient of `Exp(y) = Σ_k e_k` at `w`; only `k ≤ |w|` contribute. -/
noncomputable def expChar (y : F2) (w : List (Fin 2)) : ℚ :=
  ∑ k ∈ Finset.range (w.length + 1), coeffW w (expTerm y k)

theorem expChar_eq {y : F2} (hy1 : y ∈ FF 1) {w : List (Fin 2)} {K : ℕ} (hK : w.length < K) :
    expChar y w = ∑ k ∈ Finset.range K, coeffW w (expTerm y k) := by
  refine Finset.sum_subset (Finset.range_mono hK) fun k _ hk => ?_
  have hk' : w.length < k := by simpa using hk
  exact coeffW_eq_zero_of_mem_FF (expTerm_mem_FF hy1 k) hk'

theorem coeffW_sum (w : List (Fin 2)) (f : ℕ → F2) (s : Finset ℕ) :
    coeffW w (∑ k ∈ s, f k) = ∑ k ∈ s, coeffW w (f k) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [coeffW_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, coeffW_add, ih]

theorem length_of_mem_shuffles : ∀ (u v t : List (Fin 2)), t ∈ shuffles u v →
    t.length = u.length + v.length
  | [], v, t, h => by simp [shuffles] at h; simp [h]
  | a :: u, [], t, h => by simp [shuffles] at h; simp [h]
  | a :: u, b :: v, t, h => by
    simp only [shuffles, List.mem_append, List.mem_map] at h
    rcases h with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
    · have := length_of_mem_shuffles _ _ _ hs; simp only [List.length_cons] at this ⊢; omega
    · have := length_of_mem_shuffles _ _ _ hs; simp only [List.length_cons] at this ⊢; omega
termination_by u v => u.length + v.length

/-- **`Exp(y)` is a shuffle character** for primitive `y` without constant term. -/
theorem isShuffleGroupLike_expChar {y : F2} (hy : IsPrimitive y) (hy1 : y ∈ FF 1) :
    IsShuffleGroupLike (expChar y) := by
  refine ⟨?_, fun u v => ?_⟩
  · have : (1 : F2) = word [] := rfl
    simp [expChar, expTerm_zero, this, coeffW_word]
  · set n := u.length + v.length + 1 with hn
    have h1 : shuffleEval (expChar y) u v =
        shuffleEval (fun t => coeffW t (expPoly y n)) u v := by
      unfold shuffleEval
      congr 1
      refine List.map_congr_left fun t ht => ?_
      have := length_of_mem_shuffles u v t ht
      rw [expChar_eq hy1 (K := n) (by omega), expPoly, coeffW_sum]
    have h2 : pairW u v (expPoly y n ⊗ₜ expPoly y n) = expChar y u * expChar y v := by
      rw [pairW_tmul, expPoly, coeffW_sum, coeffW_sum, ← expChar_eq hy1 (by omega),
        ← expChar_eq hy1 (by omega)]
    rw [h1, ← pairW_cop, ← h2, ← sub_eq_zero, ← map_sub]
    have hG := GL_expPoly hy hy1 n
    unfold RationalAssociator.GL FF2 at hG
    generalize cop (expPoly y n) - expPoly y n ⊗ₜ[ℚ] expPoly y n = x at hG ⊢
    induction hG using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨a, b, hab, rfl⟩ := hx
      change coeffW u (word a) * coeffW v (word b) = 0
      rw [coeffW_word, coeffW_word]
      by_cases ha : a = u
      · by_cases hb : b = v
        · subst ha; subst hb; omega
        · simp [hb]
      · simp [ha]
    | zero => simp
    | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
    | smul r a _ ha => rw [map_rat_smul, ha, smul_zero]

/-- **No integral `GRT` exponential.** If `y` is primitive without constant term and every term
`e_k = L_y^k(1)/k!` of `Exp(y)` lies in the integral form `ℤ⟨X, Y⟩`, then `y = 0`. -/
theorem eq_zero_of_expTerm_mem_ZForm {y : F2} (hy : IsPrimitive y) (hy1 : y ∈ FF 1)
    (hint : ∀ k, expTerm y k ∈ ZForm) : y = 0 := by
  have hS := isShuffleGroupLike_expChar hy hy1
  have hZ : ∀ w, ∃ n : ℤ, expChar y w = n := by
    intro w
    choose f hf using fun k => coeffW_int (hint k) w
    exact ⟨∑ k ∈ Finset.range (w.length + 1), f k, by simp [expChar, hf]⟩
  choose S hSZ using hZ
  have hS' : IsShuffleGroupLike S := by
    refine ⟨by exact_mod_cast (hSZ []).symm.trans hS.1, fun u v => ?_⟩
    have h := hS.2 u v
    have e : shuffleEval (expChar y) u v = ((shuffleEval S u v : ℤ) : ℚ) := by
      unfold shuffleEval
      rw [Int.cast_list_sum, List.map_map]
      exact congrArg List.sum (List.map_congr_left fun t _ => hSZ t)
    rw [e, hSZ, hSZ] at h
    exact_mod_cast h
  have h0 : ∀ a v, expChar y (a :: v) = 0 := fun a v => by
    rw [hSZ, hS'.eq_zero_of_int]; simp
  have hFF : ∀ d, 1 ≤ d → y ∈ FF d := by
    intro d hd
    induction d, hd using Nat.le_induction with
    | base => exact hy1
    | succ d hd ih =>
      refine mem_FF_of_coeffW fun u hu => ?_
      rcases Nat.lt_or_ge u.length d with h | h
      · exact coeffW_eq_zero_of_mem_FF ih h
      cases u with
      | nil => simp at h; omega
      | cons a v =>
        have h1 := h0 a v
        rw [expChar, Finset.sum_eq_single 1] at h1
        · rwa [expTerm_one] at h1
        · intro k _ hk
          rcases Nat.eq_zero_or_pos k with rfl | hk0
          · rw [expTerm_zero, show (1 : F2) = word [] from rfl, coeffW_word]; simp
          · refine coeffW_eq_zero_of_mem_FF (expTerm_mem_FF_mul ih k) ?_
            have : 2 ≤ k := by omega
            nlinarith
        · intro hk; simp at hk
  obtain ⟨s, hs⟩ := exists_eq_sum_coeffW y
  rw [hs]
  exact Finset.sum_eq_zero fun w _ => by
    rw [coeffW_eq_zero_of_mem_FF (hFF (w.length + 1) (by omega)) (by omega), zero_smul]

end QOU.BraidsAndKnots.RationalAssociator
