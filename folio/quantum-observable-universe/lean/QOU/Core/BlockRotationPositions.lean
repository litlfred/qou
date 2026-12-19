import QOU.Core.HalfTwistPositions

/-!
# A three-point block rotated about its middle point (algebraic part)

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

Take the half-twist positions `twistPos i i' u` of `0, 1, …, n − 1` (`HalfTwistPositions`) and
rotate the block `{i, i + 1, i + 2}` by a unit `ρ` about its middle point `m = i + 1`
(`rotPos`); the other points stay. If `|ρ| = 1`, `|u| ≤ 1`, `|u − 1| ≤ 1`, `0 ≤ Re u ≤ 1` and
`2u ≠ 1`, the positions stay distinct (`rotPos_injective`): inside the block the rotation is
injective, and the block stays in the closed disc of radius one about `m`, while every other
point is an integer at distance at least two from `m`. Norms appear only as `Complex.normSq`.
-/

namespace QOU.Core.BlockRotationPositions

open QOU.Core.HalfTwistPositions

variable {n : ℕ} (i i' i'' : Fin n)

/-- Is `j` in the block `{i, i', i''}`? -/
def inBlock (j : Fin n) : Prop := j = i ∨ j = i' ∨ j = i''

instance (j : Fin n) : Decidable (inBlock i i' i'' j) := by unfold inBlock; infer_instance

/-- The half-twist positions with the block `{i, i', i''}` rotated by `ρ` about `i + 1`. -/
def rotPos (ρ u : ℂ) (j : Fin n) : ℂ :=
  if inBlock i i' i'' j then ((i : ℕ) + 1 : ℂ) + ρ * (twistPos i i' u j - ((i : ℕ) + 1 : ℂ))
  else twistPos i i' u j

theorem rotPos_injective (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i + 2) (ρ u : ℂ)
    (hρ : Complex.normSq ρ = 1) (hu : 0 ≤ u.re ∧ u.re ≤ 1) (hu' : 1 - 2 * u ≠ 0)
    (hn0 : Complex.normSq u ≤ 1) (hn1 : Complex.normSq (u - 1) ≤ 1) :
    Function.Injective (rotPos i i' i'' ρ u) := by
  have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have hii : i ≠ i' := ne _ _ (by omega)
  have hii'' : i ≠ i'' := ne _ _ (by omega)
  have hi'i'' : i' ≠ i'' := ne _ _ (by omega)
  have hρ0 : ρ ≠ 0 := fun h => by rw [h, map_zero] at hρ; exact zero_ne_one hρ
  set m : ℂ := ((i : ℕ) + 1 : ℂ)
  -- outside the block the half-twist positions are the labels
  have hout : ∀ j : Fin n, ¬ inBlock i i' i'' j → twistPos i i' u j = ((j : ℕ) : ℂ) := by
    intro j hj
    simp only [inBlock, not_or] at hj
    simp [twistPos, twistSign, hj.1, hj.2.1]
  -- inside the block the half-twist positions are within distance one of `m`
  have hin : ∀ j : Fin n, inBlock i i' i'' j → Complex.normSq (twistPos i i' u j - m) ≤ 1 := by
    intro j hj
    rcases hj with rfl | rfl | rfl
    · have : twistPos j i' u j - m = u - 1 := by
        simp only [twistPos, twistSign, if_true, m]; push_cast; ring
      rw [this]; exact hn1
    · have : twistPos i j u j - m = -u := by
        simp only [twistPos, twistSign, if_neg hii.symm, if_true, m]; rw [hi]; push_cast; ring
      rw [this, Complex.normSq_neg]; exact hn0
    · have : twistPos i i' u j - m = 1 := by
        simp only [twistPos, twistSign, if_neg hii''.symm, if_neg hi'i''.symm, m]; rw [hi']
        push_cast; ring
      rw [this, map_one]
  -- outside the block the labels are at distance at least two from `m`
  have hfar : ∀ l : Fin n, ¬ inBlock i i' i'' l → 4 ≤ Complex.normSq (((l : ℕ) : ℂ) - m) := by
    intro l hl
    simp only [inBlock, not_or] at hl
    have h1 : (l : ℕ) ≠ i := fun e => hl.1 (Fin.ext e)
    have h2 : (l : ℕ) ≠ i + 1 := fun e => hl.2.1 (Fin.ext (by omega))
    have h3 : (l : ℕ) ≠ i + 2 := fun e => hl.2.2 (Fin.ext (by omega))
    have : ((l : ℕ) : ℂ) - m = (((l : ℤ) - (i + 1 : ℤ) : ℤ) : ℝ) := by
      simp only [m]; push_cast; ring
    rw [this, Complex.normSq_ofReal]
    rcases (show (l : ℤ) ≤ i - 1 ∨ (i + 3 : ℤ) ≤ l by omega) with h | h
    · have : (((l : ℤ) - (i + 1 : ℤ) : ℤ) : ℝ) ≤ -2 := by exact_mod_cast (by omega : (l : ℤ) - (i + 1) ≤ -2)
      nlinarith
    · have : (2 : ℝ) ≤ (((l : ℤ) - (i + 1 : ℤ) : ℤ) : ℝ) := by exact_mod_cast (by omega : (2 : ℤ) ≤ (l : ℤ) - (i + 1))
      nlinarith
  have hinj := twistPos_injective i i' hi u hu hu'
  intro j l h
  unfold rotPos at h
  by_cases hj : inBlock i i' i'' j <;> by_cases hl : inBlock i i' i'' l <;>
    simp only [hj, hl, if_true, if_false] at h
  · apply hinj
    have := mul_left_cancel₀ hρ0 (add_left_cancel h)
    exact sub_left_inj.mp this
  · exfalso
    rw [hout l hl] at h
    have e : ((l : ℕ) : ℂ) - m = ρ * (twistPos i i' u j - m) := by rw [← h]; ring
    have := hfar l hl
    rw [e, map_mul, hρ, one_mul] at this
    linarith [hin j hj]
  · exfalso
    rw [hout j hj] at h
    have e : ((j : ℕ) : ℂ) - m = ρ * (twistPos i i' u l - m) := by rw [h]; ring
    have := hfar j hj
    rw [e, map_mul, hρ, one_mul] at this
    linarith [hin l hl]
  · exact hinj h

/-- The chord parametrisation: if `1 − 2u = w` with `|w| = 1`, then `u` meets the hypotheses of
`rotPos_injective` (`0 ≤ Re u ≤ 1`, `|u| ≤ 1`, `|u − 1| ≤ 1`, `2u ≠ 1`). -/
theorem rotPos_injective_of_chord (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i + 2) (ρ u w : ℂ)
    (hρ : Complex.normSq ρ = 1) (hw : Complex.normSq w = 1) (h : 1 - 2 * u = w) :
    Function.Injective (rotPos i i' i'' ρ u) := by
  have hre : 1 - 2 * u.re = w.re := by rw [← h]; simp
  have him : -(2 * u.im) = w.im := by rw [← h]; simp
  rw [Complex.normSq_apply] at hw
  have hw0 : w ≠ 0 := fun e => by rw [e] at hw; simp at hw
  have hwr : -1 ≤ w.re ∧ w.re ≤ 1 := ⟨by nlinarith [sq_nonneg (w.re + 1), sq_nonneg w.im],
    by nlinarith [sq_nonneg (w.re - 1), sq_nonneg w.im]⟩
  rw [← hre, ← him] at hw
  apply rotPos_injective i i' i'' hi hi' ρ u hρ ⟨by linarith, by linarith⟩ (by rw [h]; exact hw0)
  · rw [Complex.normSq_apply]; nlinarith
  · rw [Complex.normSq_apply]; simp only [Complex.sub_re, Complex.one_re, Complex.sub_im,
      Complex.one_im]; nlinarith

end QOU.Core.BlockRotationPositions
