import CompactQuantumMetrics.BringCanonicalRing.ChartDifferentials
import CompactQuantumMetrics.BringCanonicalRing.Grading
import MathlibExt.SymmetricDifferentials

set_option autoImplicit false

/-!
# Bring's canonical ring from two charts

Let `R = k[x₀, …, x₄] / (e₁, e₂, e₃)`. An element of `R` restricts to a polynomial in `x₄` over the
chart `x₄ = 1` (`chart₄`), and to a polynomial in `x₃` over the chart `x₃ = 1` (`chart₃`).
`existsUnique_glue` says that every pair of polynomials which agree on the overlap comes from
exactly one element of `R`. The reason is that `x₃, x₄` is a regular sequence in `R`
(`exists_of_pow_mul`), because `R` is free over `k[x₃, x₄]`.
-/

namespace QOU.BringCanonicalRing

open MvPolynomial MathlibExt.SymmetricDifferentials

variable {k : Type*} [CommRing k]

/-- Multiplication by a parameter, in the basis. -/
theorem param_mul_expansion (c : Param k) (a : Fin 3 → Fin 2 → Param k) :
    param k c * ∑ i, ∑ j, param k (a i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) =
      ∑ i, ∑ j, param k (c * a i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) := by
  simp only [Finset.mul_sum, map_mul, mul_assoc]

theorem expansion_injective {a b : Fin 3 → Fin 2 → Param k}
    (h : ∑ i, ∑ j, param k (a i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) =
      ∑ i, ∑ j, param k (b i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ))) : a = b :=
  (existsUnique_expansion _).unique rfl h

