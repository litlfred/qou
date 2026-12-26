/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.KinematicInertiaDispersion
import MathlibExt.CategoricalPolyJets
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors

/-!
# QOU.Core.ConeDispersionUnique — the inertial mass determines a dispersion on the causal cone

`KinematicInertiaDispersion` defines the inertial mass of an energy–velocity series
`E ∈ R[[v]]` as its second velocity jet at rest, without reference to the holonomy mass, and the
causal-cone relation `(1 − k² v²) E² = E(0)²` with `k = 1/c_q = q − 1`. This file shows that on the
cone nothing but the rest energy is free, over any commutative ring in which `2` is regular:

* `ext_of_cone`: two series on the cone with the same regular rest energy are equal;
* `cone_inertia`: the inertial mass is `k² E(0)`; no hypothesis on the linear term is needed;
* `coneSeries`: if `k² = 4x`, the series `e ∑ₙ C(2n,n) xⁿ v²ⁿ` is on the cone, with rest energy `e`;
  if `2` is a unit there is always such an `x`;
* `existsUnique_of_inertia`: if moreover `k` is a unit, then for every regular `m` there is exactly
  one series on the cone with inertial mass `m`. Its rest energy is the `e` with `k² e = m`;
* `equivalence_iff_rest_energy` and `existsUnique_dispersion`: for a family of braid classes the
  inertial equivalence `m_in(β) = 𝔪(β)` says exactly that the rest energy is `𝔪(β) c_q²`, and for
  every regular `𝔪` exactly one dispersion map on the cone satisfies it.

So, for dispersions on the cone, the inertial equivalence and the relation "rest energy = `𝔪 c_q²`"
are one statement. If the rest energy is *defined* by this relation, the equivalence is a theorem.
What stays open is why the traced Lagrangian of a braid has a dispersion on the cone, and with this
rest energy.
-/

namespace QOU.Core.KinematicInertiaDispersion

open PowerSeries

variable {R : Type*} [CommRing R]

/-- A power series with regular constant term is regular. -/
theorem isRegular_of_constantCoeff {F : R⟦X⟧} (h : IsRegular (constantCoeff F)) : IsRegular F := by
  rw [isRegular_iff_mem_nonZeroDivisors] at h ⊢
  exact MvPowerSeries.mem_nonZeroDivisors_of_constantCoeff h

/-- On the cone a regular rest energy determines the series. -/
theorem ext_of_cone {k : R} {E F : R⟦X⟧} (h2 : IsRegular (2 : R))
    (hE : SatisfiesConeDispersion k E) (hF : SatisfiesConeDispersion k F)
    (h0 : constantCoeff E = constantCoeff F) (hreg : IsRegular (constantCoeff E)) : E = F := by
  have hu : IsRegular (1 - C (k ^ 2) * X ^ 2 : R⟦X⟧) :=
    isRegular_of_constantCoeff (by simpa using isRegular_one)
  have hsq : E ^ 2 = F ^ 2 := hu.left (by
    change _ * _ = _ * _
    rw [show _ = _ from hE, show _ = _ from hF, h0])
  have hs : IsRegular (E + F) := isRegular_of_constantCoeff (by
    rw [map_add, ← h0, ← two_mul]; exact h2.mul hreg)
  refine sub_eq_zero.1 (hs.left ?_)
  change (E + F) * (E - F) = (E + F) * 0
  linear_combination hsq

/-- On the cone there is no linear term. -/
theorem cone_linear_zero {k : R} {E : R⟦X⟧} (h2 : IsRegular (2 : R))
    (hE : SatisfiesConeDispersion k E) (hreg : IsRegular (constantCoeff E)) : coeff 1 E = 0 := by
  apply (h2.mul hreg).left
  change _ * _ = _ * _
  rw [mul_zero]; exact (coneDispersion_jet_identities hE).1

/-- **The inertial mass on the cone is `k² E(0)`.** -/
theorem cone_inertia {k : R} {E : R⟦X⟧} (h2 : IsRegular (2 : R))
    (hE : SatisfiesConeDispersion k E) (hreg : IsRegular (constantCoeff E)) :
    kinematicInertia E = k ^ 2 * constantCoeff E := by
  have h := (coneDispersion_jet_identities hE).2
  rw [cone_linear_zero h2 hE hreg] at h
  apply hreg.left
  change _ * _ = _ * _
  linear_combination h

/-- The central binomial series over any commutative ring. -/
noncomputable def binomSeries (R : Type*) [CommRing R] : R⟦X⟧ :=
  mk fun n => (n.centralBinom : R)

theorem map_binomSeries {S : Type*} [CommRing S] (f : R →+* S) :
    PowerSeries.map f (binomSeries R) = binomSeries S := by
  ext n; simp [binomSeries]

