import QOU.Core.BlockRotationPositions
import Mathlib.Tactic.LinearCombination

/-!
# Straight-line homotopy from `σᵢ σᵢ₊₁ σᵢ` to the block half-turn (algebraic part)

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

The loop `σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)` has three segments. In each one the labelled positions are a
half-twist (`twistPos`, `seg2Pos`, `seg3Pos`, relabelled so that the segments join up), and the
half-turn `Δ` has positions `turnPos ρ` (the block `{i, i + 1, i + 2}` turned by `ρ` about
`i + 1`). Running `Δ` at the same speed, `ρ = e^{iπτ}`, the twist parameter of the segment is a
polynomial in `ρ`: `2u = 1 − ρ²`, `2u = 1 − ρ⁴`, `2u = 1 + ρ⁴`. The theorems `seg1_mix_injective`,
`seg2_mix_injective`, `seg3_mix_injective` say that every convex combination
`μ · (segment) + ν · (turn)` is still a configuration, for `ρ` on the arc of the unit circle that
the segment covers, given as signs of `Re ρ`, `Im ρ` and `Im ρ⁴`.

Why. A point outside the block is fixed by both, and every block point keeps `|Re(z − (i+1))| ≤ 1`
(`block_injective`), so only the three block pairs need checking. For each pair, the difference
is a factor that never vanishes times either a real part or an imaginary part that has a sign on
the arc; that is the whole case analysis. Polynomial identities only (`linear_combination`);
norms appear only as `Complex.normSq`.
-/

namespace QOU.Core.BraidHomotopyPositions

open QOU.Core.HalfTwistPositions QOU.Core.BlockRotationPositions

variable {n : ℕ} (i i' i'' : Fin n)

/-- Convex mixing of two position maps. -/
def mixPos (μ ν : ℝ) (X Y : Fin n → ℂ) (j : Fin n) : ℂ := (μ : ℂ) * X j + (ν : ℂ) * Y j

/-- Second segment: the pair `(i + 1, i + 2)` twisting, after `i, i + 1` exchanged. -/
def seg2Pos (u : ℂ) (j : Fin n) : ℂ := twistPos i' i'' u (Equiv.swap i i' j)

/-- Third segment: the pair `(i, i + 1)` twisting again, after both exchanges. -/
def seg3Pos (u : ℂ) (j : Fin n) : ℂ := twistPos i i' u (Equiv.swap i i' (Equiv.swap i i'' j))

/-- The half-turn positions: the block turned by `ρ` about `i + 1`. -/
def turnPos (ρ : ℂ) (j : Fin n) : ℂ := rotPos i i' i'' ρ 0 j

