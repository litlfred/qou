import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.Integer
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Module.Projective

/-!
# Solutions at many points give a solution over the ring

Let `R` be an infinite domain with homomorphisms `ev z : R → k` to a field, such that each `f ≠ 0` has a nonzero value `ev z f`. For example, `R` is a ring of
holomorphic functions on a disc and `z` runs through a dense set of points.

**`exists_solution`**: let `M` be a homogeneous linear system over `R`, and `P` a polynomial such that `P(x) ≠ 0` implies `P(c x) ≠ 0` for `c ≠ 0`. If for each `z`
the system `ev z M` has a solution with `P ≠ 0`, then `M` has a solution over `R` with `P ≠ 0`.

*Proof.* Over the fraction field there is `G` with `M G M = M`. Clear the denominators: `M G' M = δ M` over `R`, `δ ≠ 0`. All vectors `T t = δ t − G' M t` are solutions. If
`P(T t) = 0` for all `t`, then this polynomial in `t` is zero, also at each `z`. Choose `z` with `ev z δ ≠ 0`. At a solution `t` the value `T t` is `δ t`, a contradiction. ∎

Base ring: an infinite domain.
-/

set_option autoImplicit false

namespace GenericSolution

open MvPolynomial

/-- A linear map of vector spaces has a generalised inverse. -/
theorem exists_pseudoinverse {Q V W : Type*} [Field Q] [AddCommGroup V] [Module Q V] [AddCommGroup W] [Module Q W] (M : V →ₗ[Q] W) :
    ∃ G : W →ₗ[Q] V, ∀ v, M (G (M v)) = M v := by
  obtain ⟨g, hg⟩ := LinearMap.exists_rightInverse_of_surjective M.rangeRestrict M.range_rangeRestrict
  obtain ⟨G, hG⟩ := g.exists_extend
  refine ⟨G, fun v => ?_⟩
  have h1 : G (M v) = g (M.rangeRestrict v) := LinearMap.congr_fun hG (M.rangeRestrict v)
  rw [h1]
  exact congrArg Subtype.val (LinearMap.congr_fun hg (M.rangeRestrict v))

