import BraidKnotOctonion.FlagSpecialUnitary

/-!
# The parameters of the invariant structures of `SU(3)/U(1)²`

The isotropy representation of the diagonal torus on the tangent space `ℂ³` of the flag manifold is
a sum of three different characters. So an invariant metric has three positive weights `x`, `y`,
`z`, and an invariant almost complex structure has three factors `p`, `q`, `r` in `{i, -i}`
(`Par`, `Par.Good`).

`par_eq`: the equations that a strict nearly Kähler structure imposes on the parameters have the
solutions `x = y = z`, `p = r = -q` only.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open MathlibExt.FlagFrame

/-- The parameters of an invariant metric and an invariant endomorphism. -/
structure Par where
  x : ℝ
  y : ℝ
  z : ℝ
  p : ℂ
  q : ℂ
  r : ℂ

/-- The conditions for an almost Hermitian structure. -/
structure Par.Good (T : Par) : Prop where
  hx : 0 < T.x
  hy : 0 < T.y
  hz : 0 < T.z
  hp : T.p = Complex.I ∨ T.p = -Complex.I
  hq : T.q = Complex.I ∨ T.q = -Complex.I
  hr : T.r = Complex.I ∨ T.r = -Complex.I

theorem sq_unit {p : ℂ} (h : p = Complex.I ∨ p = -Complex.I) :
    p * p = -1 ∧ Complex.normSq p = 1 := by
  rcases h with rfl | rfl <;> simp

theorem re_self (z : ℂ) : (z * star z).re = Complex.normSq z := by
  rw [show star z = (starRingEnd ℂ) z from rfl, Complex.mul_conj]; exact Complex.ofReal_re _

/-- The parameters of the nearly Kähler structure. -/
noncomputable def par₀ : Par := ⟨1, 1, 1, Complex.I, -Complex.I, Complex.I⟩

theorem good_par₀ : par₀.Good :=
  ⟨one_pos, one_pos, one_pos, Or.inl rfl, Or.inr rfl, Or.inl rfl⟩

/-- The product of two tangent vectors that gives the derivative of the complex structure. -/
noncomputable def crossC (X v : C3) : C3 :=
  ![-Complex.I * (X 1 * star (v 2) - v 1 * star (X 2)), Complex.I * (v 0 * X 2 - X 0 * v 2),
    -Complex.I * (star (X 0) * v 1 - star (v 0) * X 1)]

theorem crossC_add (X v w : C3) : crossC X (v + w) = crossC X v + crossC X w := by
  refine funext3 ?_ ?_ ?_ <;> simp [crossC] <;> ring

theorem crossC_anti (X v : C3) : crossC X v = -crossC v X := by
  refine funext3 ?_ ?_ ?_ <;> simp [crossC] <;> ring

theorem crossC_smul (c : ℝ) (X v : C3) : crossC X (c • v) = c • crossC X v := by
  refine funext3 ?_ ?_ ?_ <;> simp [crossC] <;> ring

theorem par₀_factor : par₀.p = (1 : ℝ) * Complex.I ∧ par₀.q = (-1 : ℝ) * Complex.I ∧
    par₀.r = (1 : ℝ) * Complex.I := by simp [par₀]

/-- The equations of a strict nearly Kähler structure determine the parameters. -/
theorem par_eq {x y z a b c : ℝ} (ha : a = 1 ∨ a = -1)
    (hb : b = 1 ∨ b = -1) (hc : c = 1 ∨ c = -1)
    (h1 : (b - c) * (x - y - z) / 2 = (a + c) * (x - y + z) / 2)
    (h2 : (b - c) * (x - y - z) / 2 = (a - b) * (x + y - z) / 2)
    (h0 : (b - c) * (x - y - z) / 2 ≠ 0) : y = x ∧ z = x ∧ b = -a ∧ c = a := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hc with rfl | rfl <;>
    first
      | exact absurd (by ring1) h0
      | exact absurd (by linarith) h0
      | exact ⟨by linarith, by linarith, by norm_num, rfl⟩

theorem unit_sign {p : ℂ} (h : p * p = -1) : ∃ a : ℝ, (a = 1 ∨ a = -1) ∧ p = a * Complex.I := by
  have h1 : (p - Complex.I) * (p + Complex.I) = 0 := by
    linear_combination h - Complex.I_mul_I
  rcases mul_eq_zero.mp h1 with h2 | h2
  · exact ⟨1, Or.inl rfl, by rw [Complex.ofReal_one, one_mul]; exact sub_eq_zero.mp h2⟩
  · exact ⟨-1, Or.inr rfl, by
      rw [Complex.ofReal_neg, Complex.ofReal_one, neg_one_mul]; exact eq_neg_of_add_eq_zero_left h2⟩

end QOU.Eightfold.ButruilleNK.Flag
