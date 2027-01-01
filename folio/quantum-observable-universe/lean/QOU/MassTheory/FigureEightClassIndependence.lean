import QOU.MassTheory.PreBlochSymmetry
import QOU.MassTheory.LeptonBundleNahmTauR6L
import Mathlib.RingTheory.AdjoinRoot

/-!
# The figure-eight class is not a multiple of the classes of `R⁴L` and `R⁶L`

A ring map carries shapes to shapes, so it acts on the pre-Bloch group (`mapP`). Let `ω² - ω + 1 = 0`, and let
`τ` be a ring map with `τ ω = 1 - ω`. It turns the figure-eight class `2[ω]` into its negative, up to
two-torsion. A class that `τ` fixes cannot do that.

* `two_nsmul_fig8Class_of_fixed`: if `n · 2[ω] = m · c` and `τ` fixes `c`, then `2n · 2[ω] = 0`.
* `mu_relation`, `tau_relation`: this applies to the classes of `R⁴L` and `R⁶L`, whose shapes are
  polynomials in one number `s` with `τ s = s`.
* `conjW`: such a `τ` exists on `L[ω]` for every commutative ring `L` that contains `s`.

* `independent_of_base`: if `2[ω]` has infinite order over `L[ω]`, no nonzero multiple of it is the image of a class of `L`.
  This needs no list of gluing equations.
* `mu_independent`, `tau_independent`: if `2[ω]` has infinite order in the pre-Bloch group of `L[ω]`, then a relation
  `n · 2[ω] = m · c` with the class `c` of `R⁴L` or `R⁶L` has `n = 0`.

That `2[ω]` has infinite order is the one archimedean step. By `infinite_order_of_map` it is enough to know it at one value of `ω`.
`QOU.Transcendental.MassTheory.FigureEightClassIndependence` takes the sixth root of unity in `ℂ`.
-/

namespace QOU.Archimedean.FigureEightClassIndependence

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
  QOU.Archimedean.PreBlochSymmetry QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.SubstantiveFillers
  QOU.Archimedean.TriangulationBlochClass

set_option autoImplicit false
set_option linter.unusedSectionVars false

noncomputable section

variable {F K : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] [CommRing K] [Nontrivial K]
  [DecidableEq K]

/-! ### Ring maps act on the pre-Bloch group -/

/-- A ring map on the free group (`PreBlochRingEquivMap` has the case of an isomorphism): `[z] ↦ [φ z]`. -/
def mapG (φ : F →+* K) : PreBlochGroup F →+ PreBlochGroup K :=
  FreeAbelianGroup.lift fun z => gen (φ z.1)

theorem mapG_gen (φ : F →+* K) {z : F} (h0 : IsUnit z) (h1 : IsUnit (1 - z)) :
    mapG φ (gen z) = gen (φ z) := by
  rw [gen, dite_eq_left ⟨h0, h1⟩]
  exact FreeAbelianGroup.lift_apply_of _ _

theorem map_inverse (φ : F →+* K) {z : F} (h : IsUnit z) :
    φ (Ring.inverse z) = Ring.inverse (φ z) := by
  obtain ⟨v, rfl⟩ := h
  rw [Ring.inverse_unit, show φ (v : F) = (Units.map φ.toMonoidHom v : Kˣ) from rfl, Ring.inverse_unit]
  rfl

