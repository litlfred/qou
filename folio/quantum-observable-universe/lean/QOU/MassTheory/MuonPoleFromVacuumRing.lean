import QOU.BraidsAndKnots.QuantumPlaneCupHilbert
import QOU.Core.GenericStrandPullbackFoundations
import QOU.MassTheory.MuonBlochRelation
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The double pole of the muon law comes from the resolution of the vacuum ring

The vacuum ring `A` on `n` letters has one relation, of degree two, and its trivial module `R` (the vacuum with no letters) has the exact
resolution

  `0 → A(−2) → A(−1)ⁿ → A → R → 0`

(`QuantumPlane.koszul` for `n = 2`). Let a mass be *additive* on exact sequences, and let one more letter multiply it by `p = q⁻¹`. Cutting
the resolution at the ideal `K` of positive degree gives `m(A) = m(K) + m(R)` and `n · p · m(A) = p² · m(A) + m(K)`, hence

  `(1 − n p + p²) · m(A) = m(R)`      (`pole_of_resolution`).

At `n = 2` the factor is `(1 − p)² = ħ²`. So the double pole is not put in by hand: it is the price of dressing a state freely with the
two letters of the vacuum. No infinite sum is taken. If the undressed state carries `m_e` times the Bloch class of the figure-eight knot,
the dressed one satisfies the muon premise (`muonBlochRelation_of_resolution`).

For `n ≥ 3` the factor is negative for `p` near `1`, so no additive mass is positive on both the undressed and the dressed state
(`no_positive_mass`). At `n = 2` the two always have the same sign (`positive_iff_of_two`).

What stays a hypothesis: that the muon is the free module, and that the undressed state carries that class with coefficient `m_e`. No
measured value enters.
-/

namespace QOU.MassTheory.MuonPoleFromVacuumRing

open QOU.BraidsAndKnots.VacuumRingCupHilbert QOU.MassTheory.MuonRelation
open QOU.Archimedean.PreArchimedeanBloch PowerSeries

section Resolution

variable {M E : Type*} [AddCommGroup M] [CommRing E]

/-- **The pole.** `M` is a group of classes of graded modules, `s` the shift by one letter, and `m` an additive mass on which a shift acts
as `p`. The two hypotheses `hA` and `hK` are the classes of the two short exact sequences into which the resolution cuts.
Pulled back directly onto `GenericStrandPullbackFoundations.generic_koszul_pole`. -/
theorem pole_of_resolution (s : M →+ M) (m : M →+ E) {p : E} (hs : ∀ x, m (s x) = p * m x) {n : ℤ}
    {A K R : M} (hA : A = K + R) (hK : n • s A = s (s A) + K) :
    (1 - n * p + p ^ 2) * m A = m R :=
  QOU.Core.GenericStrandPullbackFoundations.generic_koszul_pole s m hs hA hK

/-- **Polynomial Koszul operator readout for the two-letter resolution (`cs = [1, -2, 1]`).**
Instantiates `GenericStrandPullbackFoundations.generic_poly_koszul_eval` on the quadratic
Euler operator `1 - 2 s + s²`, giving `m (K_{[1,-2,1]}(A)) = (1 - p)² · m(A)`. -/
theorem pole_of_polyKoszulOp_two_letters (s : M →+ M) (m : M →+ E) {p : E}
    (hs : ∀ x, m (s x) = p * m x) (A : M) :
    m (QOU.Core.GenericStrandPullbackFoundations.polyKoszulOp s [1, -2, 1] A) =
      (1 - p) ^ 2 * m A := by
  rw [QOU.Core.GenericStrandPullbackFoundations.generic_poly_koszul_eval s m hs [1, -2, 1] A]
  simp [QOU.Core.GenericStrandPullbackFoundations.evalPolyList]
  ring

