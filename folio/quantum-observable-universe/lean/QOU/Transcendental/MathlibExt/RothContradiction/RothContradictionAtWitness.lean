import QOU.Transcendental.MathlibExt.RothContradiction.RothContradiction
import QOU.Transcendental.MathlibExt.RothContradiction

/-!
# `RothContradiction`, step 6 of 6: `roth_contradiction_at_witness`

Split from `QOU.Transcendental.MathlibExt.RothContradiction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 roth_contradiction_at_witness
-/

namespace MvPolynomial

open Finset

variable {m : ℕ}

/-- **The structural hypotheses are jointly satisfiable.**  `roth_contradiction` concludes `False`,
so its hypotheses are *supposed* to be jointly unsatisfiable — which means vacuity is not the risk.
The risk is that some **structural** subset is already inconsistent, making the theorem true for a
reason having nothing to do with Roth.  This rules that out by supplying every structural argument
at the parameters of `index_le_rothBound_witness` (`m = 2`, `p = q = 1`, `F = 10`, `a = 1`,
`r = (1,1)`, `H = (1024,1024)`, `P = 1`, `κ = 1024`, `α = 1024`, `G = 0`), leaving exactly the two
numeric conditions as hypotheses.

⚠ It does **not** show the collision fires.  At `μ = ν = 0` both remaining hypotheses are false —
`hlog` because `taylorConst > 1` makes its left side positive while its right side is `0`, and
`hgap` because `c₂² · 1 = 25` is not below `0`.  They must be false somewhere, or `False` would be
derivable from satisfiable hypotheses.  Both holding at once needs `μ ≈ m(½−ε)` from step 1 and
`K ≈ (2+δ)L` from an approximation exponent above `2`, which is Roth's inequality and is what a
parameter record has to deliver — not something a small witness can exhibit. -/
theorem roth_contradiction_at_witness
    (hlog : Real.log (taylorConst (fun _ : Fin 2 => 1) 1 1024)
        + ∑ _ : Fin 2, (((1 : ℕ) : ℝ)) * Real.log (((1 : ℕ) : ℝ))
        < 8 * (((0 : ℚ) : ℝ) - ((0 : ℚ) : ℝ)))
    (hgap : (rothConstant 2 : ℚ) ^ (2 ^ (2 - 1)) * (((1 : ℕ) : ℚ) / ((1 : ℕ) : ℚ))
        < (0 : ℚ) ^ (2 ^ (2 - 1))) :
    False :=
  roth_contradiction (m := 2) (by norm_num) (p := 1) (q := 1) (F := 10) one_pos le_rfl
    (a := 1) (r := fun _ => 1) (Hh := fun _ => 1024) (fun _ => one_ne_zero)
    { growth := by intro j k hjk; norm_num
      height := by intro j k _; exact le_rfl
      floorExp := by norm_num
      floor := by intro j _; norm_num
      heightBound := by intro j _; norm_num
      two_le := fun _ => by norm_num
      degPos := fun _ => one_ne_zero }
    (fun _ => (1024 : ℤ)) (fun _ => (1 : ℕ)) (fun _ => one_ne_zero)
    (fun _ => (1024 : ℝ)) (G := fun _ => 0) (T := fun _ => 8)
    (fun _ => le_rfl) (fun _ => Real.exp_nonneg _) (fun _ => by norm_num)
    (K := 8) (by norm_num) (fun _ => by norm_num)
    (B := 1024) (by norm_num) (fun _ => by norm_num)
    (1 : MvPolynomial (Fin 2) ℤ) (fun h => by rw [← C_1, degreeOf_C]; norm_num)
    ⟨one_ne_zero, fun h => by rw [← C_1, degreeOf_C]; norm_num, fun n => by
      simp only [coeff_one]; split_ifs <;> norm_num⟩
    (by intro _; norm_num [InRothFracSet])
    (H := 1) (fun k => by simp only [coeff_one]; split_ifs <;> norm_num)
    (μ := 0) (ν := 0) le_rfl (by simpa using index_nonneg _ _ _)
    (by rw [taylorConst]; positivity)
    hlog hgap

end MvPolynomial
