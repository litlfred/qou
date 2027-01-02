import HeckeTemperleyLieb.HeckeSymmetricAlgebra
import BraidKnotOctonion.MolienSymmetrisingTrace
import HeckeTemperleyLieb.SchurElementQFactorialProduct

/-!
# QOU.SchurWeyl.HeckeSchurElements — `τ = Σ_λ χ_λ / c_λ`

The symmetrising trace `τ = symTrace` of `H_{m+1}(q)` (the `T_1`-coefficient, defined over any
commutative ring in `HeckeSymmetricAlgebra`) decomposes over the irreducible seminormal
characters `χ_λ` with weights `1 / c_λ`, where the **Schur element** is

```
c_λ(Q) = Q^{−n(λ)} · ∏_{x ∈ λ} (1 − Q^{h(x)}) / (1 − Q),      Q = q²,
```

i.e. `c_λ = 1 / M_λ` for the Molien weight `M_λ`.

## Main results

* `schurElt_eq` — the closed form of `c_λ` (generic field, no hypotheses).
* `schurElt_ne_zero` — `c_λ ≠ 0` when `Q ≠ 0` is not a root of unity.
* `molien_eq_symTrace` — the Molien-weighted seminormal trace **is** `τ` (any field, generic `q`).
* `symTrace_eq_sum_schur` — `τ(x) = Σ_{|λ| = m+1} χ_λ(x) / c_λ`.

## Proof

`MolienSymmetrisingTrace` shows the Molien-weighted seminormal trace is a Markov trace with
`z = 0`; `HeckeSymmetricAlgebra.MarkovTraceFamily.tr_eq_symTrace` shows every such trace is `τ`.
The rest is `c_λ⁻¹ = M_λ`.

## Scope

The algebraic identities for `schurElt` hold over any commutative ring `F` (with unit hypotheses);
the trace decomposition holds over any commutative domain `K` with `q * qi = 1` and
`GenericUnits q`. `τ` itself, and its product formula, cyclicity and nondegeneracy, are over any
commutative ring (`HeckeSymmetricAlgebra`).

## Base ring (§7c)

Generic `[CommRing F]` (and `[CommRing K] [IsDomain K]` for the trace section) throughout.
No ordering, no `ℝ`.

LaTeX label: `thm:hecke-schur-elements`

-- Ref: [geckpfeiffer2000] https://global.oup.com/academic/product/9780198502500 (Thm. 7.2.6 and §10.5: Schur elements of the generic Iwahori–Hecke algebra of type A)
-/

namespace QOU.SchurWeyl

open YoungDiagram Finset QOU.QBeta.WenzlWeight

section Generic

variable {F : Type*} [CommRing F]

/-- The **Schur element** `c_λ(Q) = Ring.inverse (M_λ(Q))`. -/
noncomputable def schurElt (Q : F) (μ : YoungDiagram) : F := Ring.inverse (molienWeight Q μ)

/-- **Closed form**: `c_λ = (∏_x (1 − Q^{h(x)}) · (1 − Q)⁻¹) · (Q^{n(λ)})⁻¹`. -/
theorem schurElt_eq (Q : F) (μ : YoungDiagram) (hh : ∀ x ∈ μ.cells, IsUnit (1 - Q ^ hook μ x)) :
    schurElt Q μ
      = (∏ x ∈ μ.cells, (1 - Q ^ hook μ x) * Ring.inverse (1 - Q)) * Ring.inverse (Q ^ nPart μ) := by
  rw [schurElt, molienWeight, Ring.mul_inverse_rev, QOU.QInteger.inverse_prod]
  congr 1
  refine Finset.prod_congr rfl fun x hx => ?_
  rw [Ring.mul_inverse_rev]
  obtain ⟨u, hu⟩ := hh x hx
  rw [← hu, Ring.inverse_unit, Ring.inverse_unit, inv_inv]

/-- Every cell has hook length at least `1`. -/
theorem one_le_hook {μ : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ μ.cells) : 1 ≤ hook μ x := by
  have h1 : x.2 < μ.rowLen x.1 := μ.mem_iff_lt_rowLen.mp hx
  have h2 : x.1 < μ.colLen x.2 := μ.mem_iff_lt_colLen.mp hx
  unfold hook
  omega

