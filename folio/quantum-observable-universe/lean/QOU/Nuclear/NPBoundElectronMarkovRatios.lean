import Mathlib.Tactic
import Mathlib.LinearAlgebra.Trace
import QOU.MassTheory.TensorPowerCompression

/-!
# Markov ratios of the bound electron, computed on the weight spaces of `V^{⊗4}` (2026-12-18)

Companion of `QOU.Nuclear.NPBoundElectronVacuumRing`, which proves the vacuum-ring split of the
closed forms; here the closed forms themselves are derived. `V = R²` with the Jimbo `Ř`
(`Ř|aa⟩ = q|aa⟩`, `Ř|01⟩ = |10⟩`, `Ř|10⟩ = |01⟩ + h|10⟩`, `h = q − q⁻¹`) acts on `V^{⊗4}`; every
`σ_k` (`Ř` on strands `k, k+1`) preserves the number `m` of `1`s, so `V^{⊗4} = ⊕_m W_m`,
`dim W_m = C(4,m)`, and `K^{⊗4} = q^{2m−4}` on `W_m`. To stay in `ℤ[q]` we use the scaled
generators `s_k = q·σ_k` and `s̄_k = q·σ_k⁻¹ = s_k − (q² − 1)` (Hecke: `σ⁻¹ = σ − h`). They are
the operators `sgen q k (k+1)` and `sgenInv q k (k+1)` on `V^{⊗4} = (Fin 4 → Bool) → R` of
`QOU.MassTheory.TensorPowerCompression`. On `W_m` they are compressed to the list `words_m` of
words with `m` letters `1`, in lexicographic order; the lemmas `g…_pi` compute the coordinates. For
a word `w` with `|w|` letters, `T'(w) := Tr_{V^{⊗4}}(q⁴K · s-word) = q^{4+|w|}·Tr_{V^{⊗4}}(K·w)` is
a trace on all of `V^{⊗4}` (`markov_V3`, `markov_V3C`, `markov_V3J`), and
`trace_scaledPivot_mul` proves that it equals `Σ_m q^{2m}·tr_{W_m}`.

Words: nucleon `V³ = (σ₀σ₁⁻¹)³` on strands 0–2; γγ clasp `σ₂²` (electron strand 3 with quark
strand 2); Hopf loop `J = σ₂σ₁σ₀σ₀σ₁σ₂` (strand 3 round the nucleon). Over any commutative ring,
all identities are polynomial (`ring`). No `Field`, no division, no `native_decide`, no measured value.

* `P…_eq`: each prefix product is the previous one times the next generator.
* `compress_word…`: the word on `V^{⊗4}`, compressed to `W_m`, is the last prefix product.
* `tr_…`: the weight-space traces. `markov_V3 = −q²(q²+1)²·B(q)`.
* `markov_V3_eq_trace`: `markov_V3 q = q^10·Tr(K·(σ₀σ₁⁻¹)³)` in the unscaled generators `genEnd`.
* `clasp_ratio`: `T'(V³σ₂²)·(q²+1) = q²·T'(V³)·(q⁴+1)`, i.e. `Tr(K V³σ₂²)/Tr(K V³) = (q⁴+1)/(q²+1)`.
* `loop_ratio`: `T'(V³J)·(q²+1)·B = q⁶·T'(V³)·q²(q⁴+1)·A`, i.e. the Hopf-loop ratio
  `q²(q⁴+1)A/((q²+1)B)` of `NPBoundElectronVacuumRing`.
-/

namespace QOU.Nuclear.NPBoundElectronMarkovRatios

open QOU.MassTheory.FlipSymmetryAtOne QOU.MassTheory.FlipSymmetryFirstOrder
open QOU.MassTheory.TensorPowerCompression

variable {R : Type*} [CommRing R]

local notation "π" => LinearMap.proj

/-- The trace of an endomorphism of `Fin n → R`, read in the standard basis. -/
theorem trace_pi {n : ℕ} (f : Module.End R (Fin n → R)) :
    LinearMap.trace R _ f = ∑ i, f (Pi.single i 1) i :=
  trace_eq_sum_single f

/-! ## The weight spaces and the generators

The words of `V^{⊗4}` with `m` letters `1`, in lexicographic order, are the basis of `W_m`; each
operator below is the braid generator of `V^{⊗4}` compressed to one of these lists. -/

/-- The words of `V^{⊗4}` with 0 letters `1`. -/
def words0 : Fin 1 → St 4 :=
  ![![false, false, false, false]]

/-- The words of `V^{⊗4}` with 1 letter `1`. -/
def words1 : Fin 4 → St 4 :=
  ![![false, false, false, true],
    ![false, false, true, false],
    ![false, true, false, false],
    ![true, false, false, false]]

/-- The words of `V^{⊗4}` with 2 letters `1`. -/
def words2 : Fin 6 → St 4 :=
  ![![false, false, true, true],
    ![false, true, false, true],
    ![false, true, true, false],
    ![true, false, false, true],
    ![true, false, true, false],
    ![true, true, false, false]]

/-- The words of `V^{⊗4}` with 3 letters `1`. -/
def words3 : Fin 4 → St 4 :=
  ![![false, true, true, true],
    ![true, false, true, true],
    ![true, true, false, true],
    ![true, true, true, false]]

/-- The words of `V^{⊗4}` with 4 letters `1`. -/
def words4 : Fin 1 → St 4 :=
  ![![true, true, true, true]]

theorem words0_injective : Function.Injective words0 := by decide
theorem words1_injective : Function.Injective words1 := by decide
theorem words2_injective : Function.Injective words2 := by decide
theorem words3_injective : Function.Injective words3 := by decide
theorem words4_injective : Function.Injective words4 := by decide

/-- `q·σ_0` on `W_1`. -/
def g0_1 (q : R) : Module.End R (Fin 4 → R) := compress words1 (sgen q 0 1)

theorem g0_1_pi (q : R) : g0_1 q =
  LinearMap.pi ![(q^2) • π 0, (q^2) • π 1, (q) • π 3, (q) • π 2 + (q^2 - 1) • π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g0_1, compress_sgen_apply words1_injective ![0, 1, 3, 2] (by decide)]
  fin_cases a <;> simp [words1] <;> ring

/-- `q·σ_0⁻¹` on `W_1`. -/
def g0i_1 (q : R) : Module.End R (Fin 4 → R) := compress words1 (sgenInv q 0 1)

theorem g0i_1_pi (q : R) : g0i_1 q =
  LinearMap.pi ![π 0, π 1, (1 - q^2) • π 2 + (q) • π 3, (q) • π 2] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g0i_1, compress_sgenInv_apply words1_injective ![0, 1, 3, 2] (by decide)]
  fin_cases a <;> simp [words1] <;> ring

/-- `q·σ_1` on `W_1`. -/
def g1_1 (q : R) : Module.End R (Fin 4 → R) := compress words1 (sgen q 1 2)

theorem g1_1_pi (q : R) : g1_1 q =
  LinearMap.pi ![(q^2) • π 0, (q) • π 2, (q) • π 1 + (q^2 - 1) • π 2, (q^2) • π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g1_1, compress_sgen_apply words1_injective ![0, 2, 1, 3] (by decide)]
  fin_cases a <;> simp [words1] <;> ring

/-- `q·σ_1⁻¹` on `W_1`. -/
def g1i_1 (q : R) : Module.End R (Fin 4 → R) := compress words1 (sgenInv q 1 2)

theorem g1i_1_pi (q : R) : g1i_1 q =
  LinearMap.pi ![π 0, (1 - q^2) • π 1 + (q) • π 2, (q) • π 1, π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g1i_1, compress_sgenInv_apply words1_injective ![0, 2, 1, 3] (by decide)]
  fin_cases a <;> simp [words1] <;> ring

/-- `q·σ_2` on `W_1`. -/
def g2_1 (q : R) : Module.End R (Fin 4 → R) := compress words1 (sgen q 2 3)

theorem g2_1_pi (q : R) : g2_1 q =
  LinearMap.pi ![(q) • π 1, (q) • π 0 + (q^2 - 1) • π 1, (q^2) • π 2, (q^2) • π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g2_1, compress_sgen_apply words1_injective ![1, 0, 2, 3] (by decide)]
  fin_cases a <;> simp [words1] <;> ring

/-- `q·σ_2⁻¹` on `W_1`. -/
def g2i_1 (q : R) : Module.End R (Fin 4 → R) := compress words1 (sgenInv q 2 3)

theorem g2i_1_pi (q : R) : g2i_1 q =
  LinearMap.pi ![(1 - q^2) • π 0 + (q) • π 1, (q) • π 0, π 2, π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g2i_1, compress_sgenInv_apply words1_injective ![1, 0, 2, 3] (by decide)]
  fin_cases a <;> simp [words1] <;> ring

/-- `q·σ_0` on `W_2`. -/
def g0_2 (q : R) : Module.End R (Fin 6 → R) := compress words2 (sgen q 0 1)

theorem g0_2_pi (q : R) : g0_2 q =
  LinearMap.pi ![(q^2) • π 0, (q) • π 3, (q) • π 4, (q) • π 1 + (q^2 - 1) • π 3, (q) • π 2 + (q^2 - 1) • π 4, (q^2) • π 5] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g0_2, compress_sgen_apply words2_injective ![0, 3, 4, 1, 2, 5] (by decide)]
  fin_cases a <;> simp [words2] <;> ring

/-- `q·σ_0⁻¹` on `W_2`. -/
def g0i_2 (q : R) : Module.End R (Fin 6 → R) := compress words2 (sgenInv q 0 1)

theorem g0i_2_pi (q : R) : g0i_2 q =
  LinearMap.pi ![π 0, (1 - q^2) • π 1 + (q) • π 3, (1 - q^2) • π 2 + (q) • π 4, (q) • π 1, (q) • π 2, π 5] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g0i_2, compress_sgenInv_apply words2_injective ![0, 3, 4, 1, 2, 5] (by decide)]
  fin_cases a <;> simp [words2] <;> ring

/-- `q·σ_1` on `W_2`. -/
def g1_2 (q : R) : Module.End R (Fin 6 → R) := compress words2 (sgen q 1 2)

theorem g1_2_pi (q : R) : g1_2 q =
  LinearMap.pi ![(q) • π 1, (q) • π 0 + (q^2 - 1) • π 1, (q^2) • π 2, (q^2) • π 3, (q) • π 5, (q) • π 4 + (q^2 - 1) • π 5] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g1_2, compress_sgen_apply words2_injective ![1, 0, 2, 3, 5, 4] (by decide)]
  fin_cases a <;> simp [words2] <;> ring

/-- `q·σ_1⁻¹` on `W_2`. -/
def g1i_2 (q : R) : Module.End R (Fin 6 → R) := compress words2 (sgenInv q 1 2)

