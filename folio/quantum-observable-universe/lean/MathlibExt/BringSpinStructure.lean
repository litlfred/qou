import MathlibExt.BringSiegelFixedLine
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

set_option autoImplicit false

/-!
# Torsion of the vector of Riemann constants, and the invariant spin structure of Bring's curve

Braden and Northover find the vector of Riemann constants `K_Q` of Bring's curve from its
symmetries. An automorphism `σ` of order `N` that fixes the base point `Q` and no holomorphic
differential forces `2 K_Q (L − 1)` into the period lattice, so `2 K_Q` is an `N`-torsion point.
Then the order-5 automorphism of Bring's curve leaves 25 candidates. This file proves the algebra
of that argument, for the action of `S₅` on `H₁(Bring, ℤ)` given by Riera and Rodríguez (tables
`tA`, `tB`, `tC` of `BringSymmetricLocus`).

* `sum_pow_apply_eq_zero`, `torsion_of_fixed`: let `σ` be an endomorphism of a module with
  `σ ^ N = 1` and no fixed vector but `0`. If `σ` keeps a subgroup `Λ`, and `x` is fixed modulo
  `Λ`, then `N x ∈ Λ`. Any ring, any module.
* `two_mul_torsion`, `integral_torsion`: their Lemma 1 (`K_Q` is a `2N`-torsion point) and
  Corollary 1 (the integral from `Q` to `ψ(Q)` is a `2N(g − 1)`-torsion point). That `2 K_Q` is
  fixed modulo the lattice, and how it moves with the base point, are hypotheses here.
* `mem_range_sub_one_iff`: over any commutative ring, `w = α v − v` has a solution exactly when the
  sums of the even and of the odd coordinates of `w` are divisible by `5`.
* `fixed_sub_mem_iff`, `exists_fixed`: the points of `ℚ⁸ / ℤ⁸` that `α` fixes are the pairs of
  residues modulo `5`, so there are 25 of them.
* `invariant_refinement_unique`: a spin structure on a surface is a quadratic refinement of the
  intersection form modulo `2` (Johnson 1980). If `σ − 1` is onto, at most one refinement is
  `σ`-invariant.
* `existsUnique_invariant_refinement`: **the intersection form of Bring's curve modulo `2` has
  exactly one refinement invariant under `α`, and it is invariant under `β` too** (their Theorem 4).
* `spin_eq_zero_on_half`: it is even, because it vanishes on a Lagrangian half.

That the tables describe the homology of the curve is Riera and Rodríguez's computation; it is not
proved here, and the correspondence between spin structures and refinements is Johnson's theorem.
No `Matrix` is used.

## References

* H. W. Braden, T. P. Northover, *Bring's curve: its period matrix and the vector of Riemann
  constants*, SIGMA 8 (2012), 065: Lemma 1, Corollary 1, Theorem 4.
* R. Riera, R. E. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154 (1992).
* D. Johnson, *Spin structures and quadratic forms on surfaces*, J. London Math. Soc. 22 (1980).
-/

namespace BringSpinStructure

open Finset BringSymmetricLocus BringSiegelFixedLine

/-! ## A fixed point is a torsion point -/

section torsion

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]

