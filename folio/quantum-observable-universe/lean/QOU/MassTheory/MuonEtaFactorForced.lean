import QOU.MassTheory.MuonPoleFromVacuumRing
import Mathlib.RingTheory.PowerSeries.Expand
import Mathlib.RingTheory.PowerSeries.Order
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Tactic.LinearCombination

/-!
# The muon's eta factor is not a separate choice

One row of the scorecard divides the muon law `ħ² · m = m_R` by `1 + E`, with `E = √(2ħ/(π√3)) · η(p)`, `ħ = 1 − p`,
`p = q⁻¹` (`MuonKoszulEtaDressingPremise`). This file decides what is free about that factor, for any `E`.

* `factor_mul_eq_zero`, `factor_eq_zero`: the double pole `ħ²` is proved from a mass that is additive on the resolution
  of the vacuum ring (`pole_of_resolution`). For such a mass the factor is `1`: `E · m_R = 0`, so `E = 0` once `m_R`
  is a unit. This holds at every value of `q`.
* `factored_iff_undressed`: if the undressed mass is allowed to change, the factor is that change and nothing more. The law
  with the factor and undressed mass `m_R` is the law without it, with the undressed mass divided by `1 + E`.
* `exists_model`: both versions have models, with the same letter weight and the same resolution. They differ only in
  the undressed mass. So the earlier premises do not fix it at a single value of `q`.
* `no_series_with_root_factor`: as a function of `q` the change is not possible either, if masses count words, that is, if they
  are power series in `p`. The factor `E` has a power `E ^ k`, `k ≥ 2`, that starts in degree one
  (`k = 24` for the eta function), and then `(1 + E) · N = F` has no solution in nonzero power series `N` and series `F`.
* `no_series_with_eta_factor`: the case of the eta function, with the factor as it is stated in the premise. `eta_model`
  shows that its hypotheses on the eta function can be met.

So a mass that counts words admits no eta factor, and at one value of `q` the factor is part of the choice of the undressed
muon mass. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MuonEtaFactorForced

open QOU.MassTheory.MuonPoleFromVacuumRing
open PowerSeries

section Pointwise

variable {M S : Type*} [AddCommGroup M] [CommRing S]

/-- **An additive mass leaves no room for a factor.** `A` is the dressed state, `R` the undressed one, `K` the states with at
least one letter, and `s` adds a letter. -/
theorem factor_mul_eq_zero (s : M →+ M) (m : M →+ S) {p e : S} (hs : ∀ x, m (s x) = p * m x)
    {A K R : M} (hA : A = K + R) (hK : (2 : ℤ) • s A = s (s A) + K)
    (hE : (1 + e) * (1 - p) ^ 2 * m A = m R) : e * m R = 0 := by
  have h := pole_of_resolution s m hs hA hK
  push_cast at h
  linear_combination hE - (1 + e) * h

theorem factor_eq_zero (s : M →+ M) (m : M →+ S) {p e : S} (hs : ∀ x, m (s x) = p * m x)
    {A K R : M} (hA : A = K + R) (hK : (2 : ℤ) • s A = s (s A) + K)
    (hE : (1 + e) * (1 - p) ^ 2 * m A = m R) (hR : IsUnit (m R)) : e = 0 :=
  hR.mul_left_eq_zero.mp (factor_mul_eq_zero s m hs hA hK hE)

/-- **The factor is a change of the undressed mass.** -/
theorem factored_iff_undressed {p e u mA mR : S} (hu : (1 + e) * u = 1) :
    (1 + e) * (1 - p) ^ 2 * mA = mR ↔ (1 - p) ^ 2 * mA = u * mR :=
  ⟨fun h => by linear_combination u * h - (1 - p) ^ 2 * mA * hu,
   fun h => by linear_combination (1 + e) * h + mR * hu⟩

/-- **Two models that differ only in the undressed mass.** For every `c` there is an additive mass on a resolution of the
required form, with letter weight `p`, in which the undressed state has mass `c`. Take `c = v` and `c = u · v`. -/
theorem exists_model {p h : S} (hh : (1 - p) ^ 2 * h = 1) (c : S) :
    ∃ (s : S →+ S) (m : S →+ S) (A K R : S), (∀ x, m (s x) = p * m x) ∧ A = K + R ∧
      (2 : ℤ) • s A = s (s A) + K ∧ m R = c ∧ m A = h * c := by
  refine ⟨AddMonoidHom.mulLeft p, AddMonoidHom.id S, h * c, h * c - c, c, fun _ => rfl, by ring, ?_, rfl, rfl⟩
  simp only [AddMonoidHom.coe_mulLeft, zsmul_eq_mul]
  push_cast
  linear_combination -c * hh

end Pointwise

section Series

variable {R S : Type*} [CommRing R] [IsDomain R] [CommRing S]

omit [IsDomain R] in
theorem order_eq_zero_of_constantCoeff {u : R⟦X⟧} (hu : constantCoeff u ≠ 0) : u.order = 0 := by
  by_contra h
  exact hu (order_ne_zero_iff_constCoeff_eq_zero.mp h)

