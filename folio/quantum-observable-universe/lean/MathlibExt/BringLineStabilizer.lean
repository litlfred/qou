import MathlibExt.BringSiegelFixedLine
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.RingTheory.OrzechProperty
import Mathlib.RingTheory.FiniteType
import Mathlib.Algebra.EuclideanDomain.Int
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Data.Fintype.Perm
import Mathlib.RingTheory.Int.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum.Prime

/-!
# The stabilizer of Bring's half-plane in `Sp(8, ℤ)`

Riera and Rodríguez embed `S₅`, the automorphism group of Bring's curve, in `Sp(8, ℤ)` and show
that the points of the Siegel space of genus 4 fixed by it are the matrices `τP`, `Im τ > 0`, with
`P = 5 - e eᵀ` (`BringSiegelFixedLine`). This file proves the rest of their Theorem 1: the
integral symplectic matrices that map this half-plane to itself are the products of an element of
`S₅`, which fixes every point, and an element of `Γ₀(5)`, which acts by
`τ ↦ (aτ + b) / (5cτ + d)`.

* `sE`, `gE`: the two subgroups, as integral block matrices; `act_line`: their action;
* `sE_mul_gE_symplectic`: the products are integral and symplectic;
* `gA_eq`, `gB_eq`: the generators of `S₅` used in `BringSiegelFixedLine` are the 5-cycle and
  minus a transposition, as elements of the same group;
* `stabilizer_iff`: the stabilizer is the product `S₅ · Γ₀(5)`;
* `mem_of_act_point`: a matrix that maps one point `τ₀P` of the half-plane into the half-plane
  stabilizes it, if `τ₀` satisfies no quadratic equation over `ℤ`.

## Why

Let `M = [[A, B], [C, D]]` map `τP` to `τ'P`. Then the matrix `5τA + BQ` is `τ'` times
`5τPC + PDQ`, with `Q = 5P⁻¹` integral. So the `2 × 2` minors of this pair of matrices vanish,
and each minor is a quadratic polynomial in `τ` with integer coefficients. If all of them are
zero polynomials, the four integer matrices `A`, `BQ`, `PC`, `PDQ` are proportional, hence integer
multiples `α, β, γ, δ` of one matrix `U` (`common_factor`). The symplectic relation then says
that `U` preserves `P` up to a scale, and that the scale is `1` (`isometry_of_factor`). The form
`P` has exactly ten vectors of norm 4, `± w₀, …, ± w₄`, with `wᵢ P wⱼ = -1` for `i ≠ j`, so its
isometries are `± S₅` (`eq_rho_of_isometry`). What is left of `M` is `[[α, β], [γ, δ]]`, which is in
`Γ₀(5)` (`blocks_eq`).

The coefficients are in a commutative Artinian ring `K` with an involution and a partial order,
for instance `ℂ` with complex conjugation, as in `BringSiegelFixedLine`.

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, Pacific J.
--   Math. 154 (1992) 179–200, Theorem 1.
-/

set_option autoImplicit false

namespace BringLineStabilizer

open Finset SiegelUpperHalfSpace BringPolarizationForm BringSiegelFixedLine

/-- Endomorphisms of `ℤ⁴`. -/
abbrev E := Module.End ℤ (Fin 4 → ℤ)

theorem ent4_op4 (t : Fin 4 → Fin 4 → ℤ) : ent4 (op4 t : E) = t := by
  funext i j; simp [ent4, op4_basis]

theorem op4_ent4 (X : E) : op4 (ent4 X) = X := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [op4_apply, apply_eq_sum4 X]; simp

theorem ent4_ext {X Y : E} (h : ∀ i j, ent4 X i j = ent4 Y i j) : X = Y := by
  rw [← op4_ent4 X, ← op4_ent4 Y]; congr 1; funext i j; exact h i j

theorem ent4_mul (X Y : E) (i j : Fin 4) : ent4 (X * Y) i j = ∑ k, ent4 X i k * ent4 Y k j := by
  conv_lhs => rw [← op4_ent4 X, ← op4_ent4 Y, ← op4_mul, ent4_op4]
  rfl

theorem ent4_smul (c : ℤ) (X : E) (i j : Fin 4) : ent4 (c • X) i j = c * ent4 X i j := rfl

/-- The transpose of an endomorphism of `ℤ⁴`. -/
def tp (X : E) : E := op4 (ttr (ent4 X))

theorem ent4_tp (X : E) (i j : Fin 4) : ent4 (tp X) i j = ent4 X j i := by
  rw [tp, ent4_op4]; rfl

theorem tp_mul (X Y : E) : tp (X * Y) = tp Y * tp X := by
  refine ent4_ext fun i j => ?_
  rw [ent4_tp, ent4_mul, ent4_mul]
  exact sum_congr rfl fun k _ => by rw [ent4_tp, ent4_tp, mul_comm]

theorem tp_smul (c : ℤ) (X : E) : tp (c • X) = c • tp X :=
  ent4_ext fun i j => by rw [ent4_tp, ent4_smul, ent4_smul, ent4_tp]

theorem tp_tp (X : E) : tp (tp X) = X := ent4_ext fun i j => by rw [ent4_tp, ent4_tp]

/-- The Riera–Rodríguez form `P` on `ℤ⁴`. -/
def pE : E := op4 polT

/-- The table of `5 P⁻¹ = 1 + e eᵀ`. -/
def invT : Fin 4 → Fin 4 → ℤ :=
  ![![2, -1, -1, 1], ![-1, 2, 1, -1], ![-1, 1, 2, -1], ![1, -1, -1, 2]]

/-- `5 P⁻¹` on `ℤ⁴`. -/
def qE : E := op4 invT

theorem op4_five : (op4 (fun i j => if i = j then 5 else 0) : E) = (5 : ℤ) • 1 := by
  refine LinearMap.ext fun v => funext fun i => ?_
  simp [op4_apply]

theorem pE_mul_qE : pE * qE = (5 : ℤ) • 1 := by
  rw [pE, qE, ← op4_mul, ← op4_five]; congr 1; decide +kernel

theorem qE_mul_pE : qE * pE = (5 : ℤ) • 1 := by
  rw [pE, qE, ← op4_mul, ← op4_five]; congr 1; decide +kernel

theorem tp_pE : tp pE = pE := by rw [tp, pE, ent4_op4]; congr 1; decide +kernel
theorem tp_qE : tp qE = qE := by rw [tp, qE, ent4_op4]; congr 1; decide +kernel

theorem smul_cancel {c : ℤ} (hc : c ≠ 0) {X Y : E} (h : c • X = c • Y) : X = Y :=
  ent4_ext fun i j => mul_left_cancel₀ hc (by rw [← ent4_smul, h, ent4_smul])

/-- A left inverse up to a nonzero integer is a right inverse. -/
theorem mul_comm_of_smul_one {X Y : E} {n : ℤ} (hn : n ≠ 0) (h : X * Y = n • 1) :
    Y * X = n • 1 := by
  have hX : Function.Injective X := by
    let i : (Fin 4 → ℤ) →ₗ[ℤ] LinearMap.range X :=
      LinearMap.codRestrict _ (n • (1 : E)) fun v => by rw [← h]; exact ⟨Y v, rfl⟩
    have hi : Function.Injective i := by
      intro v w hvw
      have h1 : n • v = n • w := congrArg Subtype.val hvw
      exact smul_right_injective _ hn h1
    have := OrzechProperty.injective_of_surjective_of_injective i X.rangeRestrict hi
      X.surjective_rangeRestrict
    exact fun v w hvw => this (Subtype.ext hvw)
  refine LinearMap.ext fun v => hX ?_
  have h2 : X (Y (X v)) = n • X v := LinearMap.congr_fun h (X v)
  rw [Module.End.mul_apply, h2]
  exact (map_smul X n v).symm

/-! ## Primitive integer vectors -/

/-- Every nonzero integer vector is a multiple of a vector with a Bezout relation. -/
theorem exists_primitive {ι : Type*} [Fintype ι] (x : ι → ℤ) (hx : x ≠ 0) :
    ∃ (g : ℤ) (u r : ι → ℤ), (∀ i, x i = g * u i) ∧ ∑ i, r i * u i = 1 := by
  obtain ⟨g, hg⟩ := (IsPrincipalIdealRing.principal (Ideal.span (Set.range x))).principal
  have hmem : ∀ i, ∃ u, x i = g * u := fun i => by
    have : x i ∈ Ideal.span (Set.range x) := Ideal.subset_span ⟨i, rfl⟩
    rw [hg] at this
    obtain ⟨u, hu⟩ := Submodule.mem_span_singleton.1 this
    exact ⟨u, by rw [← hu, smul_eq_mul, mul_comm]⟩
  choose u hu using hmem
  have hgm : g ∈ Ideal.span (Set.range x) := by rw [hg]; exact Submodule.mem_span_singleton_self g
  obtain ⟨r, hr⟩ := (Submodule.mem_span_range_iff_exists_fun ℤ).1 hgm
  have hg0 : g ≠ 0 := by
    rintro rfl
    exact hx (funext fun i => by rw [hu i, zero_mul]; rfl)
  refine ⟨g, u, r, hu, mul_left_cancel₀ hg0 ?_⟩
  rw [mul_one, mul_sum]
  conv_rhs => rw [← hr]
  exact sum_congr rfl fun i _ => by rw [smul_eq_mul, hu i]; ring

