import MathlibExt.QuantumSL2.ArcDiagrams
import MathlibExt.QuantumSL2.KauffmanCrossing
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Polynomial.Chebyshev

/-!
# Maps that slide past a Kauffman crossing are combinations of noncrossing diagrams

Let `M m` be the `m`-th tensor power of a free module of rank two over a commutative ring `R` (`TensorTower`), let the matrices `c`
and `d` of a coform and a form be inverse to each other, and let `a s = 1` with loop value `δ = -(a² + s²)`. Suppose that
`δ² - 4` is not a zero divisor. A linear map `M a → M b` that commutes with the operators of a further strand for the crossing
`a + s (c ⊗ d)` and for its inverse is a combination of the maps of noncrossing diagrams (`mem_span_of_isPass`), if some values of
Chebyshev polynomials at `δ` are not zero divisors. These maps are always independent (`linearIndependent_bendMap`). No basis of
the module is preferred.

The proof passes to the total ring of fractions `K` of `R[X]`. There the module has a basis of two isotropic vectors, in which the
crossing is `s • braiding a²` (`exists_isotropic_basis`), so that the result for that basis applies. The dual pair of
`TensorTower.exists_dual` brings the coefficients back to `R`.
-/

set_option autoImplicit false

open TensorProduct Polynomial

namespace MathlibExt.QuantumSL2

namespace TensorTower

section Isotropic

variable {S : Type*} [CommRing S]

/-- The matrix of the form in the new basis. -/
def formConj (g : Fin 2 → Fin 2 → S) (d : Fin 2 × Fin 2 → S) : Fin 2 × Fin 2 → S := fun x =>
  g 0 x.1 * g 0 x.2 * d (0, 0) + g 0 x.1 * g 1 x.2 * d (0, 1) + g 1 x.1 * g 0 x.2 * d (1, 0) + g 1 x.1 * g 1 x.2 * d (1, 1)

/-- Two matrices of a coform and a form that are inverse to each other. -/
structure Inv (c d : Fin 2 × Fin 2 → S) : Prop where
  cd : ∀ x y, c (x, 0) * d (0, y) + c (x, 1) * d (1, y) = if x = y then 1 else 0
  dc : ∀ x y, d (x, 0) * c (0, y) + d (x, 1) * c (1, y) = if x = y then 1 else 0

/-- One snake identity is enough. -/
theorem Inv.of_snake {c d : Fin 2 × Fin 2 → S} (h : ∀ m k, ∑ n, c (m, n) * d (n, k) = if m = k then 1 else 0) : Inv c d := by
  refine ⟨fun x y => by rw [← h, Fin.sum_univ_two], ?_⟩
  obtain ⟨k, hk, h0, h1, h2, h3⟩ := exists_coform_eq h
  intro x y
  fin_cases x <;> fin_cases y <;> simp [h0, h1, h2, h3] <;> first | linear_combination hk | ring

theorem Inv.map {S' : Type*} [CommRing S'] (φ : S →+* S') {c d : Fin 2 × Fin 2 → S} (h : Inv c d) :
    Inv (fun x => φ (c x)) (fun x => φ (d x)) where
  cd x y := by rw [← map_mul, ← map_mul, ← map_add, h.cd]; split_ifs <;> simp
  dc x y := by rw [← map_mul, ← map_mul, ← map_add, h.dc]; split_ifs <;> simp

theorem Inv.isUnit {c d : Fin 2 × Fin 2 → S} (h : Inv c d) : IsUnit (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0)) := by
  refine isUnit_iff_exists_inv.2 ⟨d (0, 0) * d (1, 1) - d (0, 1) * d (1, 0), ?_⟩
  have h0 := h.cd 0 0; have h1 := h.cd 0 1; have h2 := h.cd 1 0; have h3 := h.cd 1 1
  simp at h0 h1 h2 h3
  linear_combination (c (1, 0) * d (0, 1) + c (1, 1) * d (1, 1)) * h0 - (c (1, 0) * d (0, 0) + c (1, 1) * d (1, 0)) * h1 + h3

theorem Inv.conj {c d : Fin 2 × Fin 2 → S} (H : Inv c d) {g h : Fin 2 → Fin 2 → S}
    (gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0)
    (hg : ∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0) : Inv (coformConj h c) (formConj g d) := by
  refine .of_snake fun x y => ?_
  have h00 := gh 0 0; have h01 := gh 0 1; have h10 := gh 1 0; have h11 := gh 1 1
  simp at h00 h01 h10 h11
  have c0 := H.cd 0 0; have c1 := H.cd 0 1; have c2 := H.cd 1 0; have c3 := H.cd 1 1
  simp at c0 c1 c2 c3
  have key : ∑ n, coformConj h c (x, n) * formConj g d (n, y) =
      ∑ i, ∑ j, ∑ k, ∑ l, h x i * c (i, j) * (g k 0 * h 0 j + g k 1 * h 1 j) * d (k, l) * g l y := by
    simp only [Fin.sum_univ_two, coformConj, formConj]; ring
  rw [key, ← hg x y]
  simp only [Fin.sum_univ_two, h00, h01, h10, h11]
  linear_combination h x 0 * g 0 y * c0 + h x 0 * g 1 y * c1 + h x 1 * g 0 y * c2 + h x 1 * g 1 y * c3

