import QOU.Core.AngledGluingSymplectic
import Mathlib.Algebra.Star.BigOperators

/-!
# Neumann's gluing equations over a commutative ring

A gluing `G` of ideal tetrahedra, with curves `l j`, `m j` in the vertex links that form a symplectic
basis of the homology. `ϖ` is an element of the ring that stands for `πi`.

* `logTriple ϖ a b`: the values `a, -b, b − a + ϖ` at the three edge pairs of a tetrahedron. For
  `a = log z`, `b = log (1 − z)` and `ϖ = πi` these are the log-parameters (2.5); for `(c', c'')` and
  `ϖ = 1` they are the numbers `η` (2.8).
* `row N`: a row of the integer matrix `U` of the source, where `N k` counts how often an edge or a curve
  meets the edge pair `k`, for a curve with sign. `sum_count` gives the equations (2.2) and (2.6), with
  `d(E) = 2 − Σ ε` and `d(C) = −Σ ± ε` (Lemmas 2.1 and 2.2).
* `IsSolution`: the equation `U c = d`, in the form of Proposition 2.3; `isSolution_iff` is that
  proposition.
* `symplectic_row`: Lemma 3.2 in terms of the matrix `U`.
* `IsCoreLength`: the length `r u + s v` of the core of the filling with `p u + q v = 2ϖ`, `p s − q r = 1`;
  `IsCoreLength.mul_add_star` is Lemma 3.1.
* `sum_length`: the sum of the lengths from the logarithms, with a solution of `U c = d`.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §§2, 3.
-- Ref: [neumann-zagier-1985] Neumann, Zagier, *Volumes of hyperbolic three-manifolds*, Proposition 4.3.
-/

set_option autoImplicit false

namespace QOU.Core.NeumannGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.AngledGluing Finset

variable {n : ℕ} {G : Gluing n} {R : Type*} [CommRing R]

/-- The values `a, -b, b − a + ϖ` at the three edge pairs. -/
def logTriple (ϖ : R) (a b : Fin n → R) (x : Fin n × Fin 3) : R :=
  ![a x.1, -b x.1, b x.1 - a x.1 + ϖ] x.2

theorem sum_logTriple (ϖ : R) (a b : Fin n → R) (i : Fin n) :
    ∑ c, logTriple ϖ a b (i, c) = ϖ := by
  rw [Fin.sum_univ_three]
  show a i + -b i + (b i - a i + ϖ) = ϖ
  ring

/-! ## The matrix of the equations -/

/-- How often an edge meets an edge pair. -/
noncomputable def edgeCount (G : Gluing n) (φ : Flag n) (k : Fin n × Fin 3) : ℤ :=
  edgeSum G (Pi.single k 1) φ

/-- How often a curve passes an edge pair, with sign. -/
def curveCount {h : G.WellFormed} (C : (linkSides h).Curve) (k : Fin n × Fin 3) : ℤ :=
  C.eval (linkCochain (Pi.single k 1))