theorem g1i_2_pi (q : R) : g1i_2 q =
  LinearMap.pi ![(1 - q^2) • π 0 + (q) • π 1, (q) • π 0, π 2, π 3, (1 - q^2) • π 4 + (q) • π 5, (q) • π 4] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g1i_2, compress_sgenInv_apply words2_injective ![1, 0, 2, 3, 5, 4] (by decide)]
  fin_cases a <;> simp [words2] <;> ring

/-- `q·σ_2` on `W_2`. -/
def g2_2 (q : R) : Module.End R (Fin 6 → R) := compress words2 (sgen q 2 3)

theorem g2_2_pi (q : R) : g2_2 q =
  LinearMap.pi ![(q^2) • π 0, (q) • π 2, (q) • π 1 + (q^2 - 1) • π 2, (q) • π 4, (q) • π 3 + (q^2 - 1) • π 4, (q^2) • π 5] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g2_2, compress_sgen_apply words2_injective ![0, 2, 1, 4, 3, 5] (by decide)]
  fin_cases a <;> simp [words2] <;> ring

/-- `q·σ_2⁻¹` on `W_2`. -/
def g2i_2 (q : R) : Module.End R (Fin 6 → R) := compress words2 (sgenInv q 2 3)

theorem g2i_2_pi (q : R) : g2i_2 q =
  LinearMap.pi ![π 0, (1 - q^2) • π 1 + (q) • π 2, (q) • π 1, (1 - q^2) • π 3 + (q) • π 4, (q) • π 3, π 5] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g2i_2, compress_sgenInv_apply words2_injective ![0, 2, 1, 4, 3, 5] (by decide)]
  fin_cases a <;> simp [words2] <;> ring

/-- `q·σ_0` on `W_3`. -/
def g0_3 (q : R) : Module.End R (Fin 4 → R) := compress words3 (sgen q 0 1)

theorem g0_3_pi (q : R) : g0_3 q =
  LinearMap.pi ![(q) • π 1, (q) • π 0 + (q^2 - 1) • π 1, (q^2) • π 2, (q^2) • π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g0_3, compress_sgen_apply words3_injective ![1, 0, 2, 3] (by decide)]
  fin_cases a <;> simp [words3] <;> ring

/-- `q·σ_0⁻¹` on `W_3`. -/
def g0i_3 (q : R) : Module.End R (Fin 4 → R) := compress words3 (sgenInv q 0 1)

theorem g0i_3_pi (q : R) : g0i_3 q =
  LinearMap.pi ![(1 - q^2) • π 0 + (q) • π 1, (q) • π 0, π 2, π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g0i_3, compress_sgenInv_apply words3_injective ![1, 0, 2, 3] (by decide)]
  fin_cases a <;> simp [words3] <;> ring

/-- `q·σ_1` on `W_3`. -/
def g1_3 (q : R) : Module.End R (Fin 4 → R) := compress words3 (sgen q 1 2)

theorem g1_3_pi (q : R) : g1_3 q =
  LinearMap.pi ![(q^2) • π 0, (q) • π 2, (q) • π 1 + (q^2 - 1) • π 2, (q^2) • π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g1_3, compress_sgen_apply words3_injective ![0, 2, 1, 3] (by decide)]
  fin_cases a <;> simp [words3] <;> ring

/-- `q·σ_1⁻¹` on `W_3`. -/
def g1i_3 (q : R) : Module.End R (Fin 4 → R) := compress words3 (sgenInv q 1 2)

theorem g1i_3_pi (q : R) : g1i_3 q =
  LinearMap.pi ![π 0, (1 - q^2) • π 1 + (q) • π 2, (q) • π 1, π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g1i_3, compress_sgenInv_apply words3_injective ![0, 2, 1, 3] (by decide)]
  fin_cases a <;> simp [words3] <;> ring

/-- `q·σ_2` on `W_3`. -/
def g2_3 (q : R) : Module.End R (Fin 4 → R) := compress words3 (sgen q 2 3)

theorem g2_3_pi (q : R) : g2_3 q =
  LinearMap.pi ![(q^2) • π 0, (q^2) • π 1, (q) • π 3, (q) • π 2 + (q^2 - 1) • π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g2_3, compress_sgen_apply words3_injective ![0, 1, 3, 2] (by decide)]
  fin_cases a <;> simp [words3] <;> ring

/-- `q·σ_2⁻¹` on `W_3`. -/
def g2i_3 (q : R) : Module.End R (Fin 4 → R) := compress words3 (sgenInv q 2 3)

theorem g2i_3_pi (q : R) : g2i_3 q =
  LinearMap.pi ![π 0, π 1, (1 - q^2) • π 2 + (q) • π 3, (q) • π 2] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [g2i_3, compress_sgenInv_apply words3_injective ![0, 1, 3, 2] (by decide)]
  fin_cases a <;> simp [words3] <;> ring

set_option maxHeartbeats 8000000 in
def P1_0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q^2) • π 1, (q) • π 3, (q) • π 2 + (q^2 - 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_0_eq (q : R) : P1_0 q = g0_1 q := (g0_1_pi q).symm

set_option maxHeartbeats 8000000 in
def P1_01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^2) • π 0, (-q^4 + q^2) • π 1 + (q^3) • π 2, (q) • π 3, (q^2) • π 1 + (q^2 - 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i_eq (q : R) : P1_01i q = P1_0 q * g1i_1 q := by
  rw [g1i_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i, P1_0] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^4) • π 0, (-q^6 + q^4) • π 1 + (q^4) • π 3, (q^2) • π 2 + (q^3 - q) • π 3, (q^4) • π 1 + (q^3 - q) • π 2 + (q^4 - 2*q^2 + 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i0_eq (q : R) : P1_01i0 q = P1_01i q * g0_1 q := by
  rw [g0_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i0, P1_01i] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^4) • π 0, (q^8 - 2*q^6 + q^4) • π 1 + (-q^7 + q^5) • π 2 + (q^4) • π 3, (q^3) • π 1 + (q^3 - q) • π 3, (-q^6 + 2*q^4 - q^2) • π 1 + (q^5) • π 2 + (q^4 - 2*q^2 + 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i_eq (q : R) : P1_01i01i q = P1_01i0 q * g1i_1 q := by
  rw [g1i_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i, P1_01i0] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^6) • π 0, (q^10 - 2*q^8 + q^6) • π 1 + (q^5) • π 2 + (-q^8 + 2*q^6 - q^4) • π 3, (q^5) • π 1 + (q^4 - q^2) • π 2 + (q^5 - 2*q^3 + q) • π 3, (-q^8 + 2*q^6 - q^4) • π 1 + (q^5 - 2*q^3 + q) • π 2 + (2*q^6 - 3*q^4 + 3*q^2 - 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i0_eq (q : R) : P1_01i01i0 q = P1_01i01i q * g0_1 q := by
  rw [g0_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i0, P1_01i01i] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^6) • π 0, (-q^12 + 3*q^10 - 3*q^8 + 2*q^6) • π 1 + (q^11 - 2*q^9 + q^7) • π 2 + (-q^8 + 2*q^6 - q^4) • π 3, (-q^7 + 2*q^5 - q^3) • π 1 + (q^6) • π 2 + (q^5 - 2*q^3 + q) • π 3, (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 1 + (-q^9 + 2*q^7 - q^5) • π 2 + (2*q^6 - 3*q^4 + 3*q^2 - 1) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i_eq (q : R) : P1_01i01i01i q = P1_01i01i0 q * g1i_1 q := by
  rw [g1i_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i, P1_01i01i0] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3_1 (q : R) : LinearMap.trace R _ (P1_01i01i01i q) = -q^12 + 3*q^10 - 3*q^8 + 6*q^6 - 3*q^4 + 3*q^2 - 1 := by
  rw [trace_pi]; simp [P1_01i01i01i, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i2 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^7) • π 1, (-q^13 + 3*q^11 - 3*q^9 + 2*q^7) • π 0 + (-q^14 + 4*q^12 - 6*q^10 + 5*q^8 - 2*q^6) • π 1 + (q^13 - 2*q^11 + q^9) • π 2 + (-q^10 + 2*q^8 - q^6) • π 3, (-q^8 + 2*q^6 - q^4) • π 0 + (-q^9 + 3*q^7 - 3*q^5 + q^3) • π 1 + (q^8) • π 2 + (q^7 - 2*q^5 + q^3) • π 3, (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 0 + (q^12 - 4*q^10 + 7*q^8 - 7*q^6 + 4*q^4 - q^2) • π 1 + (-q^11 + 2*q^9 - q^7) • π 2 + (2*q^8 - 3*q^6 + 3*q^4 - q^2) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i2_eq (q : R) : P1_01i01i01i2 q = P1_01i01i01i q * g2_1 q := by
  rw [g2_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i2, P1_01i01i01i] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i22 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^8) • π 0 + (q^9 - q^7) • π 1, (-q^15 + 4*q^13 - 6*q^11 + 5*q^9 - 2*q^7) • π 0 + (-q^16 + 4*q^14 - 7*q^12 + 8*q^10 - 5*q^8 + 2*q^6) • π 1 + (q^15 - 2*q^13 + q^11) • π 2 + (-q^12 + 2*q^10 - q^8) • π 3, (-q^10 + 3*q^8 - 3*q^6 + q^4) • π 0 + (-q^11 + 3*q^9 - 4*q^7 + 3*q^5 - q^3) • π 1 + (q^10) • π 2 + (q^9 - 2*q^7 + q^5) • π 3, (q^13 - 4*q^11 + 7*q^9 - 7*q^7 + 4*q^5 - q^3) • π 0 + (q^14 - 4*q^12 + 8*q^10 - 10*q^8 + 8*q^6 - 4*q^4 + q^2) • π 1 + (-q^13 + 2*q^11 - q^9) • π 2 + (2*q^10 - 3*q^8 + 3*q^6 - q^4) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i22_eq (q : R) : P1_01i01i01i22 q = P1_01i01i01i2 q * g2_1 q := by
  rw [g2_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i22, P1_01i01i01i2] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3C_1 (q : R) : LinearMap.trace R _ (P1_01i01i01i22 q) = -q^16 + 4*q^14 - 7*q^12 + 11*q^10 - 7*q^8 + 5*q^6 - q^4 := by
  rw [trace_pi]; simp [P1_01i01i01i22, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i21 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^8) • π 2, (-q^15 + 3*q^13 - 3*q^11 + 2*q^9) • π 0 + (q^14 - 2*q^12 + q^10) • π 1 + (q^13 - 3*q^11 + 4*q^9 - 2*q^7) • π 2 + (-q^12 + 2*q^10 - q^8) • π 3, (-q^10 + 2*q^8 - q^6) • π 0 + (q^9) • π 1 + (2*q^8 - 3*q^6 + q^4) • π 2 + (q^9 - 2*q^7 + q^5) • π 3, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 0 + (-q^12 + 2*q^10 - q^8) • π 1 + (-q^11 + 4*q^9 - 6*q^7 + 4*q^5 - q^3) • π 2 + (2*q^10 - 3*q^8 + 3*q^6 - q^4) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i21_eq (q : R) : P1_01i01i01i21 q = P1_01i01i01i2 q * g1_1 q := by
  rw [g1_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i21, P1_01i01i01i2] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i210 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^9) • π 3, (-q^17 + 3*q^15 - 3*q^13 + 2*q^11) • π 0 + (q^16 - 2*q^14 + q^12) • π 1 + (-q^13 + 2*q^11 - q^9) • π 2 + (q^10 - q^8) • π 3, (-q^12 + 2*q^10 - q^8) • π 0 + (q^11) • π 1 + (q^10 - 2*q^8 + q^6) • π 2 + (q^11 - q^9) • π 3, (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 0 + (-q^14 + 2*q^12 - q^10) • π 1 + (2*q^11 - 3*q^9 + 3*q^7 - q^5) • π 2 + (q^12 - q^10) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i210_eq (q : R) : P1_01i01i01i210 q = P1_01i01i01i21 q * g0_1 q := by
  rw [g0_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i210, P1_01i01i01i21] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i2100 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^10) • π 2 + (q^11 - q^9) • π 3, (-q^19 + 3*q^17 - 3*q^15 + 2*q^13) • π 0 + (q^18 - 2*q^16 + q^14) • π 1 + (q^11 - q^9) • π 2 + (-q^14 + 3*q^12 - 3*q^10 + q^8) • π 3, (-q^14 + 2*q^12 - q^10) • π 0 + (q^13) • π 1 + (q^12 - q^10) • π 2 + (q^13 - q^11 - q^9 + q^7) • π 3, (q^17 - 3*q^15 + 4*q^13 - 3*q^11 + q^9) • π 0 + (-q^16 + 2*q^14 - q^12) • π 1 + (q^13 - q^11) • π 2 + (q^14 - 2*q^10 + 3*q^8 - q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i2100_eq (q : R) : P1_01i01i01i2100 q = P1_01i01i01i210 q * g0_1 q := by
  rw [g0_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i2100, P1_01i01i01i210] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i21001 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^11) • π 1 + (q^12 - q^10) • π 2 + (q^13 - q^11) • π 3, (-q^21 + 3*q^19 - 3*q^17 + 2*q^15) • π 0 + (q^12 - q^10) • π 1 + (q^19 - 2*q^17 + q^15 + q^13 - 2*q^11 + q^9) • π 2 + (-q^16 + 3*q^14 - 3*q^12 + q^10) • π 3, (-q^16 + 2*q^14 - q^12) • π 0 + (q^13 - q^11) • π 1 + (2*q^14 - 2*q^12 + q^10) • π 2 + (q^15 - q^13 - q^11 + q^9) • π 3, (q^19 - 3*q^17 + 4*q^15 - 3*q^13 + q^11) • π 0 + (q^14 - q^12) • π 1 + (-q^17 + 3*q^15 - 3*q^13 + q^11) • π 2 + (q^16 - 2*q^12 + 3*q^10 - q^8) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i21001_eq (q : R) : P1_01i01i01i21001 q = P1_01i01i01i2100 q * g1_1 q := by
  rw [g1_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i21001, P1_01i01i01i2100] <;> ring

