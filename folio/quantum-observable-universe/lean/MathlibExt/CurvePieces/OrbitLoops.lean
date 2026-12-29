import MathlibExt.CurvePieces.Joined
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# The loops of an orbit

Let `C x` be a path that starts at `x`. The orbit of `x` for a time `p` and the paths `C` form
closed curves (`legLoop`), and so do a path `c x' x` and the paths `C` (`errLoop`). A set that
contains all the curves of an orbit (`crvP`) contains these loops. The curves take values in any
type: no topology is used.
-/

set_option autoImplicit false

open Set

namespace MathlibExt.KhesinClosed

variable {M : Type*}

/-- The orbit of `x` for the time `p`, in unit time. -/
def orb (g : ℝ → M → M) (p : ℝ) (x : M) (t : ℝ) : M := g (p * t) x

/-- The orbit of `x` for the time `p`, closed through the point `m`. -/
noncomputable def legLoop (g : ℝ → M → M) (C : M → ℝ → M) (p : ℝ) (x : M) : ℝ → M :=
  jn (orb g p x) (jn (C (g p x)) (rev 1 (C x)))

/-- The path `c` from `x'` to `x`, closed through the point `m`. -/
noncomputable def errLoop (c : M → M → ℝ → M) (C : M → ℝ → M) (x' x : M) : ℝ → M :=
  jn (c x' x) (jn (C x) (rev 1 (C x')))

lemma legLoop_closed {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) {C : M → ℝ → M} (hC0 : ∀ x, C x 0 = x)
    (p : ℝ) (x : M) : legLoop g C p x 1 = legLoop g C p x 0 := by
  simp only [legLoop, jn, rev, orb]
  norm_num [hC0, h0]

lemma errLoop_closed {c : M → M → ℝ → M} (hc : ∀ x y, c x y 0 = x) {C : M → ℝ → M}
    (hC0 : ∀ x, C x 0 = x) (x' x : M) : errLoop c C x' x 1 = errLoop c C x' x 0 := by
  simp only [errLoop, jn, rev]
  norm_num [hC0, hc]

/-- The curves of the orbit of `x`, closed by the path `c`. -/
noncomputable def crvP (g : ℝ → M → M) (c : M → M → ℝ → M) (C : M → ℝ → M) (T : ℝ) (N : ℕ) :
    Fin (N + 1) ⊕ Fin 3 → M → ℝ → M :=
  Sum.elim (fun j x => C (g (j : ℕ) x))
    ![fun x => orb g T x, fun x => C (g T x), fun x => c (g T x) x]

variable {g : ℝ → M → M} {c : M → M → ℝ → M} {C : M → ℝ → M}

/-- A set that contains the curves contains the unit loops. -/
lemma legLoop_memP (hadd : ∀ s t x, g (s + t) x = g s (g t x)) {T : ℝ}
    (hT : 0 < T) {N : ℕ} (hN : (N : ℝ) < T) (y : M) {S : Set M}
    (hS : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C T N i y s ∈ S) {j : ℕ} (hj : j ≤ N) :
    ∀ s ∈ Icc (0 : ℝ) 1, legLoop g C (tm T N j) (g j y) s ∈ S := by
  have a0 := hS (Sum.inr 0)
  have a1 := hS (Sum.inr 1)
  have a2 : ∀ i ≤ N, ∀ s ∈ Icc (0 : ℝ) 1, C (g i y) s ∈ S :=
    fun i hi => hS (Sum.inl ⟨i, Nat.lt_succ_iff.2 hi⟩)
  have hjr : (j : ℝ) ≤ N := Nat.cast_le.2 hj
  have h3 : 0 ≤ tm T N j ∧ tm T N j + j ≤ T := by
    unfold tm; split_ifs with h
    · have : ((j + 1 : ℕ) : ℝ) ≤ N := Nat.cast_le.2 h
      push_cast at this
      exact ⟨zero_le_one, by linarith⟩
    · exact ⟨by linarith, by linarith⟩
  refine jn_mem (fun s hs => ?_) (jn_mem ?_ (rev_mem (a2 j hj)))
  · have h1 : orb g (tm T N j) (g j y) s = orb g T y ((tm T N j * s + j) / T) := by
      simp only [orb]; rw [← hadd, mul_div_cancel₀ _ hT.ne']
    rw [h1]
    refine a0 _ ⟨div_nonneg (add_nonneg (mul_nonneg h3.1 hs.1) (Nat.cast_nonneg _)) hT.le,
      (div_le_one hT).2 ?_⟩
    have := mul_le_of_le_one_right h3.1 hs.2
    linarith [h3.2]
  · rw [← hadd]
    unfold tm; split_ifs with h
    · have e : (1 : ℝ) + j = (j + 1 : ℕ) := by push_cast; ring
      rw [e]; exact a2 _ h
    · have e : T - N + j = T := by
        rw [le_antisymm hj (not_lt.1 h)]; ring
      rw [e]; exact a1

/-- A set that contains the curves contains the end loop. -/
lemma errLoop_memP (h0 : ∀ x, g 0 x = x) {T : ℝ} {N : ℕ} (y : M) {S : Set M}
    (hS : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C T N i y s ∈ S) :
    ∀ s ∈ Icc (0 : ℝ) 1, errLoop c C (g T y) y s ∈ S := by
  have a5 := hS (Sum.inl 0)
  have e5 : crvP g c C T N (Sum.inl 0) y = C y := by simp [crvP, h0]
  rw [e5] at a5
  exact jn_mem (hS (Sum.inr 2)) (jn_mem a5 (rev_mem (hS (Sum.inr 1))))

end MathlibExt.KhesinClosed
