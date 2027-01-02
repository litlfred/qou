import BraidKnotOctonion.MatrixWeightCommute
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RowsFormalEval
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.UnitDisc
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.SeriesFieldUnit
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.PolynomialWeyl

/-!
# Toledano Laredo's theorem on polynomials, over the fractions of power series

Let `K` be the field of fractions of `ℂ⟦h⟧` and `q = e^{4πih} ∈ K`.

**`polynomial_formal`**: on the polynomials in a matrix with row degrees `ν`, one invertible operator over `K` carries the formal monodromy of the Casimir connection to
Lusztig's operators `T_j` for `q`.

*Proof.* Both families have coefficients in the ring of convergent power series on a small disc. At each `h` in the disc with `q` not a root of unity an invertible
operator carries the values of the first family to those of the second (`polynomial_weyl`). So such an operator exists over the ring (`exists_intertwiner`). ∎

The variable `h` is half of the coupling of the connection `d − κ Σ_{a<b} …`, because the sum here runs over ordered pairs.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `polynomial_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

variable {m n : ℕ}

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
theorem polynomial_formal (ν : Fin (n + 1) → ℕ) {N : ℕ}
    (hN : ∀ {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (j : Fin m), (rowsC m hκ ν).E j ^ N = 0) :
    ∃ U : (Module.End KS (rows KS m ν))ˣ, (∀ μ, Commute ((rowsClassical KS m ν).P μ) (U : Module.End KS (rows KS m ν))) ∧ ∀ j : Fin m,
      (U : Module.End KS (rows KS m ν)) * rowsMonoK ν j = (rowsF sK_mul sK_unit ν).lusztigT N j * U := by
  obtain ⟨k, hk⟩ := ((rowWts m ν).biUnion fun μ => Finset.univ.image fun j => 2 * N + (μ j).toNat).exists_le
  have hk' : ∀ (j : Fin m), ∀ μ ∈ rowWts m ν, 2 * N + (μ j).toNat ≤ k := fun j μ hμ =>
    hk _ (Finset.mem_biUnion.2 ⟨μ, hμ, Finset.mem_image_of_mem _ (Finset.mem_univ j)⟩)
  obtain ⟨r, hr, hu⟩ := exists_unit_disc k
  haveI : Infinite (Conv r hr.le) := Infinite.of_injective _ (algebraMap ℂ (Conv r hr.le)).injective
  let B : Fin m → Module.End (Conv r hr.le) (rowSet m ν → Conv r hr.le) := fun j => coordE _ m ν (rowT (sS r hr.le) (siS r hr.le) N ν j)
  let P : {μ // μ ∈ rowWts m ν} → Module.End (Conv r hr.le) (rowSet m ν → Conv r hr.le) := fun μ => wtE _ m ν μ.1
  obtain ⟨X, hX, hXA⟩ := exists_intertwiner (fun z : {κ : ℂ // ‖κ‖ ≤ r ∧ GenericParameter.NotRootOfUnity (qC (2 * κ))} =>
    (ev hr.le z.2.1 : Conv r hr.le →+* ℂ)) (exists_generic_ne hr) (Sum.elim (rowsA r hr.le ν) P) (Sum.elim B P) fun ⟨κ, h1, h2⟩ => by
      obtain ⟨U, hUP, hU⟩ := polynomial_weyl h2 ν (hN h2)
      refine ⟨coordE ℂ m ν U, ?_, fun j => ?_⟩
      · exact (isUnit_det_unit ν U).ne_zero
      · rcases j with j | μ
        swap
        · change _ * mapEnd (ev hr.le h1 : Conv r hr.le →+* ℂ) (wtE _ m ν μ.1) = mapEnd (ev hr.le h1 : Conv r hr.le →+* ℂ) (wtE _ m ν μ.1) * _
          rw [mapEnd_wtE, wtE, ← map_mul, ← map_mul, (hUP μ.1).eq]
        have h3 := hU j
        rw [mul_div_cancel_left₀ _ (two_ne_zero' ℂ)] at h3
        change _ * mapEnd (ev hr.le h1 : Conv r hr.le →+* ℂ) (rowsA r hr.le ν j) = mapEnd (ev hr.le h1 : Conv r hr.le →+* ℂ) (B j) * _
        rw [ev_rowsA, ← map_mul, h3, map_mul, ← coordE_rowsMap, map_rowT _ hu (hk' j)]
        change _ = coordE ℂ m ν (rowT (ev hr.le h1 (sS r hr.le)) (ev hr.le h1 (siS r hr.le)) N ν j) * _
        rw [(ev_sS _ _).1, (ev_sS _ _).2, rowsC, lusztigT_rowsQuantum]
  have hK : Function.Injective (toK hr.le) := (IsFractionRing.injective ℂ⟦X⟧ KS).comp Subtype.val_injective
  obtain ⟨U, hU⟩ := exists_unit_of_det ν (isUnit_iff_ne_zero.2 fun h => hX (hK (h.trans (map_zero _).symm))) hXA
  refine ⟨U, fun μ => ?_, fun j => ?_⟩
  · by_cases hμ : μ ∈ rowWts m ν
    · have h1 : (U : Module.End KS (rows KS m ν)) * (coordE KS m ν).symm (mapEnd (toK hr.le) (wtE _ m ν μ)) =
          (coordE KS m ν).symm (mapEnd (toK hr.le) (wtE _ m ν μ)) * U := hU (Sum.inr ⟨μ, hμ⟩)
      rw [mapEnd_wtE, wtE, AlgEquiv.symm_apply_apply] at h1
      exact h1.symm
    · rw [show (rowsClassical KS m ν).P μ = 0 from (rowsClassical KS m ν).P_eq_zero hμ]; exact Commute.zero_left _
  have hA : rowsMonoK ν j = (coordE KS m ν).symm (mapEnd (toK hr.le) (rowsA r hr.le ν j)) := congrArg (coordE KS m ν).symm (ext_ent fun a b => by
    rw [ent_mapEnd, ent_mapEnd, expand, ent_ofEnt, rowsA, ent_ofEnt]; rfl)
  have hB : (rowsF sK_mul sK_unit ν).lusztigT N j = (coordE KS m ν).symm (mapEnd (toK hr.le) (B j)) := by
    rw [lusztigT_rowsF, ← coordE_rowsMap, map_rowT _ hu (hk' j)]
    exact ((coordE KS m ν).symm_apply_apply _).symm
  rw [hA, hB]
  exact hU (Sum.inl j)

end KZHolonomy
