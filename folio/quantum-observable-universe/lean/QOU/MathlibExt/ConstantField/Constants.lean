import QOU.MathlibExt.ConstantField.IntegralClosure
import Mathlib.RingTheory.Unramified.Field
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Etale.Field

/-!
# The constant field after a separable algebraic extension of the constants

Let `K / k` be separable algebraic and `F / k` a field. `K ⊗ F` is reduced. If `k` is
algebraically closed in `F`, then `K ⊗ F` is a field and `K` is algebraically closed in it.

For the second statement, write a nonzero `x` as `x = x² y` (it lies in a finite reduced
`F`-algebra). The idempotent `x y` is integral over `k`, so it lies in `K`, and is `0` or `1`.
-/

set_option autoImplicit false

open TensorProduct

namespace ConstExt

/-- In a reduced ring, `w ^ n ∈ (w ^ (n + 1))` implies `w ∈ (w ^ 2)`. -/
theorem eq_sq_mul_of_pow {R : Type*} [CommRing R] [IsReduced R] {w y : R} {n : ℕ}
    (hy : w ^ (n + 1) * y = w ^ n) : w = w ^ 2 * y := by
  suffices h : IsNilpotent (w - w ^ 2 * y) from sub_eq_zero.1 h.eq_zero
  refine ⟨n + 1, ?_⟩
  have h1 : w ^ n * (1 - w * y) = 0 := by linear_combination -hy
  have : w - w ^ 2 * y = w * (1 - w * y) := by ring
  rw [this, mul_pow]
  linear_combination (w * (1 - w * y) ^ n) * h1

/-- The image of an element of a reduced artinian ring is a multiple of its square. -/
theorem exists_map_eq_sq_mul {R S : Type*} [CommRing R] [IsReduced R] [IsArtinianRing R]
    [CommRing S] (φ : R →+* S) (w : R) : ∃ y, φ w = φ w ^ 2 * y := by
  obtain ⟨n, y, hy⟩ := IsArtinian.exists_pow_succ_smul_dvd w (1 : R)
  simp only [smul_eq_mul, mul_one, Nat.succ_eq_add_one] at hy
  exact ⟨φ y, by rw [← map_pow, ← map_mul, ← eq_sq_mul_of_pow hy]⟩

variable (k K F : Type*) [Field k] [Field K] [Field F] [Algebra k K] [Algebra k F]
  [Algebra.IsSeparable k K]

theorem isReduced_tensor : IsReduced (F ⊗[k] K) := by
  constructor
  intro z hz
  obtain ⟨E, _, w, rfl⟩ := exists_finite_subext z
  haveI : Algebra.FormallyUnramified k E := Algebra.FormallyUnramified.of_isSeparable k E
  haveI : IsReduced (F ⊗[k] E) := Algebra.FormallyUnramified.isReduced_of_field F (F ⊗[k] E)
  have hw : IsNilpotent w := by
    obtain ⟨n, hn⟩ := hz
    refine ⟨n, map_val_injective E ?_⟩
    rw [map_pow, hn, map_zero]
  rw [hw.eq_zero, map_zero]

/-- Every element of `F ⊗ K` is a multiple of its square. -/
theorem exists_eq_sq_mul (z : F ⊗[k] K) : ∃ y, z = z ^ 2 * y := by
  obtain ⟨E, _, w, rfl⟩ := exists_finite_subext z
  haveI : Algebra.FormallyUnramified k E := Algebra.FormallyUnramified.of_isSeparable k E
  haveI : IsReduced (F ⊗[k] E) := Algebra.FormallyUnramified.isReduced_of_field F (F ⊗[k] E)
  haveI : IsArtinianRing (F ⊗[k] E) := IsArtinianRing.of_finite F (F ⊗[k] E)
  exact exists_map_eq_sq_mul (Algebra.TensorProduct.map (AlgHom.id F F) E.val).toRingHom w

variable (F' : Type*) [CommRing F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
  [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']

variable {k F} in
/-- If `k` is algebraically closed in `F`, the elements of `K ⊗ F` integral over `k` are
those of `K`. -/
theorem mem_range_of_isIntegral (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    {z : F'} (hz : IsIntegral k z) : z ∈ Set.range (algebraMap K F') := by
  have h := mem_span_of_isIntegral k K (A := k) (B := F) hz
  have : Submodule.span K (algebraMap F F' '' {b | IsIntegral k b}) ≤ Submodule.span K {1} := by
    rw [Submodule.span_le]
    rintro _ ⟨b, hb, rfl⟩
    obtain ⟨c, rfl⟩ := hk b (IsIntegral.isAlgebraic hb)
    rw [SetLike.mem_coe, Submodule.mem_span_singleton]
    exact ⟨algebraMap k K c, by
      rw [← Algebra.algebraMap_eq_smul_one, ← IsScalarTower.algebraMap_apply,
        ← IsScalarTower.algebraMap_apply]⟩
  obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.1 (this h)
  exact ⟨c, by rw [← hc, Algebra.algebraMap_eq_smul_one]⟩

variable {k F} in
/-- **`K` is the full constant field of `K ⊗ F`** when `k` is the full constant field of `F`. -/
theorem constants_closed (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (z : F') (hz : IsAlgebraic K z) : z ∈ Set.range (algebraMap K F') :=
  mem_range_of_isIntegral K F' hk (isIntegral_trans (R := k) (A := K) z hz.isIntegral)

variable {k F} in
include K in
/-- **`K ⊗ F` is a field** when `k` is algebraically closed in `F` and `K / k` is separable
algebraic. -/
theorem isField (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    IsField F' := by
  haveI : Algebra.IsPushout k F K F' := Algebra.IsPushout.symm inferInstance
  let e := Algebra.IsPushout.equiv k F K F'
  haveI : Nontrivial F' := e.symm.toRingEquiv.toEquiv.nontrivial
  refine ⟨⟨0, 1, zero_ne_one⟩, mul_comm, fun {x} hx => ?_⟩
  obtain ⟨y, hy⟩ : ∃ y, x = x ^ 2 * y := by
    obtain ⟨y, hy⟩ := exists_eq_sq_mul k K F (e.symm x)
    refine ⟨e y, ?_⟩
    have := congrArg e hy
    rwa [map_mul, map_pow, e.apply_symm_apply] at this
  have hid : x * y * (x * y) = x * y := by linear_combination (-y) * hy
  have hint : IsIntegral k (x * y) :=
    ⟨Polynomial.X ^ 2 - Polynomial.X, by monicity!, by simp [pow_two, hid]⟩
  obtain ⟨c, hc⟩ := mem_range_of_isIntegral K F' hk hint
  have hc2 : c * c = c := (algebraMap K F').injective (by rw [map_mul, hc, hid])
  rcases IsIdempotentElem.iff_eq_zero_or_one.1 hc2 with rfl | rfl
  · exact absurd (by rw [hy, pow_two, mul_assoc, ← hc, map_zero, mul_zero]) hx
  · exact ⟨y, by rw [← hc, map_one]⟩

end ConstExt
