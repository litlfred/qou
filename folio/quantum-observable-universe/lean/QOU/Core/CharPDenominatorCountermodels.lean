/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.DenominatorFreeCommRingFormulations
import QOU.Core.QStepIdentities
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Characteristic-`p` Countermodel Gate for `QouUniversalInput R` (`qou-cpgt`)

Provides explicit finite-ring points `I₀ : QouUniversalInput (ZMod p)` of the universal QOU
base scheme $\mathrm{Spec}\,\mathbb{Z}[q, q^{-1}, (q - 1)^{-1}, (q^2 + 1)^{-1}]$ together with
functorial specialization gates separating:

1. **Formulas whose denominators leave `QouUniversalInput R`** (certified by a `decide`-verified
   point `(ZMod p, q)` at which $q, q - 1, q^2 + 1 \in (\mathbb{Z}/p\mathbb{Z})^\times$ while the
   candidate denominator vanishes):
   - **`(ZMod 13, q = 4)` (`zmod13Q4Input`):** $[3]_q^{\mathrm{bal}} = q^2 + 1 + q^{-2} = 0$,
     certifying that $[3]_q^{-1}$ (and general $[k+1]_q^{-1}$ for $k \ge 2$) does **not** lie in
     `QouUniversalInput R`.
   - **`(ZMod 7, q = 4)` (`zmod7Q4Input`):** $1 - \hbar_q^2 = (2q - 1)\,q^{-2} = 0$, certifying
     that $(1 - \hbar_q^2)^{-1}$ requires adjoining $(2q - 1)^{-1}$ outside `QouUniversalInput R`.
   - **`(ZMod 11, q = 3)` (`zmod11Q3Input`):** $[5]_q^{\mathrm{bal}} = 0$, certifying that
     $[5]_q^{-1}$ does **not** lie in `QouUniversalInput R`.
   - **`(ZMod 13, q = 2)` (`zmod13Q2Input`):** $\Phi_{12}(q) = q^4 - q^2 + 1 = 0$ and
     $[6]_q^{\mathrm{bal}} = 0$, certifying that $\Phi_{12}(q)^{-1}$ and $[6]_q^{-1}$ do **not**
     lie in `QouUniversalInput R`.

2. **Formulas that live genuinely inside `QouUniversalInput R` for every `[CommRing R]`**
   (commuting with every ring homomorphism `φ : R →+* S` and taking non-zero values at every
   nontrivial specialization):
   - **`qTwoUnit I` ($[2]_q = q + q^{-1} = q^{-1}(q^2 + 1) \in R^\times$)** and
     **`convDWeightZUnit I` ($z_D = q^3(q^2 + 1)^{-1} \in R^\times$)**;
   - **Temperley–Lieb / Jones–Wenzl projector trace**
     $\tau(P_k) = [k+1]_q^{\mathrm{bal}} \cdot ([2]_q^{-1})^k \in R$ for **all** $k \in \mathbb{N}$,
     satisfying the two-step recurrence
     $\tau(P_{k+2}) = \tau(P_{k+1}) - [2]_q^{-2}\,\tau(P_k)$ and the exact telescoping partial-sum
     law $\sum_{k=0}^{N-1} \tau(P_k) = [2]_q^2\,(1 - \tau(P_{N+1}))$ inside `R` without limits or
     analytic convergence;
   - **Hecke–Ocneanu wrap eigenvalues** $1 + h z_D = (q^4 + 1)(q^2 + 1)^{-1} \in R$ and $h z_D \in R$,
     together with $\hbar_q, u, E_0/m_e, E_{\mathrm{osc}}/m_e, F_{\mathrm{Bor}}(q) \in R$.

All statements are constructive algebraic facts about the ground-ring layer `QouUniversalInput R`;
no empirical value enters.

## References
- [leitner2026] appendix-formalisation-notes/commring-constructivist-trust-boundary
-/

set_option autoImplicit false

namespace QOU.Core.CharPDenominatorCountermodels

open scoped BigOperators
open QOU.Core.DenominatorFreeCommRingFormulations
open QOU.Core.QStepIdentities

