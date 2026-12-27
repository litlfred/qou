import MathlibExt.PlaneConfiguration
import Mathlib.Algebra.Polynomial.Roots

/-!
# Rings with many units

A commutative ring `R` has many units if for every finite set of linear forms on `Rᴺ`, each of which takes the
value `1`, there is a vector on which all of them take a unit as value.

* `ManyUnits`: this condition. It holds for rings with finitely many maximal ideals and infinite residue
  fields: infinite fields, and local rings with an infinite residue field.
* `ManyUnits.exists_units`: there are units `a_1, …, a_m` of which all nonempty partial sums are units.

Reference: Yu. P. Nesterenko and A. A. Suslin (1990), *Homology of the general linear group over a local ring,
and Milnor's K-theory*, Math. USSR-Izv. 34, 121-145.
-/

/-- For every finite set of linear forms on `Rᴺ`, each with the value `1`, there is a vector on which all of
them take a unit as value. -/
class ManyUnits (R : Type*) [CommRing R] : Prop where
  exists_isUnit {N : ℕ} {s : Set ((Fin N → R) →ₗ[R] R)} (hf : s.Finite) (hs : ∀ φ ∈ s, ∃ u, φ u = 1) :
    ∃ v, ∀ φ ∈ s, IsUnit (φ v)

namespace ManyUnits

variable {R : Type*} [CommRing R]

/-- Over an infinite domain a vector on the curve `(1, t, t², …)` avoids the zeros of finitely many nonzero
linear forms, given by their coefficients. -/
theorem exists_avoid {F : Type*} [CommRing F] [IsDomain F] [Infinite F] {N : ℕ} {s : Set (Fin N → F)} (hf : s.Finite)
    (hs : ∀ c ∈ s, c ≠ 0) : ∃ v : Fin N → F, ∀ c ∈ s, ∑ i, c i * v i ≠ 0 := by
  let p (c : Fin N → F) : Polynomial F := ∑ i : Fin N, Polynomial.monomial (i : ℕ) (c i)
  have hp (c : Fin N → F) (hc : c ≠ 0) : p c ≠ 0 := fun h => hc (funext fun i => by
    have h' := congrArg (Polynomial.coeff · (i : ℕ)) h
    simp only [p, Polynomial.finset_sum_coeff, Polynomial.coeff_monomial, Polynomial.coeff_zero] at h'
    rw [Finset.sum_eq_single i (fun j _ hj => if_neg fun h => hj (Fin.ext h))
      (fun h => absurd (Finset.mem_univ i) h), if_pos rfl] at h'
    exact h')
  obtain ⟨t, ht⟩ := (hf.biUnion fun c hc => (p c).finite_setOf_isRoot (hp c (hs c hc))).exists_notMem
  refine ⟨fun i => t ^ (i : ℕ), fun c hc h => ht (Set.mem_iUnion₂.2 ⟨c, hc, ?_⟩)⟩
  change Polynomial.eval t (∑ i : Fin N, Polynomial.monomial (i : ℕ) (c i)) = 0
  rw [Polynomial.eval_finset_sum, ← h]
  exact Finset.sum_congr rfl fun i _ => Polynomial.eval_monomial

/-- **Rings with finitely many maximal ideals and infinite residue fields** have many units. -/
instance [Finite (MaximalSpectrum R)] [∀ m : MaximalSpectrum R, Infinite (R ⧸ m.asIdeal)] : ManyUnits R where
  exists_isUnit {N s} hf hs := by
    have hφ (φ : (Fin N → R) →ₗ[R] R) (v : Fin N → R) : φ v = ∑ i, φ (Pi.single i 1) * v i := by
      refine (φ.pi_apply_eq_sum_univ v).trans (Finset.sum_congr rfl fun i _ => ?_)
      rw [smul_eq_mul, mul_comm]
      congr 2
      funext j
      simp [Pi.single_apply, eq_comm]
    have h (m : MaximalSpectrum R) : ∃ v : Fin N → R, ∀ φ ∈ s, φ v ∉ m.asIdeal := by
      have := m.isMaximal
      have := Ideal.Quotient.isDomain m.asIdeal
      let π := Ideal.Quotient.mk m.asIdeal
      obtain ⟨w, hw⟩ := exists_avoid (hf.image fun φ i => π (φ (Pi.single i 1))) (by
        rintro _ ⟨φ, h, rfl⟩ h₀
        obtain ⟨u, hu⟩ := hs φ h
        have h₁ : π (φ u) = 0 := by
          rw [hφ φ u, map_sum]
          refine Finset.sum_eq_zero fun i _ => ?_
          rw [map_mul, show π (φ (Pi.single i 1)) = 0 from congrFun h₀ i, zero_mul]
        rw [hu, map_one] at h₁
        exact one_ne_zero h₁)
      choose v hv using fun i => Ideal.Quotient.mk_surjective (I := m.asIdeal) (w i)
      refine ⟨v, fun φ h h₀ => hw _ ⟨φ, h, rfl⟩ ?_⟩
      have h₁ : π (φ v) = 0 := Ideal.Quotient.eq_zero_iff_mem.2 h₀
      rw [hφ φ v, map_sum] at h₁
      rw [← h₁]
      exact Finset.sum_congr rfl fun i _ => by rw [map_mul, ← hv i]
    choose t ht using h
    have hr (i : Fin N) := Ideal.exists_forall_sub_mem_ideal
      (I := fun m : MaximalSpectrum R => m.asIdeal) (fun m m' h =>
        have := m.isMaximal
        have := m'.isMaximal
        Ideal.isCoprime_of_isMaximal (fun h' => h (MaximalSpectrum.ext h'))) fun m => t m i
    choose r hr using hr
    refine ⟨r, fun φ h => ?_⟩
    by_contra h'
    obtain ⟨m, hm, h'⟩ := exists_max_ideal_of_mem_nonunits h'
    refine ht ⟨m, hm⟩ φ h ?_
    have h₁ : φ (t ⟨m, hm⟩) = φ r - φ (r - t ⟨m, hm⟩) := by rw [map_sub, sub_sub_cancel]
    rw [h₁]
    refine sub_mem h' ?_
    rw [hφ φ]
    exact Ideal.sum_mem _ fun i _ => Ideal.mul_mem_left _ _ (hr i ⟨m, hm⟩)

