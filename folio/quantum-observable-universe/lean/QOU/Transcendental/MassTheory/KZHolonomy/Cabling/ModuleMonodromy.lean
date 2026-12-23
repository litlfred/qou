import BraidKnotOctonion.GhostCasimir
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMem
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostBlock

/-!
# The KZ monodromy of an `𝔰𝔩₂`-module, and maps of modules

Let `e, f` be the operators of a weight module `ρ` of `𝔰𝔩₂` on `V = ℂ^D`.

* `moduleKZ ρ κ m`: the monodromy representation of the braid group on `V^{⊗(m+1)}` for the KZ equation with
  residues the Casimir tensor `½ h ⊗ h + e ⊗ f + f ⊗ e` at each pair of points;
* `pt_genFund`: put an `𝔰𝔩₂`-map `J_a : V → M = (V₁ ⊕ V₀)^{⊗(k+1)}` at each point `a`. Then `⊗_a J_a` intertwines the KZ
  transport on `V^{⊗(m+1)}` with the one on `M^{⊗(m+1)}`;
* **`clusterKZ_pt`**: it intertwines the two monodromies, and the generator `σ_j` exchanges `J_j` and `J_{j+1}`.

*Proof.* `⊗_a J_a` intertwines the residues (`pt_casT`, `sum_casR`), hence the transports (`genFundOf_mem`). ∎

-- Ref: [kassel1995] Ch. XIX.
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).

Archimedean step: T3 `pt_genFund`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid QuantumWeight
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.CasimirSites QOU.SchurWeyl.SymPowerModel

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {D m k : ℕ}

/-! ### The monodromy of a module -/

section Module

variable (ρ : QWt (1 : ℂˣ) a1 (fun _ => 1) (Module.End ℂ (Tensor ℂ D 1)))

/-- The Casimir tensor at the points `x, y`. -/
noncomputable def modRes (m : ℕ) (x y : Fin (m + 1)) : MatN D m :=
  (endOf ℂ D (m + 1)).symm (casR (ρ.E 0) (ρ.F 0) (cartan ρ) (m + 1) x y)

theorem modRes_fourT : FourT (modRes ρ m) := by
  have h := casR_fourT (R := ℂ) (n := m + 1) (isSl2 ρ)
  exact ⟨fun x y => congrArg _ (h.symm x y),
    fun x y z w h1 h2 h3 h4 => (h.disj x y z w h1 h2 h3 h4).map (endOf ℂ D (m + 1)).symm,
    fun x y w h1 h2 h3 => by
      have := (h.tri x y w h1 h2 h3).map (endOf ℂ D (m + 1)).symm
      rwa [map_add] at this⟩

theorem modRes_equivariant : Equivariant (permRepN : Equiv.Perm (Fin (m + 1)) →* MatN D m) (modRes ρ m) where
  comm π x y := (endOf ℂ D (m + 1)).injective (by
    rw [map_mul, map_mul, modRes, modRes, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]
    exact (casR_equivariant _ _ _).comm π x y)

/-- **The KZ monodromy of the module `V` at each of `m+1` points.** -/
noncomputable def moduleKZ (κ : ℂ) (m : ℕ) : BraidGroup m →* (MatN D m)ˣ :=
  kzBraidRepOf (modRes_fourT ρ) κ (modRes_equivariant ρ)

end Module

/-! ### Intertwined residues -/