/-- **No series of word counts carries a factor with a root in it.** Let `φ` embed the power series in `p = X` in a ring `S`
that may contain roots of `p`. If `a · E ^ k = p · u` with `a(0), u(0) ≠ 0` and `k ≥ 2`, then no series `N ≠ 0` becomes a series
after multiplication by `1 + E`. Here `N` is the mass with the factor, and `F` is its undressed mass divided by `(1 − p)²`. -/
theorem no_series_with_root_factor (φ : R⟦X⟧ →+* S) (hφ : Function.Injective φ) {E : S} {a u : R⟦X⟧} {k : ℕ}
    (hk : 2 ≤ k) (ha : constantCoeff a ≠ 0) (hu : constantCoeff u ≠ 0) (hE : φ a * E ^ k = φ (X * u))
    {N F : R⟦X⟧} (hN : N ≠ 0) : (1 + E) * φ N ≠ φ F := by
  intro h
  have h1 : E * φ N = φ (F - N) := by rw [map_sub, ← h]; ring
  have h2 : X * u * N ^ k = a * (F - N) ^ k := hφ <| by
    rw [map_mul, ← hE, map_mul, map_pow, map_pow, ← h1]; ring
  have hu0 : u ≠ 0 := fun h0 => hu (by rw [h0, map_zero])
  have ha0 : a ≠ 0 := fun h0 => ha (by rw [h0, map_zero])
  have hd : F - N ≠ 0 := fun h0 => by
    rw [h0, zero_pow (by omega), mul_zero] at h2
    exact mul_ne_zero (mul_ne_zero X_ne_zero hu0) (pow_ne_zero _ hN) h2
  have h3 := congrArg PowerSeries.order h2
  rw [order_mul, order_mul, order_mul, order_pow, order_pow, order_X, order_eq_zero_of_constantCoeff hu,
    order_eq_zero_of_constantCoeff ha, add_zero, zero_add] at h3
  obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.mp (order_eq_top.not.mpr hN)
  obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp (order_eq_top.not.mpr hd)
  rw [← hm, ← hn, nsmul_eq_mul, nsmul_eq_mul] at h3
  have h4 : 1 + k * m = k * n := by exact_mod_cast h3
  have h5 : k ∣ 1 := (Nat.dvd_add_left ⟨m, rfl⟩).mp ⟨n, h4⟩
  exact absurd (Nat.le_of_dvd one_pos h5) (by omega)

/-- **The eta function.** `η ^ 24 = p · v` with `v = ∏ (1 − pⁿ)²⁴`, so `v(0) = 1`; and `a · E² = b · (1 − p) · η²`, which is
the square of `E = √(2ħ/(π√3)) · η(p)` for `a = π√3`, `b = 2`. -/
theorem no_series_with_eta_factor (φ : R⟦X⟧ →+* S) (hφ : Function.Injective φ) {E η : S} {a b : R} {v : R⟦X⟧}
    (ha : a ≠ 0) (hb : b ≠ 0) (hv : constantCoeff v = 1) (hη : η ^ 24 = φ (X * v))
    (hE : φ (C a) * E ^ 2 = φ (C b * (1 - X)) * η ^ 2) {N F : R⟦X⟧} (hN : N ≠ 0) : (1 + E) * φ N ≠ φ F := by
  refine no_series_with_root_factor φ hφ (k := 24) (a := C a ^ 12) (u := (C b * (1 - X)) ^ 12 * v) (by norm_num)
    (by simpa using ha) (by simpa [hv] using hb) ?_ hN
  have h : (φ (C a) * E ^ 2) ^ 12 = (φ (C b * (1 - X)) * η ^ 2) ^ 12 := by rw [hE]
  calc φ (C a ^ 12) * E ^ 24 = (φ (C a) * E ^ 2) ^ 12 := by rw [map_pow]; ring
    _ = φ (C b * (1 - X)) ^ 12 * η ^ 24 := by rw [h]; ring
    _ = φ (X * ((C b * (1 - X)) ^ 12 * v)) := by rw [hη, ← map_pow, ← map_mul]; congr 1; ring

omit [IsDomain R] in
/-- The hypotheses on `φ` and `η` hold for `S = R⟦Y⟧` with `p = Y²⁴`: the map is injective, and `η = Y · w(Y²⁴)` has
`η ^ 24 = p · w(p) ^ 24`. The eta function is the case `w = ∏ (1 − pⁿ)`. -/
theorem eta_model (w : R⟦X⟧) :
    Function.Injective (expand (R := R) 24 (by norm_num)) ∧
      (X * expand 24 (by norm_num) w) ^ 24 = expand 24 (by norm_num) (X * w ^ 24) := by
  refine ⟨fun f g h => PowerSeries.ext fun n => ?_, by rw [map_mul, map_pow, expand_X, mul_pow]⟩
  rw [← coeff_expand_mul 24 (by norm_num) f n, ← coeff_expand_mul 24 (by norm_num) g n, h]

end Series

end QOU.MassTheory.MuonEtaFactorForced
