import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin
import QOU.BraidsAndKnots.NeumannFrames.SameFrame

/-!
# The mirror image of hyperbolic space on frames

The reflection `(x, y, t) ↦ (x, -y, t)` of `ℍ³` reverses the orientation. It carries the action of `g ∈ SL(2, ℂ)` to the action of the
complex conjugate of `g`. The frame of `g` goes to the frame of the conjugate, with the sign of the third vector changed.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

/-- The entrywise complex conjugate, as a function. -/
noncomputable def barFun (g : SL2C) : SL2C := slMk (star (g 0 0)) (star (g 0 1)) (star (g 1 0)) (star (g 1 1)) (by
  rw [← star_mul', ← star_mul', ← star_sub, sl_det, star_one])

theorem barFun_entry (g : SL2C) (i j : Fin 2) : barFun g i j = star (g i j) := by
  obtain ⟨a, b, c, d⟩ := slMk_entries (star (g 0 0)) (star (g 0 1)) (star (g 1 0)) (star (g 1 1)) (by
    rw [← star_mul', ← star_mul', ← star_sub, sl_det, star_one])
  fin_cases i <;> fin_cases j
  exacts [a, b, c, d]

theorem barFun_barFun (g : SL2C) : barFun (barFun g) = g := sl_ext fun i j => by rw [barFun_entry, barFun_entry, star_star]

/-- **Entrywise complex conjugation** of `SL(2, ℂ)`. -/
noncomputable def bar : SL2C ≃* SL2C where
  toFun := barFun
  invFun := barFun
  left_inv := barFun_barFun
  right_inv := barFun_barFun
  map_mul' g h := sl_ext fun i j => by simp only [barFun_entry, mul_entry, star_add, star_mul']

theorem bar_entry (g : SL2C) (i j : Fin 2) : bar g i j = star (g i j) := barFun_entry g i j

theorem bar_bar (g : SL2C) : bar (bar g) = g := barFun_barFun g

theorem bar_neg (g : SL2C) : bar (-g) = -bar g := sl_ext fun i j => by
  have hn : ∀ (g : SL2C) i j, (-g) i j = -(g i j) := fun g i j => by simp
  rw [bar_entry, hn, hn, bar_entry, star_neg]

