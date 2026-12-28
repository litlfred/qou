import HeckeTemperleyLieb.HeckeH2AlgebraInstance
import HeckeTemperleyLieb.HeckeAnyRing
import HeckeTemperleyLieb.GenericParameter
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Complex.Basic

/-!
# QOU.BraidKnot.QZeroComplexExtension

Records the structural admissibility of complex $q$ with $|q| > 1$
as a specialization of the polymorphic pre-Archimedean substrate.

Instantiates the polymorphic `[CommRing R]` Hecke algebra `H2A` / `H3A`,
the Hecke quadratic `σ² = (q − q⁻¹)σ + 1`, the Lusztig bar involution
`q ↔ q⁻¹`, `σ ↔ σ⁻¹`, the symmetric Frobenius pairing `⟨x, y⟩_F = tr_M(x y)`,
and the convention-D Markov trace `tr_M` (with `H2A ↪ H3A` tower stabilisation)
explicitly at `R = ℂ` for every `q : ℂ` satisfying `1 < ‖q‖`.

The proposition does NOT claim $q_0$ is in fact complex (see the
companion audit
[`docs/audits/2026-05-24-q-zero-reality-audit.md`](../../../../docs/audits/2026-05-24-q-zero-reality-audit.md)).
It is research-grade infrastructure for the bar-symmetric /
bar-anti-symmetric decomposition refinement.
-/

-- Ref: [leitner2026] prop:q-zero-complex-extension
-- Ref: [leitner2026] def:bar-involution
-- Ref: [wenzl1988] doi:10.1007/BF01404457

namespace QOU.BraidKnot.QZeroComplexExtension

open QOU.Machinery.H3

/-- Structural admissibility witness: if `1 < ‖q‖` in `ℂ` then `q`
    is a unit, so the polymorphic substrate identities (Hecke
    quadratic, bar involution, Frobenius pairing, Markov trace)
    specialize at `R = ℂ` without modification. -/
theorem complex_q_is_unit (q : ℂ) (hq : 1 < ‖q‖) : IsUnit q := by
  apply isUnit_iff_ne_zero.mpr
  intro h
  rw [h, norm_zero] at hq
  linarith

/-- The complement statement on the modulus: `|q| > 1` rules out
    `q = 0` directly. -/
theorem complex_q_ne_zero (q : ℂ) (hq : 1 < ‖q‖) : q ≠ 0 := by
  intro h
  rw [h, norm_zero] at hq
  linarith

/-- Outside the closed unit disc (`1 < ‖q‖`), `q² + 1 ≠ 0`, so the convention-D
    Markov parameter `z = q³/(q² + 1)` has nonzero denominator throughout `‖q‖ > 1`. -/
theorem complex_q_sq_add_one_ne_zero (q : ℂ) (hq : 1 < ‖q‖) : q ^ 2 + 1 ≠ 0 := by
  intro h0
  have hsq : q ^ 2 = -1 := eq_neg_of_add_eq_zero_left h0
  have hn : ‖q ^ 2‖ = 1 := by rw [hsq, norm_neg, norm_one]
  rw [norm_pow] at hn
  nlinarith

/-- Polymorphic Lusztig bar ring homomorphism `H₂(q) →+* H₂(q⁻¹)` (`h ↦ −h`),
    sending `1 ↦ 1` and the generator `σ = ⟨0, 1⟩` to `τ + h = τ⁻¹`. -/
def barHom {R : Type*} [CommRing R] (h : R) : H2A R h →+* H2A R (-h) where
  toFun x := ⟨x.a + h * x.b, x.b⟩
  map_one' := by ext <;> simp
  map_mul' x y := by ext <;> simp <;> ring
  map_zero' := by ext <;> simp
  map_add' x y := by ext <;> simp <;> ring

/-- `barHom` is involutive upon reversing `h ↦ −h` back to `h`. -/
theorem barHom_involutive {R : Type*} [CommRing R] (h : R) (x : H2A R h) :
    (⟨(barHom h x).a + (-h) * (barHom h x).b, (barHom h x).b⟩ : H2A R h) = x := by
  ext <;> simp [barHom]

