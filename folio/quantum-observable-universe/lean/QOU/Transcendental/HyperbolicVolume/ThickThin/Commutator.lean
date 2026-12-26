import QOU.Transcendental.HyperbolicVolume.ThickThin.DevBasePt

/-!
# Commutators of elements near the identity are nearer to it

Archimedean step: T3 devE_commutator_lt
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

/-- **Commutators contract near the identity:** if `devE g` and `devE h` are at most `1/100` and `g ≠ 1`, then the
commutator of `g` and `h` is nearer to the identity than `g`. -/
theorem devE_commutator_lt {g h : SL2} (h1 : g ≠ 1) (hg : devE (ent g) ≤ 1 / 100)
    (hh : devE (ent h) ≤ 1 / 100) : devE (ent (g * h * g⁻¹ * h⁻¹)) < devE (ent g) := by
  -- sums of squares of entries
  have cs : ∀ x y z w : ℂ, ‖x * y + z * w‖ ^ 2 ≤ (‖x‖ ^ 2 + ‖z‖ ^ 2) * (‖y‖ ^ 2 + ‖w‖ ^ 2) := fun x y z w => by
    have h1 : ‖x * y + z * w‖ ≤ ‖x‖ * ‖y‖ + ‖z‖ * ‖w‖ := by
      simpa only [norm_mul] using norm_add_le (x * y) (z * w)
    have h2 := pow_le_pow_left₀ (norm_nonneg _) h1 2
    nlinarith [sq_nonneg (‖x‖ * ‖w‖ - ‖z‖ * ‖y‖)]
  have two : ∀ x y : ℂ, ‖x + y‖ ^ 2 ≤ 2 * ‖x‖ ^ 2 + 2 * ‖y‖ ^ 2 := fun x y => by
    have h2 := pow_le_pow_left₀ (norm_nonneg _) (norm_add_le x y) 2
    nlinarith [sq_nonneg (‖x‖ - ‖y‖)]
  let S : Mat2 ℂ → ℝ := fun m => ‖e00 m‖ ^ 2 + ‖e01 m‖ ^ 2 + ‖e10 m‖ ^ 2 + ‖e11 m‖ ^ 2
  have hS0 : ∀ m, 0 ≤ S m := fun m => by positivity
  have hmul : ∀ m n : Mat2 ℂ, S (m * n) ≤ S m * S n := fun m n => by
    have a := cs (e00 m) (e00 n) (e01 m) (e10 n)
    have b := cs (e00 m) (e01 n) (e01 m) (e11 n)
    have c := cs (e10 m) (e00 n) (e11 m) (e10 n)
    have d := cs (e10 m) (e01 n) (e11 m) (e11 n)
    simp only [S, e00_mul, e01_mul, e10_mul, e11_mul]
    linarith
  -- subtract the identity
  let X : Mat2 ℂ → Mat2 ℂ := fun m => ofE (e00 m - 1) (e01 m) (e10 m) (e11 m - 1)
  have hX : ∀ m, S (X m) = devE m := fun m => rfl
  have hSX : ∀ m, S m ≤ 4 + 2 * devE m := fun m => by
    have a := two (e00 m - 1) 1
    have b := two (e11 m - 1) 1
    rw [sub_add_cancel, norm_one] at a b
    have := sq_nonneg ‖e01 m‖
    have := sq_nonneg ‖e10 m‖
    simp only [S, devE]; linarith
  let g' := ent g
  let h' := ent h
  -- `[g, h] - 1 = (g h - h g) (h g)⁻¹`, and `g h - h g` is the commutator of `g - 1` and `h - 1`
  let M : Mat2 ℂ := ofE (e00 (X g' * X h') + -e00 (X h' * X g')) (e01 (X g' * X h') + -e01 (X h' * X g'))
    (e10 (X g' * X h') + -e10 (X h' * X g')) (e11 (X g' * X h') + -e11 (X h' * X g'))
  have hM : S M ≤ 4 * (devE g' * devE h') := by
    have a := hmul (X g') (X h')
    have b := hmul (X h') (X g')
    have c0 := two (e00 (X g' * X h')) (-e00 (X h' * X g'))
    have c1 := two (e01 (X g' * X h')) (-e01 (X h' * X g'))
    have c2 := two (e10 (X g' * X h')) (-e10 (X h' * X g'))
    have c3 := two (e11 (X g' * X h')) (-e11 (X h' * X g'))
    rw [norm_neg] at c0 c1 c2 c3
    rw [hX, hX] at a b
    simp only [S] at a b
    simp only [S, M, e00_ofE, e01_ofE, e10_ofE, e11_ofE]
    linarith
  have hN : S (ent (h * g)⁻¹) ≤ (4 + 2 * devE g') * (4 + 2 * devE h') := by
    have a : S (ent (h * g)⁻¹) = S (h' * g') := by
      simp only [S, ent_inv, adj, norm_neg]
      show _ = S (ent (h * g))
      simp only [S]; ring
    rw [a, mul_comm (4 + 2 * devE g')]
    exact (hmul _ _).trans (mul_le_mul (hSX _) (hSX _) (hS0 _) ((hS0 _).trans (hSX _)))
  have e : X (ent (g * h * g⁻¹ * h⁻¹)) = M * ent (h * g)⁻¹ := by
    have hc : ent (g * h * g⁻¹ * h⁻¹) = ent (g * h) * ent (h * g)⁻¹ := by
      rw [← ent_mul]; congr 1; group
    have hd := det_SL (h * g)
    simp only [hc]
    simp only [ent_mul, e00_mul, e01_mul, e10_mul, e11_mul] at hd
    ext <;> simp only [X, M, g', h', ent_inv, adj, ent_mul, ofE, e00_mul, e01_mul, e10_mul, e11_mul]
    · linear_combination hd
    · ring
    · ring
    · linear_combination hd
  have hpos : 0 < devE g' := by
    refine lt_of_le_of_ne (hS0 (X g')) fun h0 => h1 ?_
    have z : ∀ x : ℂ, ‖x‖ ^ 2 ≤ devE g' → x = 0 := fun x hx =>
      norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (hx.trans h0.symm.le) (sq_nonneg _)))
    have p0 := sq_nonneg ‖e00 g' - 1‖
    have p1 := sq_nonneg ‖e01 g'‖
    have p2 := sq_nonneg ‖e10 g'‖
    have p3 := sq_nonneg ‖e11 g' - 1‖
    have q0 := z (e00 g' - 1) (by simp only [devE]; linarith)
    have q1 := z (e01 g') (by simp only [devE]; linarith)
    have q2 := z (e10 g') (by simp only [devE]; linarith)
    have q3 := z (e11 g' - 1) (by simp only [devE]; linarith)
    exact SL_ext (sub_eq_zero.1 q0) q1 q2 (sub_eq_zero.1 q3)
  have h0 : 0 ≤ devE h' := hS0 (X h')
  rw [← hX, e]
  calc S (M * ent (h * g)⁻¹) ≤ S M * S (ent (h * g)⁻¹) := hmul _ _
    _ ≤ 4 * (devE g' * devE h') * ((4 + 2 * devE g') * (4 + 2 * devE h')) :=
        mul_le_mul hM hN (hS0 _) (by positivity)
    _ ≤ 4 * (devE g' * (1 / 100)) * ((4 + 2 * (1 / 100)) * (4 + 2 * (1 / 100))) := by
        have := hpos.le
        gcongr
    _ < devE g' := by linarith

end QOU.HyperbolicVolume
