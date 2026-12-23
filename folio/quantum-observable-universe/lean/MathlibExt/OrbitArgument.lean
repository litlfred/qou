import Mathlib.RingTheory.Flat.Basic
import MathlibExt.GroupHomologyPermutation
import MathlibExt.InvariantComplex
import MathlibExt.ListComplex

/-!
# The orbit argument for a group acting on an acyclic complex

Let `G` act on an invariant clique complex `F` (`InvariantComplex`) whose complex of simplices is
acyclic, and suppose its simplices up to the action of `G` are those of a second clique complex
on `W`, by a map `e : W → V`: every simplex is a translate of exactly one *standard simplex*
`τ.map e` (`OrbitArgument.StdSimplices`).  Let `B` be a subgroup fixing every `e w`.

* `OrbitArgument.homologyMap_bijective`: if the complex on `W` is acyclic in lengths `≥ 2`, and
  `H_t(B; k) → H_t(G_σ; k)` is bijective for every standard simplex `σ` of positive length and
  every `t ≤ n`, then `H_t(B; k) → H_t(G; k)` is bijective for `t ≤ n`.  The coefficients `k` are
  any commutative ring for which the groups `H_t(B; k)` are flat, a field for instance.

This is the statement that the spectral sequence of the action degenerates: its first page is the
complex of the quotient with coefficients `H_t(B; k)`, which is exact in positive degrees.  The
number of orbits may be infinite.  The proof uses only long exact sequences
(`groupHomology.exact_of_exact`, `groupHomology.surjective_of_exact`).
-/

open CategoryTheory OrderedClique groupHomology KTheory TensorProduct Finsupp

universe u

namespace OrbitArgument

variable {G V W : Type u} [Group G] [MulAction G V] (F : InvariantComplex G V)
  (rW : W → W → Prop) (e : W → V)

