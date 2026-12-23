import QOU.Core.AngledGluingPenner
import QOU.Transcendental.HyperbolicVolume.Angled.Lengths
import QOU.Transcendental.HyperbolicVolume.Angled.Critical
import QOU.Transcendental.HyperbolicVolume.Angled.Rotation

/-!
# The vertex links of an angle structure as a flat surface

If the triangles of the vertex links of an angle structure can be scaled to fit together, they form
a flat triangulated surface with total angle `2π` at every vertex.

Archimedean step: T3 linkOfGluing
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n}

/-- The flag of the edge at a corner. -/
def cornerFlag (e : Side n) : Flag n :=
  (e.1, rotFace e.2.1 e.2.2, rotFace e.2.1 (rotFace e.2.1 e.2.2))

theorem edgeKey_cornerFlag {e : Side n} (he : e.2.1 ≠ e.2.2) :
    edgeKey (cornerFlag e) = sideKey e := by
  have : ∀ v k, v ≠ k → edgeLabel (rotFace v k) (rotFace v (rotFace v k)) = edgeLabel v k := by
    decide
  exact Prod.ext rfl (this _ _ he)

private theorem rotFace_odd_aux : ∀ a b c d : Fin 4, inversions ![a, b, c, d] % 2 = 1 →
    Function.Injective ![a, b, c, d] → ∀ v k, v ≠ k →
      rotFace (![a, b, c, d] v) (![a, b, c, d] k) =
        ![a, b, c, d] (rotFace v (rotFace v k)) := by decide +kernel

/-- An odd correspondence of vertices reverses the order of the sides. -/
theorem rotFace_perm (h : G.WellFormed) (i : Fin n) (f v k : Fin 4) (hv : v ≠ k) :
    rotFace (G.perm i f v) (G.perm i f k) = G.perm i f (rotFace v (rotFace v k)) := by
  have e : G.perm i f = ![G.perm i f 0, G.perm i f 1, G.perm i f 2, G.perm i f 3] := by
    ext x
    fin_cases x <;> rfl
  have h1 := h.2.2.2.2 i f
  have h2 := perm_injective h i f
  rw [e] at h1 h2 ⊢
  exact rotFace_odd_aux _ _ _ _ h1 h2 v k hv

theorem cornerFlag_around (h : G.WellFormed) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    cornerFlag (rot (cross G (rot e))) = G.next (cornerFlag e) := by
  have h1 := rot_ne he
  have h2 := rot_ne h1
  simp only [rot] at h1 h2
  simp only [cornerFlag, rot, cross, Gluing.next]
  rw [rotFace_perm h _ _ _ _ h1, rotFace_rotFace_rotFace, rotFace_perm h _ _ _ _ he,
    rotFace_perm h _ _ _ _ h2, rotFace_rotFace_rotFace]

theorem cornerFlag_injective : Function.Injective fun e : ProperSide n => cornerFlag e.1 := by
  have : ∀ v k v' k', v ≠ k → v' ≠ k' → rotFace v k = rotFace v' k' →
      rotFace v (rotFace v k) = rotFace v' (rotFace v' k') → v = v' ∧ k = k' := by decide
  rintro ⟨⟨i, v, k⟩, h⟩ ⟨⟨i', v', k'⟩, h'⟩ e
  simp only [cornerFlag, Prod.mk.injEq] at e
  obtain ⟨rfl, e1, e2⟩ := e
  obtain ⟨rfl, rfl⟩ := this _ _ _ _ h h' e1 e2
  rfl

/-- The next corner at the same vertex of the links. -/
def aroundSide (h : G.WellFormed) (e : ProperSide n) : ProperSide n :=
  ⟨rot (cross G (rot e.1)), rot_ne (cross_ne h (rot_ne e.2))⟩

theorem cornerFlag_iterate (h : G.WellFormed) (e : ProperSide n) (j : ℕ) :
    cornerFlag ((aroundSide h)^[j] e).1 = G.next^[j] (cornerFlag e.1) :=
  (Function.Semiconj.iterate_right (f := fun e : ProperSide n => cornerFlag e.1)
    (fun e => cornerFlag_around h e.2) j) e

