import QOU.StandardModel.VacuumRingCarrierBridges
import MathlibExt.ChebyshevSeq
import QOU.BraidsAndKnots.N26BorromeanMilnorTrialityBridge
import QOU.Nuclear.NPSecondOrderObstructions
import QOU.StandardModel.EWHiggsTorusLinkTripletReduction
import QOU.StandardModel.F18HiggsDoubletCount
import QOU.StandardModel.F7N70BringTrilogarithmUnification
import QOU.StandardModel.F7N70HeatKernelAndSzegoContourBridge
import QOU.StandardModel.N70BringSzegoKernelAndN18LogDetBridge
import QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack
import QOU.StandardModel.PositiveTransferResponse

/-!
# Carrier bridges, part 3: the recursion copies added after 2026-12-17

Owner rulings 2026-12-17 and 2026-12-30: Mathlib's `Polynomial.Chebyshev.S` is the canonical
`u_n(δ)`; other definitions are bridged to it, and no existing statement changes. In this
library the bridge target is `chebU` / `chebS` of `T2VacuumAetherHypothesisStrata`
(`chebU_succ_eq_aeval_chebyshevS` connects `chebU` to Mathlib).

Two uniqueness lemmas do the work: a sequence with the three-term recursion
`x_{n+2} = c·x_{n+1} − x_n` is determined by its first two values.

* `eq_mul_chebU_of_rec`: `x_0 = 0`, `x_1 = a` gives `x_n = a · u_n(c)`.
* `eq_chebS_of_rec`: `x_0 = 2`, `x_1 = c` gives `x_n = s_n(c)`.

Each carrier below is then one line. `reebPoly` of the N64 module has an inhomogeneous recursion
(`… + 2`) and is not a copy of either sequence; it has no bridge here.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VacuumRingCarrierBridges

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata (chebU chebS)

variable {K : Type*} [CommRing K]

/-! ## Uniqueness for the three-term recursion -/

/-- A sequence with `x_0 = 0`, `x_1 = a` and `x_{n+2} = c·x_{n+1} − x_n` is `a · u_n(c)`. -/
theorem eq_mul_chebU_of_rec (f : ℕ → K) (a c : K) (h0 : f 0 = 0) (h1 : f 1 = a)
    (h2 : ∀ n, f (n + 2) = c * f (n + 1) - f n) (n : ℕ) : f n = a * chebU c n := by
  have key : ∀ m : ℕ, f m = a * chebU c m ∧ f (m + 1) = a * chebU c (m + 1) := by
    intro m
    induction m with
    | zero =>
      refine ⟨?_, ?_⟩
      · rw [h0]; show (0 : K) = a * 0; ring
      · rw [h1]; show a = a * 1; ring
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      have e : chebU c (k + 2) = c * chebU c (k + 1) - chebU c k := rfl
      rw [h2 k, ih.1, ih.2, e]
      ring
  exact (key n).1

/-- A sequence with `x_0 = 2`, `x_1 = c` and `x_{n+2} = c·x_{n+1} − x_n` is `s_n(c)`. -/
theorem eq_chebS_of_rec (f : ℕ → K) (c : K) (h0 : f 0 = 2) (h1 : f 1 = c)
    (h2 : ∀ n, f (n + 2) = c * f (n + 1) - f n) (n : ℕ) : f n = chebS c n := by
  have key : ∀ m : ℕ, f m = chebS c m ∧ f (m + 1) = chebS c (m + 1) := by
    intro m
    induction m with
    | zero => exact ⟨h0, h1⟩
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      have e : chebS c (k + 2) = c * chebS c (k + 1) - chebS c k := rfl
      rw [h2 k, ih.1, ih.2, e]
  exact (key n).1

/-! ## The carriers -/

/-- **The `MathlibContrib` sequence.** `MathlibExt.ChebyshevSeq.chebU` (source in
`MathlibContrib.Algebra.Order.ChebyshevSeq`) is `u_n`, hence Mathlib's `Polynomial.Chebyshev.S`
by `chebU_succ_eq_aeval_chebyshevS` (owner ruling 2026-12-30: `Chebyshev.S` stays canonical, with
one bridge from `ChebyshevSeq`). -/
theorem chebyshevSeq_chebU_eq_chebU (s : K) (n : ℕ) :
    MathlibExt.ChebyshevSeq.chebU s n = chebU s n := by
  rw [eq_mul_chebU_of_rec (MathlibExt.ChebyshevSeq.chebU s) 1 s rfl rfl (fun _ => rfl) n, one_mul]

