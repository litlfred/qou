import QOU.Core.LogCutMulPos
import QOU.MassTheory.ChainTraceFactor

/-!
# QOU.Core.ChainTraceFactorLogCuts — the bond-constant log identities on cuts

Strangler shard S2 (2026-12-05). `QOU.MassTheory.ChainTraceFactor` defines the bond constants
`L_pp = −log z`, `L_nn = −log (z − h)` with `z = q³/(q² + 1)` (`markovZ`) and
`z − h = 1/(q(q² + 1))` (`markovZ_sub_heckeH`). Its two real-logarithm identities

* `L_nn = log q + log (q² + 1)`,
* `L_pp + L_nn = 2 log (q + q⁻¹)`,

are restated here on cuts, at any cut `Z` for the real point `q` inside `[lo, hi]`, `0 < lo`:

* `bondNN_logCut`: `log (Z(Z² + 1))` agrees with `log Z + log (Z² + 1)`. With
  `L_nn = −log (1/(q(q² + 1))) = log (q(q² + 1))` this is the first identity.
* `bondPPNN_logCut`: `log (Z(Z² + 1)) + log Z²` agrees with `log z(Z) + log (Z² + 1)²`.
  Over `ℝ` this reads `L_nn + 2 log q = −L_pp + 2 log (q² + 1)`, which is the second identity,
  since `2 log (q + q⁻¹) = 2 log (q² + 1) − 2 log q`. All four maps are monotone on `(0, ∞)`,
  which is why the identity is stated in this form: `q + q⁻¹` and `z − h` are not monotone.

Both follow from `log (ab) = log a + log b` on cuts (`QOU.Core.LogCutMulPos`) and the
polynomial identity `q(q² + 1)·q² = z(q)·(q² + 1)²`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ChainTraceFactorLogCuts

open QOU.Core.LawvereCut QOU.Core.OddModulus QOU.Core.ExpCutAdd QOU.Core.LogCutAdd
open QOU.Core.CutApply QOU.Core.LogCutOrder QOU.Core.LogCutMulPos
open QOU.MassTheory.ChainTraceFactor

variable {lo hi : ℚ}

/-! ## Monotone pieces on `[lo, hi]`, `0 < lo` -/

theorem mono_id : MonotoneOn (fun x : ℚ => x) (Set.Icc lo hi) := fun _ _ _ _ h => h

theorem mono_sq (hlo : 0 < lo) : MonotoneOn (fun x : ℚ => x ^ 2) (Set.Icc lo hi) :=
  fun _ hx _ _ hxy => pow_le_pow_left₀ (hlo.le.trans hx.1) hxy 2

theorem mono_sq_add_one (hlo : 0 < lo) :
    MonotoneOn (fun x : ℚ => x ^ 2 + 1) (Set.Icc lo hi) := by
  intro x hx y hy hxy
  have := mono_sq hlo hx hy hxy
  dsimp only at this ⊢
  linarith

theorem mono_sq_add_one_sq (hlo : 0 < lo) :
    MonotoneOn (fun x : ℚ => (x ^ 2 + 1) ^ 2) (Set.Icc lo hi) :=
  fun _ hx _ hy hxy => pow_le_pow_left₀ (by positivity) (mono_sq_add_one hlo hx hy hxy) 2

theorem mono_mul_sq_add_one (hlo : 0 < lo) :
    MonotoneOn (fun x : ℚ => x * (x ^ 2 + 1)) (Set.Icc lo hi) :=
  monotoneOn_mul mono_id (mono_sq_add_one hlo) hlo (by positivity)

theorem markovZ_pos' {x : ℚ} (hx : 0 < x) : 0 < markovZ x := by
  unfold markovZ; positivity

theorem mono_markovZ (hlo : 0 < lo) : MonotoneOn (fun x : ℚ => markovZ x) (Set.Icc lo hi) := by
  intro x hx y _ hxy
  have hx0 : 0 < x := hlo.trans_le hx.1
  have hy0 : 0 < y := hx0.trans_le hxy
  dsimp only
  unfold markovZ
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have h3 : x ^ 3 ≤ y ^ 3 := pow_le_pow_left₀ hx0.le hxy 3
  nlinarith [mul_nonneg (mul_nonneg (sq_nonneg x) (sq_nonneg y)) (sub_nonneg.2 hxy)]

