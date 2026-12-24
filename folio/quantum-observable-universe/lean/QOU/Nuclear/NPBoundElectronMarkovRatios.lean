import Mathlib.Tactic
import Mathlib.LinearAlgebra.Trace

/-!
# Markov ratios of the bound electron, computed on the weight spaces of `V^{⊗4}` (2026-12-18)

Companion of `QOU.Nuclear.NPBoundElectronVacuumRing`, which proves the vacuum-ring split of the
closed forms; here the closed forms themselves are derived. `V = R²` with the Jimbo `Ř`
(`Ř|aa⟩ = q|aa⟩`, `Ř|01⟩ = |10⟩`, `Ř|10⟩ = |01⟩ + h|10⟩`, `h = q − q⁻¹`) acts on `V^{⊗4}`; every
`σ_k` (`Ř` on strands `k, k+1`) preserves the number `m` of `1`s, so `V^{⊗4} = ⊕_m W_m`,
`dim W_m = C(4,m)`, and `K^{⊗4} = q^{2m−4}` on `W_m`. To stay in `ℤ[q]` we use the scaled
generators `s_k = q·σ_k` and `s̄_k = q·σ_k⁻¹ = s_k − (q² − 1)` (Hecke: `σ⁻¹ = σ − h`), written as
endomorphisms of `W_m = Fin (C(4,m)) → R` in the basis of `0/1` words in lexicographic order (the probe checks them against
the 16×16 action). For a word `w` with `|w|` letters,
`T'(w) := Σ_m q^{2m}·tr_{W_m}(s-word) = q^{4+|w|}·Tr_{V^{⊗4}}(K·w)`, the block-diagonal form of the
16×16 trace in the weight basis.

Words: nucleon `V³ = (σ₀σ₁⁻¹)³` on strands 0–2; γγ clasp `σ₂²` (electron strand 3 with quark
strand 2); Hopf loop `J = σ₂σ₁σ₀σ₀σ₁σ₂` (strand 3 round the nucleon). Over any commutative ring,
all identities are polynomial (`ring`). No `Field`, no division, no `native_decide`, no measured value.

* `P…_eq`: each prefix product is the previous one times the next generator.
* `tr_…`: the weight-space traces. `markov_V3 = −q²(q²+1)²·B(q)`.
* `clasp_ratio`: `T'(V³σ₂²)·(q²+1) = q²·T'(V³)·(q⁴+1)`, i.e. `Tr(K V³σ₂²)/Tr(K V³) = (q⁴+1)/(q²+1)`.
* `loop_ratio`: `T'(V³J)·(q²+1)·B = q⁶·T'(V³)·q²(q⁴+1)·A`, i.e. the Hopf-loop ratio
  `q²(q⁴+1)A/((q²+1)B)` of `NPBoundElectronVacuumRing`.
-/

namespace QOU.Nuclear.NPBoundElectronMarkovRatios

variable {R : Type*} [CommRing R]

local notation "π" => LinearMap.proj

/-- The trace of an endomorphism of `Fin n → R`, read in the standard basis. -/
theorem trace_pi {n : ℕ} (f : Module.End R (Fin n → R)) :
    LinearMap.trace R _ f = ∑ i, f (Pi.single i 1) i := by
  have hsum : f = ∑ i, (LinearMap.proj (R := R) (φ := fun _ : Fin n => R) i ∘ₗ f).smulRight
      (Pi.single i 1) := by
    refine LinearMap.ext fun v => ?_
    conv_lhs => rw [← Finset.univ_sum_single (f v)]
    simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smulRight_apply,
      LinearMap.comp_apply, LinearMap.coe_proj, Function.eval]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Pi.single_smul, smul_eq_mul, mul_one]
  conv_lhs => rw [hsum]
  simp only [map_sum, LinearMap.trace_smulRight, LinearMap.comp_apply, LinearMap.coe_proj,
    Function.eval]

/-- `q·σ_0` on `W_1`. -/
def g0_1 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q^2) • π 1, (q) • π 3, (q) • π 2 + (q^2 - 1) • π 3]

/-- `q·σ_0⁻¹` on `W_1`. -/
def g0i_1 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![π 0, π 1, (1 - q^2) • π 2 + (q) • π 3, (q) • π 2]

/-- `q·σ_1` on `W_1`. -/
def g1_1 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q) • π 2, (q) • π 1 + (q^2 - 1) • π 2, (q^2) • π 3]

/-- `q·σ_1⁻¹` on `W_1`. -/
def g1i_1 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![π 0, (1 - q^2) • π 1 + (q) • π 2, (q) • π 1, π 3]

/-- `q·σ_2` on `W_1`. -/
def g2_1 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q) • π 1, (q) • π 0 + (q^2 - 1) • π 1, (q^2) • π 2, (q^2) • π 3]

/-- `q·σ_2⁻¹` on `W_1`. -/
def g2i_1 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(1 - q^2) • π 0 + (q) • π 1, (q) • π 0, π 2, π 3]

/-- `q·σ_0` on `W_2`. -/
def g0_2 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q) • π 3, (q) • π 4, (q) • π 1 + (q^2 - 1) • π 3, (q) • π 2 + (q^2 - 1) • π 4, (q^2) • π 5]

/-- `q·σ_0⁻¹` on `W_2`. -/
def g0i_2 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![π 0, (1 - q^2) • π 1 + (q) • π 3, (1 - q^2) • π 2 + (q) • π 4, (q) • π 1, (q) • π 2, π 5]

/-- `q·σ_1` on `W_2`. -/
def g1_2 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q) • π 1, (q) • π 0 + (q^2 - 1) • π 1, (q^2) • π 2, (q^2) • π 3, (q) • π 5, (q) • π 4 + (q^2 - 1) • π 5]

/-- `q·σ_1⁻¹` on `W_2`. -/
def g1i_2 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(1 - q^2) • π 0 + (q) • π 1, (q) • π 0, π 2, π 3, (1 - q^2) • π 4 + (q) • π 5, (q) • π 4]

/-- `q·σ_2` on `W_2`. -/
def g2_2 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q) • π 2, (q) • π 1 + (q^2 - 1) • π 2, (q) • π 4, (q) • π 3 + (q^2 - 1) • π 4, (q^2) • π 5]

/-- `q·σ_2⁻¹` on `W_2`. -/
def g2i_2 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![π 0, (1 - q^2) • π 1 + (q) • π 2, (q) • π 1, (1 - q^2) • π 3 + (q) • π 4, (q) • π 3, π 5]

/-- `q·σ_0` on `W_3`. -/
def g0_3 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q) • π 1, (q) • π 0 + (q^2 - 1) • π 1, (q^2) • π 2, (q^2) • π 3]

/-- `q·σ_0⁻¹` on `W_3`. -/
def g0i_3 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(1 - q^2) • π 0 + (q) • π 1, (q) • π 0, π 2, π 3]

/-- `q·σ_1` on `W_3`. -/
def g1_3 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q) • π 2, (q) • π 1 + (q^2 - 1) • π 2, (q^2) • π 3]

/-- `q·σ_1⁻¹` on `W_3`. -/
def g1i_3 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![π 0, (1 - q^2) • π 1 + (q) • π 2, (q) • π 1, π 3]

/-- `q·σ_2` on `W_3`. -/
def g2_3 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q^2) • π 1, (q) • π 3, (q) • π 2 + (q^2 - 1) • π 3]

