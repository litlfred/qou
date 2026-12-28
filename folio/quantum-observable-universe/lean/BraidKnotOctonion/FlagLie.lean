import BraidKnotOctonion.FlagSpecialUnitary

/-!
# The Lie algebra of `SU(3)` on `ℂ³`

`SU(3)` is the group of the complex linear maps of `ℂ³` that preserve the hermitian form and the
determinant (`exists_lin`). An infinitesimal symmetry (`IsInfSym`) has eight real coordinates. Six
of them are the entries below the diagonal, which are the tangent vector at the base point of the
flag manifold, and the other two are the coordinates of the diagonal torus.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open MathlibExt.FlagFrame

/-- The basis vectors of `ℂ³`. -/
def b0 : C3 := ![1, 0, 0]

@[inherit_doc b0] def b1 : C3 := ![0, 1, 0]

@[inherit_doc b0] def b2 : C3 := ![0, 0, 1]

/-- The hermitian form. -/
noncomputable def her (x y : C3) : ℂ := dotProduct x (star y)

/-- The determinant of three vectors. -/
noncomputable def vol (x y z : C3) : ℂ := dotProduct (crossProduct x y) z

theorem her_eq (x y : C3) : her x y = x 0 * star (y 0) + x 1 * star (y 1) + x 2 * star (y 2) :=
  dot3 _ _

theorem vol_eq (x y z : C3) : vol x y z = (x 1 * y 2 - x 2 * y 1) * z 0 +
    (x 2 * y 0 - x 0 * y 2) * z 1 + (x 0 * y 1 - x 1 * y 0) * z 2 := by
  rw [vol, dot3, cross0, cross1, cross2]

theorem vec3_eq (x : C3) : x = x 0 • b0 + x 1 • b1 + x 2 • b2 := by
  refine funext3 ?_ ?_ ?_ <;> simp [b0, b1, b2]

/-- **`SU(3)` is the group of the linear maps that preserve the hermitian form and the
determinant.** -/
theorem exists_lin {B : C3 →ₗ[ℂ] C3} (h1 : ∀ x y, her (B x) (B y) = her x y)
    (h2 : ∀ x y z, vol (B x) (B y) (B z) = vol x y z) : ∃ g : SU 3, lin g = B := by
  let A : Fin 3 → Fin 3 → ℂ := fun i => ![B b0 i, B b1 i, B b2 i]
  have k (x y : C3) := (her_eq _ _).symm.trans (h1 x y)
  have hA : A ∈ SU 3 := by
    refine (mem_iff _).2 ⟨?_, ?_⟩
    · funext i j
      change ∑ k, star (A k i) * A k j = _
      rw [Fin.sum_univ_three]
      fin_cases i <;> fin_cases j <;> simp only [A] <;>
        [have := k b0 b0; have := k b1 b0; have := k b2 b0; have := k b0 b1; have := k b1 b1;
          have := k b2 b1; have := k b0 b2; have := k b1 b2; have := k b2 b2] <;>
        simp [her_eq, b0, b1, b2] at this ⊢ <;> linear_combination this
    · have := h2 b0 b1 b2
      rw [vol_eq] at this
      simp only [A]
      simp [vol_eq, b0, b1, b2] at this ⊢
      linear_combination this
  refine ⟨⟨A, hA⟩, LinearMap.ext fun x => ?_⟩
  conv_rhs => rw [vec3_eq x]
  simp only [map_add, map_smul]
  funext i
  rw [lin_apply]
  change B b0 i * x 0 + B b1 i * x 1 + B b2 i * x 2 =
    x 0 * B b0 i + x 1 * B b1 i + x 2 * B b2 i
  ring

/-! ## The infinitesimal symmetries -/

/-- An infinitesimal symmetry of the hermitian form and the determinant. -/
structure IsInfSym (a : C3 →ₗ[ℂ] C3) : Prop where
  skew : ∀ x y, her (a x) y + her x (a y) = 0
  trace : ∀ x y z, vol (a x) y z + vol x (a y) z + vol x y (a z) = 0

/-- The infinitesimal symmetry with given coordinates. -/
def infSym (x y : ℝ) (p q r : ℂ) : C3 →ₗ[ℂ] C3 where
  toFun v := ![x * Complex.I * v 0 - star p * v 1 - star q * v 2,
    p * v 0 + y * Complex.I * v 1 - star r * v 2,
    q * v 0 + r * v 1 - (x + y) * Complex.I * v 2]
  map_add' v w := by refine funext3 ?_ ?_ ?_ <;> simp <;> ring
  map_smul' c v := by refine funext3 ?_ ?_ ?_ <;> simp <;> ring

theorem isInfSym_infSym (x y : ℝ) (p q r : ℂ) : IsInfSym (infSym x y p q r) where
  skew v w := by simp [infSym, her_eq]; ring
  trace u v w := by simp [infSym, vol_eq]; ring

