import MathlibExt.GroupAlgebraCharacterInversion
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Representations of a group whose algebra is a product of matrix algebras

Let `ρ_i` be representations of `G` on `k^{d_i}` such that `k[G] → ∏_i End(k^{d_i})` is bijective.

Over every commutative ring `k`:
* `hom_eq_zero`: there is no nonzero equivariant map between different `ρ_i`;
* `hom_eq_smul`: an equivariant endomorphism of `ρ_i` is a scalar;
* `exists_decomposition`: every representation is `∏_i N_i^{d_i}`, with the block `i` acting by `ρ_i`.

Over a field:
* `irred_rho`: each `ρ_i` is irreducible;
* `irred_classification`: every irreducible representation is isomorphic to exactly one `ρ_i`;
* `finrank_eq`: the dimension of a finite-dimensional representation is `Σ_i d_i · dim N_i`.
-/

namespace MathlibExt.CharacterInversion

open MonoidAlgebra

set_option linter.unusedSectionVars false

variable {k : Type*} [CommRing k] {G : Type*} [Group G]
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {d : ι → ℕ} (ρ : ∀ i, G →* Blk k (d i))

section Blocks

variable {M M' : Type*} [AddCommGroup M] [Module k M] [AddCommGroup M'] [Module k M']

/-- An equivariant map. -/
def Equivariant (σ : G →* Module.End k M) (τ : G →* Module.End k M') (T : M →ₗ[k] M') : Prop :=
  ∀ g m, T (σ g m) = τ g (T m)

/-- An equivariant map from the block `i` commutes with the whole product. -/
theorem Equivariant.blocks {i j : ι} {T : (Fin (d i) → k) →ₗ[k] (Fin (d j) → k)} (h : Equivariant (ρ i) (ρ j) T)
    (hs : Function.Surjective (toBlocks ρ)) (y : ∀ i, Blk k (d i)) (v : Fin (d i) → k) : T (y i v) = y j (T v) := by
  obtain ⟨x, rfl⟩ := hs y
  induction x using MonoidAlgebra.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, Pi.add_apply, LinearMap.add_apply, hx, hy]
  | single g c => rw [toBlocks_single, toBlocks_single, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, h]

/-- **Different blocks have no maps between them.** -/
theorem hom_eq_zero (hs : Function.Surjective (toBlocks ρ)) {i j : ι} (hij : i ≠ j)
    {T : (Fin (d i) → k) →ₗ[k] (Fin (d j) → k)} (h : Equivariant (ρ i) (ρ j) T) : T = 0 := by
  refine LinearMap.ext fun v => ?_
  have := h.blocks ρ hs (Pi.single i 1) v
  rwa [Pi.single_eq_same, Pi.single_eq_of_ne (Ne.symm hij), Module.End.one_apply] at this

theorem unitE_apply (i : ι) (a b : Fin (d i)) (v : Fin (d i) → k) :
    unitE (k := k) i a b i v = v b • (Pi.single a 1 : Fin (d i) → k) := by
  simp [unitE, LinearMap.toSpanSingleton_apply]

/-- **An equivariant endomorphism of a block is a scalar.** -/
theorem hom_eq_smul (hs : Function.Surjective (toBlocks ρ)) {i : ι} (hd : 0 < d i)
    {T : Blk k (d i)} (h : Equivariant (ρ i) (ρ i) T) : ∃ c : k, T = c • 1 := by
  let z : Fin (d i) := ⟨0, hd⟩
  refine ⟨T (Pi.single z 1) z, LinearMap.pi_ext' fun a => LinearMap.ext_ring ?_⟩
  have := h.blocks ρ hs (unitE i a z) (Pi.single z 1)
  rw [unitE_apply, unitE_apply, Pi.single_eq_same, one_smul] at this
  simpa using this

/-- The action of the product on a representation. -/
noncomputable def blockAct (hb : Function.Bijective (toBlocks ρ)) (σ : G →* Module.End k M) :
    (∀ i, Blk k (d i)) →ₐ[k] Module.End k M :=
  (MonoidAlgebra.lift k G _ σ).comp (AlgEquiv.ofBijective (toBlocks ρ) hb).symm.toAlgHom

