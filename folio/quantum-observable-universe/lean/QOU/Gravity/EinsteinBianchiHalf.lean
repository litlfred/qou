import Mathlib.Tactic

/-!
# The Einstein `−½` from contracted Bianchi + conservation

Owner ruling (2026-12-01, #10778): derive the Einstein `−½` by the Bianchi route. Register:
`computations/probes/mtower/briefs/f14j_einstein_bianchi_register.md`.

## (1) Generic, no manifolds

`R` a commutative ring with `⅟2`, `Fld` an `R`-module, `∇ᵃ : Fld →ₗ Fld` (`a : ι`, `ι` finite; index raising absorbed),
`div_b X = Σ_a ∇ᵃ (X a b)`. If the field equation `Ric_ab + c (g Scal)_ab = κ T_ab` holds, the contracted Bianchi
identity `div_b Ric = ½ ∇_b Scal` and the metric term `div_b (g Scal) = ∇_b Scal` hold, and `T` is conserved
(`div_b T = 0`), then `(½ + c) ∇_b Scal = 0` for every `b` (`half_add_c_smul`). Over a module without zero-smul
divisors, a single `∇_b Scal ≠ 0` forces `c = −½` (`c_eq_neg_half`).

## (2) The categorical version, for an endomorphism `R_∫` (`categorical-action-notation.md`)

* **Inner derivations cannot fix `c`** (`inner_derivation_blind`): in any ring, `[X, R + c·t·1] = [X, R]` for every `c`,
  so the Bianchi route through `δ = [X, ·]` places no constraint on `c` at all.
* **Conditional** (`categorical_half_add_c`): for a linear `δ` acting on the scalar line by `d`
  (`δ(t•1) = d(t)•1`), the categorical contracted Bianchi identity `δ R = ½ d(tr R)•1` taken as a HYPOTHESIS, and
  `δ T = 0`, the categorical Einstein equation `R + c tr(R)•1 = T` gives `(½ + c) d(tr R) = 0`. Whether that hypothesis holds
  for `R_∫` is open: the corpus defines no divergence on `End(A)`.

## Related routes

* `prop:palatini-trace-reversal` (`QOU/Gravity/PalatiniTraceReversal.lean`: `palatini_contraction`,
  `palatini_trace_reversal`; #10767, #10779) derives the same `−½` from the ε–ε contraction of the Palatini four-form,
  with the frame variation as a stated hypothesis. This file is the independent Bianchi route.
* The pairing form of the conservation premise is in `QOU/Gravity/StressEnergyConservation.lean` (#10783).
-/

namespace QOU.Gravity.EinsteinBianchiHalf

open Finset

section Generic

variable {R Fld ι : Type*} [CommRing R] [Invertible (2 : R)] [AddCommGroup Fld] [Module R Fld] [Fintype ι]

/-- The divergence `div_b X = Σ_a ∇ᵃ (X a b)`. -/
def div (nabla : ι → Fld →ₗ[R] Fld) (X : ι → ι → Fld) (b : ι) : Fld := ∑ a, nabla a (X a b)

omit [Invertible (2 : R)] in
theorem div_add (nabla : ι → Fld →ₗ[R] Fld) (X Y : ι → ι → Fld) (b : ι) :
    div nabla (fun a b => X a b + Y a b) b = div nabla X b + div nabla Y b := by
  simp [div, map_add, sum_add_distrib]

omit [Invertible (2 : R)] in
theorem div_smul (nabla : ι → Fld →ₗ[R] Fld) (c : R) (X : ι → ι → Fld) (b : ι) :
    div nabla (fun a b => c • X a b) b = c • div nabla X b := by
  simp [div, map_smul, smul_sum]

/-- **The Bianchi route**: `(½ + c) ∇_b Scal = 0`. -/
theorem half_add_c_smul (nabla : ι → Fld →ₗ[R] Fld) (Ric gScal T : ι → ι → Fld) (dScal : ι → Fld) (c κ : R)
    (hField : ∀ a b, Ric a b + c • gScal a b = κ • T a b)
    (hBianchi : ∀ b, div nabla Ric b = (⅟(2 : R) : R) • dScal b)
    (hMetric : ∀ b, div nabla gScal b = dScal b)
    (hCons : ∀ b, div nabla T b = 0) (b : ι) :
    ((⅟(2 : R) : R) + c) • dScal b = 0 := by
  have h1 : div nabla (fun a b => Ric a b + c • gScal a b) b = div nabla (fun a b => κ • T a b) b := by
    simp only [hField]
  rw [div_add, div_smul, div_smul, hBianchi, hMetric, hCons, smul_zero] at h1
  rw [add_smul]; exact h1

/-- **`c = −½`** as soon as one component `∇_b Scal` is nonzero (no zero-smul divisors). -/
theorem c_eq_neg_half [NoZeroSMulDivisors R Fld] (nabla : ι → Fld →ₗ[R] Fld) (Ric gScal T : ι → ι → Fld)
    (dScal : ι → Fld) (c κ : R)
    (hField : ∀ a b, Ric a b + c • gScal a b = κ • T a b)
    (hBianchi : ∀ b, div nabla Ric b = (⅟(2 : R) : R) • dScal b)
    (hMetric : ∀ b, div nabla gScal b = dScal b)
    (hCons : ∀ b, div nabla T b = 0) {b : ι} (hb : dScal b ≠ 0) :
    c = -(⅟(2 : R) : R) := by
  have h := half_add_c_smul nabla Ric gScal T dScal c κ hField hBianchi hMetric hCons b
  rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero h with h' | h'
  · linear_combination h'
  · exact absurd h' hb

end Generic

section Categorical

variable {K E : Type*} [CommRing K] [Invertible (2 : K)] [Ring E] [Algebra K E]

omit [Invertible (2 : K)] in
/-- **Inner derivations are blind to `c`**: `[X, R + c t·1] = [X, R]` for every `c`. -/
theorem inner_derivation_blind (X Rint : E) (c t : K) :
    X * (Rint + (c * t) • (1 : E)) - (Rint + (c * t) • (1 : E)) * X = X * Rint - Rint * X := by
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
  abel

/-- **Conditional categorical Bianchi route.** `δ` linear on `E`, acting on the scalar line by `d`; the categorical
contracted Bianchi identity `δ R = ½ d(tr R)•1` is a HYPOTHESIS (open for `R_∫`). Then `(½ + c) d(tr R) = 0`. -/
theorem categorical_half_add_c [NoZeroSMulDivisors K E] [Nontrivial E] (δ : E →ₗ[K] E) (d : K → K) (tr : E →ₗ[K] K)
    (Rint T : E) (c : K)
    (hScalar : ∀ t : K, δ (t • (1 : E)) = d t • (1 : E))
    (hEinstein : Rint + (c * tr Rint) • (1 : E) = T)
    (hBianchi : δ Rint = ((⅟(2 : K) : K) * d (tr Rint)) • (1 : E))
    (hCons : δ T = 0)
    (hd : ∀ t : K, d (c * t) = c * d t) :
    ((⅟(2 : K) : K) + c) * d (tr Rint) = 0 := by
  have h := congrArg δ hEinstein
  rw [map_add, hScalar, hBianchi, hCons, hd, ← add_smul] at h
  have h1 : (((⅟(2 : K) : K) + c) * d (tr Rint)) • (1 : E) = (0 : K) • (1 : E) := by
    rw [zero_smul, ← h]; congr 1; ring
  rw [← sub_eq_zero, ← sub_smul] at h1
  rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero h1 with h2 | h2
  · exact sub_eq_zero.mp h2
  · exact absurd h2 one_ne_zero

end Categorical

end QOU.Gravity.EinsteinBianchiHalf