/-- A variable to a power does not divide zero in the canonical ring. -/
theorem param_X_pow_mul_injective (i : Fin 2) (n : ℕ) {r s : BringRing k}
    (h : param k (X i ^ n) * r = param k (X i ^ n) * s) : r = s := by
  obtain ⟨a, rfl⟩ := exists_expansion r
  obtain ⟨b, rfl⟩ := exists_expansion s
  rw [param_mul_expansion, param_mul_expansion] at h
  have h' := expansion_injective h
  have : a = b := by
    funext p q
    have e := congrFun (congrFun h' p) q
    ext d
    have := congrArg (fun r => r.coeff (Finsupp.single i n + d)) e
    simpa [X_pow_eq_monomial, coeff_monomial_mul] using this
  rw [this]

/-- **The coordinates `x₃` and `x₄` form a regular sequence in the canonical ring.** -/
theorem exists_of_pow_mul {m n : ℕ} {a b : BringRing k}
    (h : coord k 3 ^ m * a = coord k 4 ^ n * b) :
    ∃ r, a = coord k 4 ^ n * r ∧ b = coord k 3 ^ m * r := by
  have h3 : ∀ m, coord k 3 ^ m = param k (X 0 ^ m) := fun m => by rw [map_pow, param_zero]
  have h4 : ∀ m, coord k 4 ^ m = param k (X 1 ^ m) := fun m => by rw [map_pow, param_one]
  obtain ⟨c, hc⟩ := exists_expansion a
  obtain ⟨d, hd⟩ := exists_expansion b
  have h' := h
  rw [h3, h4, hc, hd, param_mul_expansion, param_mul_expansion] at h'
  have e := expansion_injective h'
  have key : ∀ i j, ∃ r, c i j = X 1 ^ n * r := fun i j =>
    exists_of_X_pow_mul (by decide : (0 : Fin 2) ≠ 1) (congrFun (congrFun e i) j)
  choose r hr using key
  have ha : a = coord k 4 ^ n *
      ∑ i, ∑ j, param k (r i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) := by
    rw [h4, param_mul_expansion, hc]
    simp only [hr]
  refine ⟨_, ha, param_X_pow_mul_injective 1 n ?_⟩
  rw [← h4, ← h, ha]; ring

/-- The coordinate `x₃ x₄` does not divide zero. -/
theorem coord_mul_regular : Submonoid.powers (coord k 3 * coord k 4) ≤
    nonZeroDivisors (BringRing k) := by
  rintro _ ⟨n, rfl⟩
  rw [mem_nonZeroDivisors_iff_right]
  intro r hr
  apply param_X_pow_mul_injective 0 n
  apply param_X_pow_mul_injective 1 n
  rw [mul_zero, mul_zero, map_pow, map_pow, param_zero, param_one, ← hr]
  simp only [mul_pow]; ring

/-! ### The two charts -/


/-- The restriction of the canonical ring to the chart `x₄ = 1`: the variable is `x₄`. -/
noncomputable def chart₄ (k : Type*) [CommRing k] :
    BringRing k →ₐ[k] Polynomial (Chart k) :=
  lift ![Polynomial.C (cx k 0) * Polynomial.X, Polynomial.C (cx k 1) * Polynomial.X,
      Polynomial.C (cx k 2) * Polynomial.X, Polynomial.C (cx k 3) * Polynomial.X, Polynomial.X]
    (by
      have := congrArg (fun f => Polynomial.C f * Polynomial.X) (isPoint_cx k).one
      simp only [map_add, map_one, map_zero] at this
      simp only [Matrix.cons_val]
      linear_combination this)
    (by
      have := congrArg (fun f => Polynomial.C f * Polynomial.X ^ 2) (isPoint_cx k).two
      simp only [map_add, map_mul, map_one, map_zero] at this
      simp only [Matrix.cons_val]
      linear_combination this)
    (by
      have := congrArg (fun f => Polynomial.C f * Polynomial.X ^ 3) (isPoint_cx k).three
      simp only [map_add, map_mul, map_one, map_zero] at this
      simp only [Matrix.cons_val]
      linear_combination this)

/-- The restriction of the canonical ring to the chart `x₃ = 1`: the variable is `x₃`. -/
noncomputable def chart₃ (k : Type*) [CommRing k] :
    BringRing k →ₐ[k] Polynomial (Chart k) :=
  lift ![Polynomial.C (cx k 0) * Polynomial.X, Polynomial.C (cx k 1) * Polynomial.X,
      Polynomial.C (cx k 2) * Polynomial.X, Polynomial.X, Polynomial.C (cx k 3) * Polynomial.X]
    (by
      have := congrArg (fun f => Polynomial.C f * Polynomial.X) (isPoint_cx k).one
      simp only [map_add, map_one, map_zero] at this
      simp only [Matrix.cons_val]
      linear_combination this)
    (by
      have := congrArg (fun f => Polynomial.C f * Polynomial.X ^ 2) (isPoint_cx k).two
      simp only [map_add, map_mul, map_one, map_zero] at this
      simp only [Matrix.cons_val]
      linear_combination this)
    (by
      have := congrArg (fun f => Polynomial.C f * Polynomial.X ^ 3) (isPoint_cx k).three
      simp only [map_add, map_mul, map_one, map_zero] at this
      simp only [Matrix.cons_val]
      linear_combination this)

/-- Every polynomial on a chart becomes a restriction after multiplication by a power of the
variable. -/
theorem exists_clear (f : BringRing k →ₐ[k] Polynomial (Chart k)) (z : BringRing k)
    (hz : f z = Polynomial.X) (x : Fin 4 → BringRing k)
    (hx : ∀ i, f (x i) = Polynomial.C (cx k i) * Polynomial.X) (F : Polynomial (Chart k)) :
    ∃ (n : ℕ) (a : BringRing k), f a = Polynomial.X ^ n * F := by
  have add : ∀ F G : Polynomial (Chart k), (∃ n a, f a = Polynomial.X ^ n * F) →
      (∃ n a, f a = Polynomial.X ^ n * G) → ∃ n a, f a = Polynomial.X ^ n * (F + G) := by
    rintro F G ⟨n, a, ha⟩ ⟨m, b, hb⟩
    exact ⟨n + m, z ^ m * a + z ^ n * b, by
      rw [map_add, map_mul, map_mul, map_pow, map_pow, hz, ha, hb]; ring⟩
  have mul : ∀ F G : Polynomial (Chart k), (∃ n a, f a = Polynomial.X ^ n * F) →
      (∃ n a, f a = Polynomial.X ^ n * G) → ∃ n a, f a = Polynomial.X ^ n * (F * G) := by
    rintro F G ⟨n, a, ha⟩ ⟨m, b, hb⟩
    exact ⟨n + m, a * b, by rw [map_mul, ha, hb]; ring⟩
  have const : ∀ c : Chart k, ∃ n a, f a = Polynomial.X ^ n * Polynomial.C c := by
    intro c
    obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective c
    induction p using MvPolynomial.induction_on with
    | C a =>
      refine ⟨0, algebraMap k _ a, ?_⟩
      rw [pow_zero, one_mul, AlgHom.commutes]; rfl
    | add p q hp hq => rw [map_add, map_add]; exact add _ _ hp hq
    | mul_X p i hp =>
      rw [map_mul, map_mul]
      exact mul _ _ hp ⟨1, x i, by rw [hx, pow_one]; exact mul_comm (Polynomial.C (cx k i)) Polynomial.X⟩
  induction F using Polynomial.induction_on' with
  | add p q hp hq => exact add _ _ hp hq
  | monomial n c =>
    rw [← Polynomial.C_mul_X_pow_eq_monomial]
    exact mul _ _ (const c) ⟨0, z ^ n, by rw [map_pow, hz, pow_zero, one_mul]⟩

/-! ### The overlap -/

/-- The overlap of the two charts: the chart `x₄ = 1` where `x₃` is invertible. -/
abbrev Overlap (k : Type*) [CommRing k] : Type _ := Localization.Away (cx k 3)

/-- The inverse of `x₃` on the overlap. -/
noncomputable def inv₃ (k : Type*) [CommRing k] : Overlap k :=
  IsLocalization.Away.invSelf (cx k 3)

theorem mul_inv₃ : algebraMap (Chart k) (Overlap k) (cx k 3) * inv₃ k = 1 :=
  IsLocalization.Away.mul_invSelf _

/-- Scaling a point so that another coordinate becomes `1`. -/
theorem IsPoint.scale {B : Type*} [CommRing B] {a b c u v : B} (h : IsPoint a b c u)
    (hv : u * v = 1) : IsPoint (a * v) (b * v) (c * v) v where
  one := by linear_combination v * h.one - hv
  two := by linear_combination v ^ 2 * h.two - (a * v + b * v + c * v + v) * hv
  three := by
    linear_combination v ^ 3 * h.three -
      (a * v * (b * v) + a * v * (c * v) + b * v * (c * v) + a * v * v + b * v * v + c * v * v) * hv

theorem IsPoint.map {B B' : Type*} [CommRing B] [CommRing B'] (f : B →+* B') {a b c u : B}
    (h : IsPoint a b c u) : IsPoint (f a) (f b) (f c) (f u) where
  one := by simpa using congrArg f h.one
  two := by simpa using congrArg f h.two
  three := by simpa using congrArg f h.three

/-- The restriction from the chart `x₄ = 1` to the overlap. -/
noncomputable def res₄ (k : Type*) [CommRing k] : Chart k →ₐ[k] Overlap k :=
  IsScalarTower.toAlgHom k (Chart k) (Overlap k)

/-- The restriction from the chart `x₃ = 1` to the overlap: the coordinates are divided by
`x₃`. -/
noncomputable def res₃ (k : Type*) [CommRing k] : Chart k →ₐ[k] Overlap k :=
  chartLift ![res₄ k (cx k 0) * inv₃ k, res₄ k (cx k 1) * inv₃ k, res₄ k (cx k 2) * inv₃ k, inv₃ k]
    (((isPoint_cx k).map (res₄ k).toRingHom).scale mul_inv₃)

/-- The localisation of the canonical ring where `x₃` and `x₄` are both invertible. -/
abbrev Big (k : Type*) [CommRing k] : Type _ := Localization.Away (coord k 3 * coord k 4)

section Big

variable (k)

/-- An element of the canonical ring in `Big k`. -/
noncomputable def toBig : BringRing k →ₐ[k] Big k := IsScalarTower.toAlgHom k _ _

theorem toBig_injective : Function.Injective (toBig k) :=
  IsLocalization.injective _ coord_mul_regular

/-- The inverse of `x₃` in `Big k`. -/
noncomputable def i₃ : Big k :=
  toBig k (coord k 4) * IsLocalization.Away.invSelf (coord k 3 * coord k 4)
/-- The inverse of `x₄` in `Big k`. -/
noncomputable def i₄ : Big k :=
  toBig k (coord k 3) * IsLocalization.Away.invSelf (coord k 3 * coord k 4)

theorem mul_i₃ : toBig k (coord k 3) * i₃ k = 1 := by
  rw [i₃, ← mul_assoc, ← map_mul]; exact IsLocalization.Away.mul_invSelf _
theorem mul_i₄ : toBig k (coord k 4) * i₄ k = 1 := by
  rw [i₄, ← mul_assoc, ← map_mul, mul_comm (coord k 4)]; exact IsLocalization.Away.mul_invSelf _

theorem big₄ : IsPoint (toBig k (coord k 0) * i₄ k) (toBig k (coord k 1) * i₄ k)
    (toBig k (coord k 2) * i₄ k) (toBig k (coord k 3) * i₄ k) := by
  have h1 := congrArg (toBig k) (rel_one (k := k))
  have h2 := congrArg (toBig k) (rel_two (k := k))
  have h3 := congrArg (toBig k) (rel_three (k := k))
  simp only [map_add, map_mul, map_zero] at h1 h2 h3
  have h := mul_i₄ k
  generalize toBig k (coord k 0) = a at *
  generalize toBig k (coord k 1) = b at *
  generalize toBig k (coord k 2) = c at *
  generalize toBig k (coord k 3) = d at *
  generalize toBig k (coord k 4) = e at *
  generalize i₄ k = v at *
  refine ⟨?_, ?_, ?_⟩
  · linear_combination v * h1 - h
  · linear_combination v ^ 2 * h2 - v * (a + b + c + d) * h
  · linear_combination v ^ 3 * h3 - v ^ 2 * (a * b + a * c + a * d + b * c + b * d + c * d) * h

/-- The chart `x₄ = 1` in `Big k`. -/
noncomputable def big₄Hom : Chart k →ₐ[k] Big k :=
  chartLift ![toBig k (coord k 0) * i₄ k, toBig k (coord k 1) * i₄ k, toBig k (coord k 2) * i₄ k,
    toBig k (coord k 3) * i₄ k] (big₄ k)

/-- The overlap in `Big k`. -/
noncomputable def ovHom : Overlap k →ₐ[k] Big k :=
  IsLocalization.liftAlgHom (M := Submonoid.powers (cx k 3)) (f := big₄Hom k) (by
    rintro ⟨_, n, rfl⟩
    change IsUnit (big₄Hom k (cx k 3 ^ n))
    rw [map_pow]
    refine IsUnit.pow n (isUnit_iff_exists_inv.2 ⟨toBig k (coord k 4) * i₃ k, ?_⟩)
    have e : big₄Hom k (cx k 3) = toBig k (coord k 3) * i₄ k := chartLift_cx _ _ 3
    rw [e]
    linear_combination toBig k (coord k 4) * i₄ k * mul_i₃ k + mul_i₄ k)

theorem ovHom_res₄ (a : Chart k) : ovHom k (res₄ k a) = big₄Hom k a :=
  IsLocalization.lift_eq _ _

theorem ovHom_inv₃ : ovHom k (inv₃ k) = toBig k (coord k 4) * i₃ k := by
  have h := congrArg (ovHom k) (mul_inv₃ (k := k))
  rw [map_mul, map_one] at h
  have e : ovHom k (algebraMap _ _ (cx k 3)) = toBig k (coord k 3) * i₄ k :=
    (ovHom_res₄ k _).trans (chartLift_cx _ _ 3)
  rw [e] at h
  linear_combination toBig k (coord k 4) * i₃ k * h - ovHom k (inv₃ k) *
    (toBig k (coord k 4) * i₄ k * mul_i₃ k + mul_i₄ k)

/-- Polynomials on the overlap in `Big k`; the variable is `x₄`. -/
noncomputable def ovPoly : Polynomial (Overlap k) →ₐ[k] Big k :=
  Polynomial.eval₂AlgHom (ovHom k) (toBig k (coord k 4)) fun _ => mul_comm _ _

/-- A polynomial on the chart `x₄ = 1`, on the overlap. -/
noncomputable def polyRes₄ : Polynomial (Chart k) →ₐ[k] Polynomial (Overlap k) :=
  Polynomial.mapAlgHom (res₄ k)

/-- A polynomial on the chart `x₃ = 1`, on the overlap: the variable `x₃` is `x₃ / x₄` times the
variable `x₄`. -/
noncomputable def polyRes₃ : Polynomial (Chart k) →ₐ[k] Polynomial (Overlap k) :=
  Polynomial.eval₂AlgHom (((Polynomial.CAlgHom (R := Overlap k)).restrictScalars k).comp (res₃ k))
    (Polynomial.C (res₄ k (cx k 3)) * Polynomial.X) fun _ => mul_comm _ _

theorem polyRes₄_C (a : Chart k) : polyRes₄ k (Polynomial.C a) = Polynomial.C (res₄ k a) :=
  Polynomial.map_C _
theorem polyRes₄_X : polyRes₄ k Polynomial.X = Polynomial.X := Polynomial.map_X _
theorem polyRes₃_C (a : Chart k) : polyRes₃ k (Polynomial.C a) = Polynomial.C (res₃ k a) :=
  Polynomial.eval₂_C _ _
theorem polyRes₃_X :
    polyRes₃ k Polynomial.X = Polynomial.C (res₄ k (cx k 3)) * Polynomial.X :=
  Polynomial.eval₂_X _ _
theorem ovPoly_C (a : Overlap k) : ovPoly k (Polynomial.C a) = ovHom k a :=
  Polynomial.eval₂_C _ _
theorem ovPoly_X : ovPoly k Polynomial.X = toBig k (coord k 4) := Polynomial.eval₂_X _ _

theorem res₃_cx (i : Fin 4) : res₃ k (cx k i) = ![res₄ k (cx k 0) * inv₃ k,
    res₄ k (cx k 1) * inv₃ k, res₄ k (cx k 2) * inv₃ k, inv₃ k] i := chartLift_cx _ _ i

theorem big₄Hom_cx (i : Fin 4) : big₄Hom k (cx k i) = ![toBig k (coord k 0) * i₄ k,
    toBig k (coord k 1) * i₄ k, toBig k (coord k 2) * i₄ k, toBig k (coord k 3) * i₄ k] i :=
  chartLift_cx _ _ i

theorem chart₄_coord (i : Fin 5) : chart₄ k (coord k i) = ![Polynomial.C (cx k 0) * Polynomial.X,
    Polynomial.C (cx k 1) * Polynomial.X, Polynomial.C (cx k 2) * Polynomial.X,
    Polynomial.C (cx k 3) * Polynomial.X, Polynomial.X] i := lift_coord _ _ _ _ i

theorem chart₃_coord (i : Fin 5) : chart₃ k (coord k i) = ![Polynomial.C (cx k 0) * Polynomial.X,
    Polynomial.C (cx k 1) * Polynomial.X, Polynomial.C (cx k 2) * Polynomial.X,
    Polynomial.X, Polynomial.C (cx k 3) * Polynomial.X] i := lift_coord _ _ _ _ i

/-- The two restrictions of an element of the canonical ring agree on the overlap. -/
theorem polyRes_chart (r : BringRing k) :
    polyRes₄ k (chart₄ k r) = polyRes₃ k (chart₃ k r) := by
  have : (polyRes₄ k).comp (chart₄ k) = (polyRes₃ k).comp (chart₃ k) := by
    have h : Polynomial.C (res₄ k (cx k 3)) * Polynomial.C (inv₃ k) = 1 := by
      rw [← Polynomial.C_mul, ← Polynomial.C_1]; exact congrArg _ mul_inv₃
    apply hom_ext
    intro i
    simp only [AlgHom.comp_apply, chart₄_coord, chart₃_coord]
    fin_cases i <;>
      simp only [Fin.reduceFinMk, Matrix.cons_val, map_mul, polyRes₄_C, polyRes₄_X, polyRes₃_C,
        polyRes₃_X, res₃_cx, Fin.zero_eta, Fin.mk_one]
    · linear_combination -(Polynomial.C (res₄ k (cx k 0)) * Polynomial.X) * h
    · linear_combination -(Polynomial.C (res₄ k (cx k 1)) * Polynomial.X) * h
    · linear_combination -(Polynomial.C (res₄ k (cx k 2)) * Polynomial.X) * h
    · linear_combination -Polynomial.X * h
  exact DFunLike.congr_fun this r

theorem ovPoly_chart₄ (r : BringRing k) : ovPoly k (polyRes₄ k (chart₄ k r)) = toBig k r := by
  have : ((ovPoly k).comp (polyRes₄ k)).comp (chart₄ k) = toBig k := by
    apply hom_ext
    intro i
    simp only [AlgHom.comp_apply, chart₄_coord]
    have h := mul_i₄ k
    fin_cases i <;>
      simp only [Fin.reduceFinMk, Matrix.cons_val, map_mul, polyRes₄_C, polyRes₄_X, ovPoly_C,
        ovPoly_X, ovHom_res₄, big₄Hom_cx, Fin.zero_eta, Fin.mk_one]
    · linear_combination toBig k (coord k 0) * h
    · linear_combination toBig k (coord k 1) * h
    · linear_combination toBig k (coord k 2) * h
    · linear_combination toBig k (coord k 3) * h
  exact DFunLike.congr_fun this r

theorem chart₄_injective : Function.Injective (chart₄ k) := fun r s h =>
  toBig_injective k (by rw [← ovPoly_chart₄, ← ovPoly_chart₄, h])

theorem chart₃_injective : Function.Injective (chart₃ k) := fun r s h =>
  toBig_injective k (by
    rw [← ovPoly_chart₄, ← ovPoly_chart₄, polyRes_chart, polyRes_chart, h])

/-- **Gluing.** Two polynomials on the charts that agree on the overlap are the restrictions of
one element of the canonical ring. -/
theorem existsUnique_glue {F G : Polynomial (Chart k)} (h : polyRes₄ k F = polyRes₃ k G) :
    ∃! r, chart₄ k r = F ∧ chart₃ k r = G := by
  obtain ⟨n, a, ha⟩ := exists_clear (chart₄ k) (coord k 4) (chart₄_coord k 4)
    ![coord k 0, coord k 1, coord k 2, coord k 3]
    (by intro i; fin_cases i <;> exact chart₄_coord k _) F
  obtain ⟨m, b, hb⟩ := exists_clear (chart₃ k) (coord k 3) (chart₃_coord k 3)
    ![coord k 0, coord k 1, coord k 2, coord k 4]
    (by intro i; fin_cases i <;> exact chart₃_coord k _) G
  have ha' : toBig k a = toBig k (coord k 4) ^ n * ovPoly k (polyRes₄ k F) := by
    rw [← ovPoly_chart₄, ha, map_mul, map_mul, map_pow, map_pow, polyRes₄_X, ovPoly_X]
  have hX : ovPoly k (polyRes₃ k Polynomial.X) = toBig k (coord k 3) := by
    rw [← ovPoly_chart₄, polyRes_chart]; exact congrArg _ (congrArg _ (chart₃_coord k 3).symm)
  have hb' : toBig k b = toBig k (coord k 3) ^ m * ovPoly k (polyRes₃ k G) := by
    rw [← ovPoly_chart₄, polyRes_chart, hb, map_mul, map_mul, map_pow, map_pow, hX]
  obtain ⟨r, h1, h2⟩ := exists_of_pow_mul (m := m) (n := n) (a := a) (b := b)
    (toBig_injective k (by
      rw [map_mul, map_mul, map_pow, map_pow, ha', hb', h]; ring))
  refine ⟨r, ⟨?_, ?_⟩, fun s hs => chart₄_injective k ?_⟩
  · have e : Polynomial.X ^ n * chart₄ k r = Polynomial.X ^ n * F := by
      rw [← ha, h1, map_mul, map_pow]; exact congrArg (fun z => z ^ n * _) (chart₄_coord k 4).symm
    exact (Polynomial.monic_X_pow n).isRegular.left e
  · have e : Polynomial.X ^ m * chart₃ k r = Polynomial.X ^ m * G := by
      rw [← hb, h2, map_mul, map_pow]; exact congrArg (fun z => z ^ m * _) (chart₃_coord k 3).symm
    exact (Polynomial.monic_X_pow m).isRegular.left e
  · rw [hs.1]
    have e : Polynomial.X ^ n * chart₄ k r = Polynomial.X ^ n * F := by
      rw [← ha, h1, map_mul, map_pow]; exact congrArg (fun z => z ^ n * _) (chart₄_coord k 4).symm
    exact ((Polynomial.monic_X_pow n).isRegular.left e).symm

end Big

end QOU.BringCanonicalRing
