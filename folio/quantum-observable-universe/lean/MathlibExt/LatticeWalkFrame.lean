import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Data.Finsupp.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Pi
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Symmetric walks on `ℤ^d` and their quadratic form

The algebra of a finitely supported symmetric weight `w` on `ℤ^d` whose support generates `ℤ^d`,
with values in an ordered commutative ring `R`:

* the quadratic form `∑ w(y) (y · θ)²` is positive definite (`Walk.quad_pos`);
* coordinates in which it is a sum of squares, with the dual coordinates on positions
  (`Walk.Frame`);
* the maximum principle and the uniqueness of solutions of the Green equation
  `∑ w(y) (f(x) - f(x + y)) = g(x)` among functions that are small away from finite sets
  (`Walk.harmonic_le_zero`, `Walk.green_unique`);
* the nearest-neighbour walks on `ℤ^d` and on the face-centred cubic lattice, with explicit frames
  (`cubicWalk`, `fccFrame`).
-/

set_option autoImplicit false

namespace LatticeWalk.Decay

variable {R ι : Type*} [Fintype ι]

section Pairing

variable [CommRing R]

/-- The pairing of a lattice vector with an angle. -/
def dot (y : ι → ℤ) (θ : ι → R) : R := ∑ i, y i * θ i

/-- The sum of squares. -/
def sq (θ : ι → R) : R := ∑ i, θ i ^ 2

/-- The standard pairing. -/
def pair (x θ : ι → R) : R := ∑ i, x i * θ i

omit [Fintype ι] in
/-- A lattice vector as a vector over the ring. -/
def castVec (x : ι → ℤ) : ι → R := fun i => x i

theorem dot_eq_pair (x : ι → ℤ) (θ : ι → R) : dot x θ = pair (castVec x) θ := rfl

theorem dot_neg (y : ι → ℤ) (θ : ι → R) : dot (-y) θ = -dot y θ := by simp [dot]

theorem dot_add (x y : ι → ℤ) (θ : ι → R) : dot (x + y) θ = dot x θ + dot y θ := by
  simp [dot, add_mul, Finset.sum_add_distrib]

theorem dot_smul (y : ι → ℤ) (c : R) (θ : ι → R) : dot y (c • θ) = c * dot y θ := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem dot_single [DecidableEq ι] (i : ι) (θ : ι → R) :
    dot (Pi.single i 1 : ι → ℤ) θ = θ i := by
  simp [dot, Pi.single_apply]

theorem pair_smul_left (c : R) (x θ : ι → R) : pair (c • x) θ = c * pair x θ := by
  simp [pair, Finset.mul_sum, mul_assoc]

theorem pair_smul_right (c : R) (x θ : ι → R) : pair x (c • θ) = c * pair x θ := by
  simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem pair_self (x : ι → R) : pair x x = sq x := by simp [pair, sq, pow_two]

theorem sq_smul (c : R) (x : ι → R) : sq (c • x) = c ^ 2 * sq x := by
  simp [sq, mul_pow, Finset.mul_sum]

theorem sq_nonneg' [LinearOrder R] [IsStrictOrderedRing R] (θ : ι → R) : 0 ≤ sq θ :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

/-- The pairing as a linear functional. -/
def pairL (x : ι → R) : (ι → R) →ₗ[R] R where
  toFun := pair x
  map_add' u v := by simp [pair, mul_add, Finset.sum_add_distrib]
  map_smul' c u := pair_smul_right c x u

theorem pair_basis [DecidableEq ι] (x : ι → R) (f : (ι → R) →ₗ[R] (ι → R)) (v : ι → R) :
    pair (fun j => pair x (f (Pi.single j 1))) v = pair x (f v) := by
  have h := LinearMap.pi_apply_eq_sum_univ ((pairL x).comp f) v
  refine Eq.trans ?_ h.symm
  refine Finset.sum_congr rfl fun j _ => ?_
  have e : (Pi.single j 1 : ι → R) = fun k => if j = k then 1 else 0 := by
    funext k; simp [Pi.single_apply, eq_comm]
  rw [smul_eq_mul, mul_comm, ← e]
  rfl