/-- A vector parallel to a primitive one is an integer multiple of it. -/
theorem multiple_of_parallel {ι : Type*} [Fintype ι] {u r v : ι → ℤ} (hu : ∑ i, r i * u i = 1)
    (h : ∀ i j, v i * u j = v j * u i) : ∃ c : ℤ, ∀ i, v i = c * u i := by
  refine ⟨∑ j, r j * v j, fun i => ?_⟩
  rw [sum_mul]
  calc v i = ∑ j, r j * u j * v i := by rw [← sum_mul, hu, one_mul]
    _ = _ := sum_congr rfl fun j _ => by linear_combination r j * h i j

/-- Two parallel integer vectors are multiples of one primitive vector. -/
theorem common_primitive {ι : Type*} [Fintype ι] (x y : ι → ℤ) (hxy : ¬ (x = 0 ∧ y = 0))
    (h : ∀ i j, x i * y j = x j * y i) :
    ∃ (u r : ι → ℤ) (a b : ℤ), ∑ i, r i * u i = 1 ∧ (∀ i, x i = a * u i) ∧ ∀ i, y i = b * u i := by
  by_cases hx : x = 0
  · obtain ⟨g, u, r, h1, h2⟩ := exists_primitive y fun hy => hxy ⟨hx, hy⟩
    exact ⟨u, r, 0, g, h2, fun i => by simp [hx], h1⟩
  · obtain ⟨g, u, r, h1, h2⟩ := exists_primitive x hx
    have hg : g ≠ 0 := by
      rintro rfl; exact hx (funext fun i => by rw [h1 i, zero_mul]; rfl)
    obtain ⟨c, hc⟩ := multiple_of_parallel (v := y) h2 fun i j =>
      mul_left_cancel₀ hg (by have := h i j; rw [h1 i, h1 j] at this; linear_combination -this)
    exact ⟨u, r, g, c, h2, h1, hc⟩

/-! ## The four blocks of a matrix that maps the line to itself -/

/-- `25 (AᵀD − CᵀB)` in the four tables `A`, `BQ`, `PC`, `PDQ`. -/
theorem key_identity {A B C D : E} (h1 : tp A * D - tp C * B = 1) :
    tp A * qE * (pE * D * qE) * pE - tp (pE * C) * qE * (B * qE) * pE = (25 : ℤ) • 1 := by
  have e1 : tp A * qE * (pE * D * qE) * pE = (25 : ℤ) • (tp A * D) := by
    calc _ = tp A * (qE * pE) * D * (qE * pE) := by noncomm_ring
      _ = _ := by rw [qE_mul_pE]; simp only [mul_smul_comm, smul_mul_assoc, mul_one,
          smul_smul]; norm_num
  have e2 : tp (pE * C) * qE * (B * qE) * pE = (25 : ℤ) • (tp C * B) := by
    calc _ = tp C * (pE * qE) * B * (qE * pE) := by rw [tp_mul, tp_pE]; noncomm_ring
      _ = _ := by
        rw [qE_mul_pE, pE_mul_qE]
        simp only [mul_smul_comm, smul_mul_assoc, mul_one, smul_smul]; norm_num
  rw [e1, e2, ← smul_sub, h1]

theorem one_ne_zero_E : (25 : ℤ) • (1 : E) ≠ 0 := fun h => by
  have := congrArg (fun X : E => ent4 X 0 0) h
  simp [ent4] at this

/-- **The common factor.** If the four tables `A`, `BQ`, `PC`, `PDQ` satisfy the three minor
identities of a pencil that stays on the line, they are integer multiples of one table `U`, and
`(αδ − βγ) UᵀQU = 5Q`. -/
theorem common_factor {A B C D : E} (h1 : tp A * D - tp C * B = 1)
    (hac : ∀ i j k l, ent4 A i j * ent4 (pE * C) k l = ent4 A k l * ent4 (pE * C) i j)
    (hbd : ∀ i j k l, ent4 (B * qE) i j * ent4 (pE * D * qE) k l =
      ent4 (B * qE) k l * ent4 (pE * D * qE) i j)
    (hmix : ∀ i j k l, ent4 A i j * ent4 (pE * D * qE) k l + ent4 (B * qE) i j * ent4 (pE * C) k l
      = ent4 A k l * ent4 (pE * D * qE) i j + ent4 (B * qE) k l * ent4 (pE * C) i j) :
    ∃ (U : E) (α β γ δ : ℤ), A = α • U ∧ B * qE = β • U ∧ pE * C = γ • U ∧
      pE * D * qE = δ • U ∧ (α * δ - β * γ) • (tp U * qE * U) = (5 : ℤ) • qE := by
  have key := key_identity h1
  have ext0 : ∀ X : E, (fun p : Fin 4 × Fin 4 => ent4 X p.1 p.2) = 0 → X = 0 := fun X h =>
    ent4_ext fun i j => by simpa [ent4] using congrFun h (i, j)
  obtain ⟨u, ru, α, γ, hu, hA, hC⟩ := common_primitive
    (fun p : Fin 4 × Fin 4 => ent4 A p.1 p.2) (fun p => ent4 (pE * C) p.1 p.2)
    (fun h => one_ne_zero_E (by
      rw [← key, ext0 _ h.1, ext0 _ h.2]
      have : tp 0 = 0 := ent4_ext fun i j => by rw [ent4_tp]; rfl
      simp [this])) fun p q => hac _ _ _ _
  obtain ⟨w, rw', β, δ, hw, hB, hD⟩ := common_primitive
    (fun p : Fin 4 × Fin 4 => ent4 (B * qE) p.1 p.2) (fun p => ent4 (pE * D * qE) p.1 p.2)
    (fun h => one_ne_zero_E (by rw [← key, ext0 _ h.1, ext0 _ h.2]; simp)) fun p q => hbd _ _ _ _
  set U : E := op4 fun i j => u (i, j) with hU
  set X : E := op4 fun i j => w (i, j) with hX
  have eA : A = α • U := ent4_ext fun i j => by rw [ent4_smul, hU, ent4_op4]; exact hA (i, j)
  have eC : pE * C = γ • U := ent4_ext fun i j => by
    rw [ent4_smul, hU, ent4_op4]; exact hC (i, j)
  have eB : B * qE = β • X := ent4_ext fun i j => by
    rw [ent4_smul, hX, ent4_op4]; exact hB (i, j)
  have eD : pE * D * qE = δ • X := ent4_ext fun i j => by
    rw [ent4_smul, hX, ent4_op4]; exact hD (i, j)
  have k2 : (α * δ - β * γ) • (tp U * qE * X * pE) = (25 : ℤ) • 1 := by
    rw [← key, eA, eB, eC, eD, tp_smul, tp_smul]
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul, sub_smul]
    rw [mul_comm δ α]
  have hne : α * δ - β * γ ≠ 0 := fun h => one_ne_zero_E (by rw [← k2, h, zero_smul])
  have hpar : ∀ p q, w p * u q = w q * u p := fun p q => by
    have h := hmix p.1 p.2 q.1 q.2
    have a1 := hA p; have a2 := hA q; have b1 := hB p; have b2 := hB q
    have c1 := hC p; have c2 := hC q; have d1 := hD p; have d2 := hD q
    (try simp only at a1 a2 b1 b2 c1 c2 d1 d2)
    rw [a1, a2, b1, b2, c1, c2, d1, d2] at h
    exact mul_left_cancel₀ hne (by linear_combination -h)
  obtain ⟨c, hc⟩ := multiple_of_parallel hu hpar
  have eX : X = c • U := ent4_ext fun i j => by
    rw [ent4_smul, hX, hU, ent4_op4, ent4_op4]; exact hc (i, j)
  refine ⟨U, α, β * c, γ, δ * c, eA, by rw [eB, eX, smul_smul], eC, by rw [eD, eX, smul_smul], ?_⟩
  refine smul_cancel (c := 5) (by norm_num) ?_
  have := congrArg (· * qE) k2
  simp only [smul_mul_assoc, one_mul] at this
  rw [mul_assoc (tp U * qE * X), pE_mul_qE, eX] at this
  simp only [mul_smul_comm, mul_one, smul_smul] at this ⊢
  rw [show 5 * (α * (δ * c) - β * c * γ) = (α * δ - β * γ) * (5 * c) by ring, this]
  norm_num

/-! ## The norm form of `P` and its short vectors -/

/-- `v P wᵀ` for integer row vectors. -/
def ip (v w : Fin 4 → ℤ) : ℤ := ∑ i, ∑ j, v i * polT i j * w j

theorem ip_self (v : Fin 4 → ℤ) : ip v v = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 +
      ((v 0 + v 1) ^ 2 + (v 0 + v 2) ^ 2 + (v 0 - v 3) ^ 2 + (v 1 - v 2) ^ 2 +
        (v 1 + v 3) ^ 2 + (v 2 + v 3) ^ 2) := by
  simp [ip, polT, Fin.sum_univ_four]; ring

/-- The five vectors `w₀, …, w₄` with `wᵢ P wⱼ = 5δᵢⱼ − 1`. -/
def five : Fin 5 → Fin 4 → ℤ :=
  ![![1, 0, 0, 0], ![0, -1, 0, 0], ![0, 0, -1, 0], ![0, 0, 0, 1], ![-1, 1, 1, -1]]

theorem ip_five : ∀ i j, ip (five i) (five j) = if i = j then 4 else -1 := by decide +kernel

