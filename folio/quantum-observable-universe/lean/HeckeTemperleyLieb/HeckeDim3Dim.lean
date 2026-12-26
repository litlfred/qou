import HeckeTemperleyLieb.HeckeDim3
import HeckeTemperleyLieb.HeckeDim3Indep
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# QOU.SchurWeyl.HeckeDim3Dim — `rank H_3(q) = 6` (SW-7 capstone, dimension)

The six reduced words `{1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀}` form a **basis** of
`H_3(q) = Hecke R q qi 2` over every commutative ring `R` with `q·qi = 1`:

* **span** `⊤` — `HeckeDim3.span_sixWords_eq_top`,
* **linear independence** — `HeckeDim3Indep.sixFamily_indep`,

so `Module.finrank R (H_3(q)) = 6 = 3!` when `R` is nontrivial.  This is the dimension half of
R2-inst at `n = 3`; the matching Wedderburn *isomorphism* `H_3(q) ≅ R × R × M₂(R)`, which needs
`q² + 1` and `q⁴ + q² + 1` to be units, is `HeckeWedderburn3.wedderburn3`.

LaTeX label: `prop:hecke3-dim-six`
-/

namespace QOU.SchurWeyl

open Hecke Matrix

section Dim

variable {R : Type*} [CommRing R] {q qi : R}

/-- The six reduced words form a **basis** of `H_3(q)`, over any commutative ring in which `q` is
a unit. -/
noncomputable def sixBasis (hq : q * qi = 1) : Module.Basis (Fin 6) R (Hecke R q qi 2) :=
  Module.Basis.mk (sixFamily_indep hq) (sixFamily_span q qi)

/-- **`rank H_3(q) = 6`** — the Iwahori–Hecke basis theorem `rank H_n(q) = n!`
at `n = 3`, over any nontrivial commutative ring in which `q` is a unit. -/
theorem finrank_hecke3 [Nontrivial R] (hq : q * qi = 1) :
    Module.finrank R (Hecke R q qi 2) = 6 := by
  rw [Module.finrank_eq_card_basis (sixBasis hq), Fintype.card_fin]

end Dim

end QOU.SchurWeyl
