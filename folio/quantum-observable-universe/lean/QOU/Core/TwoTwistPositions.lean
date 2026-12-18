import QOU.Core.HalfTwistPositions

/-!
# Positions during two far-apart half-twists (algebraic part)

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

Two blocks of the configuration `0, 1, …, n − 1`, `{i, i + 1}` and `{k, k + 1}` with `i + 2 ≤ k`,
are twisted independently with parameters `u` and `v` (`twistPos2`). For `0 ≤ Re u, Re v ≤ 1`
and `2u, 2v ≠ 1` the positions stay distinct (`twistPos2_injective`): inside a block this is
`HalfTwistPositions.twistPos_injective`; across blocks, or against a fixed point, the real parts
lie in the disjoint ranges `[i, i + 1]`, `[k, k + 1]` and the remaining integers. This is the
square `(s, t) ↦ (σᵢ at time s, σₖ at time t)` used to prove far commutation in
`QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.FarCommute`.
-/

namespace QOU.Core.TwoTwistPositions

open QOU.Core.HalfTwistPositions

variable {n : ℕ} (i i' k k' : Fin n)

/-- The positions with block `{i, i'}` twisted by `u` and block `{k, k'}` by `v`. -/
def twistPos2 (u v : ℂ) (j : Fin n) : ℂ := twistPos i i' u j + (twistSign k k' j : ℂ) * v

