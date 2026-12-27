import MathlibExt.ThreeSymmetricTwistorUnique

/-!
# The flag manifold and `Sp(2)/U(1)Sp(1)` as spaces of linear maps

The uniqueness theorems for the flag manifold and for `Sp(2)/U(1)Sp(1)` are stated for a ring `A`
with an involution and some idempotents. This file proves their hypotheses for the algebras of the
two spaces.

* `RightEnd n S`: the `S`-linear maps of the right module `Sⁿ`, for a ring `S` with an involution
  that need not be commutative. The involution is the adjoint for `∑ xᵢ* yᵢ`.
* `flag_rightEnd_unique`: `SU(3)/T²`, with `S` commutative and spanned by `1` and a cube root of
  unity `ω`. An example is `S = ℂ` over `R = ℝ`.
* `twistor_rightEnd_unique`: `Sp(2)/U(1)Sp(1)`, with `S` spanned by `1`, `ω`, `j` and `ωj`, where
  `jω = ω²j`. An example is the quaternions, with `ω = (-1 + √3 i)/2`.

The three parts of the tangent space are each spanned by one explicit vector and its image under
`2s + 1` (`flagVector_span`, `twistorVector_span`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3 and §4.
-/

namespace MathlibExt.ThreeSymmetric

open MulOpposite

/-- The `S`-linear maps of the right module `Sⁿ`. -/
def RightEnd (n S : Type*) [Ring S] : Type _ := Module.End Sᵐᵒᵖ (n → S)

namespace RightEnd

section Basic

variable {n S : Type*} [Ring S]

instance : Ring (RightEnd n S) := inferInstanceAs (Ring (Module.End Sᵐᵒᵖ (n → S)))

instance {R : Type*} [CommRing R] [Algebra R S] : Algebra R (RightEnd n S) :=
  inferInstanceAs (Algebra R (Module.End Sᵐᵒᵖ (n → S)))

variable [Fintype n] [DecidableEq n]

/-- The `(i, j)` coefficient of a map: the coordinate `i` of the image of the basis vector `j`. -/
def coeff (φ : RightEnd n S) (i j : n) : S := φ.toFun (Pi.single j 1) i

/-- The map with given coefficients. -/
def of (f : n → n → S) : RightEnd n S where
  toFun x i := ∑ j, f i j * x j
  map_add' x y := funext fun i => by simp [mul_add, Finset.sum_add_distrib]
  map_smul' c x := funext fun i => by
    simp [Finset.sum_mul, mul_assoc, MulOpposite.smul_eq_mul_unop]

@[simp] theorem coeff_of (f : n → n → S) (i j : n) : coeff (of f) i j = f i j := by
  change ∑ k, f i k * (Pi.single j 1 : n → S) k = f i j
  simp [Pi.single_apply]

theorem apply_eq (φ : RightEnd n S) (x : n → S) (i : n) : φ.toFun x i = ∑ j, coeff φ i j * x j := by
  have h : x = ∑ j, op (x j) • (Pi.single j 1 : n → S) := by
    funext k
    simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [h]
  have h1 := congrFun (map_sum (show Module.End Sᵐᵒᵖ (n → S) from φ)
    (fun j => op (x j) • (Pi.single j 1 : n → S)) Finset.univ) i
  refine h1.trans ?_
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_smul]
  rfl

theorem ext {φ ψ : RightEnd n S} (h : ∀ i j, coeff φ i j = coeff ψ i j) : φ = ψ :=
  LinearMap.ext fun x => funext fun i => by
    have h1 := apply_eq φ x i
    have h2 := apply_eq ψ x i
    simp only [h] at h1
    exact h1.trans h2.symm

@[simp] theorem coeff_mul (φ ψ : RightEnd n S) (i j : n) :
    coeff (φ * ψ) i j = ∑ k, coeff φ i k * coeff ψ k j := apply_eq φ _ i

omit [Fintype n]

@[simp] theorem coeff_add (φ ψ : RightEnd n S) (i j : n) :
    coeff (φ + ψ) i j = coeff φ i j + coeff ψ i j := rfl

@[simp] theorem coeff_neg (φ : RightEnd n S) (i j : n) : coeff (-φ) i j = -coeff φ i j := rfl

@[simp] theorem coeff_sub (φ ψ : RightEnd n S) (i j : n) :
    coeff (φ - ψ) i j = coeff φ i j - coeff ψ i j := rfl

@[simp] theorem coeff_zero (i j : n) : coeff (0 : RightEnd n S) i j = 0 := rfl

@[simp] theorem coeff_one (i j : n) : coeff (1 : RightEnd n S) i j = if i = j then 1 else 0 :=
  Pi.single_apply _ _ _

@[simp] theorem coeff_smul {R : Type*} [CommRing R] [Algebra R S] (r : R) (φ : RightEnd n S)
    (i j : n) : coeff (r • φ) i j = r • coeff φ i j := rfl

variable [Fintype n]

/-- The adjoint for the hermitian form `∑ xᵢ* yᵢ`. -/
instance [StarRing S] : StarRing (RightEnd n S) where
  star φ := of fun i j => star (coeff φ j i)
  star_involutive φ := ext fun i j => by simp
  star_mul φ ψ := ext fun i j => by simp
  star_add φ ψ := ext fun i j => by simp

@[simp] theorem coeff_star [StarRing S] (φ : RightEnd n S) (i j : n) :
    coeff (star φ) i j = star (coeff φ j i) := coeff_of _ i j

instance {R : Type*} [CommRing R] [Algebra R S] [StarRing S] [Star R] [TrivialStar R]
    [StarModule R S] : StarModule R (RightEnd n S) where
  star_smul r φ := ext fun i j => by simp

/-- The form `t (∑ᵢ φᵢᵢ)`. -/
def trace {R : Type*} [CommRing R] [Algebra R S] (t : S →ₗ[R] R) : RightEnd n S →ₗ[R] R where
  toFun φ := ∑ i, t (coeff φ i i)
  map_add' φ ψ := by simp [Finset.sum_add_distrib]
  map_smul' r φ := by simp [Finset.mul_sum]

/-- The map with the single coefficient `a` at `(k, k)`. -/
def corner (k : n) (a : S) : RightEnd n S := of fun i j => if i = k ∧ j = k then a else 0