theorem bound_of_ip {v : Fin 4 → ℤ} (h : ip v v ≤ 4) (i : Fin 4) : -2 ≤ v i ∧ v i ≤ 2 := by
  rw [ip_self] at h
  have hi : v i ^ 2 ≤ 4 := by
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one,
        Fin.reduceFinMk] <;> nlinarith [sq_nonneg (v 0), sq_nonneg (v 1), sq_nonneg (v 2),
        sq_nonneg (v 3), sq_nonneg (v 0 + v 1), sq_nonneg (v 0 + v 2), sq_nonneg (v 0 - v 3),
        sq_nonneg (v 1 - v 2), sq_nonneg (v 1 + v 3), sq_nonneg (v 2 + v 3)]
  constructor <;> nlinarith

theorem short_table : ∀ a b c d : Fin 5,
    (ip ![(a : ℤ) - 2, (b : ℤ) - 2, (c : ℤ) - 2, (d : ℤ) - 2]
      ![(a : ℤ) - 2, (b : ℤ) - 2, (c : ℤ) - 2, (d : ℤ) - 2] ≠ 2) ∧
    (ip ![(a : ℤ) - 2, (b : ℤ) - 2, (c : ℤ) - 2, (d : ℤ) - 2]
      ![(a : ℤ) - 2, (b : ℤ) - 2, (c : ℤ) - 2, (d : ℤ) - 2] = 4 →
      ∃ k : Fin 5, (∀ i, ![(a : ℤ) - 2, (b : ℤ) - 2, (c : ℤ) - 2, (d : ℤ) - 2] i = five k i) ∨
        ∀ i, ![(a : ℤ) - 2, (b : ℤ) - 2, (c : ℤ) - 2, (d : ℤ) - 2] i = -five k i) := by
  decide +kernel