/-- **A basis of isotropic vectors.** Let `c` and `d` be inverse to each other with loop value `-(a² + s²)`, `a s = 1`, and let
`a² - s²` be a unit. If `v` and its image under the matrix `σ = c dᵗ` are a basis, then `σ v + s² v` and `σ v + a² v` are a
basis, and both are isotropic. -/
theorem exists_isotropic {c d : Fin 2 × Fin 2 → S} (H : Inv c d) {a s : S} (has : a * s = 1)
    (hδ : c (0, 0) * d (0, 0) + c (0, 1) * d (0, 1) + c (1, 0) * d (1, 0) + c (1, 1) * d (1, 1) = -(a ^ 2 + s ^ 2))
    (hu : IsUnit (a ^ 2 - s ^ 2)) (v : Fin 2 → S)
    (hv : IsUnit (((c (0, 0) * d (0, 0) + c (0, 1) * d (0, 1)) * v 0 + (c (0, 0) * d (1, 0) + c (0, 1) * d (1, 1)) * v 1) * v 1 -
      ((c (1, 0) * d (0, 0) + c (1, 1) * d (0, 1)) * v 0 + (c (1, 0) * d (1, 0) + c (1, 1) * d (1, 1)) * v 1) * v 0)) :
    ∃ g h : Fin 2 → Fin 2 → S, (∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0) ∧
      (∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0) ∧ coformConj h c (0, 0) = 0 ∧
      coformConj h c (1, 1) = 0 ∧ IsUnit (coformConj h c (0, 1)) ∧ coformConj h c (1, 0) = -(s ^ 2 * coformConj h c (0, 1)) := by
  have d0 := H.dc 0 0; have d1 := H.dc 0 1; have d2 := H.dc 1 0; have d3 := H.dc 1 1
  have c0 := H.cd 0 0; have c1 := H.cd 0 1; have c2 := H.cd 1 0; have c3 := H.cd 1 1
  simp at d0 d1 d2 d3 c0 c1 c2 c3
  -- the matrix `σ`, with trace `δ`, determinant `1`, and `dᵗ = d σ`
  obtain ⟨s0, e0⟩ : ∃ x, x = c (0, 0) * d (0, 0) + c (0, 1) * d (0, 1) := ⟨_, rfl⟩
  obtain ⟨s1, e1⟩ : ∃ x, x = c (0, 0) * d (1, 0) + c (0, 1) * d (1, 1) := ⟨_, rfl⟩
  obtain ⟨s2, e2⟩ : ∃ x, x = c (1, 0) * d (0, 0) + c (1, 1) * d (0, 1) := ⟨_, rfl⟩
  obtain ⟨s3, e3⟩ : ∃ x, x = c (1, 0) * d (1, 0) + c (1, 1) * d (1, 1) := ⟨_, rfl⟩
  rw [← e0, ← e1, ← e2, ← e3] at hv
  have tr : s0 + s3 = -(a ^ 2 + s ^ 2) := by rw [e0, e3, ← hδ]; ring
  have t0 : d (0, 0) = d (0, 0) * s0 + d (0, 1) * s2 := by rw [e0, e2]; linear_combination -d (0, 0) * d0 - d (0, 1) * d1
  have t1 : d (1, 0) = d (0, 0) * s1 + d (0, 1) * s3 := by rw [e1, e3]; linear_combination -d (1, 0) * d0 - d (1, 1) * d1
  have t2 : d (0, 1) = d (1, 0) * s0 + d (1, 1) * s2 := by rw [e0, e2]; linear_combination -d (0, 0) * d2 - d (0, 1) * d3
  have t3 : d (1, 1) = d (1, 0) * s1 + d (1, 1) * s3 := by rw [e1, e3]; linear_combination -d (1, 0) * d2 - d (1, 1) * d3
  have dt : s0 * s3 - s1 * s2 = 1 := by
    have : s0 * s3 - s1 * s2 = (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0)) * (d (0, 0) * d (1, 1) - d (0, 1) * d (1, 0)) := by
      rw [e0, e1, e2, e3]; ring
    rw [this]
    linear_combination (c (1, 0) * d (0, 1) + c (1, 1) * d (1, 1)) * c0 - (c (1, 0) * d (0, 0) + c (1, 1) * d (1, 0)) * c1 + c3
  clear e0 e1 e2 e3 hδ d0 d1 d2 d3 c0 c1 c2 c3
  -- the two eigenvectors, for each pair `x y = 1` of eigenvalues
  have eig : ∀ x y : S, x * y = 1 → x + y = a ^ 2 + s ^ 2 → ∀ p r : S, p = s0 * v 0 + s1 * v 1 + y * v 0 →
      r = s2 * v 0 + s3 * v 1 + y * v 1 → s0 * p + s1 * r = -x * p ∧ s2 * p + s3 * r = -x * r := by
    rintro x y hxy hs p r rfl rfl
    constructor
    · linear_combination (s0 * v 0 + s1 * v 1) * (tr + hs) + v 0 * hxy - v 0 * dt
    · linear_combination (s2 * v 0 + s3 * v 1) * (tr + hs) + v 1 * hxy - v 1 * dt
  have hxy : a ^ 2 * s ^ 2 = 1 := by linear_combination (a * s + 1) * has
  obtain ⟨p0, hp0⟩ : ∃ p, p = s0 * v 0 + s1 * v 1 + s ^ 2 * v 0 := ⟨_, rfl⟩
  obtain ⟨r0, hr0⟩ : ∃ p, p = s2 * v 0 + s3 * v 1 + s ^ 2 * v 1 := ⟨_, rfl⟩
  obtain ⟨p1, hp1⟩ : ∃ p, p = s0 * v 0 + s1 * v 1 + a ^ 2 * v 0 := ⟨_, rfl⟩
  obtain ⟨r1, hr1⟩ : ∃ p, p = s2 * v 0 + s3 * v 1 + a ^ 2 * v 1 := ⟨_, rfl⟩
  obtain ⟨E0, E1⟩ := eig _ _ hxy rfl _ _ hp0 hr0
  obtain ⟨F0, F1⟩ := eig _ _ ((mul_comm _ _).trans hxy) (add_comm _ _) _ _ hp1 hr1
  obtain ⟨D, hD⟩ : ∃ D, (p0 * r1 - p1 * r0) * D = 1 := by
    have : p0 * r1 - p1 * r0 = ((s0 * v 0 + s1 * v 1) * v 1 - (s2 * v 0 + s3 * v 1) * v 0) * (a ^ 2 - s ^ 2) := by
      rw [hp0, hr0, hp1, hr1]; ring
    rw [this]
    exact (hv.mul hu).exists_right_inv
  let g : Fin 2 → Fin 2 → S := ![![p0, p1], ![r0, r1]]
  let h : Fin 2 → Fin 2 → S := ![![D * r1, -(D * p1)], ![-(D * r0), D * p0]]
  have gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0 := fun a b => by
    fin_cases a <;> fin_cases b <;> simp [g, h] <;> first | linear_combination hD | ring
  have hg : ∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0 := fun a b => by
    fin_cases a <;> fin_cases b <;> simp [g, h] <;> first | linear_combination hD | ring
  have H' := H.conj gh hg
  -- `d(x, y) = d(y, σ x)`
  have sym : ∀ x x' y y' : S, x * y * d (0, 0) + x * y' * d (0, 1) + x' * y * d (1, 0) + x' * y' * d (1, 1) =
      y * (s0 * x + s1 * x') * d (0, 0) + y * (s2 * x + s3 * x') * d (0, 1) + y' * (s0 * x + s1 * x') * d (1, 0) +
        y' * (s2 * x + s3 * x') * d (1, 1) := fun x x' y y' => by
    linear_combination x * y * t0 + x' * y * t1 + x * y' * t2 + x' * y' * t3
  have u1 : IsUnit (1 + a ^ 2) := by
    refine isUnit_of_mul_isUnit_left (y := 1 - s ^ 2) ?_
    rwa [show (1 + a ^ 2) * (1 - s ^ 2) = a ^ 2 - s ^ 2 by linear_combination -hxy]
  have u2 : IsUnit (1 + s ^ 2) := by
    refine isUnit_of_mul_isUnit_left (y := a ^ 2 - 1) ?_
    rwa [show (1 + s ^ 2) * (a ^ 2 - 1) = a ^ 2 - s ^ 2 by linear_combination hxy]
  have f0 : formConj g d (0, 0) = 0 := by
    have := sym p0 r0 p0 r0
    rw [E0, E1] at this
    refine (u1.mul_right_eq_zero).1 ?_
    simp only [formConj, g]; simp
    linear_combination this
  have f1 : formConj g d (1, 1) = 0 := by
    have := sym p1 r1 p1 r1
    rw [F0, F1] at this
    refine (u2.mul_right_eq_zero).1 ?_
    simp only [formConj, g]; simp
    linear_combination this
  have f2 : formConj g d (0, 1) = -(a ^ 2 * formConj g d (1, 0)) := by
    have := sym p0 r0 p1 r1
    rw [E0, E1] at this
    simp only [formConj, g]; simp
    linear_combination this
  have k0 := H'.cd 0 0; have k1 := H'.cd 0 1; have k2 := H'.cd 1 0; have k3 := H'.cd 1 1
  simp [f0, f1] at k0 k1 k2 k3
  refine ⟨g, h, gh, hg, ?_, ?_, isUnit_iff_exists_inv.2 ⟨_, k0⟩, ?_⟩
  · linear_combination coformConj h c (1, 0) * k1 - coformConj h c (0, 0) * k3
  · linear_combination coformConj h c (0, 1) * k2 - coformConj h c (1, 1) * k0
  · rw [f2] at k3
    linear_combination -(s ^ 2 * coformConj h c (0, 1)) * k3 - coformConj h c (1, 0) * k0 -
      coformConj h c (1, 0) * coformConj h c (0, 1) * formConj g d (1, 0) * hxy

