import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominatorsLink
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

open Friedrichs Natural
open QOU.Torsion.ChenMultiplicativeIntegralBridge

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-! ### Integer coefficients -/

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
      rw [AlgHom.commutes, ← Algebra.smul_def]; erw [← Int.cast_smul_eq_zsmul (R := ℚ)]; rw [coeffW_smul, hn]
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
  set e : F2 ≃ₐ[ℚ] MonoidAlgebra ℚ (FreeMonoid (Fin 2)) :=
    FreeAlgebra.equivMonoidAlgebraFreeMonoid with he
  refine ⟨(e p).coeff.support.image FreeMonoid.toList, e.injective ?_⟩
  rw [map_sum, Finset.sum_image (fun a _ b _ h => FreeMonoid.toList.injective h)]
  conv_lhs => rw [← MonoidAlgebra.sum_coeff_single (e p)]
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
  refine sum_mem fun w _ => ?_
  by_cases hw : w.length < m
  · rw [h w hw, zero_smul]; exact zero_mem _
  · exact SMulMemClass.smul_mem _ (word_mem_FF w (not_lt.1 hw))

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
  induction s using Finset.cons_induction with
  | empty => simp [coeffW_zero]
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, coeffW_add, ih]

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
    have hG := shuffleEval_of_groupLike (GL_expPoly hy hy1 n) (u := u) (v := v) (by omega)
    rw [h1, hG, expPoly, coeffW_sum, coeffW_sum, ← expChar_eq hy1 (by omega),
      ← expChar_eq hy1 (by omega)]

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