theorem coeff_corner (k : n) (a : S) (i j : n) :
    coeff (corner k a) i j = if i = k ∧ j = k then a else 0 := coeff_of _ i j

theorem coeff_corner_mul (k : n) (a : S) (φ : RightEnd n S) (i j : n) :
    coeff (corner k a * φ) i j = if i = k then a * coeff φ k j else 0 := by
  by_cases h : i = k <;> simp [coeff_corner, h]

theorem coeff_mul_corner (k : n) (a : S) (φ : RightEnd n S) (i j : n) :
    coeff (φ * corner k a) i j = if j = k then coeff φ i k * a else 0 := by
  by_cases h : j = k <;> simp [coeff_corner, h]

theorem corner_mul_corner (k : n) (a b : S) : corner k a * corner k b = corner k (a * b) :=
  ext fun i j => by
    rw [coeff_mul_corner, coeff_corner, coeff_corner]
    by_cases hi : i = k <;> by_cases hj : j = k <;> simp [hi, hj]

theorem star_corner [StarRing S] (k : n) (a : S) : star (corner k a) = corner k (star a) :=
  ext fun i j => by simp [coeff_corner, apply_ite star, and_comm]

variable {R : Type*} [CommRing R] [Algebra R S] {t : S →ₗ[R] R}

theorem trace_apply (φ : RightEnd n S) : trace t φ = ∑ i, t (coeff φ i i) := rfl

theorem trace_mul_comm (ht : ∀ x y, t (x * y) = t (y * x)) (φ ψ : RightEnd n S) :
    trace t (φ * ψ) = trace t (ψ * φ) := by
  simp only [trace_apply, coeff_mul, map_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ht _ _

theorem trace_star [StarRing S] (hs : ∀ x, t (star x) = t x) (φ : RightEnd n S) :
    trace t (star φ) = trace t φ := by
  simp only [trace_apply, coeff_star, hs]

theorem trace_nondegenerate (hn : ∀ x, (∀ y, t (x * y) = 0) → x = 0) (φ : RightEnd n S)
    (h : ∀ ψ, trace t (φ * ψ) = 0) : φ = 0 := ext fun i j => hn _ fun y => by
  have h1 := h (of fun k l => if k = j ∧ l = i then y else 0)
  have h2 : ∀ k, coeff (φ * of fun k l => if k = j ∧ l = i then y else 0) k k =
      if k = i then coeff φ i j * y else 0 := fun k => by
    by_cases hk : k = i <;> simp [hk]
  simpa only [trace_apply, h2, apply_ite t, map_zero, Finset.sum_ite_eq', Finset.mem_univ,
    if_true] using h1

end Basic

end RightEnd

/-! ## The flag manifold -/

section FlagExample

open RightEnd

variable {S : Type*} [CommRing S] {ω : S}

variable (S) in
/-- The projection to the line `k`. -/
def line (k : Fin 3) : RightEnd (Fin 3) S := corner k 1

/-- Multiplication by `ω`. -/
def scalar (ω : S) : RightEnd (Fin 3) S := of fun i j => if i = j then ω else 0

@[simp] theorem coeff_line_mul (k : Fin 3) (φ : RightEnd (Fin 3) S) (i j : Fin 3) :
    coeff (line S k * φ) i j = if i = k then coeff φ i j else 0 := by
  by_cases h : i = k <;> simp [line, coeff_corner, h]

@[simp] theorem coeff_mul_line (k : Fin 3) (φ : RightEnd (Fin 3) S) (i j : Fin 3) :
    coeff (φ * line S k) i j = if j = k then coeff φ i j else 0 := by
  by_cases h : j = k <;> simp [line, coeff_corner, h]

theorem flag_rightEnd (hω : ω * ω + ω + 1 = 0) : Flag (line S) (scalar ω) where
  mul_eq i j := ext fun k l => by
    fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
      simp [line, coeff_corner]
  sum_eq := ext fun k l => by fin_cases k <;> fin_cases l <;> simp [line, coeff_corner]
  comm x := ext fun k l => by simp [scalar, mul_comm]
  root := ext fun k l => by
    by_cases h : k = l <;> simp [scalar, h, hω]

variable [StarRing S]

theorem star_line (k : Fin 3) : star (line S k) = line S k := ext fun i j => by
  simp [line, coeff_corner, apply_ite star, and_comm]

theorem star_scalar (hs : star ω = ω * ω) : star (scalar ω) = scalar ω * scalar ω :=
  ext fun i j => by
    by_cases h : i = j <;> simp [scalar, h, hs, eq_comm]

variable {R : Type*} [CommRing R] [Algebra R S] [Star R] [TrivialStar R] [StarModule R S]
  (hω : ω * ω + ω + 1 = 0) (hs : star ω = ω * ω)

/-- The coefficients of the image under the automorphism of order 3. -/
theorem coeff_shift (X : skew R (RightEnd (Fin 3) S)) (i j : Fin 3) :
    coeff (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs)) X : RightEnd (Fin 3) S) i j =
      ![1, ω, ω * ω] i * coeff (X : RightEnd (Fin 3) S) i j * ![1, ω * ω, ω] j := by
  have h1 : ∀ i j, coeff ((flag_rightEnd hω).unit : RightEnd (Fin 3) S) i j =
      if i = j then ![1, ω, ω * ω] i else 0 := fun i j => by
    rw [(flag_rightEnd hω).coe_unit]
    fin_cases i <;> fin_cases j <;> simp [line, coeff_corner, scalar]
  have h2 : ∀ i j, coeff (↑(flag_rightEnd hω).unit⁻¹ : RightEnd (Fin 3) S) i j =
      if i = j then ![1, ω * ω, ω] i else 0 := fun i j => by
    rw [(flag_rightEnd hω).coe_unit_inv]
    fin_cases i <;> fin_cases j <;> simp [line, coeff_corner, scalar]
  change coeff (_ * (X : RightEnd (Fin 3) S) * _) i j = _
  simp only [coeff_mul, h1, h2, ite_mul, zero_mul, mul_ite, mul_zero, Finset.sum_ite_eq,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]

variable [Invertible (3 : R)]

variable (S) in
/-- The coefficients of `E_{k+1,k+2} - E_{k+2,k+1}`. -/
def flagCoeff (k i j : Fin 3) : S :=
  if i = k + 1 ∧ j = k + 2 then 1 else if i = k + 2 ∧ j = k + 1 then -1 else 0