theorem isUnit_algebraMap {R : Type*} [CommRing R] {x : R} (hx : x ∈ nonZeroDivisors R) :
    IsUnit (algebraMap R (FractionRing R[X]) x) := by
  rw [IsScalarTower.algebraMap_apply R R[X] (FractionRing R[X])]
  refine IsLocalization.map_units (FractionRing R[X]) (⟨C x, ?_⟩ : nonZeroDivisors R[X])
  by_contra h
  obtain ⟨r, hr, h0⟩ := Polynomial.notMem_nonZeroDivisors_iff.1 h
  rw [smul_C, C_eq_zero, smul_eq_mul, mul_comm] at h0
  exact hr ((mul_left_mem_nonZeroDivisors_eq_zero_iff hx).1 h0)

theorem nonZeroDivisors_algebraMap {R : Type*} [CommRing R] {x : R} (hx : x ∈ nonZeroDivisors R) :
    algebraMap R (FractionRing R[X]) x ∈ nonZeroDivisors (FractionRing R[X]) := (isUnit_algebraMap hx).mem_nonZeroDivisors

/-- **The basis exists over the total ring of fractions of `R[X]`.** Let `c` and `d` be inverse to each other with loop value
`δ = -(a² + s²)`, `a s = 1`, and let `δ² - 4` not be a zero divisor in `R`. -/
theorem exists_isotropic_basis {R : Type*} [CommRing R] {c d : Fin 2 × Fin 2 → R} (H : Inv c d) {a s : R} (has : a * s = 1)
    (hδ : c (0, 0) * d (0, 0) + c (0, 1) * d (0, 1) + c (1, 0) * d (1, 0) + c (1, 1) * d (1, 1) = -(a ^ 2 + s ^ 2))
    (hu : a ^ 2 - s ^ 2 ∈ nonZeroDivisors R) :
    letI φ := algebraMap R (FractionRing R[X])
    ∃ g h : Fin 2 → Fin 2 → FractionRing R[X], (∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0) ∧
      (∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0) ∧ coformConj h (fun x => φ (c x)) (0, 0) = 0 ∧
      coformConj h (fun x => φ (c x)) (1, 1) = 0 ∧ IsUnit (coformConj h (fun x => φ (c x)) (0, 1)) ∧
      coformConj h (fun x => φ (c x)) (1, 0) = -(φ s ^ 2 * coformConj h (fun x => φ (c x)) (0, 1)) := by
  obtain ⟨s0, e0⟩ : ∃ x, x = c (0, 0) * d (0, 0) + c (0, 1) * d (0, 1) := ⟨_, rfl⟩
  obtain ⟨s1, e1⟩ : ∃ x, x = c (0, 0) * d (1, 0) + c (0, 1) * d (1, 1) := ⟨_, rfl⟩
  obtain ⟨s2, e2⟩ : ∃ x, x = c (1, 0) * d (0, 0) + c (1, 1) * d (0, 1) := ⟨_, rfl⟩
  obtain ⟨s3, e3⟩ : ∃ x, x = c (1, 0) * d (1, 0) + c (1, 1) * d (1, 1) := ⟨_, rfl⟩
  -- the determinant of `σ (1, X)` and `(1, X)` is not a zero divisor
  let P : R[X] := C s1 * X ^ 2 + C (s0 - s3) * X + C (-s2)
  have hP : P ∈ nonZeroDivisors R[X] := by
    by_contra h
    obtain ⟨r, hr, h0⟩ := Polynomial.notMem_nonZeroDivisors_iff.1 h
    have k2 := congrArg (coeff · 2) h0
    have k1 := congrArg (coeff · 1) h0
    have k0 := congrArg (coeff · 0) h0
    simp [P, coeff_X, coeff_C] at k0 k1 k2
    have tr : s0 + s3 = -(a ^ 2 + s ^ 2) := by rw [e0, e3, ← hδ]; ring
    have dt : s0 * s3 - s1 * s2 = 1 := by
      have : s0 * s3 - s1 * s2 = (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0)) * (d (0, 0) * d (1, 1) - d (0, 1) * d (1, 0)) := by
        rw [e0, e1, e2, e3]; ring
      have c0 := H.cd 0 0; have c1 := H.cd 0 1; have c2 := H.cd 1 0; have c3 := H.cd 1 1
      simp at c0 c1 c2 c3
      rw [this]
      linear_combination (c (1, 0) * d (0, 1) + c (1, 1) * d (1, 1)) * c0 -
        (c (1, 0) * d (0, 0) + c (1, 1) * d (1, 0)) * c1 + c3
    refine hr ((mul_left_mem_nonZeroDivisors_eq_zero_iff (mul_mem hu hu)).1 ?_)
    linear_combination (s0 - s3) * k1 + 4 * s1 * k0 - r * (s0 + s3 - (a ^ 2 + s ^ 2)) * tr + 4 * r * dt - 4 * r * (a * s + 1) * has
  have hPu : IsUnit (algebraMap R[X] (FractionRing R[X]) P) := IsLocalization.map_units (FractionRing R[X]) ⟨P, hP⟩
  have hT : ∀ x : R, algebraMap R[X] (FractionRing R[X]) (C x) = algebraMap R (FractionRing R[X]) x := fun x =>
    (IsScalarTower.algebraMap_apply R R[X] (FractionRing R[X]) x).symm
  refine exists_isotropic (H.map (algebraMap R (FractionRing R[X]))) (a := algebraMap _ _ a) (by rw [← map_mul, has, map_one]) ?_ ?_
    ![1, algebraMap R[X] _ X] ?_
  · simp only [← map_mul, ← map_add, ← map_pow, ← map_neg, hδ]
  · rw [← map_pow, ← map_pow, ← map_sub]; exact isUnit_algebraMap hu
  · convert hPu using 1
    simp only [P, map_add, map_mul, map_pow, hT, e0, e1, e2, e3, map_sub, map_neg, Matrix.cons_val_zero, Matrix.cons_val_one]
    ring

end Isotropic

variable {R : Type*} [CommRing R] {M : ℕ → Type*} [∀ m, AddCommGroup (M m)] [∀ m, Module R (M m)] (T : TensorTower R M)

section Pass