/-! ## `L_nn` -/

/-- **`L_nn = log q + log (q² + 1)` on cuts.** At any cut `Z` in `[lo, hi]`, `0 < lo`, the log
of `Z(Z² + 1)` agrees with `log Z + log (Z² + 1)`. -/
theorem bondNN_logCut (hlo : 0 < lo) (Z : Cut ℚ) :
    CutAgree
      (Cut.applyMono (fun x => logCut (x * (x ^ 2 + 1))) lo hi
        (logComp_monoOn (mono_mul_sq_add_one hlo) (by positivity)) Z)
      (Cut.add (Cut.applyMono (fun x => logCut x) lo hi (logComp_monoOn mono_id hlo) Z)
        (Cut.applyMono (fun x => logCut (x ^ 2 + 1)) lo hi
          (logComp_monoOn (mono_sq_add_one hlo) (by positivity)) Z)) :=
  logComp_mul_agree mono_id (mono_sq_add_one hlo) hlo (show (0 : ℚ) < lo ^ 2 + 1 by positivity) Z

/-! ## `L_pp + L_nn` -/

/-- `q(q² + 1)·q² = z(q)·(q² + 1)²`. -/
theorem mul_sq_eq_markovZ_mul (x : ℚ) :
    x * (x ^ 2 + 1) * x ^ 2 = markovZ x * (x ^ 2 + 1) ^ 2 := by
  have hne : x ^ 2 + 1 ≠ 0 := by positivity
  unfold markovZ
  rw [div_mul_eq_mul_div, eq_div_iff hne]
  ring

/-- The pointwise identity at a positive rational. -/
theorem bondPPNN_logCut_rat {x : ℚ} (hx : 0 < x) :
    CutAgree (Cut.add (logCut (x * (x ^ 2 + 1))) (logCut (x ^ 2)))
      (Cut.add (logCut (markovZ x)) (logCut ((x ^ 2 + 1) ^ 2))) := by
  have h1 : 0 < x * (x ^ 2 + 1) := by positivity
  have h2 : 0 < x ^ 2 := by positivity
  have A := cutAgree_symm (logCut_mul h1 h2)
  have B := logCut_mul (markovZ_pos' hx) (show (0 : ℚ) < (x ^ 2 + 1) ^ 2 by positivity)
  rw [← mul_sq_eq_markovZ_mul] at B
  exact cutAgree_trans A B (logCut_located (mul_pos h1 h2))

/-- **`L_pp + L_nn = 2 log (q + q⁻¹)` on cuts.** At any cut `Z` in `[lo, hi]`, `0 < lo`,
`log (Z(Z² + 1)) + log Z²` agrees with `log z(Z) + log (Z² + 1)²`. -/
theorem bondPPNN_logCut (hlo : 0 < lo) (Z : Cut ℚ) :
    CutAgree
      (Cut.add
        (Cut.applyMono (fun x => logCut (x * (x ^ 2 + 1))) lo hi
          (logComp_monoOn (mono_mul_sq_add_one hlo) (by positivity)) Z)
        (Cut.applyMono (fun x => logCut (x ^ 2)) lo hi
          (logComp_monoOn (mono_sq hlo) (by positivity)) Z))
      (Cut.add
        (Cut.applyMono (fun x => logCut (markovZ x)) lo hi
          (logComp_monoOn (mono_markovZ hlo) (markovZ_pos' hlo)) Z)
        (Cut.applyMono (fun x => logCut ((x ^ 2 + 1) ^ 2)) lo hi
          (logComp_monoOn (mono_sq_add_one_sq hlo) (by positivity)) Z)) := by
  have hx : ∀ x, lo ≤ x → 0 < x := fun x h => hlo.trans_le h
  refine applyMono_add_add_agree _ _ _ _ _ _ _ _
    (fun x h1 _ => ⟨logCut_located (by have := hx x h1; positivity),
      logCut_located (by have := hx x h1; positivity)⟩)
    (fun x h1 _ => ⟨logCut_located (markovZ_pos' (hx x h1)),
      logCut_located (by have := hx x h1; positivity)⟩)
    (fun x h1 _ => bondPPNN_logCut_rat (hx x h1)) Z

end QOU.Core.ChainTraceFactorLogCuts
