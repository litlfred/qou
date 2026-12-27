import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent.ConvergentExistsNonneg

/-!
# The scalar equation of the Birkhoff–Guenther reduction

Convergent Laurent series with values in a Banach module `E`, `|1/q| < 1`, and an automorphism `T`
of `E`. The equation `q^(m-d) X_(m-d) - T X_m = w_m` for the `m` outside the window `0 ≤ m < d` has
a convergent solution, and only one.

Archimedean step: T2 convergent_exists
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

variable {q : Rˣ} {d : ℕ}

/-- **Existence** of a convergent solution outside the window `0 ≤ m < d`. -/
theorem convergent_exists [CompleteSpace E] (hq : ‖(↑q⁻¹ : R)‖ < 1) (hd : 0 < d)
    (T T' : E →ₗ[R] E) {c : ℝ}
    (hc : 0 ≤ c) (hT : ∀ x, ‖T x‖ ≤ c * ‖x‖) (hT' : ∀ x, T (T' x) = x) {w : ℤ → E}
        (hw : Convergent w) :
    ∃ X, Convergent X ∧ ∀ m : ℤ, (m < 0 ∨ d ≤ m) →
      ((q ^ (m - d) : Rˣ) : R) • X (m - d) - T (X m) = w m := by
  have key : ∀ s : ℕ, ∀ w : ℤ → E, Convergent w → (∀ n < -(s : ℤ), w n = 0) → ∃ X, Convergent X ∧
      ∀ m : ℤ, (m < 0 ∨ d ≤ m) → ((q ^ (m - d) : Rˣ) : R) • X (m - d) - T (X m) = w m := fun s => by
    induction s with
    | zero => exact fun w hw h => convergent_exists_nonneg hq hd T hc hT hw (by simpa using h)
    | succ s ih =>
      intro w hw h
      set a : ℤ := -((s + 1 : ℕ) : ℤ) with ha
      set e : E := -T' (w a) with he
      -- remove the lowest coefficient
      obtain ⟨X, hX, hX'⟩ := ih (w + (fun n => if n = a then -w a else 0) +
        fun n => if n = a + d then -(((q ^ a : Rˣ) : R) • e) else 0)
        ((hw.add (.single _ _)).add (.single _ _)) fun n hn => by
          rcases eq_or_ne n a with rfl | hna
          · simp only [Pi.add_apply, if_true, add_neg_cancel, zero_add]
            exact if_neg (by omega)
          · simp only [Pi.add_apply]
            rw [if_neg hna, if_neg (by push_cast at ha; omega),
                h n (by push_cast at ha hn ⊢; omega)]
            simp
      refine ⟨X + fun n => if n = a then e else 0, hX.add (.single _ _), fun m hm => ?_⟩
      have h1 := hX' m hm
      simp only [Pi.add_apply] at h1 ⊢
      rw [smul_add, map_add, add_sub_add_comm, h1]
      rcases eq_or_ne m a with rfl | hma
      · rw [if_pos rfl, if_neg (by omega), if_neg (by omega), if_pos rfl, he, map_neg, hT']; simp
      · rw [if_neg hma, if_neg hma]
        rcases eq_or_ne m (a + d) with rfl | hmd
        · rw [if_pos rfl, if_pos (by omega), add_sub_cancel_right]; simp
        · rw [if_neg hmd, if_neg (by omega)]; simp
  obtain ⟨⟨N, hN⟩, -⟩ := id hw
  exact key N.natAbs w hw fun n hn => hN n (by omega)

end MathlibExt.BirkhoffGuenther
