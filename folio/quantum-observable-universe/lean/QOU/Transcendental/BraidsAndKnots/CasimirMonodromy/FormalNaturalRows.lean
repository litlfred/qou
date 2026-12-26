import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RowsFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffNatural
import BraidKnotOctonion.GlBaseChange
import MathlibExt.Intertwiner

/-!
# Maps from a module to polynomials commute with the formal monodromy

`formal_natural_rows`: let `𝔰𝔩_{m+1}` act on `ℂ^ι`, and let a linear map over the field `K` of fractions of `ℂ⟦h⟧` carry `K^ι` to the polynomials in a matrix with row degrees
`ν`. If it commutes with the operators `E_i`, `F_i`, then it commutes with the formal monodromy.

*Proof.* Every coefficient of the formal monodromy commutes with the maps of modules over `ℂ` (`casimirCoeff_natural`). Use `formal_intertwine`. ∎

Archimedean step: T3 `formal_natural_rows`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

variable {m : ℕ}

variable {n : ℕ} {ι : Type*} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)}

/-- Maps from a module to polynomials commute with the formal monodromy. -/
theorem formal_natural_rows (hx : GLRelations x)
    (ν : Fin (n + 1) → ℕ) (f : (ι → KS) →ₗ[KS] rows KS m ν) (hE : ∀ (i : Fin m) v, f (mapEnd cK (x i.castSucc i.succ) v) = rE KS m ν i.castSucc i.succ (f v))
    (hF : ∀ (i : Fin m) v, f (mapEnd cK (x i.succ i.castSucc) v) = rE KS m ν i.succ i.castSucc (f v)) (j : Fin m) (v : ι → KS) :
    f (mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (casimirCoeff hx j)) v) = rowsMonoK ν j (f v) := by
  -- over `ℂ`, in the basis of monomials
  have hC : ∀ (G : (ι → ℂ) →ₗ[ℂ] (rowSet m ν → ℂ)), (∀ i, G ∘ₗ simples x i = simples (fun a b => coordE ℂ m ν (rE ℂ m ν a b)) i ∘ₗ G) → ∀ (j : Fin m) (k : ℕ),
      G ∘ₗ casimirCoeff hx j k = rowsCoeff ν j k ∘ₗ G := fun G hG j k => by
    have hc := fun a b => (LinearMap.comp_eq_iff_coord (rowsCoord ℂ m ν) (coordE_apply ν (rE ℂ m ν a b)) G (x a b)).1
    have h1 := casimirCoeff_natural hx (rE_relations ν) (L := (rowsCoord ℂ m ν).symm.toLinearMap ∘ₗ G) (offdiag_of_simple hx (rE_relations ν)
      (fun i w => hc _ _ (hG (Sum.inl i)) w) fun i w => hc _ _ (hG (Sum.inr i)) w) j k
    exact (LinearMap.comp_eq_iff_coord (rowsCoord ℂ m ν) (coordE_apply ν _) G _).2 fun w => LinearMap.congr_fun h1 w
  let g : (ι → KS) →ₗ[KS] (rowSet m ν → KS) := (rowsCoord KS m ν).toLinearMap ∘ₗ f
  have hf : ∀ w, (rowsCoord KS m ν).symm (g w) = f w := fun w => (rowsCoord KS m ν).symm_apply_apply _
  have hc : ∀ a b, (∀ v, f (mapEnd cK (x a b) v) = rE KS m ν a b (f v)) → g ∘ₗ mapEnd cK (x a b) = mapEnd cK (coordE ℂ m ν (rE ℂ m ν a b)) ∘ₗ g :=
    fun a b h => by
      rw [← coordE_rE cK]
      exact (LinearMap.comp_eq_iff_coord (rowsCoord KS m ν) (coordE_apply ν (rE KS m ν a b)) g _).2 fun w => by rw [hf, hf, h]
  have h := formal_intertwine (K := KS) (x := simples x) (y := simples fun a b => coordE ℂ m ν (rE ℂ m ν a b)) (fun G hG k => hC G hG j k) (g := g)
    (Sum.rec (fun i => hc _ _ (hE i)) fun i => hc _ _ (hF i))
  have hK : ∀ v, mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (rowsCoeff ν j)) (rowsCoord KS m ν v) = rowsCoord KS m ν (rowsMonoK ν j v) := fun v => by
    rw [← coordE_apply, rowsMonoK, AlgEquiv.apply_symm_apply]
  have h2 := (LinearMap.comp_eq_iff_coord (rowsCoord KS m ν) hK g _).1 h v
  rwa [hf, hf] at h2

end KZHolonomy