theorem mapG_fiveRel (φ : F →+* K) {x y : F} (h : Admissible x y) :
    mapG φ (fiveRel x y) = fiveRel (φ x) (φ y) ∧ Admissible (φ x) (φ y) := by
  have ha := fiveArgs_admissible h
  obtain ⟨hx, hx1, hy, hy1, hxy⟩ := h
  have hyi : IsUnit (1 - Ring.inverse y) := by
    have e : 1 - Ring.inverse y = -(1 - y) * Ring.inverse y := by
      linear_combination -Ring.mul_inverse_cancel y hy
    rw [e]
    exact hy1.neg.mul (IsUnit.of_mul_eq_one_right _ (Ring.mul_inverse_cancel y hy))
  refine ⟨?_, ?_⟩
  · simp only [fiveRel, map_add, map_sub]
    rw [mapG_gen φ hx hx1, mapG_gen φ hy hy1, mapG_gen φ ha.1.1 ha.1.2, mapG_gen φ ha.2.1.1 ha.2.1.2,
      mapG_gen φ ha.2.2.1 ha.2.2.2]
    simp only [map_mul, map_sub, map_one, map_inverse φ hx, map_inverse φ hy1, map_inverse φ hyi,
      map_inverse φ hy]
  · refine ⟨hx.map φ, ?_, hy.map φ, ?_, ?_⟩
    · simpa using hx1.map φ
    · simpa using hy1.map φ
    · simpa using hxy.map φ

/-- **A ring map acts on the pre-Bloch group.** -/
def mapP (φ : F →+* K) : PreBloch F →+ PreBloch K :=
  QuotientAddGroup.map _ _ (mapG φ) <| by
    rw [pentagonSubgroup, AddSubgroup.closure_le]
    rintro r ⟨x, y, h, rfl⟩
    obtain ⟨e, h'⟩ := mapG_fiveRel φ h
    change mapG φ (fiveRel x y) ∈ pentagonSubgroup K
    rw [e]
    exact AddSubgroup.subset_closure ⟨_, _, h', rfl⟩

theorem mapP_cls (φ : F →+* K) {z : F} (h0 : IsUnit z) (h1 : IsUnit (1 - z)) :
    mapP φ (cls z) = cls (φ z) := congrArg _ (mapG_gen φ h0 h1)

theorem mapP_fig8Class (φ : F →+* K) {ω : F} (h : ω ^ 2 - ω + 1 = 0) :
    mapP φ (fig8Class ω) = fig8Class (φ ω) := by
  obtain ⟨h0, h1, -⟩ := phi6_facts h
  rw [fig8Class, map_nsmul]; exact congrArg _ (mapP_cls φ h0 h1)

/-- A ring map carries a finite sum of symbols to the sum of the images. -/
theorem mapP_mk_sum (φ : F →+* K) {ι : Type*} [Fintype ι] (w : ι → Fˣ) (h1 : ∀ i, IsUnit (1 - (w i : F))) :
    mapP φ (QuotientAddGroup.mk (∑ i, gen (w i : F))) = QuotientAddGroup.mk (∑ i, gen (φ (w i))) := by
  change (QuotientAddGroup.mk (mapG φ (∑ i, gen (w i : F))) : PreBloch K) = _
  rw [map_sum]
  exact congrArg _ (Finset.sum_congr rfl fun i _ => mapG_gen φ (w i).isUnit (h1 i))

/-- A ring map that fixes the image of `F` fixes the classes that come from `F`. -/
theorem mapP_mapP_of_fixed (φ : F →+* K) (ψ : K →+* K) (h : ∀ z, ψ (φ z) = φ z) (c : PreBloch F) :
    mapP ψ (mapP φ c) = mapP φ c := by
  obtain ⟨a, rfl⟩ := QuotientAddGroup.mk_surjective c
  change (QuotientAddGroup.mk (mapG ψ (mapG φ a)) : PreBloch K) = QuotientAddGroup.mk (mapG φ a)
  congr 1
  suffices h' : (mapG ψ).comp (mapG φ) = mapG φ from DFunLike.congr_fun h' a
  apply FreeAbelianGroup.lift_ext
  intro z
  change mapG ψ (mapG φ (FreeAbelianGroup.of z)) = mapG φ (FreeAbelianGroup.of z)
  simp only [mapG, FreeAbelianGroup.lift_apply_of]
  by_cases hu : IsUnit (φ z.1) ∧ IsUnit (1 - φ z.1)
  · exact (mapG_gen ψ hu.1 hu.2).trans (by rw [h])
  · rw [gen, dite_eq_right hu, map_zero]