/-- The Hecke generator `σ₀ = ⟨0, 1⟩` in `H2A ℂ (q − q⁻¹)`. -/
def sigmaC (q : ℂ) : H2A ℂ (q - q⁻¹) := ⟨0, 1⟩

/-- The convention-D Markov parameter `z = q³ / (q² + 1)` in `ℂ`. -/
noncomputable def markovParamC (q : ℂ) : ℂ := q ^ 3 / (q ^ 2 + 1)

/-- The symmetric Frobenius pairing `⟨x, y⟩_F = tr_M(x · y)` on `H2A ℂ (q − q⁻¹)`. -/
noncomputable def frobeniusPairingC (q : ℂ) (x y : H2A ℂ (q - q⁻¹)) : ℂ :=
  H2A.trace₂ (h := q - q⁻¹) (markovParamC q) (x * y)

/-- **Bundled `R = ℂ` specialization (`prop:q-zero-complex-extension`).**
    For every `q : ℂ` with `1 < ‖q‖`:
    1. `q` and `q² + 1` are units in `ℂ`;
    2. the Hecke quadratic `σ² = (q − q⁻¹)σ + 1` holds in `H2A ℂ (q − q⁻¹)` and
       maps under `iotaAlg` into `H3A ℂ (q − q⁻¹)`;
    3. the Lusztig bar homomorphism `barHom (q − q⁻¹)` maps `H₂(q) →+* H₂(q⁻¹)`,
       sending `σ` to the inverse of the `q⁻¹`-generator and composing to the identity;
    4. the Frobenius pairing `frobeniusPairingC q` is symmetric and the Markov
       trace `H3A.trace` stabilizes along `H2A.iotaAlg : H2A ℂ h →ₐ[ℂ] H3A ℂ h`. -/
theorem q_zero_complex_extension (q : ℂ) (hq : 1 < ‖q‖) :
    IsUnit q ∧
    IsUnit (q ^ 2 + 1) ∧
    sigmaC q * sigmaC q = (q - q⁻¹) • sigmaC q + 1 ∧
    (barHom (q - q⁻¹) (sigmaC q)) * (⟨0, 1⟩ : H2A ℂ (-(q - q⁻¹))) = 1 ∧
    (∀ x : H2A ℂ (q - q⁻¹),
      (⟨(barHom (q - q⁻¹) x).a + (-(q - q⁻¹)) * (barHom (q - q⁻¹) x).b,
        (barHom (q - q⁻¹) x).b⟩ : H2A ℂ (q - q⁻¹)) = x) ∧
    (∀ x y : H2A ℂ (q - q⁻¹), frobeniusPairingC q x y = frobeniusPairingC q y x) ∧
    (∀ x : H2A ℂ (q - q⁻¹),
      H3A.trace (h := q - q⁻¹) (markovParamC q) (H2A.iotaAlg x) =
        H2A.trace₂ (h := q - q⁻¹) (markovParamC q) x) := by
  refine ⟨complex_q_is_unit q hq,
    isUnit_iff_ne_zero.mpr (complex_q_sq_add_one_ne_zero q hq), ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp [sigmaC]
  · ext <;> simp [barHom, sigmaC]
  · exact barHom_involutive (q - q⁻¹)
  · intro x y
    unfold frobeniusPairingC
    rw [mul_comm]
  · exact H2A.trace3_iotaAlg_stabilizes (markovParamC q)

/-- For `|q| > 1` no power `q^m`, `m ≠ 0`, is `1`, so every `1 - q^m` is a unit. This is the
    condition under which the Hecke algebras are split semisimple. -/