/-- A map that fixes every label outside the block, keeps the block in the strip
`|Re(z − (i+1))| ≤ 1`, and separates the three block points, is injective. -/
theorem block_injective (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) (F : Fin n → ℂ)
    (hout : ∀ j, ¬ inBlock i i' i'' j → F j = ((j : ℕ) : ℂ))
    (hre : ∀ j, inBlock i i' i'' j →
      -1 ≤ (F j).re - ((i : ℕ) + 1 : ℝ) ∧ (F j).re - ((i : ℕ) + 1 : ℝ) ≤ 1)
    (hab : F i ≠ F i') (hac : F i ≠ F i'') (hbc : F i' ≠ F i'') : Function.Injective F := by
  have far : ∀ j l, inBlock i i' i'' j → ¬ inBlock i i' i'' l → F j ≠ F l := by
    intro j l hj hl e
    have h := hre j hj
    rw [e, hout l hl] at h
    simp only [Complex.natCast_re] at h
    simp only [inBlock, not_or] at hl
    have h1 : (l : ℕ) ≠ i := fun e => hl.1 (Fin.ext e)
    have h2 : (l : ℕ) ≠ i + 1 := fun e => hl.2.1 (Fin.ext (by omega))
    have h3 : (l : ℕ) ≠ i + 2 := fun e => hl.2.2 (Fin.ext (by omega))
    rcases (show (l : ℕ) + 1 ≤ i ∨ i + 3 ≤ (l : ℕ) by omega) with h4 | h4
    · have : ((l : ℕ) : ℝ) + 1 ≤ (i : ℕ) := by exact_mod_cast h4
      linarith [h.1]
    · have : ((i : ℕ) : ℝ) + 3 ≤ (l : ℕ) := by exact_mod_cast h4
      linarith [h.2]
  intro j l e
  by_cases hj : inBlock i i' i'' j <;> by_cases hl : inBlock i i' i'' l
  · rcases hj with rfl | rfl | rfl <;> rcases hl with rfl | rfl | rfl
    all_goals first
      | rfl
      | exact absurd e hab | exact absurd e.symm hab
      | exact absurd e hac | exact absurd e.symm hac
      | exact absurd e hbc | exact absurd e.symm hbc
  · exact absurd e (far j l hj hl)
  · exact absurd e.symm (far l j hl hj)
  · rw [hout j hj, hout l hl] at e
    exact Fin.ext (by exact_mod_cast e)

/-- Real part of a mix lies in `[-1, 1]` when both inputs do. -/
theorem mix_re_bound (μ ν a b : ℝ) (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hs : μ + ν = 1)
    (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1) : -1 ≤ μ * a + ν * b ∧ μ * a + ν * b ≤ 1 :=
  ⟨by nlinarith [mul_le_mul_of_nonneg_left ha.1 hμ, mul_le_mul_of_nonneg_left hb.1 hν],
    by nlinarith [mul_le_mul_of_nonneg_left ha.2 hμ, mul_le_mul_of_nonneg_left hb.2 hν]⟩

/-- `block_injective` with the block positions given as offsets `A, B, C` from `i + 1`. -/
theorem block_injective_of_offsets (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1)
    (F : Fin n → ℂ) (A B C : ℂ) (hout : ∀ j, ¬ inBlock i i' i'' j → F j = ((j : ℕ) : ℂ))
    (va : F i = ((i : ℕ) : ℂ) + 1 + A) (vb : F i' = ((i : ℕ) : ℂ) + 1 + B)
    (vc : F i'' = ((i : ℕ) : ℂ) + 1 + C)
    (hA : -1 ≤ A.re ∧ A.re ≤ 1) (hB : -1 ≤ B.re ∧ B.re ≤ 1) (hC : -1 ≤ C.re ∧ C.re ≤ 1)
    (hab : A - B ≠ 0) (hca : C - A ≠ 0) (hcb : C - B ≠ 0) : Function.Injective F := by
  apply block_injective i i' i'' hi hi' F hout
  · intro j hj
    rcases hj with rfl | rfl | rfl
    · rw [va]; simpa using hA
    · rw [vb]; simpa using hB
    · rw [vc]; simpa using hC
  · rw [va, vb]; intro e; exact hab (by linear_combination e)
  · rw [va, vc]; intro e; exact hca (by linear_combination -e)
  · rw [vb, vc]; intro e; exact hcb (by linear_combination -e)

/-- The pair conditions of the first segment (`2u = 1 − ρ²`, `ρ` in the first quadrant). -/
theorem seg1_pairs (μ ν : ℝ) (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hs : μ + ν = 1) (ρ u : ℂ)
    (hρ : Complex.normSq ρ = 1) (hx : 0 ≤ ρ.re) (hu : 2 * u = 1 - ρ ^ 2) :
    (0 ≤ u.re ∧ u.re ≤ 1) ∧ (μ : ℂ) * (2 * u - 1) - ν * ρ ≠ 0 ∧
      (μ : ℂ) * (2 - u) + 2 * ν * ρ ≠ 0 ∧ (μ : ℂ) * (1 + u) + ν * ρ ≠ 0 := by
  rw [Complex.normSq_apply] at hρ
  have hρ0 : ρ ≠ 0 := fun h => by rw [h] at hρ; simp at hρ
  have hur : 2 * u.re = 1 - (ρ.re * ρ.re - ρ.im * ρ.im) := by
    have := congrArg Complex.re hu; simp [pow_two] at this; linarith
  have hure0 : 0 ≤ u.re := by nlinarith
  have hure1 : u.re ≤ 1 := by nlinarith
  refine ⟨⟨hure0, hure1⟩, ?_, ?_, ?_⟩
  · intro e
    have e' : ρ * ((μ : ℂ) * ρ + ν) = 0 := by linear_combination -e + (μ : ℂ) * hu
    rcases mul_eq_zero.1 e' with h | h
    · exact hρ0 h
    · have hr := congrArg Complex.re h
      simp at hr
      have hν0 : ν = 0 := by linarith [mul_nonneg hμ hx]
      have hμ1 : μ = 1 := by linarith
      rw [hν0, hμ1] at h; simp at h; exact hρ0 h
  · intro e
    have hr := congrArg Complex.re e
    simp [Complex.mul_re] at hr
    have hμ0 : μ = 0 := by
      linarith [mul_nonneg hν hx, mul_nonneg hμ (by linarith : (0 : ℝ) ≤ 1 - u.re)]
    have hν1 : ν = 1 := by linarith
    rw [hμ0, hν1] at e
    push_cast at e
    exact hρ0 (by linear_combination e / 2)
  · intro e
    have hr := congrArg Complex.re e
    simp [Complex.mul_re] at hr
    have hμ0 : μ = 0 := by linarith [mul_nonneg hν hx, mul_nonneg hμ hure0]
    have hν1 : ν = 1 := by linarith
    rw [hμ0, hν1] at e
    push_cast at e
    exact hρ0 (by linear_combination e)

/-- The real part of `ρ⁴` in coordinates. -/
theorem pow_four_re (ρ : ℂ) :
    (ρ ^ 4).re = (ρ.re * ρ.re - ρ.im * ρ.im) ^ 2 - (2 * ρ.re * ρ.im) ^ 2 := by
  have h : ρ ^ 4 = (ρ * ρ) * (ρ * ρ) := by ring
  rw [h]; simp [Complex.mul_re, Complex.mul_im]; ring

/-- The pair conditions of the second segment (`2u = 1 − ρ⁴`). -/
theorem seg2_pairs (μ ν : ℝ) (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hs : μ + ν = 1) (ρ u : ℂ)
    (hρ : Complex.normSq ρ = 1) (hx : ρ.re ≤ 0) (hy : 0 < ρ.im) (hi4 : 0 ≤ (ρ ^ 4).im)
    (hu : 2 * u = 1 - ρ ^ 4) :
    (0 ≤ u.re ∧ u.re ≤ 1) ∧ (μ : ℂ) * (1 + u) - ν * ρ ≠ 0 ∧
      (μ : ℂ) * (1 - 2 * u) + 2 * ν * ρ ≠ 0 ∧ (μ : ℂ) * (2 - u) + ν * ρ ≠ 0 := by
  rw [Complex.normSq_apply] at hρ
  have hρ0 : ρ ≠ 0 := fun h => by rw [h] at hρ; simp at hρ
  have h4r := pow_four_re ρ
  have hur : 2 * u.re = 1 - (ρ ^ 4).re := by
    have := congrArg Complex.re hu; simp at this; linarith
  have hui : 2 * u.im = -(ρ ^ 4).im := by
    have := congrArg Complex.im hu; simp at this; linarith
  have hsq : (ρ.re * ρ.re - ρ.im * ρ.im) ^ 2 + (2 * ρ.re * ρ.im) ^ 2 = 1 := by
    nlinarith [hρ]
  have hure0 : 0 ≤ u.re := by nlinarith [sq_nonneg (2 * ρ.re * ρ.im)]
  have hure1 : u.re ≤ 1 := by nlinarith [sq_nonneg (2 * ρ.re * ρ.im), sq_nonneg (ρ.re * ρ.re - ρ.im * ρ.im)]
  refine ⟨⟨hure0, hure1⟩, ?_, ?_, ?_⟩
  · intro e
    have hr := congrArg Complex.re e
    simp [Complex.mul_re] at hr
    have hμ0 : μ = 0 := by
      linarith [mul_nonneg hν (by linarith : 0 ≤ -ρ.re), mul_nonneg hμ hure0]
    have hν1 : ν = 1 := by linarith
    rw [hμ0, hν1] at e
    push_cast at e
    exact hρ0 (by linear_combination -e)
  · intro e
    have hm := congrArg Complex.im e
    simp [Complex.mul_im] at hm
    have hν0 : ν = 0 := by
      have h1 : 0 ≤ μ * (-(2 * u.im)) := mul_nonneg hμ (by linarith)
      have h2 : ν * ρ.im = 0 := by linarith [mul_nonneg hν hy.le]
      rcases mul_eq_zero.1 h2 with h | h
      · exact h
      · exact absurd h hy.ne'
    have hμ1 : μ = 1 := by linarith
    rw [hν0, hμ1] at e
    push_cast at e
    have : ρ ^ 4 = 0 := by linear_combination e + hu
    exact hρ0 (pow_eq_zero_iff (by norm_num) |>.1 this)
  · intro e
    have hm := congrArg Complex.im e
    simp [Complex.mul_im] at hm
    have hν0 : ν = 0 := by
      have h1 : 0 ≤ μ * (-u.im) := mul_nonneg hμ (by linarith)
      have h2 : ν * ρ.im = 0 := by linarith [mul_nonneg hν hy.le]
      rcases mul_eq_zero.1 h2 with h | h
      · exact h
      · exact absurd h hy.ne'
    have hμ1 : μ = 1 := by linarith
    have hr := congrArg Complex.re e
    simp [hν0, hμ1] at hr
    linarith

/-- The pair conditions of the third segment (`2u = 1 + ρ⁴`). -/
theorem seg3_pairs (μ ν : ℝ) (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hs : μ + ν = 1) (ρ u : ℂ)
    (hρ : Complex.normSq ρ = 1) (hx : ρ.re ≤ 0) (hy : 0 ≤ ρ.im) (hi4 : (ρ ^ 4).im ≤ 0)
    (hu : 2 * u = 1 + ρ ^ 4) :
    (0 ≤ u.re ∧ u.re ≤ 1) ∧ (μ : ℂ) * (2 - u) - ν * ρ ≠ 0 ∧
      -(μ : ℂ) * (1 + u) + 2 * ν * ρ ≠ 0 ∧ (μ : ℂ) * (1 - 2 * u) + ν * ρ ≠ 0 := by
  rw [Complex.normSq_apply] at hρ
  have hρ0 : ρ ≠ 0 := fun h => by rw [h] at hρ; simp at hρ
  have h4r := pow_four_re ρ
  have hur : 2 * u.re = 1 + (ρ ^ 4).re := by
    have := congrArg Complex.re hu; simp at this; linarith
  have hui : 2 * u.im = (ρ ^ 4).im := by
    have := congrArg Complex.im hu; simp at this; linarith
  have hsq : (ρ.re * ρ.re - ρ.im * ρ.im) ^ 2 + (2 * ρ.re * ρ.im) ^ 2 = 1 := by
    nlinarith [hρ]
  have hure0 : 0 ≤ u.re := by nlinarith [sq_nonneg (2 * ρ.re * ρ.im), sq_nonneg (ρ.re * ρ.re - ρ.im * ρ.im)]
  have hure1 : u.re ≤ 1 := by nlinarith [sq_nonneg (2 * ρ.re * ρ.im)]
  refine ⟨⟨hure0, hure1⟩, ?_, ?_, ?_⟩
  · intro e
    have hr := congrArg Complex.re e
    simp [Complex.mul_re] at hr
    have hμ0 : μ = 0 := by
      linarith [mul_nonneg hν (by linarith : 0 ≤ -ρ.re), mul_nonneg hμ (by linarith : (0 : ℝ) ≤ 1 - u.re)]
    have hν1 : ν = 1 := by linarith
    rw [hμ0, hν1] at e
    push_cast at e
    exact hρ0 (by linear_combination -e)
  · intro e
    have hr := congrArg Complex.re e
    simp [Complex.mul_re] at hr
    have hμ0 : μ = 0 := by
      linarith [mul_nonneg hν (by linarith : 0 ≤ -ρ.re), mul_nonneg hμ hure0]
    have hν1 : ν = 1 := by linarith
    rw [hμ0, hν1] at e
    push_cast at e
    exact hρ0 (by linear_combination e / 2)
  · intro e
    have hm := congrArg Complex.im e
    simp [Complex.mul_im] at hm
    have h1 : 0 ≤ μ * (-(2 * u.im)) := mul_nonneg hμ (by linarith)
    have h2 : ν * ρ.im = 0 := by linarith [mul_nonneg hν hy]
    rcases mul_eq_zero.1 h2 with h | h
    · have hμ1 : μ = 1 := by linarith
      rw [h, hμ1] at e
      push_cast at e
      have : ρ ^ 4 = 0 := by linear_combination -e - hu
      exact hρ0 (pow_eq_zero_iff (by norm_num) |>.1 this)
    · have hx1 : ρ.re = -1 := by
        rw [h] at hρ; nlinarith
      have hr := congrArg Complex.re e
      simp [Complex.mul_re, h, hx1] at hr
      rw [h4r, hx1, h] at hur
      nlinarith

/-- **First segment.** `2u = 1 − ρ²`, `ρ` in the closed first quadrant.** -/
theorem seg1_mix_injective (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) (μ ν : ℝ)
    (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hs : μ + ν = 1) (ρ u : ℂ) (hρ : Complex.normSq ρ = 1)
    (hx : 0 ≤ ρ.re) (hu : 2 * u = 1 - ρ ^ 2) :
    Function.Injective (mixPos μ ν (twistPos i i' u) (turnPos i i' i'' ρ)) := by
  have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have hii : i ≠ i' := ne _ _ (by omega)
  have hii'' : i ≠ i'' := ne _ _ (by omega)
  have hi'i'' : i' ≠ i'' := ne _ _ (by omega)
  have hsC : (μ : ℂ) + ν = 1 := by exact_mod_cast hs
  obtain ⟨⟨hure0, hure1⟩, pab, pca, pcb⟩ := seg1_pairs μ ν hμ hν hs ρ u hρ hx hu
  have hρ' := hρ
  rw [Complex.normSq_apply] at hρ'
  have hx1 : -1 ≤ ρ.re ∧ ρ.re ≤ 1 := ⟨by nlinarith [sq_nonneg ρ.im, sq_nonneg (ρ.re + 1)],
    by nlinarith [sq_nonneg ρ.im, sq_nonneg (ρ.re - 1)]⟩
  apply block_injective_of_offsets i i' i'' hi hi' _ ((μ : ℂ) * (-1 + u) - ν * ρ) (-(μ : ℂ) * u) ((μ : ℂ) + ν * ρ)
  · intro j hj
    simp only [inBlock, not_or] at hj
    simp only [mixPos, twistPos, twistSign, turnPos, rotPos, inBlock, hj.1, hj.2.1,
      hj.2.2, if_false, or_self, 
      ]
    push_cast
    linear_combination ((j : ℕ) : ℂ) * hsC
  · simp only [mixPos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, true_or,
      hii, hii'', if_false,
      
      ]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · simp only [mixPos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, true_or,
      or_true, hii.symm, hi'i'', if_false,
      
      ]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · simp only [mixPos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, 
      or_true, hii''.symm, hi'i''.symm, if_false,
      
      ]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · have := mix_re_bound μ ν (-1 + u.re) (-ρ.re) hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp [Complex.mul_re]; constructor <;> linarith
  · have := mix_re_bound μ ν (-u.re) 0 hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp [Complex.mul_re]; constructor <;> linarith
  · have := mix_re_bound μ ν 1 ρ.re hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp [Complex.mul_re]; constructor <;> linarith
  · exact fun h => pab (by linear_combination h)
  · exact fun h => pca (by linear_combination h)
  · exact fun h => pcb (by linear_combination h)

/-- **Second segment.** `2u = 1 − ρ⁴`, `Re ρ ≤ 0 < Im ρ`, `Im ρ⁴ ≥ 0` (`ρ` from `i` to `e^{3πi/4}`).** -/
theorem seg2_mix_injective (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) (μ ν : ℝ)
    (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hs : μ + ν = 1) (ρ u : ℂ) (hρ : Complex.normSq ρ = 1)
    (hx : ρ.re ≤ 0) (hy : 0 < ρ.im) (hi4 : 0 ≤ (ρ ^ 4).im)
    (hu : 2 * u = 1 - ρ ^ 4) :
    Function.Injective (mixPos μ ν (seg2Pos i i' i'' u) (turnPos i i' i'' ρ)) := by
  have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have hii : i ≠ i' := ne _ _ (by omega)
  have hii'' : i ≠ i'' := ne _ _ (by omega)
  have hi'i'' : i' ≠ i'' := ne _ _ (by omega)
  have hsC : (μ : ℂ) + ν = 1 := by exact_mod_cast hs
  obtain ⟨⟨hure0, hure1⟩, pab, pca, pcb⟩ := seg2_pairs μ ν hμ hν hs ρ u hρ hx hy hi4 hu
  have hρ' := hρ
  rw [Complex.normSq_apply] at hρ'
  have hx1 : -1 ≤ ρ.re ∧ ρ.re ≤ 1 := ⟨by nlinarith [sq_nonneg ρ.im, sq_nonneg (ρ.re + 1)],
    by nlinarith [sq_nonneg ρ.im, sq_nonneg (ρ.re - 1)]⟩
  apply block_injective_of_offsets i i' i'' hi hi' _ ((μ : ℂ) * u - ν * ρ) (-(μ : ℂ)) ((μ : ℂ) * (1 - u) + ν * ρ)
  · intro j hj
    simp only [inBlock, not_or] at hj
    simp only [mixPos, seg2Pos, twistPos, twistSign, turnPos, rotPos, inBlock, hj.1, hj.2.1,
      hj.2.2, if_false, or_self, Equiv.swap_apply_of_ne_of_ne hj.1 hj.2.1,
      ]
    push_cast
    linear_combination ((j : ℕ) : ℂ) * hsC
  · simp only [mixPos, seg2Pos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, true_or,
      hii, hii'', hi'i'', if_false,
      Equiv.swap_apply_left, 
      ]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · simp only [mixPos, seg2Pos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, true_or,
      or_true, hii, hii.symm, hii'', hi'i'', if_false,
      Equiv.swap_apply_right, 
      ]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · simp only [mixPos, seg2Pos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, 
      or_true, hii''.symm, hi'i''.symm, if_false,
      
      Equiv.swap_apply_of_ne_of_ne hii''.symm hi'i''.symm]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · have := mix_re_bound μ ν u.re (-ρ.re) hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp [Complex.mul_re]; constructor <;> linarith
  · have := mix_re_bound μ ν (-1) 0 hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp []; constructor <;> linarith
  · have := mix_re_bound μ ν (1 - u.re) ρ.re hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp [Complex.mul_re]; constructor <;> linarith
  · exact fun h => pab (by linear_combination h)
  · exact fun h => pca (by linear_combination h)
  · exact fun h => pcb (by linear_combination h)

/-- **Third segment.** `2u = 1 + ρ⁴`, `Re ρ ≤ 0 ≤ Im ρ`, `Im ρ⁴ ≤ 0` (`ρ` from `e^{3πi/4}` to `−1`).** -/
theorem seg3_mix_injective (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) (μ ν : ℝ)
    (hμ : 0 ≤ μ) (hν : 0 ≤ ν) (hs : μ + ν = 1) (ρ u : ℂ) (hρ : Complex.normSq ρ = 1)
    (hx : ρ.re ≤ 0) (hy : 0 ≤ ρ.im) (hi4 : (ρ ^ 4).im ≤ 0)
    (hu : 2 * u = 1 + ρ ^ 4) :
    Function.Injective (mixPos μ ν (seg3Pos i i' i'' u) (turnPos i i' i'' ρ)) := by
  have ne : ∀ a b : Fin n, (a : ℕ) ≠ b → a ≠ b := fun a b h e => h (congrArg Fin.val e)
  have hii : i ≠ i' := ne _ _ (by omega)
  have hii'' : i ≠ i'' := ne _ _ (by omega)
  have hi'i'' : i' ≠ i'' := ne _ _ (by omega)
  have hsC : (μ : ℂ) + ν = 1 := by exact_mod_cast hs
  obtain ⟨⟨hure0, hure1⟩, pab, pca, pcb⟩ := seg3_pairs μ ν hμ hν hs ρ u hρ hx hy hi4 hu
  have hρ' := hρ
  rw [Complex.normSq_apply] at hρ'
  have hx1 : -1 ≤ ρ.re ∧ ρ.re ≤ 1 := ⟨by nlinarith [sq_nonneg ρ.im, sq_nonneg (ρ.re + 1)],
    by nlinarith [sq_nonneg ρ.im, sq_nonneg (ρ.re - 1)]⟩
  apply block_injective_of_offsets i i' i'' hi hi' _ ((μ : ℂ) - ν * ρ) ((μ : ℂ) * (-1 + u)) (-(μ : ℂ) * u + ν * ρ)
  · intro j hj
    simp only [inBlock, not_or] at hj
    simp only [mixPos, seg3Pos, twistPos, twistSign, turnPos, rotPos, inBlock, hj.1, hj.2.1,
      hj.2.2, if_false, or_self, Equiv.swap_apply_of_ne_of_ne hj.1 hj.2.1,
      Equiv.swap_apply_of_ne_of_ne hj.1 hj.2.2]
    push_cast
    linear_combination ((j : ℕ) : ℂ) * hsC
  · simp only [mixPos, seg3Pos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, true_or,
      hii, hii'', hii''.symm, hi'i''.symm, if_false,
      Equiv.swap_apply_left, 
      Equiv.swap_apply_of_ne_of_ne hii''.symm hi'i''.symm]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · simp only [mixPos, seg3Pos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, true_or,
      or_true, hii, hii.symm, hi'i'', if_false,
      Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne hii.symm hi'i'',
      ]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · simp only [mixPos, seg3Pos, twistPos, twistSign, turnPos, rotPos, inBlock, if_true, 
      or_true, hii.symm, hii''.symm, hi'i''.symm, if_false,
      Equiv.swap_apply_left, Equiv.swap_apply_right, 
      ]
    push_cast [hi', hi]
    linear_combination (((i : ℕ) : ℂ) + 1) * hsC
  · have := mix_re_bound μ ν 1 (-ρ.re) hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp [Complex.mul_re]; constructor <;> linarith
  · have := mix_re_bound μ ν (-1 + u.re) 0 hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp [Complex.mul_re]; constructor <;> linarith
  · have := mix_re_bound μ ν (-u.re) ρ.re hμ hν hs ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    simp [Complex.mul_re]; constructor <;> linarith
  · exact fun h => pab (by linear_combination h)
  · exact fun h => pca (by linear_combination h)
  · exact fun h => pcb (by linear_combination h)

end QOU.Core.BraidHomotopyPositions