/-- `q·σ_2⁻¹` on `W_3`. -/
def g2i_3 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![π 0, π 1, (1 - q^2) • π 2 + (q) • π 3, (q) • π 2]

set_option maxHeartbeats 8000000 in
def P1_0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q^2) • π 1, (q) • π 3, (q) • π 2 + (q^2 - 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_0_eq (q : R) : P1_0 q = g0_1 q := rfl

set_option maxHeartbeats 8000000 in
def P1_01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^2) • π 0, (-q^4 + q^2) • π 1 + (q^3) • π 2, (q) • π 3, (q^2) • π 1 + (q^2 - 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i_eq (q : R) : P1_01i q = P1_0 q * g1i_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i, P1_0, g1i_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^4) • π 0, (-q^6 + q^4) • π 1 + (q^4) • π 3, (q^2) • π 2 + (q^3 - q) • π 3, (q^4) • π 1 + (q^3 - q) • π 2 + (q^4 - 2*q^2 + 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i0_eq (q : R) : P1_01i0 q = P1_01i q * g0_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i0, P1_01i, g0_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^4) • π 0, (q^8 - 2*q^6 + q^4) • π 1 + (-q^7 + q^5) • π 2 + (q^4) • π 3, (q^3) • π 1 + (q^3 - q) • π 3, (-q^6 + 2*q^4 - q^2) • π 1 + (q^5) • π 2 + (q^4 - 2*q^2 + 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i_eq (q : R) : P1_01i01i q = P1_01i0 q * g1i_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i, P1_01i0, g1i_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^6) • π 0, (q^10 - 2*q^8 + q^6) • π 1 + (q^5) • π 2 + (-q^8 + 2*q^6 - q^4) • π 3, (q^5) • π 1 + (q^4 - q^2) • π 2 + (q^5 - 2*q^3 + q) • π 3, (-q^8 + 2*q^6 - q^4) • π 1 + (q^5 - 2*q^3 + q) • π 2 + (2*q^6 - 3*q^4 + 3*q^2 - 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i0_eq (q : R) : P1_01i01i0 q = P1_01i01i q * g0_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i0, P1_01i01i, g0_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^6) • π 0, (-q^12 + 3*q^10 - 3*q^8 + 2*q^6) • π 1 + (q^11 - 2*q^9 + q^7) • π 2 + (-q^8 + 2*q^6 - q^4) • π 3, (-q^7 + 2*q^5 - q^3) • π 1 + (q^6) • π 2 + (q^5 - 2*q^3 + q) • π 3, (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 1 + (-q^9 + 2*q^7 - q^5) • π 2 + (2*q^6 - 3*q^4 + 3*q^2 - 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i_eq (q : R) : P1_01i01i01i q = P1_01i01i0 q * g1i_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i, P1_01i01i0, g1i_1] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3_1 (q : R) : LinearMap.trace R _ (P1_01i01i01i q) = -q^12 + 3*q^10 - 3*q^8 + 6*q^6 - 3*q^4 + 3*q^2 - 1 := by
  rw [trace_pi]; simp [P1_01i01i01i, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i2 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^7) • π 1, (-q^13 + 3*q^11 - 3*q^9 + 2*q^7) • π 0 + (-q^14 + 4*q^12 - 6*q^10 + 5*q^8 - 2*q^6) • π 1 + (q^13 - 2*q^11 + q^9) • π 2 + (-q^10 + 2*q^8 - q^6) • π 3, (-q^8 + 2*q^6 - q^4) • π 0 + (-q^9 + 3*q^7 - 3*q^5 + q^3) • π 1 + (q^8) • π 2 + (q^7 - 2*q^5 + q^3) • π 3, (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 0 + (q^12 - 4*q^10 + 7*q^8 - 7*q^6 + 4*q^4 - q^2) • π 1 + (-q^11 + 2*q^9 - q^7) • π 2 + (2*q^8 - 3*q^6 + 3*q^4 - q^2) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i2_eq (q : R) : P1_01i01i01i2 q = P1_01i01i01i q * g2_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i2, P1_01i01i01i, g2_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i22 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^8) • π 0 + (q^9 - q^7) • π 1, (-q^15 + 4*q^13 - 6*q^11 + 5*q^9 - 2*q^7) • π 0 + (-q^16 + 4*q^14 - 7*q^12 + 8*q^10 - 5*q^8 + 2*q^6) • π 1 + (q^15 - 2*q^13 + q^11) • π 2 + (-q^12 + 2*q^10 - q^8) • π 3, (-q^10 + 3*q^8 - 3*q^6 + q^4) • π 0 + (-q^11 + 3*q^9 - 4*q^7 + 3*q^5 - q^3) • π 1 + (q^10) • π 2 + (q^9 - 2*q^7 + q^5) • π 3, (q^13 - 4*q^11 + 7*q^9 - 7*q^7 + 4*q^5 - q^3) • π 0 + (q^14 - 4*q^12 + 8*q^10 - 10*q^8 + 8*q^6 - 4*q^4 + q^2) • π 1 + (-q^13 + 2*q^11 - q^9) • π 2 + (2*q^10 - 3*q^8 + 3*q^6 - q^4) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i22_eq (q : R) : P1_01i01i01i22 q = P1_01i01i01i2 q * g2_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i22, P1_01i01i01i2, g2_1] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3C_1 (q : R) : LinearMap.trace R _ (P1_01i01i01i22 q) = -q^16 + 4*q^14 - 7*q^12 + 11*q^10 - 7*q^8 + 5*q^6 - q^4 := by
  rw [trace_pi]; simp [P1_01i01i01i22, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i21 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^8) • π 2, (-q^15 + 3*q^13 - 3*q^11 + 2*q^9) • π 0 + (q^14 - 2*q^12 + q^10) • π 1 + (q^13 - 3*q^11 + 4*q^9 - 2*q^7) • π 2 + (-q^12 + 2*q^10 - q^8) • π 3, (-q^10 + 2*q^8 - q^6) • π 0 + (q^9) • π 1 + (2*q^8 - 3*q^6 + q^4) • π 2 + (q^9 - 2*q^7 + q^5) • π 3, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 0 + (-q^12 + 2*q^10 - q^8) • π 1 + (-q^11 + 4*q^9 - 6*q^7 + 4*q^5 - q^3) • π 2 + (2*q^10 - 3*q^8 + 3*q^6 - q^4) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i21_eq (q : R) : P1_01i01i01i21 q = P1_01i01i01i2 q * g1_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i21, P1_01i01i01i2, g1_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i210 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^9) • π 3, (-q^17 + 3*q^15 - 3*q^13 + 2*q^11) • π 0 + (q^16 - 2*q^14 + q^12) • π 1 + (-q^13 + 2*q^11 - q^9) • π 2 + (q^10 - q^8) • π 3, (-q^12 + 2*q^10 - q^8) • π 0 + (q^11) • π 1 + (q^10 - 2*q^8 + q^6) • π 2 + (q^11 - q^9) • π 3, (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 0 + (-q^14 + 2*q^12 - q^10) • π 1 + (2*q^11 - 3*q^9 + 3*q^7 - q^5) • π 2 + (q^12 - q^10) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i210_eq (q : R) : P1_01i01i01i210 q = P1_01i01i01i21 q * g0_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i210, P1_01i01i01i21, g0_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i2100 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^10) • π 2 + (q^11 - q^9) • π 3, (-q^19 + 3*q^17 - 3*q^15 + 2*q^13) • π 0 + (q^18 - 2*q^16 + q^14) • π 1 + (q^11 - q^9) • π 2 + (-q^14 + 3*q^12 - 3*q^10 + q^8) • π 3, (-q^14 + 2*q^12 - q^10) • π 0 + (q^13) • π 1 + (q^12 - q^10) • π 2 + (q^13 - q^11 - q^9 + q^7) • π 3, (q^17 - 3*q^15 + 4*q^13 - 3*q^11 + q^9) • π 0 + (-q^16 + 2*q^14 - q^12) • π 1 + (q^13 - q^11) • π 2 + (q^14 - 2*q^10 + 3*q^8 - q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i2100_eq (q : R) : P1_01i01i01i2100 q = P1_01i01i01i210 q * g0_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i2100, P1_01i01i01i210, g0_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i21001 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^11) • π 1 + (q^12 - q^10) • π 2 + (q^13 - q^11) • π 3, (-q^21 + 3*q^19 - 3*q^17 + 2*q^15) • π 0 + (q^12 - q^10) • π 1 + (q^19 - 2*q^17 + q^15 + q^13 - 2*q^11 + q^9) • π 2 + (-q^16 + 3*q^14 - 3*q^12 + q^10) • π 3, (-q^16 + 2*q^14 - q^12) • π 0 + (q^13 - q^11) • π 1 + (2*q^14 - 2*q^12 + q^10) • π 2 + (q^15 - q^13 - q^11 + q^9) • π 3, (q^19 - 3*q^17 + 4*q^15 - 3*q^13 + q^11) • π 0 + (q^14 - q^12) • π 1 + (-q^17 + 3*q^15 - 3*q^13 + q^11) • π 2 + (q^16 - 2*q^12 + 3*q^10 - q^8) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i21001_eq (q : R) : P1_01i01i01i21001 q = P1_01i01i01i2100 q * g1_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i21001, P1_01i01i01i2100, g1_1] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i210012 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^12) • π 0 + (q^13 - q^11) • π 1 + (q^14 - q^12) • π 2 + (q^15 - q^13) • π 3, (q^13 - q^11) • π 0 + (-q^22 + 3*q^20 - 3*q^18 + 2*q^16 + q^14 - 2*q^12 + q^10) • π 1 + (q^21 - 2*q^19 + q^17 + q^15 - 2*q^13 + q^11) • π 2 + (-q^18 + 3*q^16 - 3*q^14 + q^12) • π 3, (q^14 - q^12) • π 0 + (-q^17 + 3*q^15 - 3*q^13 + q^11) • π 1 + (2*q^16 - 2*q^14 + q^12) • π 2 + (q^17 - q^15 - q^13 + q^11) • π 3, (q^15 - q^13) • π 0 + (q^20 - 3*q^18 + 5*q^16 - 5*q^14 + 2*q^12) • π 1 + (-q^19 + 3*q^17 - 3*q^15 + q^13) • π 2 + (q^18 - 2*q^14 + 3*q^12 - q^10) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i210012_eq (q : R) : P1_01i01i01i210012 q = P1_01i01i01i21001 q * g2_1 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i210012, P1_01i01i01i21001, g2_1] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3J_1 (q : R) : LinearMap.trace R _ (P1_01i01i01i210012 q) = -q^22 + 3*q^20 - 2*q^18 + 4*q^16 - 3*q^14 + 3*q^12 := by
  rw [trace_pi]; simp [P1_01i01i01i210012, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P2_0 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q) • π 3, (q) • π 4, (q) • π 1 + (q^2 - 1) • π 3, (q) • π 2 + (q^2 - 1) • π 4, (q^2) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_0_eq (q : R) : P2_0 q = g0_2 q := rfl