variable (R) in
/-- The tangent vector `E_{k+1,k+2} - E_{k+2,k+1}`. -/
def flagVector (k : Fin 3) :
    compl (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs))) :=
  ⟨⟨of (flagCoeff S k), mem_skew.mpr (ext fun i j => by
      rw [coeff_star, coeff_neg, coeff_of, coeff_of]
      fin_cases k <;> fin_cases i <;> fin_cases j <;> simp [flagCoeff])⟩,
    ((mem_compl_skewConj _).trans ((flag_rightEnd hω).mem_compl_iff R)).mpr fun l =>
      ext fun i j => by
        have h : ∀ i, flagCoeff S k i i = 0 := fun i => by
          fin_cases k <;> fin_cases i <;> simp [flagCoeff]
        rw [coeff_mul_line, coeff_line_mul, coeff_of, coeff_zero]
        split_ifs with h1 h2
        · rw [h1, h2, h]
        · rfl
        · rfl⟩

theorem coeff_flagVector (k i j : Fin 3) :
    coeff ((flagVector R hω hs k : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) i j =
      flagCoeff S k i j := coeff_of _ i j

theorem flagVector_mem (k : Fin 3) :
    flagVector R hω hs k ∈ (flag_rightEnd hω).part star_line (star_scalar hs) k := by
  refine ⟨ext fun i j => ?_, ext fun i j => ?_⟩
  · rw [coeff_line_mul, coeff_flagVector, coeff_zero]
    split_ifs with h
    · subst h; fin_cases i <;> simp [flagCoeff]
    · rfl
  · rw [coeff_mul_line, coeff_flagVector, coeff_zero]
    split_ifs with h
    · subst h; fin_cases j <;> simp [flagCoeff]
    · rfl

/-- Each part is spanned by one vector and its image under `2s + 1`. -/
theorem flagVector_span (hS : ∀ z : S, ∃ p q : R, z = algebraMap R S p + algebraMap R S q *
      (ω - ω * ω))
    (hσ : ∀ x, skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs)) (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs)) (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs)) x)) = x) (k : Fin 3)
    (X : compl (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs)))) (hX : X ∈ (flag_rightEnd hω).part star_line (star_scalar hs) k) :
    ∃ p q : R, X = p • flagVector R hω hs k +
      q • twice (shiftCompl hσ) (flagVector R hω hs k) := by
  obtain ⟨p, q, hz⟩ :=
    hS (coeff ((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) (k + 1) (k + 2))
  have h1 : ∀ j, coeff ((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) k j = 0 :=
    fun j => by
    have h : coeff (line S k * ((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S)) k j = 0 :=
      congrArg (fun φ => coeff φ k j) hX.1
    rwa [coeff_line_mul, if_pos rfl] at h
  have h2 : ∀ i, coeff ((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) i k = 0 :=
    fun i => by
    have h : coeff (((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) * line S k) i k = 0 :=
      congrArg (fun φ => coeff φ i k) hX.2
    rwa [coeff_mul_line, if_pos rfl] at h
  have h3 : ∀ i, coeff ((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) i i = 0 :=
    fun i => by
    have h : coeff (line S i * ((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) *
        line S i) i i = 0 := congrArg (fun φ => coeff φ i i)
      (((mem_compl_skewConj _).trans ((flag_rightEnd hω).mem_compl_iff R)).mp X.2 i)
    rwa [coeff_mul_line, if_pos rfl, coeff_line_mul, if_pos rfl] at h
  have h4 : ∀ i j, coeff ((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) i j =
      -star (coeff ((X : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) j i) := fun i j => by
    have h := congrArg (fun φ => coeff φ i j) (mem_skew.mp (X : skew R (RightEnd (Fin 3) S)).2)
    simp only [coeff_star, coeff_neg] at h
    rw [h, neg_neg]
  have h5 := h4 (k + 2) (k + 1)
  have hr : ∀ r : R, star (algebraMap R S r) = algebraMap R S r := fun r => by
    rw [Algebra.algebraMap_eq_smul_one, star_smul, star_trivial, star_one]
  rw [hz] at h5
  simp only [star_add, star_mul, star_sub, hs, hr] at h5
  refine ⟨p, -q, Subtype.ext (Subtype.ext (ext fun i j => ?_))⟩
  have h6 : coeff (((p • flagVector R hω hs k + (-q) • twice (shiftCompl hσ)
        (flagVector R hω hs k) : compl _) : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) i j =
      algebraMap R S p *
        coeff ((flagVector R hω hs k : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) i j -
      algebraMap R S q * (2 * (![1, ω, ω * ω] i *
        coeff ((flagVector R hω hs k : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) i j *
          ![1, ω * ω, ω] j) +
        coeff ((flagVector R hω hs k : skew R (RightEnd (Fin 3) S)) : RightEnd (Fin 3) S) i j) := by
    rw [← coeff_shift hω hs]
    have h7 : ∀ (F G : RightEnd (Fin 3) S), coeff (p • F + (-q) • ((2 : R) • G + F)) i j =
        algebraMap R S p * coeff F i j - algebraMap R S q * (2 * coeff G i j + coeff F i j) :=
      fun F G => by
        simp only [coeff_add, coeff_smul]
        simp only [Algebra.smul_def, map_neg, map_ofNat]
        ring
    exact h7 _ _
  rw [h6, coeff_flagVector]
  have hω3 : ω * ω * ω = 1 := by linear_combination (ω - 1) * hω
  have h8 : ∀ k i j : Fin 3, i = j ∨ i = k ∨ j = k ∨ (i = k + 1 ∧ j = k + 2) ∨
      (i = k + 2 ∧ j = k + 1) := by decide
  have h9 : 2 * (![1, ω, ω * ω] (k + 1) * ![1, ω * ω, ω] (k + 2)) + 1 = -(ω - ω * ω) := by
    fin_cases k <;> simp <;> linear_combination hω
  have h10 : 2 * (![1, ω, ω * ω] (k + 2) * ![1, ω * ω, ω] (k + 1)) + 1 = ω - ω * ω := by
    fin_cases k <;> simp <;> first
      | linear_combination hω
      | linear_combination hω + 2 * ω * hω3
  have h11 : flagCoeff S k (k + 1) (k + 2) = 1 := by simp [flagCoeff]
  have h12 : flagCoeff S k (k + 2) (k + 1) = -1 := by
    fin_cases k <;> simp [flagCoeff]
  rcases h8 k i j with rfl | rfl | rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · have h : flagCoeff S k i i = 0 := by fin_cases k <;> fin_cases i <;> simp [flagCoeff]
    rw [h3, h]; ring
  · have h : flagCoeff S i i j = 0 := by fin_cases i <;> simp [flagCoeff]
    rw [h1, h]; ring
  · have h : flagCoeff S j i j = 0 := by fin_cases j <;> simp [flagCoeff]
    rw [h2, h]; ring
  · rw [hz, h11]
    linear_combination algebraMap R S q * h9
  · rw [h5, h12]
    linear_combination -(algebraMap R S q) * h10 + algebraMap R S q * ω * hω3

/-- The length of the tangent vector is `-2 t(1)`. -/
theorem trace_flagVector (t : S →ₗ[R] R) (k : Fin 3) :
    traceForm R (RightEnd (Fin 3) S) (trace t) (flagVector R hω hs k) (flagVector R hω hs k) =
      -(2 * t 1) := by
  have h : ∀ i j, coeff (of (flagCoeff S k) * of (flagCoeff S k)) i j =
      if i = j ∧ i ≠ k then -1 else 0 := fun i j => by
    rw [coeff_mul, Fin.sum_univ_three]
    simp only [coeff_of]
    fin_cases k <;> fin_cases i <;> fin_cases j <;> simp [flagCoeff]
  change trace t (of (flagCoeff S k) * of (flagCoeff S k)) = _
  rw [trace_apply, Fin.sum_univ_three, h, h, h]
  fin_cases k <;> simp <;> ring

/-- **The nearly Kähler structure of `SU(3)/T²`.** The algebra is the `S`-linear maps of `S³` with
the adjoint of the standard hermitian form. For `R = ℝ` and `S = ℂ` it is the algebra of complex
`3 × 3` matrices, and its skew elements are the Lie algebra `𝔲(3)`. Every strict nearly Kähler
structure that the diagonal torus preserves is the standard one, up to a scale and a sign. -/
theorem flag_rightEnd_unique [Invertible (2 : R)] [IsDomain R] {t : S →ₗ[R] R}
    (ht : ∀ x, t (star x) = t x) (hn : ∀ x, (∀ y, t (x * y) = 0) → x = 0) (h1 : IsUnit (t 1))
    (hS : ∀ z : S, ∃ p q : R, z = algebraMap R S p + algebraMap R S q * (ω - ω * ω))
    (hσ : ∀ x, skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs)) (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs)) (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
      (star_scalar hs)) x)) = x)
    {g' : LinearMap.BilinForm R (compl (skewConj R (flag_rightEnd hω).unit
      ((flag_rightEnd hω).star_unit star_line (star_scalar hs))))}
    {J' : compl (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
        (star_scalar hs))) →ₗ[R]
      compl (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
        (star_scalar hs)))}
    {Λ' : compl (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
        (star_scalar hs))) →ₗ[R]
      compl (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
        (star_scalar hs))) →ₗ[R]
      compl (skewConj R (flag_rightEnd hω).unit ((flag_rightEnd hω).star_unit star_line
        (star_scalar hs)))}
    (hsymm : ∀ X Y, g' X Y = g' Y X) (hn' : ∀ X, (∀ Y, g' X Y = 0) → X = 0)
    (hginv : ∀ z X Y, g' (isotropy z X) Y = -g' X (isotropy z Y))
    (hJinv : ∀ z X, J' (isotropy z X) = isotropy z (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' (bracket hσ) Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X))
    (hst : ∃ X Y, Λ' X (J' Y) ≠ J' (Λ' X Y)) :
    (∃ c : R, ∀ X Y, g' X Y = c * traceForm R (RightEnd (Fin 3) S) (trace t) X Y) ∧
      (J' = twice (shiftCompl hσ) ∨ J' = -twice (shiftCompl hσ)) :=
  flag_strict_nearlyKahler_unique (flag_rightEnd hω) star_line (star_scalar hs)
    (trace_mul_comm fun x y => by rw [mul_comm]) (trace_star ht) (trace_nondegenerate hn) hσ
    (flagVector_mem hω hs) (flagVector_span hω hs hS hσ)
    (fun k => by
      rw [trace_flagVector]
      exact ((isUnit_of_invertible (2 : R)).mul h1).neg)
    hsymm hn' hginv hJinv hJ hskew hΛ' hnk hst

end FlagExample

/-! ## The space `Sp(2)/U(1)Sp(1)` -/

section TwistorExample

open RightEnd

variable {S : Type*} [Ring S] {ω : S}

theorem twistorTorus_rightEnd (hω : ω * ω + ω + 1 = 0) :
    TwistorTorus (corner (0 : Fin 2) 1) (corner 1 1) (corner 0 ω) (corner 1 ω) where
  sum_eq := ext fun i j => by fin_cases i <;> fin_cases j <;> simp [coeff_corner]
  ee := by rw [corner_mul_corner, one_mul]
  ew := by rw [corner_mul_corner, one_mul]
  we := by rw [corner_mul_corner, mul_one]
  root := ext fun i j => by
    simp only [coeff_add, coeff_corner_mul, coeff_corner, coeff_zero]
    fin_cases i <;> fin_cases j <;> simp [hω]
  fv := by rw [corner_mul_corner, one_mul]
  vf := by rw [corner_mul_corner, mul_one]
  root' := ext fun i j => by
    simp only [coeff_add, coeff_corner_mul, coeff_corner, coeff_zero]
    fin_cases i <;> fin_cases j <;> simp [hω]

variable [StarRing S]

theorem star_corner_one (k : Fin 2) : star (corner k (1 : S)) = corner k 1 := by
  rw [star_corner, star_one]

theorem star_corner_root (hs : star ω = ω * ω) (k : Fin 2) :
    star (corner k ω) = corner k ω * corner k ω := by
  rw [star_corner, hs, corner_mul_corner]

variable (R : Type*) [CommRing R] [Algebra R S] [Star R] [TrivialStar R] [StarModule R S]
  (hω : ω * ω + ω + 1 = 0) (hs : star ω = ω * ω)

/-- The automorphism of order 3: conjugation by `diag (ω, 1)`. -/
abbrev twistorAuto : skew R (RightEnd (Fin 2) S) →ₗ⁅R⁆ skew R (RightEnd (Fin 2) S) :=
  skewConj R (twistorTorus_rightEnd hω).unit
    ((twistorTorus_rightEnd hω).star_unit (star_corner_one 1) (star_corner_root hs 0))

variable {R}

/-- The coefficients of a map of `S²`. -/
abbrev entry (X : skew R (RightEnd (Fin 2) S)) (i j : Fin 2) : S :=
  coeff (X : RightEnd (Fin 2) S) i j

theorem entry_skew (X : skew R (RightEnd (Fin 2) S)) (i j : Fin 2) :
    entry X i j = -star (entry X j i) := by
  have h : coeff (star (X : RightEnd (Fin 2) S)) i j = coeff (-(X : RightEnd (Fin 2) S)) i j :=
    congrArg (fun φ => coeff φ i j) (mem_skew.mp X.2)
  rw [coeff_star, coeff_neg] at h
  rw [entry, entry, h, neg_neg]

variable [Invertible (3 : R)]

theorem mem_compl_twistorAuto (X : skew R (RightEnd (Fin 2) S)) :
    X ∈ compl (twistorAuto R hω hs) ↔ entry X 1 1 = 0 ∧
      entry X 0 0 + ω * entry X 0 0 * (ω * ω) + ω * ω * entry X 0 0 * ω = 0 := by
  refine ((mem_compl_skewConj _).trans ((twistorTorus_rightEnd hω).mem_compl_iff R)).trans ?_
  simp only [corner_mul_corner]
  constructor
  · rintro ⟨h1, h2⟩
    have h3 := congrArg (fun φ => coeff φ 1 1) h1
    have h4 := congrArg (fun φ => coeff φ 0 0) h2
    simp only [coeff_add, coeff_mul_corner, coeff_corner_mul, if_true, one_mul, mul_one,
      coeff_zero] at h3 h4
    exact ⟨h3, h4⟩
  · rintro ⟨h1, h2⟩
    refine ⟨ext fun i j => ?_, ext fun i j => ?_⟩
    · simp only [coeff_mul_corner, coeff_corner_mul, one_mul, mul_one, coeff_zero]
      split_ifs
      · exact h1
      · rfl
      · rfl
    · simp only [coeff_add, coeff_mul_corner, coeff_corner_mul, one_mul, mul_one, coeff_zero]
      split_ifs
      · exact h2
      · simp
      · simp

omit [Invertible (3 : R)] in
theorem entry_twice (hσ : ∀ x, twistorAuto R hω hs (twistorAuto R hω hs
      (twistorAuto R hω hs x)) = x) (X : compl (twistorAuto R hω hs)) (i j : Fin 2) :
    entry (twice (shiftCompl hσ) X : skew R (RightEnd (Fin 2) S)) i j =
      2 * (![ω, 1] i * entry (X : skew R (RightEnd (Fin 2) S)) i j * ![ω * ω, 1] j) +
        entry (X : skew R (RightEnd (Fin 2) S)) i j := by
  have h1 : ∀ i j, coeff (corner 0 ω + corner 1 1 : RightEnd (Fin 2) S) i j =
      if i = j then ![ω, 1] i else 0 := fun i j => by
    rw [coeff_add, coeff_corner, coeff_corner]
    fin_cases i <;> fin_cases j <;> simp
  have h2 : ∀ i j, coeff (corner 0 (ω * ω) + corner 1 1 : RightEnd (Fin 2) S) i j =
      if i = j then ![ω * ω, 1] i else 0 := fun i j => by
    rw [coeff_add, coeff_corner, coeff_corner]
    fin_cases i <;> fin_cases j <;> simp
  rw [entry, (twistorTorus_rightEnd hω).coe_twice (star_corner_one 1) (star_corner_root hs 0) hσ,
    corner_mul_corner, coeff_add, coeff_smul, Algebra.smul_def, map_ofNat]
  simp only [coeff_mul, h1, h2, ite_mul, zero_mul, mul_ite, mul_zero, Finset.sum_ite_eq,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]

variable {j : S} (hj : star j = -j) (hjω : j * ω = ω * ω * j)

omit [StarRing S] in
include hω hjω in
theorem mul_root_sq : ω * ω * ω = 1 ∧ j * (ω * ω) = ω * j := by
  have h1 : ω * ω * ω = 1 := by
    have h : ω * ω * ω - 1 = (ω - 1) * (ω * ω + ω + 1) := by noncomm_ring
    rwa [hω, mul_zero, sub_eq_zero] at h
  refine ⟨h1, ?_⟩
  rw [← mul_assoc, hjω, mul_assoc, hjω, ← mul_assoc, ← mul_assoc, h1, one_mul]

/-- The coefficients of the three tangent vectors `j E₀₀`, `E₀₁ - E₁₀` and `j (E₀₁ + E₁₀)`. -/
def twistorCoeff (j : S) (k : Fin 3) : Fin 2 → Fin 2 → S :=
  ![![![j, 0], ![0, 0]], ![![0, 1], ![-1, 0]], ![![0, j], ![j, 0]]] k

variable (R) in
include hj hjω in
/-- The three tangent vectors `j E₀₀`, `E₀₁ - E₁₀` and `j (E₀₁ + E₁₀)`. -/
def twistorVector (k : Fin 3) : compl (twistorAuto R hω hs) :=
  ⟨⟨of (twistorCoeff j k), mem_skew.mpr (ext fun a b => by
      rw [coeff_star, coeff_neg, coeff_of, coeff_of]
      fin_cases k <;> fin_cases a <;> fin_cases b <;> simp [twistorCoeff, hj])⟩,
    (mem_compl_twistorAuto hω hs _).mpr (by
      simp only [entry, coeff_of]
      fin_cases k
      · refine ⟨rfl, ?_⟩
        obtain ⟨h1, h2⟩ := mul_root_sq hω hjω
        change j + ω * j * (ω * ω) + ω * ω * j * ω = 0
        have h3 : (ω * ω + ω + 1) * j = 0 := by rw [hω, zero_mul]
        rw [mul_assoc ω j, h2, mul_assoc (ω * ω) j, hjω, ← mul_assoc (ω * ω) (ω * ω), ← mul_assoc
          (ω * ω) ω ω, h1, one_mul, ← mul_assoc, ← h3]
        noncomm_ring
      · simp [twistorCoeff]
      · simp [twistorCoeff])⟩

theorem entry_twistorVector (k : Fin 3) (a b : Fin 2) :
    entry (twistorVector R hω hs hj hjω k : skew R (RightEnd (Fin 2) S)) a b =
      twistorCoeff j k a b := coeff_of _ a b

omit [Invertible (3 : R)] in
theorem mem_twistor_zero (X : compl (twistorAuto R hω hs)) :
    X ∈ (twistorTorus_rightEnd hω).part R (star_corner_one 1) (star_corner_root hs 0) 0 ↔
      entry (X : skew R (RightEnd (Fin 2) S)) 0 1 = 0 := by
  refine TwistorTorus.mem_part_zero _ _ _ |>.trans ⟨fun h => ?_, fun h => ext fun a b => ?_⟩
  · have h1 := congrArg (fun φ => coeff φ 0 1) h
    simpa only [coeff_mul_corner, coeff_corner_mul, if_true, one_mul, mul_one, coeff_zero] using h1
  · simp only [coeff_mul_corner, coeff_corner_mul, one_mul, mul_one, coeff_zero]
    split_ifs
    · exact h
    · rfl
    · rfl

omit [StarRing S] in
theorem mem_twistor_aux (X : RightEnd (Fin 2) S) (c : S) :
    (corner 0 1 * (X * corner 0 1) = 0 ∧ corner 0 ω * (X * corner 1 1) =
      corner 0 1 * (X * corner 1 c)) ↔ coeff X 0 0 = 0 ∧ ω * coeff X 0 1 = coeff X 0 1 * c := by
  constructor
  · rintro ⟨h1, h2⟩
    have h3 := congrArg (fun φ => coeff φ 0 0) h1
    have h4 := congrArg (fun φ => coeff φ 0 1) h2
    simp only [coeff_mul_corner, coeff_corner_mul, if_true, one_mul, mul_one,
      coeff_zero] at h3 h4
    exact ⟨h3, h4⟩
  · rintro ⟨h1, h2⟩
    refine ⟨ext fun a b => ?_, ext fun a b => ?_⟩ <;>
      simp only [coeff_mul_corner, coeff_corner_mul, one_mul, mul_one, coeff_zero]
    · split_ifs
      · exact h1
      · rfl
      · rfl
    · split_ifs
      · exact h2
      · simp
      · rfl

omit [Invertible (3 : R)] in
theorem mem_twistor_one (X : compl (twistorAuto R hω hs)) :
    X ∈ (twistorTorus_rightEnd hω).part R (star_corner_one 1) (star_corner_root hs 0) 1 ↔
      entry (X : skew R (RightEnd (Fin 2) S)) 0 0 = 0 ∧
        ω * entry (X : skew R (RightEnd (Fin 2) S)) 0 1 =
          entry (X : skew R (RightEnd (Fin 2) S)) 0 1 * ω :=
  (TwistorTorus.mem_part_one _ _ _).trans (mem_twistor_aux _ _)

omit [Invertible (3 : R)] in
theorem mem_twistor_two (X : compl (twistorAuto R hω hs)) :
    X ∈ (twistorTorus_rightEnd hω).part R (star_corner_one 1) (star_corner_root hs 0) 2 ↔
      entry (X : skew R (RightEnd (Fin 2) S)) 0 0 = 0 ∧
        ω * entry (X : skew R (RightEnd (Fin 2) S)) 0 1 =
          entry (X : skew R (RightEnd (Fin 2) S)) 0 1 * (ω * ω) :=
  (TwistorTorus.mem_part_two _ _ _).trans
    (by rw [corner_mul_corner]; exact mem_twistor_aux _ _)

theorem twistorVector_mem (k : Fin 3) : twistorVector R hω hs hj hjω k ∈
    (twistorTorus_rightEnd hω).part R (star_corner_one 1) (star_corner_root hs 0) k := by
  fin_cases k
  · refine (mem_twistor_zero hω hs _).mpr ?_
    rw [entry_twistorVector]; rfl
  · refine (mem_twistor_one hω hs _).mpr ?_
    simp only [entry_twistorVector]
    exact ⟨rfl, (mul_one ω).trans (one_mul ω).symm⟩
  · refine (mem_twistor_two hω hs _).mpr ?_
    simp only [entry_twistorVector]
    exact ⟨rfl, (mul_root_sq hω hjω).2.symm⟩

omit [StarRing S] [Star R] [TrivialStar R] [StarModule R S] in
variable (R) in
include R hω in
/-- An element `a` that commutes with `ω`, and an element `y` with `y ω = ω² y`: the three
equations of the tangent space. -/
theorem split_eq {a y : S} (ha : a * ω = ω * a) (hy : y * ω = ω * ω * y) :
    ((a + y) + ω * (a + y) * (ω * ω) + ω * ω * (a + y) * ω = 0 → a = 0) ∧
      (ω * (a + y) = (a + y) * ω → y = 0) ∧ (ω * (a + y) = (a + y) * (ω * ω) → a = 0) := by
  obtain ⟨h1, h2⟩ := mul_root_sq hω hy
  have h3 : ∀ x : S, (3 : R) • x = 0 → x = 0 := fun x h =>
    (isUnit_of_invertible (3 : R)).smul_eq_zero.mp h
  have h4 : ∀ x : S, (3 : R) • x = x + x + x := fun x => by module
  have h5 : ∀ x : S, ω * x = ω * ω * x → x = 0 := fun x h => h3 x (by
    have h6 : (ω - ω * ω) * (ω - ω * ω) + (1 + 1 + 1) = 0 := by
      have h7 : (ω - ω * ω) * (ω - ω * ω) + (1 + 1 + 1) = (ω * ω + ω + 1) +
          (ω * ω * ω) * ω - ω * ω * ω - ω * ω * ω - ω + 1 + 1 := by noncomm_ring
      rw [hω, h1, one_mul] at h7
      rw [h7]; abel
    have h8 : (ω - ω * ω) * x = 0 := by rw [sub_mul, h, sub_self]
    have h9 : ((ω - ω * ω) * (ω - ω * ω) + (1 + 1 + 1)) * x =
        (ω - ω * ω) * ((ω - ω * ω) * x) + (x + x + x) := by noncomm_ring
    rw [h6, h8, zero_mul, mul_zero, zero_add] at h9
    rw [h4, ← h9])
  have ha2 : a * (ω * ω) = ω * ω * a := by rw [← mul_assoc, ha, mul_assoc, ha, ← mul_assoc]
  refine ⟨fun h => h3 a ?_, fun h => h5 y ?_, fun h => h5 a ?_⟩
  · have h6 : a + y + ω * (a + y) * (ω * ω) + ω * ω * (a + y) * ω =
        a + ω * (a * (ω * ω)) + ω * ω * (a * ω) + (y + ω * (y * (ω * ω)) + ω * ω * (y * ω)) := by
      noncomm_ring
    have h7 : a + ω * (ω * ω * a) + ω * ω * (ω * a) + (y + ω * (ω * y) + ω * ω * (ω * ω * y)) =
        a + (ω * ω * ω) * a + (ω * ω * ω) * a + (y + ω * ω * y + (ω * ω * ω) * ω * y) := by
      noncomm_ring
    have h8 : y + ω * ω * y + ω * y = (ω * ω + ω + 1) * y := by noncomm_ring
    rw [h6, ha2, ha, hy, h2, h7, h1, one_mul, one_mul, h8, hω, zero_mul, add_zero] at h
    rw [h4, h]
  · rw [mul_add, add_mul, ha, hy] at h
    exact add_left_cancel h
  · rw [mul_add, add_mul, ha2, h2] at h
    exact add_right_cancel h

/-- Each part is spanned by one vector and its image under `2s + 1`. -/
theorem twistorVector_span (hS : ∀ z : S, ∃ p q r s : R, z = p • 1 + q • (ω - ω * ω) + r • j +
      s • ((ω - ω * ω) * j))
    (hσ : ∀ x, twistorAuto R hω hs (twistorAuto R hω hs (twistorAuto R hω hs x)) = x) (k : Fin 3)
    (X : compl (twistorAuto R hω hs)) (hX : X ∈ (twistorTorus_rightEnd hω).part R
      (star_corner_one 1) (star_corner_root hs 0) k) :
    ∃ p q : R, X = p • twistorVector R hω hs hj hjω k +
      q • twice (shiftCompl hσ) (twistorVector R hω hs hj hjω k) := by
  have hX' := (mem_compl_twistorAuto hω hs _).mp X.2
  have h10 := entry_skew (X : skew R (RightEnd (Fin 2) S)) 1 0
  obtain ⟨hω3, hjj⟩ := mul_root_sq hω hjω
  have hadd : ∀ (p q : R) (F G : compl (twistorAuto R hω hs)) (a b : Fin 2),
      entry ((p • F + q • G : compl (twistorAuto R hω hs)) : skew R (RightEnd (Fin 2) S)) a b =
        p • entry (F : skew R (RightEnd (Fin 2) S)) a b +
          q • entry (G : skew R (RightEnd (Fin 2) S)) a b := fun p q F G a b => rfl
  have hext : ∀ Y : compl (twistorAuto R hω hs),
      (∀ a b, entry (X : skew R (RightEnd (Fin 2) S)) a b =
        entry (Y : skew R (RightEnd (Fin 2) S)) a b) → X = Y := fun Y h =>
    Subtype.ext (Subtype.ext (ext h))
  have hd1 : 2 * ω + 1 = ω - ω * ω := by
    rw [← sub_eq_zero, ← hω]; noncomm_ring
  have hd2 : 2 * (ω * ω) + 1 = -(ω - ω * ω) := by
    rw [← sub_eq_zero, ← hω]; noncomm_ring
  have hr : ∀ (r : R) (x : S), star (r • x) = r • star x := fun r x => by
    rw [star_smul, star_trivial]
  have hsd : star (ω - ω * ω) = -(ω - ω * ω) := by
    rw [star_sub, star_mul, hs, ← mul_assoc, hω3, one_mul, neg_sub]
  have hjd : j * (ω - ω * ω) = -((ω - ω * ω) * j) := by
    rw [mul_sub, hjω, hjj, sub_mul, neg_sub]
  have hac : ∀ p q : R, (p • 1 + q • (ω - ω * ω)) * ω = ω * (p • 1 + q • (ω - ω * ω)) :=
    fun p q => by
      simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, sub_mul,
        mul_sub, mul_assoc]
  have hyc : ∀ r s : R, (r • j + s • ((ω - ω * ω) * j)) * ω =
      ω * ω * (r • j + s • ((ω - ω * ω) * j)) := fun r s => by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, hjω, sub_mul, mul_sub]
  have hsplit : ∀ z : S, ∃ p q r s : R, z = (p • 1 + q • (ω - ω * ω)) +
      (r • j + s • ((ω - ω * ω) * j)) := fun z => by
    obtain ⟨p, q, r, s, h⟩ := hS z
    exact ⟨p, q, r, s, by rw [h, ← add_assoc]⟩
  fin_cases k
  · have h01 : entry (X : skew R (RightEnd (Fin 2) S)) 0 1 = 0 := (mem_twistor_zero hω hs X).mp hX
    obtain ⟨p, q, r, s, hz⟩ := hsplit (entry (X : skew R (RightEnd (Fin 2) S)) 0 0)
    have h0 := hX'.2
    rw [hz] at h0
    rw [(split_eq R hω (hac p q) (hyc r s)).1 h0, zero_add] at hz
    refine ⟨r, -s, hext _ fun a b => ?_⟩
    rw [hadd, entry_twice, entry_twistorVector]
    fin_cases a <;> fin_cases b
    · refine hz.trans ?_
      change _ = r • j + (-s) • (2 * (ω * j * (ω * ω)) + j)
      have h : 2 * (ω * j * (ω * ω)) + j = -((ω - ω * ω) * j) := by
        rw [mul_assoc, hjj, ← neg_mul, ← hd2]; noncomm_ring
      rw [h, smul_neg, neg_smul, neg_neg]
    · refine h01.trans ?_
      simp [twistorCoeff]
    · refine h10.trans ?_
      rw [h01]; simp [twistorCoeff]
    · refine hX'.1.trans ?_
      simp [twistorCoeff]
  · obtain ⟨h00, h0⟩ := (mem_twistor_one hω hs X).mp hX
    obtain ⟨p, q, r, s, hz⟩ := hsplit (entry (X : skew R (RightEnd (Fin 2) S)) 0 1)
    rw [hz] at h0
    rw [(split_eq R hω (hac p q) (hyc r s)).2.1 h0, add_zero] at hz
    refine ⟨p, q, hext _ fun a b => ?_⟩
    rw [hadd, entry_twice, entry_twistorVector]
    fin_cases a <;> fin_cases b
    · refine h00.trans ?_
      simp [twistorCoeff]
    · refine hz.trans ?_
      change _ = p • 1 + q • (2 * (ω * 1 * 1) + 1)
      rw [mul_one, mul_one, hd1]
    · refine h10.trans ?_
      rw [hz]
      change _ = p • (-1) + q • (2 * (1 * (-1) * (ω * ω)) + -1)
      have h : 2 * (1 * (-1) * (ω * ω)) + -1 = ω - ω * ω := by
        rw [← neg_neg (ω - ω * ω), ← hd2]; noncomm_ring
      rw [h, star_add, hr, hr, hsd, star_one]
      module
    · refine hX'.1.trans ?_
      simp [twistorCoeff]
  · obtain ⟨h00, h0⟩ := (mem_twistor_two hω hs X).mp hX
    obtain ⟨p, q, r, s, hz⟩ := hsplit (entry (X : skew R (RightEnd (Fin 2) S)) 0 1)
    rw [hz] at h0
    rw [(split_eq R hω (hac p q) (hyc r s)).2.2 h0, zero_add] at hz
    refine ⟨r, s, hext _ fun a b => ?_⟩
    rw [hadd, entry_twice, entry_twistorVector]
    fin_cases a <;> fin_cases b
    · refine h00.trans ?_
      simp [twistorCoeff]
    · refine hz.trans ?_
      change _ = r • j + s • (2 * (ω * j * 1) + j)
      have h : 2 * (ω * j * 1) + j = (ω - ω * ω) * j := by rw [← hd1]; noncomm_ring
      rw [h]
    · refine h10.trans ?_
      rw [hz]
      change _ = r • j + s • (2 * (1 * j * (ω * ω)) + j)
      have h : 2 * (1 * j * (ω * ω)) + j = (ω - ω * ω) * j := by
        rw [one_mul, hjj, ← hd1]; noncomm_ring
      rw [h, star_add, hr, hr, star_mul, hsd, hj, neg_mul_neg, hjd]
      module
    · refine hX'.1.trans ?_
      simp [twistorCoeff]