/-! ### The involution `ω ↦ 1 - ω` -/

/-- `2[ω]` and `2[1 - ω]` are opposite, when `2` and `3` are units. -/
theorem fig8Class_one_sub {ω : F} (h : ω ^ 2 - ω + 1 = 0) (h2 : IsUnit (2 : F)) (h3 : IsUnit (3 : F)) :
    fig8Class (1 - ω) = -fig8Class ω := by
  have h4 : IsUnit (1 - 2 * ω) :=
    isUnit_of_mul_isUnit_left (y := 1 - 2 * ω) (by
      rw [show (1 - 2 * ω) * (1 - 2 * ω) = -3 by linear_combination 4 * h]; exact h3.neg)
  have h5 := two_smul_reflSum_of_phi6 h h2 (by norm_num) h4
  rw [reflSum, smul_add] at h5
  exact eq_neg_of_add_eq_zero_right h5

/-- **A class fixed by `ω ↦ 1 - ω` is not a multiple of the figure-eight class**, except through torsion. -/
theorem two_nsmul_fig8Class_of_fixed (τ : F →+* F) {ω : F} (h : ω ^ 2 - ω + 1 = 0) (hτ : τ ω = 1 - ω)
    (h2 : IsUnit (2 : F)) (h3 : IsUnit (3 : F)) {c : PreBloch F} (hc : mapP τ c = c) {n m : ℤ}
    (e : n • fig8Class ω = m • c) : (2 * n) • fig8Class ω = 0 := by
  have e' := congrArg (mapP τ) e
  rw [map_zsmul, map_zsmul, hc, mapP_fig8Class τ h, hτ, fig8Class_one_sub h h2 h3, ← e, smul_neg] at e'
  rw [mul_comm, mul_zsmul, two_zsmul, smul_add]
  nth_rewrite 1 [← e']
  exact neg_add_cancel _

/-- **Infinite order passes back along a ring map.** If `φ : F → K` carries `ω` to `ζ` and no multiple of `2[ζ]` vanishes, then no
multiple of `2[ω]` vanishes. -/
theorem infinite_order_of_map (φ : F →+* K) {ω : F} {ζ : K} (h : ω ^ 2 - ω + 1 = 0) (hφ : φ ω = ζ)
    (hinf : ∀ k : ℕ, k ≠ 0 → k • fig8Class ζ ≠ 0) (k : ℤ) (e : k • fig8Class ω = 0) : k = 0 := by
  have e1 := congrArg (mapP φ) e
  rw [map_zsmul, map_zero, mapP_fig8Class φ h, hφ] at e1
  by_contra hk
  refine hinf _ (Int.natAbs_ne_zero.2 hk) ?_
  rcases Int.natAbs_eq k with h5 | h5
  · rw [h5, natCast_zsmul] at e1; exact e1
  · rw [h5, neg_smul, natCast_zsmul, neg_eq_zero] at e1; exact e1

/-! ### The classes of `R⁴L` and `R⁶L` -/

theorem mapP_muClass [Invertible (2 : F)] (τ : F →+* F) {s : F} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0)
    (hτ : τ s = s) : mapP τ (nahmClass (muSolution hs)) = nahmClass (muSolution hs) := by
  have h2 : τ (⅟(2 : F)) = ⅟(2 : F) := by
    have := congrArg τ (mul_invOf_self (2 : F))
    rw [map_mul, map_ofNat, map_one] at this
    exact (invOf_eq_right_inv this).symm
  refine (mapP_mk_sum τ _ (muSolution hs).isUnit_one_sub).trans (congrArg _ (Finset.sum_congr rfl fun i _ => congrArg gen ?_))
  fin_cases i <;> simp [muSolution, muA, muB, hτ, h2, map_ofNat]