variable [ManyUnits R]

/-- There are units of which all nonempty partial sums are units. -/
theorem exists_units (R : Type*) [CommRing R] [ManyUnits R] (m : ℕ) : ∃ a : Fin m → R, ∀ ε : Fin m → Bool,
    (∃ i, ε i = true) → IsUnit (∑ i, if ε i then a i else 0) := by
  let φ (ε : Fin m → Bool) : (Fin m → R) →ₗ[R] R := ∑ i, if ε i then LinearMap.proj i else 0
  have hφ (ε v) : φ ε v = ∑ i, if ε i then v i else 0 := by
    rw [LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun i _ => by split_ifs <;> rfl
  obtain ⟨a, ha⟩ := exists_isUnit (R := R) (s := φ '' {ε | ∃ i, ε i = true}) (Set.toFinite _) (by
    rintro _ ⟨ε, ⟨i, hi⟩, rfl⟩
    refine ⟨Pi.single i 1, ?_⟩
    rw [hφ, Finset.sum_eq_single i (fun j _ hj => by rw [Pi.single_eq_of_ne hj, ite_self])
      (fun h => absurd (Finset.mem_univ i) h), hi, if_pos rfl, Pi.single_eq_same])
  exact ⟨a, fun ε hε => hφ ε a ▸ ha _ ⟨ε, hε, rfl⟩⟩

open MathlibExt.PlaneConfiguration in
/-- A ring with many units has general position in the plane. -/
instance (priority := 100) : HasGeneralPosition R where
  exists_isBasis {s} hf hs := by
    let φ (u : Fin 2 → R) : (Fin 2 → R) →ₗ[R] R := u 1 • LinearMap.proj 0 - u 0 • LinearMap.proj 1
    have hφ (u v) : φ u v = area v u := by
      change u 1 * v 0 - u 0 * v 1 = v 0 * u 1 - v 1 * u 0
      ring
    obtain ⟨v, hv⟩ := exists_isUnit (R := R) (s := φ '' insert ![0, 1] s) ((hf.insert _).image _) (by
      rintro _ ⟨u, hu, rfl⟩
      have : u ∈ unimodular R := by
        rcases hu with rfl | hu
        · exact ⟨![1, 0], by simp [IsBasis, area]⟩
        · exact hs u hu
      obtain ⟨w, c, hc⟩ := this
      refine ⟨-(((c⁻¹ : Rˣ) : R) • w), ?_⟩
      rw [map_neg, map_smul, hφ, smul_eq_mul, ← mul_neg]
      have : -area w u = area u w := by simp only [area]; ring
      rw [this, ← hc, Units.inv_mul])
    have h (u) (hu : u ∈ insert ![0, 1] s) : IsBasis v u := by
      rw [IsBasis, ← hφ]
      exact hv _ ⟨u, hu, rfl⟩
    exact ⟨v, ⟨_, h _ (Set.mem_insert _ _)⟩, fun u hu => h u (Set.mem_insert_of_mem _ hu)⟩

end ManyUnits
