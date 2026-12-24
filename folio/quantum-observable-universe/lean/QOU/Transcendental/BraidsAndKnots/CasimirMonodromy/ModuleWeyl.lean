import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RowsMatch

/-!
# Toledano Laredo's theorem for every finite-dimensional `𝔰𝔩_{m+1}`-module

**`casimir_weyl`**: let `q = e^{2πiκ}` be not a root of unity. Let `V` be a finite-dimensional module of `𝔰𝔩_{m+1}`, and `W` a finite-dimensional module of
`U_q(𝔰𝔩_{m+1})` with the same weight multiplicities. One linear isomorphism `V ≅ W` carries the monodromy of the Casimir connection with coupling `κ/2` on `V`
to Lusztig's operators `T_j` on `W`.

*Proof.* Both families commute with the maps of modules (`casimirRep_intertwine`, `lusztigT_intertwine`). On polynomials in a matrix with fixed row degrees the statement is
`polynomial_weyl`. The general case follows from complete reducibility and cancellation of summands (`conj_all`). ∎

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `casimir_weyl`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.KZ.AssociatorLaws KZHolonomy.Cabling QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly QOU.SchurWeyl

theorem casimir_weyl {m : ℕ} {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) {V W : Type} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}
    (hx : GLRelations x) (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ V)) (hE : ∀ j, ρ.E j = x j.castSucc j.succ)
    (hF : ∀ j, ρ.F j = x j.succ j.castSucc) (σ' : QWt (qU κ) (cartanA m) (fun _ => 1) (Module.End ℂ W))
    (hwt : ∀ μ, Module.finrank ℂ (LinearMap.range (ρ.P μ)) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) {N : ℕ}
    (hN : ∀ j, σ'.E j ^ N = 0) : ∃ U : V ≃ₗ[ℂ] W, ∀ (j : Fin m) (v : V),
      U ((casimirRep hx (κ / 2) (σ j) : Module.End ℂ V) v) = σ'.lusztigT N j (U v) := by
  have h4 : (lusztigSystem (qU κ) (cartanA m) fun _ => 1).T σ' (σ'.lusztigT N) := ⟨N, fun N' hN' j => (lusztigT_stable σ' (hN j) hN').symm⟩
  refine conj_all (q := qU κ) (Or.inr hκ) (fun f hf j v => casimir_natural _ _ hf.E hf.F _ j v) _ (rows_match hκ) hwt (fun ν f hf j v => ?_) h4
  exact casimir_natural hx (rE_relations ν) (fun i v => by rw [← hE]; exact hf.E i v) (fun i v => by rw [← hF]; exact hf.F i v) _ j v

end KZHolonomy