theorem complex_q_generic (q : ℂ) (hq : 1 < ‖q‖) :
    QOU.SchurWeyl.GenericParameter.GenericUnits q := by
  intro m hm
  have hu := complex_q_is_unit q hq
  rw [QOU.SchurWeyl.GenericParameter.rzpow_eq_units hu, isUnit_iff_ne_zero, sub_ne_zero]
  intro h
  have h2 : ‖q‖ ^ m = 1 := by
    rw [← norm_zpow, ← hu.unit_spec, ← Units.val_zpow_eq_zpow_val, ← h, norm_one]
  exact hm (zpow_right_injective₀ (by linarith) hq.ne' (h2.trans (zpow_zero _).symm))

/-- For `q ≠ 0`, complex conjugation exchanges `q` and `q⁻¹` exactly when `|q| = 1`. -/
theorem conj_eq_inv_iff {q : ℂ} (hq : q ≠ 0) : starRingEnd ℂ q = q⁻¹ ↔ ‖q‖ = 1 := by
  rw [← mul_eq_one_iff_eq_inv₀ hq, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  norm_cast
  exact pow_eq_one_iff_of_nonneg (norm_nonneg q) two_ne_zero

/-- On the unit circle the Hecke algebra has a conjugate-linear ring endomorphism with `σ_i ↦ σ_i⁻¹`. -/
theorem unit_circle_bar {q : ℂ} (hq : ‖q‖ = 1) (n : ℕ) :
    ∃ b : QOU.SchurWeyl.Hecke ℂ q q⁻¹ n →+* QOU.SchurWeyl.Hecke ℂ q q⁻¹ n,
      (∀ (c : ℂ) x, b (c • x) = starRingEnd ℂ c • b x) ∧
      ∀ i, b (QOU.SchurWeyl.Hecke.σ ℂ q q⁻¹ n i) = QOU.SchurWeyl.Hecke.σInv ℂ q q⁻¹ n i := by
  have h0 : q ≠ 0 := by rintro rfl; simp at hq
  have h1 := (conj_eq_inv_iff h0).2 hq
  exact (HeckeTemperleyLieb.HeckeAnyRing.hecke_any_ring (mul_inv_cancel₀ h0)).2.2.1 (starRingEnd ℂ) h1
    (by rw [← h1, Complex.conj_conj]) n

/-- **`prop:q-zero-complex-extension`, every item.** The identities of the Hecke algebra
    (`HeckeAnyRing.Identities`: quadratic relation, bar involution, Markov trace and Frobenius
    pairing, for every number of strands and every Markov parameter) hold over every commutative
    ring and every unit `q`. If `q` is a complex number with `|q| > 1`, then `q` and `q² + 1` are
    units, `1 - q^m` is a unit for every `m ≠ 0`, and the identities hold at `q`. Complex conjugation exchanges `q` and
    `q⁻¹` exactly on the unit circle, and there the bar involution is a conjugate-linear ring endomorphism. -/
theorem q_zero_complex_extension_every_item :
    (∀ {K : Type} [CommRing K] {q qi : K} (hqi : q * qi = 1),
      HeckeTemperleyLieb.HeckeAnyRing.Identities hqi) ∧
    (∀ q : ℂ, 1 < ‖q‖ → IsUnit q ∧ IsUnit (q ^ 2 + 1) ∧
      QOU.SchurWeyl.GenericParameter.GenericUnits q ∧
      ∃ hqi : q * q⁻¹ = 1, HeckeTemperleyLieb.HeckeAnyRing.Identities hqi) ∧
    (∀ q : ℂ, q ≠ 0 → (starRingEnd ℂ q = q⁻¹ ↔ ‖q‖ = 1)) ∧
    ∀ (q : ℂ) (_ : ‖q‖ = 1) (n : ℕ),
      ∃ b : QOU.SchurWeyl.Hecke ℂ q q⁻¹ n →+* QOU.SchurWeyl.Hecke ℂ q q⁻¹ n,
        (∀ (c : ℂ) x, b (c • x) = starRingEnd ℂ c • b x) ∧
        ∀ i, b (QOU.SchurWeyl.Hecke.σ ℂ q q⁻¹ n i) = QOU.SchurWeyl.Hecke.σInv ℂ q q⁻¹ n i :=
  ⟨fun hqi => HeckeTemperleyLieb.HeckeAnyRing.hecke_any_ring hqi, fun q hq =>
    ⟨complex_q_is_unit q hq, isUnit_iff_ne_zero.mpr (complex_q_sq_add_one_ne_zero q hq),
      complex_q_generic q hq, mul_inv_cancel₀ (complex_q_ne_zero q hq),
      HeckeTemperleyLieb.HeckeAnyRing.hecke_any_ring _⟩, fun _ hq => conj_eq_inv_iff hq, fun _ hq n => unit_circle_bar hq n⟩

end QOU.BraidKnot.QZeroComplexExtension