theorem twistPos2_injective (hi : (i' : ℕ) = i + 1) (hk : (k' : ℕ) = k + 1)
    (hfar : (i : ℕ) + 2 ≤ k) (u v : ℂ) (hu : 0 ≤ u.re ∧ u.re ≤ 1) (hv : 0 ≤ v.re ∧ v.re ≤ 1)
    (hu' : 1 - 2 * u ≠ 0) (hv' : 1 - 2 * v ≠ 0) : Function.Injective (twistPos2 i i' k k' u v) := by
  intro j l h
  have sI : ∀ j : Fin n, j ≠ k → j ≠ k' → twistSign k k' j = 0 := fun j h1 h2 => by
    simp [twistSign, h1, h2]
  have sK : ∀ j : Fin n, j ≠ i → j ≠ i' → twistSign i i' j = 0 := fun j h1 h2 => by
    simp [twistSign, h1, h2]
  -- real part of a position
  have hre : ∀ j : Fin n, (twistPos2 i i' k k' u v j).re =
      (j : ℕ) + (twistSign i i' j : ℝ) * u.re + (twistSign k k' j : ℝ) * v.re := by
    intro j; simp [twistPos2, twistPos]
  have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have hii : i ≠ i' := ne _ _ (by omega)
  have hkk : k ≠ k' := ne _ _ (by omega)
  -- the real part of each position lies in the range of its block
  have range : ∀ j : Fin n,
      ((j = i ∨ j = i') ∧ (i : ℝ) ≤ (twistPos2 i i' k k' u v j).re ∧
          (twistPos2 i i' k k' u v j).re ≤ (i : ℝ) + 1) ∨
      ((j = k ∨ j = k') ∧ (k : ℝ) ≤ (twistPos2 i i' k k' u v j).re ∧
          (twistPos2 i i' k k' u v j).re ≤ (k : ℝ) + 1) ∨
      (j ≠ i ∧ j ≠ i' ∧ j ≠ k ∧ j ≠ k' ∧ (twistPos2 i i' k k' u v j).re = (j : ℕ)) := by
    intro j
    rw [hre]
    by_cases h1 : j = i
    · subst h1
      have : j ≠ k := ne _ _ (by omega)
      have : j ≠ k' := ne _ _ (by omega)
      left; refine ⟨Or.inl rfl, ?_, ?_⟩ <;> simp [twistSign, *]
    by_cases h2 : j = i'
    · subst h2
      have : j ≠ k := ne _ _ (by omega)
      have : j ≠ k' := ne _ _ (by omega)
      left; refine ⟨Or.inr rfl, ?_, ?_⟩ <;> simp [twistSign, *, hii.symm]
    by_cases h3 : j = k
    · subst h3
      right; left; refine ⟨Or.inl rfl, ?_, ?_⟩ <;> simp [twistSign, *]
    by_cases h4 : j = k'
    · subst h4
      right; left; refine ⟨Or.inr rfl, ?_, ?_⟩ <;> simp [twistSign, *, hkk.symm]
    right; right; refine ⟨h1, h2, h3, h4, ?_⟩; simp [twistSign, *]
  have hjl := congrArg Complex.re h
  by_contra hne
  rcases range j with ⟨hj, a1, a2⟩ | ⟨hj, a1, a2⟩ | ⟨j1, j2, j3, j4, a⟩ <;>
  rcases range l with ⟨hl, b1, b2⟩ | ⟨hl, b1, b2⟩ | ⟨l1, l2, l3, l4, b⟩
  · -- both in block i
    have hj0 : twistSign k k' j = 0 := by
      rcases hj with rfl | rfl <;> apply sI <;> apply ne <;> omega
    have hl0 : twistSign k k' l = 0 := by
      rcases hl with rfl | rfl <;> apply sI <;> apply ne <;> omega
    apply hne; apply twistPos_injective i i' hi u hu hu'
    simpa [twistPos2, hj0, hl0] using h
  · have : (k : ℝ) ≤ (i : ℝ) + 1 := by linarith
    have : (k : ℕ) ≤ i + 1 := by exact_mod_cast this
    omega
  · rw [b] at hjl
    have h1 : (i : ℕ) ≤ (l : ℕ) := by exact_mod_cast (show (i : ℝ) ≤ (l : ℕ) by linarith)
    have h2 : (l : ℕ) ≤ i + 1 := by exact_mod_cast (show ((l : ℕ) : ℝ) ≤ (i : ℕ) + 1 by linarith)
    rcases (show (l : ℕ) = i ∨ (l : ℕ) = i' by omega) with e | e
    · exact l1 (Fin.ext e)
    · exact l2 (Fin.ext e)
  · have : (k : ℝ) ≤ (i : ℝ) + 1 := by linarith
    have : (k : ℕ) ≤ i + 1 := by exact_mod_cast this
    omega
  · -- both in block k
    have hj0 : twistSign i i' j = 0 := by
      rcases hj with rfl | rfl <;> apply sK <;> apply ne <;> omega
    have hl0 : twistSign i i' l = 0 := by
      rcases hl with rfl | rfl <;> apply sK <;> apply ne <;> omega
    apply hne; apply twistPos_injective k k' hk v hv hv'
    have := h
    simp only [twistPos2, twistPos, hj0, hl0, Int.cast_zero, zero_mul, add_zero] at this
    simpa [twistPos] using this
  · rw [b] at hjl
    have h1 : (k : ℕ) ≤ (l : ℕ) := by exact_mod_cast (show (k : ℝ) ≤ (l : ℕ) by linarith)
    have h2 : (l : ℕ) ≤ k + 1 := by exact_mod_cast (show ((l : ℕ) : ℝ) ≤ (k : ℕ) + 1 by linarith)
    rcases (show (l : ℕ) = k ∨ (l : ℕ) = k' by omega) with e | e
    · exact l3 (Fin.ext e)
    · exact l4 (Fin.ext e)
  · rw [a] at hjl
    have h1 : (i : ℕ) ≤ (j : ℕ) := by exact_mod_cast (show (i : ℝ) ≤ (j : ℕ) by linarith)
    have h2 : (j : ℕ) ≤ i + 1 := by exact_mod_cast (show ((j : ℕ) : ℝ) ≤ (i : ℕ) + 1 by linarith)
    rcases (show (j : ℕ) = i ∨ (j : ℕ) = i' by omega) with e | e
    · exact j1 (Fin.ext e)
    · exact j2 (Fin.ext e)
  · rw [a] at hjl
    have h1 : (k : ℕ) ≤ (j : ℕ) := by exact_mod_cast (show (k : ℝ) ≤ (j : ℕ) by linarith)
    have h2 : (j : ℕ) ≤ k + 1 := by exact_mod_cast (show ((j : ℕ) : ℝ) ≤ (k : ℕ) + 1 by linarith)
    rcases (show (j : ℕ) = k ∨ (j : ℕ) = k' by omega) with e | e
    · exact j3 (Fin.ext e)
    · exact j4 (Fin.ext e)
  · rw [a, b] at hjl
    exact hne (Fin.ext (by exact_mod_cast hjl))

end QOU.Core.TwoTwistPositions