theorem blockAct_rho (hb : Function.Bijective (toBlocks ρ)) (σ : G →* Module.End k M) (g : G) :
    blockAct ρ hb σ (fun i => ρ i g) = σ g := by
  have h1 : (fun i => ρ i g) = AlgEquiv.ofBijective (toBlocks ρ) hb (single g 1) := by
    funext i
    change _ = toBlocks ρ (single g 1) i
    rw [toBlocks_single, one_smul]
  rw [h1]
  change (MonoidAlgebra.lift k G _ σ) ((AlgEquiv.ofBijective (toBlocks ρ) hb).symm _) = _
  rw [AlgEquiv.symm_apply_apply, MonoidAlgebra.lift_single, one_smul]

/-- **Every representation is `∏_i N_i^{d_i}`**, with the block `i` acting by the matrices of `ρ_i`. -/
theorem exists_decomposition (hb : Function.Bijective (toBlocks ρ)) (hd : ∀ i, 0 < d i) (σ : G →* Module.End k M) :
    ∃ (N : ι → Submodule k M) (e : M ≃ₗ[k] ∀ i, Fin (d i) → N i), ∀ g m i a,
      e (σ g m) i a = ∑ b, (ρ i g (Pi.single b 1) a) • e m i b := by
  obtain ⟨N, e, he⟩ := exists_splitting (blockAct ρ hb σ) hd
  exact ⟨N, e, fun g m i a => by rw [← blockAct_rho ρ hb σ g, he]⟩

end Blocks

/-! ### Over a field -/

section OverField

variable {M : Type*} [AddCommGroup M] [Module k M]

/-- A representation is irreducible if it is not zero and has no invariant submodule but `0` and itself. -/
def Irred (σ : G →* Module.End k M) : Prop :=
  Nontrivial M ∧ ∀ W : Submodule k M, (∀ g, ∀ w ∈ W, σ g w ∈ W) → W = ⊥ ∨ W = ⊤

/-- **Each block is irreducible.** -/
theorem irred_rho (hk : IsField k) (hs : Function.Surjective (toBlocks ρ)) (i : ι) (hd : 0 < d i) : Irred (ρ i) := by
  haveI := hk.nontrivial
  haveI : Nonempty (Fin (d i)) := ⟨⟨0, hd⟩⟩
  refine ⟨inferInstance, fun W hW => or_iff_not_imp_left.2 fun hne => ?_⟩
  have hall : ∀ y : ∀ i, Blk k (d i), ∀ w ∈ W, y i w ∈ W := by
    intro y w hw
    obtain ⟨x, rfl⟩ := hs y
    induction x using MonoidAlgebra.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, Pi.add_apply, LinearMap.add_apply]; exact W.add_mem hx hy
    | single g c => rw [toBlocks_single, LinearMap.smul_apply]; exact W.smul_mem _ (hW g w hw)
  obtain ⟨w, hw, hw0⟩ := (Submodule.ne_bot_iff _).1 hne
  obtain ⟨a, ha⟩ := Function.ne_iff.1 hw0
  obtain ⟨u, hu⟩ := hk.mul_inv_cancel ha
  have hb : ∀ b, (Pi.single b 1 : Fin (d i) → k) ∈ W := fun b => by
    have := W.smul_mem u (hall (unitE i b a) w hw)
    rw [unitE_apply, smul_smul, mul_comm, hu, one_smul] at this
    exact this
  refine eq_top_iff.2 fun v _ => ?_
  have hv : v = ∑ c, v c • (Pi.single c 1 : Fin (d i) → k) := by
    funext e; simp [Finset.sum_apply, Pi.single_apply]
  rw [hv]
  exact W.sum_mem fun c _ => W.smul_mem _ (hb c)