/-- `(1 − 4X) (∑ C(2n,n) Xⁿ)² = 1` over any commutative ring. -/
theorem binomSeries_sq : (1 - 4 * X : R⟦X⟧) * binomSeries R ^ 2 = 1 := by
  have hZ : (1 - 4 * X : ℤ⟦X⟧) * binomSeries ℤ ^ 2 = 1 := by
    apply PowerSeries.map_injective (Int.castRingHom ℚ) Int.cast_injective
    rw [map_mul, map_pow, map_binomSeries, map_sub, map_mul, map_X, map_one, map_ofNat]
    exact MathlibExt.CategoricalPolyJets.centralBinomSeries_sq_eq
  have := congrArg (PowerSeries.map (Int.castRingHom R)) hZ
  rwa [map_mul, map_pow, map_binomSeries, map_sub, map_mul, map_X, map_one, map_ofNat] at this

/-- The series `∑ aₙ X²ⁿ` made from `∑ aₙ Xⁿ`. -/
noncomputable def even (A : R⟦X⟧) : R⟦X⟧ :=
  mk fun n => if Even n then coeff (n / 2) A else 0

theorem coeff_even_two_mul (A : R⟦X⟧) (n : ℕ) : coeff (2 * n) (even A) = coeff n A := by
  simp [even]

theorem coeff_even_of_odd (A : R⟦X⟧) {n : ℕ} (h : ¬ Even n) : coeff n (even A) = 0 := by
  simp [even, h]

theorem even_mul (A B : R⟦X⟧) : even (A * B) = even A * even B := by
  ext n
  by_cases hn : Even n
  · obtain ⟨m, rfl⟩ := hn
    rw [← two_mul, coeff_even_two_mul, coeff_mul, coeff_mul]
    symm
    have hinj : Function.Injective fun p : ℕ × ℕ => (2 * p.1, 2 * p.2) := by
      rintro ⟨a, b⟩ ⟨c, d⟩ h
      simp only [Prod.mk.injEq] at h ⊢
      omega
    rw [← Finset.sum_subset (s₁ := (Finset.antidiagonal m).map ⟨_, hinj⟩), Finset.sum_map]
    · simp only [Function.Embedding.coeFn_mk, coeff_even_two_mul]
    · intro p hp
      simp only [Finset.mem_map, Finset.mem_antidiagonal, Function.Embedding.coeFn_mk] at hp ⊢
      obtain ⟨r, hr, rfl⟩ := hp
      simp only
      omega
    · rintro ⟨a, b⟩ hp hq
      simp only [Finset.mem_antidiagonal] at hp
      by_cases ha : Even a
      · exfalso
        obtain ⟨c, rfl⟩ := ha
        apply hq
        simp only [Finset.mem_map, Finset.mem_antidiagonal, Function.Embedding.coeFn_mk]
        exact ⟨(c, m - c), by simp only; omega, by simp only [Prod.mk.injEq]; omega⟩
      · rw [coeff_even_of_odd A ha, zero_mul]
  · rw [coeff_even_of_odd _ hn, coeff_mul]
    symm
    apply Finset.sum_eq_zero
    rintro ⟨a, b⟩ hp
    simp only [Finset.mem_antidiagonal] at hp
    by_cases ha : Even a
    · rw [coeff_even_of_odd B (n := b) (fun hb => hn (hp ▸ ha.add hb)), mul_zero]
    · rw [coeff_even_of_odd A ha, zero_mul]

theorem even_cone (x : R) : even (1 - 4 * (C x * X) : R⟦X⟧) = 1 - C (4 * x) * X ^ 2 := by
  have h4 : (4 : R⟦X⟧) = C (4 : R) := (map_ofNat C 4).symm
  ext n
  by_cases hn : Even n
  · obtain ⟨m, rfl⟩ := hn
    rw [← two_mul, coeff_even_two_mul, h4, ← mul_assoc, ← map_mul, map_sub, map_sub, coeff_C_mul,
      coeff_C_mul, coeff_X, coeff_X_pow, coeff_one, coeff_one]
    have e1 : 2 * m = 0 ↔ m = 0 := by omega
    have e2 : 2 * m = 2 ↔ m = 1 := by omega
    simp only [e1, e2]
  · have e1 : n ≠ 0 := by rintro rfl; exact hn (by decide)
    have e2 : n ≠ 2 := by rintro rfl; exact hn (by decide)
    rw [coeff_even_of_odd _ hn, map_sub, coeff_C_mul, coeff_X_pow, coeff_one, if_neg e1, if_neg e2,
      mul_zero, sub_zero]

/-- The dispersion on the cone with rest energy `e`: `e ∑ C(2n,n) xⁿ v²ⁿ`. -/
noncomputable def coneSeries (x e : R) : R⟦X⟧ :=
  C e * even (rescale x (binomSeries R))

theorem coneSeries_rest (x e : R) : constantCoeff (coneSeries x e) = e := by
  rw [coneSeries, map_mul, ← coeff_zero_eq_constantCoeff_apply (even _), ← mul_zero 2,
    coeff_even_two_mul, coeff_rescale]
  simp [binomSeries]

