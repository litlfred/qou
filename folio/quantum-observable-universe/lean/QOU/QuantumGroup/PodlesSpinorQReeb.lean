/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesSpinorDirac

/-!
# The `q`-Reeb derivation on Podleś spinors is the `q`-integer chirality `diag(1, −q²)`

Owner, 2026-12-07 (card): *"Derive it from a q-Levi-Civita"*. Audit:
`docs/audits/2026-12-07-spinor-module-categorical-dirac.md` §8.

`PodlesSpinorModule` read the Reeb derivation on Podleś spinors as the classical weight `n ↦ n`,
giving `Γ = diag(1, −1)`. At `q ≠ 1` the Reeb field of the corpus is Woronowicz's Cartan field
`(1 − q⁻²)⁻¹(id − R)` (`OqSU2WoronowiczCartan`), with `R` the torus step `u = q⁻²`. It is also the
vertical part of Majid's `q`-monopole spin connection, `ω(tⁿ) = [n; q²] e⁰` (math/0307351, eq. 13,
his convention `q ↔ q⁻¹`). On weight `n` it acts by the `q`-integer, so on Podleś spinors it is
`Γ_q = diag([1], [−1]) = diag(1, −q²)`: not an involution.

## Results (sorry-free, any commutative ring, any unit `q`; no fraction in any statement)

* `qreeb_F`: on `F n`, `x − R x = (1 − q^{−2n}) x`.
* `qreeb_plus`, `qreeb_minus`: on `F 1` it is `(1 − q⁻²)·1`, on `F (−1)` it is `(1 − q⁻²)·(−q²)`.
* `qChirality_anticomm`: for an odd `D` and `Γ_t = P − t(1 − P)`, `Γ_t D + D Γ_t = (1 − t) D`.
* `qChirality_sq`: `Γ_t² = P + t²(1 − P)`.
* `corpus_q_sq`, `podles_corpus_q_sq`: `(q⁻¹D + bΓ_q)² = q⁻²D² + q⁻¹b(1 − q²)D + b²(P + q⁴(1 − P))`.
  The cross term no longer cancels: the `q`-lift adds a term linear in `D`, of order `ℏ_q(1 − q²)`.
* `lowest_charpoly_alpha`, `lowest_charpoly_beta`: on the lowest spinors `(α, 0)`, `(0, β)`,
  `𝒟² = b(1 − q²)𝒟 + (q⁻² + q²b²)`. So the two lowest eigenvalues are the roots of
  `λ² − b(1 − q²)λ − (q⁻² + q²b²)`: no longer `±` a single value.

Scope: this settles the `q`-form of the orbital lift and shows it is what the monopole spin
connection's vertical part gives. It does not settle the Levi-Civita factor `m` on `SU_q(2)`
spinors, which needs a `q`-Levi-Civita spin connection on `SU_q(2)` itself (audit §8).
-/

namespace QOU.QuantumGroup.PodlesSpinorQReeb

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule
open QOU.QuantumGroup.PodlesSpinorDirac

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The torus step of Woronowicz's Cartan field: `(α, β, γ, δ) ↦ (q⁻²α, q²β, q⁻²γ, q²δ)`. -/
noncomputable abbrev step : OqSU2 R q →ₐ[R] OqSU2 R q := torusScaleAlgHom q (q⁻¹ ^ 2) (q⁻¹ ^ 2)⁻¹

/-- **The `q`-Reeb difference on `F n`.** `x − R x = (1 − q^{−2n}) x`, i.e. Woronowicz's Cartan
field `(1 − q⁻²)⁻¹(id − R)` acts on weight `n` by the `q`-integer `[n]_{q⁻²}`. -/
theorem qreeb_F (n : ℤ) {x : OqSU2 R q} (hx : x ∈ F q n) :
    x - step q x = (1 - (((q⁻¹ ^ 2) ^ n : Rˣ) : R)) • x := by
  rw [step, torus_F q _ n hx]; module

/-- On positive spinors the `q`-Reeb difference is `(1 − q⁻²) · 1`. -/
theorem qreeb_plus {x : OqSU2 R q} (hx : x ∈ F q 1) :
    x - step q x = (1 - ((q⁻¹ ^ 2 : Rˣ) : R)) • x := by
  simpa using qreeb_F q 1 hx

/-- On negative spinors it is `(1 − q⁻²) · (−q²)`: the `q`-integer `[−1]_{q⁻²} = −q²`. -/
theorem qreeb_minus {x : OqSU2 R q} (hx : x ∈ F q (-1)) :
    x - step q x = ((1 - ((q⁻¹ ^ 2 : Rˣ) : R)) * (-((q : R) * q))) • x := by
  rw [qreeb_F q (-1) hx]
  congr 1
  have h2 : (q : R) ^ 2 * (((q ^ 2)⁻¹ : Rˣ) : R) = 1 := by
    rw [← Units.val_pow_eq_pow_val]; exact Units.mul_inv _
  simp only [zpow_neg, zpow_one, inv_pow, inv_inv, Units.val_pow_eq_pow_val]
  linear_combination (-1 : R) * h2

/-! ## The corpus operator with the `q`-chirality -/