theorem molienWeight_isUnit (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (μ : YoungDiagram) :
    IsUnit (molienWeight Q μ) := by
  unfold molienWeight
  refine (hQ0.pow _).mul (IsUnit.prod_iff.mpr fun x hx => ?_)
  exact (show IsUnit (1 - Q) from by simpa using hgen 1 one_pos).mul
    (hgen _ (one_le_hook hx)).ringInverse

theorem molienWeight_ne_zero [Nontrivial F] (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (μ : YoungDiagram) :
    molienWeight Q μ ≠ 0 :=
  (molienWeight_isUnit Q hQ0 hgen μ).ne_zero

/-- `c_λ` is a unit when `Q` is a unit and `1 - Q^n` is a unit for every `n > 0`. -/
theorem schurElt_isUnit (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (μ : YoungDiagram) :
    IsUnit (schurElt Q μ) :=
  (molienWeight_isUnit Q hQ0 hgen μ).ringInverse

/-- `c_λ ≠ 0` when `Q` is a unit and `1 - Q^n` is a unit for every `n > 0`. -/
theorem schurElt_ne_zero [Nontrivial F] (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (μ : YoungDiagram) :
    schurElt Q μ ≠ 0 :=
  (schurElt_isUnit Q hQ0 hgen μ).ne_zero

/-- When `1 - Q` and each `1 - Q^{h(x)}` are units, the Schur element is the division-free
`Q^{-n(μ)} ∏_x [h(x)]_Q`, which makes sense over every commutative ring. -/
theorem schurElt_eq_schurLaurent (Q : Fˣ) (hQ : IsUnit (1 - (Q : F)))
    (μ : YoungDiagram) (hh : ∀ x ∈ μ.cells, IsUnit (1 - (Q : F) ^ hook μ x)) :
    schurElt (Q : F) μ = QOU.Hecke.SchurElementQFactorialProduct.schurLaurent Q μ := by
  rw [schurElt_eq (Q : F) μ hh, QOU.Hecke.SchurElementQFactorialProduct.schurLaurent,
    QOU.Hecke.SchurElementQFactorialProduct.schurHookProd, mul_comm]
  have hQinv : Ring.inverse ((Q : F) ^ nPart μ) = (((Q⁻¹ : Fˣ) ^ nPart μ : Fˣ) : F) := by
    rw [← Units.val_pow_eq_pow_val, Ring.inverse_unit, inv_pow]
  rw [hQinv]
  refine congrArg _ (Finset.prod_congr rfl fun x _ => ?_)
  change (1 - (Q : F) ^ hook μ x) * Ring.inverse (1 - (Q : F)) = ∑ i ∈ range (hook μ x), (Q : F) ^ i
  have hg : (∑ i ∈ range (hook μ x), (Q : F) ^ i) * (1 - (Q : F)) = 1 - (Q : F) ^ hook μ x :=
    geom_sum_mul_neg _ _
  have hu := Ring.mul_inverse_cancel (1 - (Q : F)) hQ
  linear_combination (-Ring.inverse (1 - (Q : F))) * hg
    + (∑ i ∈ range (hook μ x), (Q : F) ^ i) * hu

end Generic

namespace SeminormalRep

variable {K : Type*} [CommRing K] [IsDomain K]


/-- **The Molien trace is the symmetrising trace** `τ`. -/
theorem molien_eq_symTrace (q qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)
    (m : ℕ) :
    WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (molienWeight (q ^ 2)) m
      = HeckeCoset.symTrace q qi m := by
  rw [← molienMarkovTrace_tr q qi hqi hq2]
  exact HeckeCoset.MarkovTraceFamily.tr_eq_symTrace q qi _ m

/-- **Schur-element decomposition**: `τ(x) = Σ_{|λ| = m+1} χ_λ(x) · (c_λ(q²))⁻¹`. -/
theorem symTrace_eq_sum_schur (q qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)
    (m : ℕ) (x : Hecke K q qi m) :
    HeckeCoset.symTrace q qi m x
      = ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
          (seminormalRepOf q qi hqi hq2 m ν.2 x).trace * Ring.inverse (schurElt (q ^ 2) ν.1) := by
  rw [← molien_eq_symTrace q qi hqi hq2 m, WenzlRingTransfer.SeminormalRep.wtraceWOf_apply]
  refine Finset.sum_congr rfl fun ν _ => ?_
  have hu := molienWeight_isUnit (q ^ 2) ((IsUnit.of_mul_eq_one qi hqi).pow 2)
    (gen_of_genericUnits hq2) ν.1
  obtain ⟨u, hu'⟩ := hu
  rw [schurElt, ← hu', Ring.inverse_unit, Ring.inverse_unit, inv_inv, mul_comm]

end SeminormalRep
end QOU.SchurWeyl