/-- **The muon premise from the resolution.** If the undressed state carries `m_e` times the class of the figure-eight knot, the state
dressed freely by the vacuum ring on two letters satisfies `ħ² · μ = m_e · ι (2[ζ])`. -/
theorem muonBlochRelation_of_resolution {F K' : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] [CommRing K'] [Algebra K' E]
    {q mE : K'} {ζ : F} {ι : PreBloch F →+ E} (hu : IsUnit (hbarQ q)) (hζ : ζ ^ 2 - ζ + 1 = 0)
    (s : M →+ M) (m : M →+ E) (hs : ∀ x, m (s x) = algebraMap K' E (Ring.inverse q) * m x)
    {A K R : M} (hA : A = K + R) (hK : (2 : ℤ) • s A = s (s A) + K)
    (hR : m R = algebraMap K' E mE * ι (fig8Class ζ)) : MuonBlochRelation q mE ζ ι (m A) where
  hbar_unit := hu
  phi6 := hζ
  relation := by
    rw [← hR, ← pole_of_resolution s m hs hA hK, hbarQ, map_pow, map_sub, map_one]
    push_cast
    ring

end Resolution

/-! ## The resolution on state counts -/

section Counts

/-- The count of the states of a graded module by degree, for the vacuum ring: its class. -/
noncomputable def countClass (a : ℕ → ℤ) : ℤ⟦X⟧ := PowerSeries.mk a

/-- **The hypotheses hold for the vacuum ring.** On state counts, with the shift `X`, the vacuum ring on `n` letters satisfies the second
sequence of the resolution, with `K = A − 1` the positive degrees. -/
theorem countClass_resolution {n : ℤ} {a : ℕ → ℤ} (h : CupHilbert n a) :
    n • (X * countClass a) = X * (X * countClass a) + (countClass a - 1) := by
  ext k
  rcases k with _ | _ | k
  · simp [countClass, h.zero, coeff_zero_eq_constantCoeff]
  · rw [map_zsmul]
    simp [countClass, h.zero, h.one, coeff_succ_X_mul, coeff_one]
  · have := h.step k
    simp only [map_zsmul, map_add, map_sub, coeff_succ_X_mul, countClass, coeff_mk, coeff_one, smul_eq_mul]
    simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ite_false]
    linarith

/-- The pole on state counts: every additive mass of counts in which a letter weighs `p`. -/
theorem pole_of_counts {E : Type*} [CommRing E] {n : ℤ} {a : ℕ → ℤ} (h : CupHilbert n a) (m : ℤ⟦X⟧ →+ E) {p : E}
    (hs : ∀ f, m (X * f) = p * m f) : (1 - n * p + p ^ 2) * m (countClass a) = m 1 :=
  pole_of_resolution (AddMonoidHom.mulLeft X) m hs (sub_add_cancel _ _).symm (countClass_resolution h)

/-- **The two-letter vacuum ring.** For the quantum plane, at every `q'`, the factor is `(1 − p)²`. -/
theorem pole_of_quantumPlane {E S : Type*} [CommRing E] [CommRing S] [Nontrivial S] (q' : S) (m : ℤ⟦X⟧ →+ E) {p : E}
    (hs : ∀ f, m (X * f) = p * m f) :
    (1 - p) ^ 2 * m (countClass fun k => (QuantumPlane.gradedRank q' k : ℤ)) = m 1 := by
  rw [← pole_of_counts (QOU.BraidsAndKnots.QuantumPlaneCupHilbert.cupHilbert q') m hs]
  push_cast
  ring

end Counts

/-! ## Positivity selects two letters -/

section Positivity

variable {E : Type*} [CommRing E] [LinearOrder E] [IsStrictOrderedRing E]

/-- **One or fewer letters never produce a double pole (`0 ≤ p`).**
Pulled back onto `GenericStrandPullbackFoundations.generic_koszul_positivity_trichotomy_le_one`. -/
theorem positive_factor_of_le_one {n : ℤ} (hn : n ≤ 1) {p : E} (hp : 0 ≤ p) :
    0 < 1 - (n : E) * p + p ^ 2 :=
  QOU.Core.GenericStrandPullbackFoundations.generic_koszul_positivity_trichotomy_le_one hn hp

/-- **Three or more letters admit no positive mass near `q = 1`.** If `p² + 1 ≤ 3p` and `n ≥ 3`, a dressed mass that solves the resolution
over a positive undressed mass is negative (constructive ordered-ring proof, zero `by_contra` and zero `nlinarith`). -/
theorem no_positive_mass {n : ℤ} (hn : 3 ≤ n) {p a r : E} (hp : 0 ≤ p) (h3 : p ^ 2 + 1 ≤ 3 * p) (hr : 0 < r)
    (h : (1 - n * p + p ^ 2) * a = r) : a < 0 := by
  have hn' : (3 : E) ≤ (n : E) := by exact_mod_cast hn
  have h3p : 3 * p ≤ (n : E) * p := mul_le_mul_of_nonneg_right hn' hp
  rcases lt_or_eq_of_le (show 1 - (n : E) * p + p ^ 2 ≤ 0 by linarith) with hneg | hzero
  · exact neg_of_mul_pos_right (h ▸ hr) (le_of_lt hneg)
  · exfalso
    rw [hzero, zero_mul] at h
    exact ne_of_gt hr h.symm

/-- **Two letters.** Away from `p = 1` the dressed mass is positive exactly when the undressed one is.
Pulled back onto `GenericStrandPullbackFoundations.generic_koszul_positivity_trichotomy_two`. -/
theorem positive_iff_of_two {p a r : E} (hp : p ≠ 1) (h : (1 - p) ^ 2 * a = r) : 0 < a ↔ 0 < r :=
  QOU.Core.GenericStrandPullbackFoundations.generic_koszul_positivity_trichotomy_two hp h

end Positivity

end QOU.MassTheory.MuonPoleFromVacuumRing