set_option maxHeartbeats 8000000 in
def P1_01i01i01i210012 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^12) • π 0 + (q^13 - q^11) • π 1 + (q^14 - q^12) • π 2 + (q^15 - q^13) • π 3, (q^13 - q^11) • π 0 + (-q^22 + 3*q^20 - 3*q^18 + 2*q^16 + q^14 - 2*q^12 + q^10) • π 1 + (q^21 - 2*q^19 + q^17 + q^15 - 2*q^13 + q^11) • π 2 + (-q^18 + 3*q^16 - 3*q^14 + q^12) • π 3, (q^14 - q^12) • π 0 + (-q^17 + 3*q^15 - 3*q^13 + q^11) • π 1 + (2*q^16 - 2*q^14 + q^12) • π 2 + (q^17 - q^15 - q^13 + q^11) • π 3, (q^15 - q^13) • π 0 + (q^20 - 3*q^18 + 5*q^16 - 5*q^14 + 2*q^12) • π 1 + (-q^19 + 3*q^17 - 3*q^15 + q^13) • π 2 + (q^18 - 2*q^14 + 3*q^12 - q^10) • π 3]

set_option maxHeartbeats 8000000 in
theorem P1_01i01i01i210012_eq (q : R) : P1_01i01i01i210012 q = P1_01i01i01i21001 q * g2_1 q := by
  rw [g2_1_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P1_01i01i01i210012, P1_01i01i01i21001] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3J_1 (q : R) : LinearMap.trace R _ (P1_01i01i01i210012 q) = -q^22 + 3*q^20 - 2*q^18 + 4*q^16 - 3*q^14 + 3*q^12 := by
  rw [trace_pi]; simp [P1_01i01i01i210012, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P2_0 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q^2) • π 0, (q) • π 3, (q) • π 4, (q) • π 1 + (q^2 - 1) • π 3, (q) • π 2 + (q^2 - 1) • π 4, (q^2) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_0_eq (q : R) : P2_0 q = g0_2 q := (g0_2_pi q).symm

set_option maxHeartbeats 8000000 in
def P2_01i (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^4 + q^2) • π 0 + (q^3) • π 1, (q) • π 3, (-q^3 + q) • π 4 + (q^2) • π 5, (q^2) • π 0 + (q^2 - 1) • π 3, (q) • π 2 + (-q^4 + 2*q^2 - 1) • π 4 + (q^3 - q) • π 5, (q^3) • π 4]

set_option maxHeartbeats 8000000 in
theorem P2_01i_eq (q : R) : P2_01i q = P2_0 q * g1i_2 q := by
  rw [g1i_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i, P2_0] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i0 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^6 + q^4) • π 0 + (q^4) • π 3, (q^2) • π 1 + (q^3 - q) • π 3, (-q^4 + q^2) • π 2 + (-q^5 + 2*q^3 - q) • π 4 + (q^4) • π 5, (q^4) • π 0 + (q^3 - q) • π 1 + (q^4 - 2*q^2 + 1) • π 3, (-q^5 + 2*q^3 - q) • π 2 + (-q^6 + 3*q^4 - 2*q^2 + 1) • π 4 + (q^5 - q^3) • π 5, (q^4) • π 2 + (q^5 - q^3) • π 4]