theorem pair_single [DecidableEq ι] (x : ι → R) (i : ι) : pair x (Pi.single i 1) = x i := by
  simp [pair, Pi.single_apply]

/-- The dual of a linear automorphism of `R^d` for the standard pairing. -/
def dualEquiv [DecidableEq ι] (A : (ι → R) ≃ₗ[R] (ι → R)) : (ι → R) ≃ₗ[R] (ι → R) where
  toFun x i := pair x (A.symm (Pi.single i 1))
  invFun x i := pair x (A (Pi.single i 1))
  map_add' x y := by ext i; simp [pair, add_mul, Finset.sum_add_distrib]
  map_smul' c x := by ext i; simp [pair, Finset.mul_sum, mul_assoc]
  left_inv x := by
    funext i
    have h := pair_basis x A.symm.toLinearMap (A (Pi.single i 1))
    simp only [LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, pair_single] at h
    exact h
  right_inv x := by
    funext i
    have h := pair_basis x A.toLinearMap (A.symm (Pi.single i 1))
    simp only [LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply, pair_single] at h
    exact h

theorem pair_dualEquiv [DecidableEq ι] (A : (ι → R) ≃ₗ[R] (ι → R)) (x θ : ι → R) :
    pair (dualEquiv A x) (A θ) = pair x θ := by
  have h := pair_basis x A.symm.toLinearMap (A θ)
  rw [show dualEquiv A x = fun j => pair x (A.symm (Pi.single j 1)) from rfl]
  simpa only [LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, dualEquiv, LinearEquiv.coe_mk, LinearMap.coe_mk, AddHom.coe_mk] using h

end Pairing

/-! ### Walks -/

/-- A finitely supported symmetric nonnegative weight on `ℤ^d` whose support generates `ℤ^d`. -/
structure Walk (R ι : Type*) [CommRing R] [LinearOrder R] where
  /-- the weight of a step -/
  w : (ι → ℤ) →₀ R
  nonneg : ∀ y, 0 ≤ w y
  symm : ∀ y, w (-y) = w y
  gen : AddSubgroup.closure (w.support : Set (ι → ℤ)) = ⊤

namespace Walk

variable [CommRing R] [LinearOrder R] (W : Walk R ι)

/-- The quadratic form `∑ w(y) (y · θ)²`. -/
def quad (θ : ι → R) : R := ∑ y ∈ W.w.support, W.w y * dot y θ ^ 2