/-- A row of the matrix `U`, applied to `(a', a'')`. -/
def row (N : Fin n × Fin 3 → ℤ) (a' a'' : Fin n → R) : R :=
  ∑ i, (((N (i, 0) - N (i, 2) : ℤ) : R) * a' i + ((N (i, 2) - N (i, 1) : ℤ) : R) * a'' i)

/-- The sum of the numbers `ε`, which are `1` at the third edge pair and `0` at the others. -/
def epsilonSum (N : Fin n × Fin 3 → ℤ) : ℤ := ∑ i, N (i, 2)

private theorem eq_sum_single {M : Type*} [AddCommGroup M] (x : Fin n × Fin 3 → M)
    (y : Fin n × Fin 3) : x y = ∑ k, (Pi.single k 1 : Fin n × Fin 3 → ℤ) y • x k := by
  simp [Pi.single_apply]

theorem edgeSum_eq_count (x : Fin n × Fin 3 → R) (φ : Flag n) :
    edgeSum G x φ = ∑ k, edgeCount G φ k • x k := by
  simp only [edgeCount, edgeSum, cycleSum_eq_sum_range, sum_smul]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => eq_sum_single x _

theorem eval_eq_count {h : G.WellFormed} (C : (linkSides h).Curve) (x : Fin n × Fin 3 → R) :
    C.eval (linkCochain x) = ∑ k, curveCount C k • x k := by
  simp only [curveCount, Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, sum_smul,
    smul_assoc]
  rw [sum_comm]
  refine sum_congr rfl fun _ _ => ?_
  rw [← smul_sum, ← eq_sum_single]

/-- **The equations** (2.2) and (2.6). -/
theorem sum_count (N : Fin n × Fin 3 → ℤ) (ϖ : R) (a b : Fin n → R) :
    ∑ k, N k • logTriple ϖ a b k = row N a b + epsilonSum N * ϖ := by
  rw [Fintype.sum_prod_type, row, epsilonSum, Int.cast_sum, sum_mul, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [Fin.sum_univ_three]
  show N (i, 0) • a i + N (i, 1) • -b i + N (i, 2) • (b i - a i + ϖ) = _
  simp only [zsmul_eq_mul]
  push_cast
  ring

/-- The equation at an edge, with `d(E) = 2 − Σ ε` (Lemma 2.1). -/
theorem edgeSum_logTriple (ϖ : R) (a b : Fin n → R) (φ : Flag n) :
    edgeSum G (logTriple ϖ a b) φ = 2 * ϖ ↔
      row (edgeCount G φ) a b = ((2 - epsilonSum (edgeCount G φ) : ℤ) : R) * ϖ := by
  rw [edgeSum_eq_count, sum_count, ← eq_sub_iff_add_eq, ← sub_mul]
  push_cast
  rfl

/-- The equation at a curve, with `d(C) = −Σ ± ε` (Lemma 2.2). -/
theorem eval_logTriple {h : G.WellFormed} (C : (linkSides h).Curve) (ϖ : R) (a b : Fin n → R) :
    C.eval (linkCochain (logTriple ϖ a b)) =
      row (curveCount C) a b - ((-epsilonSum (curveCount C) : ℤ) : R) * ϖ := by
  rw [eval_eq_count, sum_count]
  push_cast
  ring

/-- **The equation `(∗)`, `U c = d`**, in the form of Proposition 2.3: for the numbers `η`, the sum
around every edge is `2`, and the sums along the curves `l j`, `m j` are `0`. -/
structure IsSolution (h : G.WellFormed) {ι : Type*} (l m : ι → (linkSides h).Curve)
    (c' c'' : Fin n → R) : Prop where
  edge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logTriple 1 c' c'') φ = 2
  l : ∀ j, (l j).eval (linkCochain (logTriple 1 c' c'')) = 0
  m : ∀ j, (m j).eval (linkCochain (logTriple 1 c' c'')) = 0

/-- **Proposition 2.3**: the equation `U c = d`. -/
theorem isSolution_iff (h : G.WellFormed) {ι : Type*} (l m : ι → (linkSides h).Curve)
    (c' c'' : Fin n → R) : IsSolution h l m c' c'' ↔
      (∀ φ : Flag n, φ.2.1 ≠ φ.2.2 →
        row (edgeCount G φ) c' c'' = ((2 - epsilonSum (edgeCount G φ) : ℤ) : R)) ∧
      (∀ j, row (curveCount (l j)) c' c'' = ((-epsilonSum (curveCount (l j)) : ℤ) : R)) ∧
      ∀ j, row (curveCount (m j)) c' c'' = ((-epsilonSum (curveCount (m j)) : ℤ) : R) := by
  have h1 : ∀ φ, edgeSum G (logTriple 1 c' c'') φ = 2 ↔
      row (edgeCount G φ) c' c'' = ((2 - epsilonSum (edgeCount G φ) : ℤ) : R) := fun φ => by
    have := edgeSum_logTriple (G := G) 1 c' c'' φ
    rwa [mul_one, mul_one] at this
  have h2 : ∀ C : (linkSides h).Curve, C.eval (linkCochain (logTriple 1 c' c'')) = 0 ↔
      row (curveCount C) c' c'' = ((-epsilonSum (curveCount C) : ℤ) : R) := fun C => by
    rw [eval_logTriple, mul_one, sub_eq_zero]
  simp only [← h1, ← h2]
  exact ⟨fun H => ⟨H.edge, H.l, H.m⟩, fun H => ⟨H.1, H.2.1, H.2.2⟩⟩

/-- **Lemma 3.2**: if `R x = R y = 0` for the rows `R` of the edges, then `2 xᵗ J y = (C x)ᵗ J (C y)` for
the rows `C` of the curves `m j`, `l j`. -/
theorem symplectic_row (h48 : IsLeftRegular (48 : R)) (h : G.WellFormed) {ι : Type*} [Fintype ι]
    {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis R l m)
    (x' x'' y' y'' : Fin n → R)
    (hx : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → row (edgeCount G φ) x' x'' = 0)
    (hy : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → row (edgeCount G φ) y' y'' = 0) :
    2 * ∑ i, (x' i * y'' i - x'' i * y' i) =
      ∑ j, (row (curveCount (m j)) x' x'' * row (curveCount (l j)) y' y'' -
        row (curveCount (l j)) x' x'' * row (curveCount (m j)) y' y'') := by
  have h1 : ∀ (N : Fin n × Fin 3 → ℤ) (a' a'' : Fin n → R),
      ∑ k, N k • logTriple 0 a' a'' k = row N a' a'' := fun N a' a'' => by
    rw [sum_count, mul_zero, add_zero]
  have h2 : ∀ a' a'' : Fin n → R, (∀ φ : Flag n, φ.2.1 ≠ φ.2.2 →
      row (edgeCount G φ) a' a'' = 0) → IsTangent G (logTriple 0 a' a'') :=
    fun a' a'' ha => ⟨sum_logTriple 0 a' a'', fun φ hφ => by rw [edgeSum_eq_count, h1, ha φ hφ]⟩
  have key := (h2 _ _ hx).symplectic h48 h hB (h2 _ _ hy)
  simp only [eval_eq_count, h1] at key
  rw [← key, omega]
  congr 1
  refine sum_congr rfl fun i _ => ?_
  show _ = -x'' i * y' i - x' i * -y'' i
  ring

/-! ## The lengths -/

theorem edgeSum_sub_mul (x y : Fin n × Fin 3 → R) (r : R) (φ : Flag n) :
    edgeSum G (fun k => x k - r * y k) φ = edgeSum G x φ - r * edgeSum G y φ := by
  simp only [edgeSum, cycleSum_eq_sum_range, sum_sub_distrib, mul_sum]

theorem eval_sub_mul {h : G.WellFormed} (C : (linkSides h).Curve) (x y : Fin n × Fin 3 → R) (r : R) :
    C.eval (linkCochain fun k => x k - r * y k) =
      C.eval (linkCochain x) - r * C.eval (linkCochain y) := by
  simp only [Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, smul_sub, sum_sub_distrib,
    zsmul_eq_mul, mul_sum]
  congr 1
  exact sum_congr rfl fun _ _ => by ring

/-- The difference of the logarithms and `ϖ` times a solution is a tangent direction. -/
theorem IsSolution.isTangent {h : G.WellFormed} {ι : Type*} {l m : ι → (linkSides h).Curve}
    {c' c'' : Fin n → R} (hc : IsSolution h l m c' c'') {ϖ : R} {a b : Fin n → R}
    (hL : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logTriple ϖ a b) φ = 2 * ϖ) :
    IsTangent G fun k => logTriple ϖ a b k - ϖ * logTriple 1 c' c'' k where
  tet i := by rw [sum_sub_distrib, ← mul_sum, sum_logTriple, sum_logTriple, mul_one, sub_self]
  edge φ hφ := by
    rw [edgeSum_sub_mul, hL φ hφ, hc.edge φ hφ]
    ring

variable [StarRing R]

/-- **The complex length of the core of a filling** with `p u + q v = 2ϖ`. -/
def IsCoreLength (ϖ u v lam : R) : Prop :=
  (u = 0 ∧ v = 0 ∧ lam = 0) ∨
    ∃ p q r s : ℤ, p * s - q * r = 1 ∧ p * u + q * v = 2 * ϖ ∧ lam = r * u + s * v

/-- **Lemma 3.1.** -/
theorem IsCoreLength.mul_add_star {ϖ u v lam : R} (hϖ : star ϖ = -ϖ)
    (h : IsCoreLength ϖ u v lam) : 2 * ϖ * (lam + star lam) = u * star v - v * star u := by
  obtain ⟨rfl, rfl, rfl⟩ | ⟨p, q, r, s, h1, h2, rfl⟩ := h
  · simp
  · have h1' : (p * s - q * r : R) = 1 := by exact_mod_cast congrArg (Int.cast (R := R)) h1
    have h3 := congrArg star h2
    simp only [star_add, star_mul', star_intCast, hϖ, star_ofNat] at h3 ⊢
    linear_combination (-(r * star u + s * star v)) * h2 + (r * u + s * v) * h3 +
      (u * star v - v * star u) * h1'

theorem isTangent_star {x : Fin n × Fin 3 → R} (hx : IsTangent G x) :
    IsTangent G fun k => star (x k) where
  tet i := by rw [← star_sum, hx.tet, star_zero]
  edge φ hφ := by
    have := congrArg star (hx.edge φ hφ)
    simpa only [edgeSum, cycleSum_eq_sum_range, star_sum, star_zero] using this

theorem eval_star {h : G.WellFormed} (C : (linkSides h).Curve) (x : Fin n × Fin 3 → R) :
    C.eval (linkCochain fun k => star (x k)) = star (C.eval (linkCochain x)) := by
  simp only [Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, star_sum, star_zsmul]

/-- **The sum of the lengths**, in terms of the logarithms and a solution `c` of `U c = d`. -/
theorem sum_length (h48 : IsLeftRegular (48 : R)) (h : G.WellFormed) {ι : Type*} [Fintype ι]
    {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis R l m) {ϖ : R}
    (hϖ : star ϖ = -ϖ) {a b : Fin n → R}
    (hL : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logTriple ϖ a b) φ = 2 * ϖ)
    {c' c'' : Fin n → R} (hc : IsSolution h l m c' c'') {lam : ι → R}
    (hlam : ∀ j, IsCoreLength ϖ ((m j).eval (linkCochain (logTriple ϖ a b)))
      ((l j).eval (linkCochain (logTriple ϖ a b))) (lam j)) :
    2 * (ϖ * ∑ j, (lam j + star (lam j))) = 2 * ∑ i,
      ((a i - ϖ * c' i) * star (b i - ϖ * c'' i) - (b i - ϖ * c'' i) * star (a i - ϖ * c' i)) := by
  have hx := hc.isTangent hL
  have key := hx.symplectic h48 h hB (isTangent_star hx)
  simp only [eval_star, eval_sub_mul, hc.l, hc.m, mul_zero, sub_zero, omega] at key
  rw [sum_congr rfl fun j _ => ((hlam j).mul_add_star hϖ).symm, ← mul_sum] at key
  rw [← mul_assoc, ← key]
  congr 1
  refine sum_congr rfl fun i _ => ?_
  show (-b i - ϖ * -c'' i) * star (a i - ϖ * c' i) - (a i - ϖ * c' i) * star (-b i - ϖ * -c'' i) = _
  rw [show -b i - ϖ * -c'' i = -(b i - ϖ * c'' i) by ring, star_neg]
  ring

/-- The difference of a solution and its conjugate is a tangent direction without periods, so it
pairs to `0` with every tangent direction. -/
theorem sum_sub_star (h48 : IsLeftRegular (48 : R)) (h : G.WellFormed) {ι : Type*} [Fintype ι]
    {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis R l m) {ϖ : R} {a b : Fin n → R}
    (hL : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logTriple ϖ a b) φ = 2 * ϖ)
    {c' c'' : Fin n → R} (hc : IsSolution h l m c' c'') :
    2 * ∑ i, ((c' i - star (c' i)) * (b i - ϖ * c'' i) -
      (c'' i - star (c'' i)) * (a i - ϖ * c' i)) = 0 := by
  let x : Fin n × Fin 3 → R := fun k => logTriple 1 c' c'' k - 1 * star (logTriple 1 c' c'' k)
  have hx : IsTangent G x := by
    refine ⟨fun i => ?_, fun φ hφ => ?_⟩
    · rw [sum_sub_distrib, ← mul_sum, ← star_sum, sum_logTriple, star_one, one_mul, sub_self]
    · have := congrArg star (hc.edge φ hφ)
      simp only [edgeSum, cycleSum_eq_sum_range, star_sum, star_ofNat] at this
      rw [edgeSum_sub_mul, hc.edge φ hφ]
      simp only [edgeSum, cycleSum_eq_sum_range]
      rw [this, one_mul, sub_self]
  have he : ∀ C : (linkSides h).Curve, C.eval (linkCochain (logTriple 1 c' c'')) = 0 →
      C.eval (linkCochain x) = 0 := fun C hC => by
    rw [eval_sub_mul, eval_star, hC, star_zero, mul_zero, sub_zero]
  have key := hx.symplectic h48 h hB (hc.isTangent hL)
  simp only [he _ (hc.l _), he _ (hc.m _), zero_mul, sub_zero, sum_const_zero, omega] at key
  rw [← key]
  congr 1
  refine sum_congr rfl fun i _ => ?_
  show _ = (-c'' i - 1 * star (-c'' i)) * (a i - ϖ * c' i) -
    (c' i - 1 * star (c' i)) * (-b i - ϖ * -c'' i)
  rw [star_neg]
  ring

end QOU.Core.NeumannGluing
