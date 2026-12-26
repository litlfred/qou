import QOU.MathlibExt.ConstantField.PrimeSplitting
import QOU.MathlibExt.RiemannRoch.DivisorOrder
import Mathlib.RingTheory.DedekindDomain.Ideal.Basic

/-!
# Places of a constant field extension

The splitting results of `C6`, for height-one primes of domains, together with a criterion for
`R' = K ⊗ R` inside a field (or any ring) `B' = K ⊗ B`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open TensorProduct IsDedekindDomain RiemannRoch

namespace ConstExt

section descent

variable (k K : Type*) [Field k] [Field K] [Algebra k K]
  (R R' B B' : Type*) [CommRing R] [Algebra k R] [CommRing R'] [Algebra k R'] [Algebra K R']
  [Algebra R R'] [IsScalarTower k K R'] [IsScalarTower k R R']
  [CommRing B] [Algebra k B] [CommRing B'] [Algebra k B'] [Algebra K B'] [Algebra B B']
  [IsScalarTower k K B'] [IsScalarTower k B B'] [Algebra.IsPushout k K B B']
  [Algebra R B] [IsScalarTower k R B] [Algebra R' B'] [IsScalarTower K R' B']

/-- If `R ⊆ B`, `R' ⊆ B' = K ⊗ B` and `R'` is spanned over `K` by `R`, then `R' = K ⊗ R`. -/
theorem isPushout_of_span (hB : Function.Injective (algebraMap R B))
    (hB' : Function.Injective (algebraMap R' B'))
    (hcomm : ∀ r : R, algebraMap R' B' (algebraMap R R' r) = algebraMap B B' (algebraMap R B r))
    (hspan : ∀ y : R', algebraMap R' B' y ∈
      Submodule.span K (algebraMap B B' '' Set.range (algebraMap R B))) :
    Algebra.IsPushout k K R R' := by
  have hb := TensorProduct.isBaseChange k R K
  have h := (‹Algebra.IsPushout k K B B'›).out
  let φ : K ⊗[k] R →ₗ[K] R' := hb.lift (IsScalarTower.toAlgHom k R R').toLinearMap
  let ψ : K ⊗[k] R →ₗ[K] K ⊗[k] B :=
    LinearMap.baseChange K (IsScalarTower.toAlgHom k R B).toLinearMap
  let j : R' →ₗ[K] B' := (IsScalarTower.toAlgHom K R' B').toLinearMap
  have hψ : Function.Injective ψ := by
    have : Function.Injective (LinearMap.lTensor K (IsScalarTower.toAlgHom k R B).toLinearMap) :=
      Module.Flat.lTensor_preserves_injective_linearMap _ hB
    exact this
  have hφ1 : ∀ r : R, φ (1 ⊗ₜ r) = algebraMap R R' r := fun r => hb.lift_eq _ r
  have key : j ∘ₗ φ = h.equiv.toLinearMap ∘ₗ ψ := by
    refine hb.algHom_ext _ _ fun r => ?_
    change algebraMap R' B' (φ (1 ⊗ₜ r)) = h.equiv (ψ (1 ⊗ₜ r))
    rw [hφ1, hcomm]
    change _ = h.equiv (1 ⊗ₜ algebraMap R B r)
    rw [h.equiv_tmul, one_smul]
    rfl
  have hinj : Function.Injective φ := by
    have : Function.Injective (j ∘ₗ φ) := by
      rw [key]; exact h.equiv.injective.comp hψ
    exact Function.Injective.of_comp this
  have hsurj : Function.Surjective φ := by
    intro y
    have hle : Submodule.span K (algebraMap B B' '' Set.range (algebraMap R B)) ≤
        LinearMap.range (j ∘ₗ φ) := by
      rw [Submodule.span_le]
      rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
      refine ⟨1 ⊗ₜ r, ?_⟩
      change algebraMap R' B' (φ (1 ⊗ₜ r)) = _
      rw [hφ1, hcomm]
    obtain ⟨t, ht⟩ := hle (hspan y)
    exact ⟨t, hB' ht⟩
  exact ⟨IsBaseChange.of_equiv (LinearEquiv.ofBijective φ ⟨hinj, hsurj⟩) hφ1⟩

end descent

variable (k : Type*) [Field k] (K : Type*) [Field K] [Algebra k K]
  {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
  (R' : Type*) [CommRing R'] [IsDedekindDomain R'] [Algebra k R'] [Algebra R R'] [Algebra K R']
  [IsScalarTower k R R'] [IsScalarTower k K R'] [Algebra.IsPushout k K R R']

include k K

theorem algebraMap_injective : Function.Injective (algebraMap R R') := by
  haveI : Algebra.IsPushout k R K R' := Algebra.IsPushout.symm inferInstance
  have h : Function.Injective (algebraMap R (R ⊗[k] K)) :=
    Algebra.TensorProduct.includeLeft_injective (S := R) (algebraMap k K).injective
  have e : (algebraMap R R' : R → R') =
      Algebra.IsPushout.equiv k R K R' ∘ algebraMap R (R ⊗[k] K) := by
    ext r; exact ((Algebra.IsPushout.equiv k R K R').commutes r).symm
  rw [e]
  exact (Algebra.IsPushout.equiv k R K R').injective.comp h

/-- The places over `v`, as height-one primes, are the primes over `v`. -/
theorem image_places (v : HeightOneSpectrum R) :
    HeightOneSpectrum.asIdeal '' {w : HeightOneSpectrum R' | w.asIdeal.LiesOver v.asIdeal} =
      v.asIdeal.primesOver R' := by
  ext P
  constructor
  · rintro ⟨w, hw, rfl⟩; exact ⟨w.isPrime, hw⟩
  · rintro ⟨hP, hover⟩
    refine ⟨⟨P, hP, ?_⟩, hover, rfl⟩
    rintro rfl
    apply v.ne_bot
    rw [hover.over, Ideal.under_def, ← RingHom.ker_eq_comap_bot,
      (RingHom.injective_iff_ker_eq_bot _).1 (algebraMap_injective k K R')]

/-- Every place of `R'` lies over a place of `R`. -/
theorem exists_place_below [Algebra.IsAlgebraic k K] (w : HeightOneSpectrum R') :
    ∃! v : HeightOneSpectrum R, w.asIdeal.LiesOver v.asIdeal := by
  haveI : Algebra.IsIntegral R R' := Algebra.IsPushout.isIntegral k R K R'
  haveI := w.isPrime
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot w.ne_bot
  refine ⟨⟨w.asIdeal.under R, inferInstance,
    Ideal.comap_ne_bot_of_integral_mem hx0 hx (Algebra.IsIntegral.isIntegral x)⟩, ⟨rfl⟩, ?_⟩
  intro v hv
  exact HeightOneSpectrum.ext hv.over

section finiteField

variable [Finite k] [FiniteDimensional k K] (v : HeightOneSpectrum R)
  [Module.Finite k (R ⧸ v.asIdeal)]

/-- **A place of degree `d` splits into `gcd(d, r)` places** over a constant field extension of
degree `r` of a finite field. -/
theorem ncard_places :
    {w : HeightOneSpectrum R' | w.asIdeal.LiesOver v.asIdeal}.ncard =
      (primeDeg k v).gcd (Module.finrank k K) := by
  haveI := v.isMaximal
  rw [← Set.ncard_image_of_injective _ (f := HeightOneSpectrum.asIdeal)
    (fun _ _ h => HeightOneSpectrum.ext h), image_places k K R' v]
  exact ncard_primesOver k K R' v.asIdeal

/-- **The places over a place of degree `d` have degree `d / gcd(d, r)`.** -/
theorem primeDeg_of_liesOver {w : HeightOneSpectrum R'} (hw : w.asIdeal.LiesOver v.asIdeal) :
    primeDeg K w = primeDeg k v / (primeDeg k v).gcd (Module.finrank k K) := by
  haveI := v.isMaximal
  exact finrank_of_mem_primesOver k K R' v.asIdeal ⟨w.isPrime, hw⟩

/-- The rational places over a place of degree `d`: there are `d` of them if `d ∣ r`, and none
otherwise. -/
theorem ncard_rational_places :
    {w : HeightOneSpectrum R' | w.asIdeal.LiesOver v.asIdeal ∧ primeDeg K w = 1}.ncard =
      if primeDeg k v ∣ Module.finrank k K then primeDeg k v else 0 := by
  have hd : 1 ≤ primeDeg k v := one_le_primeDeg k v
  split_ifs with h
  · rw [← (Nat.gcd_eq_left h : (primeDeg k v).gcd (Module.finrank k K) = _),
      ← ncard_places k K R' v]
    congr 1
    ext w
    refine ⟨fun hw => hw.1, fun hw => ⟨hw, ?_⟩⟩
    rw [primeDeg_of_liesOver k K R' v hw, Nat.gcd_eq_left h, Nat.div_self hd]
  · convert Set.ncard_empty (HeightOneSpectrum R')
    rw [Set.eq_empty_iff_forall_notMem]
    rintro w ⟨hw, h1⟩
    rw [primeDeg_of_liesOver k K R' v hw] at h1
    have h2 := Nat.div_mul_cancel (Nat.gcd_dvd_left (primeDeg k v) (Module.finrank k K))
    rw [h1, one_mul] at h2
    exact h (h2 ▸ Nat.gcd_dvd_right _ _)

end finiteField

end ConstExt