/-- **The figure-eight class and the class of `R⁴L`**: a relation between them only says that a multiple of the
figure-eight class vanishes. -/
theorem mu_relation [Invertible (2 : F)] (τ : F →+* F) {ω s : F} (h : ω ^ 2 - ω + 1 = 0)
    (hτ : τ ω = 1 - ω) (h3 : IsUnit (3 : F)) (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) (hτs : τ s = s) {n m : ℤ}
    (e : n • fig8Class ω = m • nahmClass (muSolution hs)) : (2 * n) • fig8Class ω = 0 :=
  two_nsmul_fig8Class_of_fixed τ h hτ (isUnit_of_invertible 2) h3 (mapP_muClass τ hs hτs) e

theorem mapP_tauClass (u2 : Fˣ) (hu2 : (u2 : F) = 2) (τ : F →+* F) {s : F}
    (hs : 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8 = 0) (hτ : τ s = s) :
    mapP τ (nahmClass (tauSolution u2 hu2 hs)) = nahmClass (tauSolution u2 hu2 hs) := by
  have h2 : τ ((u2⁻¹ : Fˣ) : F) = ((u2⁻¹ : Fˣ) : F) := by
    have h := congrArg τ (u2.mul_inv)
    rw [map_mul, hu2, map_ofNat, map_one] at h
    have h' := u2.inv_mul
    rw [hu2] at h'
    linear_combination ((u2⁻¹ : Fˣ) : F) * h - τ ((u2⁻¹ : Fˣ) : F) * h'
  have hA : τ (tauA u2 s) = tauA u2 s := by simp [tauA, hτ, h2, map_ofNat]
  have hB : τ (tauB u2 s) = tauB u2 s := by simp [tauB, hτ, h2, map_ofNat]
  have hC : τ (tauC u2 s) = tauC u2 s := by simp [tauC, hτ, h2, map_ofNat]
  refine (mapP_mk_sum τ _ (tauSolution u2 hu2 hs).isUnit_one_sub).trans
    (congrArg _ (Finset.sum_congr rfl fun i _ => congrArg gen ?_))
  fin_cases i
  exacts [hA, hB, hC, hB, hA, hτ, hτ]

/-- **The figure-eight class and the class of `R⁶L`**: a relation between them only says that a multiple of the
figure-eight class vanishes. -/
theorem tau_relation (u2 : Fˣ) (hu2 : (u2 : F) = 2) (τ : F →+* F) {ω s : F} (h : ω ^ 2 - ω + 1 = 0)
    (hτ : τ ω = 1 - ω) (h3 : IsUnit (3 : F)) (hs : 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8 = 0)
    (hτs : τ s = s) {n m : ℤ} (e : n • fig8Class ω = m • nahmClass (tauSolution u2 hu2 hs)) :
    (2 * n) • fig8Class ω = 0 :=
  two_nsmul_fig8Class_of_fixed τ h hτ (hu2 ▸ u2.isUnit) h3 (mapP_tauClass u2 hu2 τ hs hτs) e

end

/-! ### The involution exists over every base ring -/

section Base

open Polynomial

variable (L : Type*) [CommRing L]

/-- `L[ω]`, `ω² - ω + 1 = 0`. -/
abbrev Hex := AdjoinRoot (X ^ 2 - X + 1 : L[X])

theorem hex_root : (AdjoinRoot.root (X ^ 2 - X + 1 : L[X])) ^ 2 - AdjoinRoot.root (X ^ 2 - X + 1 : L[X]) + 1 = 0 := by
  have h := AdjoinRoot.eval₂_root (X ^ 2 - X + 1 : L[X])
  simpa using h

/-- The involution `ω ↦ 1 - ω` of `L[ω]` over `L`. -/
noncomputable def conjW : Hex L →+* Hex L :=
  AdjoinRoot.lift (AdjoinRoot.of _) (1 - AdjoinRoot.root _) (by
    simp only [eval₂_add, eval₂_sub, eval₂_pow, eval₂_X, eval₂_one]
    linear_combination hex_root L)

