import BraidKnotOctonion.TwistorCell
import BraidKnotOctonion.FlagParameters
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The parameters of the invariant structures of `Sp(2)/U(1)Sp(1)`

The isotropy representation of `U(1)Sp(1)` on the tangent space `ℂ³` of the twistor space is the
sum of a complex line and a quaternionic line. So an invariant metric has two positive weights `x`
and `y`, and an invariant almost complex structure has two factors `p`, `q` in `{i, -i}` (`Par`,
`Par.Good`).

`par_eq`: the equations that a strict nearly Kähler structure imposes on the parameters have the
solutions `y = 2 x`, `q = -p` only. `diagSp` is the element `diag(u, q)` of the stabiliser, and
`exists_diag` gives the action of the elements that the uniqueness proof uses.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3)

/-- The parameters of an invariant metric and an invariant endomorphism: the weights and the factors
of the vertical line and of the horizontal space. -/
structure Par where
  x : ℝ
  y : ℝ
  p : ℂ
  q : ℂ

/-- The conditions for an almost Hermitian structure. -/
structure Par.Good (T : Par) : Prop where
  hx : 0 < T.x
  hy : 0 < T.y
  hp : T.p = Complex.I ∨ T.p = -Complex.I
  hq : T.q = Complex.I ∨ T.q = -Complex.I

/-- The parameters of the nearly Kähler structure. -/
noncomputable def par₀ : Par := ⟨1, 2, Complex.I, -Complex.I⟩

theorem good_par₀ : par₀.Good := ⟨one_pos, two_pos, Or.inl rfl, Or.inr rfl⟩

theorem par₀_factor : par₀.p = (1 : ℝ) * Complex.I ∧ par₀.q = (-1 : ℝ) * Complex.I := by
  simp [par₀]