theorem exists_code {v : Fin 4 → ℤ} (h : ip v v ≤ 4) : ∃ a b c d : Fin 5,
    v = ![(a : ℤ) - 2, (b : ℤ) - 2, (c : ℤ) - 2, (d : ℤ) - 2] := by
  have hc : ∀ i, ∃ a : Fin 5, v i = (a : ℤ) - 2 := fun i => by
    obtain ⟨h1, h2⟩ := bound_of_ip h i
    exact ⟨⟨(v i + 2).toNat, by omega⟩, by simp only; omega⟩
  obtain ⟨a, ha⟩ := hc 0; obtain ⟨b, hb⟩ := hc 1
  obtain ⟨c, hc'⟩ := hc 2; obtain ⟨d, hd⟩ := hc 3
  exact ⟨a, b, c, d, by funext i; fin_cases i <;> simp [ha, hb, hc', hd]⟩

/-- No vector has norm `2`. -/
theorem ip_ne_two (v : Fin 4 → ℤ) : ip v v ≠ 2 := fun h => by
  obtain ⟨a, b, c, d, rfl⟩ := exists_code (v := v) (by omega)
  exact (short_table a b c d).1 h

/-- The vectors of norm `4` are `± w₀, …, ± w₄`. -/
theorem eq_five_of_ip {v : Fin 4 → ℤ} (h : ip v v = 4) :
    ∃ (k : Fin 5) (ε : ℤ), (ε = 1 ∨ ε = -1) ∧ v = ε • five k := by
  obtain ⟨a, b, c, d, rfl⟩ := exists_code (v := v) (by omega)
  obtain ⟨k, hk | hk⟩ := (short_table a b c d).2 h
  · exact ⟨k, 1, .inl rfl, by funext i; rw [hk i]; simp⟩
  · exact ⟨k, -1, .inr rfl, by funext i; rw [hk i]; simp⟩

/-! ## The integral isometries of `P` are `± S₅` -/

/-- The signs `(1, −1, −1, 1)`. -/
def sg : Fin 4 → ℤ := ![1, -1, -1, 1]

/-- The table of `σ ∈ S₅` acting on row vectors by `wᵢ ↦ w_{σ i}`. -/
def rhoT (σ : Equiv.Perm (Fin 5)) : Fin 4 → Fin 4 → ℤ :=
  fun i j => sg i * five (σ i.castSucc) j

/-- `σ ∈ S₅` as an endomorphism of `ℤ⁴`. -/
def rho (σ : Equiv.Perm (Fin 5)) : E := op4 (rhoT σ)

/-- Row `i` of `X P Xᵀ`. -/
theorem ent4_conj_pE (X : E) (i j : Fin 4) :
    ent4 (X * pE * tp X) i j = ip (ent4 X i) (ent4 X j) := by
  rw [ent4_mul]
  simp only [ent4_mul, ent4_tp, sum_mul, ip, pE, ent4_op4]
  exact sum_comm

theorem polT_eq_sg : ∀ i j : Fin 4,
    polT i j = sg i * sg j * (if i = j then 4 else -1) := by decide +kernel

theorem sg_sq : ∀ i, sg i * sg i = 1 := by decide +kernel

theorem ip_smul (a b : ℤ) (v w : Fin 4 → ℤ) : ip (a • v) (b • w) = a * b * ip v w := by
  simp only [ip, mul_sum, Pi.smul_apply, smul_eq_mul]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- An injection of four points into five extends to a permutation. -/
theorem exists_perm (k : Fin 4 → Fin 5) (hk : Function.Injective k) :
    ∃ σ : Equiv.Perm (Fin 5), ∀ i, σ i.castSucc = k i := by
  let e : {x : Fin 5 // x ∈ Set.range (Fin.castSucc (n := 4))} ≃ {x : Fin 5 // x ∈ Set.range k} :=
    (Equiv.ofInjective _ (Fin.castSucc_injective 4)).symm.trans (Equiv.ofInjective k hk)
  refine ⟨e.extendSubtype, fun i => ?_⟩
  rw [e.extendSubtype_apply_of_mem _ ⟨i, rfl⟩]
  have : (Equiv.ofInjective _ (Fin.castSucc_injective 4)).symm ⟨i.castSucc, ⟨i, rfl⟩⟩ = i :=
    (Equiv.symm_apply_eq _).2 rfl
  simp only [e, Equiv.trans_apply, this]
  rfl

/-- **The integral isometries of `P` are `± S₅`.** -/
theorem eq_rho_of_isometry {U : E} (h : U * pE * tp U = pE) :
    ∃ (σ : Equiv.Perm (Fin 5)) (ε : ℤ), (ε = 1 ∨ ε = -1) ∧ U = ε • rho σ := by
  have hip : ∀ i j, ip (ent4 U i) (ent4 U j) = polT i j := fun i j => by
    rw [← ent4_conj_pE, h, pE, ent4_op4]
  have hrow : ∀ i, ∃ (k : Fin 5) (ε : ℤ), (ε = 1 ∨ ε = -1) ∧ ent4 U i = ε • five k := fun i =>
    eq_five_of_ip (by rw [hip, polT_eq_sg, sg_sq]; simp)
  choose k ε hε hU using hrow
  have hoff : ∀ i j, i ≠ j → k i ≠ k j ∧ ε i * sg i = ε j * sg j := fun i j hij => by
    have h1 := hip i j
    rw [hU i, hU j, ip_smul, ip_five, polT_eq_sg, if_neg hij] at h1
    have si : sg i = 1 ∨ sg i = -1 := by fin_cases i <;> simp [sg]
    have sj : sg j = 1 ∨ sg j = -1 := by fin_cases j <;> simp [sg]
    have hk : k i ≠ k j := fun hk => by
      rw [if_pos hk] at h1
      rcases hε i with a | a <;> rcases hε j with b | b <;> rcases si with c | c <;>
        rcases sj with d | d <;> rw [a, b, c, d] at h1 <;> omega
    refine ⟨hk, ?_⟩
    rw [if_neg hk] at h1
    rcases hε i with a | a <;> rcases hε j with b | b <;> rcases si with c | c <;>
      rcases sj with d | d <;> rw [a, b, c, d] at h1 ⊢ <;> omega
  obtain ⟨σ, hσ⟩ := exists_perm k fun i j hij => by_contra fun hne => (hoff i j hne).1 hij
  refine ⟨σ, ε 0 * sg 0, ?_, ent4_ext fun i j => ?_⟩
  · rcases hε 0 with a | a <;> simp [a, sg]
  · have hc : ε i * sg i = ε 0 * sg 0 := by
      by_cases hi : i = 0
      · rw [hi]
      · exact (hoff i 0 hi).2
    rw [ent4_smul, rho, ent4_op4, rhoT, hσ, hU, ← hc]
    simp only [Pi.smul_apply, smul_eq_mul]
    linear_combination (-(ε i * five (k i) j)) * sg_sq i

/-! ## The scale of the common factor -/

theorem pE_cancel_left {X Y : E} (h : pE * X = pE * Y) : X = Y :=
  smul_cancel (c := 5) (by norm_num) (by
    have := congrArg (qE * ·) h
    simpa only [← mul_assoc, qE_mul_pE, smul_mul_assoc, one_mul] using this)

theorem pE_cancel_right {X Y : E} (h : X * pE = Y * pE) : X = Y :=
  smul_cancel (c := 5) (by norm_num) (by
    have := congrArg (· * qE) h
    simpa only [mul_assoc, pE_mul_qE, mul_smul_comm, mul_one] using this)

/-- `UᵀQU = λQ` gives `UPUᵀ = λP`. -/
theorem conj_of_dual {U : E} {l : ℤ} (hl : l ≠ 0) (h : tp U * qE * U = l • qE) :
    U * pE * tp U = l • pE := by
  have h1 : (pE * tp U * qE) * U = (5 * l) • 1 := by
    calc _ = pE * (tp U * qE * U) := by noncomm_ring
      _ = _ := by rw [h, mul_smul_comm, pE_mul_qE, smul_smul, mul_comm]
  have h2 := mul_comm_of_smul_one (by omega) h1
  refine smul_cancel (c := 5) (by norm_num) ?_
  have h3 := congrArg (· * pE) h2
  simp only [smul_mul_assoc, one_mul] at h3
  rw [← mul_smul, ← h3]
  calc (5 : ℤ) • (U * pE * tp U) = U * pE * tp U * (qE * pE) := by
        rw [qE_mul_pE, mul_smul_comm, mul_one]
    _ = _ := by noncomm_ring

/-- If `5` divides `γ X` entrywise and not `γ`, then `X` is divisible by `5`. -/
theorem exists_div {X Y : E} {n g : ℤ} (hg : IsCoprime n g) (h : n • Y = g • X) :
    ∃ Z : E, X = n • Z := by
  have hd : ∀ i j, n ∣ ent4 X i j := fun i j =>
    hg.dvd_of_dvd_mul_left ⟨ent4 Y i j, by rw [← ent4_smul, ← h, ent4_smul]⟩
  choose z hz using hd
  exact ⟨op4 z, ent4_ext fun i j => by rw [ent4_smul, ent4_op4]; exact hz i j⟩

theorem ent_qE00 : ent4 qE 0 0 = 2 := by rw [qE, ent4_op4]; rfl
theorem ent_qE01 : ent4 qE 0 1 = -1 := by rw [qE, ent4_op4]; rfl
theorem ent_pE00 : ent4 pE 0 0 = 4 := by rw [pE, ent4_op4]; rfl

/-- `U = P W` is impossible for `UPUᵀ = 5P` and for `UPUᵀ = P`. -/
theorem not_pE_mul {W : E} {l : ℤ} (hl : l = 1 ∨ l = 5)
    (h : (pE * W) * pE * tp (pE * W) = l • pE) : False := by
  have h1 : W * pE * tp W * pE = l • 1 := pE_cancel_left (by
    rw [mul_smul_comm, mul_one, ← h, tp_mul, tp_pE]; noncomm_ring)
  have h2 : (5 : ℤ) • (W * pE * tp W) = l • qE := by
    have := congrArg (· * qE) h1
    simpa only [mul_assoc, pE_mul_qE, mul_smul_comm, mul_one, smul_mul_assoc, one_mul] using this
  have h3 := congrArg (fun X => ent4 X 0 0) h2
  simp only [ent4_smul, ent4_conj_pE, ent_qE00] at h3
  rcases hl with rfl | rfl
  · omega
  · exact ip_ne_two _ (by linarith)

theorem qnorm_nonneg (U : E) : 0 ≤ ent4 (tp U * qE * U) 0 0 := by
  have : ent4 (tp U * qE * U) 0 0 = ent4 U 0 0 ^ 2 + ent4 U 1 0 ^ 2 + ent4 U 2 0 ^ 2 +
      ent4 U 3 0 ^ 2 + (ent4 U 0 0 - ent4 U 1 0 - ent4 U 2 0 + ent4 U 3 0) ^ 2 := by
    simp [ent4_mul, ent4_tp, qE, ent4_op4, Fin.sum_univ_four, invT]; ring
  rw [this]; positivity

theorem prime_five : Prime (5 : ℤ) := Nat.prime_iff_prime_int.1 (by norm_num)

/-- **The scale is `1`.** -/
theorem isometry_of_factor {C D U : E} {α β γ δ : ℤ}
    (hC : pE * C = γ • U) (hD : pE * D * qE = δ • U)
    (h : (α * δ - β * γ) • (tp U * qE * U) = (5 : ℤ) • qE) :
    α * δ - β * γ = 5 ∧ U * pE * tp U = pE := by
  set e := α * δ - β * γ with he
  have h01 := congrArg (fun X => ent4 X 0 1) h
  have h00 := congrArg (fun X => ent4 X 0 0) h
  simp only [ent4_smul, ent_qE00, ent_qE01] at h01 h00
  have hpos : 0 < e := by
    have := qnorm_nonneg U
    by_contra hc
    nlinarith
  have hdvd : e ∣ 5 := ⟨-ent4 (tp U * qE * U) 0 1, by linarith⟩
  have he5 : e = 1 ∨ e = 5 := by
    have : e ≤ 5 := Int.le_of_dvd (by norm_num) hdvd
    interval_cases e <;> omega
  rcases he5 with h1 | h5
  · exfalso
    rw [h1, one_smul] at h
    have hU := conj_of_dual (by norm_num) h
    have hC5 : (5 : ℤ) • C = γ • (qE * U) := by
      rw [← mul_smul_comm, ← hC, ← mul_assoc, qE_mul_pE, smul_mul_assoc, one_mul]
    by_cases hg : (5 : ℤ) ∣ γ
    · have hcop : IsCoprime (25 : ℤ) δ := by
        have h5 : IsCoprime (5 : ℤ) δ := by
          obtain ⟨g, rfl⟩ := hg
          exact ⟨-(β * g), α, by linarith⟩
        have := h5.mul_left h5
        norm_num at this; exact this
      have hD25 : (25 : ℤ) • D = δ • (qE * U * pE) := by
        have : qE * (pE * D * qE) * pE = (25 : ℤ) • D := by
          calc _ = (qE * pE) * D * (qE * pE) := by noncomm_ring
            _ = _ := by
              rw [qE_mul_pE]; simp only [mul_smul_comm, smul_mul_assoc, mul_one, one_mul, smul_smul]
              norm_num
        rw [← this, hD]; simp only [mul_smul_comm, smul_mul_assoc]
      obtain ⟨Z, hZ⟩ := exists_div hcop hD25
      have hUZ : U = pE * Z * qE := by
        refine smul_cancel (c := 25) (by norm_num) ?_
        calc (25 : ℤ) • U = (pE * qE) * U * (pE * qE) := by
              rw [pE_mul_qE]; simp only [mul_smul_comm, smul_mul_assoc, mul_one, one_mul, smul_smul]
              norm_num
          _ = pE * (qE * U * pE) * qE := by noncomm_ring
          _ = _ := by rw [hZ]; simp only [mul_smul_comm, smul_mul_assoc]
      have h2 : (5 : ℤ) • (Z * qE * tp Z) = qE := by
        have h3 : pE * ((5 : ℤ) • (Z * qE * tp Z)) * pE = (5 : ℤ) • pE := by
          rw [← hU, hUZ, tp_mul, tp_mul, tp_pE, tp_qE]
          calc _ = pE * Z * ((5 : ℤ) • 1) * qE * tp Z * pE := by
                simp only [mul_smul_comm, smul_mul_assoc, mul_one]; noncomm_ring
            _ = _ := by rw [← qE_mul_pE]; noncomm_ring
        refine pE_cancel_right (pE_cancel_left ?_)
        rw [← mul_assoc, h3, qE_mul_pE, mul_smul_comm, mul_one]
      have h4 := congrArg (fun X => ent4 X 0 0) h2
      simp only [ent4_smul, ent_qE00] at h4
      omega
    · have hcop : IsCoprime (5 : ℤ) γ :=
        (Prime.coprime_iff_not_dvd prime_five).2 hg
      obtain ⟨Z, hZ⟩ := exists_div hcop hC5
      have hUZ : U = pE * Z := by
        refine smul_cancel (c := 5) (by norm_num) ?_
        rw [← mul_smul_comm, ← hZ, ← mul_assoc, pE_mul_qE, smul_mul_assoc, one_mul]
      exact not_pE_mul (.inr rfl) (hUZ ▸ hU)
  · refine ⟨h5, ?_⟩
    rw [h5] at h
    have := conj_of_dual (l := 1) (by norm_num)
      (by rw [one_smul]; exact smul_cancel (c := 5) (by norm_num) h)
    rwa [one_smul] at this

/-! ## `S₅` and `Γ₀(5)` as integral symplectic blocks -/

/-- `S₅` acts on the row vectors `wₖ` by permuting them. -/
theorem five_rho : ∀ (τ : Equiv.Perm (Fin 5)) (k : Fin 5) (j : Fin 4),
    ∑ l, five k l * rhoT τ l j = five (τ k) j := by decide +kernel

/-- `σ ↦ ρ(σ)` reverses products, because `S₅` acts on row vectors from the right. -/
theorem rho_mul (σ τ : Equiv.Perm (Fin 5)) : rho σ * rho τ = rho (τ * σ) := by
  refine ent4_ext fun i j => ?_
  rw [ent4_mul]
  simp only [rho, ent4_op4]
  calc ∑ l, rhoT σ i l * rhoT τ l j = sg i * ∑ l, five (σ i.castSucc) l * rhoT τ l j := by
        rw [mul_sum]; exact sum_congr rfl fun l _ => by rw [rhoT]; ring
    _ = _ := by rw [five_rho]; rfl

theorem rho_one : rho 1 = 1 := by
  rw [rho, ← op4_one]; congr 1; decide +kernel

theorem rho_isometry (σ : Equiv.Perm (Fin 5)) : rho σ * pE * tp (rho σ) = pE := by
  refine ent4_ext fun i j => ?_
  have hr : ∀ i, ent4 (rho σ) i = sg i • five (σ i.castSucc) := fun i => by
    rw [rho, ent4_op4]; rfl
  rw [ent4_conj_pE, hr, hr, ip_smul, ip_five, pE, ent4_op4, polT_eq_sg]
  simp only [EmbeddingLike.apply_eq_iff_eq, Fin.castSucc_inj]

/-- `S₅` acts faithfully. -/
theorem rho_injective : Function.Injective rho := by
  have h5 : ∀ a b : Fin 5, (∀ j, five a j = five b j) → a = b := by decide +kernel
  intro σ τ h
  have h4 : ∀ i : Fin 4, σ i.castSucc = τ i.castSucc := fun i => h5 _ _ fun j => by
    have := congrFun (congrFun (congrArg ent4 h) i) j
    simp only [rho, ent4_op4, rhoT] at this
    have h2 := congrArg (sg i * ·) this
    simpa only [← mul_assoc, sg_sq, one_mul] using h2
  have hall : ∀ k : Fin 5, k ≠ Fin.last 4 → σ k = τ k := fun k hk => by
    obtain ⟨i, rfl⟩ := Fin.exists_castSucc_eq.2 hk
    exact h4 i
  refine Equiv.ext fun k => ?_
  by_cases hk : k = Fin.last 4
  · subst hk
    by_contra hne
    set m := τ.symm (σ (Fin.last 4)) with hm
    have hτ : τ m = σ (Fin.last 4) := τ.apply_symm_apply _
    have hml : m ≠ Fin.last 4 := fun h => hne (by rw [← hτ, h])
    exact hml (σ.injective (by rw [hall m hml, hτ]))
  · exact hall k hk

/-- The order-five generator `α` is the five-cycle, on the first Lagrangian half. -/
theorem gA_eq : ∃ σ : Equiv.Perm (Fin 5), op4 gA = rho σ ∧ ∀ k, σ k = ![4, 0, 3, 1, 2] k := by
  refine ⟨⟨![4, 0, 3, 1, 2], ![1, 3, 4, 2, 0], by decide, by decide⟩, ?_, fun _ => rfl⟩
  rw [rho]; congr 1; decide +kernel

/-- The involution `β` is minus the transposition of `w₀` and `w₄`; `−1` lies in `Γ₀(5)`. -/
theorem gB_eq : op4 gB = -rho (Equiv.swap 0 4) := by
  have : (op4 gB : E) = (-1 : ℤ) • rho (Equiv.swap 0 4) := ent4_ext fun i j => by
    rw [ent4_smul, rho, ent4_op4, ent4_op4]; revert i j; decide +kernel
  rw [this, neg_smul, one_smul]

/-- The block `[[ρ(σ), 0], [0, ρ(σ)⁻ᵀ]]` of `σ ∈ S₅`. -/
def sE (σ : Equiv.Perm (Fin 5)) : Blocks E := ⟨rho σ, 0, 0, tp (rho σ⁻¹)⟩

/-- The block of `[[a, b], [5c, d]] ∈ Γ₀(5)`: `[[a, bP], [5c P⁻¹, d]]`. -/
def gE (a b c d : ℤ) : Blocks E := ⟨a • 1, b • pE, c • qE, d • 1⟩

theorem qE_rho_pE (σ : Equiv.Perm (Fin 5)) : qE * rho σ * pE = (5 : ℤ) • tp (rho σ⁻¹) := by
  have h1 : tp (rho σ) * tp (rho σ⁻¹) = 1 := by
    rw [← tp_mul, rho_mul, mul_inv_cancel, rho_one]
    exact ent4_ext fun i j => by rw [ent4_tp]; simp [ent4, eq_comm]
  calc qE * rho σ * pE = qE * (rho σ * pE * tp (rho σ)) * tp (rho σ⁻¹) := by
        rw [mul_assoc qE (rho σ * pE * tp (rho σ)), mul_assoc (rho σ * pE) (tp (rho σ)), h1,
            mul_one,
          mul_assoc qE (rho σ) pE]
    _ = _ := by rw [rho_isometry, qE_mul_pE, smul_mul_assoc, one_mul]

/-- **The four blocks, from the common factor.** -/
theorem blocks_eq {A B C D U : E} {α β γ δ : ℤ} (hA : A = α • U) (hB : B * qE = β • U)
    (hC : pE * C = γ • U) (hD : pE * D * qE = δ • U)
    (h : (α * δ - β * γ) • (tp U * qE * U) = (5 : ℤ) • qE) :
    ∃ (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ), a * d - 5 * b * c = 1 ∧
      (⟨A, B, C, D⟩ : Blocks E) = sE σ * gE a b c d := by
  obtain ⟨hdet, hU⟩ := isometry_of_factor hC hD h
  obtain ⟨σ, ε, hε, rfl⟩ := eq_rho_of_isometry hU
  have hε2 : ε * ε = 1 := by rcases hε with rfl | rfl <;> norm_num
  have hC5 : (5 : ℤ) • C = γ • (qE * (ε • rho σ)) := by
    rw [← mul_smul_comm, ← hC, ← mul_assoc, qE_mul_pE, smul_mul_assoc, one_mul]
  have hB5 : (5 : ℤ) • B = β • ((ε • rho σ) * pE) := by
    rw [← smul_mul_assoc, ← hB, mul_assoc, qE_mul_pE, mul_smul_comm, mul_one]
  obtain ⟨c, rfl⟩ : (5 : ℤ) ∣ γ := by
    by_contra hg
    obtain ⟨Z, hZ⟩ := exists_div ((Prime.coprime_iff_not_dvd prime_five).2 hg) hC5
    have hUZ : ε • rho σ = pE * Z := by
      refine smul_cancel (c := 5) (by norm_num) ?_
      rw [← mul_smul_comm, ← hZ, ← mul_assoc, pE_mul_qE, smul_mul_assoc, one_mul]
    rw [hUZ] at hU
    exact not_pE_mul (.inl rfl) (by rw [hU, one_smul])
  obtain ⟨b, rfl⟩ : (5 : ℤ) ∣ β := by
    by_contra hg
    obtain ⟨Z, hZ⟩ := exists_div ((Prime.coprime_iff_not_dvd prime_five).2 hg) hB5
    have hUZ : ε • rho σ = Z * qE := by
      refine smul_cancel (c := 5) (by norm_num) ?_
      rw [← smul_mul_assoc, ← hZ, mul_assoc, pE_mul_qE, mul_smul_comm, mul_one]
    have h1 : (5 : ℤ) • (Z * qE * tp Z) = pE := by
      rw [← hU, hUZ, tp_mul, tp_qE]
      calc _ = Z * (qE * pE) * (qE * tp Z) := by
            rw [qE_mul_pE]; simp only [mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
        _ = _ := by noncomm_ring
    have h2 := congrArg (fun X => ent4 X 0 0) h1
    simp only [ent4_smul, ent_pE00] at h2
    omega
  have hD5 : (5 : ℤ) • D = (δ * ε) • tp (rho σ⁻¹) := by
    refine smul_cancel (c := 5) (by norm_num) ?_
    calc (5 : ℤ) • ((5 : ℤ) • D) = (qE * pE) * D * (qE * pE) := by
          rw [qE_mul_pE]; simp only [mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
      _ = qE * (pE * D * qE) * pE := by noncomm_ring
      _ = (δ * ε) • (qE * rho σ * pE) := by
          rw [hD]; simp only [mul_smul_comm, smul_mul_assoc, smul_smul]
      _ = _ := by rw [qE_rho_pE, smul_comm]
  have hαδ : α * δ = 5 * (1 + 5 * b * c) := by linarith
  have h5δ : (5 : ℤ) ∣ δ * ε := by
    have h1 : tp (rho σ⁻¹) * tp (rho σ) = 1 := by
      rw [← tp_mul, rho_mul, inv_mul_cancel, rho_one]
      exact ent4_ext fun i j => by rw [ent4_tp]; simp [ent4, eq_comm]
    have h2 := congrArg (· * tp (rho σ)) hD5
    simp only [smul_mul_assoc, h1] at h2
    have h3 := congrArg (fun X => ent4 X 0 0) h2
    simp only [ent4_smul] at h3
    exact ⟨_, by rw [h3]; simp [ent4]⟩
  obtain ⟨d, hd⟩ := h5δ
  refine ⟨σ, α * ε, b * ε, c * ε, d, ?_, ?_⟩
  · have : (5 : ℤ) * (α * ε * d) = α * δ * (ε * ε) := by linear_combination (-(α * ε)) * hd
    rw [hε2, hαδ] at this
    linear_combination (by linarith : α * ε * d = 1 + 5 * b * c) - 5 * b * c * hε2
  · have eB : B = (b * ε) • (rho σ * pE) := smul_cancel (c := 5) (by norm_num) (by
      rw [hB5]; simp only [smul_mul_assoc, smul_smul]; ring_nf)
    have eC : C = (c * ε) • (qE * rho σ) := smul_cancel (c := 5) (by norm_num) (by
      rw [hC5]; simp only [mul_smul_comm, smul_smul]; ring_nf)
    have eD : D = d • tp (rho σ⁻¹) := smul_cancel (c := 5) (by norm_num) (by
      rw [hD5, hd, smul_smul])
    have hqr : tp (rho σ⁻¹) * qE = qE * rho σ := by
      refine smul_cancel (c := 5) (by norm_num) ?_
      rw [← smul_mul_assoc, ← qE_rho_pE, mul_assoc, pE_mul_qE, mul_smul_comm, mul_one]
    ext1
    · simp only [sE, gE, mul_A, hA, zero_mul, add_zero, mul_smul_comm, mul_one, smul_smul,
        smul_zero]
    · simp only [sE, gE, mul_B, eB, zero_mul, add_zero, mul_smul_comm, smul_zero]
    · simp only [sE, gE, mul_C, eC, zero_mul, zero_add, mul_smul_comm, hqr, smul_zero]
    · simp only [sE, gE, mul_D, eD, zero_mul, zero_add, mul_smul_comm, mul_one, smul_zero]

/-! ## Base change to `K` and the action on the Siegel set -/

theorem dot4_ext {X Y : E} (h : ∀ x y, stdS x (X y) = stdS x (Y y)) : X = Y :=
  ent4_ext fun i j => by
    have := h (fun k => if i = k then 1 else 0) (fun k => if j = k then 1 else 0)
    revert this
    fin_cases i <;> simp [stdS, dot4, ent4]

theorem stdS_tp (X : E) (x y : Fin 4 → ℤ) : stdS (X x) y = stdS x (tp X y) := by
  simp only [stdS, LinearMap.mk₂_apply, dot4, apply_eq_sum4 X, apply_eq_sum4 (tp X), ent4_tp,
    Fin.sum_univ_four]
  ring

/-- The symplectic relations of an integral block matrix, as identities in `End(ℤ⁴)`. -/
theorem symp_rel {M : Blocks E} (hM : IsSymplecticFor stdS M) :
    tp M.A * M.C = tp M.C * M.A ∧ tp M.B * M.D = tp M.D * M.B ∧
      tp M.A * M.D - tp M.C * M.B = 1 ∧ tp M.D * M.A - tp M.B * M.C = 1 := by
  refine ⟨dot4_ext fun x y => ?_, dot4_ext fun x y => ?_, dot4_ext fun x y => ?_,
    dot4_ext fun x y => ?_⟩
  · simpa only [stdS_tp, Module.End.mul_apply] using hM.ac x y
  · simpa only [stdS_tp, Module.End.mul_apply] using hM.bd x y
  · simpa only [stdS_tp, LinearMap.sub_apply, Module.End.mul_apply, map_sub, Module.End.one_apply]
      using hM.ad x y
  · simpa only [stdS_tp, LinearMap.sub_apply, Module.End.mul_apply, map_sub, Module.End.one_apply]
      using hM.da x y

section BaseChange

variable {K : Type*} [CommRing K]

/-- An integral endomorphism over `K`. -/
def bcE (X : E) : Module.End K (Fin 4 → K) := op4 (ent4 X)

theorem bcE_op4 (t : Fin 4 → Fin 4 → ℤ) : (bcE (op4 t) : Module.End K _) = op4 t := by
  rw [bcE, ent4_op4]

theorem bcE_mul (X Y : E) : (bcE (X * Y) : Module.End K _) = bcE X * bcE Y := by
  rw [bcE, bcE, bcE, ← op4_mul]; congr 1; funext i j; exact ent4_mul X Y i j

theorem bcE_smul (n : ℤ) (X : E) : (bcE (n • X) : Module.End K _) = (n : K) • bcE X := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [LinearMap.smul_apply, Pi.smul_apply, bcE, bcE, op4_apply, op4_apply, smul_eq_mul, mul_sum]
  exact sum_congr rfl fun j _ => by rw [ent4_smul]; push_cast; ring

theorem bcE_sub (X Y : E) : (bcE (X - Y) : Module.End K _) = bcE X - bcE Y := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [LinearMap.sub_apply, Pi.sub_apply, bcE, bcE, bcE, op4_apply, op4_apply, op4_apply,
    ← sum_sub_distrib]
  refine sum_congr rfl fun j _ => ?_
  rw [show ent4 (X - Y) i j = ent4 X i j - ent4 Y i j from rfl]; push_cast; ring

theorem bcE_one : (bcE 1 : Module.End K _) = 1 := by
  rw [← op4_one, bcE_op4, op4_one]

theorem bcE_zero : (bcE 0 : Module.End K _) = 0 := by
  rw [← zero_smul ℤ (1 : E), bcE_smul, Int.cast_zero, zero_smul]

theorem bcE_pE : (bcE pE : Module.End K _) = polEnd := by rw [pE, bcE_op4, polEnd_eq_op4]

/-- An integral block matrix over `K`. -/
def bc (M : Blocks E) : Blocks (Module.End K (Fin 4 → K)) :=
  ⟨bcE M.A, bcE M.B, bcE M.C, bcE M.D⟩

theorem stdS_bcE (X : E) (x y : Fin 4 → K) : stdS (bcE X x) y = stdS x (bcE (tp X) y) := by
  simp only [stdS, LinearMap.mk₂_apply, dot4, bcE, op4_apply, ent4_tp, Fin.sum_univ_four]
  ring

variable [StarRing K]

theorem stdH_bcE (X : E) (x y : Fin 4 → K) : stdH (bcE X x) y = stdH x (bcE (tp X) y) := by
  simp only [stdH, LinearMap.mk₂'ₛₗ_apply, dot4, bcE, op4_apply, ent4_tp, Fin.sum_univ_four,
    Pi.star_apply, star_add, star_mul', star_intCast]
  ring

omit [StarRing K] in
theorem bc_symplectic {σ : K →+* K} {f : (Fin 4 → K) →ₛₗ[σ] (Fin 4 → K) →ₗ[K] K}
    (hf : ∀ (X : E) x y, f (bcE X x) y = f x (bcE (tp X) y)) {M : Blocks E}
    (hM : IsSymplecticFor stdS M) : IsSymplecticFor f (bc M) := by
  obtain ⟨h1, h2, h3, h4⟩ := symp_rel hM
  refine ⟨fun x y => ?_, fun x y => ?_, fun x y => ?_, fun x y => ?_⟩ <;>
    simp only [bc, hf, ← Module.End.mul_apply, ← bcE_mul, ← map_sub, ← LinearMap.sub_apply,
      ← bcE_sub, h1, h2, h3, h4, bcE_one, Module.End.one_apply]

end BaseChange

/-! ## The product `S₅ · Γ₀(5)` -/

theorem tp_one : tp 1 = 1 := ent4_ext fun i j => by rw [ent4_tp]; simp [ent4, eq_comm]

theorem tp_rho_mul (σ : Equiv.Perm (Fin 5)) : tp (rho σ) * tp (rho σ⁻¹) = 1 := by
  rw [← tp_mul, rho_mul, mul_inv_cancel, rho_one, tp_one]

theorem sE_mul_gE (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ) :
    sE σ * gE a b c d =
      ⟨a • rho σ, b • (rho σ * pE), c • (qE * rho σ), d • tp (rho σ⁻¹)⟩ := by
  have hqr : tp (rho σ⁻¹) * qE = qE * rho σ := by
    refine smul_cancel (c := 5) (by norm_num) ?_
    rw [← smul_mul_assoc, ← qE_rho_pE, mul_assoc, pE_mul_qE, mul_smul_comm, mul_one]
  ext1 <;> simp only [sE, gE, mul_A, mul_B, mul_C, mul_D, zero_mul, add_zero, zero_add,
    mul_smul_comm, mul_one, hqr, smul_zero]

/-- `S₅ · Γ₀(5)` consists of integral symplectic matrices. -/
theorem sE_mul_gE_symplectic (σ : Equiv.Perm (Fin 5)) {a b c d : ℤ} (h : a * d - 5 * b * c = 1) :
    IsSymplecticFor stdS (sE σ * gE a b c d) := by
  have h1 := tp_rho_mul σ
  have h1' : tp (tp (rho σ⁻¹)) * rho σ = 1 := by
    rw [tp_tp, rho_mul, mul_inv_cancel, rho_one]
  have hq : tp (rho σ) * qE * rho σ * pE = (5 : ℤ) • 1 := by
    calc _ = tp (rho σ) * (qE * rho σ * pE) := by noncomm_ring
      _ = _ := by rw [qE_rho_pE, mul_smul_comm, h1]
  have hq' : pE * tp (rho σ) * qE * rho σ = (5 : ℤ) • 1 := by
    have := congrArg tp hq
    rw [tp_mul, tp_mul, tp_mul, tp_tp, tp_pE, tp_qE, tp_smul, tp_one] at this
    rw [← this]; noncomm_ring
  have key : ∀ {X Y : E}, X = Y → ∀ x y, stdS x (X y) = stdS x (Y y) := fun h _ _ => by rw [h]
  have r1 : tp (a • rho σ) * (c • (qE * rho σ)) = tp (c • (qE * rho σ)) * (a • rho σ) := by
    simp only [tp_smul, tp_mul, tp_qE, smul_mul_assoc, mul_smul_comm, mul_assoc]
    rw [smul_comm]
  have r2 : tp (b • (rho σ * pE)) * (d • tp (rho σ⁻¹)) =
      tp (d • tp (rho σ⁻¹)) * (b • (rho σ * pE)) := by
    simp only [tp_smul, tp_mul, tp_pE, smul_mul_assoc, mul_smul_comm]
    rw [mul_assoc pE, h1, ← mul_assoc, h1', mul_one, one_mul, smul_comm]
  have r3 : tp (a • rho σ) * (d • tp (rho σ⁻¹)) - tp (c • (qE * rho σ)) * (b • (rho σ * pE)) =
      1 := by
    simp only [tp_smul, tp_mul, tp_qE, smul_mul_assoc, mul_smul_comm]
    rw [h1, ← mul_assoc, hq, smul_smul, smul_smul, smul_smul, ← sub_smul,
      show d * a - b * c * 5 = 1 by linarith, one_smul]
  have r4 : tp (d • tp (rho σ⁻¹)) * (a • rho σ) - tp (b • (rho σ * pE)) * (c • (qE * rho σ)) =
      1 := by
    simp only [tp_smul, tp_mul, tp_pE, smul_mul_assoc, mul_smul_comm]
    rw [h1', ← mul_assoc, hq', smul_smul, smul_smul, smul_smul, ← sub_smul,
      show a * d - c * b * 5 = 1 by linarith, one_smul]
  rw [sE_mul_gE]
  refine ⟨fun x y => ?_, fun x y => ?_, fun x y => ?_, fun x y => ?_⟩
  · simpa only [stdS_tp, Module.End.mul_apply] using key r1 x y
  · simpa only [stdS_tp, Module.End.mul_apply] using key r2 x y
  · simpa only [stdS_tp, LinearMap.sub_apply, Module.End.mul_apply, map_sub,
      Module.End.one_apply] using key r3 x y
  · simpa only [stdS_tp, LinearMap.sub_apply, Module.End.mul_apply, map_sub,
      Module.End.one_apply] using key r4 x y

/-- An integer quadratic that vanishes at `τ`, `τ + 1`, `τ + 2` is zero. -/
theorem quad_zero {K : Type*} [CommRing K] [CharZero K] {τ : K} {x y z : ℤ}
    (h0 : (x : K) + y * (τ + (0 : ℤ)) + z * (τ + (0 : ℤ)) ^ 2 = 0)
    (h1 : (x : K) + y * (τ + (1 : ℤ)) + z * (τ + (1 : ℤ)) ^ 2 = 0)
    (h2 : (x : K) + y * (τ + (2 : ℤ)) + z * (τ + (2 : ℤ)) ^ 2 = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  push_cast at h0 h1 h2
  have hz : z = 0 := by
    have : ((2 * z : ℤ) : K) = 0 := by push_cast; linear_combination h2 - 2 * h1 + h0
    have := Int.cast_eq_zero.1 this; omega
  subst hz
  have hy : y = 0 := by
    have : ((y : ℤ) : K) = 0 := by push_cast at h0 h1; linear_combination h1 - h0
    exact Int.cast_eq_zero.1 this
  subst hy
  have hx : ((x : ℤ) : K) = 0 := by simpa using h0
  exact ⟨Int.cast_eq_zero.1 hx, rfl, rfl⟩

section Line

variable {K : Type*} [CommRing K]

/-- `S₅` acts by `Z ↦ ρ(σ) Z ρ(σ)ᵀ`. -/
theorem act_sE (σ : Equiv.Perm (Fin 5)) (Z : Module.End K (Fin 4 → K)) :
    act (bc (sE σ)) Z = bcE (rho σ) * Z * bcE (tp (rho σ)) := by
  have h1 := tp_rho_mul σ
  have h2 := mul_comm_of_smul_one (n := 1) one_ne_zero (by rw [h1, one_smul])
  rw [one_smul] at h2
  let u : (Module.End K (Fin 4 → K))ˣ :=
    ⟨bcE (tp (rho σ⁻¹)), bcE (tp (rho σ)), by rw [← bcE_mul, h2, bcE_one],
      by rw [← bcE_mul, h1, bcE_one]⟩
  have hu : Ring.inverse (bcE (tp (rho σ⁻¹)) : Module.End K _) = bcE (tp (rho σ)) :=
    Ring.inverse_unit u
  simp only [act, bc, sE, bcE_zero, add_zero, zero_mul, zero_add, hu]

/-- **`Γ₀(5)` acts on the line by fractional linear maps**, and `S₅` acts trivially:
`σ · γ` maps `τP` to `(aτ + b)/(5cτ + d) · P`. -/
theorem act_line (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ) (τ : K)
    (hu : IsUnit (5 * c * τ + d : K)) :
    act (bc (sE σ * gE a b c d)) (τ • (polEnd : Module.End K (Fin 4 → K))) =
      ((a * τ + b) * Ring.inverse (5 * c * τ + d : K)) • polEnd := by
  have h1 := tp_rho_mul σ
  have hP : rho σ * pE = pE * tp (rho σ⁻¹) := by
    conv_rhs => rw [← rho_isometry σ, mul_assoc, h1, mul_one]
  have h2 := mul_comm_of_smul_one (n := 1) one_ne_zero (by rw [h1, one_smul])
  rw [one_smul] at h2
  have hQ : qE * rho σ * pE = (5 : ℤ) • tp (rho σ⁻¹) := qE_rho_pE σ
  set u : K := 5 * c * τ + d with hudef
  have hN : (bc (sE σ * gE a b c d) : Blocks (Module.End K _)).C * (τ • polEnd) +
      (bc (sE σ * gE a b c d)).D = u • bcE (tp (rho σ⁻¹)) := by
    rw [sE_mul_gE]
    simp only [bc, bcE_smul, ← bcE_pE, smul_mul_assoc, mul_smul_comm, ← bcE_mul, hQ, smul_smul,
      ← add_smul]
    congr 1; rw [hudef]; push_cast; ring
  have hnum : (bc (sE σ * gE a b c d) : Blocks (Module.End K _)).A * (τ • polEnd) +
      (bc (sE σ * gE a b c d)).B = (a * τ + b : K) • (polEnd * bcE (tp (rho σ⁻¹))) := by
    rw [sE_mul_gE]
    simp only [bc, bcE_smul, ← bcE_pE, smul_mul_assoc, mul_smul_comm, ← bcE_mul, hP, smul_smul,
      ← add_smul]
    congr 1; ring
  obtain ⟨v, hv⟩ := hu
  let w : (Module.End K (Fin 4 → K))ˣ :=
    ⟨u • bcE (tp (rho σ⁻¹)), (↑v⁻¹ : K) • bcE (tp (rho σ)), by
      rw [smul_mul_smul_comm, ← bcE_mul, h2, bcE_one, ← hv, Units.mul_inv, one_smul], by
      rw [smul_mul_smul_comm, ← bcE_mul, h1, bcE_one, ← hv, Units.inv_mul, one_smul]⟩
  have hw : Ring.inverse (u • bcE (tp (rho σ⁻¹)) : Module.End K (Fin 4 → K)) =
      (↑v⁻¹ : K) • bcE (tp (rho σ)) := Ring.inverse_unit w
  rw [act, hN, hnum, hw, smul_mul_smul_comm, mul_assoc, ← bcE_mul, h2, bcE_one, mul_one, ← hv,
    Ring.inverse_unit]

variable [StarRing K] [PartialOrder K]

/-- **Bring's half-plane**: the points of the Siegel set fixed by `S₅`. -/
def halfPlane (ι : K) : Set (Module.End K (Fin 4 → K)) :=
  {Z | Z ∈ siegelSet stdS stdH ι ∧ ∀ σ, act (bc (sE σ)) Z = Z}

/-- Bring's half-plane is the line `τP` in the Siegel set. -/
theorem mem_halfPlane_iff (ι : K) (Z : Module.End K (Fin 4 → K)) :
    Z ∈ halfPlane ι ↔ ∃ τ : K, Z = τ • polEnd ∧ τ • polEnd ∈ siegelSet stdS stdH ι := by
  constructor
  · rintro ⟨hZ, hS⟩
    obtain ⟨σ, hσ, -⟩ := gA_eq
    have hA := hS σ
    have hB := hS (Equiv.swap 0 4)
    rw [act_sE] at hA hB
    have eA : (bcE (rho σ) : Module.End K _) = op4 gA ∧
        (bcE (tp (rho σ)) : Module.End K _) = op4 (ttr gA) := by
      rw [← hσ, tp, bcE_op4, bcE_op4, ent4_op4]; exact ⟨rfl, rfl⟩
    have hrB : rho (Equiv.swap 0 4) = (-1 : ℤ) • op4 gB := by
      rw [gB_eq, neg_smul, one_smul, neg_neg]
    have eB : (bcE (rho (Equiv.swap 0 4)) : Module.End K _) = (-1 : K) • op4 gB ∧
        (bcE (tp (rho (Equiv.swap 0 4))) : Module.End K _) = (-1 : K) • op4 (ttr gB) := by
      rw [hrB, tp_smul, tp, bcE_smul, bcE_smul, bcE_op4, bcE_op4, ent4_op4]
      push_cast; exact ⟨rfl, rfl⟩
    rw [eA.1, eA.2] at hA
    rw [eB.1, eB.2] at hB
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul, neg_mul_neg, one_mul, one_smul] at hB
    obtain ⟨τ, rfl⟩ := (fixed_iff Z).1 ⟨hA, hB⟩
    exact ⟨τ, rfl, hZ⟩
  · rintro ⟨τ, rfl, hτ⟩
    refine ⟨hτ, fun σ => ?_⟩
    rw [act_sE, ← bcE_pE, mul_smul_comm, smul_mul_assoc, ← bcE_mul, ← bcE_mul, rho_isometry]

theorem add_int_mem {ι τ : K} (h : τ • polEnd ∈ siegelSet stdS stdH ι) (n : ℤ) :
    (τ + n) • polEnd ∈ siegelSet stdS stdH ι := by
  rw [smul_polEnd_mem_siegelSet_iff] at h ⊢
  intro v hv
  have : star (τ + n) - (τ + n) = star τ - τ := by rw [star_add, star_intCast]; ring
  rw [this]; exact h v hv

variable [IsArtinianRing K]

/-- The minor identity: if `M` sends `τP` to a multiple of `P`, then the four integer tables
satisfy one quadratic relation in `τ` for each pair of entries. -/
theorem minor_of_act {ι τ τ' : K} {M : Blocks E} (hM : IsSymplecticFor stdS M)
    (hτ : τ • (polEnd : Module.End K (Fin 4 → K)) ∈ siegelSet stdS stdH ι)
    (h : act (bc M) (τ • polEnd) = τ' • (polEnd : Module.End K (Fin 4 → K)))
    (i j k l : Fin 4) :
    ((ent4 (M.B * qE) i j * ent4 (pE * M.D * qE) k l -
        ent4 (M.B * qE) k l * ent4 (pE * M.D * qE) i j : ℤ) : K) +
      ((5 * (ent4 M.A i j * ent4 (pE * M.D * qE) k l + ent4 (M.B * qE) i j * ent4 (pE * M.C) k l -
        (ent4 M.A k l * ent4 (pE * M.D * qE) i j +
          ent4 (M.B * qE) k l * ent4 (pE * M.C) i j)) : ℤ) : K) * τ +
      ((25 * (ent4 M.A i j * ent4 (pE * M.C) k l - ent4 M.A k l * ent4 (pE * M.C) i j) : ℤ) : K) *
        τ ^ 2 = 0 := by
  obtain ⟨hu, -⟩ := act_mem (bc_symplectic stdS_bcE hM) (bc_symplectic stdH_bcE hM) hτ
  have hnum : (bc M).A * (τ • (polEnd : Module.End K (Fin 4 → K))) + (bc M).B =
      τ' • (polEnd : Module.End K (Fin 4 → K)) *
        ((bc M).C * (τ • (polEnd : Module.End K (Fin 4 → K))) + (bc M).D) := by
    rw [← h, act, mul_assoc, Ring.inverse_mul_cancel _ hu, mul_one]
  have h2 : (5 * τ) • (bcE M.A : Module.End K (Fin 4 → K)) + bcE (M.B * qE) =
      τ' • ((5 * τ) • (bcE (pE * M.C) : Module.End K (Fin 4 → K)) + bcE (pE * M.D * qE)) := by
    have := congrArg (· * (bcE qE : Module.End K _)) hnum
    simp only [bc, ← bcE_pE, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, ← bcE_mul] at this
    rw [mul_assoc M.A, pE_mul_qE, mul_assoc pE, mul_assoc M.C, pE_mul_qE] at this
    simp only [mul_smul_comm, mul_one, bcE_smul, smul_smul] at this
    rw [show (5 : K) * τ = τ * ((5 : ℤ) : K) by push_cast; ring, this, smul_add, smul_smul]
    congr 2; ring
  have e0 : ∀ (X : E) (p q : Fin 4),
      ent4 (bcE X : Module.End K (Fin 4 → K)) p q = ((ent4 X p q : ℤ) : K) := fun X p q => by
    rw [bcE, ent4, op4_basis]
  have ent : ∀ p q : Fin 4,
      5 * τ * ((ent4 M.A p q : ℤ) : K) + ((ent4 (M.B * qE) p q : ℤ) : K) =
        τ' * (5 * τ * ((ent4 (pE * M.C) p q : ℤ) : K) + ((ent4 (pE * M.D * qE) p q : ℤ) : K)) :=
    fun p q => by
      rw [← e0, ← e0, ← e0, ← e0]
      exact congrArg (fun X : Module.End K (Fin 4 → K) => ent4 X p q) h2
  have e1 := ent i j
  have e2 := ent k l
  push_cast
  linear_combination
    (5 * τ * ((ent4 (pE * M.C) k l : ℤ) : K) + ((ent4 (pE * M.D * qE) k l : ℤ) : K)) * e1 -
    (5 * τ * ((ent4 (pE * M.C) i j : ℤ) : K) + ((ent4 (pE * M.D * qE) i j : ℤ) : K)) * e2

/-- **One non-quadratic point suffices.** If `τ₀` satisfies no quadratic equation over `ℤ`, an
integral symplectic matrix that maps `τ₀P` into Bring's half-plane lies in `S₅ · Γ₀(5)`, so it
stabilizes the whole half-plane. -/
theorem mem_of_act_point {ι τ₀ : K} (hτ : τ₀ • polEnd ∈ siegelSet stdS stdH ι)
    (hq : ∀ x y z : ℤ, (x : K) + y * τ₀ + z * τ₀ ^ 2 = 0 → x = 0 ∧ y = 0 ∧ z = 0)
    {M : Blocks E} (hM : IsSymplecticFor stdS M)
    (h : act (bc M) (τ₀ • polEnd) ∈ halfPlane ι) :
    ∃ (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ), a * d - 5 * b * c = 1 ∧ M = sE σ * gE a b c d := by
  obtain ⟨τ', h', -⟩ := (mem_halfPlane_iff ι _).1 h
  have key := fun i j k l => hq _ _ _ (minor_of_act hM hτ h' i j k l)
  obtain ⟨U, α, β, γ, δ, hA, hB, hC, hD, hU⟩ := common_factor (symp_rel hM).2.2.1
    (fun i j k l => by have := (key i j k l).2.2; omega)
    (fun i j k l => by have := (key i j k l).1; omega)
    (fun i j k l => by have := (key i j k l).2.1; omega)
  exact blocks_eq hA hB hC hD hU

/-- **Riera–Rodríguez, Theorem 1.** The stabilizer of Bring's half-plane in `Sp(8, ℤ)` is the
product of `S₅` and `Γ₀(5)`. The fixed half-plane itself is `mem_halfPlane_iff`, and the action of
the two groups on it is `act_line`.

Cited result: pjm-v154-n1-p09-s#theorem:1 (part; missing: that the period `τ₀` of Bring's curve
satisfies no quadratic equation over the integers, which `mem_of_act_point` needs to give the
last sentence of the theorem) -/
theorem stabilizer_iff [CharZero K] {ι : K} (hne : (halfPlane ι).Nonempty) (M : Blocks E) :
    (IsSymplecticFor stdS M ∧ ∀ Z ∈ halfPlane ι, act (bc M) Z ∈ halfPlane ι) ↔
      ∃ (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ), a * d - 5 * b * c = 1 ∧
        M = sE σ * gE a b c d := by
  constructor
  · rintro ⟨hM, h⟩
    obtain ⟨Z, hZ⟩ := hne
    obtain ⟨τ, rfl, hτ⟩ := (mem_halfPlane_iff ι Z).1 hZ
    have hn : ∀ n : ℤ, ∃ τ' : K, act (bc M) ((τ + n) • polEnd) = τ' • polEnd := fun n => by
      obtain ⟨τ', h', -⟩ := (mem_halfPlane_iff ι _).1
        (h _ ((mem_halfPlane_iff ι _).2 ⟨τ + n, rfl, add_int_mem hτ n⟩))
      exact ⟨τ', h'⟩
    choose f hf using hn
    have key := fun i j k l => quad_zero
      (minor_of_act hM (add_int_mem hτ 0) (hf 0) i j k l)
      (minor_of_act hM (add_int_mem hτ 1) (hf 1) i j k l)
      (minor_of_act hM (add_int_mem hτ 2) (hf 2) i j k l)
    obtain ⟨U, α, β, γ, δ, hA, hB, hC, hD, hU⟩ := common_factor (symp_rel hM).2.2.1
      (fun i j k l => by have := (key i j k l).2.2; omega)
      (fun i j k l => by have := (key i j k l).1; omega)
      (fun i j k l => by have := (key i j k l).2.1; omega)
    exact blocks_eq hA hB hC hD hU
  · rintro ⟨σ, a, b, c, d, hdet, rfl⟩
    have hM := sE_mul_gE_symplectic σ hdet
    refine ⟨hM, fun Z hZ => ?_⟩
    obtain ⟨τ, rfl, hτ⟩ := (mem_halfPlane_iff ι Z).1 hZ
    obtain ⟨hu, hmem⟩ := act_mem (bc_symplectic stdS_bcE hM) (bc_symplectic stdH_bcE hM) hτ
    have hN : (bc (sE σ * gE a b c d) : Blocks (Module.End K _)).C * (τ • polEnd) +
        (bc (sE σ * gE a b c d)).D = (5 * c * τ + d : K) • bcE (tp (rho σ⁻¹)) := by
      rw [sE_mul_gE]
      simp only [bc, bcE_smul, ← bcE_pE, smul_mul_assoc, mul_smul_comm, ← bcE_mul, qE_rho_pE,
        smul_smul, ← add_smul]
      congr 1; push_cast; ring
    rw [hN] at hu
    have hu' : IsUnit (5 * c * τ + d : K) := by
      obtain ⟨w, hw⟩ := hu
      have h1 : (5 * c * τ + d : K) • (bcE (tp (rho σ⁻¹)) * (↑w⁻¹ : Module.End K _)) = 1 := by
        rw [← smul_mul_assoc, ← hw, Units.mul_inv]
      have h2 := congrArg (fun X : Module.End K _ => ent4 X 0 0) h1
      have h3 : ent4 (1 : Module.End K (Fin 4 → K)) 0 0 = 1 := by simp [ent4]
      exact IsUnit.of_mul_eq_one (a := _)
        (ent4 (bcE (tp (rho σ⁻¹)) * (↑w⁻¹ : Module.End K _)) 0 0)
        (by simpa only [ent4, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul] using h2.trans h3)
    refine (mem_halfPlane_iff ι _).2 ⟨_, act_line σ a b c d τ hu', ?_⟩
    rw [← act_line σ a b c d τ hu']; exact hmem

end Line

end BringLineStabilizer
