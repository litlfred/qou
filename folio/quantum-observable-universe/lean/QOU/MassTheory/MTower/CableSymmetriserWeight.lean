/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.OcneanuWeightRowColumn
import QOU.MassTheory.MTower.CableSymmetriserTrace

/-!
# The one-row Wenzl weight is the trace of the cable symmetriser

Two independent routes reach the same number.

* `CableSymmetriserTrace.tr_symL` (PR #12742) uses only the Markov rule on a braided tower:
  `tr(SymL 0 k) = Π_{m<k} (1 + z q [m+1]_{q²})`.
* `OcneanuMarkovTraceEveryZ` writes the Ocneanu trace at every `z` as the weighted character sum
  `Σ_λ w_λ(q, z) χ_λ`, and `RowColumnWeight.ocneanuWeight_row` evaluates the one-row weight:
  `[k]! · w_{(k)}(q, z) = Π_{j<k} (1 + z q [j]_{q²})`.

`tr_symL_eq_rowWeight` puts them together on the Hecke colimit `H_∞(q)` at every `z`:
`tr(SymL 0 k) = [k+1]! · w_{(k+1)}(q, z)`. `SymL 0 k` is the unnormalised `q`-symmetriser on the
`k + 1` strands `0, …, k`; it acts by `[k+1]!` on the one-row block, so the identity reads
`tr(P) = w_{(k+1)} · χ_{(k+1)}(P)`. The characters of the other blocks on `SymL 0 k` are not
computed here, and nothing is claimed about them.

At `z = z_d` the same equation is the level-`d` (`gl_d` Jimbo) case, by
`RowColumnWeight.wenzlWeight_row` and `JimboGL.jimboTrace_eq_wenzl`.

Preregistered in `docs/audits/2026-12-07-markov-row-weight-prereg.md` (T3).

## Base ring (§7c)

Generic `[Field K]`, every `z : K`, `q` generic; no ordering, no measured value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableSymmetriser

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
  QOU.SchurWeyl QOU.SchurWeyl.RowColumnWeight Finset

variable {K : Type*} [Field K]

/-- **T3. The one-row weight from the symmetriser trace**, on `H_∞(q)` at every `z`:
`tr(SymL 0 k) = [k+1]! · w_{(k+1)}(q, z)`. -/
theorem tr_symL_eq_rowWeight (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : K)) ^ k ≠ 1) (z : K) (k : ℕ) :
    (SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen z).tr
        (SymL (SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen z) q 0 k)
      = qfact q (k + 1) * ocneanuWeight q z (rowYD (k + 1)) := by
  set T := SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen z
  haveI : BraidedTower T :=
    HeckeColimitFamilyTrace.braidedTower_ocneanuMarkovTraceAt _ (mul_inv_cancel₀ hq0)
  have hquad : ∀ m, T.g m * T.g m = (q - q⁻¹) • T.g m + 1 := by
    intro m
    have h := HeckeColimit.gLim_quadratic K q q⁻¹ m
    rw [mul_inv_cancel₀ hq0, one_smul] at h
    exact h
  have hqh : q * (q - q⁻¹) + 1 = q * q := by rw [mul_sub, mul_inv_cancel₀ hq0]; ring
  have hden : ∀ h < k + 1, (q ^ 2) ^ (h + 1) ≠ 1 := fun h _ => by
    have := hgen ((h + 1 : ℕ) : ℤ) (by omega)
    rwa [zpow_natCast] at this
  rw [tr_symL q (q - q⁻¹) hquad hqh 0 k, ocneanuWeight_row q z (k + 1)
      (fun h hh => (sub_ne_zero.2 (hden h hh)).isUnit), prod_range_succ',
    SeminormalRep.ocneanuMarkovTraceColimit_z]
  simp only [levelBracket, range_zero, sum_empty, mul_zero, add_zero, mul_one]
  refine prod_congr rfl fun m _ => ?_
  simp only [← pow_mul]
