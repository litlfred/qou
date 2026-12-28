import Mathlib.RingTheory.Flat.Basic
import MathlibExt.GroupHomologyPermutation
import MathlibExt.InvariantComplex
import MathlibExt.ListComplex

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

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

/-! ### The rows of the first page are exact -/

variable [DecidableEq G]

theorem Φ_bijective {n : ℕ}
    (hbij : ∀ l t, 1 ≤ l → t ≤ n → ∀ τ : Simp rW Set.univ l,
      Function.Bijective (homologyMap k (Subgroup.inclusion (le_stabilizer S B hB τ)) t))
    {l t : ℕ} (hl : 1 ≤ l) (ht : t ≤ n) : Function.Bijective (S.Φ k B hB l t) :=
  (S.orbitData l).permMap_bijective k B (le_stabilizer S B hB) t fun τ => hbij l t hl ht τ

theorem hmap_exact {j t : ℕ} (hW : Acyclic k rW Set.univ (j + 2)) [Module.Flat k (A k B t)]
    (h1 : Function.Bijective (S.Φ k B hB (j + 1) t))
    (h2 : Function.Bijective (S.Φ k B hB (j + 2) t)) (y : groupHomology (F.C k (j + 2)) t)
    (hy : hmap (F.d k (j + 1)) t y = 0) : ∃ w, hmap (F.d k (j + 2)) t w = y := by
  obtain ⟨x, rfl⟩ := h2.2 y
  rw [hmap_d_Φ] at hy
  have hx : bdA k B (j + 1) t x = 0 := h1.1 (hy.trans (map_zero _).symm)
  obtain ⟨x', rfl⟩ := ((bdA_exact k B (l := j + 1) hW) x).1 hx
  exact ⟨S.Φ k B hB (j + 3) t x', S.hmap_d_Φ k B hB _ _ _⟩

/-! ### The empty simplex and the vertices -/

/-- The empty simplex on `W`. -/
def nilW : Simp rW Set.univ 0 := ⟨[], by simp, List.Pairwise.nil, rfl⟩

omit [DecidableEq W] [DecidableEq G] in
theorem eq_nilW (τ : Simp rW Set.univ 0) : τ = nilW :=
  Subtype.ext (List.length_eq_zero_iff.1 τ.2.2.2)

/-- The vertex `w`. -/
def vertW (w : W) : Simp rW Set.univ 1 := ⟨[w], by simp, List.pairwise_singleton _ _, rfl⟩

omit [DecidableEq W] [DecidableEq G] in
theorem bd_vertW (w : W) :
    bd rW Set.univ k 0 (single (vertW w) 1) = single (nilW (rW := rW)) 1 := by
  refine toLists_injective 0 ?_
  rw [toLists_bd, toLists_single, toLists_single, bdry_single, one_smul]
  simp [bdryList, nilW, vertW]

omit [DecidableEq G] in
theorem fsl_single {l t : ℕ} (τ : Simp rW Set.univ l) (a : A k B t) :
    finsuppScalarLeft k (A k B t) _ (single τ 1 ⊗ₜ a) = single τ a := by
  rw [finsuppScalarLeft_apply_tmul, Finsupp.sum_single_index (by simp), one_smul]

omit [DecidableEq G] in
theorem bdA_vertW {t : ℕ} (w : W) (a : A k B t) :
    bdA k B 0 t (single (vertW w) a) = single (nilW (rW := rW)) a := by
  rw [← fsl_single, bdA_tmul, bd_vertW, fsl_single]

omit [DecidableEq G] in
theorem eq_single_nilW {t : ℕ} (x : Simp rW Set.univ 0 →₀ A k B t) :
    x = single nilW (x nilW) := by
  ext τ
  rw [eq_nilW τ, single_eq_same]

/-- The empty simplex of `F`, fixed by `B`. -/
def v0 : fixedBy B (F.C k 0) := S.Ψ k B hB 0 (single nilW 1)

omit [DecidableEq G] in
theorem Φ_nilW {t : ℕ} (a : A k B t) :
    S.Φ k B hB 0 t (single nilW a) = fixedMap B _ t (S.v0 k B hB) a := by
  rw [← fsl_single, Φ_tmul]; rfl

/-! ### The trivial representation -/

/-- The empty simplex of `F`. -/
def nilF : Simp F.r F.Y 0 := S.std nilW

omit [DecidableEq W] [DecidableEq G] in
theorem eq_nilF (σ : Simp F.r F.Y 0) : σ = S.nilF :=
  Subtype.ext ((List.length_eq_zero_iff.1 σ.2.2.2).trans rfl)

/-- `k → C 0`, `1 ↦ []`, an isomorphism of representations. -/
def ι0 : Rep.trivial k G k ⟶ F.C k 0 :=
  Rep.ofHom ⟨(LinearMap.toSpanSingleton k _ (single S.nilF 1)), fun g => LinearMap.ext fun c => by
    change c • single S.nilF (1 : k) =
      Representation.ofMulActionFinsupp k G (Simp F.r F.Y 0) g (c • single S.nilF 1)
    rw [map_smul, Representation.ofMulActionFinsupp_single, S.eq_nilF (g • S.nilF)]⟩