set_option maxHeartbeats 8000000 in
theorem P2_01i0_eq (q : R) : P2_01i0 q = P2_01i q * g0_2 q := by
  rw [g0_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i0, P2_01i] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q^8 - 2*q^6 + q^4) • π 0 + (-q^7 + q^5) • π 1 + (q^4) • π 3, (q^3) • π 0 + (q^3 - q) • π 3, (-q^4 + q^2) • π 2 + (q^7 - 2*q^5 + 3*q^3 - q) • π 4 + (-q^6 + 2*q^4 - q^2) • π 5, (-q^6 + 2*q^4 - q^2) • π 0 + (q^5) • π 1 + (q^4 - 2*q^2 + 1) • π 3, (-q^5 + 2*q^3 - q) • π 2 + (q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) • π 4 + (-q^7 + 3*q^5 - 2*q^3 + q) • π 5, (q^4) • π 2 + (-q^7 + 2*q^5 - q^3) • π 4 + (q^6 - q^4) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i_eq (q : R) : P2_01i01i q = P2_01i0 q * g1i_2 q := by
  rw [g1i_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i, P2_01i0] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i0 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(q^10 - 2*q^8 + q^6) • π 0 + (q^5) • π 1 + (-q^8 + 2*q^6 - q^4) • π 3, (q^5) • π 0 + (q^4 - q^2) • π 1 + (q^5 - 2*q^3 + q) • π 3, (q^8 - 2*q^6 + 3*q^4 - q^2) • π 2 + (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 4 + (-q^8 + 2*q^6 - q^4) • π 5, (-q^8 + 2*q^6 - q^4) • π 0 + (q^5 - 2*q^3 + q) • π 1 + (2*q^6 - 3*q^4 + 3*q^2 - 1) • π 3, (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 2 + (q^10 - 4*q^8 + 6*q^6 - 5*q^4 + 3*q^2 - 1) • π 4 + (-q^9 + 3*q^7 - 2*q^5 + q^3) • π 5, (-q^8 + 2*q^6 - q^4) • π 2 + (-q^9 + 3*q^7 - 2*q^5 + q^3) • π 4 + (q^8 - q^6) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i0_eq (q : R) : P2_01i01i0 q = P2_01i01i q * g0_2 q := by
  rw [g0_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i0, P2_01i01i] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^12 + 3*q^10 - 3*q^8 + 2*q^6) • π 0 + (q^11 - 2*q^9 + q^7) • π 1 + (-q^8 + 2*q^6 - q^4) • π 3, (-q^7 + 2*q^5 - q^3) • π 0 + (q^6) • π 1 + (q^5 - 2*q^3 + q) • π 3, (q^8 - 2*q^6 + 3*q^4 - q^2) • π 2 + (-q^11 + 3*q^9 - 5*q^7 + 6*q^5 - 4*q^3 + q) • π 4 + (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 5, (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 0 + (-q^9 + 2*q^7 - q^5) • π 1 + (2*q^6 - 3*q^4 + 3*q^2 - 1) • π 3, (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 2 + (-q^12 + 4*q^10 - 7*q^8 + 9*q^6 - 7*q^4 + 4*q^2 - 1) • π 4 + (q^11 - 4*q^9 + 6*q^7 - 5*q^5 + 3*q^3 - q) • π 5, (-q^8 + 2*q^6 - q^4) • π 2 + (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 4 + (-q^10 + 3*q^8 - 2*q^6 + q^4) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i_eq (q : R) : P2_01i01i01i q = P2_01i01i0 q * g1i_2 q := by
  rw [g1i_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i, P2_01i01i0] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3_2 (q : R) : LinearMap.trace R _ (P2_01i01i01i q) = -2*q^12 + 6*q^10 - 6*q^8 + 10*q^6 - 6*q^4 + 6*q^2 - 2 := by
  rw [trace_pi]; simp [P2_01i01i01i, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i2 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^14 + 3*q^12 - 3*q^10 + 2*q^8) • π 0 + (q^12 - 2*q^10 + q^8) • π 2 + (-q^9 + 2*q^7 - q^5) • π 4, (-q^9 + 2*q^7 - q^5) • π 0 + (q^7) • π 2 + (q^6 - 2*q^4 + q^2) • π 4, (q^9 - 2*q^7 + 3*q^5 - q^3) • π 1 + (q^10 - 3*q^8 + 5*q^6 - 4*q^4 + q^2) • π 2 + (-q^12 + 3*q^10 - 5*q^8 + 6*q^6 - 4*q^4 + q^2) • π 3 + (-q^13 + 4*q^11 - 8*q^9 + 11*q^7 - 10*q^5 + 5*q^3 - q) • π 4 + (q^12 - 3*q^10 + 4*q^8 - 3*q^6 + q^4) • π 5, (q^12 - 3*q^10 + 4*q^8 - 3*q^6 + q^4) • π 0 + (-q^10 + 2*q^8 - q^6) • π 2 + (2*q^7 - 3*q^5 + 3*q^3 - q) • π 4, (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 1 + (q^11 - 4*q^9 + 7*q^7 - 7*q^5 + 4*q^3 - q) • π 2 + (-q^13 + 4*q^11 - 7*q^9 + 9*q^7 - 7*q^5 + 4*q^3 - q) • π 3 + (-q^14 + 5*q^12 - 11*q^10 + 16*q^8 - 16*q^6 + 11*q^4 - 5*q^2 + 1) • π 4 + (q^13 - 4*q^11 + 6*q^9 - 5*q^7 + 3*q^5 - q^3) • π 5, (-q^9 + 2*q^7 - q^5) • π 1 + (-q^10 + 3*q^8 - 3*q^6 + q^4) • π 2 + (q^12 - 3*q^10 + 4*q^8 - 3*q^6 + q^4) • π 3 + (q^13 - 4*q^11 + 7*q^9 - 7*q^7 + 4*q^5 - q^3) • π 4 + (-q^12 + 3*q^10 - 2*q^8 + q^6) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i2_eq (q : R) : P2_01i01i01i2 q = P2_01i01i01i q * g2_2 q := by
  rw [g2_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i2, P2_01i01i01i] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i22 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^16 + 3*q^14 - 3*q^12 + 2*q^10) • π 0 + (q^13 - 2*q^11 + q^9) • π 1 + (q^14 - 3*q^12 + 3*q^10 - q^8) • π 2 + (-q^10 + 2*q^8 - q^6) • π 3 + (-q^11 + 3*q^9 - 3*q^7 + q^5) • π 4, (-q^11 + 2*q^9 - q^7) • π 0 + (q^8) • π 1 + (q^9 - q^7) • π 2 + (q^7 - 2*q^5 + q^3) • π 3 + (q^8 - 3*q^6 + 3*q^4 - q^2) • π 4, (q^11 - 3*q^9 + 5*q^7 - 4*q^5 + q^3) • π 1 + (q^12 - 3*q^10 + 6*q^8 - 6*q^6 + 4*q^4 - q^2) • π 2 + (-q^14 + 4*q^12 - 8*q^10 + 11*q^8 - 10*q^6 + 5*q^4 - q^2) • π 3 + (-q^15 + 4*q^13 - 9*q^11 + 14*q^9 - 15*q^7 + 11*q^5 - 5*q^3 + q) • π 4 + (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 5, (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 0 + (-q^11 + 2*q^9 - q^7) • π 1 + (-q^12 + 3*q^10 - 3*q^8 + q^6) • π 2 + (2*q^8 - 3*q^6 + 3*q^4 - q^2) • π 3 + (2*q^9 - 5*q^7 + 6*q^5 - 4*q^3 + q) • π 4, (q^12 - 4*q^10 + 7*q^8 - 7*q^6 + 4*q^4 - q^2) • π 1 + (q^13 - 4*q^11 + 8*q^9 - 10*q^7 + 8*q^5 - 4*q^3 + q) • π 2 + (-q^15 + 5*q^13 - 11*q^11 + 16*q^9 - 16*q^7 + 11*q^5 - 5*q^3 + q) • π 3 + (-q^16 + 5*q^14 - 12*q^12 + 20*q^10 - 23*q^8 + 20*q^6 - 12*q^4 + 5*q^2 - 1) • π 4 + (q^15 - 4*q^13 + 6*q^11 - 5*q^9 + 3*q^7 - q^5) • π 5, (-q^11 + 3*q^9 - 3*q^7 + q^5) • π 1 + (-q^12 + 3*q^10 - 4*q^8 + 3*q^6 - q^4) • π 2 + (q^14 - 4*q^12 + 7*q^10 - 7*q^8 + 4*q^6 - q^4) • π 3 + (q^15 - 4*q^13 + 8*q^11 - 10*q^9 + 8*q^7 - 4*q^5 + q^3) • π 4 + (-q^14 + 3*q^12 - 2*q^10 + q^8) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i22_eq (q : R) : P2_01i01i01i22 q = P2_01i01i01i2 q * g2_2 q := by
  rw [g2_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i22, P2_01i01i01i2] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3C_2 (q : R) : LinearMap.trace R _ (P2_01i01i01i22 q) = -2*q^16 + 7*q^14 - 11*q^12 + 17*q^10 - 13*q^8 + 11*q^6 - 5*q^4 + 3*q^2 - 1 := by
  rw [trace_pi]; simp [P2_01i01i01i22, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i21 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^15 + 3*q^13 - 3*q^11 + 2*q^9) • π 1 + (q^14 - 2*q^12 + q^10) • π 2 + (-q^10 + 2*q^8 - q^6) • π 5, (-q^10 + 2*q^8 - q^6) • π 1 + (q^9) • π 2 + (q^7 - 2*q^5 + q^3) • π 5, (q^10 - 2*q^8 + 3*q^6 - q^4) • π 0 + (q^11 - 3*q^9 + 5*q^7 - 4*q^5 + q^3) • π 1 + (q^12 - 3*q^10 + 5*q^8 - 4*q^6 + q^4) • π 2 + (-q^14 + 3*q^12 - 5*q^10 + 6*q^8 - 4*q^6 + q^4) • π 3 + (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 4 + (-q^10 + 4*q^8 - 6*q^6 + 4*q^4 - q^2) • π 5, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 1 + (-q^12 + 2*q^10 - q^8) • π 2 + (2*q^8 - 3*q^6 + 3*q^4 - q^2) • π 5, (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 0 + (q^12 - 4*q^10 + 7*q^8 - 7*q^6 + 4*q^4 - q^2) • π 1 + (q^13 - 4*q^11 + 7*q^9 - 7*q^7 + 4*q^5 - q^3) • π 2 + (-q^15 + 4*q^13 - 7*q^11 + 9*q^9 - 7*q^7 + 4*q^5 - q^3) • π 3 + (q^14 - 4*q^12 + 6*q^10 - 5*q^8 + 3*q^6 - q^4) • π 4 + (-q^11 + 5*q^9 - 8*q^7 + 7*q^5 - 4*q^3 + q) • π 5, (-q^10 + 2*q^8 - q^6) • π 0 + (-q^11 + 3*q^9 - 3*q^7 + q^5) • π 1 + (-q^12 + 3*q^10 - 3*q^8 + q^6) • π 2 + (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 3 + (-q^13 + 3*q^11 - 2*q^9 + q^7) • π 4 + (2*q^10 - 4*q^8 + 3*q^6 - q^4) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i21_eq (q : R) : P2_01i01i01i21 q = P2_01i01i01i2 q * g1_2 q := by
  rw [g1_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i21, P2_01i01i01i2] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i210 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^16 + 3*q^14 - 3*q^12 + 2*q^10) • π 3 + (q^15 - 2*q^13 + q^11) • π 4 + (-q^12 + 2*q^10 - q^8) • π 5, (-q^11 + 2*q^9 - q^7) • π 3 + (q^10) • π 4 + (q^9 - 2*q^7 + q^5) • π 5, (q^12 - 2*q^10 + 3*q^8 - q^6) • π 0 + (-q^15 + 3*q^13 - 5*q^11 + 6*q^9 - 4*q^7 + q^5) • π 1 + (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 2 + (-q^16 + 4*q^14 - 7*q^12 + 8*q^10 - 5*q^8 + q^6) • π 3 + (q^15 - 3*q^13 + 4*q^11 - 2*q^9) • π 4 + (-q^12 + 4*q^10 - 6*q^8 + 4*q^6 - q^4) • π 5, (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 3 + (-q^13 + 2*q^11 - q^9) • π 4 + (2*q^10 - 3*q^8 + 3*q^6 - q^4) • π 5, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 0 + (-q^16 + 4*q^14 - 7*q^12 + 9*q^10 - 7*q^8 + 4*q^6 - q^4) • π 1 + (q^15 - 4*q^13 + 6*q^11 - 5*q^9 + 3*q^7 - q^5) • π 2 + (-q^17 + 5*q^15 - 10*q^13 + 12*q^11 - 9*q^9 + 4*q^7 - q^5) • π 3 + (q^16 - 4*q^14 + 6*q^12 - 4*q^10 + q^8) • π 4 + (-q^13 + 5*q^11 - 8*q^9 + 7*q^7 - 4*q^5 + q^3) • π 5, (-q^12 + 2*q^10 - q^8) • π 0 + (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 1 + (-q^14 + 3*q^12 - 2*q^10 + q^8) • π 2 + (q^16 - 4*q^14 + 6*q^12 - 4*q^10 + q^8) • π 3 + (-q^15 + 3*q^13 - 2*q^11) • π 4 + (2*q^12 - 4*q^10 + 3*q^8 - q^6) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i210_eq (q : R) : P2_01i01i01i210 q = P2_01i01i01i21 q * g0_2 q := by
  rw [g0_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i210, P2_01i01i01i21] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i2100 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^17 + 3*q^15 - 3*q^13 + 2*q^11) • π 1 + (q^16 - 2*q^14 + q^12) • π 2 + (-q^18 + 4*q^16 - 6*q^14 + 5*q^12 - 2*q^10) • π 3 + (q^17 - 3*q^15 + 3*q^13 - q^11) • π 4 + (-q^14 + 2*q^12 - q^10) • π 5, (-q^12 + 2*q^10 - q^8) • π 1 + (q^11) • π 2 + (-q^13 + 3*q^11 - 3*q^9 + q^7) • π 3 + (q^12 - q^10) • π 4 + (q^11 - 2*q^9 + q^7) • π 5, (q^14 - 2*q^12 + 3*q^10 - q^8) • π 0 + (-q^17 + 4*q^15 - 7*q^13 + 8*q^11 - 5*q^9 + q^7) • π 1 + (q^16 - 3*q^14 + 4*q^12 - 2*q^10) • π 2 + (-q^18 + 4*q^16 - 8*q^14 + 10*q^12 - 7*q^10 + 2*q^8) • π 3 + (q^17 - 3*q^15 + 4*q^13 - 2*q^11 - q^9 + q^7) • π 4 + (-q^14 + 4*q^12 - 6*q^10 + 4*q^8 - q^6) • π 5, (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 1 + (-q^14 + 2*q^12 - q^10) • π 2 + (q^16 - 4*q^14 + 7*q^12 - 7*q^10 + 4*q^8 - q^6) • π 3 + (-q^15 + 3*q^13 - 3*q^11 + q^9) • π 4 + (2*q^12 - 3*q^10 + 3*q^8 - q^6) • π 5, (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 0 + (-q^18 + 5*q^16 - 10*q^14 + 12*q^12 - 9*q^10 + 4*q^8 - q^6) • π 1 + (q^17 - 4*q^15 + 6*q^13 - 4*q^11 + q^9) • π 2 + (-q^19 + 5*q^17 - 11*q^15 + 15*q^13 - 12*q^11 + 6*q^9 - q^7) • π 3 + (q^18 - 4*q^16 + 6*q^14 - 4*q^12 + 2*q^8 - q^6) • π 4 + (-q^15 + 5*q^13 - 8*q^11 + 7*q^9 - 4*q^7 + q^5) • π 5, (-q^14 + 2*q^12 - q^10) • π 0 + (q^17 - 4*q^15 + 6*q^13 - 4*q^11 + q^9) • π 1 + (-q^16 + 3*q^14 - 2*q^12) • π 2 + (q^18 - 4*q^16 + 7*q^14 - 6*q^12 + 2*q^10) • π 3 + (-q^17 + 3*q^15 - 2*q^13 + q^9) • π 4 + (2*q^14 - 4*q^12 + 3*q^10 - q^8) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i2100_eq (q : R) : P2_01i01i01i2100 q = P2_01i01i01i210 q * g0_2 q := by
  rw [g0_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i2100, P2_01i01i01i210] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i21001 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^18 + 3*q^16 - 3*q^14 + 2*q^12) • π 0 + (-q^19 + 4*q^17 - 6*q^15 + 5*q^13 - 2*q^11) • π 1 + (q^18 - 2*q^16 + q^14) • π 2 + (-q^20 + 4*q^18 - 6*q^16 + 5*q^14 - 2*q^12) • π 3 + (-q^15 + 2*q^13 - q^11) • π 4 + (q^18 - 4*q^16 + 6*q^14 - 4*q^12 + q^10) • π 5, (-q^13 + 2*q^11 - q^9) • π 0 + (-q^14 + 3*q^12 - 3*q^10 + q^8) • π 1 + (q^13) • π 2 + (-q^15 + 3*q^13 - 3*q^11 + q^9) • π 3 + (q^12 - 2*q^10 + q^8) • π 4 + (2*q^13 - 4*q^11 + 3*q^9 - q^7) • π 5, (-q^18 + 4*q^16 - 7*q^14 + 8*q^12 - 5*q^10 + q^8) • π 0 + (-q^19 + 5*q^17 - 10*q^15 + 13*q^13 - 10*q^11 + 5*q^9 - q^7) • π 1 + (q^18 - 3*q^16 + 4*q^14 - 2*q^12) • π 2 + (-q^20 + 4*q^18 - 8*q^16 + 10*q^14 - 7*q^12 + 2*q^10) • π 3 + (-q^15 + 4*q^13 - 6*q^11 + 4*q^9 - q^7) • π 4 + (q^18 - 4*q^16 + 9*q^14 - 12*q^12 + 9*q^10 - 4*q^8 + q^6) • π 5, (q^16 - 3*q^14 + 4*q^12 - 3*q^10 + q^8) • π 0 + (q^17 - 4*q^15 + 7*q^13 - 7*q^11 + 4*q^9 - q^7) • π 1 + (-q^16 + 2*q^14 - q^12) • π 2 + (q^18 - 4*q^16 + 7*q^14 - 7*q^12 + 4*q^10 - q^8) • π 3 + (2*q^13 - 3*q^11 + 3*q^9 - q^7) • π 4 + (-q^16 + 5*q^14 - 8*q^12 + 7*q^10 - 4*q^8 + q^6) • π 5, (-q^19 + 5*q^17 - 10*q^15 + 12*q^13 - 9*q^11 + 4*q^9 - q^7) • π 0 + (-q^20 + 6*q^18 - 14*q^16 + 19*q^14 - 17*q^12 + 10*q^10 - 4*q^8 + q^6) • π 1 + (q^19 - 4*q^17 + 6*q^15 - 4*q^13 + q^11) • π 2 + (-q^21 + 5*q^19 - 11*q^17 + 15*q^15 - 12*q^13 + 6*q^11 - q^9) • π 3 + (-q^16 + 5*q^14 - 8*q^12 + 7*q^10 - 4*q^8 + q^6) • π 4 + (q^19 - 5*q^17 + 12*q^15 - 17*q^13 + 15*q^11 - 9*q^9 + 4*q^7 - q^5) • π 5, (q^18 - 4*q^16 + 6*q^14 - 4*q^12 + q^10) • π 0 + (q^19 - 5*q^17 + 9*q^15 - 8*q^13 + 4*q^11 - q^9) • π 1 + (-q^18 + 3*q^16 - 2*q^14) • π 2 + (q^20 - 4*q^18 + 7*q^16 - 6*q^14 + 2*q^12) • π 3 + (2*q^15 - 4*q^13 + 3*q^11 - q^9) • π 4 + (-q^18 + 5*q^16 - 8*q^14 + 7*q^12 - 3*q^10 + q^8) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i21001_eq (q : R) : P2_01i01i01i21001 q = P2_01i01i01i2100 q * g1_2 q := by
  rw [g1_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i21001, P2_01i01i01i2100] <;> ring

set_option maxHeartbeats 8000000 in
def P2_01i01i01i210012 (q : R) : Module.End R (Fin 6 → R) :=
  LinearMap.pi ![(-q^20 + 3*q^18 - 3*q^16 + 2*q^14) • π 0 + (q^19 - 2*q^17 + q^15) • π 1 + (q^18 - 3*q^16 + 4*q^14 - 2*q^12) • π 2 + (-q^16 + 2*q^14 - q^12) • π 3 + (-q^21 + 4*q^19 - 7*q^17 + 8*q^15 - 5*q^13 + q^11) • π 4 + (q^20 - 4*q^18 + 6*q^16 - 4*q^14 + q^12) • π 5, (-q^15 + 2*q^13 - q^11) • π 0 + (q^14) • π 1 + (2*q^13 - 3*q^11 + q^9) • π 2 + (q^13 - 2*q^11 + q^9) • π 3 + (-q^16 + 4*q^14 - 6*q^12 + 4*q^10 - q^8) • π 4 + (2*q^15 - 4*q^13 + 3*q^11 - q^9) • π 5, (-q^20 + 4*q^18 - 7*q^16 + 8*q^14 - 5*q^12 + q^10) • π 0 + (q^19 - 3*q^17 + 4*q^15 - 2*q^13) • π 1 + (q^18 - 3*q^16 + 7*q^14 - 8*q^12 + 5*q^10 - q^8) • π 2 + (-q^16 + 4*q^14 - 6*q^12 + 4*q^10 - q^8) • π 3 + (-q^21 + 4*q^19 - 9*q^17 + 15*q^15 - 17*q^13 + 12*q^11 - 5*q^9 + q^7) • π 4 + (q^20 - 4*q^18 + 9*q^16 - 12*q^14 + 9*q^12 - 4*q^10 + q^8) • π 5, (q^18 - 3*q^16 + 4*q^14 - 3*q^12 + q^10) • π 0 + (-q^17 + 2*q^15 - q^13) • π 1 + (-q^16 + 4*q^14 - 6*q^12 + 4*q^10 - q^8) • π 2 + (2*q^14 - 3*q^12 + 3*q^10 - q^8) • π 3 + (q^19 - 4*q^17 + 9*q^15 - 12*q^13 + 10*q^11 - 5*q^9 + q^7) • π 4 + (-q^18 + 5*q^16 - 8*q^14 + 7*q^12 - 4*q^10 + q^8) • π 5, (-q^21 + 5*q^19 - 10*q^17 + 12*q^15 - 9*q^13 + 4*q^11 - q^9) • π 0 + (q^20 - 4*q^18 + 6*q^16 - 4*q^14 + q^12) • π 1 + (q^19 - 4*q^17 + 9*q^15 - 12*q^13 + 9*q^11 - 4*q^9 + q^7) • π 2 + (-q^17 + 5*q^15 - 8*q^13 + 7*q^11 - 4*q^9 + q^7) • π 3 + (-q^22 + 5*q^20 - 12*q^18 + 21*q^16 - 25*q^14 + 21*q^12 - 12*q^10 + 5*q^8 - q^6) • π 4 + (q^21 - 5*q^19 + 12*q^17 - 17*q^15 + 15*q^13 - 9*q^11 + 4*q^9 - q^7) • π 5, (q^20 - 4*q^18 + 6*q^16 - 4*q^14 + q^12) • π 0 + (-q^19 + 3*q^17 - 2*q^15) • π 1 + (-q^18 + 4*q^16 - 6*q^14 + 4*q^12 - q^10) • π 2 + (2*q^16 - 4*q^14 + 3*q^12 - q^10) • π 3 + (q^21 - 4*q^19 + 9*q^17 - 12*q^15 + 9*q^13 - 4*q^11 + q^9) • π 4 + (-q^20 + 5*q^18 - 8*q^16 + 7*q^14 - 3*q^12 + q^10) • π 5]

set_option maxHeartbeats 8000000 in
theorem P2_01i01i01i210012_eq (q : R) : P2_01i01i01i210012 q = P2_01i01i01i21001 q * g2_2 q := by
  rw [g2_2_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P2_01i01i01i210012, P2_01i01i01i21001] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3J_2 (q : R) : LinearMap.trace R _ (P2_01i01i01i210012 q) = -q^22 + 3*q^20 - 3*q^18 + 7*q^16 - 6*q^14 + 7*q^12 - 3*q^10 + 3*q^8 - q^6 := by
  rw [trace_pi]; simp [P2_01i01i01i210012, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P3_0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q) • π 1, (q) • π 0 + (q^2 - 1) • π 1, (q^2) • π 2, (q^2) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_0_eq (q : R) : P3_0 q = g0_3 q := (g0_3_pi q).symm

set_option maxHeartbeats 8000000 in
def P3_01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(-q^3 + q) • π 1 + (q^2) • π 2, (q) • π 0 + (-q^4 + 2*q^2 - 1) • π 1 + (q^3 - q) • π 2, (q^3) • π 1, (q^2) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i_eq (q : R) : P3_01i q = P3_0 q * g1i_3 q := by
  rw [g1i_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i, P3_0] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(-q^4 + q^2) • π 0 + (-q^5 + 2*q^3 - q) • π 1 + (q^4) • π 2, (-q^5 + 2*q^3 - q) • π 0 + (-q^6 + 3*q^4 - 2*q^2 + 1) • π 1 + (q^5 - q^3) • π 2, (q^4) • π 0 + (q^5 - q^3) • π 1, (q^4) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i0_eq (q : R) : P3_01i0 q = P3_01i q * g0_3 q := by
  rw [g0_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i0, P3_01i] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(-q^4 + q^2) • π 0 + (q^7 - 2*q^5 + 3*q^3 - q) • π 1 + (-q^6 + 2*q^4 - q^2) • π 2, (-q^5 + 2*q^3 - q) • π 0 + (q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) • π 1 + (-q^7 + 3*q^5 - 2*q^3 + q) • π 2, (q^4) • π 0 + (-q^7 + 2*q^5 - q^3) • π 1 + (q^6 - q^4) • π 2, (q^4) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i_eq (q : R) : P3_01i01i q = P3_01i0 q * g1i_3 q := by
  rw [g1i_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i, P3_01i0] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i0 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^8 - 2*q^6 + 3*q^4 - q^2) • π 0 + (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 1 + (-q^8 + 2*q^6 - q^4) • π 2, (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 0 + (q^10 - 4*q^8 + 6*q^6 - 5*q^4 + 3*q^2 - 1) • π 1 + (-q^9 + 3*q^7 - 2*q^5 + q^3) • π 2, (-q^8 + 2*q^6 - q^4) • π 0 + (-q^9 + 3*q^7 - 2*q^5 + q^3) • π 1 + (q^8 - q^6) • π 2, (q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i0_eq (q : R) : P3_01i01i0 q = P3_01i01i q * g0_3 q := by
  rw [g0_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i0, P3_01i01i] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^8 - 2*q^6 + 3*q^4 - q^2) • π 0 + (-q^11 + 3*q^9 - 5*q^7 + 6*q^5 - 4*q^3 + q) • π 1 + (q^10 - 3*q^8 + 4*q^6 - 3*q^4 + q^2) • π 2, (q^9 - 3*q^7 + 4*q^5 - 3*q^3 + q) • π 0 + (-q^12 + 4*q^10 - 7*q^8 + 9*q^6 - 7*q^4 + 4*q^2 - 1) • π 1 + (q^11 - 4*q^9 + 6*q^7 - 5*q^5 + 3*q^3 - q) • π 2, (-q^8 + 2*q^6 - q^4) • π 0 + (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 1 + (-q^10 + 3*q^8 - 2*q^6 + q^4) • π 2, (q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i_eq (q : R) : P3_01i01i01i q = P3_01i01i0 q * g1i_3 q := by
  rw [g1i_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i, P3_01i01i0] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3_3 (q : R) : LinearMap.trace R _ (P3_01i01i01i q) = -q^12 + 3*q^10 - 3*q^8 + 6*q^6 - 3*q^4 + 3*q^2 - 1 := by
  rw [trace_pi]; simp [P3_01i01i01i, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i2 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^10 - 2*q^8 + 3*q^6 - q^4) • π 0 + (-q^13 + 3*q^11 - 5*q^9 + 6*q^7 - 4*q^5 + q^3) • π 1 + (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 3, (q^11 - 3*q^9 + 4*q^7 - 3*q^5 + q^3) • π 0 + (-q^14 + 4*q^12 - 7*q^10 + 9*q^8 - 7*q^6 + 4*q^4 - q^2) • π 1 + (q^12 - 4*q^10 + 6*q^8 - 5*q^6 + 3*q^4 - q^2) • π 3, (-q^10 + 2*q^8 - q^6) • π 0 + (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 1 + (-q^11 + 3*q^9 - 2*q^7 + q^5) • π 3, (q^7) • π 2 + (q^8 - q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i2_eq (q : R) : P3_01i01i01i2 q = P3_01i01i01i q * g2_3 q := by
  rw [g2_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i2, P3_01i01i01i] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i22 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^12 - 2*q^10 + 3*q^8 - q^6) • π 0 + (-q^15 + 3*q^13 - 5*q^11 + 6*q^9 - 4*q^7 + q^5) • π 1 + (q^12 - 3*q^10 + 4*q^8 - 3*q^6 + q^4) • π 2 + (q^13 - 4*q^11 + 7*q^9 - 7*q^7 + 4*q^5 - q^3) • π 3, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 0 + (-q^16 + 4*q^14 - 7*q^12 + 9*q^10 - 7*q^8 + 4*q^6 - q^4) • π 1 + (q^13 - 4*q^11 + 6*q^9 - 5*q^7 + 3*q^5 - q^3) • π 2 + (q^14 - 5*q^12 + 10*q^10 - 11*q^8 + 8*q^6 - 4*q^4 + q^2) • π 3, (-q^12 + 2*q^10 - q^8) • π 0 + (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 1 + (-q^12 + 3*q^10 - 2*q^8 + q^6) • π 2 + (-q^13 + 4*q^11 - 5*q^9 + 3*q^7 - q^5) • π 3, (q^9 - q^7) • π 2 + (q^10 - q^8 + q^6) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i22_eq (q : R) : P3_01i01i01i22 q = P3_01i01i01i2 q * g2_3 q := by
  rw [g2_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i22, P3_01i01i01i2] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3C_3 (q : R) : LinearMap.trace R _ (P3_01i01i01i22 q) = -q^16 + 4*q^14 - 7*q^12 + 11*q^10 - 7*q^8 + 5*q^6 - q^4 := by
  rw [trace_pi]; simp [P3_01i01i01i22, Fin.sum_univ_succ, Pi.single_apply]; ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i21 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^12 - 2*q^10 + 3*q^8 - q^6) • π 0 + (-q^14 + 3*q^12 - 5*q^10 + 6*q^8 - 4*q^6 + q^4) • π 2 + (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 3, (q^13 - 3*q^11 + 4*q^9 - 3*q^7 + q^5) • π 0 + (-q^15 + 4*q^13 - 7*q^11 + 9*q^9 - 7*q^7 + 4*q^5 - q^3) • π 2 + (q^14 - 4*q^12 + 6*q^10 - 5*q^8 + 3*q^6 - q^4) • π 3, (-q^12 + 2*q^10 - q^8) • π 0 + (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 2 + (-q^13 + 3*q^11 - 2*q^9 + q^7) • π 3, (q^8) • π 1 + (q^9 - q^7) • π 2 + (q^10 - q^8) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i21_eq (q : R) : P3_01i01i01i21 q = P3_01i01i01i2 q * g1_3 q := by
  rw [g1_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i21, P3_01i01i01i2] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i210 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^13 - 2*q^11 + 3*q^9 - q^7) • π 1 + (-q^16 + 3*q^14 - 5*q^12 + 6*q^10 - 4*q^8 + q^6) • π 2 + (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 3, (q^14 - 3*q^12 + 4*q^10 - 3*q^8 + q^6) • π 1 + (-q^17 + 4*q^15 - 7*q^13 + 9*q^11 - 7*q^9 + 4*q^7 - q^5) • π 2 + (q^16 - 4*q^14 + 6*q^12 - 5*q^10 + 3*q^8 - q^6) • π 3, (-q^13 + 2*q^11 - q^9) • π 1 + (q^16 - 3*q^14 + 4*q^12 - 3*q^10 + q^8) • π 2 + (-q^15 + 3*q^13 - 2*q^11 + q^9) • π 3, (q^9) • π 0 + (q^10 - q^8) • π 1 + (q^11 - q^9) • π 2 + (q^12 - q^10) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i210_eq (q : R) : P3_01i01i01i210 q = P3_01i01i01i21 q * g0_3 q := by
  rw [g0_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i210, P3_01i01i01i21] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i2100 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^14 - 2*q^12 + 3*q^10 - q^8) • π 0 + (q^15 - 3*q^13 + 5*q^11 - 4*q^9 + q^7) • π 1 + (-q^18 + 3*q^16 - 5*q^14 + 6*q^12 - 4*q^10 + q^8) • π 2 + (q^17 - 3*q^15 + 4*q^13 - 3*q^11 + q^9) • π 3, (q^15 - 3*q^13 + 4*q^11 - 3*q^9 + q^7) • π 0 + (q^16 - 4*q^14 + 7*q^12 - 7*q^10 + 4*q^8 - q^6) • π 1 + (-q^19 + 4*q^17 - 7*q^15 + 9*q^13 - 7*q^11 + 4*q^9 - q^7) • π 2 + (q^18 - 4*q^16 + 6*q^14 - 5*q^12 + 3*q^10 - q^8) • π 3, (-q^14 + 2*q^12 - q^10) • π 0 + (-q^15 + 3*q^13 - 3*q^11 + q^9) • π 1 + (q^18 - 3*q^16 + 4*q^14 - 3*q^12 + q^10) • π 2 + (-q^17 + 3*q^15 - 2*q^13 + q^11) • π 3, (q^11 - q^9) • π 0 + (q^12 - q^10 + q^8) • π 1 + (q^13 - q^11) • π 2 + (q^14 - q^12) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i2100_eq (q : R) : P3_01i01i01i2100 q = P3_01i01i01i210 q * g0_3 q := by
  rw [g0_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i2100, P3_01i01i01i210] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i21001 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^16 - 2*q^14 + 3*q^12 - q^10) • π 0 + (-q^19 + 3*q^17 - 5*q^15 + 6*q^13 - 4*q^11 + q^9) • π 1 + (-q^20 + 4*q^18 - 7*q^16 + 8*q^14 - 5*q^12 + q^10) • π 2 + (q^19 - 3*q^17 + 4*q^15 - 3*q^13 + q^11) • π 3, (q^17 - 3*q^15 + 4*q^13 - 3*q^11 + q^9) • π 0 + (-q^20 + 4*q^18 - 7*q^16 + 9*q^14 - 7*q^12 + 4*q^10 - q^8) • π 1 + (-q^21 + 5*q^19 - 10*q^17 + 12*q^15 - 9*q^13 + 4*q^11 - q^9) • π 2 + (q^20 - 4*q^18 + 6*q^16 - 5*q^14 + 3*q^12 - q^10) • π 3, (-q^16 + 2*q^14 - q^12) • π 0 + (q^19 - 3*q^17 + 4*q^15 - 3*q^13 + q^11) • π 1 + (q^20 - 4*q^18 + 6*q^16 - 4*q^14 + q^12) • π 2 + (-q^19 + 3*q^17 - 2*q^15 + q^13) • π 3, (q^13 - q^11) • π 0 + (q^14 - q^12) • π 1 + (q^15 - q^13 + q^9) • π 2 + (q^16 - q^14) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i21001_eq (q : R) : P3_01i01i01i21001 q = P3_01i01i01i2100 q * g1_3 q := by
  rw [g1_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i21001, P3_01i01i01i2100] <;> ring

set_option maxHeartbeats 8000000 in
def P3_01i01i01i210012 (q : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![(q^18 - 2*q^16 + 3*q^14 - q^12) • π 0 + (-q^21 + 3*q^19 - 5*q^17 + 6*q^15 - 4*q^13 + q^11) • π 1 + (q^20 - 3*q^18 + 4*q^16 - 3*q^14 + q^12) • π 2 + (q^15 - q^13) • π 3, (q^19 - 3*q^17 + 4*q^15 - 3*q^13 + q^11) • π 0 + (-q^22 + 4*q^20 - 7*q^18 + 9*q^16 - 7*q^14 + 4*q^12 - q^10) • π 1 + (q^21 - 4*q^19 + 6*q^17 - 5*q^15 + 3*q^13 - q^11) • π 2 + (q^16 - q^14) • π 3, (-q^18 + 2*q^16 - q^14) • π 0 + (q^21 - 3*q^19 + 4*q^17 - 3*q^15 + q^13) • π 1 + (-q^20 + 3*q^18 - 2*q^16 + q^14) • π 2 + (q^17 - q^15) • π 3, (q^15 - q^13) • π 0 + (q^16 - q^14) • π 1 + (q^17 - q^15) • π 2 + (q^18 - q^16 + q^10) • π 3]

set_option maxHeartbeats 8000000 in
theorem P3_01i01i01i210012_eq (q : R) : P3_01i01i01i210012 q = P3_01i01i01i21001 q * g2_3 q := by
  rw [g2_3_pi]
  refine LinearMap.ext fun v => funext fun a => ?_
  fin_cases a <;> dsimp [P3_01i01i01i210012, P3_01i01i01i21001] <;> ring

set_option maxHeartbeats 8000000 in
theorem tr_V3J_3 (q : R) : LinearMap.trace R _ (P3_01i01i01i210012 q) = -q^22 + 3*q^20 - 2*q^18 + 4*q^16 - 3*q^14 + 3*q^12 := by
  rw [trace_pi]; simp [P3_01i01i01i210012, Fin.sum_univ_succ, Pi.single_apply]; ring

/-! ## The full trace on `V^{⊗4}` -/

/-- `q⁴·K^{⊗4}` with `K = diag(q⁻¹, q)` in the basis `0, 1`: the scalar `q^{2m}` on `W_m`. -/
def scaledPivot (q : R) : Module.End R (St 4 → R) := diagOp fun s => q ^ (2 * (4 - uCount s))

/-- The scaled nucleon word `V³ = (σ₀σ₁⁻¹)³` on strands `0, 1, 2` of `V^{⊗4}`. -/
def wordV3 (q : R) : Module.End R (St 4 → R) :=
  sgen q 0 1 * sgenInv q 1 2 * sgen q 0 1 * sgenInv q 1 2 * sgen q 0 1 * sgenInv q 1 2

/-- The scaled word `V³σ₂²`. -/
def wordV3C (q : R) : Module.End R (St 4 → R) := wordV3 q * sgen q 2 3 * sgen q 2 3

/-- The scaled word `V³J`, `J = σ₂σ₁σ₀σ₀σ₁σ₂`. -/
def wordV3J (q : R) : Module.End R (St 4 → R) :=
  wordV3 q * sgen q 2 3 * sgen q 1 2 * sgen q 0 1 * sgen q 0 1 * sgen q 1 2 * sgen q 2 3

/-- The five lists of words, one for each weight. -/
def weightWords : ∀ m : Fin 5, Fin (![1, 4, 6, 4, 1] m) → St 4
  | 0 => words0
  | 1 => words1
  | 2 => words2
  | 3 => words3
  | 4 => words4

theorem weightWords_bijective :
    Function.Bijective fun p : Σ m, Fin (![1, 4, 6, 4, 1] m) => weightWords p.1 p.2 := by
  decide

/-- The pivotal trace of an operator on `V^{⊗4}` is the weighted sum of its traces on the five
weight spaces. -/
theorem trace_scaledPivot_mul (q : R) (M : Module.End R (St 4 → R)) :
    LinearMap.trace R _ (scaledPivot q * M) =
      LinearMap.trace R _ (compress words0 M) + q ^ 2 * LinearMap.trace R _ (compress words1 M)
        + q ^ 4 * LinearMap.trace R _ (compress words2 M)
        + q ^ 6 * LinearMap.trace R _ (compress words3 M)
        + q ^ 8 * LinearMap.trace R _ (compress words4 M) := by
  have h (m : Fin 5) : ∀ i, q ^ (2 * (4 - uCount (weightWords m i))) = q ^ (2 * (m : ℕ)) := by
    have : ∀ (m : Fin 5) i, 4 - uCount (weightWords m i) = m := by decide
    intro i; rw [this]
  rw [trace_eq_sum_compress weightWords weightWords_bijective]
  refine (Finset.sum_congr rfl fun m _ => by
    rw [scaledPivot, compress_diagOp_mul (c := q ^ (2 * (m : ℕ))) (weightWords m) (h m), map_smul,
      smul_eq_mul]).trans ?_
  rw [Fin.sum_univ_five]
  show q ^ (2 * 0) * LinearMap.trace R _ (compress words0 M)
    + q ^ (2 * 1) * LinearMap.trace R _ (compress words1 M)
    + q ^ (2 * 2) * LinearMap.trace R _ (compress words2 M)
    + q ^ (2 * 3) * LinearMap.trace R _ (compress words3 M)
    + q ^ (2 * 4) * LinearMap.trace R _ (compress words4 M) = _
  simp

theorem words0_closed (i j : Fin 4) : SwapClosed words0 i j :=
  swapClosed_of_uCount (m := 4) (by decide) i j

theorem words1_closed (i j : Fin 4) : SwapClosed words1 i j :=
  swapClosed_of_uCount (m := 3) (by decide) i j

theorem words2_closed (i j : Fin 4) : SwapClosed words2 i j :=
  swapClosed_of_uCount (m := 2) (by decide) i j

theorem words3_closed (i j : Fin 4) : SwapClosed words3 i j :=
  swapClosed_of_uCount (m := 1) (by decide) i j

theorem words4_closed (i j : Fin 4) : SwapClosed words4 i j :=
  swapClosed_of_uCount (m := 0) (by decide) i j

/-- On the one-dimensional space `W_0` the scaled generator is `q²`. -/
theorem compress_sgen_0 (q : R) (i j : Fin 4) : compress words0 (sgen q i j) = q ^ 2 • 1 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  have hp : ∀ i j a, words0 (id a) = words0 a ∘ Equiv.swap i j := by decide
  have hw : ∀ i j a, words0 a i = words0 a j := by decide
  rw [compress_sgen_apply words0_injective id (hp i j), if_pos (hw i j a)]
  simp only [id, LinearMap.smul_apply, Module.End.one_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- On `W_0` the scaled inverse generator is `1`. -/
theorem compress_sgenInv_0 (q : R) (i j : Fin 4) : compress words0 (sgenInv q i j) = 1 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  have hp : ∀ i j a, words0 (id a) = words0 a ∘ Equiv.swap i j := by decide
  have hw : ∀ i j a, words0 a i = words0 a j := by decide
  rw [compress_sgenInv_apply words0_injective id (hp i j), if_pos (hw i j a)]
  simp only [id, Module.End.one_apply]
  ring

/-- On the one-dimensional space `W_4` the scaled generator is `q²`. -/
theorem compress_sgen_4 (q : R) (i j : Fin 4) : compress words4 (sgen q i j) = q ^ 2 • 1 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  have hp : ∀ i j a, words4 (id a) = words4 a ∘ Equiv.swap i j := by decide
  have hw : ∀ i j a, words4 a i = words4 a j := by decide
  rw [compress_sgen_apply words4_injective id (hp i j), if_pos (hw i j a)]
  simp only [id, LinearMap.smul_apply, Module.End.one_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- On `W_4` the scaled inverse generator is `1`. -/
theorem compress_sgenInv_4 (q : R) (i j : Fin 4) : compress words4 (sgenInv q i j) = 1 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  have hp : ∀ i j a, words4 (id a) = words4 a ∘ Equiv.swap i j := by decide
  have hw : ∀ i j a, words4 a i = words4 a j := by decide
  rw [compress_sgenInv_apply words4_injective id (hp i j), if_pos (hw i j a)]
  simp only [id, Module.End.one_apply]
  ring

theorem compress_wordV3_1 (q : R) : compress words1 (wordV3 q) = P1_01i01i01i q := by
  simp only [wordV3, compress_mul words1_injective _ (keeps_sgen (words1_closed _ _) q),
    compress_mul words1_injective _ (keeps_sgenInv (words1_closed _ _) q)]
  simp only [P1_01i01i01i_eq, P1_01i01i0_eq, P1_01i01i_eq, P1_01i0_eq, P1_01i_eq, P1_0_eq,
    g0_1, g1i_1]

theorem compress_wordV3_2 (q : R) : compress words2 (wordV3 q) = P2_01i01i01i q := by
  simp only [wordV3, compress_mul words2_injective _ (keeps_sgen (words2_closed _ _) q),
    compress_mul words2_injective _ (keeps_sgenInv (words2_closed _ _) q)]
  simp only [P2_01i01i01i_eq, P2_01i01i0_eq, P2_01i01i_eq, P2_01i0_eq, P2_01i_eq, P2_0_eq,
    g0_2, g1i_2]

theorem compress_wordV3_3 (q : R) : compress words3 (wordV3 q) = P3_01i01i01i q := by
  simp only [wordV3, compress_mul words3_injective _ (keeps_sgen (words3_closed _ _) q),
    compress_mul words3_injective _ (keeps_sgenInv (words3_closed _ _) q)]
  simp only [P3_01i01i01i_eq, P3_01i01i0_eq, P3_01i01i_eq, P3_01i0_eq, P3_01i_eq, P3_0_eq,
    g0_3, g1i_3]

/-- The identity of a one-dimensional space has trace `1`. -/
theorem trace_one_fin_one :
    LinearMap.trace R (Fin 1 → R) (1 : Module.End R (Fin 1 → R)) = 1 := by
  rw [trace_eq_sum_single]; simp

theorem trace_wordV3_0 (q : R) :
    LinearMap.trace R _ (compress words0 (wordV3 q)) = q ^ 6 := by
  simp only [wordV3, compress_mul words0_injective _ (keeps_sgen (words0_closed _ _) q),
    compress_mul words0_injective _ (keeps_sgenInv (words0_closed _ _) q), compress_sgen_0,
    compress_sgenInv_0, mul_one, mul_smul_comm, map_smul, trace_one_fin_one, smul_eq_mul]
  ring

theorem trace_wordV3_4 (q : R) :
    LinearMap.trace R _ (compress words4 (wordV3 q)) = q ^ 6 := by
  simp only [wordV3, compress_mul words4_injective _ (keeps_sgen (words4_closed _ _) q),
    compress_mul words4_injective _ (keeps_sgenInv (words4_closed _ _) q), compress_sgen_4,
    compress_sgenInv_4, mul_one, mul_smul_comm, map_smul, trace_one_fin_one, smul_eq_mul]
  ring

theorem compress_wordV3C_1 (q : R) : compress words1 (wordV3C q) = P1_01i01i01i22 q := by
  simp only [wordV3C, wordV3, compress_mul words1_injective _ (keeps_sgen (words1_closed _ _) q),
    compress_mul words1_injective _ (keeps_sgenInv (words1_closed _ _) q)]
  simp only [P1_01i01i01i22_eq, P1_01i01i01i2_eq, P1_01i01i01i_eq, P1_01i01i0_eq, P1_01i01i_eq, P1_01i0_eq, P1_01i_eq, P1_0_eq,
    g0_1, g1i_1, g2_1]

theorem compress_wordV3C_2 (q : R) : compress words2 (wordV3C q) = P2_01i01i01i22 q := by
  simp only [wordV3C, wordV3, compress_mul words2_injective _ (keeps_sgen (words2_closed _ _) q),
    compress_mul words2_injective _ (keeps_sgenInv (words2_closed _ _) q)]
  simp only [P2_01i01i01i22_eq, P2_01i01i01i2_eq, P2_01i01i01i_eq, P2_01i01i0_eq, P2_01i01i_eq, P2_01i0_eq, P2_01i_eq, P2_0_eq,
    g0_2, g1i_2, g2_2]

theorem compress_wordV3C_3 (q : R) : compress words3 (wordV3C q) = P3_01i01i01i22 q := by
  simp only [wordV3C, wordV3, compress_mul words3_injective _ (keeps_sgen (words3_closed _ _) q),
    compress_mul words3_injective _ (keeps_sgenInv (words3_closed _ _) q)]
  simp only [P3_01i01i01i22_eq, P3_01i01i01i2_eq, P3_01i01i01i_eq, P3_01i01i0_eq, P3_01i01i_eq, P3_01i0_eq, P3_01i_eq, P3_0_eq,
    g0_3, g1i_3, g2_3]

theorem trace_wordV3C_0 (q : R) :
    LinearMap.trace R _ (compress words0 (wordV3C q)) = q ^ 10 := by
  simp only [wordV3C, wordV3, compress_mul words0_injective _ (keeps_sgen (words0_closed _ _) q),
    compress_mul words0_injective _ (keeps_sgenInv (words0_closed _ _) q), compress_sgen_0,
    compress_sgenInv_0, mul_one, mul_smul_comm, map_smul, trace_one_fin_one, smul_eq_mul]
  ring

theorem trace_wordV3C_4 (q : R) :
    LinearMap.trace R _ (compress words4 (wordV3C q)) = q ^ 10 := by
  simp only [wordV3C, wordV3, compress_mul words4_injective _ (keeps_sgen (words4_closed _ _) q),
    compress_mul words4_injective _ (keeps_sgenInv (words4_closed _ _) q), compress_sgen_4,
    compress_sgenInv_4, mul_one, mul_smul_comm, map_smul, trace_one_fin_one, smul_eq_mul]
  ring

theorem compress_wordV3J_1 (q : R) : compress words1 (wordV3J q) = P1_01i01i01i210012 q := by
  simp only [wordV3J, wordV3, compress_mul words1_injective _ (keeps_sgen (words1_closed _ _) q),
    compress_mul words1_injective _ (keeps_sgenInv (words1_closed _ _) q)]
  simp only [P1_01i01i01i210012_eq, P1_01i01i01i21001_eq, P1_01i01i01i2100_eq, P1_01i01i01i210_eq, P1_01i01i01i21_eq, P1_01i01i01i2_eq, P1_01i01i01i_eq, P1_01i01i0_eq, P1_01i01i_eq, P1_01i0_eq, P1_01i_eq, P1_0_eq,
    g0_1, g1_1, g1i_1, g2_1]

theorem compress_wordV3J_2 (q : R) : compress words2 (wordV3J q) = P2_01i01i01i210012 q := by
  simp only [wordV3J, wordV3, compress_mul words2_injective _ (keeps_sgen (words2_closed _ _) q),
    compress_mul words2_injective _ (keeps_sgenInv (words2_closed _ _) q)]
  simp only [P2_01i01i01i210012_eq, P2_01i01i01i21001_eq, P2_01i01i01i2100_eq, P2_01i01i01i210_eq, P2_01i01i01i21_eq, P2_01i01i01i2_eq, P2_01i01i01i_eq, P2_01i01i0_eq, P2_01i01i_eq, P2_01i0_eq, P2_01i_eq, P2_0_eq,
    g0_2, g1_2, g1i_2, g2_2]

theorem compress_wordV3J_3 (q : R) : compress words3 (wordV3J q) = P3_01i01i01i210012 q := by
  simp only [wordV3J, wordV3, compress_mul words3_injective _ (keeps_sgen (words3_closed _ _) q),
    compress_mul words3_injective _ (keeps_sgenInv (words3_closed _ _) q)]
  simp only [P3_01i01i01i210012_eq, P3_01i01i01i21001_eq, P3_01i01i01i2100_eq, P3_01i01i01i210_eq, P3_01i01i01i21_eq, P3_01i01i01i2_eq, P3_01i01i01i_eq, P3_01i01i0_eq, P3_01i01i_eq, P3_01i0_eq, P3_01i_eq, P3_0_eq,
    g0_3, g1_3, g1i_3, g2_3]

theorem trace_wordV3J_0 (q : R) :
    LinearMap.trace R _ (compress words0 (wordV3J q)) = q ^ 18 := by
  simp only [wordV3J, wordV3, compress_mul words0_injective _ (keeps_sgen (words0_closed _ _) q),
    compress_mul words0_injective _ (keeps_sgenInv (words0_closed _ _) q), compress_sgen_0,
    compress_sgenInv_0, mul_one, mul_smul_comm, map_smul, trace_one_fin_one, smul_eq_mul]
  ring

theorem trace_wordV3J_4 (q : R) :
    LinearMap.trace R _ (compress words4 (wordV3J q)) = q ^ 18 := by
  simp only [wordV3J, wordV3, compress_mul words4_injective _ (keeps_sgen (words4_closed _ _) q),
    compress_mul words4_injective _ (keeps_sgenInv (words4_closed _ _) q), compress_sgen_4,
    compress_sgenInv_4, mul_one, mul_smul_comm, map_smul, trace_one_fin_one, smul_eq_mul]
  ring

/-- `q^10·Tr_{V^{⊗4}}(K·V³)`, a trace on all of `V^{⊗4}`. -/
noncomputable def markov_V3 (q : R) : R := LinearMap.trace R _ (scaledPivot q * wordV3 q)

theorem markov_V3_eq (q : R) : markov_V3 q =
    q ^ 6 + q ^ 2 * LinearMap.trace R _ (P1_01i01i01i q) + q ^ 4 * LinearMap.trace R _ (P2_01i01i01i q)
      + q ^ 6 * LinearMap.trace R _ (P3_01i01i01i q) + q ^ 8 * q ^ 6 := by
  rw [markov_V3, trace_scaledPivot_mul, compress_wordV3_1, compress_wordV3_2, compress_wordV3_3,
    trace_wordV3_0, trace_wordV3_4]

/-- `q^14·Tr_{V^{⊗4}}(K·V³σ₂²)`, a trace on all of `V^{⊗4}`. -/
noncomputable def markov_V3C (q : R) : R := LinearMap.trace R _ (scaledPivot q * wordV3C q)

theorem markov_V3C_eq (q : R) : markov_V3C q =
    q ^ 10 + q ^ 2 * LinearMap.trace R _ (P1_01i01i01i22 q) + q ^ 4 * LinearMap.trace R _ (P2_01i01i01i22 q)
      + q ^ 6 * LinearMap.trace R _ (P3_01i01i01i22 q) + q ^ 8 * q ^ 10 := by
  rw [markov_V3C, trace_scaledPivot_mul, compress_wordV3C_1, compress_wordV3C_2, compress_wordV3C_3,
    trace_wordV3C_0, trace_wordV3C_4]

/-- `q^22·Tr_{V^{⊗4}}(K·V³J)`, a trace on all of `V^{⊗4}`. -/
noncomputable def markov_V3J (q : R) : R := LinearMap.trace R _ (scaledPivot q * wordV3J q)

theorem markov_V3J_eq (q : R) : markov_V3J q =
    q ^ 18 + q ^ 2 * LinearMap.trace R _ (P1_01i01i01i210012 q) + q ^ 4 * LinearMap.trace R _ (P2_01i01i01i210012 q)
      + q ^ 6 * LinearMap.trace R _ (P3_01i01i01i210012 q) + q ^ 8 * q ^ 18 := by
  rw [markov_V3J, trace_scaledPivot_mul, compress_wordV3J_1, compress_wordV3J_2, compress_wordV3J_3,
    trace_wordV3J_0, trace_wordV3J_4]

/-- With `h = q − q⁻¹` the scaled trace is `q^10` times the trace of `K` and the braid word
itself, in the generators `genEnd` of `V^{⊗4}`. -/
theorem markov_V3_eq_trace {q qi : R} (hq : q * qi = 1) :
    markov_V3 q = q ^ 10 * LinearMap.trace R _ (pivotalOp qi q *
      (genEnd (n := 4) q (q - qi) 0 1 * (genEnd (n := 4) q (q - qi) 1 2 - (q - qi) • 1)) ^ 3) := by
  have hh : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
  have hp : scaledPivot q = q ^ 4 • (pivotalOp qi q : Module.End R (St 4 → R)) := by
    have key : ∀ s : St 4, q ^ (2 * (4 - uCount s))
        = q ^ 4 * ∏ i, if s i = false then qi else q := by
      intro s
      have e : q ^ (2 * (4 - uCount s)) = ∏ i, if s i = false then q * qi else q * q := by
        rw [hq, Finset.prod_ite, Finset.prod_const_one, one_mul, Finset.prod_const, ← pow_two,
          ← pow_mul]
        congr 2
        revert s; decide
      rw [e, ← Fin.prod_const 4 q, ← Finset.prod_mul_distrib]
      exact Finset.prod_congr rfl fun i _ => by split_ifs <;> rfl
    refine LinearMap.ext fun x => funext fun s => ?_
    show q ^ (2 * (4 - uCount s)) * x s = q ^ 4 * ((∏ i, if s i = false then qi else q) * x s)
    rw [key, mul_assoc]
  rw [markov_V3, wordV3, hp, sgen_eq_smul_genEnd hh, sgenInv_eq_smul hh]
  simp only [smul_mul_assoc, mul_smul_comm, map_smul, smul_eq_mul, pow_succ, pow_zero, one_mul,
    mul_assoc]

set_option maxHeartbeats 8000000 in
/-- γγ clasp: `Tr(K V³σ₂²)·(q²+1) = Tr(K V³)·(q⁴+1)`, in the scaled form (`T' = q^(4+|w|)·Tr(K w)`). -/
theorem clasp_ratio (q : R) :
    markov_V3C q * (q ^ 2 + 1) = q ^ 2 * markov_V3 q * (q ^ 4 + 1) := by
  simp only [markov_V3C_eq, markov_V3_eq, tr_V3C_1, tr_V3C_2, tr_V3C_3, tr_V3_1, tr_V3_2, tr_V3_3]
  ring

set_option maxHeartbeats 8000000 in
/-- Hopf loop: `Tr(K V³J)·(q²+1)·B(q) = Tr(K V³)·q²(q⁴+1)·A(q)`, scaled form. -/
theorem loop_ratio (q : R) :
    markov_V3J q * ((q ^ 2 + 1) * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1))
      = q ^ 6 * markov_V3 q * (q ^ 2 * (q ^ 4 + 1) * (q ^ 12 - 4 * q ^ 10 + 3 * q ^ 8 - 4 * q ^ 6 + 3 * q ^ 4 - 4 * q ^ 2 + 1)) := by
  simp only [markov_V3J_eq, markov_V3_eq, tr_V3J_1, tr_V3J_2, tr_V3J_3, tr_V3_1, tr_V3_2, tr_V3_3]
  ring

end QOU.Nuclear.NPBoundElectronMarkovRatios