theorem minimalPeriod_aroundSide (h : G.WellFormed) (e : ProperSide n) :
    Function.minimalPeriod (aroundSide h) e = Function.minimalPeriod G.next (cornerFlag e.1) :=
  minimalPeriod_eq_of_injective cornerFlag_injective (fun e => cornerFlag_around h e.2) e

/-- A sum around an edge is a sum around a vertex of the links. -/
theorem edgeSum_cornerFlag {M : Type*} [AddCommGroup M] (h : G.WellFormed)
    (x : Fin n × Fin 3 → M) (e : ProperSide n) : edgeSum G x (cornerFlag e.1) =
      ∑ j ∈ Finset.range (Function.minimalPeriod (aroundSide h) e),
        x (sideKey ((aroundSide h)^[j] e).1) := by
  rw [edgeSum, cycleSum_eq_sum_range, minimalPeriod_aroundSide]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← cornerFlag_iterate h, edgeKey_cornerFlag ((aroundSide h)^[j] e).2]

/-- The direction of a side, when the side with label `0` has direction `1`. -/
noncomputable def direction (p : Fin n × Fin 3 → ℝ) (x : Fin n × Fin 3) : ℂ :=
  ![1, Complex.exp (((-(p (x.1, 0) + p (x.1, 1)) : ℝ) : ℂ) * Complex.I),
    -Complex.exp (((-p (x.1, 1) : ℝ) : ℂ) * Complex.I)] x.2