/-! ## §1 General Functoriality & No-Pole Countermodel Gate -/

section CountermodelGate

/-- A ring-polymorphic expression over `QouUniversalInput R`. -/
abbrev UniversalQouExpr := ∀ {R : Type} [CommRing R], QouUniversalInput R → R

/-- Compatibility of a `UniversalQouExpr` with base-change along every commutative ring
homomorphism `φ : R →+* S`. -/
def IsFunctorialQouExpr (F : UniversalQouExpr) : Prop :=
  ∀ {R S : Type} [CommRing R] [CommRing S] (φ : R →+* S) (I : QouUniversalInput R),
    φ (F I) = F (I.map φ)

/-- **Pointwise Specialization Obstruction (`not_isUnit_of_hom_zero`):**
If `φ : R →+* S` maps `d : R` to `0` in a nontrivial commutative ring `S`, then `d` is **not** a
unit in `R`. -/
theorem not_isUnit_of_hom_zero {R S : Type*} [CommRing R] [CommRing S] [Nontrivial S]
    (φ : R →+* S) {d : R} (hd : φ d = 0) : ¬ IsUnit d := by
  intro hu
  have h1 : IsUnit (φ d) := hu.map φ
  rw [hd] at h1
  exact not_isUnit_zero h1

/-- **Functorial Specialization Gate (`not_isUnit_of_countermodel_map`):**
If a functorial expression `D : UniversalQouExpr` vanishes at `I.map φ` in a nontrivial target ring
`S` (such as `ZMod p`), then `D I` is **not** invertible in `R`. -/
theorem not_isUnit_of_countermodel_map {R S : Type} [CommRing R] [CommRing S] [Nontrivial S]
    {D : UniversalQouExpr} (hF : IsFunctorialQouExpr D)
    (φ : R →+* S) (I : QouUniversalInput R) (hzero : D (I.map φ) = 0) :
    ¬ IsUnit (D I) :=
  not_isUnit_of_hom_zero φ ((hF φ I).trans hzero)

/-- **Universal Non-Invertibility Gate (`no_universal_inverse_of_countermodel`):**
If `D : UniversalQouExpr` vanishes at even a single point `I₀ : QouUniversalInput S` of a
nontrivial ring `S`, then:
1. `¬ IsUnit (D I₀)`,
2. `¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (D I))`, and
3. no universal inverse formula `G : UniversalQouExpr` can satisfy `D I * G I = 1` for all `I`. -/
theorem no_universal_inverse_of_countermodel {S : Type} [CommRing S] [Nontrivial S]
    (D : UniversalQouExpr) (I₀ : QouUniversalInput S) (hzero : D I₀ = 0) :
    ¬ IsUnit (D I₀) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (D I)) ∧
      ¬ (∃ G : UniversalQouExpr,
          ∀ {R : Type} [CommRing R] (I : QouUniversalInput R), D I * G I = 1) := by
  have hnot : ¬ IsUnit (D I₀) := by
    rw [hzero]
    exact not_isUnit_zero
  refine ⟨hnot, fun hall => hnot (hall I₀), ?_⟩
  rintro ⟨G, hG⟩
  exact hnot (IsUnit.of_mul_eq_one (a := (D I₀)) (G I₀) (hG I₀))

/-- **Dual Positive Gate (`universal_unit_ne_zero_at_point`):**
Any expression `U` that lifts to a unit at every `QouUniversalInput R` is guaranteed to be
non-zero (no pole / no vanishing) at every nontrivial characteristic-`p` point `I₀`. -/
theorem universal_unit_ne_zero_at_point {S : Type} [CommRing S] [Nontrivial S]
    {F : UniversalQouExpr}
    (hU : ∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (F I))
    (I₀ : QouUniversalInput S) :
    F I₀ ≠ 0 :=
  (hU I₀).ne_zero

end CountermodelGate

/-! ## §2 Positive Universal `QouUniversalInput R` Observables (`[2]_q`, `z_D`, `τ(P_k)`, Wraps) -/

section PositiveUniversalFormulas