omit [DecidableEq W] [DecidableEq G] in
theorem ι0_bijective : Function.Bijective (S.ι0 k).hom := by
  constructor
  · intro c c' h
    have := congrArg (fun v : Simp F.r F.Y 0 →₀ k => v S.nilF) h
    change (c • single S.nilF (1 : k)) S.nilF = (c' • single S.nilF (1 : k)) S.nilF at this
    simpa using this
  · intro v
    refine ⟨v S.nilF, ?_⟩
    change v S.nilF • single S.nilF (1 : k) = v
    ext σ
    rw [S.eq_nilF σ]
    simp

omit [DecidableEq W] [DecidableEq G] in
theorem hmap_ι0_bijective (t : ℕ) : Function.Bijective (hmap (S.ι0 k) t) := by
  have : IsIso (S.ι0 k) := (ConcreteCategory.isIso_iff_bijective _).2 (S.ι0_bijective k)
  exact (ConcreteCategory.isIso_iff_bijective _).1 inferInstance

/-! ### The theorem -/

omit [DecidableEq G] in
theorem hmap_ι0_fixedMap {t : ℕ} (a : A k B t) :
    hmap (S.ι0 k) t (homologyMap k B.subtype t a) = fixedMap B _ t (S.v0 k B hB) a := by
  rw [← fixedMap_one B t ⟨1, fun _ _ => rfl⟩ rfl, OrbitData.hmap_fixedMap]
  congr 2
  refine Subtype.ext ?_
  change (1 : k) • single S.nilF (1 : k) = (S.Ψ k B hB 0 (single nilW 1) : Simp F.r F.Y 0 →₀ k)
  rw [one_smul, coe_Ψ, mapDomain_single]
  rfl

/-- **The orbit argument.**  Let `G` act on an invariant clique complex that is acyclic, whose
simplices up to `G` are the standard simplices of a clique complex on `W` acyclic in lengths at
least `2`.  If a subgroup `B` fixes the standard vertices and `H_t(B) → H_t(G_σ)` is bijective for
every standard simplex `σ` of positive length and `t ≤ n`, then `H_q(B) → H_q(G)` is bijective for
`q ≤ n`, for any coefficients `k` over which the groups `H_t(B; k)` are flat. -/
theorem homologyMap_bijective (hF : ∀ l, Acyclic k F.r F.Y l)
    (hW : ∀ l, 2 ≤ l → Acyclic k rW Set.univ l) (w₀ : W)
    (hflat : ∀ t, Module.Flat k (A k B t)) {n : ℕ}
    (hbij : ∀ l t, 1 ≤ l → t ≤ n → ∀ τ : Simp rW Set.univ l,
      Function.Bijective (homologyMap k (Subgroup.inclusion (le_stabilizer S B hB τ)) t))
    {q : ℕ} (hq : q ≤ n) : Function.Bijective (homologyMap k B.subtype q) := by
  have hd := F.d_comp_d k
  have h0 := F.d_zero_surjective k (hF 0)
  have hex : ∀ i, Function.Exact (F.d k (i + 1)).hom (F.d k i).hom := fun i => F.d_exact k (hF _)
  have hrow : ∀ j t, t ≤ n → ∀ y, hmap (F.d k (j + 1)) t y = 0 →
      ∃ w, hmap (F.d k (j + 2)) t w = y := fun j t ht y hy => by
    haveI := hflat t
    exact S.hmap_exact k B hB (hW _ (by omega)) (S.Φ_bijective k B hB hbij (by omega) ht)
      (S.Φ_bijective k B hB hbij (by omega) ht) y hy
  have hsurj := surjective_of_exact (d := F.d k) hd h0 q (fun i _ => hex i)
    fun i _ y hy => hrow i (q - 1 - i) (by omega) y hy
  have hexq := exact_of_exact (d := F.d k) hd h0 q (fun i _ => hex i)
    fun i _ y hy => hrow (i + 1) (q - 1 - i) (by omega) y hy
  have hΦ1 := S.Φ_bijective k B hB hbij (l := 1) le_rfl hq
  have hΦ2 := S.Φ_bijective k B hB hbij (l := 2) (by omega) hq
  -- the map to `H_q(G; C 0)`
  have key : Function.Bijective (fixedMap B _ q (S.v0 k B hB)) := by
    constructor
    · intro a a' h
      rw [← sub_eq_zero] at h ⊢
      rw [← map_sub] at h
      set b := a - a'
      have hb : hmap (F.d k 0) q (S.Φ k B hB 1 q (single (vertW w₀) b)) = 0 := by
        rw [hmap_d_Φ, bdA_vertW, Φ_nilW, h]
      obtain ⟨w, hw⟩ := hexq _ hb
      obtain ⟨x, rfl⟩ := hΦ2.2 w
      rw [hmap_d_Φ] at hw
      have h1 : bdA k B (0 + 1) q x = single (vertW w₀) b := hΦ1.1 hw
      have h2 := bdA_bdA k B 0 q x
      rw [h1] at h2
      exact single_eq_zero.1 ((bdA_vertW k B w₀ b).symm.trans h2)
    · intro y
      obtain ⟨x, rfl⟩ := hsurj y
      obtain ⟨f, rfl⟩ := hΦ1.2 x
      rw [hmap_d_Φ, eq_single_nilW k B (bdA k B 0 q f), Φ_nilW]
      exact ⟨_, rfl⟩
  have hc : fixedMap B _ q (S.v0 k B hB) = hmap (S.ι0 k) q ∘ homologyMap k B.subtype q :=
    funext fun a => (S.hmap_ι0_fixedMap k B hB a).symm
  rw [hc] at key
  exact (Function.Bijective.of_comp_iff' (S.hmap_ι0_bijective k q) _).1 key

end

end StdSimplices

end OrbitArgument