/-- The lengths of the tangent vectors are `t(j²)`, `-2 t(1)` and `2 t(j²)`. -/
theorem trace_twistorVector (t : S →ₗ[R] R) (k : Fin 3) :
    traceForm R (RightEnd (Fin 2) S) (trace t) (twistorVector R hω hs hj hjω k)
      (twistorVector R hω hs hj hjω k) = ![t (j * j), -(2 * t 1), 2 * t (j * j)] k := by
  change trace t (of (twistorCoeff j k) * of (twistorCoeff j k)) = _
  simp only [trace_apply, Fin.sum_univ_two, coeff_mul, coeff_of]
  fin_cases k <;> simp [twistorCoeff] <;> ring

/-- **The nearly Kähler structure of `Sp(2)/U(1)Sp(1)`.** The algebra is the maps of the right
module `S²` with the adjoint of the standard hermitian form. For `R = ℝ` and `S` the quaternions it
is the algebra of quaternionic `2 × 2` matrices, and its skew elements are the Lie algebra `𝔰𝔭(2)`.
Every strict nearly Kähler structure that the isotropy algebra preserves is the standard one, up to
a scale and a sign. -/
theorem twistor_rightEnd_unique [Invertible (2 : R)] [IsDomain R] {t : S →ₗ[R] R}
    (htr : ∀ x y, t (x * y) = t (y * x)) (ht : ∀ x, t (star x) = t x)
    (hn : ∀ x, (∀ y, t (x * y) = 0) → x = 0) (h1 : IsUnit (t 1)) (h2 : IsUnit (t (j * j)))
    (hj : star j = -j) (hjω : j * ω = ω * ω * j)
    (hS : ∀ z : S, ∃ p q r s : R, z = p • 1 + q • (ω - ω * ω) + r • j + s • ((ω - ω * ω) * j))
    (hσ : ∀ x, twistorAuto R hω hs (twistorAuto R hω hs (twistorAuto R hω hs x)) = x)
    {g' : LinearMap.BilinForm R (compl (twistorAuto R hω hs))}
    {J' : compl (twistorAuto R hω hs) →ₗ[R] compl (twistorAuto R hω hs)}
    {Λ' : compl (twistorAuto R hω hs) →ₗ[R] compl (twistorAuto R hω hs) →ₗ[R]
      compl (twistorAuto R hω hs)}
    (hsymm : ∀ X Y, g' X Y = g' Y X) (hn' : ∀ X, (∀ Y, g' X Y = 0) → X = 0)
    (hginv : ∀ z X Y, g' (isotropy z X) Y = -g' X (isotropy z Y))
    (hJinv : ∀ z X, J' (isotropy z X) = isotropy z (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' (bracket hσ) Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X))
    (hst : ∃ X Y, Λ' X (J' Y) ≠ J' (Λ' X Y)) :
    (∃ c : R, ∀ X Y, g' X Y = c * traceForm R (RightEnd (Fin 2) S) (trace t) X Y) ∧
      (J' = twice (shiftCompl hσ) ∨ J' = -twice (shiftCompl hσ)) :=
  (twistorTorus_rightEnd hω).strict_nearlyKahler_unique (star_corner_one 1)
    (star_corner_root hs 0) (star_corner_root hs 1) hσ (trace_mul_comm htr) (trace_star ht)
    (trace_nondegenerate hn) (twistorVector_mem hω hs hj hjω)
    (twistorVector_span hω hs hj hjω hS hσ)
    (fun k => by
      rw [trace_twistorVector]
      have h4 := isUnit_of_invertible (2 : R)
      fin_cases k
      · exact h2
      · exact (h4.mul h1).neg
      · exact h4.mul h2)
    hsymm hn' hginv hJinv hJ hskew hΛ' hnk hst

end TwistorExample

end MathlibExt.ThreeSymmetric