/-- The transports of intertwined residues are intertwined. -/
theorem genFundOf_intertwine {d d' n n' : ℕ} (L : Tensor ℂ d (n + 1) →ₗ[ℂ] Tensor ℂ d' (n' + 1))
    {Ω : Fin (m + 1) → Fin (m + 1) → MatN d n} {Ω' : Fin (m + 1) → Fin (m + 1) → MatN d' n'} (hΩ : FourT Ω)
    (hΩ' : FourT Ω') (h : ∀ a b, a ≠ b → L ∘ₗ endOf ℂ d (n + 1) (Ω a b) = endOf ℂ d' (n' + 1) (Ω' a b) ∘ₗ L) (κ : ℂ)
    (j : Fin m) : L ∘ₗ endOf ℂ d (n + 1) (genFundOf hΩ κ j 1) = endOf ℂ d' (n' + 1) (genFundOf hΩ' κ j 1) ∘ₗ L := by
  let S : Subalgebra ℂ (MatN d n × MatN d' n') :=
    { carrier := {x | L ∘ₗ endOf ℂ d (n + 1) x.1 = endOf ℂ d' (n' + 1) x.2 ∘ₗ L}
      mul_mem' := fun {x y} hx hy => by
        change L ∘ₗ endOf ℂ d (n + 1) (x.1 * y.1) = endOf ℂ d' (n' + 1) (x.2 * y.2) ∘ₗ L
        rw [map_mul, map_mul]
        change (L ∘ₗ endOf ℂ d (n + 1) x.1) ∘ₗ endOf ℂ d (n + 1) y.1 = endOf ℂ d' (n' + 1) x.2 ∘ₗ (endOf ℂ d' (n' + 1) y.2 ∘ₗ L)
        rw [hx, ← hy]; rfl
      add_mem' := fun {_ _} hx hy => by
        change L ∘ₗ endOf ℂ d (n + 1) (_ + _) = endOf ℂ d' (n' + 1) (_ + _) ∘ₗ L
        rw [map_add, map_add, LinearMap.comp_add, LinearMap.add_comp]; exact congrArg₂ _ hx hy
      algebraMap_mem' := fun c => by
        change L ∘ₗ endOf ℂ d (n + 1) (algebraMap ℂ _ c) = endOf ℂ d' (n' + 1) (algebraMap ℂ _ c) ∘ₗ L
        rw [AlgEquiv.commutes, AlgEquiv.commutes]
        exact LinearMap.ext fun x => map_smul L c x }
  exact genFundOf_mem (S := S) (Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule S)) hΩ hΩ' h κ j

/-! ### Modules at the points -/

theorem isSplit_one (n : ℕ) : IsSplit (one : Fin n → (Fin 1 ↪ Fin n)) :=
  ⟨fun _ _ h => Prod.ext h (Subsingleton.elim _ _), fun x => ⟨(x, 0), rfl⟩⟩

theorem isSplit_blockSites (m k : ℕ) : IsSplit (blockSites m k) := finProdFinEquiv.bijective

/-- The residue of two clusters is the Casimir tensor of the two modules `M`. -/
theorem endOf_blockSum {a b : Fin (m + 1)} (hab : a ≠ b) :
    endOf ℂ 3 (len m k + 1) (blockSum (pairRes 2 m k (⅟2 : ℂ)) a b) =
      pairHom (blockSites m k a) (blockSites m k b) ((isSplit_blockSites m k).disj hab)
        (casT ℂ (tot (k + 1) 0 1) (tot (k + 1) 1 0) (tot (k + 1) 0 1 * tot (k + 1) 1 0 - tot (k + 1) 1 0 * tot (k + 1) 0 1)) := by
  rw [totS_ef, ← totS_mv, ← totS_mv, ← sum_casR, blockSum, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hne : blockSites m k a i ≠ blockSites m k b j := (isSplit_blockSites m k).disj hab i j
  rw [← sRes_eq_casR hne, ← endOf_ghostRes, ← strands_pairRes]
  refine congrArg _ ?_
  change _ = pairRes 2 m k (⅟2 : ℂ) (finProdFinEquiv.symm (finProdFinEquiv (a, i))) (finProdFinEquiv.symm (finProdFinEquiv (b, j)))
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply]

variable {ρ : QWt (1 : ℂˣ) a1 (fun _ => 1) (Module.End ℂ (Tensor ℂ D 1))}

/-- **`𝔰𝔩₂`-maps at the points intertwine the KZ transports.** -/
theorem pt_genFund (J : Fin (m + 1) → (Tensor ℂ D 1 →ₗ[ℂ] Tensor ℂ 3 (k + 1)))
    (hE : ∀ a, J a ∘ₗ ρ.E 0 = tot (k + 1) 0 1 ∘ₗ J a) (hF : ∀ a, J a ∘ₗ ρ.F 0 = tot (k + 1) 1 0 ∘ₗ J a) (κ : ℂ) (j : Fin m) :
    pt one (blockSites m k) J ∘ₗ endOf ℂ D (m + 1) (genFundOf (modRes_fourT ρ) κ j 1) =
      endOf ℂ 3 (len m k + 1) (genFundOf (blockSum_fourT (pairRes_fourT (d := 2) (m := m) (k := k) (⅟2 : ℂ))) κ j 1) ∘ₗ
        pt one (blockSites m k) J := by
  refine genFundOf_intertwine _ _ _ (fun a b hab => ?_) κ j
  rw [endOf_blockSum hab, modRes, AlgEquiv.apply_symm_apply, casR_eq _ _ _ hab]
  rw [cartan]
  exact pt_casT (isSplit_one _) (isSplit_blockSites m k) J (disj_one hab) _ hE hF

