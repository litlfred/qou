import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzIntertwine
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostBlock
import BraidKnotOctonion.ModuleResidues

/-!
# The KZ monodromy of an `𝔰𝔩₂`-module, and maps of modules

Let `e, f` be the operators of a weight module `ρ` of `𝔰𝔩₂` on `V = ℂ^D`.

* `moduleKZ ρ κ m`: the monodromy representation of the braid group on `V^{⊗(m+1)}` for the KZ equation with
  residues the Casimir tensor `½ h ⊗ h + e ⊗ f + f ⊗ e` at each pair of points;
* **`clusterKZ_pt`**: put an `𝔰𝔩₂`-map `J_a : V → M = (V₁ ⊕ V₀)^{⊗(k+1)}` at each point `a`. Then `⊗_a J_a` intertwines the
  monodromy on `V^{⊗(m+1)}` with the one on `M^{⊗(m+1)}`, and the generator `σ_j` exchanges `J_j` and `J_{j+1}`.

*Proof.* `⊗_a J_a` intertwines the residues (`pt_casT`, `sum_casR`), hence the monodromies (`kz_intertwine`). ∎

-- Ref: [kassel1995] Ch. XIX.
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).

Archimedean step: T3 `clusterKZ_pt`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid QuantumWeight
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.CasimirSites QOU.SchurWeyl.SymPowerModel

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {D m k : ℕ} {ρ : QWt (1 : ℂˣ) a1 (fun _ => 1) (Module.End ℂ (Tensor ℂ D 1))}

/-- **The KZ monodromy of the module `V` at each of `m+1` points.** -/
noncomputable def moduleKZ (ρ : QWt (1 : ℂˣ) a1 (fun _ => 1) (Module.End ℂ (Tensor ℂ D 1))) (κ : ℂ) (m : ℕ) : BraidGroup m →* (MatN D m)ˣ :=
  kzBraidRepOf (modRes_fourT ρ) κ (modRes_equivariant ρ)

/-- **`𝔰𝔩₂`-maps at the points intertwine the monodromies.** -/
theorem clusterKZ_pt (J : Fin (m + 1) → (Tensor ℂ D 1 →ₗ[ℂ] Tensor ℂ 3 (k + 1)))
    (hE : ∀ a, J a ∘ₗ ρ.E 0 = tot (k + 1) 0 1 ∘ₗ J a) (hF : ∀ a, J a ∘ₗ ρ.F 0 = tot (k + 1) 1 0 ∘ₗ J a) (κ : ℂ) (j : Fin m) :
    endOf ℂ 3 (len m k + 1) (clusterKZ 2 m k (⅟2 : ℂ) κ (σ j) : (MatN 3 (len m k))ˣ) ∘ₗ pt one (blockSites m k) J =
      pt one (blockSites m k) (fun a => J (adjSwap j a)) ∘ₗ endOf ℂ D (m + 1) (moduleKZ ρ κ m (σ j) : (MatN D m)ˣ) := by
  refine kz_intertwine (modRes_fourT ρ) (blockSum_fourT (pairRes_fourT (⅟2 : ℂ))) (modRes_equivariant ρ)
    (blockSum_equivariant (pairRes_equivariant (⅟2 : ℂ))) (fun a b hab => ?_) κ j ?_
  · rw [endOf_blockSum hab, modRes, AlgEquiv.apply_symm_apply, casR_eq _ _ _ hab, cartan]
    exact pt_casT (isSplit_one _) (isSplit_blockSites m k) J (disj_one hab) _ hE hF
  · rw [endOf_perm]
    exact (congrArg (· ∘ₗ _) (endOf_perm _)).trans (permE_pt_one _ (Equiv.symm_swap _ _) J)

end KZHolonomy.Cabling