theorem bar_slMk (a b c d : ℂ) (h : a * d - b * c = 1) (h' : star a * star d - star b * star c = 1) :
    bar (slMk a b c d h) = slMk (star a) (star b) (star c) (star d) h' := sl_ext fun i j => by
  obtain ⟨a1, a2, a3, a4⟩ := slMk_entries a b c d h
  obtain ⟨b1, b2, b3, b4⟩ := slMk_entries _ _ _ _ h'
  rw [bar_entry]
  fin_cases i <;> fin_cases j
  exacts [(congrArg star a1).trans b1.symm, (congrArg star a2).trans b2.symm, (congrArg star a3).trans b3.symm, (congrArg star a4).trans b4.symm]

theorem SameFrame.bar {g g' : SL2C} (h : SameFrame g g') : SameFrame (bar g) (bar g') :=
  h.imp (fun h => by rw [h]) fun h => by rw [h, bar_neg]

theorem bar_rotation (u : Circle) : bar (rotation u) = rotation u⁻¹ := sl_ext fun i j => by
  have aux : ∀ u : Circle, (u : ℂ) * star (u : ℂ) - 0 * 0 = 1 := fun u => by
    have := Complex.mul_conj (u : ℂ)
    simp [this, Complex.normSq_eq_norm_sq]
  obtain ⟨a1, a2, a3, a4⟩ := slMk_entries (u : ℂ) 0 0 (star (u : ℂ)) (aux u)
  obtain ⟨b1, b2, b3, b4⟩ := slMk_entries ((u⁻¹ : Circle) : ℂ) 0 0 (star ((u⁻¹ : Circle) : ℂ)) (aux u⁻¹)
  have h : star (u : ℂ) = ((u⁻¹ : Circle) : ℂ) := (Circle.coe_inv_eq_conj u).symm
  rw [bar_entry]
  fin_cases i <;> fin_cases j
  exacts [(congrArg star a1).trans (h.trans b1.symm), (congrArg star a2).trans ((star_zero ℂ).trans b2.symm),
    (congrArg star a3).trans ((star_zero ℂ).trans b3.symm), (congrArg star a4).trans ((congrArg star h).trans b4.symm)]

theorem star_cosh_half (r : ℝ) : star (Complex.cosh ((r : ℂ) / 2)) = Complex.cosh (r / 2) := by
  rw [Complex.star_def, ← Complex.cosh_conj, map_div₀, Complex.conj_ofReal, Complex.conj_ofNat]

theorem star_sinh_half (r : ℝ) : star (Complex.sinh ((r : ℂ) / 2)) = Complex.sinh (r / 2) := by
  rw [Complex.star_def, ← Complex.sinh_conj, map_div₀, Complex.conj_ofReal, Complex.conj_ofNat]

theorem bar_boost₂ (r : ℝ) : bar (boost₂ r) = boost₂ r := sl_ext fun i j => by
  have h1 := star_cosh_half r
  have h2 := star_sinh_half r
  rw [bar_entry]
  obtain ⟨a1, a2, a3, a4⟩ := slMk_entries (Complex.cosh ((r : ℂ) / 2)) (Complex.sinh (r / 2)) (Complex.sinh (r / 2)) (Complex.cosh (r / 2)) (by
    linear_combination Complex.cosh_sq_sub_sinh_sq (r / 2 : ℂ))
  fin_cases i <;> fin_cases j
  exacts [(congrArg star a1).trans (h1.trans a1.symm), (congrArg star a2).trans (h2.trans a2.symm), (congrArg star a3).trans (h2.trans a3.symm),
    (congrArg star a4).trans (h1.trans a4.symm)]

theorem bar_boost₃ (r : ℝ) : bar (boost₃ r) = boost₃ (-r) := sl_ext fun i j => by
  have h1 : star (Complex.cosh ((r : ℂ) / 2)) = Complex.cosh ((-r : ℝ) / 2) := by
    rw [star_cosh_half, Complex.ofReal_neg, neg_div, Complex.cosh_neg]
  have h2 : star (Complex.I * Complex.sinh ((r : ℂ) / 2)) = Complex.I * Complex.sinh ((-r : ℝ) / 2) := by
    rw [star_mul', star_sinh_half, Complex.ofReal_neg, neg_div, Complex.sinh_neg, show star Complex.I = -Complex.I from Complex.conj_I]; ring
  have h3 : star (-(Complex.I * Complex.sinh ((r : ℂ) / 2))) = -(Complex.I * Complex.sinh ((-r : ℝ) / 2)) := by rw [star_neg, h2]
  rw [bar_entry]
  have aux := fun r : ℝ => slMk_entries (Complex.cosh ((r : ℂ) / 2)) (Complex.I * Complex.sinh (r / 2)) (-(Complex.I * Complex.sinh (r / 2)))
    (Complex.cosh (r / 2)) (by linear_combination Complex.cosh_sq_sub_sinh_sq (r / 2 : ℂ) + Complex.sinh (r / 2) ^ 2 * Complex.I_sq)
  obtain ⟨a1, a2, a3, a4⟩ := aux r
  obtain ⟨b1, b2, b3, b4⟩ := aux (-r)
  fin_cases i <;> fin_cases j
  exacts [(congrArg star a1).trans (h1.trans b1.symm), (congrArg star a2).trans (h2.trans b2.symm), (congrArg star a3).trans (h3.trans b3.symm),
    (congrArg star a4).trans (h1.trans b4.symm)]

/-- The conjugate of an upper triangular element with a real diagonal. -/
theorem bar_upper (r x y : ℝ) (h : ∀ y : ℝ, (r : ℂ) * (1 / r) - (x + y * Complex.I) / r * 0 = 1) :
    bar (slMk (r : ℂ) ((x + y * Complex.I) / r) 0 (1 / r) (h y)) = slMk (r : ℂ) ((x + (-y : ℝ) * Complex.I) / r) 0 (1 / r) (h (-y)) :=
  sl_ext fun i j => by
    obtain ⟨a1, a2, a3, a4⟩ := slMk_entries (r : ℂ) ((x + y * Complex.I) / r) 0 (1 / r) (h y)
    obtain ⟨b1, b2, b3, b4⟩ := slMk_entries (r : ℂ) ((x + (-y : ℝ) * Complex.I) / r) 0 (1 / r) (h (-y))
    rw [bar_entry]
    fin_cases i <;> fin_cases j
    exacts [(congrArg star a1).trans (Eq.trans (by simp) b1.symm), (congrArg star a2).trans (Eq.trans (by simp) b2.symm),
      (congrArg star a3).trans (Eq.trans (by simp) b3.symm), (congrArg star a4).trans (Eq.trans (by simp) b4.symm)]

theorem bar_linearFrame (x y t : ℝ) (ht : 0 < t) : bar (linearFrame x y t ht) = linearFrame x (-y) t ht :=
  bar_upper _ x y fun _ => by
    rw [mul_zero, sub_zero]
    exact mul_one_div_cancel (by exact_mod_cast (Real.sqrt_pos.2 ht).ne')

/-- **The reflection** `(x, y, t) ↦ (x, -y, t)`. -/
def mirror (p : Fin 3 → ℝ) : Fin 3 → ℝ := ![p 0, -p 1, p 2]

theorem mirror_mirror (p : Fin 3 → ℝ) : mirror (mirror p) = p := by
  funext i; fin_cases i <;> simp [mirror]

theorem mirror_mem_iff (p : Fin 3 → ℝ) : mirror p ∈ upperHalfSpace ↔ p ∈ upperHalfSpace := Iff.rfl

theorem bar_smul_origin (g : SL2C) : bar g • origin = mirror (g • origin) := by
  rw [smul_origin, smul_origin]
  funext i
  fin_cases i
  · simp [rowNorm, originNum, mirror, bar_entry]
  · simp [rowNorm, originNum, mirror, bar_entry]; ring
  · simp [rowNorm, originNum, mirror, bar_entry]

theorem exists_smul_origin {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : ∃ g : SL2C, g • origin = p := by
  have ht : 0 < p 2 := hp
  obtain ⟨r, hr⟩ := Real.isSquare_iff.2 ht.le
  have h0 : r ≠ 0 := fun h => ht.ne' (by rw [hr, h, zero_mul])
  have hs : (r : ℂ) ≠ 0 := by exact_mod_cast h0
  have hd : (r : ℂ) * (1 / r) - (p 0 + p 1 * Complex.I) / r * 0 = 1 := by rw [mul_zero, sub_zero, mul_one_div_cancel hs]
  refine ⟨slMk (r : ℂ) ((p 0 + p 1 * Complex.I) / r) 0 (1 / r) hd, ?_⟩
  obtain ⟨a1, a2, a3, a4⟩ := slMk_entries (r : ℂ) ((p 0 + p 1 * Complex.I) / r) 0 (1 / r) hd
  have e4 : (1 / (r : ℂ)) = ((1 / r : ℝ) : ℂ) := by push_cast; rfl
  have e2 : ((p 0 : ℂ) + p 1 * Complex.I) / r = ((p 0 / r : ℝ) : ℂ) + ((p 1 / r : ℝ) : ℂ) * Complex.I := by push_cast; ring
  rw [smul_origin, rowNorm, originNum, a1, a2, a3, a4, e2, e4]
  have hn : (r⁻¹) ^ 2 = (p 2)⁻¹ := by rw [hr, inv_pow, sq]
  have hm : ∀ x : ℝ, p 2 * (x / r * r⁻¹) = x := fun x => by
    rw [div_eq_mul_inv, mul_assoc, ← sq, hn, mul_comm x, mul_inv_cancel_left₀ ht.ne']
  funext i
  fin_cases i
  · simp [hn, hm]
  · simp [hn, hm]
  · simp [hn]

/-- **The reflection carries the action of `g` to the action of its complex conjugate.** -/
theorem mirror_smul (g : SL2C) (p : Fin 3 → ℝ) : mirror (g • p) = bar g • mirror p := by
  by_cases hp : p ∈ upperHalfSpace
  · obtain ⟨k, rfl⟩ := exists_smul_origin hp
    rw [← mul_smul, ← bar_smul_origin, ← bar_smul_origin, ← mul_smul, map_mul]
  · exact (congrArg mirror (mobiusSMul_of_not_mem hp)).trans (mobiusSMul_of_not_mem (g := bar g) (p := mirror p) hp).symm

end QOU.HyperbolicVolume.Neumann
