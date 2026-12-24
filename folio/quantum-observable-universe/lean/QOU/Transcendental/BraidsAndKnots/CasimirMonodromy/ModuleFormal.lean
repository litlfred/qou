import MathlibExt.IdempotentRank
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalNaturalMor
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RowsMatchFormal

/-!
# Toledano Laredo's theorem for every module, over the fractions of power series

Let `K` be the field of fractions of `ℂ⟦h⟧` and `q = e^{4πih} ∈ K`.

**`module_formal`**: let `𝔰𝔩_{m+1}` act on `ℂ^ι`, and `U_q(𝔰𝔩_{m+1})` on a finite-dimensional space `W` over `K`, with the same weight multiplicities. One linear isomorphism
`K^ι ≅ W` carries the formal monodromy of the Casimir connection to Lusztig's operators `T_j`.

*Proof.* Every coefficient of the formal monodromy commutes with the maps of modules (`casimirCoeff_natural`), so the formal monodromy commutes with the maps of
modules over `K` (`formal_intertwine`). On polynomials the statement is `polynomial_formal`. The general case follows by `conj_all`. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `module_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

variable {m : ℕ}

theorem module_formal {ι : Type} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)} (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    {W : Type} [AddCommGroup W] [Module KS W] [FiniteDimensional KS W] (σ' : QWt qK (cartanA m) (fun _ => 1) (Module.End KS W))
    (hwt : ∀ μ, Module.finrank ℂ (LinearMap.range (ρ.P μ)) = Module.finrank KS (LinearMap.range (σ'.P μ))) {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ U : (ι → KS) ≃ₗ[KS] W, (∀ μ v, U (mapEnd cK (ρ.P μ) v) = σ'.P μ (U v)) ∧ ∀ (j : Fin m) (v : ι → KS),
      U (mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (casimirCoeff hx j)) v) = σ'.lusztigT N j (U v) := by
  have h4 : (lusztigSystem qK (cartanA m) fun _ => 1).withP.T σ' (Sum.elim (σ'.lusztigT N) σ'.P) :=
    ⟨⟨N, fun N' hN' j => (lusztigT_stable σ' (hN j) hN').symm⟩, fun μ => rfl⟩
  obtain ⟨e1, e2, e3⟩ := cast_fields (map_one (Units.map cK.toMonoidHom)) (ρ.map cK (mapEnd cK) (mapEnd_smul cK))
  haveI : Module.Finite KS (ι → KS) := Module.Finite.of_basis (Pi.basisFun KS ι)
  have hinj : Function.Injective cK := cK.injective
  have hid : ∀ T : Module.End ℂ (ι → ℂ), mapEnd (RingHom.id ℂ) T = T := fun T => ext_ent fun a b => ent_mapEnd _ _ _ _
  suffices h : Conj (Sum.elim (fun j => mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (casimirCoeff hx j))) fun μ => mapEnd cK (ρ.P μ)) (Sum.elim (σ'.lusztigT N) σ'.P) from
    h.imp fun U hU => ⟨fun μ => hU (Sum.inr μ), fun j => hU (Sum.inl j)⟩
  refine conj_all (q := qK) (ρ := oneMap cK (mapEnd cK) (mapEnd_smul cK) ρ) (Or.inr fun n hn e => (sK_unit n hn).ne_zero (sub_eq_zero.2 e)) (M := fun ν => Sum.elim (rowsMonoK ν) (rowsClassical KS m ν).P)
    (fun f hf j v => by
      rcases j with j | μ
      · exact formal_natural_mor _ _ f hf j v
      · exact hf.P μ v) _ rows_match_formal (fun μ => ?_) (fun ν f hf j v => ?_) h4
  · rw [← hwt μ, oneMap, e3]
    have hP : ρ.P μ * ρ.P μ = ρ.P μ := by rw [ρ.P_mul, if_pos rfl]
    exact (finrank_range_eq hinj (RingHom.id ℂ) hP).trans (by rw [hid])
  · rcases j with j | μ
    swap
    · have := hf.P μ v
      rw [oneMap, e3] at this
      exact this
    refine formal_natural_rows hx ν f (fun i v => ?_) (fun i v => ?_) j v
    · have := hf.E i v
      rw [oneMap, e1] at this
      rw [← hE]; exact this
    · have := hf.F i v
      rw [oneMap, e2] at this
      rw [← hF]; exact this

end KZHolonomy