variable {R k Z N N' : Type*} [CommRing R] [IsDomain R] [Infinite R] [Field k] [Fintype N] [DecidableEq N] [Fintype N'] [DecidableEq N']

/-- The system with the coefficients `M`. -/
def sys {A : Type*} [CommRing A] (M : N' → N → A) (x : N → A) (i : N') : A := ∑ j, M i j * x j

omit [IsDomain R] [Infinite R] [DecidableEq N] [Fintype N'] [DecidableEq N'] in
theorem map_sys {A : Type*} [CommRing A] (φ : R →+* A) (M : N' → N → R) (x : N → R) (i : N') :
    φ (sys M x i) = sys (fun i j => φ (M i j)) (fun j => φ (x j)) i := by
  rw [sys, sys, map_sum]; exact Finset.sum_congr rfl fun _ _ => map_mul _ _ _

omit [Infinite R] [DecidableEq N] in
/-- The integral form of the generalised inverse. -/
theorem exists_integral (M : N' → N → R) : ∃ (δ : R) (G : N → N' → R), δ ≠ 0 ∧ ∀ x i, sys M (sys G (sys M x)) i = δ * sys M x i := by
  let Q := FractionRing R
  let φ : R →+* Q := algebraMap R Q
  have hφ : Function.Injective φ := IsFractionRing.injective R Q
  let L : (N → Q) →ₗ[Q] N' → Q := LinearMap.pi fun i => ∑ j, φ (M i j) • LinearMap.proj j
  have hL : ∀ x i, L x i = sys (fun i j => φ (M i j)) x i := fun x i => by
    simp [L, sys]
  obtain ⟨G, hG⟩ := exists_pseudoinverse L
  obtain ⟨δ, hδ⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors R) fun p : N × N' => G (Pi.single p.2 1) p.1
  choose G' hG' using fun p => hδ p
  have hGG : ∀ (y : N' → Q) j, φ δ * G y j = sys (fun j i => φ (G' (j, i))) y j := fun y j => by
    have h1 : G y = ∑ i, y i • G (Pi.single i 1) := by
      conv_lhs => rw [show y = ∑ i, y i • (Pi.single i 1 : N' → Q) from (pi_eq_sum_univ' y)]
      rw [map_sum]; exact Finset.sum_congr rfl fun _ _ => map_smul _ _ _
    rw [h1, Finset.sum_apply, Finset.mul_sum, sys]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h2 : φ (G' (j, i)) = φ δ * G (Pi.single i 1) j := (hG' (j, i)).trans (Algebra.smul_def _ _)
    rw [h2, Pi.smul_apply, smul_eq_mul]; ring
  refine ⟨δ, fun j i => G' (j, i), nonZeroDivisors.coe_ne_zero δ, fun x i => hφ ?_⟩
  have h3 := congrFun (hG fun j => φ (x j)) i
  have h4 : ∀ x, (fun i => sys (fun i j => φ (M i j)) x i) = L x := fun x => funext fun i => (hL x i).symm
  rw [map_mul, map_sys, map_sys]
  simp only [map_sys]
  rw [h4]
  have h5 : (fun j => sys (fun j i => φ (G' (j, i))) (L fun j => φ (x j)) j) = φ δ • G (L fun j => φ (x j)) := funext fun j => (hGG _ j).symm
  rw [h5, ← hL, map_smul, Pi.smul_apply, h3, smul_eq_mul, hL]

/-- `T t = δ t − G M t`, over an `R`-algebra. -/
def proj {A : Type*} [CommRing A] (δ : R) (G : N → N' → R) (M : N' → N → R) (φ : R →+* A) (t : N → A) (j : N) : A :=
  φ δ * t j - sys (fun j i => φ (G j i)) (sys (fun i j => φ (M i j)) t) j

omit [DecidableEq N] in
/-- **Solutions at many points give a solution over the ring.** -/
theorem exists_solution (ev : Z → R →+* k) (hev : ∀ f : R, f ≠ 0 → ∃ z, ev z f ≠ 0) (M : N' → N → R) (P : MvPolynomial N ℤ)
    (hP : ∀ (c : k) (x : N → k), c ≠ 0 → aeval x P ≠ 0 → aeval (c • x) P ≠ 0)
    (h : ∀ z, ∃ x : N → k, (∀ i, sys (fun i j => ev z (M i j)) x i = 0) ∧ aeval x P ≠ 0) :
    ∃ x : N → R, (∀ i, sys M x i = 0) ∧ aeval x P ≠ 0 := by
  obtain ⟨δ, G, hδ, hG⟩ := exists_integral M
  have hT : ∀ t i, sys M (proj δ G M (RingHom.id R) t) i = 0 := fun t i => by
    have h1 : sys M (proj δ G M (RingHom.id R) t) i = δ * sys M t i - sys M (sys G (sys M t)) i := by
      simp only [proj, sys, RingHom.id_apply, mul_sub, Finset.sum_sub_distrib, Finset.mul_sum]
      congr 1
      exact Finset.sum_congr rfl fun _ _ => by ring
    rw [h1, hG, sub_self]
  by_contra hno
  push_neg at hno
  obtain ⟨z, hz⟩ := hev δ hδ
  obtain ⟨x, hx1, hx2⟩ := h z
  -- the polynomial `P (T t)` in `t`
  let p : MvPolynomial N R := aeval (proj δ G M C X) P
  have hp : p = 0 := MvPolynomial.funext fun t => by
    rw [map_zero, ← hno _ (hT t)]
    have h2 : eval t p = aeval (fun j => eval t (proj δ G M C X j)) P := by
      change (eval t) (aeval (proj δ G M C X) P) = _
      rw [aeval_def, eval₂_comp_left, aeval_def]
      exact congrArg (fun f => eval₂ f _ P) (RingHom.ext_int _ _)
    rw [h2]
    refine congrArg (fun y => aeval y P) (funext fun j => ?_)
    simp only [proj, sys, map_sub, map_mul, map_sum, eval_C, eval_X, RingHom.id_apply]
  refine hP _ x hz hx2 ?_
  have h3 : eval₂ (ev z) x p = aeval (fun j => eval₂ (ev z) x (proj δ G M C X j)) P := by
    change (eval₂Hom (ev z) x) (aeval (proj δ G M C X) P) = _
    rw [aeval_def, eval₂_comp_left, aeval_def]
    exact congrArg (fun f => eval₂ f _ P) (RingHom.ext_int _ _)
  rw [hp, eval₂_zero] at h3
  rw [h3]
  refine congrArg (fun y => aeval y P) (funext fun j => ?_)
  have h4 : ∀ j, eval₂ (ev z) x (proj δ G M C X j) = proj δ G M (ev z) x j := fun j => by
    change (eval₂Hom (ev z) x) _ = _
    simp only [proj, sys, map_sub, map_mul, map_sum, coe_eval₂Hom, eval₂_C, eval₂_X]
  rw [h4]
  have h5 : sys (fun i j => ev z (M i j)) x = 0 := funext hx1
  simp only [proj, h5]
  simp [sys]

end GenericSolution