/-- The simplices of `F`, up to `G`, are the standard simplices `τ.map e`, `τ` a simplex on `W`. -/
structure StdSimplices where
  mem : ∀ w, e w ∈ F.Y
  rel : ∀ a b, F.r (e a) (e b) ↔ rW a b
  exists_smul : ∀ (l : ℕ) (σ : Simp F.r F.Y l), ∃ τ : Simp rW Set.univ l, ∃ g : G,
    g • (⟨τ.1.map e, fun x hx => by
      obtain ⟨w, _, rfl⟩ := List.mem_map.1 hx
      exact mem w, List.pairwise_map.2 (τ.2.2.1.imp fun h => (rel _ _).2 h),
      by simpa using τ.2.2.2⟩ : Simp F.r F.Y l) = σ
  unique : ∀ (l : ℕ) (τ τ' : Simp rW Set.univ l) (g : G),
    (τ.1.map e).map (g • ·) = τ'.1.map e → τ = τ'

variable {F rW e} (S : StdSimplices F rW e)

namespace StdSimplices

/-- The standard simplex of a simplex on `W`. -/
def std {l : ℕ} (τ : Simp rW Set.univ l) : Simp F.r F.Y l :=
  ⟨τ.1.map e, fun x hx => by
    obtain ⟨w, _, rfl⟩ := List.mem_map.1 hx
    exact S.mem w, List.pairwise_map.2 (τ.2.2.1.imp fun h => (S.rel _ _).2 h),
    by simpa using τ.2.2.2⟩

theorem coe_std {l : ℕ} (τ : Simp rW Set.univ l) : (S.std τ : List V) = τ.1.map e := rfl

theorem exists_smul_std (l : ℕ) (σ : Simp F.r F.Y l) :
    ∃ τ : Simp rW Set.univ l, ∃ g : G, g • S.std τ = σ := S.exists_smul l σ

theorem eq_of_smul_std {l : ℕ} {τ τ' : Simp rW Set.univ l} {g : G}
    (h : g • S.std τ = S.std τ') : τ = τ' :=
  S.unique l τ τ' g (congrArg Subtype.val h)

/-- The orbits of simplices of length `l`, indexed by the simplices on `W`. -/
noncomputable def orbitData (l : ℕ) : OrbitData G (Simp F.r F.Y l) (Simp rW Set.univ l) where
  idx σ := (S.exists_smul_std l σ).choose
  idx_smul g σ := by
    obtain ⟨h, hh⟩ := (S.exists_smul_std l (g • σ)).choose_spec
    obtain ⟨h', hh'⟩ := (S.exists_smul_std l σ).choose_spec
    refine (S.eq_of_smul_std (g := (h'⁻¹ * g⁻¹ * h)) ?_)
    rw [mul_smul, mul_smul, hh, inv_smul_smul, inv_smul_eq_iff]
    exact hh'.symm
  rep := S.std
  idx_rep τ := by
    obtain ⟨h, hh⟩ := (S.exists_smul_std l (S.std τ)).choose_spec
    exact S.eq_of_smul_std hh
  exists_smul σ := (S.exists_smul_std l σ).choose_spec

theorem orbitData_rep {l : ℕ} : (S.orbitData l).rep = S.std := rfl

variable (k : Type u) [CommRing k] [DecidableEq W] (B : Subgroup G) (hB : ∀ w, ∀ b ∈ B, b • e w = e w)

omit [DecidableEq W] in
include hB in
theorem le_stabilizer {l : ℕ} (τ : Simp rW Set.univ l) :
    B ≤ MulAction.stabilizer G ((S.orbitData l).rep τ) := fun b hb => by
  refine Subtype.ext ?_
  change (τ.1.map e).map (b • ·) = τ.1.map e
  rw [List.map_map]
  exact List.map_congr_left fun w _ => hB w b hb

noncomputable section

/-- The first page of the spectral sequence, in length `l` and degree `t`. -/
abbrev A (t : ℕ) : Type u := groupHomology (Rep.trivial k B k) t

/-- The identification of the first page with chains on `W` with coefficients `H_t(B)`. -/
def Φ (l t : ℕ) : (Simp rW Set.univ l →₀ A k B t) →ₗ[k] groupHomology (F.C k l) t :=
  (S.orbitData l).permMap k B (le_stabilizer S B hB) t

/-- The vector of `C l` given by a chain on `W`, fixed by `B`. -/
def Ψ (l : ℕ) : (Simp rW Set.univ l →₀ k) →ₗ[k] fixedBy B (F.C k l) :=
  Finsupp.lsum k fun τ => LinearMap.toSpanSingleton k _
    ((S.orbitData l).vec k B (le_stabilizer S B hB) τ)

theorem coe_Ψ (l : ℕ) (x : Simp rW Set.univ l →₀ k) :
    (S.Ψ k B hB l x : Simp F.r F.Y l →₀ k) = mapDomain S.std x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, Submodule.coe_add, ha, hb, mapDomain_add]
  | single τ c =>
    rw [mapDomain_single, Ψ, Finsupp.lsum_single, LinearMap.toSpanSingleton_apply,
      Submodule.coe_smul]
    change c • single (S.std τ) (1 : k) = _
    rw [smul_single, smul_eq_mul, mul_one]

theorem Φ_tmul (l t : ℕ) (x : Simp rW Set.univ l →₀ k) (a : A k B t) :
    S.Φ k B hB l t (finsuppScalarLeft k _ _ (x ⊗ₜ a)) = fixedMap B _ t (S.Ψ k B hB l x) a := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb =>
    rw [add_tmul, map_add, map_add, ha, hb, map_add, map_add (fixedMap B (F.C k l) t),
      LinearMap.add_apply]
  | single τ c =>
    rw [finsuppScalarLeft_apply_tmul, Finsupp.sum_single_index (by simp), Φ,
      OrbitData.permMap_single, map_smul, Ψ, Finsupp.lsum_single, LinearMap.toSpanSingleton_apply,
      map_smul, LinearMap.smul_apply]

/-- The boundary on chains on `W` with coefficients `H_t(B)`. -/
def bdA (l t : ℕ) : (Simp rW Set.univ (l + 1) →₀ A k B t) →ₗ[k] (Simp rW Set.univ l →₀ A k B t) :=
  (finsuppScalarLeft k _ _).toLinearMap ∘ₗ (bd rW Set.univ k l).rTensor _ ∘ₗ
    (finsuppScalarLeft k _ _).symm.toLinearMap

theorem bdA_tmul (l t : ℕ) (x : Simp rW Set.univ (l + 1) →₀ k) (a : A k B t) :
    bdA k B l t (W := W) (rW := rW) (finsuppScalarLeft k _ _ (x ⊗ₜ a)) =
      finsuppScalarLeft k _ _ (bd rW Set.univ k l x ⊗ₜ a) := by
  simp [bdA]

omit [DecidableEq W] in
theorem toLists_mapDomain_std (l : ℕ) (x : Simp rW Set.univ l →₀ k) :
    toLists F.r F.Y k l (mapDomain S.std x) = mapDomain (List.map e) (toLists rW Set.univ k l x) := by
  simp only [toLists, lmapDomain_apply, ← mapDomain_comp]
  rfl

omit [DecidableEq W] in
/-- The boundary of a standard chain is the standard chain of the boundary. -/
theorem bd_mapDomain_std (l : ℕ) (x : Simp rW Set.univ (l + 1) →₀ k) :
    bd F.r F.Y k l (mapDomain S.std x) = mapDomain S.std (bd rW Set.univ k l x) := by
  refine toLists_injective l ?_
  rw [toLists_bd, toLists_mapDomain_std, toLists_mapDomain_std, toLists_bd, bdry_map]

theorem fixedImage_d_Ψ (l : ℕ) (x : Simp rW Set.univ (l + 1) →₀ k) :
    OrbitData.fixedImage k (F.d k l) (S.Ψ k B hB (l + 1) x) = S.Ψ k B hB l (bd rW Set.univ k l x) :=
  Subtype.ext (by
    change bd F.r F.Y k l (S.Ψ k B hB (l + 1) x : Simp F.r F.Y (l + 1) →₀ k) = _
    rw [coe_Ψ, coe_Ψ, bd_mapDomain_std])

/-- **The first page is the complex on `W` with coefficients `H_t(B)`.** -/
theorem hmap_d_Φ (l t : ℕ) (y : Simp rW Set.univ (l + 1) →₀ A k B t) :
    hmap (F.d k l) t (S.Φ k B hB (l + 1) t y) = S.Φ k B hB l t (bdA k B l t y) := by
  obtain ⟨z, rfl⟩ := (finsuppScalarLeft k (A k B t) (Simp rW Set.univ (l + 1))).surjective y
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x a =>
    rw [Φ_tmul, OrbitData.hmap_fixedMap, fixedImage_d_Ψ, bdA_tmul, Φ_tmul]

theorem bdA_bdA (l t : ℕ) (y : Simp rW Set.univ (l + 2) →₀ A k B t) :
    bdA k B l t (bdA k B (l + 1) t y) = 0 := by
  obtain ⟨z, rfl⟩ := (finsuppScalarLeft k (A k B t) (Simp rW Set.univ (l + 2))).surjective y
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb, add_zero]
  | tmul x a => rw [bdA_tmul, bdA_tmul, bd_bd, zero_tmul, map_zero]

theorem bdA_exact {l t : ℕ} (h : Acyclic k rW Set.univ (l + 1)) [Module.Flat k (A k B t)] :
    Function.Exact (bdA k B (l + 1) t (rW := rW)) (bdA k B l t) := by
  have hx := Module.Flat.rTensor_exact (A k B t) (bd_exact (k := k) h)
  intro y
  constructor
  · intro hy
    have h0 : (bd rW Set.univ k l).rTensor (A k B t)
        ((finsuppScalarLeft k (A k B t) _).symm y) = 0 :=
      (finsuppScalarLeft k (A k B t) _).injective (by simpa [bdA] using hy)
    obtain ⟨z, hz⟩ := (hx _).1 h0
    refine ⟨finsuppScalarLeft k (A k B t) _ z, ?_⟩
    simp only [bdA, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
      LinearEquiv.symm_apply_apply, hz, LinearEquiv.apply_symm_apply]
  · rintro ⟨w, rfl⟩
    exact bdA_bdA k B l t w

end

end StdSimplices

end OrbitArgument