theorem coneSeries_cone {k x : R} (hx : k ^ 2 = 4 * x) (e : R) :
    SatisfiesConeDispersion k (coneSeries x e) := by
  have h := congrArg (fun A => even (rescale x A)) (binomSeries_sq (R := R))
  have h1 : even (1 : R⟦X⟧) = 1 := by
    have := even_cone (0 : R)
    simpa using this
  simp only [map_mul, map_pow, map_sub, map_one, map_ofNat, rescale_X] at h
  rw [even_mul, even_cone, pow_two (rescale x _), even_mul, h1] at h
  unfold SatisfiesConeDispersion
  rw [coneSeries_rest, hx, coneSeries, map_pow]
  linear_combination (C e) ^ 2 * h

/-- **Exactly one dispersion on the cone has a given inertial mass.** -/
theorem existsUnique_of_inertia {k m : R} (h2 : IsUnit (2 : R)) (hk : IsUnit k) (hm : IsRegular m) :
    ∃! E : R⟦X⟧, SatisfiesConeDispersion k E ∧ IsRegular (constantCoeff E) ∧
      kinematicInertia E = m := by
  obtain ⟨t, ht⟩ := h2
  obtain ⟨c, hc⟩ := hk
  set x : R := (↑t⁻¹ * k) ^ 2
  have hx : k ^ 2 = 4 * x := by
    have e : (2 : R) * ↑t⁻¹ = 1 := by rw [← ht]; exact t.mul_inv
    simp only [x]
    linear_combination (-(2 * ↑t⁻¹ + 1) * k ^ 2) * e
  set e : R := ↑(c⁻¹ ^ 2) * m
  have he : k ^ 2 * e = m := by
    rw [← hc, ← Units.val_pow_eq_pow_val, ← mul_assoc, ← Units.val_mul, ← mul_pow, mul_inv_cancel,
      one_pow, Units.val_one, one_mul]
  have hreg : IsRegular e := ((c⁻¹ ^ 2).isUnit.isRegular).mul hm
  have h2' : IsRegular (2 : R) := ht ▸ t.isUnit.isRegular
  refine ⟨coneSeries x e, ⟨coneSeries_cone hx e, by rwa [coneSeries_rest], ?_⟩, ?_⟩
  · rw [cone_inertia h2' (coneSeries_cone hx e) (by rwa [coneSeries_rest]), coneSeries_rest, he]
  · rintro F ⟨hF, hFr, hFm⟩
    refine ext_of_cone h2' hF (coneSeries_cone hx e) ?_ hFr
    rw [cone_inertia h2' hF hFr] at hFm
    rw [coneSeries_rest]
    apply ((hc ▸ c.isUnit : IsUnit k).pow 2).isRegular.left
    change _ * _ = _ * _
    rw [hFm, he]

/-- **The inertial equivalence is the relation between rest energy and mass.** Here `c` is the
causal speed, `(q − 1) c = 1`. -/
theorem equivalence_iff_rest_energy {B : Type*} {q c : R} (hc : (q - 1) * c = 1)
    (h2 : IsRegular (2 : R)) (E : B → R⟦X⟧) (mHol : B → R)
    (hE : ∀ β, SatisfiesCausalConeDispersion q (E β))
    (hreg : ∀ β, IsRegular (constantCoeff (E β))) :
    BraidKinematicInertialEquivalence B E mHol ↔
      ∀ β, constantCoeff (E β) = mHol β * c ^ 2 := by
  have key : ∀ β, kinematicInertia (E β) = (q - 1) ^ 2 * constantCoeff (E β) :=
    fun β => cone_inertia h2 (hE β) (hreg β)
  have h1 : (q - 1) ^ 2 * c ^ 2 = 1 := by rw [← mul_pow, hc, one_pow]
  constructor
  · intro h β
    rw [← h.kinematic_eq_holonomy β, key β]
    linear_combination (-constantCoeff (E β)) * h1
  · intro h
    refine ⟨fun β => ?_⟩
    rw [key β, h β]
    linear_combination mHol β * h1

/-- **Every regular mass function has exactly one dispersion map on the cone for which the inertial
equivalence holds.** -/
theorem existsUnique_dispersion {B : Type*} {q : R} (hq : IsUnit (q - 1)) (h2 : IsUnit (2 : R))
    (mHol : B → R) (hm : ∀ β, IsRegular (mHol β)) :
    ∃! E : B → R⟦X⟧, (∀ β, SatisfiesCausalConeDispersion q (E β) ∧
      IsRegular (constantCoeff (E β))) ∧ BraidKinematicInertialEquivalence B E mHol := by
  have hx := fun β => existsUnique_of_inertia h2 hq (hm β)
  choose E hE hU using hx
  refine ⟨E, ⟨fun β => ⟨(hE β).1, (hE β).2.1⟩, ⟨fun β => (hE β).2.2⟩⟩, ?_⟩
  rintro F ⟨hF, hFm⟩
  funext β
  exact hU β (F β) ⟨(hF β).1, (hF β).2, hFm.kinematic_eq_holonomy β⟩

end QOU.Core.KinematicInertiaDispersion