/-- **The orbit sum vanishes** for an operator of finite order without fixed vectors. -/
theorem sum_pow_apply_eq_zero {σ : Module.End R M} {N : ℕ} (hN : σ ^ N = 1)
    (hfix : ∀ v, σ v = v → v = 0) (x : M) : ∑ k ∈ range N, (σ ^ k) x = 0 := by
  refine hfix _ ?_
  have h1 := sum_range_succ (fun k => (σ ^ k) x) N
  have h2 := sum_range_succ' (fun k => (σ ^ k) x) N
  rw [h1] at h2
  simp only [hN, pow_zero] at h2
  rw [map_sum, add_right_cancel h2]
  exact sum_congr rfl fun k _ => by rw [pow_succ']; rfl

/-- **A point fixed modulo a lattice is a torsion point of order dividing the order of `σ`**
(Braden–Northover, Lemma 1). -/
theorem torsion_of_fixed {σ : Module.End R M} {N : ℕ} (hN : σ ^ N = 1)
    (hfix : ∀ v, σ v = v → v = 0) {Λ : AddSubgroup M} (hΛ : ∀ v ∈ Λ, σ v ∈ Λ) {x : M}
    (hx : σ x - x ∈ Λ) : N • x ∈ Λ := by
  have key : ∀ k : ℕ, (σ ^ k) x - x ∈ Λ := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have := Λ.add_mem (hΛ _ ih) hx
      rwa [map_sub, sub_add_sub_cancel, ← Module.End.mul_apply, ← pow_succ'] at this
  have h := Λ.neg_mem (Λ.sum_mem fun k (_ : k ∈ range N) => key k)
  rwa [sum_sub_distrib, sum_pow_apply_eq_zero hN hfix, zero_sub, neg_neg, sum_const,
    card_range] at h

/-- **Lemma 1 in its own words**: if twice `K` is fixed modulo the lattice, then `K` is a torsion
point of order dividing `2N`. -/
theorem two_mul_torsion {σ : Module.End R M} {N : ℕ} (hN : σ ^ N = 1)
    (hfix : ∀ v, σ v = v → v = 0) {Λ : AddSubgroup M} (hΛ : ∀ v ∈ Λ, σ v ∈ Λ) {K : M}
    (hK : σ (2 • K) - 2 • K ∈ Λ) : (2 * N) • K ∈ Λ := by
  rw [mul_comm, mul_nsmul']
  exact torsion_of_fixed hN hfix hΛ hK

/-- **Corollary 1 in its own words**: the vectors `K` and `K'` at two base points differ by
`2 K' − 2 K = (2 (g − 1)) z` modulo the lattice, where `z` is the integral from one point to the
other. If both are `2N`-torsion points, then `z` is a `2 N (g − 1)`-torsion point. -/
theorem integral_torsion {N g : ℕ} {Λ : AddSubgroup M} {K K' z : M}
    (hK : (2 * N) • K ∈ Λ) (hK' : (2 * N) • K' ∈ Λ)
    (hz : (2 • K' - 2 • K) - (2 * (g - 1)) • z ∈ Λ) : (2 * N * (g - 1)) • z ∈ Λ := by
  have h := Λ.sub_mem (Λ.sub_mem hK' hK) (Λ.nsmul_mem hz N)
  have e : (2 * N) • K' - (2 * N) • K - N • (2 • K' - 2 • K - (2 * (g - 1)) • z) =
      (2 * N * (g - 1)) • z := by
    simp only [nsmul_sub, smul_smul]
    rw [mul_comm N 2, show N * (2 * (g - 1)) = 2 * N * (g - 1) by ring]
    abel
  rwa [e] at h

end torsion

/-! ## The order-5 automorphism: 25 candidates -/

section five

variable {R : Type*} [CommRing R]

/-- The sum of the even coordinates. -/
def evenSum (w : Fin 8 → R) : R := w 0 + w 2 + w 4 + w 6

/-- The sum of the odd coordinates. -/
def oddSum (w : Fin 8 → R) : R := w 1 + w 3 + w 5 + w 7

/-- `α` in coordinates. -/
theorem op_tA (v : Fin 8 → R) : op tA v =
    ![-v 6, -v 7, v 0 - v 6, v 1 - v 7, v 2 - v 6, v 3 - v 7, v 4 - v 6, v 5 - v 7] := by
  funext i
  rw [op_apply]
  fin_cases i <;> simp [tA, Fin.sum_univ_eight, sub_eq_add_neg]

/-- `α` has order `5`. -/
theorem op_tA_pow_five : (op tA : Module.End R (Fin 8 → R)) ^ 5 = 1 := by
  have h : tmul tA (tmul tA (tmul tA (tmul tA tA))) = tM 3 := by decide +kernel
  rw [← op_tM3, ← h, op_mul, op_mul, op_mul, op_mul]
  simp only [pow_succ, pow_zero, one_mul, mul_assoc]

/-- **The image of `α − 1`**: the sums of the even and of the odd coordinates are multiples of
`5`. -/
theorem mem_range_sub_one_iff (w : Fin 8 → R) :
    (∃ v, op tA v - v = w) ↔ (∃ c, evenSum w = 5 * c) ∧ ∃ d, oddSum w = 5 * d := by
  constructor
  · rintro ⟨v, rfl⟩
    refine ⟨⟨-v 6, ?_⟩, ⟨-v 7, ?_⟩⟩ <;> rw [op_tA] <;>
      simp [evenSum, oddSum] <;> ring
  · rintro ⟨⟨c, hc⟩, d, hd⟩
    unfold evenSum at hc; unfold oddSum at hd
    refine ⟨![c - w 0, d - w 1, 2 * c - w 0 - w 2, 2 * d - w 1 - w 3, w 6 - 2 * c, w 7 - 2 * d,
      -c, -d], ?_⟩
    rw [op_tA]
    funext i
    fin_cases i <;> simp <;>
      first | ring1 | linear_combination -hc | linear_combination -hd

/-- A vector of rational numbers is integral. -/
def IsInt (x : Fin 8 → ℚ) : Prop := ∃ n : Fin 8 → ℤ, x = fun i => (n i : ℚ)

/-- The action on integral vectors. -/
theorem op_cast (M : Fin 8 → Fin 8 → ℤ) (n : Fin 8 → ℤ) :
    op M (fun i => (n i : ℚ)) = fun i => ((op M n i : ℤ) : ℚ) := by
  funext i; simp [op_apply]

/-- `α` fixes no nonzero vector where `5` is regular. -/
theorem op_tA_fixed {v : Fin 8 → R} (h5 : IsLeftRegular (5 : R)) (h : op tA v = v) : v = 0 := by
  rw [op_tA] at h
  have e := fun i => congrFun h i
  have e0 := e 0; have e1 := e 1; have e2 := e 2; have e3 := e 3
  have e4 := e 4; have e5 := e 5; have e6 := e 6; have e7 := e 7
  simp at e0 e1 e2 e3 e4 e5 e6 e7
  have h6 : v 6 = 0 := h5 (by linear_combination -(e0 + e2 + e4 + e6))
  have h7 : v 7 = 0 := h5 (by linear_combination -(e1 + e3 + e5 + e7))
  rw [h6] at e0 e2 e4 e6
  rw [h7] at e1 e3 e5 e7
  funext i
  fin_cases i <;> simp <;> first | assumption | skip
  · linear_combination -e0
  · linear_combination -e1
  · linear_combination -e2 - e0
  · linear_combination -e3 - e1
  · linear_combination -e4 - e2 - e0
  · linear_combination -e5 - e3 - e1

/-- **The points of `ℚ⁸ / ℤ⁸` that `α` fixes are told apart by two residues modulo `5`**: the
coordinate sums of the integral vector `α x − x`. -/
theorem fixed_sub_mem_iff {x y : Fin 8 → ℚ} {m n : Fin 8 → ℤ}
    (hx : op tA x - x = fun i => (m i : ℚ)) (hy : op tA y - y = fun i => (n i : ℚ)) :
    IsInt (x - y) ↔
      ((evenSum m : ℤ) : ZMod 5) = evenSum n ∧ ((oddSum m : ℤ) : ZMod 5) = oddSum n := by
  have hd : op tA (x - y) - (x - y) = fun i => ((m i - n i : ℤ) : ℚ) := by
    rw [map_sub, sub_sub_sub_comm, hx, hy]; funext i; simp
  have hdvd : ∀ a b : ℤ, ((a : ZMod 5) = b) ↔ ∃ c, a - b = 5 * c := fun a b => by
    rw [← sub_eq_zero, ← Int.cast_sub, ZMod.intCast_zmod_eq_zero_iff_dvd]; rfl
  rw [hdvd, hdvd]
  have he : evenSum m - evenSum n = evenSum fun i => m i - n i := by unfold evenSum; ring
  have ho : oddSum m - oddSum n = oddSum fun i => m i - n i := by unfold oddSum; ring
  rw [he, ho, ← mem_range_sub_one_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨k, funext fun i => ?_⟩
    rw [hk, op_cast] at hd
    have := congrFun hd i
    simp only [Pi.sub_apply] at this ⊢
    exact_mod_cast this
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    rw [← sub_eq_zero]
    refine op_tA_fixed (R := ℚ) (isRegular_iff_ne_zero.mpr (by norm_num)).left ?_
    rw [← sub_eq_zero, map_sub, sub_sub_sub_comm, hd, op_cast]
    funext i
    have := congrFun hk i
    simp only [Pi.sub_apply, Pi.zero_apply] at this ⊢
    rw [← this]; push_cast; ring

/-- **Every pair of residues occurs**, so `α` fixes 25 points of `ℚ⁸ / ℤ⁸`. -/
theorem exists_fixed (r : ZMod 5 × ZMod 5) : ∃ (x : Fin 8 → ℚ) (m : Fin 8 → ℤ),
    op tA x - x = (fun i => (m i : ℚ)) ∧ ((evenSum m : ℤ) : ZMod 5) = r.1 ∧
      ((oddSum m : ℤ) : ZMod 5) = r.2 := by
  let m : Fin 8 → ℤ := ![r.1.val, r.2.val, 0, 0, 0, 0, 0, 0]
  obtain ⟨x, hx⟩ := (mem_range_sub_one_iff (R := ℚ) fun i => (m i : ℚ)).2
    ⟨⟨evenSum (fun i => (m i : ℚ)) / 5, by ring⟩, ⟨oddSum (fun i => (m i : ℚ)) / 5, by ring⟩⟩
  exact ⟨x, m, hx, by simp [evenSum, m], by simp [oddSum, m]⟩

end five

/-! ## The invariant spin structure -/

/-- A **quadratic refinement** of a form `b`: `q (x + y) = q x + q y + b x y`. -/
def Refines {V A : Type*} [Add V] [Add A] (b : V → V → A) (q : V → A) : Prop :=
  ∀ x y, q (x + y) = q x + q y + b x y

/-- **At most one refinement is invariant** under `σ` when `σ − 1` is onto. -/
theorem invariant_refinement_unique {V A : Type*} [AddCommGroup V] [AddCommGroup A]
    {b : V → V → A} {σ : V →+ V} (hσ : ∀ w, ∃ v, σ v - v = w) {q q' : V → A}
    (hq : Refines b q) (hq' : Refines b q') (h : ∀ v, q (σ v) = q v) (h' : ∀ v, q' (σ v) = q' v) :
    q = q' := by
  funext w
  obtain ⟨v, rfl⟩ := hσ w
  have e := hq (σ v - v) v
  have e' := hq' (σ v - v) v
  rw [sub_add_cancel, h] at e
  rw [sub_add_cancel, h'] at e'
  have k : q (σ v - v) + b (σ v - v) v = 0 := by
    have : q v + 0 = q v + (q (σ v - v) + b (σ v - v) v) := by
      rw [add_zero]; nth_rw 1 [e]; abel
    exact (add_left_cancel this).symm
  have k' : q' (σ v - v) + b (σ v - v) v = 0 := by
    have : q' v + 0 = q' v + (q' (σ v - v) + b (σ v - v) v) := by
      rw [add_zero]; nth_rw 1 [e']; abel
    exact (add_left_cancel this).symm
  rw [eq_neg_of_add_eq_zero_left k, eq_neg_of_add_eq_zero_left k']

/-- The homology of Bring's curve modulo `2`, in the Riera–Rodríguez basis. -/
abbrev V := Fin 8 → ZMod 2

/-- **The refinement**: the entries of the intersection form above the diagonal, and the odd
coordinates. -/
def spin (v : V) : ZMod 2 :=
  (∑ i, ∑ j, if i < j then (tC i j : ZMod 2) * v i * v j else 0) + oddSum v

/-- `spin` refines the intersection form modulo `2`. -/
theorem spin_refines : Refines (fun x y : V => omega x y) spin := by
  intro x y
  -- the two halves of the skew form agree modulo `2`
  have e : ∀ i j : Fin 8, ((if i < j then (tC i j : ZMod 2) * (x + y) i * (x + y) j else 0) =
      (if i < j then (tC i j : ZMod 2) * x i * x j else 0) +
        (if i < j then (tC i j : ZMod 2) * y i * y j else 0) +
        ((if i < j then (tC i j : ZMod 2) * x i * y j else 0) +
          if i < j then (tC i j : ZMod 2) * x j * y i else 0)) := fun i j => by
    split_ifs
    · simp only [Pi.add_apply]; ring
    · simp
  have hs : ∀ i j : Fin 8, (tC i j : ZMod 2) = (if i < j then (tC i j : ZMod 2) else 0) +
      if j < i then (tC j i : ZMod 2) else 0 := by decide +kernel
  have ho : omega x y = ∑ i, ∑ j, ((if i < j then (tC i j : ZMod 2) * x i * y j else 0) +
      if i < j then (tC i j : ZMod 2) * x j * y i else 0) := by
    simp only [sum_add_distrib]
    rw [sum_comm (f := fun i j => if i < j then (tC i j : ZMod 2) * x j * y i else 0),
      ← sum_add_distrib, omega_apply]
    refine sum_congr rfl fun i _ => ?_
    rw [← sum_add_distrib]
    refine sum_congr rfl fun j _ => ?_
    rw [hs i j]
    split_ifs <;> first | ring1 | (exfalso; omega)
  show spin (x + y) = spin x + spin y + omega x y
  rw [ho]
  simp only [spin, e]
  simp only [oddSum, Pi.add_apply, sum_add_distrib]
  ring

/-- Two refinements of one form that agree on the coordinate vectors are equal. -/
theorem refines_ext {b : V → V → ZMod 2} {q q' : V → ZMod 2} (hq : Refines b q)
    (hq' : Refines b q') (h : ∀ i, q (Pi.single i 1) = q' (Pi.single i 1)) (v : V) :
    q v = q' v := by
  -- the difference is additive
  have ha : ∀ x y, (q (x + y) - q' (x + y)) = (q x - q' x) + (q y - q' y) := fun x y => by
    rw [hq, hq']; ring
  let f : V →+ ZMod 2 := AddMonoidHom.mk' (fun x => q x - q' x) ha
  have hf : f = 0 := by
    refine AddMonoidHom.functions_ext _ _ _ fun i c => ?_
    have hc : c = 0 ∨ c = 1 := by revert c; decide
    rcases hc with rfl | rfl
    · rw [Pi.single_zero, map_zero, map_zero]
    · show q _ - q' _ = 0
      rw [h i, sub_self]
  exact sub_eq_zero.1 (DFunLike.congr_fun hf v)

/-- An operator that keeps the form modulo `2`, entry by entry, carries refinements to
refinements. -/
theorem Refines.comp_op {M : Fin 8 → Fin 8 → ℤ} {q : V → ZMod 2}
    (hM : ∀ i j, ((∑ k, ∑ l, tC k l * M k i * M l j : ℤ) : ZMod 2) = (tC i j : ℤ))
    (hq : Refines (fun x y : V => omega x y) q) :
    Refines (fun x y : V => omega x y) fun v => q (op M v) := by
  intro x y
  have h : ∀ i j, (omega (op M (Pi.single i 1 : V)) (op M (Pi.single j 1)) : ZMod 2) =
      omega (Pi.single i 1 : V) (Pi.single j 1) := fun i j => by
    have e : ∀ (N : Fin 8 → Fin 8 → ℤ) (i k : Fin 8),
        op N (Pi.single i 1 : V) k = (N k i : ZMod 2) := fun N i k => by
      rw [op_apply]; simp [Pi.single_apply]
    have r : (omega (Pi.single i 1 : V) (Pi.single j 1) : ZMod 2) = (tC i j : ZMod 2) := by
      rw [omega_apply]; simp [Pi.single_apply]
    rw [r, ← hM i j, omega_apply]
    push_cast
    exact sum_congr rfl fun k _ => sum_congr rfl fun l _ => by rw [e, e]
  have hb : (omega : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2).compl₁₂ (op M) (op M) = omega :=
    (Pi.basisFun _ _).ext fun i => (Pi.basisFun _ _).ext fun j => by
      simpa only [Pi.basisFun_apply, LinearMap.compl₁₂_apply] using h i j
  have hxy : (omega (op M x) (op M y) : ZMod 2) = omega x y := by
    rw [← LinearMap.compl₁₂_apply, hb]
  show q (op M (x + y)) = q (op M x) + q (op M y) + omega x y
  rw [map_add, ← hxy]
  exact hq _ _

/-- `spin` is invariant under both generators of `S₅`. -/
theorem spin_invariant (v : V) : spin (op tA v) = spin v ∧ spin (op tB v) = spin v :=
  ⟨refines_ext (spin_refines.comp_op (by decide +kernel)) spin_refines (by decide +kernel) v,
    refines_ext (spin_refines.comp_op (by decide +kernel)) spin_refines (by decide +kernel) v⟩

/-- `α − 1` is onto modulo `2`, because `5` is odd. -/
theorem op_tA_sub_surjective (w : V) : ∃ v : V, op tA v - v = w :=
  (mem_range_sub_one_iff w).2 ⟨⟨evenSum w, by rw [show (5 : ZMod 2) = 1 from rfl, one_mul]⟩,
    ⟨oddSum w, by rw [show (5 : ZMod 2) = 1 from rfl, one_mul]⟩⟩

/-- **Bring's curve has exactly one invariant spin structure** (Braden–Northover, Theorem 4), for
the Riera–Rodríguez action: one quadratic refinement of the intersection form modulo `2` is
invariant under the order-5 automorphism `α`, and it is invariant under `β` as well. -/
theorem existsUnique_invariant_refinement :
    (∃! q : V → ZMod 2, Refines (fun x y : V => omega x y) q ∧ ∀ v, q (op tA v) = q v) ∧
      ∃! q : V → ZMod 2, Refines (fun x y : V => omega x y) q ∧
        ∀ v, q (op tA v) = q v ∧ q (op tB v) = q v := by
  have key : ∀ q : V → ZMod 2, Refines (fun x y : V => omega x y) q →
      (∀ v, q (op tA v) = q v) → q = spin := fun q hq h =>
    invariant_refinement_unique (σ := (op tA : Module.End (ZMod 2) V).toAddMonoidHom)
      op_tA_sub_surjective hq spin_refines h fun v => (spin_invariant v).1
  exact ⟨⟨spin, ⟨spin_refines, fun v => (spin_invariant v).1⟩, fun q hq => key q hq.1 hq.2⟩,
    ⟨spin, ⟨spin_refines, spin_invariant⟩, fun q hq => key q hq.1 fun v => (hq.2 v).1⟩⟩

/-- **The invariant spin structure is even**: it vanishes on the Lagrangian half spanned by the
first four vectors of the symplectic basis `symp`. -/
theorem spin_eq_zero_on_half (c : Fin 4 → ZMod 2) :
    spin (fun i => ∑ k : Fin 4, c k * (symp i (Fin.castAdd 4 k) : ZMod 2)) = 0 := by
  revert c; decide +kernel

end BringSpinStructure