theorem sideKey_rot {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    sideKey (rot d) = ((sideKey d).1, (sideKey d).2 + 2) := by
  have : ∀ v k, v ≠ k → edgeLabel v (rotFace v k) = edgeLabel v k + 2 := by decide
  exact Prod.ext rfl (this _ _ hd)

theorem sideKey_rot_rot {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    sideKey (rot (rot d)) = ((sideKey d).1, (sideKey d).2 + 1) := by
  have : ∀ v k, v ≠ k → edgeLabel v (rotFace v (rotFace v k)) = edgeLabel v k + 1 := by decide
  exact Prod.ext rfl (this _ _ hd)

variable {p : Fin n × Fin 3 → ℝ}

theorem direction_add_two (hp : IsAngled G Real.pi p) (x : Fin n × Fin 3) :
    direction p (x.1, x.2 + 2) =
      -(direction p x * Complex.exp (-(p (x.1, x.2 + 1) * Complex.I))) := by
  obtain ⟨i, c⟩ := x
  have h := hp.tet i
  rw [Fin.sum_univ_three] at h
  fin_cases c
  · simp [direction]
  · change direction p (i, 0) = -(direction p (i, 1) * Complex.exp (-(p (i, 2) * Complex.I)))
    simp only [direction, Matrix.cons_val_zero, Matrix.cons_val_one]
    rw [← Complex.exp_add, ← neg_mul, ← add_mul, ← Complex.ofReal_neg, ← Complex.ofReal_add,
      show -(p (i, 0) + p (i, 1)) + -p (i, 2) = -Real.pi by linarith, Complex.ofReal_neg, neg_mul,
      Complex.exp_neg, Complex.exp_pi_mul_I]
    norm_num
  · change direction p (i, 1) = -(direction p (i, 2) * Complex.exp (-(p (i, 0) * Complex.I)))
    simp only [direction, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, neg_mul, neg_neg]
    rw [← Complex.exp_add]
    push_cast
    ring_nf

theorem sum_sin_direction (hp : IsAngled G Real.pi p) (i : Fin n) :
    ∑ c, (Real.sin (p (i, c)) : ℂ) * direction p (i, c) = 0 := by
  have h := hp.tet i
  rw [Fin.sum_univ_three] at h ⊢
  have e : Real.sin (p (i, 2)) = Real.sin (p (i, 0) + p (i, 1)) := by
    rw [← Real.sin_pi_sub]
    congr 1
    linarith
  have hs := Real.sin_sq_add_cos_sq (p (i, 1))
  rw [e]
  simp only [direction, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons]
  apply Complex.ext
  · simp [-Complex.ofReal_neg, -Complex.ofReal_add, Complex.exp_ofReal_mul_I_re,
      Complex.exp_ofReal_mul_I_im, -Complex.ofReal_sin, -neg_add_rev]
    rw [Real.sin_add, Real.cos_add]
    linear_combination (-Real.sin (p (i, 0))) * hs
  · simp [-Complex.ofReal_neg, -Complex.ofReal_add, Complex.exp_ofReal_mul_I_re,
      Complex.exp_ofReal_mul_I_im, -Complex.ofReal_sin, -neg_add_rev]
    ring

/-- The logarithm of the sine of an angle. -/
noncomputable def logSin (p : Fin n × Fin 3 → ℝ) (x : Fin n × Fin 3) : ℝ :=
  Real.log (Real.sin (p x))

/-- **The vertex links of an angle structure whose triangles fit together.** -/
noncomputable def linkOfGluing (h : G.WellFormed) (hp : IsAngled G Real.pi p) (m : Side n → ℝ)
    (h1 : ∀ d, m (rot d) = m d) (h2 : ∀ d : Side n, d.2.1 ≠ d.2.2 →
      m (cross G d) + logSin p (sideKey (cross G d)) = m d + logSin p (sideKey d)) :
    FlatLink (ProperSide n) where
  rot d := ⟨rot d.1, rot_ne d.2⟩
  cross d := ⟨cross G d.1, cross_ne h d.2⟩
  p d := p (sideKey d.1)
  r d := Real.exp (m d.1 + logSin p (sideKey d.1))
  ν d := direction p (sideKey d.1)
  rot_rot_rot d := Subtype.ext (rot_rot_rot d.1)
  rot_ne d e := by
    have : ∀ v k, v ≠ k → rotFace v k ≠ k := by decide
    exact this _ _ d.2 (congrArg (fun d : ProperSide n => d.1.2.2) e)
  cross_cross d := Subtype.ext (cross_cross h d.1)
  cross_ne d e := by
    have e : cross G d.1 = d.1 := congrArg Subtype.val e
    have e1 : (G.partner d.1.1 d.1.2.2).1 = d.1.1 := congrArg (fun d : Side n => d.1) e
    have e2 := congrArg (fun d : Side n => d.2.2) e
    exact h.1 _ _ (Prod.ext e1 ((h.2.2.1 _ _).symm.trans e2))
  p_pos d := hp.pos _ _
  p_sum d := by
    simp only [sideKey_rot_rot d.2, sideKey_rot d.2]
    have := hp.tet (sideKey d.1).1
    rw [Fin.sum_univ_three] at this
    generalize sideKey d.1 = x at *
    obtain ⟨i, c⟩ := x
    simp only at this
    fin_cases c <;> simp <;> linarith
  r_pos d := Real.exp_pos _
  r_cross d := by rw [h2 d.1 d.2]
  ν_norm d := by
    generalize sideKey d.1 = x
    obtain ⟨i, c⟩ := x
    fin_cases c <;> simp [direction, -Complex.ofReal_neg, -Complex.ofReal_add,
      Complex.norm_exp_ofReal_mul_I]
  ν_rot d := by
    simp only [sideKey_rot_rot d.2, sideKey_rot d.2]
    exact direction_add_two hp _
  closed d := by
    have e : ∀ x, Real.exp (m d.1 + logSin p x) = Real.exp (m d.1) * Real.sin (p x) := fun x => by
      rw [Real.exp_add, logSin, Real.exp_log (sin_angle_pos hp x)]
    simp only [h1, e, sideKey_rot_rot d.2, sideKey_rot d.2]
    have := sum_sin_direction hp (sideKey d.1).1
    rw [Fin.sum_univ_three] at this
    generalize sideKey d.1 = x at *
    obtain ⟨i, c⟩ := x
    simp only [Complex.ofReal_mul]
    fin_cases c <;> simp [-Complex.ofReal_sin, -Complex.ofReal_exp] <;>
      linear_combination ((Real.exp (m d.1) : ℝ) : ℂ) * this
  angle e := by
    rw [← hp.edge (cornerFlag e.1) (by
      have : ∀ v k, v ≠ k → rotFace v k ≠ rotFace v (rotFace v k) := by decide
      exact this _ _ e.2), edgeSum_cornerFlag h]
    rfl

end QOU.HyperbolicVolume.Angled
