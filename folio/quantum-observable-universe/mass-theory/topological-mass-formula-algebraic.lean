import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
import HeckeTemperleyLieb.MarkovTraceUnique
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Topological mass formula (algebraic, ℚ(q)-side)

The algebraic-side restatement of `conj:topological-mass-formula`:
the categorical mass of a closed braid factors as

  𝔪(β) = Φ₁(β) / ℏ_q²,    Φ₁(β) = τ_arch(Vol_q(β)),

with `Vol_q(β) ∈ ℤ[q^{±1/2}]` defined algebraically (no analytic
continuation, no volume-conjecture borrowing). The Archimedean
form `m(K) = Vol(K) / ℏ_{q₀}²` is the specialisation under
τ_arch at `q = q₀`.

Refs:
  prop:topological-mass-formula-algebraic
  conj:topological-mass-formula  (Archimedean version)
  def:algebraic-quantum-volume
  lem:tower-pair-equality-fixed-level
-/

namespace QOU.Torsion

/-- Abstract data for the algebraic mass formula at a single
    closed braid.

    `R` is the coefficient ring (instantiated as `ℤ[q^{±1/2}]` /
    `ℚ(q)` in the QOU narrative). `vol_q` is the algebraic
    quantum volume of the braid; `hbar_sq` is `ℏ_q²` in `R`;
    `phi1` is the Reeb / Archimedean specialisation
    `τ_arch(vol_q)`; `mass_alg` is the algebraic-side mass. -/
structure AlgebraicMassData (R : Type*) [CommRing R] where
  vol_q : R
  hbar_sq : R
  phi1 : R
  mass_alg : R

/-- **Algebraic topological mass formula.**

    Given the algebraic-side data, the mass identity
      mass_alg = phi1 · ℏ_q⁻²
    is an equality in the coefficient ring, with the invertibility
    of `hbar_sq` carried explicitly as a **unit** `u : Rˣ` with
    `↑u = hbar_sq` (§7c: the `Units` form over `[CommRing R]`
    rather than `x ≠ 0` over a field — the ring the narrative names,
    `ℤ[q^{±1/2}]` localised at `ℏ_q`, is not a field).  Taking
    `R` a field and `u = Units.mk0 hbar_sq h` recovers the divided
    form `mass_alg = phi1 / hbar_sq`.  The Archimedean version
    `conj:topological-mass-formula` is the specialisation under
    `τ_arch` at `q = q₀`.

    Scope (2026-11-16): the mass formula enters as the hypothesis
    `h_phi1 : phi1 = mass_alg · ℏ_q²`; the theorem only multiplies by the
    inverse unit. It does not derive the formula, and none of the four
    `AlgebraicMassData` fields is tied to a braid. -/
-- Ref: [leitner2026] prop:topological-mass-formula-algebraic
theorem AlgebraicMassFormula
    {R : Type*} [CommRing R] (D : AlgebraicMassData R)
    (u : Rˣ) (hu : (u : R) = D.hbar_sq)
    (h_phi1 : D.phi1 = D.mass_alg * D.hbar_sq) :
    D.mass_alg = D.phi1 * ↑u⁻¹ := by
  rw [h_phi1, ← hu, mul_assoc, u.mul_inv, mul_one]

end QOU.Torsion

/-! ## The proposition on the genuine objects (2026-12-11)