section Abstract

variable {E : Type*} [Ring E] [Algebra R E] {P D : E}

/-- The `q`-chirality `Γ_t = P − t (1 − P)` of a splitting `P`. -/
def qChirality (P : E) (t : R) : E := P - t • (1 - P)

/-- **Anticommutator.** If `D` is odd for the splitting (`D = P D Q + Q D P`, `Q = 1 − P`),
then `Γ_t D + D Γ_t = (1 − t) D`. At `t = 1` this is oddness. -/
theorem qChirality_anticomm (hP : P * P = P) (hD : D = P * D * (1 - P) + (1 - P) * D * P)
    (t : R) : qChirality P t * D + D * qChirality P t = (1 - t) • D := by
  have hPQ : P * (1 - P) = 0 := by rw [mul_sub, mul_one, hP, sub_self]
  have hQP : (1 - P) * P = 0 := by rw [sub_mul, one_mul, hP, sub_self]
  set A := P * D * (1 - P) with hA
  set B := (1 - P) * D * P with hB
  have hPA : P * A = A := by rw [hA, ← mul_assoc, ← mul_assoc, hP]
  have hAP : A * P = 0 := by rw [hA, mul_assoc, hQP, mul_zero]
  have hPB : P * B = 0 := by rw [hB, ← mul_assoc, ← mul_assoc, hPQ, zero_mul, zero_mul]
  have hBP : B * P = B := by rw [hB, mul_assoc, hP]
  rw [hD]
  simp only [qChirality, sub_mul, mul_sub, add_mul, mul_add, Algebra.smul_mul_assoc,
    Algebra.mul_smul_comm, one_mul, mul_one, hPA, hAP, hPB, hBP]
  module

/-- `Γ_t² = P + t² (1 − P)`. -/
theorem qChirality_sq (hP : P * P = P) (t : R) :
    qChirality P t * qChirality P t = P + (t * t) • (1 - P) := by
  simp only [qChirality, sub_mul, mul_sub, one_mul, mul_one, Algebra.smul_mul_assoc,
    Algebra.mul_smul_comm, hP]
  module

/-- **The corpus operator with the `q`-chirality.**
`(a D + b Γ_t)² = a² D² + a b (1 − t) D + b² (P + t² (1 − P))`. -/
theorem corpus_q_sq (hP : P * P = P) (hD : D = P * D * (1 - P) + (1 - P) * D * P) (a b t : R) :
    corpusDirac a b D (qChirality P t) * corpusDirac a b D (qChirality P t) =
      (a * a) • (D * D) + (a * b * (1 - t)) • D + (b * b) • (P + (t * t) • (1 - P)) := by
  have hac := qChirality_anticomm hP hD t
  have hsq := qChirality_sq hP t
  have hDΓ : D * qChirality P t = (1 - t) • D - qChirality P t * D := by rw [← hac]; abel
  simp only [corpusDirac, add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
    hsq, hDΓ]
  module

end Abstract

/-! ## On Podleś spinors

Stated pointwise on `Spinor q = A × A`, as maps of the underlying pairs: `qchir`, `proj1` and the
corpus operator `qDirac` are written by their action, so no endomorphism-module structure is used
here. The abstract identities above are the algebra form of the same computation. -/

/-- The `q`-chirality on `A ⊕ A`: `diag(1, −q²)`, the `q`-Reeb field on `F 1 ⊕ F (−1)`
(`qreeb_plus`, `qreeb_minus`, after dividing by `1 − q⁻²`). -/
def qchir (p : Spinor q) : Spinor q := (p.1, -((q : R) * q) • p.2)

@[simp] theorem qchir_apply (p : Spinor q) : qchir q p = (p.1, -((q : R) * q) • p.2) := rfl

/-- The projection onto the first summand. -/
def proj1 (p : Spinor q) : Spinor q := (p.1, 0)

@[simp] theorem proj1_apply (p : Spinor q) : proj1 q p = (p.1, 0) := rfl

/-- `qchir` is the `q`-chirality `Γ_t = P − t(1 − P)` of `proj1` at `t = q²`, pointwise. -/
theorem qchir_eq (p : Spinor q) : qchir q p = proj1 q p - ((q : R) * q) • (p - proj1 q p) := by
  ext
  · simp
  · simp only [qchir_apply, proj1_apply, Prod.snd_sub, Prod.smul_snd, sub_zero]
    rw [zero_sub]; exact neg_smul ((q : R) * q) p.2

theorem proj1_idem (p : Spinor q) : proj1 q (proj1 q p) = proj1 q p := rfl

/-- The corpus operator `𝒟 = q⁻¹ D + b Γ_q` on spinors, written by its action. -/
noncomputable def qDirac (qinv b : R) (p : Spinor q) : Spinor q :=
  qinv • dirac q p + b • qchir q p