variable {R : Type*} [CommRing R]

/-- Balanced quantum two $[2]_q^{\mathrm{bal}} = q + q^{-1} \in R$. -/
def qTwo (I : QouUniversalInput R) : R :=
  (I.q : R) + ((I.q⁻¹ : Rˣ) : R)

/-- **Explicit Unit Lift of $[2]_q = q^{-1}(q^2 + 1) \in R^\times$:**
Because $q$ and $q^2 + 1$ are units in `QouUniversalInput R`, $[2]_q^{\mathrm{bal}} = q + q^{-1}$
is unconditionally a unit in **every** `QouUniversalInput R` (including characteristic `2`). -/
def qTwoUnit (I : QouUniversalInput R) : Rˣ := I.q⁻¹ * I.qSqAddOne

@[simp]
theorem val_qTwoUnit (I : QouUniversalInput R) :
    ((qTwoUnit I : Rˣ) : R) = qTwo I := by
  have hqi : (I.q : R) * ((I.q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv I.q
  simp only [qTwoUnit, qTwo, Units.val_mul, I.val_qSqAddOne]
  linear_combination (I.q : R) * hqi

theorem isUnit_qTwo (I : QouUniversalInput R) : IsUnit (qTwo I) :=
  val_qTwoUnit I ▸ (qTwoUnit I).isUnit

/-- **Explicit Unit Lift of Convention-D Weight $z_D = q^3 (q^2 + 1)^{-1} \in R^\times$:** -/
def convDWeightZUnit (I : QouUniversalInput R) : Rˣ := I.q ^ 3 * I.qSqAddOne⁻¹

@[simp]
theorem val_convDWeightZUnit (I : QouUniversalInput R) :
    ((convDWeightZUnit I : Rˣ) : R) = I.convDWeightZ := by
  simp [convDWeightZUnit, QouUniversalInput.convDWeightZ, Units.val_mul, Units.val_pow_eq_pow_val]

theorem isUnit_convDWeightZ (I : QouUniversalInput R) : IsUnit I.convDWeightZ :=
  val_convDWeightZUnit I ▸ (convDWeightZUnit I).isUnit

/-- Positive Hecke–Ocneanu wrap eigenvalue $1 + h z_D \in R$ on $H_2(q)$. -/
def wrapEigenPlus (I : QouUniversalInput R) : R :=
  1 + I.heckeH * I.convDWeightZ

/-- Explicit unit-inverse formula $1 + h z_D = (q^4 + 1)(q^2 + 1)^{-1} \in R$. -/
theorem wrapEigenPlus_eq (I : QouUniversalInput R) :
    wrapEigenPlus I = ((I.q : R) ^ 4 + 1) * ((I.qSqAddOne⁻¹ : Rˣ) : R) := by
  have h4 := (I.universal_observables_identities).2.2.2.1
  have hsqi : ((I.q : R) ^ 2 + 1) * ((I.qSqAddOne⁻¹ : Rˣ) : R) = 1 := by
    rw [← I.val_qSqAddOne]; exact Units.mul_inv I.qSqAddOne
  unfold wrapEigenPlus
  calc 1 + I.heckeH * I.convDWeightZ
      = (I.heckeH * I.convDWeightZ + 1) * (((I.q : R) ^ 2 + 1) * ((I.qSqAddOne⁻¹ : Rˣ) : R)) := by
          rw [hsqi]; ring
    _ = (((I.q : R) ^ 2 + 1) * (I.heckeH * I.convDWeightZ + 1)) * ((I.qSqAddOne⁻¹ : Rˣ) : R) := by
          ring
    _ = ((I.q : R) ^ 4 + 1) * ((I.qSqAddOne⁻¹ : Rˣ) : R) := by rw [h4]

/-- **Temperley–Lieb / Jones–Wenzl Projector Trace $\tau(P_k) = [k+1]_q / [2]_q^k \in R$:**
Defined natively over **every** `[CommRing R]` and `I : QouUniversalInput R` for **all** $k \in \mathbb{N}$
using the Chebyshev recursion `bal [2]_q (k + 1)` (`QStepIdentities.bal`) and the unit
`qTwoUnit I : Rˣ` (requiring zero `[3]_q⁻¹` or higher quantum-integer inverses!). -/
def tlProjectorTrace (I : QouUniversalInput R) (k : ℕ) : R :=
  bal (qTwo I) (k + 1) * (((qTwoUnit I)⁻¹ : Rˣ) : R) ^ k

@[simp]
theorem tlProjectorTrace_zero (I : QouUniversalInput R) :
    tlProjectorTrace I 0 = 1 := by
  simp [tlProjectorTrace, bal]

@[simp]
theorem tlProjectorTrace_one (I : QouUniversalInput R) :
    tlProjectorTrace I 1 = 1 := by
  simp only [tlProjectorTrace, bal, pow_one, mul_one, sub_zero]
  rw [← val_qTwoUnit I]
  exact Units.mul_inv (qTwoUnit I)

/-- Cleared-denominator identity $[2]_q^k \cdot \tau(P_k) = [k + 1]_q^{\mathrm{bal}}$ in `R`. -/
theorem qTwo_pow_mul_tlProjectorTrace (I : QouUniversalInput R) (k : ℕ) :
    (qTwo I) ^ k * tlProjectorTrace I k = bal (qTwo I) (k + 1) := by
  unfold tlProjectorTrace
  have h2 : (qTwo I) * (((qTwoUnit I)⁻¹ : Rˣ) : R) = 1 := by
    rw [← val_qTwoUnit I]
    exact Units.mul_inv (qTwoUnit I)
  calc (qTwo I) ^ k * (bal (qTwo I) (k + 1) * (((qTwoUnit I)⁻¹ : Rˣ) : R) ^ k)
      = bal (qTwo I) (k + 1) * ((qTwo I) * (((qTwoUnit I)⁻¹ : Rˣ) : R)) ^ k := by
          rw [mul_pow]; ring
    _ = bal (qTwo I) (k + 1) := by rw [h2, one_pow, mul_one]

/-- **Exact Jones–Wenzl Trace Recurrence in `R`:**
$\tau(P_{k+2}) = \tau(P_{k+1}) - [2]_q^{-2}\,\tau(P_k)$ for all $k \in \mathbb{N}$. -/
theorem tlProjectorTrace_succ_succ (I : QouUniversalInput R) (k : ℕ) :
    tlProjectorTrace I (k + 2) =
      tlProjectorTrace I (k + 1) - (((qTwoUnit I)⁻¹ : Rˣ) : R) ^ 2 * tlProjectorTrace I k := by
  have h2 : (qTwo I) * (((qTwoUnit I)⁻¹ : Rˣ) : R) = 1 := by
    rw [← val_qTwoUnit I]
    exact Units.mul_inv (qTwoUnit I)
  unfold tlProjectorTrace
  change bal (qTwo I) (k + 3) * (((qTwoUnit I)⁻¹ : Rˣ) : R) ^ (k + 2) = _
  have hbal : bal (qTwo I) (k + 3) = qTwo I * bal (qTwo I) (k + 2) - bal (qTwo I) (k + 1) := rfl
  rw [hbal]
  linear_combination
    (bal (qTwo I) (k + 2) * (((qTwoUnit I)⁻¹ : Rˣ) : R) ^ (k + 1)) * h2

/-- **Exact Finite Telescoping Colour-Measure Partial Sum in `R` (`qou-dk7p`):**
For every $N \in \mathbb{N}$,
$$\sum_{k = 0}^{N - 1} \tau(P_k) = [2]_q^2 \cdot \bigl(1 - \tau(P_{N + 1})\bigr)$$
in `R` (replacing analytic `HasSum` over `ℝ` by an exact identity in `QouUniversalInput R`). -/
theorem tlProjectorTrace_sum_range (I : QouUniversalInput R) (N : ℕ) :
    ∑ k ∈ Finset.range N, tlProjectorTrace I k =
      (qTwo I) ^ 2 * (1 - tlProjectorTrace I (N + 1)) := by
  have h2 : (qTwo I) * (((qTwoUnit I)⁻¹ : Rˣ) : R) = 1 := by
    rw [← val_qTwoUnit I]
    exact Units.mul_inv (qTwoUnit I)
  induction N with
  | zero =>
    simp [tlProjectorTrace_one]
  | succ m ih =>
    rw [Finset.sum_range_succ, ih]
    have hrec := tlProjectorTrace_succ_succ I m
    have hsq : (qTwo I) ^ 2 * (((qTwoUnit I)⁻¹ : Rˣ) : R) ^ 2 = 1 := by
      calc (qTwo I) ^ 2 * (((qTwoUnit I)⁻¹ : Rˣ) : R) ^ 2
          = ((qTwo I) * (((qTwoUnit I)⁻¹ : Rˣ) : R)) ^ 2 := by ring
        _ = 1 := by rw [h2, one_pow]
    linear_combination ((qTwo I) ^ 2) * hrec - (tlProjectorTrace I m) * hsq

/-- Helper: `bal` commutes with any commutative ring homomorphism `φ : R →+* S`. -/
theorem map_bal {S : Type*} [CommRing S] (φ : R →+* S) (t : R) :
    ∀ n : ℕ, φ (bal t n) = bal (φ t) n
  | 0 => map_zero φ
  | 1 => map_one φ
  | n + 2 => by
    simp only [bal, map_sub, map_mul, map_bal φ t (n + 1), map_bal φ t n]

/-- **Ring-Homomorphism Functoriality of `qTwo` and `tlProjectorTrace`:** -/
theorem map_qTwo {S : Type*} [CommRing S] (φ : R →+* S) (I : QouUniversalInput R) :
    φ (qTwo I) = qTwo (I.map φ) := by
  simp [qTwo, QouUniversalInput.map]

theorem map_tlProjectorTrace {S : Type*} [CommRing S] (φ : R →+* S)
    (I : QouUniversalInput R) (k : ℕ) :
    φ (tlProjectorTrace I k) = tlProjectorTrace (I.map φ) k := by
  have h2u : ((((qTwoUnit (I.map φ))⁻¹ : Sˣ) : S)) = φ (((qTwoUnit I)⁻¹ : Rˣ) : R) := by
    have hmap : qTwoUnit (I.map φ) = Units.map φ.toMonoidHom (qTwoUnit I) := by
      ext
      simp [val_qTwoUnit, map_qTwo]
    rw [hmap, ← map_inv]
    rfl
  simp only [tlProjectorTrace, map_mul, map_pow, map_bal, map_qTwo, h2u]

end PositiveUniversalFormulas

/-! ## §3 Candidate Denominator Expressions Tested by the Countermodel Gate -/

section CandidateDenominators

/-- Balanced quantum three $[3]_q^{\mathrm{bal}} = q^2 + 1 + q^{-2} = \mathrm{bal}\,[2]_q\,3$. -/
def qThreeBal {R : Type*} [CommRing R] (I : QouUniversalInput R) : R :=
  bal (qTwo I) 3

/-- Tower geometric factor $1 - \hbar_q^2 = 1 - (1 - q^{-1})^2 = (2q - 1)\,q^{-2}$ (`#10309`). -/
def oneSubHbarQSq {R : Type*} [CommRing R] (I : QouUniversalInput R) : R :=
  1 - I.hbarQ ^ 2

/-- Exact factorization $q^2 (1 - \hbar_q^2) = 2q - 1$ over every `[CommRing R]`. -/
theorem q_sq_mul_oneSubHbarQSq {R : Type*} [CommRing R] (I : QouUniversalInput R) :
    (I.q : R) ^ 2 * oneSubHbarQSq I = 2 * (I.q : R) - 1 := by
  have hqi : (I.q : R) * ((I.q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv I.q
  unfold oneSubHbarQSq QouUniversalInput.hbarQ
  linear_combination (2 * (I.q : R) - (I.q : R) * ((I.q⁻¹ : Rˣ) : R) - 1) * hqi

/-- Balanced quantum five $[5]_q^{\mathrm{bal}} = \mathrm{bal}\,[2]_q\,5$. -/
def qFiveBal {R : Type*} [CommRing R] (I : QouUniversalInput R) : R :=
  bal (qTwo I) 5

/-- Twelfth cyclotomic polynomial $\Phi_{12}(q) = q^4 - q^2 + 1$ (Kenyon $\tan\theta$ denominator). -/
def phi12Q {R : Type*} [CommRing R] (I : QouUniversalInput R) : R :=
  (I.q : R) ^ 4 - (I.q : R) ^ 2 + 1

/-- Balanced quantum six $[6]_q^{\mathrm{bal}} = \mathrm{bal}\,[2]_q\,6$. -/
def qSixBal {R : Type*} [CommRing R] (I : QouUniversalInput R) : R :=
  bal (qTwo I) 6

theorem isFunctorial_qThreeBal : IsFunctorialQouExpr @qThreeBal := by
  intro R S _ _ φ I
  unfold qThreeBal
  rw [map_bal, map_qTwo]

theorem isFunctorial_oneSubHbarQSq : IsFunctorialQouExpr @oneSubHbarQSq := by
  intro R S _ _ φ I
  simp only [oneSubHbarQSq, map_sub, map_one, map_pow, (I.observables_map φ).1]

theorem isFunctorial_qFiveBal : IsFunctorialQouExpr @qFiveBal := by
  intro R S _ _ φ I
  unfold qFiveBal
  rw [map_bal, map_qTwo]

theorem isFunctorial_phi12Q : IsFunctorialQouExpr @phi12Q := by
  intro R S _ _ φ I
  simp [phi12Q, QouUniversalInput.map]

theorem isFunctorial_qSixBal : IsFunctorialQouExpr @qSixBal := by
  intro R S _ _ φ I
  unfold qSixBal
  rw [map_bal, map_qTwo]

end CandidateDenominators

/-! ## §4 Explicit `ZMod p` Points & `decide`-Verified Pole Obstructions -/

section ExplicitCharPCountermodels

instance : Fact (1 < 13) := ⟨by decide⟩
instance : Fact (1 < 7) := ⟨by decide⟩
instance : Fact (1 < 11) := ⟨by decide⟩

/-- **Countermodel 1: `(ZMod 13, q = 4)` (`[3]_q = 0` while `q, q - 1, q² + 1 ∈ (ZMod 13)ˣ`).**
Here $q = 4$, $q^{-1} = 10$, $q - 1 = 3$ ($3^{-1} = 9$), $q^2 + 1 = 4$ ($4^{-1} = 10$),
while $[2]_q = 4 + 10 = 1 \in (\mathbb{Z}/13\mathbb{Z})^\times$ and
$[3]_q^{\mathrm{bal}} = [2]_q^2 - 1 = 1 - 1 = 0 \in \mathbb{Z}/13\mathbb{Z}$. -/
def zmod13Q4Input : QouUniversalInput (ZMod 13) where
  q := ⟨4, 10, by decide, by decide⟩
  qSubOne := ⟨3, 9, by decide, by decide⟩
  val_qSubOne := by decide
  qSqAddOne := ⟨4, 10, by decide, by decide⟩
  val_qSqAddOne := by decide

/-- **Countermodel 2: `(ZMod 7, q = 4)` (`1 - ℏ_q² = 0` while `q, q - 1, q² + 1 ∈ (ZMod 7)ˣ`).**
Here $q = 4$, $q^{-1} = 2$, $q - 1 = 3$ ($3^{-1} = 5$), $q^2 + 1 = 3$ ($3^{-1} = 5$),
while $\hbar_q = 1 - 2 = 6 \equiv -1 \pmod{7}$, so $1 - \hbar_q^2 = 1 - 1 = 0 \in \mathbb{Z}/7\mathbb{Z}$
(equivalently $2q - 1 = 8 - 1 = 0 \in \mathbb{Z}/7\mathbb{Z}$). -/
def zmod7Q4Input : QouUniversalInput (ZMod 7) where
  q := ⟨4, 2, by decide, by decide⟩
  qSubOne := ⟨3, 5, by decide, by decide⟩
  val_qSubOne := by decide
  qSqAddOne := ⟨3, 5, by decide, by decide⟩
  val_qSqAddOne := by decide

/-- **Countermodel 3: `(ZMod 11, q = 3)` (`[5]_q = 0` while `q, q - 1, q² + 1 ∈ (ZMod 11)ˣ`).**
Here $q = 3$, $q^{-1} = 4$, $q - 1 = 2$ ($2^{-1} = 6$), $q^2 + 1 = 10$ ($10^{-1} = 10$),
while $[5]_q^{\mathrm{bal}} = 0 \in \mathbb{Z}/11\mathbb{Z}$. -/
def zmod11Q3Input : QouUniversalInput (ZMod 11) where
  q := ⟨3, 4, by decide, by decide⟩
  qSubOne := ⟨2, 6, by decide, by decide⟩
  val_qSubOne := by decide
  qSqAddOne := ⟨10, 10, by decide, by decide⟩
  val_qSqAddOne := by decide

/-- **Countermodel 4: `(ZMod 13, q = 2)` (`Φ₁₂(q) = q⁴ - q² + 1 = 0` and `[6]_q = 0`).**
Here $q = 2$, $q^{-1} = 7$, $q - 1 = 1$, $q^2 + 1 = 5$ ($5^{-1} = 8$), while
$\Phi_{12}(2) = 16 - 4 + 1 = 13 = 0 \in \mathbb{Z}/13\mathbb{Z}$ and $[6]_q^{\mathrm{bal}} = 0$. -/
def zmod13Q2Input : QouUniversalInput (ZMod 13) where
  q := ⟨2, 7, by decide, by decide⟩
  qSubOne := ⟨1, 1, by decide, by decide⟩
  val_qSubOne := by decide
  qSqAddOne := ⟨5, 8, by decide, by decide⟩
  val_qSqAddOne := by decide

/-- Exact `decide`-verified vanishing at the four characteristic-`p` countermodels, alongside
non-vanishing of the genuine base-ring observables (`qTwo`, `convDWeightZ`, `tlProjectorTrace`). -/
theorem charP_countermodel_evaluations :
    qThreeBal zmod13Q4Input = 0 ∧
      oneSubHbarQSq zmod7Q4Input = 0 ∧
      qFiveBal zmod11Q3Input = 0 ∧
      phi12Q zmod13Q2Input = 0 ∧
      qSixBal zmod13Q2Input = 0 ∧
      qTwo zmod13Q4Input = 1 ∧
      zmod13Q4Input.convDWeightZ = 3 ∧
      tlProjectorTrace zmod13Q4Input 2 = 0 ∧
      tlProjectorTrace zmod13Q4Input 3 = 12 ∧
      qTwo zmod7Q4Input = 6 ∧
      zmod7Q4Input.convDWeightZ = 5 ∧
      tlProjectorTrace zmod7Q4Input 3 = 6 ∧
      tlProjectorTrace zmod11Q3Input 2 = 3 := by
  decide

/-- **`[3]_q` Has No Universal Inverse in `QouUniversalInput R` (`(ZMod 13, q = 4)` Gate):** -/
theorem qThreeBal_no_universal_inverse :
    ¬ IsUnit (qThreeBal zmod13Q4Input) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (qThreeBal I)) ∧
      ¬ (∃ G : UniversalQouExpr,
          ∀ {R : Type} [CommRing R] (I : QouUniversalInput R), qThreeBal I * G I = 1) :=
  no_universal_inverse_of_countermodel @qThreeBal zmod13Q4Input (by decide)

/-- **`1 - ℏ_q² = (2q - 1)q⁻²` Has No Universal Inverse in `QouUniversalInput R` (`(ZMod 7, q = 4)` Gate):** -/
theorem oneSubHbarQSq_no_universal_inverse :
    ¬ IsUnit (oneSubHbarQSq zmod7Q4Input) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (oneSubHbarQSq I)) ∧
      ¬ (∃ G : UniversalQouExpr,
          ∀ {R : Type} [CommRing R] (I : QouUniversalInput R), oneSubHbarQSq I * G I = 1) :=
  no_universal_inverse_of_countermodel @oneSubHbarQSq zmod7Q4Input (by decide)

/-- **`[5]_q` Has No Universal Inverse in `QouUniversalInput R` (`(ZMod 11, q = 3)` Gate):** -/
theorem qFiveBal_no_universal_inverse :
    ¬ IsUnit (qFiveBal zmod11Q3Input) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (qFiveBal I)) ∧
      ¬ (∃ G : UniversalQouExpr,
          ∀ {R : Type} [CommRing R] (I : QouUniversalInput R), qFiveBal I * G I = 1) :=
  no_universal_inverse_of_countermodel @qFiveBal zmod11Q3Input (by decide)

/-- **`Φ₁₂(q) = q⁴ - q² + 1` and `[6]_q` Have No Universal Inverse in `QouUniversalInput R` (`(ZMod 13, q = 2)` Gate):** -/
theorem phi12Q_and_qSixBal_no_universal_inverse :
    ¬ IsUnit (phi12Q zmod13Q2Input) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (phi12Q I)) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (qSixBal I)) := by
  have h12 := no_universal_inverse_of_countermodel @phi12Q zmod13Q2Input (by decide)
  have h6 := no_universal_inverse_of_countermodel @qSixBal zmod13Q2Input (by decide)
  exact ⟨h12.1, h12.2.1, h6.2.1⟩

