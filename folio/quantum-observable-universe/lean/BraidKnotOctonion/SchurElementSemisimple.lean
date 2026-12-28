import BraidKnotOctonion.HeckeSchurElements
import BraidKnotOctonion.HeckeSemisimpleCriterion

/-!
# `H_n(q)` is semisimple exactly when every Schur element is a unit

`R` is a commutative ring, `q` a unit, `Q = q²`, and `H = H_{m+1}(q)`. The **Schur element** of a
Young diagram `λ` is

    c_λ = Q^{-n(λ)} ∏_{x ∈ λ} [h(x)]_Q,     [k]_Q = 1 + Q + ⋯ + Q^{k-1},

with `h(x)` the hook length (`schurLaurent`). It needs no division, so it makes sense over every
commutative ring. Over a field with `Q ≠ 1` it is `QOU.SchurWeyl.schurElt` (`schurLaurent_eq_schurElt`),
and for `Q` not a root of unity `symTrace_eq_sum_schur` writes the symmetrising trace
`τ(T_w) = δ_{w,1}` as `Σ_λ χ_λ / c_λ`, which is what makes `c_λ` the Schur element of `λ`.

* `isSemisimpleRing_hecke_iff_schur`: if `Q - 1` is zero or a unit, `H` is semisimple exactly when `R`
  is semisimple and `c_λ` is a unit for every `λ` with `m + 1` cells.
* `isSemisimpleRing_hecke_iff_schur_of_isField`: over a field, of any characteristic and for any `q ≠ 0`,
  `H` is semisimple exactly when `c_λ ≠ 0` for every `λ` with `m + 1` cells.

Proof. The hook lengths of `λ` are at most `m + 1`, and those of the single row are `1, …, m + 1`. So
all `c_λ` are units exactly when `[2]_Q, …, [m+1]_Q` are, and `isSemisimpleRing_hecke_iff` applies.

-- Ref: [geckpfeiffer2000] Thm 7.2.6 (semisimplicity and Schur elements), §10.5 (type A)
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SchurElementSemisimple

open Finset QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.QBeta.WenzlWeight
open QOU.Hecke.SchurElementQFactorialProduct QOU.QInteger

universe u

/-- Over a field with `Q ≠ 1` the Schur element is `Q^{-n(λ)} ∏_x (1 - Q^{h(x)}) / (1 - Q)`. -/
theorem schurLaurent_eq_schurElt {F : Type*} [Field F] (Q : Fˣ) (hQ : (Q : F) ≠ 1)
    (μ : YoungDiagram) : schurLaurent Q μ = schurElt (Q : F) μ := by
  rw [schurElt_eq, schurLaurent, schurHookProd, div_eq_inv_mul, Units.val_inv_eq_inv_val, inv_pow]
  refine congrArg _ (Finset.prod_congr rfl fun x _ => ?_)
  rw [eq_div_iff (sub_ne_zero.mpr hQ.symm)]
  exact geom_sum_mul_neg _ _

variable {R : Type u} [CommRing R]

/-- All Schur elements at size `n` are units exactly when `[2]_Q, …, [n]_Q` are. -/
theorem forall_isUnit_schurLaurent_iff (Q : Rˣ) (m : ℕ) :
    (∀ μ : YoungDiagram, μ.cells.card = m + 1 → IsUnit (schurLaurent Q μ)) ↔
      ∀ k : ℕ, 2 ≤ k → k ≤ m + 1 → IsUnit (∑ i ∈ range k, (Q : R) ^ i) := by
  rw [← isUnit_qFactGeo_iff]
  refine ⟨fun h => ?_, fun h μ hμ => ?_⟩
  · rw [← schurLaurent_rowDiagram]
    exact h _ (rowDiagram_card _)
  · rw [schurLaurent, schurHookProd]
    refine ((Units.isUnit _).pow _).mul (IsUnit.prod_iff.mpr fun x hx => ?_)
    obtain ⟨h1, h2⟩ := hook_bounds_of_mem_cells hx
    have := IsUnit.prod_iff.mp h (hook μ x - 1) (mem_range.mpr (by omega))
    rwa [Nat.sub_add_cancel h1] at this

/-- **The Geck–Pfeiffer criterion for `H_{m+1}(q)` over a commutative ring.** If `q² - 1` is zero or a
unit, the algebra is semisimple exactly when `R` is semisimple and every Schur element is a unit. -/
theorem isSemisimpleRing_hecke_iff_schur (m : ℕ) (q : Rˣ)
    (h1 : (q : R) ^ 2 = 1 ∨ IsUnit ((q : R) ^ 2 - 1)) :
    IsSemisimpleRing (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) ↔
      IsSemisimpleRing R ∧
        ∀ μ : YoungDiagram, μ.cells.card = m + 1 → IsUnit (schurLaurent (q ^ 2) μ) := by
  rw [isSemisimpleRing_hecke_iff m q h1, forall_isUnit_schurLaurent_iff, Units.val_pow_eq_pow_val]

/-- **The Geck–Pfeiffer criterion over a field**, for every `q ≠ 0` and every characteristic. -/
theorem isSemisimpleRing_hecke_iff_schur_of_isField (hR : IsField R) (m : ℕ) (q : Rˣ) :
    IsSemisimpleRing (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) ↔
      ∀ μ : YoungDiagram, μ.cells.card = m + 1 → schurLaurent (q ^ 2) μ ≠ 0 := by
  have hu : ∀ a : R, a ≠ 0 ↔ IsUnit a := fun a => by
    letI := hR.toField
    exact isUnit_iff_ne_zero.symm
  simp only [isSemisimpleRing_hecke_iff_of_isField m hR q, hu, forall_isUnit_schurLaurent_iff,
    Units.val_pow_eq_pow_val]

end QOU.SchurWeyl.SchurElementSemisimple
