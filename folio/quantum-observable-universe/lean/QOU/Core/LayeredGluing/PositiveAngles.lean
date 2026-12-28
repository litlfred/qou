import QOU.Core.LayeredGluing.Slope
import Mathlib.Tactic.Positivity

/-!
# A word with two different letters has an angle structure

Let `h` be a layer between two different letters of a cyclic word of length `m`, and count the layers from `h`, as `k = 0, …, m - 1`. The numbers
`M + k (m - k)` are strictly concave away from `h`, and for large `M` they differ little from each other. So all angles are positive, if the unit is small.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 5.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

/-- **Positive angles for a word with two different letters**, for a half turn that is a large multiple of `δ`. -/
theorem exists_pos_layerAngle {n : ℕ} {w : Fin (n + 1) → Bool} {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {δ : R} (hδ : 0 < δ)
    {h : Fin (n + 1)} (hh : w ((finRotate (n + 1)).symm h) ≠ w h) :
    ∃ U : Fin (n + 1) → R, ∀ i j, 0 < layerAngle (finRotate (n + 1)) w ((4 * (n + 1) ^ 2 + 3) * δ) U i j := by
  let k : Fin (n + 1) → ℕ := fun i => (i - h).val
  let f : R → R := fun x => x * ((n + 1) - x)
  have hk : ∀ i, (k i : R) ≤ n := fun i => by exact_mod_cast Nat.lt_succ_iff.1 (i - h).2
  have hf0 : ∀ i, 0 ≤ f (k i) := fun i => mul_nonneg (Nat.cast_nonneg _) (by linarith [hk i])
  have hf1 : ∀ i, f (k i) ≤ (n + 1) ^ 2 := fun i => by
    have h1 : (0 : R) ≤ k i := Nat.cast_nonneg _
    have h2 := hk i
    simp only [f]
    nlinarith
  have hnext : ∀ i, f (k (finRotate (n + 1) i)) = f (k i + 1) := fun i => by
    have e : k (finRotate (n + 1) i) = if i - h = Fin.last n then 0 else k i + 1 := by
      simp only [k]
      rw [finRotate_succ_apply, ← sub_add_eq_add_sub, Fin.val_add_one]
    rw [e]
    split_ifs with hl
    · have : (k i : R) = n := by simp only [k]; rw [hl, Fin.val_last]
      simp only [f, this]; push_cast; ring
    · push_cast; rfl
  have hprev : ∀ i, i ≠ h → f (k ((finRotate (n + 1)).symm i)) = f (k i - 1) := fun i hi => by
    obtain ⟨x, rfl⟩ := (finRotate (n + 1)).surjective i
    rw [Equiv.symm_apply_apply]
    have e : k (finRotate (n + 1) x) = if x - h = Fin.last n then 0 else k x + 1 := by
      simp only [k]
      rw [finRotate_succ_apply, ← sub_add_eq_add_sub, Fin.val_add_one]
    rw [if_neg] at e
    · rw [e]; push_cast; rw [add_sub_cancel_right]
    · intro hl
      rw [if_pos hl] at e
      refine hi (sub_eq_zero.1 (Fin.ext ?_))
      exact e
  refine ⟨fun i => δ * ((n + 1) ^ 2 + 1 + f (k i)), fun i j => ?_⟩
  obtain ⟨e0, e1, e2⟩ := layerAngle_eq (σ := finRotate (n + 1)) (w := w) ((4 * (n + 1) ^ 2 + 3) * δ) (fun i => δ * ((n + 1) ^ 2 + 1 + f (k i))) i
  have a0 := hf0 i; have a1 := hf1 i
  have b0 := hf0 (finRotate (n + 1) i); have b1 := hf1 (finRotate (n + 1) i)
  have c0 := hf0 ((finRotate (n + 1)).symm i); have c1 := hf1 ((finRotate (n + 1)).symm i)
  have hconc : i ≠ h → f (k ((finRotate (n + 1)).symm i)) + f (k (finRotate (n + 1) i)) = 2 * f (k i) - 2 := fun hi => by
    rw [hnext, hprev i hi]; simp only [f]; ring
  have pos : ∀ x : R, 0 < x → 0 < δ * x := fun x => mul_pos hδ
  have h12 : 0 < layerAngle (finRotate (n + 1)) w ((4 * (n + 1) ^ 2 + 3) * δ) (fun i => δ * ((n + 1) ^ 2 + 1 + f (k i))) i 1 ∧
      0 < layerAngle (finRotate (n + 1)) w ((4 * (n + 1) ^ 2 + 3) * δ) (fun i => δ * ((n + 1) ^ 2 + 1 + f (k i))) i 2 := by
    rw [e1, e2]
    generalize f (k ((finRotate (n + 1)).symm i)) = c at *
    generalize f (k (finRotate (n + 1) i)) = b at *
    generalize f (k i) = a at *
    have hN : (0 : R) ≤ (n + 1) ^ 2 := by positivity
    cases hp : w ((finRotate (n + 1)).symm i) <;> cases hq : w i <;> simp only [slopeTerm, cond_true, cond_false]
    · have := hconc fun e => hh (by rw [← e, hp, hq])
      constructor
      · refine (pos (2 * a - c - b) (by linarith)).trans_eq (by ring)
      · refine (pos (2 * ((n + 1) ^ 2 + 1) + c + b) (by linarith)).trans_eq (by ring)
    · constructor
      · refine (pos ((n + 1) ^ 2 + 1 + a - c + b) (by linarith)).trans_eq (by ring)
      · refine (pos ((n + 1) ^ 2 + 1 + a + c - b) (by linarith)).trans_eq (by ring)
    · constructor
      · refine (pos ((n + 1) ^ 2 + 1 + a + c - b) (by linarith)).trans_eq (by ring)
      · refine (pos ((n + 1) ^ 2 + 1 + a - c + b) (by linarith)).trans_eq (by ring)
    · have := hconc fun e => hh (by rw [← e, hp, hq])
      constructor
      · refine (pos (2 * ((n + 1) ^ 2 + 1) + c + b) (by linarith)).trans_eq (by ring)
      · refine (pos (2 * a - c - b) (by linarith)).trans_eq (by ring)
  fin_cases j
  · refine lt_of_lt_of_eq (pos (2 * (n + 1) ^ 2 + 1 - 2 * f (k i)) (by linarith)) (Eq.trans ?_ e0.symm)
    ring
  · exact h12.1
  · exact h12.2

end QOU.Core.LayeredGluing