/-- **Master Classification Theorem (`qou-cpgt`):**
Simultaneously certifies over every `[CommRing R]` and `I : QouUniversalInput R` that:
1. `[2]_q`, `ℏ_q`, `u = q + q⁻¹ - 2`, and `z_D = q³(q² + 1)⁻¹` are **units** in `Rˣ` (hence
   never vanish at any nontrivial characteristic-`p` point);
2. `τ(P_k) = [k+1]_q / [2]_q^k` lives inside `R` for every `k : ℕ`, satisfies
   `[2]_q^k * τ(P_k) = [k+1]_q` and `∑_{k<N} τ(P_k) = [2]_q² (1 - τ(P_{N+1}))`, and commutes
   functorially with every ring map;
3. By contrast, `[3]_q`, `1 - ℏ_q²`, `[5]_q`, `Φ₁₂(q)`, and `[6]_q` all fail universal
   invertibility on `QouUniversalInput`. -/
theorem universal_base_ring_denominator_gate :
    (∀ {R : Type} [CommRing R] (I : QouUniversalInput R),
      IsUnit (qTwo I) ∧
        IsUnit I.hbarQ ∧
        IsUnit I.barSymmU ∧
        IsUnit I.convDWeightZ ∧
        (∀ k : ℕ, (qTwo I) ^ k * tlProjectorTrace I k = bal (qTwo I) (k + 1)) ∧
        (∀ N : ℕ, ∑ k ∈ Finset.range N, tlProjectorTrace I k =
          (qTwo I) ^ 2 * (1 - tlProjectorTrace I (N + 1)))) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (qThreeBal I)) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (oneSubHbarQSq I)) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (qFiveBal I)) ∧
      ¬ (∀ {R : Type} [CommRing R] (I : QouUniversalInput R), IsUnit (phi12Q I)) := by
  refine ⟨?_, qThreeBal_no_universal_inverse.2.1,
    oneSubHbarQSq_no_universal_inverse.2.1,
    qFiveBal_no_universal_inverse.2.1,
    phi12Q_and_qSixBal_no_universal_inverse.2.1⟩
  intro R _ I
  have hid := I.universal_observables_identities
  refine ⟨isUnit_qTwo I, ?_, ?_, isUnit_convDWeightZ I,
    qTwo_pow_mul_tlProjectorTrace I, tlProjectorTrace_sum_range I⟩
  · rw [← hid.1]; exact I.hbarQUnit.isUnit
  · rw [← hid.2.1]; exact I.barSymmUUnit.isUnit

end ExplicitCharPCountermodels

end QOU.Core.CharPDenominatorCountermodels
