import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.CharP.Two
import Mathlib.Algebra.Field.ZMod
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.Algebra.Central.Basic
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Inverting the quantum integers does not give a Peter–Weyl decomposition

The functions on a finite group `G` are the aether of the universe of its representations, and their
functionals with convolution are the group algebra of `G`. Over the rational functions in `q` with
coefficients in `𝔽₂` every quantum integer is a unit. For the group of two elements the group algebra then
contains a central element of square zero, so it is no product of endomorphism rings
(`quantum_integers_do_not_suffice`). The invariant integral of `1` is `2 = 0` there.
-/

set_option autoImplicit false

open Polynomial

namespace MathlibExt.PeterWeylCounterexample

/-- In a commutative ring without nilpotents, a product of endomorphism rings of finite free modules
has no central element of square zero except zero. -/
theorem central_sq_zero {K : Type*} [CommRing K] [IsReduced K] {ι : Type*} (n : ι → ℕ)
    (x : ∀ i, Module.End K (Fin (n i) → K)) (hx : ∀ y, x * y = y * x) (h2 : x * x = 0) : x = 0 := by
  funext i
  have hi : x i * x i = 0 := congrFun h2 i
  rcases isEmpty_or_nonempty (Fin (n i)) with he | ⟨⟨a⟩⟩
  · exact LinearMap.ext fun v => funext fun b => he.elim b
  · have hs : ∀ v, x i v = (x i (Pi.single a 1)) a • v := by
      intro v
      -- one family for all factors: the coordinate `a`, where there is one, times the vector `v`
      let c : ℕ → K := fun m => if h : m < n i then v ⟨m, h⟩ else 0
      have hcv : (fun m : Fin (n i) => c m) = v := funext fun m => by simp [c]
      have h0 := congrFun (hx fun j => if h : (a : ℕ) < n j then
        (LinearMap.proj ⟨a, h⟩ : (Fin (n j) → K) →ₗ[K] K).smulRight (fun m => c m) else 0) i
      simp only [Pi.mul_apply, a.isLt, dite_true, hcv, Fin.eta] at h0
      have h1 := congrArg (fun S : Module.End K (Fin (n i) → K) => S (Pi.single a 1)) h0
      simpa [Module.End.mul_apply] using h1
    have h3 : (x i (Pi.single a 1)) a * (x i (Pi.single a 1)) a = 0 := by
      have h4 := congrFun (congrArg (fun S : Module.End K (Fin (n i) → K) => S (Pi.single a 1)) hi) a
      rw [Module.End.mul_apply, hs (x i (Pi.single a 1))] at h4
      simpa using h4
    have h5 : (x i (Pi.single a 1)) a = 0 := (IsNilpotent.eq_zero ⟨2, by rw [sq, h3]⟩)
    exact LinearMap.ext fun v => by rw [hs v, h5, zero_smul]; rfl

/-- The quantum integers `1 + q² + ⋯ + q^{2(n-1)}`, not zero as rational functions
with coefficients in a domain. -/
theorem quantum_integer_ne_zero (F : Type*) [CommRing F] [IsDomain F] (n : ℕ) (hn : 0 < n) :
    (∑ i ∈ Finset.range n, (RatFunc.X : RatFunc F) ^ (2 * i)) ≠ 0 := by
  have h1 : (∑ i ∈ Finset.range n, (RatFunc.X : RatFunc F) ^ (2 * i)) =
      algebraMap F[X] (RatFunc F) (∑ i ∈ Finset.range n, X ^ (2 * i)) := by
    simp [map_sum, RatFunc.algebraMap_X]
  rw [h1, Ne, map_eq_zero_iff _ (IsFractionRing.injective F[X] (RatFunc F))]
  intro h
  have h0 := congrArg (fun p => p.coeff 0) h
  simp only [finsetSum_coeff, coeff_X_pow, coeff_zero] at h0
  rw [Finset.sum_eq_single 0] at h0
  · simp at h0
  · intro b _ hb
    rw [ite_eq_right]; omega
  · intro h; exact absurd (Finset.mem_range.2 hn) h

/-- **No Peter–Weyl decomposition.** Over a reduced ring with `2 = 0` the group algebra of the group of two
elements, which is the convolution algebra of the functionals on its ring of functions, is not a
product of endomorphism rings of finite free modules. -/
theorem groupAlgebra_two_not_product (K : Type*) [CommRing K] [IsReduced K] [Nontrivial K]
    [CharP K 2] {ι : Type*} (n : ι → ℕ) :
    IsEmpty (MonoidAlgebra K (Multiplicative (ZMod 2)) ≃+* ∀ i, Module.End K (Fin (n i) → K)) := by
  refine ⟨fun Φ => ?_⟩
  let g : Multiplicative (ZMod 2) := Multiplicative.ofAdd 1
  let u : MonoidAlgebra K (Multiplicative (ZMod 2)) := MonoidAlgebra.single 1 1 + MonoidAlgebra.single g 1
  have hg : g * g = 1 := by decide
  have hg1 : g ≠ 1 := by decide
  have hu2 : u * u = 0 := by
    have h2 : (1 : K) + 1 = 0 := CharTwo.add_self_eq_zero 1
    simp only [u, mul_add, add_mul, MonoidAlgebra.single_mul_single, hg, one_mul, mul_one]
    rw [add_add_add_comm, add_comm (MonoidAlgebra.single g (1 : K)), ← add_add_add_comm,
      ← MonoidAlgebra.single_add, ← MonoidAlgebra.single_add, h2]
    simp
  have hu0 : u ≠ 0 := by
    intro h
    have h1 := congrArg (fun f : MonoidAlgebra K (Multiplicative (ZMod 2)) => f.coeff g) h
    simp [u, MonoidAlgebra.coeff_single, hg1.symm] at h1
  refine hu0 (Φ.injective ?_)
  rw [map_zero]
  refine central_sq_zero n (Φ u) (fun y => ?_) (by rw [← map_mul, hu2, map_zero])
  obtain ⟨z, rfl⟩ := Φ.surjective y
  rw [← map_mul, ← map_mul, mul_comm]

/-- Over the rational functions in `q` with coefficients in `𝔽₂` every quantum integer is a unit, and
there is no such decomposition. So inverting the quantum integers is not enough. -/
theorem quantum_integers_do_not_suffice :
    (∀ n, 0 < n → IsUnit (∑ i ∈ Finset.range n, (RatFunc.X : RatFunc (ZMod 2)) ^ (2 * i))) ∧
    ∀ (ι : Type) (n : ι → ℕ), IsEmpty (MonoidAlgebra (RatFunc (ZMod 2)) (Multiplicative (ZMod 2)) ≃+*
      ∀ i, Module.End (RatFunc (ZMod 2)) (Fin (n i) → RatFunc (ZMod 2))) := by
  have : CharP (RatFunc (ZMod 2)) 2 := charP_of_injective_algebraMap
    (algebraMap (ZMod 2) (RatFunc (ZMod 2))).injective 2
  exact ⟨fun n hn => (quantum_integer_ne_zero (ZMod 2) n hn).isUnit,
    fun ι n => groupAlgebra_two_not_product _ n⟩

end MathlibExt.PeterWeylCounterexample