/-- **Every irreducible representation is isomorphic to exactly one block.** -/
theorem irred_classification (hk : IsField k) (hb : Function.Bijective (toBlocks ρ)) (hd : ∀ i, 0 < d i)
    (σ : G →* Module.End k M) (hσ : Irred σ) :
    ∃! i, ∃ T : (Fin (d i) → k) ≃ₗ[k] M, Equivariant (ρ i) σ T.toLinearMap := by
  obtain ⟨N, e, he⟩ := exists_decomposition ρ hb hd σ
  haveI := hσ.1
  have h1 : ∃ i, ∃ n : N i, n ≠ 0 := by
    by_contra hc
    push_neg at hc
    obtain ⟨m, hm⟩ := exists_ne (0 : M)
    exact hm (e.injective (funext fun i => funext fun a => by rw [hc i (e m i a), map_zero]; rfl))
  obtain ⟨i, n, hn⟩ := h1
  let T : (Fin (d i) → k) →ₗ[k] M := e.symm.toLinearMap ∘ₗ LinearMap.single k (fun i => Fin (d i) → N i) i ∘ₗ
    LinearMap.pi fun a => LinearMap.toSpanSingleton k (N i) n ∘ₗ LinearMap.proj a
  have hTe : ∀ v, e (T v) = Pi.single i fun a => v a • n := fun v => e.apply_symm_apply _
  have hT : Equivariant (ρ i) σ T := by
    intro g v
    apply e.injective
    funext j a
    rw [he, hTe, hTe]
    by_cases hj : j = i
    · subst hj
      simp only [Pi.single_eq_same, smul_smul, ← Finset.sum_smul]
      congr 1
      have hv : v = ∑ c, v c • (Pi.single c 1 : Fin (d j) → k) := by
        funext e; simp [Finset.sum_apply, Pi.single_apply]
      conv_lhs => rw [hv, map_sum, Finset.sum_apply]
      exact Finset.sum_congr rfl fun c _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]
    · simp [Pi.single_eq_of_ne hj]
  have hT0 : T ≠ 0 := by
    intro h0
    have := congrFun (congrFun (hTe (Pi.single ⟨0, hd i⟩ 1)) i) ⟨0, hd i⟩
    rw [h0, LinearMap.zero_apply, map_zero, Pi.single_eq_same, Pi.single_eq_same, one_smul] at this
    exact hn this.symm
  have hker : LinearMap.ker T = ⊥ := by
    refine ((irred_rho ρ hk hb.2 i (hd i)).2 _ fun g w hw => ?_).resolve_right fun h => hT0 (LinearMap.ker_eq_top.1 h)
    rw [LinearMap.mem_ker] at hw ⊢
    rw [hT, hw, map_zero]
  have hran : LinearMap.range T = ⊤ := by
    refine (hσ.2 _ ?_).resolve_left fun h => hT0 (LinearMap.range_eq_bot.1 h)
    rintro g _ ⟨v, rfl⟩
    exact ⟨ρ i g v, hT g v⟩
  refine ⟨i, ⟨LinearEquiv.ofBijective T ⟨LinearMap.ker_eq_bot.1 hker, LinearMap.range_eq_top.1 hran⟩, hT⟩, ?_⟩
  rintro j ⟨S, hS⟩
  by_contra hij
  let U := LinearEquiv.ofBijective T ⟨LinearMap.ker_eq_bot.1 hker, LinearMap.range_eq_top.1 hran⟩
  have hU : Equivariant (ρ j) (ρ i) (U.symm.toLinearMap ∘ₗ S.toLinearMap) := by
    intro g v
    apply U.injective
    change U (U.symm (S (ρ j g v))) = T (ρ i g (U.symm (S v)))
    rw [U.apply_symm_apply, hT]
    have h2 : T (U.symm (S v)) = S v := U.apply_symm_apply _
    rw [h2]; exact hS g v
  have h0 := hom_eq_zero ρ hb.2 hij hU
  haveI := hk.nontrivial
  have h1 := LinearMap.congr_fun h0 (Pi.single ⟨0, hd j⟩ 1)
  have h2 : (Pi.single ⟨0, hd j⟩ 1 : Fin (d j) → k) = 0 :=
    (S.trans U.symm).injective (h1.trans (map_zero (S.trans U.symm)).symm)
  have h3 := congrFun h2 ⟨0, hd j⟩
  rw [Pi.single_eq_same] at h3
  exact one_ne_zero h3

/-- **The dimension of a representation is a sum of the numbers `d_i`.** -/
theorem finrank_eq (hk : IsField k) [Module.Finite k M] {N : ι → Submodule k M} (e : M ≃ₗ[k] ∀ i, Fin (d i) → N i) :
    Module.finrank k M = ∑ i, d i * Module.finrank k (N i) := by
  letI := hk.toField
  haveI : ∀ i, Module.Free k (N i) := fun i => Module.Free.of_divisionRing k (N i)
  haveI : ∀ i, Module.Finite k (N i) := fun i => inferInstance
  rw [e.finrank_eq, Module.finrank_pi_fintype]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Module.finrank_pi_fintype, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]

end OverField

end MathlibExt.CharacterInversion