/-- `MathlibExt.ChebyshevSeq.chebU s (n+1)` is `Polynomial.Chebyshev.S ℤ n` evaluated at `s`. -/
theorem chebyshevSeq_chebU_succ_eq_aeval_chebyshevS (s : K) (n : ℕ) :
    MathlibExt.ChebyshevSeq.chebU s (n + 1)
      = Polynomial.aeval s (Polynomial.Chebyshev.S ℤ (n : ℤ)) := by
  rw [chebyshevSeq_chebU_eq_chebU, chebU_succ_eq_aeval_chebyshevS]

/-- `qBalInt q qi` of the trilogarithm module is `u_n(q + qi)`. -/
theorem qBalInt_trilogarithm_eq_chebU (q qi : K) (n : ℕ) :
    F7N70BringTrilogarithmUnification.qBalInt q qi n = chebU (q + qi) n := by
  rw [eq_mul_chebU_of_rec (F7N70BringTrilogarithmUnification.qBalInt q qi) 1 (q + qi)
    rfl rfl (fun _ => rfl) n, one_mul]

/-- `qBalInt q qi` of the heat-kernel module is `u_n(q + qi)`. -/
theorem qBalInt_heatKernel_eq_chebU (q qi : K) (n : ℕ) :
    F7N70HeatKernelAndSzegoContourBridge.qBalInt q qi n = chebU (q + qi) n := by
  rw [eq_mul_chebU_of_rec (F7N70HeatKernelAndSzegoContourBridge.qBalInt q qi) 1 (q + qi)
    rfl rfl (fun _ => rfl) n, one_mul]

/-- `qBalInt q qi` of the Szegő-kernel module is `u_n(q + qi)`. -/
theorem qBalInt_szego_eq_chebU (q qi : K) (n : ℕ) :
    N70BringSzegoKernelAndN18LogDetBridge.qBalInt q qi n = chebU (q + qi) n := by
  rw [eq_mul_chebU_of_rec (N70BringSzegoKernelAndN18LogDetBridge.qBalInt q qi) 1 (q + qi)
    rfl rfl (fun _ => rfl) n, one_mul]

/-- `qInt δ` of the N32/N34 module is `u_n(δ)`. -/
theorem qInt_n32_eq_chebU (δ : K) (n : ℕ) :
    N32N34RibbonDualityAndSUq5UnimodularityAttack.qInt δ n = chebU δ n := by
  rw [eq_mul_chebU_of_rec (N32N34RibbonDualityAndSUq5UnimodularityAttack.qInt δ) 1 δ
    rfl rfl (fun _ => rfl) n, one_mul]

/-- `uSeq q qi` of the N26 module is `(q − qi) · u_n(q² + qi²)`. -/
theorem uSeq_eq_mul_chebU (q qi : K) (n : ℕ) :
    QOU.BraidsAndKnots.N26BorromeanMilnorTrialityBridge.uSeq q qi n
      = (q - qi) * chebU (q ^ 2 + qi ^ 2) n :=
  eq_mul_chebU_of_rec _ (q - qi) (q ^ 2 + qi ^ 2) rfl rfl (fun _ => rfl) n

/-- `chebyshevTrace c` of the n–p obstruction module is `s_n(2 − c)`. -/
theorem chebyshevTrace_eq_chebS (c : K) (n : ℕ) :
    QOU.Nuclear.NPSecondOrderObstructions.chebyshevTrace c n = chebS (2 - c) n :=
  eq_chebS_of_rec _ (2 - c) rfl rfl (fun _ => rfl) n

/-- `lucasTrace` of the electroweak triplet module is `s_n(7)` over `ℤ`. -/
theorem lucasTrace_eq_chebS (n : ℕ) :
    EWTripletReduction.lucasTrace n = chebS (7 : ℤ) n :=
  eq_chebS_of_rec _ 7 rfl rfl (fun _ => rfl) n

/-- `lucas` of the Higgs doublet-count module is `s_n(7)` over `ℤ`. -/
theorem lucas_eq_chebS (n : ℕ) :
    F18HiggsDoubletCount.lucas n = chebS (7 : ℤ) n :=
  eq_chebS_of_rec _ 7 rfl rfl (fun _ => rfl) n

/-- `wave c` of the transfer-response module is the first-kind Chebyshev sequence `T_n(c)`:
`2 · wave c n = s_n(2c)`. -/
theorem two_mul_wave_eq_chebS (c : K) (n : ℕ) :
    2 * PositiveTransferResponse.wave c n = chebS (2 * c) n :=
  eq_chebS_of_rec (fun m => 2 * PositiveTransferResponse.wave c m) (2 * c)
    (by show 2 * (1 : K) = 2; ring) rfl
    (fun m => by
      show 2 * (2 * c * PositiveTransferResponse.wave c (m + 1) - PositiveTransferResponse.wave c m)
        = 2 * c * (2 * PositiveTransferResponse.wave c (m + 1))
          - 2 * PositiveTransferResponse.wave c m
      ring) n

end QOU.StandardModel.VacuumRingCarrierBridges