theorem conjW_root : conjW L (AdjoinRoot.root _) = 1 - AdjoinRoot.root _ := AdjoinRoot.lift_root _

theorem conjW_of (a : L) : conjW L (AdjoinRoot.of _ a) = AdjoinRoot.of _ a := AdjoinRoot.lift_of _

/-! ### No relation, when the figure-eight class has infinite order -/

variable {L}

/-- **No multiple of the figure-eight class comes from the base.** If `2[ω]` has infinite order over `L[ω]` and `n · 2[ω]` is the
image of a class `c` of `L`, then `n = 0`. So no sum of shapes in `L` is a nonzero multiple of it. -/
theorem independent_of_base {L : Type*} [CommRing L] [Nontrivial L] [DecidableEq L] [Nontrivial (Hex L)] [DecidableEq (Hex L)]
    (h2 : IsUnit (2 : Hex L)) (h3 : IsUnit (3 : Hex L))
    (hinf : ∀ k : ℤ, k • fig8Class (AdjoinRoot.root _ : Hex L) = 0 → k = 0) (c : PreBloch L) {n : ℤ}
    (e : n • fig8Class (AdjoinRoot.root _ : Hex L) = mapP (AdjoinRoot.of _) c) : n = 0 := by
  have hc : mapP (conjW L) (mapP (AdjoinRoot.of _) c) = mapP (AdjoinRoot.of _) c :=
    mapP_mapP_of_fixed _ _ (conjW_of L) c
  have := hinf _ (two_nsmul_fig8Class_of_fixed (conjW L) (hex_root L) (conjW_root L) h2 h3 hc (n := n) (m := 1) (by rw [one_zsmul, e]))
  omega

/-- **`R⁴L`**: over `L[ω]`, the only relation with the figure-eight class has coefficient `0` on that class. -/
theorem mu_independent {L : Type*} [CommRing L] [Nontrivial (Hex L)] [DecidableEq (Hex L)] [Invertible (2 : Hex L)]
    (h3 : IsUnit (3 : Hex L)) (hinf : ∀ k : ℤ, k • fig8Class (AdjoinRoot.root _ : Hex L) = 0 → k = 0) (s : L)
    (hs : (AdjoinRoot.of _ s : Hex L) ^ 3 - 6 * AdjoinRoot.of _ s ^ 2 + 8 * AdjoinRoot.of _ s - 4 = 0) {n m : ℤ}
    (e : n • fig8Class (AdjoinRoot.root _ : Hex L) = m • nahmClass (muSolution hs)) : n = 0 := by
  have := hinf _ (mu_relation (conjW L) (hex_root L) (conjW_root L) h3 hs (conjW_of L s) e)
  omega

/-- **`R⁶L`**: the same statement. -/
theorem tau_independent {L : Type*} [CommRing L] [Nontrivial (Hex L)] [DecidableEq (Hex L)] (u2 : (Hex L)ˣ)
    (hu2 : (u2 : Hex L) = 2) (h3 : IsUnit (3 : Hex L)) (hinf : ∀ k : ℤ, k • fig8Class (AdjoinRoot.root _ : Hex L) = 0 → k = 0) (s : L)
    (hs : 3 * (AdjoinRoot.of _ s : Hex L) ^ 4 - 13 * AdjoinRoot.of _ s ^ 3 + 25 * AdjoinRoot.of _ s ^ 2
      - 22 * AdjoinRoot.of _ s + 8 = 0) {n m : ℤ}
    (e : n • fig8Class (AdjoinRoot.root _ : Hex L) = m • nahmClass (tauSolution u2 hu2 hs)) : n = 0 := by
  have := hinf _
    (tau_relation u2 hu2 (conjW L) (hex_root L) (conjW_root L) h3 hs (conjW_of L s) e)
  omega

end Base

end QOU.Archimedean.FigureEightClassIndependence