/-- The equations of a strict nearly Kähler structure determine the parameters. -/
theorem par_eq {x y a b : ℝ} (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (h1 : 2 * b * (x - y) = x * (a - b)) (h0 : x * (a - b) ≠ 0) : y = 2 * x ∧ b = -a := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    first
      | exact absurd (by ring1) h0
      | exact ⟨by linarith, by norm_num⟩

/-- The real cubic form `Im (ā (b₁ c₂ - b₂ c₁))`. -/
noncomputable def cubT (a b c : C3) : ℝ := (star (a 0) * (b 1 * c 2 - b 2 * c 1)).im

/-- The product of two tangent vectors that gives the derivative of the complex structure. -/
noncomputable def crossC (X v : C3) : C3 :=
  ![2 * Complex.I * (X 1 * v 2 - X 2 * v 1), Complex.I * (X 0 * star (v 2) - v 0 * star (X 2)),
    Complex.I * (v 0 * star (X 1) - X 0 * star (v 1))]

theorem crossC_add (X v w : C3) : crossC X (v + w) = crossC X v + crossC X w := by
  refine funext3 ?_ ?_ ?_ <;> simp [crossC] <;> ring

theorem crossC_anti (X v : C3) : crossC X v = -crossC v X := by
  refine funext3 ?_ ?_ ?_ <;> simp [crossC] <;> ring

theorem crossC_smul (c : ℝ) (X v : C3) : crossC X (c • v) = c • crossC X v := by
  refine funext3 ?_ ?_ ?_ <;> simp [crossC] <;> ring

/-! ## The elements of the stabiliser -/

theorem star_diag {u z w : ℂ} (hu : u * star u = 1) (h : z * star z + w * star w = 1) :
    (![![ofCC u 0, 0], ![0, ofCC z w]] : Fin 2 → Fin 2 → ℍ[ℝ]) ∈ Sp2 := by
  refine (mem_iff _).2 ⟨?_, ?_⟩
  · funext i j
    change ∑ k, star ((![![ofCC u 0, 0], ![0, ofCC z w]] : Fin 2 → Fin 2 → ℍ[ℝ]) k i) *
      (![![ofCC u 0, 0], ![0, ofCC z w]] : Fin 2 → Fin 2 → ℍ[ℝ]) k j = _
    rw [Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> refine cc_ext ?_ ?_ <;>
      simp [cz_mul, cw_mul, cz_star, cw_star, cz_ofCC, cw_ofCC, cz_one,
        cw_one, cz_zero, cw_zero] <;>
      (try simp only [starRingEnd_apply]) <;>
      first
        | ring1
        | linear_combination hu
        | linear_combination h
  · funext i j
    change ∑ k, (![![ofCC u 0, 0], ![0, ofCC z w]] : Fin 2 → Fin 2 → ℍ[ℝ]) i k *
      star ((![![ofCC u 0, 0], ![0, ofCC z w]] : Fin 2 → Fin 2 → ℍ[ℝ]) j k) = _
    rw [Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> refine cc_ext ?_ ?_ <;>
      simp [cz_mul, cw_mul, cz_star, cw_star, cz_ofCC, cw_ofCC, cz_one,
        cw_one, cz_zero, cw_zero] <;>
      (try simp only [starRingEnd_apply]) <;>
      first
        | ring1
        | linear_combination hu
        | linear_combination h

/-- The element `diag(u, z + j w)` of `U(1)Sp(1)`. -/
def diagSp (u z w : ℂ) (hu : u * star u = 1) (h : z * star z + w * star w = 1) : Sp2 :=
  ⟨![![ofCC u 0, 0], ![0, ofCC z w]], star_diag hu h⟩

theorem diagSp_mem {u z w : ℂ} (hu : u * star u = 1) (h : z * star z + w * star w = 1) :
    diagSp u z w hu h ∈ U1Sp1 := ⟨rfl, rfl, rfl, neg_zero⟩

theorem lin4_diag {u z w : ℂ} (hu : u * star u = 1) (h : z * star z + w * star w = 1) (x : C4) :
    lin4 (diagSp u z w hu h) x =
      ![u * x 0, star u * x 1, z * x 2 - star w * x 3, star z * x 3 + w * x 2] := by
  refine funext4 ?_ ?_ ?_ ?_ <;>
    simp [lin4, diagSp, cz_zero, cw_zero, cz_ofCC, cw_ofCC]

/-- The differential of `diag(u, z + j w)` at the base point. -/
theorem dactZ_diag {u z w : ℂ} (hu : u * star u = 1) (h : z * star z + w * star w = 1) (v : C3) :
    dactZ (lin4 (diagSp u z w hu h)) u⁻¹ 0 v = ![star u * star u * v 0,
      star u * (z * v 1 - star w * v 2), star u * (star z * v 2 + w * v 1)] := by
  rw [inv_eq_of_mul_eq_one_right hu, dactZ]
  simp only [actZ, lin4_diag]
  refine funext3 ?_ ?_ ?_ <;> simp [ptZ, dZ, mul_assoc]

/-- A number of modulus one whose square is `i`. -/
theorem exists_root : ∃ s : ℂ, s * s = Complex.I ∧ s * star s = 1 := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq Complex.I two_pos
  have h1 : s * s = Complex.I := (sq s).symm.trans hs
  have h2 : Complex.normSq s * Complex.normSq s = 1 := by
    rw [← Complex.normSq_mul, h1, Complex.normSq_I]
  have h3 : Complex.normSq s = 1 := by nlinarith [Complex.normSq_nonneg s]
  refine ⟨s, h1, ?_⟩
  change s * (starRingEnd ℂ) s = 1
  rw [Complex.mul_conj, h3, Complex.ofReal_one]

/-- The four sets of factors. -/
def factors : Set C3 := {![-1, -1, 1], ![1, -1, -1], ![1, Complex.I, -Complex.I],
  ![Complex.I, Complex.I, 1]}

theorem factors_mem : (![-1, -1, 1] : C3) ∈ factors ∧ (![1, -1, -1] : C3) ∈ factors ∧
    (![1, Complex.I, -Complex.I] : C3) ∈ factors ∧ (![Complex.I, Complex.I, 1] : C3) ∈ factors :=
  ⟨Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr (Or.inl rfl)), Or.inr (Or.inr (Or.inr rfl))⟩

end QOU.Eightfold.ButruilleNK.Twistor