/-- Permuting the points permutes the maps. -/
theorem permE_pt_one (σ : Equiv.Perm (Fin (m + 1))) (hσ : σ.symm = σ) (J : Fin (m + 1) → (Tensor ℂ D 1 →ₗ[ℂ] Tensor ℂ 3 (k + 1))) :
    permE ℂ 3 (outerPerm (k := k) σ) ∘ₗ pt one (blockSites m k) J =
      pt one (blockSites m k) (fun a => J (σ a)) ∘ₗ permE ℂ D σ := by
  refine (permE_pt σ (g := σ) (fun a s => rfl) (fun a s => ?_) J).trans (by rw [hσ]; rfl)
  change finProdFinEquiv (Equiv.prodCongr σ (Equiv.refl _) (finProdFinEquiv.symm (finProdFinEquiv (a, s)))) = _
  rw [Equiv.symm_apply_apply]; rfl

theorem clusterKZ_σ (c κ : ℂ) (j : Fin m) : ((clusterKZ D m k c κ (σ j) : (MatN (D + 1) (len m k))ˣ) : MatN (D + 1) (len m k)) =
    (permRepN (outerPerm (k := k) (adjSwap j)) : MatN (D + 1) (len m k)) *
      genFundOf (blockSum_fourT (pairRes_fourT (d := D) (m := m) (k := k) c)) κ j 1 :=
  kzBraidRepOf_σ (blockSum_fourT (pairRes_fourT (d := D) (m := m) (k := k) c)) κ (blockSum_equivariant (pairRes_equivariant c)) j

theorem moduleKZ_σ (κ : ℂ) (j : Fin m) : ((moduleKZ ρ κ m (σ j) : (MatN D m)ˣ) : MatN D m) =
    permRepN (adjSwap j) * genFundOf (modRes_fourT ρ) κ j 1 :=
  kzBraidRepOf_σ (modRes_fourT ρ) κ (modRes_equivariant ρ) j

theorem comp_square {A B : Type*} [AddCommGroup A] [Module ℂ A] [AddCommGroup B] [Module ℂ B] {L L' : A →ₗ[ℂ] B}
    {G P : Module.End ℂ A} {G' P' : Module.End ℂ B} (h : L ∘ₗ G = G' ∘ₗ L) (h' : P' ∘ₗ L = L' ∘ₗ P) :
    (P' * G') ∘ₗ L = L' ∘ₗ (P * G) := by
  change P' ∘ₗ (G' ∘ₗ L) = (L' ∘ₗ P) ∘ₗ G
  rw [← h, ← h']; rfl

/-- **`𝔰𝔩₂`-maps at the points intertwine the monodromies.** -/
theorem clusterKZ_pt (J : Fin (m + 1) → (Tensor ℂ D 1 →ₗ[ℂ] Tensor ℂ 3 (k + 1)))
    (hE : ∀ a, J a ∘ₗ ρ.E 0 = tot (k + 1) 0 1 ∘ₗ J a) (hF : ∀ a, J a ∘ₗ ρ.F 0 = tot (k + 1) 1 0 ∘ₗ J a) (κ : ℂ) (j : Fin m) :
    endOf ℂ 3 (len m k + 1) (clusterKZ 2 m k (⅟2 : ℂ) κ (σ j) : (MatN 3 (len m k))ˣ) ∘ₗ pt one (blockSites m k) J =
      pt one (blockSites m k) (fun a => J (adjSwap j a)) ∘ₗ endOf ℂ D (m + 1) (moduleKZ ρ κ m (σ j) : (MatN D m)ˣ) := by
  rw [clusterKZ_σ, moduleKZ_σ, map_mul, map_mul, endOf_perm, endOf_perm]
  exact comp_square (pt_genFund J hE hF κ j) (permE_pt_one _ (Equiv.symm_swap _ _) J)

end KZHolonomy.Cabling