theorem quad_smul (c : R) (θ : ι → R) : W.quad (c • θ) = c ^ 2 * W.quad θ := by
  simp only [quad, dot_smul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

omit [Fintype ι] in
theorem sum_neg {M : Type*} [AddCommMonoid M] (f : (ι → ℤ) → M) :
    ∑ y ∈ W.w.support, f (-y) = ∑ y ∈ W.w.support, f y :=
  Finset.sum_nbij' (fun y => -y) (fun y => -y)
    (by simp [W.symm]) (by simp [W.symm]) (by simp) (by simp) (by simp)

omit [Fintype ι] in
/-- A property of the steps that passes to sums and negatives holds for all lattice vectors. -/
theorem forall_of_support (P : AddSubgroup (ι → ℤ)) (h : ∀ y ∈ W.w.support, y ∈ P) (y : ι → ℤ) :
    y ∈ P := by
  have : AddSubgroup.closure (W.w.support : Set (ι → ℤ)) ≤ P := (AddSubgroup.closure_le _).2 h
  rw [W.gen] at this
  exact this trivial

omit [Fintype ι] in
theorem w_pos {y : ι → ℤ} (hy : y ∈ W.w.support) : 0 < W.w y :=
  (W.nonneg y).lt_of_ne' (Finsupp.mem_support_iff.1 hy)

/-- Coordinates in which the quadratic form of the walk is the sum of squares: `quad θ = |A θ|²`,
with the dual map `B` on positions. -/
structure Frame where
  /-- the map on angles -/
  A : (ι → R) ≃ₗ[R] (ι → R)
  /-- the dual map on positions -/
  B : (ι → R) ≃ₗ[R] (ι → R)
  quad_eq : ∀ θ, W.quad θ = sq (A θ)
  pair_eq : ∀ x θ, pair (B x) (A θ) = pair x θ

variable {W} in
/-- The frame of an isotropic walk: `∑ w(y) (y · θ)² = s² |θ|²` for a unit `s`. -/
def isoFrame (s : Rˣ) (h : ∀ θ, W.quad θ = (s : R) ^ 2 * sq θ) : W.Frame where
  A := LinearEquiv.smulOfUnit s
  B := LinearEquiv.smulOfUnit s⁻¹
  quad_eq θ := (h θ).trans (sq_smul (s : R) θ).symm
  pair_eq x θ := by
    change pair (((s⁻¹ : Rˣ) : R) • x) ((s : R) • θ) = _
    rw [pair_smul_left, pair_smul_right, ← mul_assoc, Units.inv_mul, one_mul]

variable [IsStrictOrderedRing R]

theorem quad_nonneg (θ : ι → R) : 0 ≤ W.quad θ :=
  Finset.sum_nonneg fun y _ => mul_nonneg (W.nonneg y) (sq_nonneg _)

/-- **The quadratic form is positive definite.** -/
theorem quad_pos [DecidableEq ι] {θ : ι → R} (h : θ ≠ 0) : 0 < W.quad θ := by
  refine (W.quad_nonneg θ).lt_of_ne' fun h0 => h ?_
  rw [quad, Finset.sum_eq_zero_iff_of_nonneg
    fun y _ => mul_nonneg (W.nonneg y) (sq_nonneg _)] at h0
  have h1 := W.forall_of_support
    { carrier := {y | dot y θ = 0}
      zero_mem' := by simp [dot]
      add_mem' := fun {a b} ha hb => by
        simp only [Set.mem_setOf_eq, dot_add] at ha hb ⊢
        rw [ha, hb, add_zero]
      neg_mem' := fun {a} ha => by
        simp only [Set.mem_setOf_eq] at ha ⊢
        rw [dot_neg, ha, neg_zero] }
    (fun y hy => by simpa [(W.w_pos hy).ne'] using h0 y hy)
  funext i
  exact (dot_single i θ).symm.trans (h1 _)

omit [Fintype ι] in
/-- **Maximum principle.** A function that is harmonic for the walk and exceeds every positive
bound only finitely often is at most zero. -/
theorem harmonic_le_zero [Nonempty ι] (f : (ι → ℤ) → R)
    (hf : ∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = 0)
    (h0 : ∀ a > 0, {z | a ≤ f z}.Finite) (x : ι → ℤ) : f x ≤ 0 := by
  by_contra hx
  push_neg at hx
  have hfin := h0 _ hx
  obtain ⟨m, hm, hmax⟩ := hfin.exists_maximalFor f _ ⟨x, le_refl (f x)⟩
  have hmax' (z : ι → ℤ) : f z ≤ f m := by
    by_contra hz
    push_neg at hz
    exact absurd (hmax (le_trans (show f x ≤ f m from hm) hz.le) hz.le) (not_le.2 hz)
  have hstep (z : ι → ℤ) (hz : f z = f m) (y : ι → ℤ) (hy : y ∈ W.w.support) :
      f (z + y) = f m := by
    have h1 := (Finset.sum_eq_zero_iff_of_nonneg fun y _ => mul_nonneg (W.nonneg y)
      (by rw [hz]; linarith [hmax' (z + y)])).1 (hf z) y hy
    have := (mul_eq_zero.1 h1).resolve_left (W.w_pos hy).ne'
    linarith
  have hsub (y : ι → ℤ) : ∀ z, f z = f m ↔ f (z + y) = f m := W.forall_of_support
    { carrier := {y | ∀ z, f z = f m ↔ f (z + y) = f m}
      zero_mem' := by simp
      add_mem' := fun {a b} ha hb z => by rw [ha z, hb (z + a), add_assoc]
      neg_mem' := fun {a} ha z => by rw [ha (z + -a), neg_add_cancel_right] }
    (fun y hy z => ⟨fun h => hstep z h y hy, fun h => by
      have := hstep (z + y) h (-y) (by simpa [W.symm] using hy)
      rwa [add_neg_cancel_right] at this⟩) y
  have hall : {z | f x ≤ f z} = Set.univ := Set.eq_univ_of_forall fun z => by
    have := (hsub (z - m) m).1 rfl
    rw [add_sub_cancel] at this
    exact (show f x ≤ f m from hm).trans this.ge
  rw [hall] at hfin
  haveI : Finite (ι → ℤ) := Set.finite_univ_iff.1 hfin
  exact not_finite (ι → ℤ)

omit [Fintype ι] in
/-- **Uniqueness.** Two solutions of the Green equation with the same source agree when their
difference exceeds every positive bound only finitely often. -/
theorem green_unique [Nonempty ι] (f g s : (ι → ℤ) → R)
    (hf : ∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = s x)
    (hg : ∀ x, ∑ y ∈ W.w.support, W.w y * (g x - g (x + y)) = s x)
    (h0 : ∀ a > 0, {z | a ≤ |f z - g z|}.Finite) : f = g := by
  have key (f g : (ι → ℤ) → R)
      (hf : ∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = s x)
      (hg : ∀ x, ∑ y ∈ W.w.support, W.w y * (g x - g (x + y)) = s x)
      (h0 : ∀ a > 0, {z | a ≤ |f z - g z|}.Finite) (x) : f x ≤ g x := by
    have := W.harmonic_le_zero (fun x => f x - g x) (fun x => by
      rw [← sub_self (s x)]
      nth_rewrite 1 [← hf x]
      rw [← hg x, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun y _ => by ring)
      (fun a ha => (h0 a ha).subset fun z hz => le_trans hz (le_abs_self _)) x
    linarith
  exact funext fun x => le_antisymm (key f g hf hg h0 x)
    (key g f hg hf (fun a ha => by simpa only [abs_sub_comm] using h0 a ha) x)

/-- The walk with weight one on each vector of a finite set of steps. -/
noncomputable def ofSteps [DecidableEq ι] (S : Finset (ι → ℤ)) (hneg : ∀ y ∈ S, -y ∈ S)
    (hgen : AddSubgroup.closure (S : Set (ι → ℤ)) = ⊤) : Walk R ι where
  w := Finsupp.onFinset S (fun y => if y ∈ S then 1 else 0) (by simp)
  nonneg y := by simp only [Finsupp.onFinset_apply]; split_ifs <;> simp
  symm y := by
    have : -y ∈ S ↔ y ∈ S := ⟨fun h => by simpa using hneg _ h, hneg y⟩
    simp only [Finsupp.onFinset_apply, this]
  gen := by
    convert hgen
    ext y; simp

theorem sum_ofSteps [DecidableEq ι] (S : Finset (ι → ℤ)) (hneg hgen) (f : (ι → ℤ) → R) :
    ∑ y ∈ (ofSteps (R := R) S hneg hgen).w.support, (ofSteps (R := R) S hneg hgen).w y * f y =
      ∑ y ∈ S, f y := by
  have : (ofSteps (R := R) S hneg hgen).w.support = S := by
    ext y; simp [ofSteps]
  rw [this]
  refine Finset.sum_congr rfl fun y hy => ?_
  simp [ofSteps, hy]

end Walk

/-! ### The cubic lattice in every dimension -/

section Cubic

variable [DecidableEq ι]

/-- The steps `± e_i`. -/
def cubicSteps (ι : Type*) [Fintype ι] [DecidableEq ι] : Finset (ι → ℤ) :=
  (Finset.univ ×ˢ {(1 : ℤ), -1}).image fun p => Pi.single p.1 p.2

theorem sum_cubicSteps {M : Type*} [AddCommMonoid M] (f : (ι → ℤ) → M) :
    ∑ y ∈ cubicSteps ι, f y = ∑ i, (f (Pi.single i 1) + f (Pi.single i (-1))) := by
  rw [cubicSteps, Finset.sum_image, Finset.sum_product]
  · exact Finset.sum_congr rfl fun i _ => by simp
  · rintro ⟨i, a⟩ ha ⟨j, b⟩ hb h
    have ha' : a ≠ 0 := by
      have : a = 1 ∨ a = -1 := by simpa using ha
      rcases this with rfl | rfl <;> decide
    have h1 := congrFun h i
    simp only [Pi.single_eq_same] at h1
    by_cases hij : i = j
    · subst hij; simpa using h1
    · rw [Pi.single_eq_of_ne hij] at h1; exact absurd h1 ha'

/-- A set of steps that contains the basis vectors generates the lattice. -/
theorem closure_eq_top {S : Set (ι → ℤ)} (h : ∀ i, Pi.single i 1 ∈ S) :
    AddSubgroup.closure S = ⊤ := by
  refine (AddSubgroup.eq_top_iff' _).2 fun y => ?_
  rw [← Finset.univ_sum_single y]
  refine AddSubgroup.sum_mem _ fun i _ => ?_
  have : (Pi.single i (y i) : ι → ℤ) = y i • Pi.single i 1 := by
    rw [← Pi.single_smul]; simp
  rw [this]
  exact AddSubgroup.zsmul_mem _ (AddSubgroup.subset_closure (h i)) _

variable [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The nearest-neighbour walk on `ℤ^d`. -/
noncomputable def cubicWalk (R ι : Type*) [Fintype ι] [DecidableEq ι] [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] : Walk R ι :=
  Walk.ofSteps (cubicSteps ι)
    (fun y hy => by
      simp only [cubicSteps, Finset.mem_image, Finset.mem_product, Finset.mem_univ, true_and,
        Prod.exists] at hy ⊢
      obtain ⟨i, a, ha, rfl⟩ := hy
      refine ⟨i, -a, ?_, by rw [Pi.single_neg]⟩
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha ⊢
      omega)
    (closure_eq_top fun i => by
      simp only [cubicSteps, Finset.coe_image, Set.mem_image]
      exact ⟨(i, 1), by simp, rfl⟩)

theorem quad_cubicWalk (θ : ι → R) : (cubicWalk R ι).quad θ = 2 * sq θ := by
  rw [Walk.quad, cubicWalk, Walk.sum_ofSteps, sum_cubicSteps, sq, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Pi.single_neg, dot_neg, dot_single]; ring

end Cubic

/-! ### The tetrahedral (face-centred cubic) lattice -/

/-- The twelve steps of the face-centred cubic lattice in the basis `(0,1,1), (1,0,1), (1,1,0)`:
`± b_i` and `b_i - b_j`. -/
def fccList : List (Fin 3 → ℤ) :=
  [![1, 0, 0], ![-1, 0, 0], ![0, 1, 0], ![0, -1, 0], ![0, 0, 1], ![0, 0, -1],
    ![1, -1, 0], ![-1, 1, 0], ![1, 0, -1], ![-1, 0, 1], ![0, 1, -1], ![0, -1, 1]]

/-- The position of a lattice vector in Euclidean coordinates. -/
def fccPos (n : Fin 3 → ℤ) : Fin 3 → ℤ := ![n 1 + n 2, n 0 + n 2, n 0 + n 1]

/-- The steps are the twelve vectors `(±1, ±1, 0)` and permutations: the vectors of length `√2`
with entries in `{-1, 0, 1}`. -/
theorem fccPos_steps : (fccList.map fccPos).toFinset =
    (Fintype.piFinset fun _ : Fin 3 => ({-1, 0, 1} : Finset ℤ)).filter
      fun v => v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = 2 := by
  decide +kernel

section Fcc

variable [CommRing R]

/-- The wave vector belonging to the angles `θ`, scaled by a unit `s` with `s² = 8`. -/
def fccA (s : Rˣ) (hs : (s : R) ^ 2 = 8) : (Fin 3 → R) ≃ₗ[R] (Fin 3 → R) where
  toFun θ := ![4 * ↑s⁻¹ * (θ 1 + θ 2 - θ 0), 4 * ↑s⁻¹ * (θ 0 + θ 2 - θ 1),
    4 * ↑s⁻¹ * (θ 0 + θ 1 - θ 2)]
  invFun k := ![↑s⁻¹ * (k 1 + k 2), ↑s⁻¹ * (k 0 + k 2), ↑s⁻¹ * (k 0 + k 1)]
  map_add' u v := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c u := by ext i; fin_cases i <;> simp <;> ring
  left_inv θ := by
    have h : (↑s⁻¹ : R) ^ 2 * 8 = 1 := by rw [← hs, ← mul_pow, Units.inv_mul, one_pow]
    ext i; fin_cases i <;> simp
    · linear_combination θ 0 * h
    · linear_combination θ 1 * h
    · linear_combination θ 2 * h
  right_inv θ := by
    have h : (↑s⁻¹ : R) ^ 2 * 8 = 1 := by rw [← hs, ← mul_pow, Units.inv_mul, one_pow]
    ext i; fin_cases i <;> simp
    · linear_combination θ 0 * h
    · linear_combination θ 1 * h
    · linear_combination θ 2 * h

theorem det_fccA (s : Rˣ) (hs : (s : R) ^ 2 = 8) :
    LinearMap.det (fccA s hs : (Fin 3 → R) →ₗ[R] (Fin 3 → R)) = 4 * s := by
  have h : (↑s⁻¹ : R) * s = 1 := Units.inv_mul s
  have h' : 4 * (↑s⁻¹ : R) * 2 = s := by linear_combination (-(↑s⁻¹ : R)) * hs + s * h
  rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' _).det_fin_three]
  simp [LinearMap.toMatrix'_apply, fccA]
  linear_combination (32 * (↑s⁻¹ : R) ^ 2 + 4) * h' + 32 * (↑s⁻¹ : R) * h

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- The nearest-neighbour walk on the face-centred cubic lattice. -/
noncomputable def fccWalk (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    Walk R (Fin 3) :=
  Walk.ofSteps fccList.toFinset (by decide)
    (closure_eq_top fun i => by
      have : ∀ i : Fin 3, (Pi.single i 1 : Fin 3 → ℤ) ∈ fccList.toFinset := by decide
      exact this i)

theorem quad_fccWalk (s : Rˣ) (hs : (s : R) ^ 2 = 8) (θ : Fin 3 → R) :
    (fccWalk R).quad θ = sq (fccA s hs θ) := by
  have h : (↑s⁻¹ : R) ^ 2 * 8 = 1 := by rw [← hs, ← mul_pow, Units.inv_mul, one_pow]
  rw [Walk.quad, fccWalk, Walk.sum_ofSteps, List.sum_toFinset _ (by decide)]
  simp [fccList, dot, Fin.sum_univ_three, sq, fccA]
  linear_combination (-2 * ((θ 1 + θ 2 - θ 0) ^ 2 + (θ 0 + θ 2 - θ 1) ^ 2 +
    (θ 0 + θ 1 - θ 2) ^ 2)) * h

/-- The frame of the face-centred cubic walk: the position divided by `√8`. -/
noncomputable def fccFrame (s : Rˣ) (hs : (s : R) ^ 2 = 8) : (fccWalk R).Frame where
  A := fccA s hs
  B := dualEquiv (fccA s hs)
  quad_eq := quad_fccWalk s hs
  pair_eq := pair_dualEquiv (fccA s hs)

/-- Eight times the squared length in the frame is the squared Euclidean length. -/
theorem sq_fccFrame (s : Rˣ) (hs : (s : R) ^ 2 = 8) (n : Fin 3 → ℤ) :
    8 * sq ((fccFrame s hs).B (castVec n)) =
      (fccPos n 0 : R) ^ 2 + (fccPos n 1 : R) ^ 2 + (fccPos n 2 : R) ^ 2 := by
  have h : (↑s⁻¹ : R) ^ 2 * 8 = 1 := by rw [← hs, ← mul_pow, Units.inv_mul, one_pow]
  have hB (i) : (fccFrame s hs).B (castVec n) i = ↑s⁻¹ * fccPos n i := by
    change pair (castVec n) ((fccA s hs).symm (Pi.single i 1)) = _
    fin_cases i <;> simp [pair, fccA, castVec, fccPos, Fin.sum_univ_three] <;> ring
  rw [sq, Fin.sum_univ_three]
  simp only [hB, mul_pow]
  linear_combination ((fccPos n 0 : R) ^ 2 + (fccPos n 1 : R) ^ 2 + (fccPos n 2 : R) ^ 2) * h

end Fcc

end LatticeWalk.Decay