/-- The crossing `C'` is the crossing `C` in the basis `g`: the map with the matrix `g` intertwines them. -/
theorem IsPass.rebase {T : TensorTower R M} {C C' : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R} {L : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m}
    (H : T.IsPass C L) {g h : Fin 2 → Fin 2 → R} (gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0)
    (hg : ∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0)
    (hC : ∀ x y i j, ∑ p, ∑ r, g x p * g y r * C' (p, r) (i, j) = ∑ k, ∑ l, C (x, y) (k, l) * (g k i * g l j)) :
    (T.rebase g h gh hg).IsPass C' fun m i j => ∑ k, ∑ l, (h i k * g l j) • L m k l where
  zero i j v := by
    have z := fun k l => H.zero k l v
    simp only [Fin.sum_univ_two, LinearMap.add_apply, LinearMap.smul_apply, z]
    rw [show (if i = j then v else 0) = (if i = j then (1 : R) else 0) • v by split_ifs <;> simp, ← hg i j, add_smul]
    simp
  succ m i a j v := by
    have e : ∀ a (v : M m), (T.rebase g h gh hg).put a m v = g 0 a • T.put 0 m v + g 1 a • T.put 1 m v := fun a v => by
      fin_cases a <;> rfl
    simp only [e, LinearMap.sum_apply, LinearMap.smul_apply, map_add, map_smul, H.succ]
    have k := fun x y => hC x y a j
    simp only [Fin.sum_univ_two] at k ⊢
    simp only [map_add, map_smul]
    linear_combination (norm := module)
      -(k 0 0 • h i 0 • T.put 0 m (L m 0 0 v)) - (k 1 0 • h i 0 • T.put 0 m (L m 0 1 v)) - (k 0 1 • h i 0 • T.put 1 m (L m 0 0 v)) -
        (k 1 1 • h i 0 • T.put 1 m (L m 0 1 v)) - (k 0 0 • h i 1 • T.put 0 m (L m 1 0 v)) - (k 1 0 • h i 1 • T.put 0 m (L m 1 1 v)) -
        (k 0 1 • h i 1 • T.put 1 m (L m 1 0 v)) - (k 1 1 • h i 1 • T.put 1 m (L m 1 1 v))

theorem kauffman_intertwine {a s : R} {c d : Fin 2 × Fin 2 → R} {g h : Fin 2 → Fin 2 → R}
    (gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0) (x y i j : Fin 2) :
    ∑ p, ∑ r, g x p * g y r * kauffman a s (coformConj h c) (formConj g d) (p, r) (i, j) =
      ∑ k, ∑ l, kauffman a s c d (x, y) (k, l) * (g k i * g l j) := by
  have e := congrFun (coformConj_conj gh c) (x, y)
  have h1 : ∑ p, ∑ r, g x p * g y r * kauffman a s (coformConj h c) (formConj g d) (p, r) (i, j) =
      a * (g x i * g y j) + s * coformConj g (coformConj h c) (x, y) * formConj g d (i, j) := by
    generalize coformConj h c = c'
    generalize formConj g d = d'
    simp only [kauffman, coformConj, Fin.sum_univ_two, Prod.mk.injEq]
    fin_cases i <;> fin_cases j <;> simp <;> ring
  rw [h1, e]
  simp only [kauffman, formConj, Fin.sum_univ_two, Prod.mk.injEq]
  fin_cases x <;> fin_cases y <;> simp <;> ring

theorem IsPass.baseChange {T : TensorTower R M} {C : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R} {L : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m}
    (H : T.IsPass C L) (S : Type*) [CommRing S] [Algebra R S] :
    (T.baseChange S).IsPass (fun x y => algebraMap R S (C x y)) fun m i j => (L m i j).baseChange S where
  zero i j v := by
    induction v with
    | zero => simp
    | add x y hx hy => rw [map_add, hx, hy]; split_ifs <;> simp
    | tmul s x => rw [LinearMap.baseChange_tmul, H.zero]; split_ifs <;> simp
  succ m i a j v := by
    have e : ∀ a, (T.baseChange S).put a m = (T.put a m).baseChange S := fun a => by fin_cases a <;> rfl
    simp only [e]
    induction v with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy, smul_add, Finset.sum_add_distrib]
    | tmul s x => simp [LinearMap.baseChange_tmul, H.succ, TensorProduct.tmul_add]

end Pass

section Planar

variable {T} {c d : Fin 2 × Fin 2 → R}

variable {q : Rˣ}

theorem Equivariant.smul {a b : ℕ} {f : M a →ₗ[R] M b} (hf : T.Equivariant q f) (r : R) : T.Equivariant q (r • f) :=
  ⟨fun v => by simp [hf.torus], fun v => by simp [hf.raise], fun v => by simp [hf.lower]⟩

theorem cupMap_eq (h0 : c (0, 0) = 0) (h1 : c (1, 1) = 0) (h : c (1, 0) = -(((q⁻¹ : Rˣ) : R) * c (0, 1))) (m : ℕ) :
    T.cupMap c m = c (0, 1) • T.cupLast q m := by
  refine LinearMap.ext fun v => ?_
  simp only [cupMap_apply, h0, h1, h, cupLast, LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.comp_apply]
  module

/-- In an isotropic basis, a tensor of weight `k ≥ 0` that all divided powers of the raising operator kill is a combination of
the vectors of the noncrossing diagrams with `k` passing strands. -/
theorem mem_span_arcMap (h0 : c (0, 0) = 0) (h1 : c (1, 1) = 0) (h : c (1, 0) = -(((q⁻¹ : Rˣ) : R) * c (0, 1)))
    (hu : IsUnit (c (0, 1))) {m k : ℕ} {v : M m} (hv : T.proj m k v = v) (hE : ∀ j, T.divRaise q m (j + 1) v = 0) :
    v ∈ Submodule.span R (Set.range fun D : Arc m k => T.arcMap c D (T.top k)) := by
  have hp : ∀ {m k : ℕ} (D : Arc m k), T.Planar q (T.arcMap c D) := fun D => by
    induction D with
    | nil => exact .id 0
    | keep D ih => exact ih.whisker
    | close D ih => rw [arcMap, cupMap_eq h0 h1 h]; exact ((Planar.cup _).smul _).comp ih.whisker
  refine T.mem_of_divRaise q (P := fun m k => Submodule.span R (Set.range fun D : Arc m k => T.arcMap c D (T.top k)))
    (Submodule.subset_span ⟨.nil, rfl⟩) ?_ ?_ hv hE
  · intro m k x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨D, rfl⟩ := hx
      exact Submodule.subset_span ⟨.keep D, by simp [arcMap, whisker_apply, top]⟩
    | zero => rw [map_zero]; exact zero_mem _
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | smul r x _ hx => rw [map_smul]; exact Submodule.smul_mem _ r hx
  · intro m k y hy
    induction hy using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨D, rfl⟩ := hx
      obtain ⟨r, hr⟩ := hu.exists_left_inv
      refine ⟨r • T.arcMap c (.close D) (T.top k), Submodule.smul_mem _ r (Submodule.subset_span ⟨.close D, rfl⟩), ?_, ?_, ?_⟩
      · simp [arcMap, whisker_apply, cupMap_apply, top, h1, smul_smul, hr]
      · rw [map_smul, (hp _).proj, proj_top]
      · intro j; rw [map_smul, (hp _).divRaise, divRaise_top, map_zero, smul_zero]
    | zero => exact ⟨0, zero_mem _, map_zero _, map_zero _, fun _ => map_zero _⟩
    | add x y _ _ hx hy =>
      obtain ⟨z, a1, a2, a3, a4⟩ := hx
      obtain ⟨w, b1, b2, b3, b4⟩ := hy
      exact ⟨z + w, add_mem a1 b1, by rw [map_add, a2, b2], by rw [map_add, a3, b3], fun j => by rw [map_add, a4, b4, add_zero]⟩
    | smul r x _ hx =>
      obtain ⟨z, a1, a2, a3, a4⟩ := hx
      exact ⟨r • z, Submodule.smul_mem _ r a1, by rw [map_smul, a2], by rw [map_smul, a3], fun j => by rw [map_smul, a4, smul_zero]⟩

end Planar

section Descent

variable {T} {c d : Fin 2 × Fin 2 → R} (K : Type*) [CommRing K] [Algebra R K] {g h : Fin 2 → Fin 2 → K} {q : Kˣ}
  {gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0}
  {hg : ∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0}

/-- The map of a noncrossing diagram that joins `N = n + m` ends in pairs, as a map from `n` to `m` strands: the last `n` ends
are bent with the form. -/
def bendMap (T : TensorTower R M) (c d : Fin 2 × Fin 2 → R) : ∀ (n m N : ℕ), n + m = N → Arc N 0 → (M n →ₗ[R] M m)
  | 0, _, _, h, D => T.arcMap c (cast (by rw [← h, Nat.zero_add]) D)
  | n + 1, m, N, h, D => T.capMap d m ∘ₗ T.whisker (bendMap T c d n (m + 1) N (by omega) D)

/-- Bending a strand up and down again. -/
theorem capMap_whisker_cupMap (H : Inv c d) {a b : ℕ} (f : M (a + 1) →ₗ[R] M b) :
    T.capMap d b ∘ₗ T.whisker (T.whisker f ∘ₗ T.cupMap c a) = f := by
  refine LinearMap.ext fun v => ?_
  have hv := congrArg f (T.sum_eq a v)
  rw [map_add] at hv
  have c0 := H.cd 0 0; have c1 := H.cd 0 1; have c2 := H.cd 1 0; have c3 := H.cd 1 1
  simp at c0 c1 c2 c3
  simp [capMap_apply, whisker_apply, cupMap_apply, ← hv]
  linear_combination (norm := module) (c0 • f (T.i₀ a (T.p₀ a v))) + (c1 • f (T.i₀ a (T.p₁ a v))) +
    (c2 • f (T.i₁ a (T.p₀ a v))) + (c3 • f (T.i₁ a (T.p₁ a v)))

/-- Bending a strand down and up again. -/
theorem whisker_capMap_cupMap (H : Inv c d) {a b : ℕ} (f : M a →ₗ[R] M (b + 1)) :
    T.whisker (T.capMap d b ∘ₗ T.whisker f) ∘ₗ T.cupMap c a = f := by
  refine LinearMap.ext fun v => ?_
  have c0 := H.dc 0 0; have c1 := H.dc 0 1; have c2 := H.dc 1 0; have c3 := H.dc 1 1
  simp at c0 c1 c2 c3
  conv_rhs => rw [← T.sum_eq b (f v)]
  simp [capMap_apply, whisker_apply, cupMap_apply]
  linear_combination (norm := module) (c0 • T.i₀ b (T.p₀ b (f v))) + (c1 • T.i₁ b (T.p₀ b (f v))) +
    (c2 • T.i₀ b (T.p₁ b (f v))) + (c3 • T.i₁ b (T.p₁ b (f v)))

/-- Bending is linear. -/
theorem capMap_whisker_sum {a b : ℕ} {ι : Type*} [Fintype ι] (t : ι → R) (f : ι → (M a →ₗ[R] M (b + 1))) :
    T.capMap d b ∘ₗ T.whisker (∑ i, t i • f i) = ∑ i, t i • (T.capMap d b ∘ₗ T.whisker (f i)) := by
  refine LinearMap.ext fun v => ?_
  simp only [whisker_apply, LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul,
    ← Finset.sum_add_distrib, ← smul_add, map_add]

/-- **The maps of the noncrossing diagrams are independent**, for every commutative ring and every nondegenerate form. -/
theorem linearIndependent_bendMap (H : Inv c d) : ∀ (n m N : ℕ) (h : n + m = N), LinearIndependent R (T.bendMap c d n m N h)
  | 0, m, N, h => by
    obtain rfl : m = N := by omega
    obtain ⟨ψ, hψ⟩ := T.exists_dual H.isUnit m
    refine Fintype.linearIndependent_iff.2 fun t ht D => ?_
    have := congrArg (fun f => ψ D (f T.u)) ht
    simpa [bendMap, hψ] using this
  | n + 1, m, N, h => by
    refine Fintype.linearIndependent_iff.2 fun t ht => ?_
    refine Fintype.linearIndependent_iff.1 (linearIndependent_bendMap H n (m + 1) N (by omega)) t ?_
    simp only [bendMap] at ht
    rw [← capMap_whisker_sum] at ht
    rw [← whisker_capMap_cupMap (T := T) H (∑ i, t i • bendMap T c d n (m + 1) N (by omega) i), ht]
    refine LinearMap.ext fun v => ?_
    simp [whisker_apply]

theorem equivariant_bend (h0 : coformConj h (fun x => algebraMap R K (c x)) (0, 0) = 0)
    (h1 : coformConj h (fun x => algebraMap R K (c x)) (1, 1) = 0)
    (h2 : coformConj h (fun x => algebraMap R K (c x)) (1, 0) =
      -(((q⁻¹ : Kˣ) : K) * coformConj h (fun x => algebraMap R K (c x)) (0, 1))) {a b : ℕ} {f : M (a + 1) →ₗ[R] M b}
    (hf : ((T.baseChange K).rebase g h gh hg).Equivariant q (f.baseChange K)) :
    ((T.baseChange K).rebase g h gh hg).Equivariant q ((T.whisker f ∘ₗ T.cupMap c a).baseChange K) := by
  rw [LinearMap.baseChange_comp, ← baseChange_whisker, ← baseChange_cupMap,
    ← rebase_whisker (gh := gh) (hg := hg), ← rebase_cupMap (gh := gh) (hg := hg), cupMap_eq h0 h1 h2]
  exact ((equivariant_cupLast a).smul _).comp hf.whisker

/-- **Descent.** Let `f` commute with the torus, the raising and the lowering operator after an injective change of the ring to
`K` and in a basis over `K` that is isotropic for `c`. Then `f` is a combination of noncrossing diagrams over `R`. -/
theorem mem_span_of_equivariant (hK : Function.Injective (algebraMap R K)) (H : Inv c d)
    (h0 : coformConj h (fun x => algebraMap R K (c x)) (0, 0) = 0)
    (h1 : coformConj h (fun x => algebraMap R K (c x)) (1, 1) = 0)
    (h2 : coformConj h (fun x => algebraMap R K (c x)) (1, 0) =
      -(((q⁻¹ : Kˣ) : K) * coformConj h (fun x => algebraMap R K (c x)) (0, 1)))
    (hu : IsUnit (coformConj h (fun x => algebraMap R K (c x)) (0, 1))) (hq1 : (q : K) ^ 2 - 1 ∈ nonZeroDivisors K) :
    ∀ {a b n : ℕ}, a + b = 2 * n → (∀ j : ℕ, 2 ≤ j → 2 * j ≤ n + 1 → (q : K) ^ (2 * j) - 1 ∈ nonZeroDivisors K) →
      ∀ (N : ℕ) (hN : a + b = N) {f : M a →ₗ[R] M b}, ((T.baseChange K).rebase g h gh hg).Equivariant q (f.baseChange K) →
        f ∈ Submodule.span R (Set.range (T.bendMap c d a b N hN))
  | 0, b, n, hn, hq, N, hN, f, hf => by
    obtain rfl : b = 2 * n := by omega
    obtain rfl : 2 * n = N := by omega
    have hq' : ∀ j : ℕ, 1 ≤ j → 2 * j ≤ n + 1 → (q : K) ^ (2 * j) - 1 ∈ nonZeroDivisors K := fun j x y => by
      rcases Nat.lt_or_ge j 2 with hj | hj
      · obtain rfl : j = 1 := by omega
        exact hq1
      · exact hq j hj y
    obtain ⟨hv, hE⟩ := ((T.baseChange K).rebase g h gh hg).of_invariant (q := q) (v := f.baseChange K (1 ⊗ₜ T.u)) hq1
      (fun k i k1 i1 h2 h3 z z1 z2 => by
        obtain ⟨j, rfl⟩ : ∃ j, k = 2 * j := ⟨k / 2, by omega⟩
        by_cases hj : 2 * j ≤ n + 1
        · exact (mul_left_mem_nonZeroDivisors_eq_zero_iff (hq' j (by omega) hj)).1 z1
        · exact (mul_left_mem_nonZeroDivisors_eq_zero_iff (hq' i i1 (by omega))).1 z2)
      (by rw [hf.torus]; rfl) (by rw [hf.raise]; simp [TensorTower.raise]) (by rw [hf.lower]; simp [TensorTower.lower])
    have hs := mem_span_arcMap (k := 0) h0 h1 h2 hu hv hE
    obtain ⟨t, ht⟩ := (Submodule.mem_span_range_iff_exists_fun K).1 hs
    obtain ⟨ψ, hψ⟩ := T.exists_dual H.isUnit (2 * n)
    have ht' : ∑ D, t D • (1 : K) ⊗ₜ[R] T.arcMap c D T.u = 1 ⊗ₜ[R] f T.u := by
      rw [LinearMap.baseChange_tmul] at ht
      rw [← ht]
      refine Finset.sum_congr rfl fun D _ => ?_
      rw [rebase_arcMap, baseChange_arcMap]
      rfl
    have t1 : ∀ D, t D = algebraMap R K (ψ D (f T.u)) := fun D => by
      have := congrArg (TensorProduct.rid R K ∘ (ψ D).lTensor K) ht'
      simpa [TensorProduct.smul_tmul', hψ, Algebra.smul_def] using this
    have key : f = ∑ D, ψ D (f T.u) • T.arcMap c D := by
      refine LinearMap.ext fun v => ?_
      obtain ⟨r, rfl⟩ := T.exists_smul v
      rw [map_smul, map_smul]
      congr 1
      refine sub_eq_zero.1 (T.eq_zero_of_one_tmul K hK ?_)
      rw [TensorProduct.tmul_sub, ← ht', LinearMap.sum_apply, TensorProduct.tmul_sum, sub_eq_zero]
      refine Finset.sum_congr rfl fun D _ => ?_
      rw [t1, LinearMap.smul_apply, TensorProduct.tmul_smul, algebraMap_smul]
    exact (Submodule.mem_span_range_iff_exists_fun R).2 ⟨_, key.symm⟩
  | a + 1, b, n, hn, hq, N, hN, f, hf => by
    obtain ⟨t, ht⟩ := (Submodule.mem_span_range_iff_exists_fun R).1 (mem_span_of_equivariant hK H h0 h1 h2 hu hq1 (n := n)
      (by omega) hq N (by omega) (equivariant_bend K h0 h1 h2 hf))
    refine (Submodule.mem_span_range_iff_exists_fun R).2 ⟨t, ?_⟩
    rw [← capMap_whisker_cupMap H f, ← ht, capMap_whisker_sum]
    rfl

end Descent

section Main

/-- For `a s = 1` and `δ = -(a² + s²)`, the value `Sₙ(δ)` of the Chebyshev polynomial is a quantum integer. -/
theorem chebyshev_eval {a s δ : R} (has : a * s = 1) (hδ : δ = -(a ^ 2 + s ^ 2)) : ∀ n : ℕ,
    (Chebyshev.S R n).eval δ * (a ^ 2 - s ^ 2) = (-1) ^ n * (a ^ (2 * (n + 1)) - s ^ (2 * (n + 1)))
  | 0 => by simp
  | 1 => by simp [hδ]; ring
  | n + 2 => by
    have e1 := chebyshev_eval has hδ n
    have e2 := chebyshev_eval has hδ (n + 1)
    push_cast at e1 e2 ⊢
    rw [Chebyshev.S_add_two, eval_sub, eval_mul, eval_X, sub_mul, mul_assoc, e2, e1, hδ]
    linear_combination (-1) ^ n * (a ^ (2 * n + 2) - s ^ (2 * n + 2)) * (a * s + 1) * has

theorem chebyshev_eval_sub {a s δ : R} (has : a * s = 1) (hδ : δ = -(a ^ 2 + s ^ 2)) : ∀ n : ℕ,
    ((Chebyshev.S R n).eval δ - (Chebyshev.S R (n - 1)).eval δ) * (a ^ 2 - 1) = (-1) ^ n * (a ^ (2 * n + 2) - s ^ (2 * n))
  | 0 => by simp
  | 1 => by simp [hδ]; linear_combination -(a * s + 1) * has
  | n + 2 => by
    have e1 := chebyshev_eval_sub has hδ n
    have e2 := chebyshev_eval_sub has hδ (n + 1)
    have r0 := Chebyshev.S_add_two R (n : ℤ)
    have r1 := Chebyshev.S_add_one R (n : ℤ)
    push_cast at e1 e2 ⊢
    rw [add_sub_cancel_right] at e2
    rw [show (n : ℤ) + 2 - 1 = n + 1 by ring, r0, eval_sub, eval_mul, eval_X]
    have r1' := congrArg (eval δ) r1
    rw [eval_sub, eval_mul, eval_X] at r1'
    linear_combination δ * e2 - e1 - (a ^ 2 - 1) * r1' + (-1) ^ (n + 1) * (a ^ (2 * n + 4) - s ^ (2 * n + 2)) * hδ +
      (-1) ^ n * (a ^ (2 * n + 2) - s ^ (2 * n)) * (a * s + 1) * has

variable {T} {c d : Fin 2 × Fin 2 → R} {L L' : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m}

theorem kauffman_eq_braiding {a s : R} (has : a * s = 1) {q r r' : Rˣ} (hq : (q : R) = a ^ 2) (hr : (r : R) = s) (hr' : (r' : R) = a)
    (H : Inv c d) (h0 : c (0, 0) = 0) (h1 : c (1, 1) = 0) (h2 : c (1, 0) = -(((q⁻¹ : Rˣ) : R) * c (0, 1))) :
    kauffman a s c d = (r : R) • QuantumSL2.braiding q ∧ kauffman s a c d = (r' : R) • QuantumSL2.braidingInv q := by
  have c0 := H.cd 0 0; have c1 := H.cd 0 1; have c2 := H.cd 1 0; have c3 := H.cd 1 1
  simp [h0, h1] at c0 c1 c2 c3
  have hs : ((q⁻¹ : Rˣ) : R) = s ^ 2 := by
    have := q.inv_mul
    rw [hq] at this
    linear_combination s ^ 2 * this - ((q⁻¹ : Rˣ) : R) * (a * s + 1) * has
  have d0 : d (0, 0) = 0 := by linear_combination d (0, 1) * c2 - d (0, 0) * c3
  have d1 : d (1, 1) = 0 := by linear_combination d (1, 0) * c1 - d (1, 1) * c0
  rw [hs] at h2
  have e1 : c (0, 1) * d (0, 1) = -a ^ 2 := by
    rw [h2] at c3; linear_combination -a ^ 2 * c3 - c (0, 1) * d (0, 1) * (a * s + 1) * has
  have e2 : c (1, 0) * d (1, 0) = -s ^ 2 := by rw [h2]; linear_combination -s ^ 2 * c0
  constructor
  · funext ⟨x, y⟩ ⟨i, j⟩
    rw [Pi.smul_apply, Pi.smul_apply, smul_eq_mul, braiding_apply, hr, hq, hs]
    fin_cases x <;> fin_cases y <;> fin_cases i <;> fin_cases j <;> simp [kauffman, h0, h1, d0, d1, c0, c3, e1, e2] <;>
      linear_combination -a * has
  · funext ⟨x, y⟩ ⟨i, j⟩
    rw [Pi.smul_apply, Pi.smul_apply, smul_eq_mul, braidingInv, Pi.sub_apply, Pi.sub_apply, braiding_apply, hr', hq, hs]
    fin_cases x <;> fin_cases y <;> fin_cases i <;> fin_cases j <;>
      simp [kauffman, idEntry, h0, h1, d0, d1, c0, c3, e1, e2] <;>
      linear_combination -s * has

/-- After the change of the ring to the total ring of fractions of `R[X]`, there is a basis in which a map that commutes with
the operators of a further strand commutes with the torus, the raising and the lowering operator. -/
theorem exists_equivariant (H : Inv c d) {a s δ : R} (has : a * s = 1)
    (hδ : c (0, 0) * d (0, 0) + c (0, 1) * d (0, 1) + c (1, 0) * d (1, 0) + c (1, 1) * d (1, 1) = δ)
    (hδ' : δ = -(a ^ 2 + s ^ 2)) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R)
    (hL : T.IsPass (kauffman a s c d) L) (hL' : T.IsPass (kauffman s a c d) L') :
    ∃ (g h : Fin 2 → Fin 2 → FractionRing R[X]) (gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0)
      (hg : ∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0) (q : (FractionRing R[X])ˣ),
      (q : FractionRing R[X]) = algebraMap R _ (a ^ 2) ∧
      coformConj h (fun x => algebraMap R (FractionRing R[X]) (c x)) (0, 0) = 0 ∧
      coformConj h (fun x => algebraMap R (FractionRing R[X]) (c x)) (1, 1) = 0 ∧
      coformConj h (fun x => algebraMap R (FractionRing R[X]) (c x)) (1, 0) =
        -(((q⁻¹ : (FractionRing R[X])ˣ) : FractionRing R[X]) * coformConj h (fun x => algebraMap R (FractionRing R[X]) (c x)) (0, 1)) ∧
      IsUnit (coformConj h (fun x => algebraMap R (FractionRing R[X]) (c x)) (0, 1)) ∧
      ∀ {n m : ℕ} {f : M n →ₗ[R] M m}, (∀ i j v, L m i j (f v) = f (L n i j v)) → (∀ i j v, L' m i j (f v) = f (L' n i j v)) →
        ((T.baseChange (FractionRing R[X])).rebase g h gh hg).Equivariant q (f.baseChange (FractionRing R[X])) := by
  set K := FractionRing R[X]
  set φ := algebraMap R K
  have hu : a ^ 2 - s ^ 2 ∈ nonZeroDivisors R := by
    rw [show δ ^ 2 - 4 = (a ^ 2 - s ^ 2) * (a ^ 2 - s ^ 2) by rw [hδ']; linear_combination 4 * (a * s + 1) * has] at h4
    exact (mul_mem_nonZeroDivisors.1 h4).1
  obtain ⟨g, h, gh, hg, h0, h1, h3, h2⟩ := exists_isotropic_basis H has (hδ.trans hδ') hu
  have has' : φ a * φ s = 1 := by rw [← map_mul, has, map_one]
  let q : Kˣ := ⟨φ (a ^ 2), φ (s ^ 2), by rw [← map_mul, ← mul_pow, has, one_pow, map_one],
    by rw [← map_mul, ← mul_pow, mul_comm, has, one_pow, map_one]⟩
  have h2' : coformConj h (fun x => φ (c x)) (1, 0) = -(((q⁻¹ : Kˣ) : K) * coformConj h (fun x => φ (c x)) (0, 1)) := by
    rw [h2, show ((q⁻¹ : Kˣ) : K) = φ (s ^ 2) from rfl, map_pow]
  refine ⟨g, h, gh, hg, q, rfl, h0, h1, h2', h3, fun {n m f} hf hf' => ?_⟩
  obtain ⟨k1, k2⟩ := kauffman_eq_braiding (q := q) (r := ⟨φ s, φ a, (mul_comm _ _).trans has', has'⟩)
    (r' := ⟨φ a, φ s, has', (mul_comm _ _).trans has'⟩) has' (map_pow φ a 2) rfl rfl ((H.map φ).conj gh hg) h0 h1 h2'
  have base : ∀ x y : R, (fun i j => φ (kauffman x y c d i j)) = kauffman (φ x) (φ y) (fun i => φ (c i)) fun i => φ (d i) :=
    fun x y => by
      funext i j
      simp only [kauffman, map_add, map_mul]
      split_ifs <;> simp
  have p1 := (base a s ▸ hL.baseChange K).rebase gh hg (kauffman_intertwine gh)
  have p2 := (base s a ▸ hL'.baseChange K).rebase gh hg (kauffman_intertwine gh)
  rw [k1] at p1
  rw [k2] at p2
  have comm : ∀ {L : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m}, (∀ i j v, L m i j (f v) = f (L n i j v)) → ∀ i j (v : K ⊗[R] M n),
      (∑ k, ∑ l, (h i k * g l j) • (L m k l).baseChange K) (f.baseChange K v) =
        f.baseChange K ((∑ k, ∑ l, (h i k * g l j) • (L n k l).baseChange K) v) := fun {L} hL i j v => by
    have e : ∀ k l v, (L m k l).baseChange K (f.baseChange K v) = f.baseChange K ((L n k l).baseChange K v) := fun k l v => by
      rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, ← LinearMap.baseChange_comp, ← LinearMap.baseChange_comp,
        show L m k l ∘ₗ f = f ∘ₗ L n k l from LinearMap.ext (hL k l)]
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul, e]
  refine equivariant_of_isPass (q := q) ?_ p1 p2 (comm hf) (comm hf')
  have := nonZeroDivisors_algebraMap (mul_mem hu (isUnit_iff_exists_inv.2 ⟨s ^ 2, by rw [← mul_pow, has, one_pow]⟩ :
    IsUnit (a ^ 2)).mem_nonZeroDivisors)
  convert this using 1
  rw [show (q : K) = φ (a ^ 2) from rfl, ← map_pow, ← map_one φ, ← map_sub]
  congr 1
  linear_combination (a * s + 1) * has

theorem algebraMap_injective : Function.Injective (algebraMap R (FractionRing R[X])) := by
  rw [IsScalarTower.algebraMap_eq R R[X] (FractionRing R[X])]
  exact (IsFractionRing.injective R[X] (FractionRing R[X])).comp C_injective

/-- **Maps that slide past the crossing are combinations of noncrossing diagrams.** Let `c` and `d` be inverse to each other with loop value
`δ = -(a² + s²)`, `a s = 1`, and let `δ² - 4` not be a zero divisor. Let `n + m = 2l`, and let `Sⱼ₋₁(δ)` not be a zero divisor for
`j ≥ 2` with `2j ≤ l + 1`. A map from `n` to `m` strands that commutes with the operators of a further strand for
`a + s (c ⊗ d)` and `s + a (c ⊗ d)` is a combination of noncrossing diagrams. -/
theorem mem_span_of_isPass (H : Inv c d) {a s δ : R} (has : a * s = 1)
    (hδ : c (0, 0) * d (0, 0) + c (0, 1) * d (0, 1) + c (1, 0) * d (1, 0) + c (1, 1) * d (1, 1) = δ)
    (hδ' : δ = -(a ^ 2 + s ^ 2)) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R)
    (hL : T.IsPass (kauffman a s c d) L) (hL' : T.IsPass (kauffman s a c d) L') {n m l : ℕ} (hl : n + m = 2 * l)
    (hS : ∀ j : ℕ, 2 * (j + 2) ≤ l + 1 → (Chebyshev.S R (j + 1)).eval δ ∈ nonZeroDivisors R) {f : M n →ₗ[R] M m}
    (hf : ∀ i j v, L m i j (f v) = f (L n i j v)) (hf' : ∀ i j v, L' m i j (f v) = f (L' n i j v)) :
    f ∈ Submodule.span R (Set.range (T.bendMap c d n m _ rfl)) := by
  obtain ⟨g, h, gh, hg, q, hq, h0, h1, h2, h3, he⟩ := exists_equivariant H has hδ hδ' h4 hL hL'
  have hu : a ^ 2 - s ^ 2 ∈ nonZeroDivisors R := by
    rw [show δ ^ 2 - 4 = (a ^ 2 - s ^ 2) * (a ^ 2 - s ^ 2) by rw [hδ']; linear_combination 4 * (a * s + 1) * has] at h4
    exact (mul_mem_nonZeroDivisors.1 h4).1
  have key : ∀ j : ℕ, (Chebyshev.S R j).eval δ ∈ nonZeroDivisors R →
      (q : FractionRing R[X]) ^ (2 * (j + 1)) - 1 ∈ nonZeroDivisors (FractionRing R[X]) := fun j hj => by
    have h5 := chebyshev_eval has hδ' j
    have h6 : (a ^ 2) ^ (2 * (j + 1)) - 1 = (-1) ^ j * a ^ (2 * (j + 1)) * ((Chebyshev.S R j).eval δ * (a ^ 2 - s ^ 2)) := by
      have e : a ^ (2 * (j + 1)) * s ^ (2 * (j + 1)) = 1 := by rw [← mul_pow, has, one_pow]
      have e' : ((-1 : R) ^ j) * (-1) ^ j = 1 := by rw [← mul_pow]; simp
      rw [h5]
      linear_combination -(a ^ (2 * (j + 1)) * (a ^ (2 * (j + 1)) - s ^ (2 * (j + 1)))) * e' + e
    rw [hq, ← map_pow, ← map_one (algebraMap R (FractionRing R[X])), ← map_sub, h6]
    refine nonZeroDivisors_algebraMap (mul_mem (mul_mem ?_ ?_) (mul_mem hj hu))
    · exact (isUnit_one.neg.pow j).mem_nonZeroDivisors
    · exact ((isUnit_iff_exists_inv.2 ⟨s, has⟩ : IsUnit a).pow _).mem_nonZeroDivisors
  refine mem_span_of_equivariant _ algebraMap_injective H h0 h1 h2 h3 ?_ hl (fun j h2 h3 => ?_) _ rfl (he hf hf')
  · have := key 0 (by simp)
    rwa [Nat.zero_add, mul_one] at this
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' h2
    have := key (j + 1) (by exact_mod_cast hS j h3)
    simpa only [add_assoc] using this

/-- For an odd number of ends the map is zero, if `Sⱼ(δ) - Sⱼ₋₁(δ)` is not a zero divisor for `j ≥ 1` with
`3 (2j + 1) ≤ n + m + 2`. -/
theorem eq_zero_of_isPass (H : Inv c d) {a s δ : R} (has : a * s = 1)
    (hδ : c (0, 0) * d (0, 0) + c (0, 1) * d (0, 1) + c (1, 0) * d (1, 0) + c (1, 1) * d (1, 1) = δ)
    (hδ' : δ = -(a ^ 2 + s ^ 2)) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R)
    (hL : T.IsPass (kauffman a s c d) L) (hL' : T.IsPass (kauffman s a c d) L') {n m : ℕ} (hl : (n + m) % 2 = 1)
    (hS : ∀ j : ℕ, 3 * (2 * (j + 1) + 1) ≤ n + m + 2 →
      (Chebyshev.S R (j + 1)).eval δ - (Chebyshev.S R j).eval δ ∈ nonZeroDivisors R) {f : M n →ₗ[R] M m}
    (hf : ∀ i j v, L m i j (f v) = f (L n i j v)) (hf' : ∀ i j v, L' m i j (f v) = f (L' n i j v)) : f = 0 := by
  obtain ⟨g, h, gh, hg, q, hq, h0, h1, h2, h3, he⟩ := exists_equivariant H has hδ hδ' h4 hL hL'
  have ha := isUnit_iff_exists_inv.2 ⟨s, has⟩
  have hu : a ^ 4 - 1 ∈ nonZeroDivisors R := by
    rw [show δ ^ 2 - 4 = (a ^ 2 - s ^ 2) * (s ^ 2 * (a ^ 4 - 1)) by
      rw [hδ']; linear_combination (4 * (a * s + 1) - (a ^ 2 - s ^ 2) * a ^ 2 * (a * s + 1)) * has] at h4
    exact (mul_mem_nonZeroDivisors.1 (mul_mem_nonZeroDivisors.1 h4).2).2
  have hu1 : a ^ 2 - 1 ∈ nonZeroDivisors R := by
    rw [show a ^ 4 - 1 = (a ^ 2 - 1) * (a ^ 2 + 1) by ring] at hu
    exact (mul_mem_nonZeroDivisors.1 hu).1
  have hz := (he hf hf').eq_zero (by
    rw [hq, ← map_pow, ← map_one (algebraMap R (FractionRing R[X])), ← map_sub, ← pow_mul]
    exact nonZeroDivisors_algebraMap hu) hl fun j h2 h3 h5 => by
      obtain ⟨i, rfl⟩ : ∃ i, j = 2 * (i + 1) + 1 := ⟨j / 2 - 1, by omega⟩
      have h6 := chebyshev_eval_sub has hδ' (i + 1)
      have h7 : (a ^ 2) ^ (2 * (i + 1) + 1) - 1 = (-1) ^ (i + 1) * a ^ (2 * (i + 1)) *
          (((Chebyshev.S R (i + 1)).eval δ - (Chebyshev.S R i).eval δ) * (a ^ 2 - 1)) := by
        have e : a ^ (2 * (i + 1)) * s ^ (2 * (i + 1)) = 1 := by rw [← mul_pow, has, one_pow]
        have e' : ((-1 : R) ^ (i + 1)) * (-1) ^ (i + 1) = 1 := by rw [← mul_pow]; simp
        push_cast at h6
        rw [add_sub_cancel_right] at h6
        rw [h6]
        linear_combination -(a ^ (2 * (i + 1)) * (a ^ (2 * (i + 1) + 2) - s ^ (2 * (i + 1)))) * e' + e
      rw [hq, ← map_pow, ← map_one (algebraMap R (FractionRing R[X])), ← map_sub, h7]
      refine nonZeroDivisors_algebraMap (mul_mem (mul_mem ?_ ?_) (mul_mem (hS i h5) hu1))
      · exact (isUnit_one.neg.pow _).mem_nonZeroDivisors
      · exact (ha.pow _).mem_nonZeroDivisors
  refine LinearMap.ext fun v => T.eq_zero_of_one_tmul (FractionRing R[X]) algebraMap_injective ?_
  rw [← LinearMap.baseChange_tmul, hz, LinearMap.zero_apply]

end Main

end TensorTower

end MathlibExt.QuantumSL2