/-- **An infinitesimal symmetry has eight real coordinates.** -/
theorem IsInfSym.eq_infSym {a : C3 →ₗ[ℂ] C3} (h : IsInfSym a) :
    a = infSym (a b0 0).im (a b1 1).im (a b0 1) (a b0 2) (a b1 2) := by
  have k (x y : C3) := h.skew x y
  simp only [her_eq] at k
  have k00 := k b0 b0
  have k11 := k b1 b1
  have k10 := k b1 b0
  have k20 := k b2 b0
  have k21 := k b2 b1
  have t := h.trace b0 b1 b2
  simp [vol_eq, b0, b1, b2] at k00 k11 k10 k20 k21 t
  have im (z : ℂ) (hz : z + (starRingEnd ℂ) z = 0) : (z.im : ℂ) * Complex.I = z := by
    refine Complex.ext ?_ ?_ <;> have := congrArg Complex.re hz <;> simp at this ⊢
    linarith
  have m0 := im _ k00
  have m1 := im _ k11
  have e : b0 = ![1, 0, 0] := rfl
  have e' : b1 = ![0, 1, 0] := rfl
  have e'' : b2 = ![0, 0, 1] := rfl
  rw [← e] at m0 k10 k20 t
  rw [← e'] at m1 k10 k21 t
  rw [← e''] at k20 k21 t
  refine LinearMap.ext fun x => ?_
  conv_lhs => rw [vec3_eq x]
  simp only [map_add, map_smul]
  refine funext3 ?_ ?_ ?_
  · change x 0 * a b0 0 + x 1 * a b1 0 + x 2 * a b2 0 = (a b0 0).im * Complex.I * x 0 -
      starRingEnd ℂ (a b0 1) * x 1 - starRingEnd ℂ (a b0 2) * x 2
    rw [m0]
    linear_combination x 1 * k10 + x 2 * k20
  · change x 0 * a b0 1 + x 1 * a b1 1 + x 2 * a b2 1 = a b0 1 * x 0 +
      (a b1 1).im * Complex.I * x 1 - starRingEnd ℂ (a b1 2) * x 2
    rw [m1]
    linear_combination x 2 * k21
  · change x 0 * a b0 2 + x 1 * a b1 2 + x 2 * a b2 2 = a b0 2 * x 0 + a b1 2 * x 1 -
      ((a b0 0).im + (a b1 1).im) * Complex.I * x 2
    linear_combination x 2 * t + x 2 * m0 + x 2 * m1

theorem infSym_b0 (x y : ℝ) (p q r : ℂ) : infSym x y p q r b0 = ![x * Complex.I, p, q] := by
  refine funext3 ?_ ?_ ?_ <;> simp [infSym, b0]

theorem infSym_b1 (x y : ℝ) (p q r : ℂ) :
    infSym x y p q r b1 = ![-star p, y * Complex.I, r] := by
  refine funext3 ?_ ?_ ?_ <;> simp [infSym, b1]

theorem infSym_b2 (x y : ℝ) (p q r : ℂ) :
    infSym x y p q r b2 = ![-star q, -star r, -((x + y) * Complex.I)] := by
  refine funext3 ?_ ?_ ?_ <;> simp [infSym, b2]

/-- **An infinitesimal symmetry that is zero to first order at the base point is zero.** -/
theorem IsInfSym.eq_zero {a : C3 →ₗ[ℂ] C3} (h : IsInfSym a) (h1 : a b0 1 = 0) (h2 : a b0 2 = 0)
    (h3 : a b2 1 = 0) (hw : ∀ w : C3, a (dP w) 1 = a b0 0 * w 0 ∧ a (dP w) 2 = a b0 0 * w 1) :
    a = 0 := by
  have h4 := h.eq_infSym
  rw [h1, h2] at h4
  generalize (a b0 0).im = x at h4
  generalize (a b1 1).im = y at h4
  generalize a b1 2 = r at h4
  subst h4
  have r0 : r = 0 := by
    rw [infSym_b2] at h3
    exact star_eq_zero.mp (neg_eq_zero.mp h3)
  subst r0
  have m1 := (hw ![1, 0, 0]).1
  have m2 := (hw ![0, 1, 0]).2
  have j1 : dP ![(1 : ℂ), 0, 0] = b1 := funext3 rfl rfl rfl
  have j2 : dP ![(0 : ℂ), 1, 0] = b2 := funext3 rfl rfl rfl
  rw [j1, infSym_b1, infSym_b0] at m1
  rw [j2, infSym_b2, infSym_b0] at m2
  have k1 := congrArg Complex.im m1
  have k2 := congrArg Complex.im m2
  simp at k1 k2
  have x0 : x = 0 := by linarith
  have y0 : y = 0 := by linarith
  subst x0 y0
  refine LinearMap.ext fun v => ?_
  refine funext3 ?_ ?_ ?_ <;> simp [infSym]

theorem her_add_left (x y z : C3) : her (x + y) z = her x z + her y z := by
  simp only [her_eq, Pi.add_apply]; ring

theorem her_add_right (x y z : C3) : her x (y + z) = her x y + her x z := by
  simp only [her_eq, Pi.add_apply, star_add]; ring

theorem her_smul_left (c : ℝ) (x y : C3) : her (c • x) y = c • her x y := by
  simp only [her_eq, Pi.smul_apply, Complex.real_smul]; ring

theorem her_smul_right (c : ℝ) (x y : C3) : her x (c • y) = c • her x y := by
  simp only [her_eq, Pi.smul_apply, Complex.real_smul, star_mul',
    show star (c : ℂ) = c from Complex.conj_ofReal c]
  ring

theorem ptP_zero : ptP (0 : C3) = b0 := funext3 rfl rfl rfl

theorem ptQ_zero : ptQ (0 : C3) = b2 := by
  refine funext3 ?_ ?_ ?_ <;> simp [ptQ, b2]

end QOU.Eightfold.ButruilleNK.Flag