`AlgebraicMassData` above carries four free ring elements tied to no braid. The section below
builds the objects: `VolRing = ℤ[q^{±1}][(q² + 1)^{-1}]`; `volQ n β`, the Markov trace of
`β ∈ H_{n+1}(q)` computed over that ring as the normalised quantum trace of the rank-`2`
fundamental object (Jimbo's representation; `z = q³/(q² + 1)`), which `volQ_eq_markov` shows is
the only Markov trace on the tower with that `z`; `tauArch`, the evaluation `q ↦ q₀ > 0`;
`phi1 = ln |τ_arch(Vol_q)|` and `massAlg = Φ₁/ℏ_{q₀}²`. The identification of `Φ₁` with the
hyperbolic volume is the separate volume conjecture and is not claimed. -/

namespace QOU.Torsion.Genuine

open Polynomial HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.SchurWeyl
  QOU.SchurWeyl.HeckeCoset

/-- The element `q(q² + 1) ∈ ℤ[q]`. -/
noncomputable def qq21 : ℤ[X] := X * (1 + X ^ 2)

/-- **`ℤ[q^{±1}][(q² + 1)^{-1}]`**, as `ℤ[q]` with `q(q² + 1)` inverted. -/
abbrev VolRing := Localization.Away qq21

/-- `q ∈ VolRing`. -/
noncomputable def qV : VolRing := algebraMap ℤ[X] VolRing X
/-- `q⁻¹ = (1 + q²) · (q(1 + q²))⁻¹`. -/
noncomputable def qiV : VolRing :=
  algebraMap ℤ[X] VolRing (1 + X ^ 2) * IsLocalization.Away.invSelf qq21
/-- `(1 + q²)⁻¹ = q · (q(1 + q²))⁻¹`. -/
noncomputable def dinvV : VolRing :=
  algebraMap ℤ[X] VolRing X * IsLocalization.Away.invSelf qq21

theorem qV_mul_qiV : qV * qiV = 1 := by
  have h := IsLocalization.Away.mul_invSelf (S := VolRing) qq21
  unfold qq21 at h
  unfold qV qiV
  rw [← mul_assoc, ← map_mul]
  exact h

theorem qDim_mul_dinvV : qDimPoly qV 2 * dinvV = 1 := by
  have h := IsLocalization.Away.mul_invSelf (S := VolRing) qq21
  unfold qq21 at h
  rw [(conventionD_d2_parameters VolRing qV).1]
  unfold qV dinvV
  rw [← mul_assoc, show (1 : VolRing) + algebraMap ℤ[X] VolRing X ^ 2
      = algebraMap ℤ[X] VolRing (1 + X ^ 2) by simp, ← map_mul, mul_comm (1 + X ^ 2)]
  exact h

/-- **The algebraic quantum volume** `Vol_q(β) = tr_M(β)` of `β ∈ H_{n+1}(q)`, computed over
`ℤ[q^{±1}][(q² + 1)^{-1}]`: the normalised quantum trace of the rank-`2` fundamental object. -/
noncomputable def volQ (n : ℕ) : Hecke VolRing qV qiV n →ₗ[VolRing] VolRing :=
  normalizedOcneanuTrace VolRing qV_mul_qiV 2 dinvV n

/-- `Vol_q` is a Markov trace on the Hecke tower over `ℤ[q^{±1}][(q² + 1)^{-1}]`, with
`z = q³ · (1 + q²)⁻¹`. -/
noncomputable def volQMarkov : MarkovTraceFamily VolRing qV qiV (qV ^ (2 * 2 - 1) * dinvV) where
  tr := volQ
  tr_one n := (normalizedOcneanuTrace_axioms VolRing qV_mul_qiV (by norm_num) qDim_mul_dinvV n
    1 1).1
  tr_cyclic n x y := (normalizedOcneanuTrace_axioms VolRing qV_mul_qiV (by norm_num)
    qDim_mul_dinvV n x y).2.1
  tr_incl n x := (normalizedOcneanuTrace_axioms VolRing qV_mul_qiV (by norm_num)
    qDim_mul_dinvV n x 1).2.2.1
  tr_markov n x := (normalizedOcneanuTrace_axioms VolRing qV_mul_qiV (by norm_num)
    qDim_mul_dinvV n x 1).2.2.2.1

/-- **`Vol_q = tr_M` lies in `ℤ[q^{±1}][(q² + 1)^{-1}]`**: every Markov trace on the Hecke tower
over that ring with `z = q³/(q² + 1)` is `Vol_q`; so the Markov trace of every element of every
`H_{n+1}(q)` is an element of `ℤ[q^{±1}][(q² + 1)^{-1}]`. -/
theorem volQ_eq_markov (T : MarkovTraceFamily VolRing qV qiV (qV ^ (2 * 2 - 1) * dinvV))
    (n : ℕ) (β : Hecke VolRing qV qiV n) : T.tr n β = volQ n β :=
  markovTrace_unique T volQMarkov n β

/-- `z = q³ · (1 + q²)⁻¹`. -/
theorem volQ_parameter : qV ^ (2 * 2 - 1) * dinvV = qV ^ 3 * dinvV := by norm_num

/-! ### The archimedean specialisation `τ_arch` -/

theorem isUnit_eval_qq21 {q₀ : ℝ} (hq₀ : 0 < q₀) :
    IsUnit ((Polynomial.eval₂RingHom (Int.castRingHom ℝ) q₀) qq21) := by
  rw [isUnit_iff_ne_zero]
  simp only [qq21, coe_eval₂RingHom, eval₂_mul, eval₂_X, eval₂_add, eval₂_one, eval₂_X_pow]
  positivity

/-- **`τ_arch`**: evaluation `q ↦ q₀` of `ℤ[q^{±1}][(q² + 1)^{-1}]` at a real `q₀ > 0`. -/
noncomputable def tauArch {q₀ : ℝ} (hq₀ : 0 < q₀) : VolRing →+* ℝ :=
  IsLocalization.Away.lift qq21 (isUnit_eval_qq21 hq₀)

theorem tauArch_qV {q₀ : ℝ} (hq₀ : 0 < q₀) : tauArch hq₀ qV = q₀ := by
  simp [tauArch, qV, IsLocalization.Away.lift, IsLocalization.lift_eq]

/-- `Φ₁(β) = ln |Vol_{q₀}(β)| = ln |τ_arch(Vol_q(β))|`. -/
noncomputable def phi1 {q₀ : ℝ} (hq₀ : 0 < q₀) {n : ℕ} (β : Hecke VolRing qV qiV n) : ℝ :=
  Real.log |tauArch hq₀ (volQ n β)|

/-- `ℏ_{q₀} = q₀ − q₀⁻¹`. -/
noncomputable def hbarArch (q₀ : ℝ) : ℝ := q₀ - q₀⁻¹

/-- **The algebraic categorical mass** `𝔪_alg(β) = Φ₁(β) / ℏ_{q₀}²`. -/
noncomputable def massAlg {q₀ : ℝ} (hq₀ : 0 < q₀) {n : ℕ} (β : Hecke VolRing qV qiV n) : ℝ :=
  phi1 hq₀ β / hbarArch q₀ ^ 2

/-- **`prop:topological-mass-formula-algebraic`.** For `q₀ > 0`, `q₀ ≠ 1` and every
`β ∈ H_{n+1}(q)`: `Vol_q(β)` is the Markov trace computed in `ℤ[q^{±1}][(q² + 1)^{-1}]`
(`volQ_eq_markov`), `Φ₁(β) = ln |τ_arch(Vol_q(β))|` is obtained from it only after the
specialisation `τ_arch`, which sends `q ↦ q₀`, and `𝔪_alg(β) · ℏ_{q₀}² = Φ₁(β)`. -/
theorem topological_mass_formula_algebraic {q₀ : ℝ} (hq₀ : 0 < q₀) (hq₁ : q₀ ≠ 1) {n : ℕ}
    (β : Hecke VolRing qV qiV n) :
    tauArch hq₀ qV = q₀ ∧
      phi1 hq₀ β = Real.log |tauArch hq₀ (volQ n β)| ∧
      massAlg hq₀ β * hbarArch q₀ ^ 2 = phi1 hq₀ β := by
  refine ⟨tauArch_qV hq₀, rfl, ?_⟩
  have hh : hbarArch q₀ ≠ 0 := by
    unfold hbarArch
    intro h
    have hq0 : q₀ ≠ 0 := hq₀.ne'
    have : q₀ * q₀ = 1 := by
      field_simp at h
      nlinarith [h]
    have h1 : (q₀ - 1) * (q₀ + 1) = 0 := by ring_nf; linarith
    rcases mul_eq_zero.mp h1 with h2 | h2
    · exact hq₁ (by linarith)
    · linarith
  unfold massAlg
  field_simp

end QOU.Torsion.Genuine