set_option maxHeartbeats 8000000 in
def P2_01i (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^4 + q^2) • π 0 + (q^3) • π 1, (q) • π 3, (-q^3 + q) • π 4 + (q^2) • π 5, (q^2) • π 0 + (q^2 - 1) • π 3, (q) • π 2 + (-q^4 + 2*q^2 - 1) • π 4 + (q^3 - q) • π 5, (q^3) • π 4]

set_option maxHeartbeats 8000000 in
theorem P2_01i_eq (q : R) : P2_01i q = P2_0 q * g1i_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i, P2_0, g1i_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i0 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^6 + q^4) • π 0 + (q^4) • π 3, (q^2) • π 1 + (q^3 - q) • π 3, (-q^4 + q^2) • π 2 + (-q^5 + 2*q^3 - q) • π 4 + (q^4) • π 5, (q^4) • π 0 + (q^3 - q) • π 1 + (q^4 - 2*q^2 + 1) • π 3, (-q^5 + 2*q^3 - q) • π 2 + (-q^6 + 3*q^4 - 2*q^2 + 1) • π 4 + (q^5 - q^3) • π 5, (q^4) • π 2 + (q^5 - q^3) • π 4]

set_option maxHeartbeats 8000000 in
theorem P2_01i0_eq (q : R) : P2_01i0 q = P2_01i q * g0_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i0, P2_01i, g0_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q^8 - 2*q^6 + q^4) • π 0 + (-q^7 + q^5) • π 1 + (q^4) • π 3, (q^3) • π 0 + (q^3 - q) • π 3, (-q^4 + q^2) • π 2 + (q^7 - 2*q^5 + 3*q^3 - q) • π 4 + (-q^6 + 2*q^4 - q^2) • π 5, (-q^6 + 2*q^4 - q^2) • π 0 + (q^5) • π 1 + (q^4 - 2*q^2 + 1) • π 3, (-q^5 + 2*q^3 - q) • π 2 + (q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) • π 4 + (-q^7 + 3*q^5 - 2*q^3 + q) • π 5, (q^4) • π 2 + (-q^7 + 2*q^5 - q^3) • π 4 + (q^6 - q^4) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i_eq (q : R) : P2_01i01i q = P2_01i0 q * g1i_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i, P2_01i0, g1i_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i0 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q^10 - 2*q^8 + q^6) • π 0 + (q^5) • π 1 + (-q^8 + 2*q^6 - q^4) • π 3, (q^5) • π 0 + (q^4 - q^2) • π 1 + (q^5 - 2*q^3 + q) • π 3, (q^8 - 2*q^6 + 3*q^4 - q^2) • π 2 + (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 4 + (-q^8 + 2*q^6 - q^4) • π 5, (-q^8 + 2*q^6 - q^4) • π 0 + (q^5 - 2*q^3 + q) • π 1 + (2*q^6 - 3*q^4 + 3*q^2 - 1) • π 3, (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 2 + (q^10 - 4*q^8 + 6*q^6 - 5*q^4 + 3*q^2 - 1) • π 4 + (-q^9 + 3*q^7 - 2*q^5 + q^3) • π 5, (-q^8 + 2*q^6 - q^4) • π 2 + (-q^9 + 3*q^7 - 2*q^5 + q^3) • π 4 + (q^8 - q^6) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i0_eq (q : R) : P2_01i01i0 q = P2_01i01i q * g0_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i0, P2_01i01i, g0_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^12 + 3*q^10 - 3*q^8 + 2*q^6) • π 0 + (q^11 - 2*q^9 + q^7) • π 1 + (-q^8 + 2*q^6 - q^4) • π 3, (-q^7 + 2*q^5 - q^3) • π 0 + (q^6) • π 1 + (q^5 - 2*q^3 + q) • π 3, (q^8 - 2*q^6 + 3*q^4 - q^2) • π 2 + (-q^11 + 3*q^9 - 5*q^7 + 6*q^5 - 4*q^3 + q) • π 4 + (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 5, (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 0 + (-q^9 + 2*q^7 - q^5) • π 1 + (2*q^6 - 3*q^4 + 3*q^2 - 1) • π 3, (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 2 + (-q^12 + 4*q^10 - 7*q^8 + 9*q^6 - 7*q^4 + 4*q^2 - 1) • π 4 + (q^11 - 4*q^9 + 6*q^7 - 5*q^5 + 3*q^3 - q) • π 5, (-q^8 + 2*q^6 - q^4) • π 2 + (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 4 + (-q^10 + 3*q^8 - 2*q^6 + q^4) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i_eq (q : R) : P2_01i01i01i q = P2_01i01i0 q * g1i_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i, P2_01i01i0, g1i_2] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3_2 (q : R) : LinearMap.trace R _ (P2_01i01i01i q) = -2*q^12 + 6*q^10 - 6*q^8 + 10*q^6 - 6*q^4 + 6*q^2 - 2 := by
  rw [trace_pi]; simp [P2_01i01i01i, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i2 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^14 + 3*q^12 - 3*q^10 + 2*q^8) • π 0 + (q^12 - 2*q^10 + q^8) • π 2 + (-q^9 + 2*q^7 - q^5) • π 4, (-q^9 + 2*q^7 - q^5) • π 0 + (q^7) • π 2 + (q^6 - 2*q^4 + q^2) • π 4, (q^9 - 2*q^7 + 3*q^5 - q^3) • π 1 + (q^10 - 3*q^8 + 5*q^6 - 4*q^4 + q^2) • π 2 + (-q^12 + 3*q^10 - 5*q^8 + 6*q^6 - 4*q^4 + q^2) • π 3 + (-q^13 + 4*q^11 - 8*q^9 + 11*q^7 - 10*q^5 + 5*q^3 - q) • π 4 + (q^12 - 3*q^10 + 4*q^8 - 3*q^6 + q^4) • π 5, (q^12 - 3*q^10 + 4*q^8 - 3*q^6 + q^4) • π 0 + (-q^10 + 2*q^8 - q^6) • π 2 + (2*q^7 - 3*q^5 + 3*q^3 - q) • π 4, (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 1 + (q^11 - 4*q^9 + 7*q^7 - 7*q^5 + 4*q^3 - q) • π 2 + (-q^13 + 4*q^11 - 7*q^9 + 9*q^7 - 7*q^5 + 4*q^3 - q) • π 3 + (-q^14 + 5*q^12 - 11*q^10 + 16*q^8 - 16*q^6 + 11*q^4 - 5*q^2 + 1) • π 4 + (q^13 - 4*q^11 + 6*q^9 - 5*q^7 + 3*q^5 - q^3) • π 5, (-q^9 + 2*q^7 - q^5) • π 1 + (-q^10 + 3*q^8 - 3*q^6 + q^4) • π 2 + (q^12 - 3*q^10 + 4*q^8 - 3*q^6 + q^4) • π 3 + (q^13 - 4*q^11 + 7*q^9 - 7*q^7 + 4*q^5 - q^3) • π 4 + (-q^12 + 3*q^10 - 2*q^8 + q^6) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i2_eq (q : R) : P2_01i01i01i2 q = P2_01i01i01i q * g2_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i2, P2_01i01i01i, g2_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i22 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^16 + 3*q^14 - 3*q^12 + 2*q^10) • π 0 + (q^13 - 2*q^11 + q^9) • π 1 + (q^14 - 3*q^12 + 3*q^10 - q^8) • π 2 + (-q^10 + 2*q^8 - q^6) • π 3 + (-q^11 + 3*q^9 - 3*q^7 + q^5) • π 4, (-q^11 + 2*q^9 - q^7) • π 0 + (q^8) • π 1 + (q^9 - q^7) • π 2 + (q^7 - 2*q^5 + q^3) • π 3 + (q^8 - 3*q^6 + 3*q^4 - q^2) • π 4, (q^11 - 3*q^9 + 5*q^7 - 4*q^5 + q^3) • π 1 + (q^12 - 3*q^10 + 6*q^8 - 6*q^6 + 4*q^4 - q^2) • π 2 + (-q^14 + 4*q^12 - 8*q^10 + 11*q^8 - 10*q^6 + 5*q^4 - q^2) • π 3 + (-q^15 + 4*q^13 - 9*q^11 + 14*q^9 - 15*q^7 + 11*q^5 - 5*q^3 + q) • π 4 + (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 5, (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 0 + (-q^11 + 2*q^9 - q^7) • π 1 + (-q^12 + 3*q^10 - 3*q^8 + q^6) • π 2 + (2*q^8 - 3*q^6 + 3*q^4 - q^2) • π 3 + (2*q^9 - 5*q^7 + 6*q^5 - 4*q^3 + q) • π 4, (q^12 - 4*q^10 + 7*q^8 - 7*q^6 + 4*q^4 - q^2) • π 1 + (q^13 - 4*q^11 + 8*q^9 - 10*q^7 + 8*q^5 - 4*q^3 + q) • π 2 + (-q^15 + 5*q^13 - 11*q^11 + 16*q^9 - 16*q^7 + 11*q^5 - 5*q^3 + q) • π 3 + (-q^16 + 5*q^14 - 12*q^12 + 20*q^10 - 23*q^8 + 20*q^6 - 12*q^4 + 5*q^2 - 1) • π 4 + (q^15 - 4*q^13 + 6*q^11 - 5*q^9 + 3*q^7 - q^5) • π 5, (-q^11 + 3*q^9 - 3*q^7 + q^5) • π 1 + (-q^12 + 3*q^10 - 4*q^8 + 3*q^6 - q^4) • π 2 + (q^14 - 4*q^12 + 7*q^10 - 7*q^8 + 4*q^6 - q^4) • π 3 + (q^15 - 4*q^13 + 8*q^11 - 10*q^9 + 8*q^7 - 4*q^5 + q^3) • π 4 + (-q^14 + 3*q^12 - 2*q^10 + q^8) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i22_eq (q : R) : P2_01i01i01i22 q = P2_01i01i01i2 q * g2_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i22, P2_01i01i01i2, g2_2] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3C_2 (q : R) : LinearMap.trace R _ (P2_01i01i01i22 q) = -2*q^16 + 7*q^14 - 11*q^12 + 17*q^10 - 13*q^8 + 11*q^6 - 5*q^4 + 3*q^2 - 1 := by
  rw [trace_pi]; simp [P2_01i01i01i22, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i21 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^15 + 3*q^13 - 3*q^11 + 2*q^9) • π 1 + (q^14 - 2*q^12 + q^10) • π 2 + (-q^10 + 2*q^8 - q^6) • π 5, (-q^10 + 2*q^8 - q^6) • π 1 + (q^9) • π 2 + (q^7 - 2*q^5 + q^3) • π 5, (q^10 - 2*q^8 + 3*q^6 - q^4) • π 0 + (q^11 - 3*q^9 + 5*q^7 - 4*q^5 + q^3) • π 1 + (q^12 - 3*q^10 + 5*q^8 - 4*q^6 + q^4) • π 2 + (-q^14 + 3*q^12 - 5*q^10 + 6*q^8 - 4*q^6 + q^4) • π 3 + (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 4 + (-q^10 + 4*q^8 - 6*q^6 + 4*q^4 - q^2) • π 5, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 1 + (-q^12 + 2*q^10 - q^8) • π 2 + (2*q^8 - 3*q^6 + 3*q^4 - q^2) • π 5, (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 0 + (q^12 - 4*q^10 + 7*q^8 - 7*q^6 + 4*q^4 - q^2) • π 1 + (q^13 - 4*q^11 + 7*q^9 - 7*q^7 + 4*q^5 - q^3) • π 2 + (-q^15 + 4*q^13 - 7*q^11 + 9*q^9 - 7*q^7 + 4*q^5 - q^3) • π 3 + (q^14 - 4*q^12 + 6*q^10 - 5*q^8 + 3*q^6 - q^4) • π 4 + (-q^11 + 5*q^9 - 8*q^7 + 7*q^5 - 4*q^3 + q) • π 5, (-q^10 + 2*q^8 - q^6) • π 0 + (-q^11 + 3*q^9 - 3*q^7 + q^5) • π 1 + (-q^12 + 3*q^10 - 3*q^8 + q^6) • π 2 + (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 3 + (-q^13 + 3*q^11 - 2*q^9 + q^7) • π 4 + (2*q^10 - 4*q^8 + 3*q^6 - q^4) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i21_eq (q : R) : P2_01i01i01i21 q = P2_01i01i01i2 q * g1_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i21, P2_01i01i01i2, g1_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i210 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^16 + 3*q^14 - 3*q^12 + 2*q^10) • π 3 + (q^15 - 2*q^13 + q^11) • π 4 + (-q^12 + 2*q^10 - q^8) • π 5, (-q^11 + 2*q^9 - q^7) • π 3 + (q^10) • π 4 + (q^9 - 2*q^7 + q^5) • π 5, (q^12 - 2*q^10 + 3*q^8 - q^6) • π 0 + (-q^15 + 3*q^13 - 5*q^11 + 6*q^9 - 4*q^7 + q^5) • π 1 + (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 2 + (-q^16 + 4*q^14 - 7*q^12 + 8*q^10 - 5*q^8 + q^6) • π 3 + (q^15 - 3*q^13 + 4*q^11 - 2*q^9) • π 4 + (-q^12 + 4*q^10 - 6*q^8 + 4*q^6 - q^4) • π 5, (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 3 + (-q^13 + 2*q^11 - q^9) • π 4 + (2*q^10 - 3*q^8 + 3*q^6 - q^4) • π 5, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 0 + (-q^16 + 4*q^14 - 7*q^12 + 9*q^10 - 7*q^8 + 4*q^6 - q^4) • π 1 + (q^15 - 4*q^13 + 6*q^11 - 5*q^9 + 3*q^7 - q^5) • π 2 + (-q^17 + 5*q^15 - 10*q^13 + 12*q^11 - 9*q^9 + 4*q^7 - q^5) • π 3 + (q^16 - 4*q^14 + 6*q^12 - 4*q^10 + q^8) • π 4 + (-q^13 + 5*q^11 - 8*q^9 + 7*q^7 - 4*q^5 + q^3) • π 5, (-q^12 + 2*q^10 - q^8) • π 0 + (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 1 + (-q^14 + 3*q^12 - 2*q^10 + q^8) • π 2 + (q^16 - 4*q^14 + 6*q^12 - 4*q^10 + q^8) • π 3 + (-q^15 + 3*q^13 - 2*q^11) • π 4 + (2*q^12 - 4*q^10 + 3*q^8 - q^6) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i210_eq (q : R) : P2_01i01i01i210 q = P2_01i01i01i21 q * g0_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i210, P2_01i01i01i21, g0_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i2100 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^17 + 3*q^15 - 3*q^13 + 2*q^11) • π 1 + (q^16 - 2*q^14 + q^12) • π 2 + (-q^18 + 4*q^16 - 6*q^14 + 5*q^12 - 2*q^10) • π 3 + (q^17 - 3*q^15 + 3*q^13 - q^11) • π 4 + (-q^14 + 2*q^12 - q^10) • π 5, (-q^12 + 2*q^10 - q^8) • π 1 + (q^11) • π 2 + (-q^13 + 3*q^11 - 3*q^9 + q^7) • π 3 + (q^12 - q^10) • π 4 + (q^11 - 2*q^9 + q^7) • π 5, (q^14 - 2*q^12 + 3*q^10 - q^8) • π 0 + (-q^17 + 4*q^15 - 7*q^13 + 8*q^11 - 5*q^9 + q^7) • π 1 + (q^16 - 3*q^14 + 4*q^12 - 2*q^10) • π 2 + (-q^18 + 4*q^16 - 8*q^14 + 10*q^12 - 7*q^10 + 2*q^8) • π 3 + (q^17 - 3*q^15 + 4*q^13 - 2*q^11 - q^9 + q^7) • π 4 + (-q^14 + 4*q^12 - 6*q^10 + 4*q^8 - q^6) • π 5, (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 1 + (-q^14 + 2*q^12 - q^10) • π 2 + (q^16 - 4*q^14 + 7*q^12 - 7*q^10 + 4*q^8 - q^6) • π 3 + (-q^15 + 3*q^13 - 3*q^11 + q^9) • π 4 + (2*q^12 - 3*q^10 + 3*q^8 - q^6) • π 5, (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 0 + (-q^18 + 5*q^16 - 10*q^14 + 12*q^12 - 9*q^10 + 4*q^8 - q^6) • π 1 + (q^17 - 4*q^15 + 6*q^13 - 4*q^11 + q^9) • π 2 + (-q^19 + 5*q^17 - 11*q^15 + 15*q^13 - 12*q^11 + 6*q^9 - q^7) • π 3 + (q^18 - 4*q^16 + 6*q^14 - 4*q^12 + 2*q^8 - q^6) • π 4 + (-q^15 + 5*q^13 - 8*q^11 + 7*q^9 - 4*q^7 + q^5) • π 5, (-q^14 + 2*q^12 - q^10) • π 0 + (q^17 - 4*q^15 + 6*q^13 - 4*q^11 + q^9) • π 1 + (-q^16 + 3*q^14 - 2*q^12) • π 2 + (q^18 - 4*q^16 + 7*q^14 - 6*q^12 + 2*q^10) • π 3 + (-q^17 + 3*q^15 - 2*q^13 + q^9) • π 4 + (2*q^14 - 4*q^12 + 3*q^10 - q^8) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i2100_eq (q : R) : P2_01i01i01i2100 q = P2_01i01i01i210 q * g0_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i2100, P2_01i01i01i210, g0_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i21001 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^18 + 3*q^16 - 3*q^14 + 2*q^12) • π 0 + (-q^19 + 4*q^17 - 6*q^15 + 5*q^13 - 2*q^11) • π 1 + (q^18 - 2*q^16 + q^14) • π 2 + (-q^20 + 4*q^18 - 6*q^16 + 5*q^14 - 2*q^12) • π 3 + (-q^15 + 2*q^13 - q^11) • π 4 + (q^18 - 4*q^16 + 6*q^14 - 4*q^12 + q^10) • π 5, (-q^13 + 2*q^11 - q^9) • π 0 + (-q^14 + 3*q^12 - 3*q^10 + q^8) • π 1 + (q^13) • π 2 + (-q^15 + 3*q^13 - 3*q^11 + q^9) • π 3 + (q^12 - 2*q^10 + q^8) • π 4 + (2*q^13 - 4*q^11 + 3*q^9 - q^7) • π 5, (-q^18 + 4*q^16 - 7*q^14 + 8*q^12 - 5*q^10 + q^8) • π 0 + (-q^19 + 5*q^17 - 10*q^15 + 13*q^13 - 10*q^11 + 5*q^9 - q^7) • π 1 + (q^18 - 3*q^16 + 4*q^14 - 2*q^12) • π 2 + (-q^20 + 4*q^18 - 8*q^16 + 10*q^14 - 7*q^12 + 2*q^10) • π 3 + (-q^15 + 4*q^13 - 6*q^11 + 4*q^9 - q^7) • π 4 + (q^18 - 4*q^16 + 9*q^14 - 12*q^12 + 9*q^10 - 4*q^8 + q^6) • π 5, (q^16 - 3*q^14 + 4*q^12 - 3*q^10 + q^8) • π 0 + (q^17 - 4*q^15 + 7*q^13 - 7*q^11 + 4*q^9 - q^7) • π 1 + (-q^16 + 2*q^14 - q^12) • π 2 + (q^18 - 4*q^16 + 7*q^14 - 7*q^12 + 4*q^10 - q^8) • π 3 + (2*q^13 - 3*q^11 + 3*q^9 - q^7) • π 4 + (-q^16 + 5*q^14 - 8*q^12 + 7*q^10 - 4*q^8 + q^6) • π 5, (-q^19 + 5*q^17 - 10*q^15 + 12*q^13 - 9*q^11 + 4*q^9 - q^7) • π 0 + (-q^20 + 6*q^18 - 14*q^16 + 19*q^14 - 17*q^12 + 10*q^10 - 4*q^8 + q^6) • π 1 + (q^19 - 4*q^17 + 6*q^15 - 4*q^13 + q^11) • π 2 + (-q^21 + 5*q^19 - 11*q^17 + 15*q^15 - 12*q^13 + 6*q^11 - q^9) • π 3 + (-q^16 + 5*q^14 - 8*q^12 + 7*q^10 - 4*q^8 + q^6) • π 4 + (q^19 - 5*q^17 + 12*q^15 - 17*q^13 + 15*q^11 - 9*q^9 + 4*q^7 - q^5) • π 5, (q^18 - 4*q^16 + 6*q^14 - 4*q^12 + q^10) • π 0 + (q^19 - 5*q^17 + 9*q^15 - 8*q^13 + 4*q^11 - q^9) • π 1 + (-q^18 + 3*q^16 - 2*q^14) • π 2 + (q^20 - 4*q^18 + 7*q^16 - 6*q^14 + 2*q^12) • π 3 + (2*q^15 - 4*q^13 + 3*q^11 - q^9) • π 4 + (-q^18 + 5*q^16 - 8*q^14 + 7*q^12 - 3*q^10 + q^8) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i21001_eq (q : R) : P2_01i01i01i21001 q = P2_01i01i01i2100 q * g1_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i21001, P2_01i01i01i2100, g1_2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i210012 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^20 + 3*q^18 - 3*q^16 + 2*q^14) • π 0 + (q^19 - 2*q^17 + q^15) • π 1 + (q^18 - 3*q^16 + 4*q^14 - 2*q^12) • π 2 + (-q^16 + 2*q^14 - q^12) • π 3 + (-q^21 + 4*q^19 - 7*q^17 + 8*q^15 - 5*q^13 + q^11) • π 4 + (q^20 - 4*q^18 + 6*q^16 - 4*q^14 + q^12) • π 5, (-q^15 + 2*q^13 - q^11) • π 0 + (q^14) • π 1 + (2*q^13 - 3*q^11 + q^9) • π 2 + (q^13 - 2*q^11 + q^9) • π 3 + (-q^16 + 4*q^14 - 6*q^12 + 4*q^10 - q^8) • π 4 + (2*q^15 - 4*q^13 + 3*q^11 - q^9) • π 5, (-q^20 + 4*q^18 - 7*q^16 + 8*q^14 - 5*q^12 + q^10) • π 0 + (q^19 - 3*q^17 + 4*q^15 - 2*q^13) • π 1 + (q^18 - 3*q^16 + 7*q^14 - 8*q^12 + 5*q^10 - q^8) • π 2 + (-q^16 + 4*q^14 - 6*q^12 + 4*q^10 - q^8) • π 3 + (-q^21 + 4*q^19 - 9*q^17 + 15*q^15 - 17*q^13 + 12*q^11 - 5*q^9 + q^7) • π 4 + (q^20 - 4*q^18 + 9*q^16 - 12*q^14 + 9*q^12 - 4*q^10 + q^8) • π 5, (q^18 - 3*q^16 + 4*q^14 - 3*q^12 + q^10) • π 0 + (-q^17 + 2*q^15 - q^13) • π 1 + (-q^16 + 4*q^14 - 6*q^12 + 4*q^10 - q^8) • π 2 + (2*q^14 - 3*q^12 + 3*q^10 - q^8) • π 3 + (q^19 - 4*q^17 + 9*q^15 - 12*q^13 + 10*q^11 - 5*q^9 + q^7) • π 4 + (-q^18 + 5*q^16 - 8*q^14 + 7*q^12 - 4*q^10 + q^8) • π 5, (-q^21 + 5*q^19 - 10*q^17 + 12*q^15 - 9*q^13 + 4*q^11 - q^9) • π 0 + (q^20 - 4*q^18 + 6*q^16 - 4*q^14 + q^12) • π 1 + (q^19 - 4*q^17 + 9*q^15 - 12*q^13 + 9*q^11 - 4*q^9 + q^7) • π 2 + (-q^17 + 5*q^15 - 8*q^13 + 7*q^11 - 4*q^9 + q^7) • π 3 + (-q^22 + 5*q^20 - 12*q^18 + 21*q^16 - 25*q^14 + 21*q^12 - 12*q^10 + 5*q^8 - q^6) • π 4 + (q^21 - 5*q^19 + 12*q^17 - 17*q^15 + 15*q^13 - 9*q^11 + 4*q^9 - q^7) • π 5, (q^20 - 4*q^18 + 6*q^16 - 4*q^14 + q^12) • π 0 + (-q^19 + 3*q^17 - 2*q^15) • π 1 + (-q^18 + 4*q^16 - 6*q^14 + 4*q^12 - q^10) • π 2 + (2*q^16 - 4*q^14 + 3*q^12 - q^10) • π 3 + (q^21 - 4*q^19 + 9*q^17 - 12*q^15 + 9*q^13 - 4*q^11 + q^9) • π 4 + (-q^20 + 5*q^18 - 8*q^16 + 7*q^14 - 3*q^12 + q^10) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i210012_eq (q : R) : P2_01i01i01i210012 q = P2_01i01i01i21001 q * g2_2 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i210012, P2_01i01i01i21001, g2_2] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3J_2 (q : R) : LinearMap.trace R _ (P2_01i01i01i210012 q) = -q^22 + 3*q^20 - 3*q^18 + 7*q^16 - 6*q^14 + 7*q^12 - 3*q^10 + 3*q^8 - q^6 := by
  rw [trace_pi]; simp [P2_01i01i01i210012, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P3_0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q) • π 1, (q) • π 0 + (q^2 - 1) • π 1, (q^2) • π 2, (q^2) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_0_eq (q : R) : P3_0 q = g0_3 q := rfl

set_option maxHeartbeats 8000000 in
def P3_01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(-q^3 + q) • π 1 + (q^2) • π 2, (q) • π 0 + (-q^4 + 2*q^2 - 1) • π 1 + (q^3 - q) • π 2, (q^3) • π 1, (q^2) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i_eq (q : R) : P3_01i q = P3_0 q * g1i_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i, P3_0, g1i_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(-q^4 + q^2) • π 0 + (-q^5 + 2*q^3 - q) • π 1 + (q^4) • π 2, (-q^5 + 2*q^3 - q) • π 0 + (-q^6 + 3*q^4 - 2*q^2 + 1) • π 1 + (q^5 - q^3) • π 2, (q^4) • π 0 + (q^5 - q^3) • π 1, (q^4) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i0_eq (q : R) : P3_01i0 q = P3_01i q * g0_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i0, P3_01i, g0_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(-q^4 + q^2) • π 0 + (q^7 - 2*q^5 + 3*q^3 - q) • π 1 + (-q^6 + 2*q^4 - q^2) • π 2, (-q^5 + 2*q^3 - q) • π 0 + (q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) • π 1 + (-q^7 + 3*q^5 - 2*q^3 + q) • π 2, (q^4) • π 0 + (-q^7 + 2*q^5 - q^3) • π 1 + (q^6 - q^4) • π 2, (q^4) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i_eq (q : R) : P3_01i01i q = P3_01i0 q * g1i_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i, P3_01i0, g1i_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^8 - 2*q^6 + 3*q^4 - q^2) • π 0 + (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 1 + (-q^8 + 2*q^6 - q^4) • π 2, (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 0 + (q^10 - 4*q^8 + 6*q^6 - 5*q^4 + 3*q^2 - 1) • π 1 + (-q^9 + 3*q^7 - 2*q^5 + q^3) • π 2, (-q^8 + 2*q^6 - q^4) • π 0 + (-q^9 + 3*q^7 - 2*q^5 + q^3) • π 1 + (q^8 - q^6) • π 2, (q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i0_eq (q : R) : P3_01i01i0 q = P3_01i01i q * g0_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i0, P3_01i01i, g0_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^8 - 2*q^6 + 3*q^4 - q^2) • π 0 + (-q^11 + 3*q^9 - 5*q^7 + 6*q^5 - 4*q^3 + q) • π 1 + (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 2, (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 0 + (-q^12 + 4*q^10 - 7*q^8 + 9*q^6 - 7*q^4 + 4*q^2 - 1) • π 1 + (q^11 - 4*q^9 + 6*q^7 - 5*q^5 + 3*q^3 - q) • π 2, (-q^8 + 2*q^6 - q^4) • π 0 + (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 1 + (-q^10 + 3*q^8 - 2*q^6 + q^4) • π 2, (q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i_eq (q : R) : P3_01i01i01i q = P3_01i01i0 q * g1i_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i, P3_01i01i0, g1i_3] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3_3 (q : R) : LinearMap.trace R _ (P3_01i01i01i q) = -q^12 + 3*q^10 - 3*q^8 + 6*q^6 - 3*q^4 + 3*q^2 - 1 := by
  rw [trace_pi]; simp [P3_01i01i01i, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i2 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^10 - 2*q^8 + 3*q^6 - q^4) • π 0 + (-q^13 + 3*q^11 - 5*q^9 + 6*q^7 - 4*q^5 + q^3) • π 1 + (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 3, (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 0 + (-q^14 + 4*q^12 - 7*q^10 + 9*q^8 - 7*q^6 + 4*q^4 - q^2) • π 1 + (q^12 - 4*q^10 + 6*q^8 - 5*q^6 + 3*q^4 - q^2) • π 3, (-q^10 + 2*q^8 - q^6) • π 0 + (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 1 + (-q^11 + 3*q^9 - 2*q^7 + q^5) • π 3, (q^7) • π 2 + (q^8 - q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i2_eq (q : R) : P3_01i01i01i2 q = P3_01i01i01i q * g2_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i2, P3_01i01i01i, g2_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i22 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^12 - 2*q^10 + 3*q^8 - q^6) • π 0 + (-q^15 + 3*q^13 - 5*q^11 + 6*q^9 - 4*q^7 + q^5) • π 1 + (q^12 - 3*q^10 + 4*q^8 - 3*q^6 + q^4) • π 2 + (q^13 - 4*q^11 + 7*q^9 - 7*q^7 + 4*q^5 - q^3) • π 3, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 0 + (-q^16 + 4*q^14 - 7*q^12 + 9*q^10 - 7*q^8 + 4*q^6 - q^4) • π 1 + (q^13 - 4*q^11 + 6*q^9 - 5*q^7 + 3*q^5 - q^3) • π 2 + (q^14 - 5*q^12 + 10*q^10 - 11*q^8 + 8*q^6 - 4*q^4 + q^2) • π 3, (-q^12 + 2*q^10 - q^8) • π 0 + (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 1 + (-q^12 + 3*q^10 - 2*q^8 + q^6) • π 2 + (-q^13 + 4*q^11 - 5*q^9 + 3*q^7 - q^5) • π 3, (q^9 - q^7) • π 2 + (q^10 - q^8 + q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i22_eq (q : R) : P3_01i01i01i22 q = P3_01i01i01i2 q * g2_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i22, P3_01i01i01i2, g2_3] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3C_3 (q : R) : LinearMap.trace R _ (P3_01i01i01i22 q) = -q^16 + 4*q^14 - 7*q^12 + 11*q^10 - 7*q^8 + 5*q^6 - q^4 := by
  rw [trace_pi]; simp [P3_01i01i01i22, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i21 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^12 - 2*q^10 + 3*q^8 - q^6) • π 0 + (-q^14 + 3*q^12 - 5*q^10 + 6*q^8 - 4*q^6 + q^4) • π 2 + (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 3, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 0 + (-q^15 + 4*q^13 - 7*q^11 + 9*q^9 - 7*q^7 + 4*q^5 - q^3) • π 2 + (q^14 - 4*q^12 + 6*q^10 - 5*q^8 + 3*q^6 - q^4) • π 3, (-q^12 + 2*q^10 - q^8) • π 0 + (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 2 + (-q^13 + 3*q^11 - 2*q^9 + q^7) • π 3, (q^8) • π 1 + (q^9 - q^7) • π 2 + (q^10 - q^8) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i21_eq (q : R) : P3_01i01i01i21 q = P3_01i01i01i2 q * g1_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i21, P3_01i01i01i2, g1_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i210 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^13 - 2*q^11 + 3*q^9 - q^7) • π 1 + (-q^16 + 3*q^14 - 5*q^12 + 6*q^10 - 4*q^8 + q^6) • π 2 + (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 3, (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 1 + (-q^17 + 4*q^15 - 7*q^13 + 9*q^11 - 7*q^9 + 4*q^7 - q^5) • π 2 + (q^16 - 4*q^14 + 6*q^12 - 5*q^10 + 3*q^8 - q^6) • π 3, (-q^13 + 2*q^11 - q^9) • π 1 + (q^16 - 3*q^14 + 4*q^12 - 3*q^10 + q^8) • π 2 + (-q^15 + 3*q^13 - 2*q^11 + q^9) • π 3, (q^9) • π 0 + (q^10 - q^8) • π 1 + (q^11 - q^9) • π 2 + (q^12 - q^10) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i210_eq (q : R) : P3_01i01i01i210 q = P3_01i01i01i21 q * g0_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i210, P3_01i01i01i21, g0_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i2100 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^14 - 2*q^12 + 3*q^10 - q^8) • π 0 + (q^15 - 3*q^13 + 5*q^11 - 4*q^9 + q^7) • π 1 + (-q^18 + 3*q^16 - 5*q^14 + 6*q^12 - 4*q^10 + q^8) • π 2 + (q^17 - 3*q^15 + 4*q^13 - 3*q^11 + q^9) • π 3, (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 0 + (q^16 - 4*q^14 + 7*q^12 - 7*q^10 + 4*q^8 - q^6) • π 1 + (-q^19 + 4*q^17 - 7*q^15 + 9*q^13 - 7*q^11 + 4*q^9 - q^7) • π 2 + (q^18 - 4*q^16 + 6*q^14 - 5*q^12 + 3*q^10 - q^8) • π 3, (-q^14 + 2*q^12 - q^10) • π 0 + (-q^15 + 3*q^13 - 3*q^11 + q^9) • π 1 + (q^18 - 3*q^16 + 4*q^14 - 3*q^12 + q^10) • π 2 + (-q^17 + 3*q^15 - 2*q^13 + q^11) • π 3, (q^11 - q^9) • π 0 + (q^12 - q^10 + q^8) • π 1 + (q^13 - q^11) • π 2 + (q^14 - q^12) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i2100_eq (q : R) : P3_01i01i01i2100 q = P3_01i01i01i210 q * g0_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i2100, P3_01i01i01i210, g0_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i21001 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^16 - 2*q^14 + 3*q^12 - q^10) • π 0 + (-q^19 + 3*q^17 - 5*q^15 + 6*q^13 - 4*q^11 + q^9) • π 1 + (-q^20 + 4*q^18 - 7*q^16 + 8*q^14 - 5*q^12 + q^10) • π 2 + (q^19 - 3*q^17 + 4*q^15 - 3*q^13 + q^11) • π 3, (q^17 - 3*q^15 + 4*q^13 - 3*q^11 + q^9) • π 0 + (-q^20 + 4*q^18 - 7*q^16 + 9*q^14 - 7*q^12 + 4*q^10 - q^8) • π 1 + (-q^21 + 5*q^19 - 10*q^17 + 12*q^15 - 9*q^13 + 4*q^11 - q^9) • π 2 + (q^20 - 4*q^18 + 6*q^16 - 5*q^14 + 3*q^12 - q^10) • π 3, (-q^16 + 2*q^14 - q^12) • π 0 + (q^19 - 3*q^17 + 4*q^15 - 3*q^13 + q^11) • π 1 + (q^20 - 4*q^18 + 6*q^16 - 4*q^14 + q^12) • π 2 + (-q^19 + 3*q^17 - 2*q^15 + q^13) • π 3, (q^13 - q^11) • π 0 + (q^14 - q^12) • π 1 + (q^15 - q^13 + q^9) • π 2 + (q^16 - q^14) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i21001_eq (q : R) : P3_01i01i01i21001 q = P3_01i01i01i2100 q * g1_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i21001, P3_01i01i01i2100, g1_3] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i210012 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^18 - 2*q^16 + 3*q^14 - q^12) • π 0 + (-q^21 + 3*q^19 - 5*q^17 + 6*q^15 - 4*q^13 + q^11) • π 1 + (q^20 - 3*q^18 + 4*q^16 - 3*q^14 + q^12) • π 2 + (q^15 - q^13) • π 3, (q^19 - 3*q^17 + 4*q^15 - 3*q^13 + q^11) • π 0 + (-q^22 + 4*q^20 - 7*q^18 + 9*q^16 - 7*q^14 + 4*q^12 - q^10) • π 1 + (q^21 - 4*q^19 + 6*q^17 - 5*q^15 + 3*q^13 - q^11) • π 2 + (q^16 - q^14) • π 3, (-q^18 + 2*q^16 - q^14) • π 0 + (q^21 - 3*q^19 + 4*q^17 - 3*q^15 + q^13) • π 1 + (-q^20 + 3*q^18 - 2*q^16 + q^14) • π 2 + (q^17 - q^15) • π 3, (q^15 - q^13) • π 0 + (q^16 - q^14) • π 1 + (q^17 - q^15) • π 2 + (q^18 - q^16 + q^10) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i210012_eq (q : R) : P3_01i01i01i210012 q = P3_01i01i01i21001 q * g2_3 q := by
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i210012, P3_01i01i01i21001, g2_3] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3J_3 (q : R) : LinearMap.trace R _ (P3_01i01i01i210012 q) = -q^22 + 3*q^20 - 2*q^18 + 4*q^16 - 3*q^14 + 3*q^12 := by
  rw [trace_pi]; simp [P3_01i01i01i210012, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
/-- `Tr_{V^{⊗4}}(K·V3)`: weight-space sum `Σ_m q^(2m−4)·tr_(W_m)`. -/
noncomputable def markov_V3 (q : R) : R :=
  q^0 * (q^6) + q^2 * LinearMap.trace R _ (P1_01i01i01i q) + q^4 * LinearMap.trace R _ (P2_01i01i01i q) + q^6 * LinearMap.trace R _ (P3_01i01i01i q) + q^8 * (q^6)

set_option maxHeartbeats 8000000 in
/-- `Tr_{V^{⊗4}}(K·V3C)`: weight-space sum `Σ_m q^(2m−4)·tr_(W_m)`. -/
noncomputable def markov_V3C (q : R) : R :=
  q^0 * (q^10) + q^2 * LinearMap.trace R _ (P1_01i01i01i22 q) + q^4 * LinearMap.trace R _ (P2_01i01i01i22 q) + q^6 * LinearMap.trace R _ (P3_01i01i01i22 q) + q^8 * (q^10)

set_option maxHeartbeats 8000000 in
/-- `Tr_{V^{⊗4}}(K·V3J)`: weight-space sum `Σ_m q^(2m−4)·tr_(W_m)`. -/
noncomputable def markov_V3J (q : R) : R :=
  q^0 * (q^18) + q^2 * LinearMap.trace R _ (P1_01i01i01i210012 q) + q^4 * LinearMap.trace R _ (P2_01i01i01i210012 q) + q^6 * LinearMap.trace R _ (P3_01i01i01i210012 q) + q^8 * (q^18)

set_option maxHeartbeats 8000000 in
/-- γγ clasp: `Tr(K V³σ₂²)·(q²+1) = Tr(K V³)·(q⁴+1)`, in the scaled form (`T' = q^(4+|w|)·Tr(K w)`). -/
theorem clasp_ratio (q : R) :
    markov_V3C q * (q ^ 2 + 1) = q ^ 2 * markov_V3 q * (q ^ 4 + 1) := by
  simp only [markov_V3C, markov_V3, tr_V3C_1, tr_V3C_2, tr_V3C_3, tr_V3_1, tr_V3_2, tr_V3_3]
  ring

set_option maxHeartbeats 8000000 in
/-- Hopf loop: `Tr(K V³J)·(q²+1)·B(q) = Tr(K V³)·q²(q⁴+1)·A(q)`, scaled form. -/
theorem loop_ratio (q : R) :
    markov_V3J q * ((q ^ 2 + 1) * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1))
      = q ^ 6 * markov_V3 q * (q ^ 2 * (q ^ 4 + 1) * (q ^ 12 - 4 * q ^ 10 + 3 * q ^ 8 - 4 * q ^ 6 + 3 * q ^ 4 - 4 * q ^ 2 + 1)) := by
  simp only [markov_V3J, markov_V3, tr_V3J_1, tr_V3J_2, tr_V3J_3, tr_V3_1, tr_V3_2, tr_V3_3]
  ring

end QOU.Nuclear.NPBoundElectronMarkovRatios