/-- **The corpus operator with the `q`-Reeb lift on Podleś spinors.**
`(q⁻¹D + bΓ_q)² = q⁻²D² + q⁻¹b(1 − q²)D + b²(P + q⁴(1 − P))`, pointwise. -/
theorem podles_corpus_q_sq (qinv b : R) (p : Spinor q) :
    qDirac q qinv b (qDirac q qinv b p) =
      (qinv * qinv) • dirac q (dirac q p) + (qinv * b * (1 - (q : R) * q)) • dirac q p +
        (b * b) • (proj1 q p + ((q : R) * q * ((q : R) * q)) • (p - proj1 q p)) := by
  simp only [qDirac, dirac_apply, qchir_apply, proj1_apply, map_add, map_smul,
    Prod.smul_mk, Prod.mk_add_mk, Prod.snd_sub, Prod.mk_sub_mk, smul_zero,
    sub_zero, sub_self]
  ext <;> simp <;> module

/-- **Lowest level.** On `(α, 0)` the corpus operator `𝒟 = q⁻¹D + bΓ_q` satisfies
`𝒟² = b(1 − q²)𝒟 + (q⁻² + q²b²)`: on the lowest Podleś spinors its eigenvalues are the roots
of `λ² − b(1 − q²)λ − (q⁻² + q²b²)`. -/
theorem lowest_charpoly_alpha (qinv b : R) :
    qDirac q qinv b (qDirac q qinv b (α q, 0)) =
      (b * (1 - (q : R) * q)) • qDirac q qinv b (α q, 0) +
      (qinv * qinv + (q : R) * q * (b * b)) • ((α q, 0) : Spinor q) := by
  simp only [qDirac, dirac_apply, qchir_apply, map_add, map_smul, map_zero, field_alpha,
    field_beta, Prod.smul_mk, Prod.mk_add_mk, smul_zero, zero_smul, add_zero, zero_add, smul_add,
    one_smul]
  ext <;> simp <;> module

/-- The same on `(0, β)`. -/
theorem lowest_charpoly_beta (qinv b : R) :
    qDirac q qinv b (qDirac q qinv b (0, β q)) =
      (b * (1 - (q : R) * q)) • qDirac q qinv b (0, β q) +
      (qinv * qinv + (q : R) * q * (b * b)) • ((0, β q) : Spinor q) := by
  simp only [qDirac, dirac_apply, qchir_apply, map_add, map_smul, map_zero, field_alpha,
    field_beta, Prod.smul_mk, Prod.mk_add_mk, smul_zero, zero_smul, add_zero, zero_add, smul_add,
    one_smul, neg_smul]
  ext <;> simp <;> module

/-! ## The Levi-Civita lift factor from the Beggs–Majid connection (audit §9)

Beggs–Majid (arXiv 0904.0539, Thm 6.2.3) give the torsion-free, metric-preserving,
`*`-compatible connection on `C_q[SU_2]` with the 3D calculus, for the diagonal left-invariant,
right-`U(1)`-invariant metric `(g₊₊, g₀₀, g₋₋) = (a, g, b)`. Its fibre coefficient `n₊`
(`∇e^± ∋ n_± e⁰ ⊗ e^±`) is a root of a quadratic. Writing the lift factor as
`m = 1 − q⁴ n₊ / (1 + q²)` (the share of the left Maurer–Cartan value `n₊ = (1 + q²)/q⁴` that is
not taken), the quadratic becomes `bmQuad = 0` below. The connection data are cited; what is
proved here is ring arithmetic on them. -/

section LeviCivita

variable {S : Type*} [CommRing S]

/-- The lift-factor quadratic `a(1 − q²)(1 + q²)² m² − (1 + q²)(a + b + g q²(1 − q²)) m + g q²`. -/
def bmQuad (q a b g m : S) : S :=
  a * (1 - q ^ 2) * (1 + q ^ 2) ^ 2 * m ^ 2 - (1 + q ^ 2) * (a + b + g * q ^ 2 * (1 - q ^ 2)) * m +
    g * q ^ 2

/-- **Classical limit.** At `q = 1` the quadratic is linear: `g − 2(a + b) m`, so
`2(a + b) m = g`, and the round metric `g = a + b` gives `m = ½` (stated as `2m = 1`). -/
theorem bmQuad_one (a b g m : S) : bmQuad 1 a b g m = g - 2 * (a + b) * m := by
  simp only [bmQuad]; ring

/-- **The `q`-round metric gives the `q`-half.** If `q⁴ g₀₀ = q² g₊₊ + g₋₋` and
`(1 + q²) m = 1`, then `m` solves the quadratic: the Levi-Civita lift factor is
`m = 1/(1 + q²) = q⁻¹/[2]_q`, the ratio `[1; q²]/[2; q²]` of Majid's monopole on spinors and on
forms. At `q = 1` the metric condition is `g₀₀ = g₊₊ + g₋₋` and `m = ½`. -/
theorem bmQuad_qhalf {q a b g m : S} (hm : (1 + q ^ 2) * m = 1)
    (hg : q ^ 4 * g = q ^ 2 * a + b) : bmQuad q a b g m = 0 := by
  simp only [bmQuad]
  linear_combination (a * (1 - q ^ 2) * ((1 + q ^ 2) * m + 1) -
    (a + b + g * q ^ 2 * (1 - q ^ 2))) * hm + hg

end LeviCivita

end QOU.QuantumGroup.PodlesSpinorQReeb
