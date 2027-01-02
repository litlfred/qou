import MathlibExt.GroupHomologyOrbit
import MathlibExt.RepExactSequence

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Group homology with coefficients in a permutation module

Let `G` act on a set `X`, with orbits indexed by `M`, and choose a point `rep m` in each orbit
(`groupHomology.OrbitData`).  The homology of `G` with coefficients in `k[X]` is the direct sum
over the orbits of the homology of the stabilisers.  This file proves it in the form the orbit
argument needs: when a subgroup `B` fixes every chosen point, and `H_n(B) → H_n(G_{rep m})` is
bijective for each `m`, the map

  `M →₀ H_n(B; k) → H_n(G; k[X])`,  `single m z ↦ (1 ↦ rep m)_* z`

is bijective (`groupHomology.OrbitData.permMap_bijective`).  The number of orbits may be infinite.
-/

open CategoryTheory Rep Representation Finsupp KTheory

namespace groupHomology

universe u

variable (G : Type u) [Group G] (X : Type u) [MulAction G X] (M : Type u)

/-- The orbits of `G` on `X`, indexed by `M`, with a chosen point in each. -/
structure OrbitData where
  /-- The orbit of a point. -/
  idx : X → M
  idx_smul : ∀ (g : G) (y : X), idx (g • y) = idx y
  /-- The chosen point of an orbit. -/
  rep : M → X
  idx_rep : ∀ m, idx (rep m) = m
  exists_smul : ∀ y, ∃ g : G, g • rep (idx y) = y

namespace OrbitData

variable {G X M} (D : OrbitData G X M)

/-- An orbit, as a type. -/
abbrev Fiber (m : M) : Type u := {y : X // D.idx y = m}

instance (m : M) : MulAction G (D.Fiber m) where
  smul g y := ⟨g • (Subtype.val y : X), (D.idx_smul g _).trans y.2⟩
  one_smul y := Subtype.ext (one_smul G (Subtype.val y : X))
  mul_smul a b y := Subtype.ext (mul_smul a b (Subtype.val y : X))

theorem coe_smul {m : M} (g : G) (y : D.Fiber m) : ((g • y : D.Fiber m) : X) = g • (y : X) := rfl

/-- The chosen point, in its orbit. -/
def repFiber (m : M) : D.Fiber m := ⟨D.rep m, D.idx_rep m⟩

theorem fiber_transitive (m : M) (y : D.Fiber m) : ∃ g : G, g • D.repFiber m = y := by
  obtain ⟨g, hg⟩ := D.exists_smul y.1
  refine ⟨g, Subtype.ext ?_⟩
  change g • D.rep m = y.1
  have h2 : D.idx y.1 = m := y.2
  rw [h2] at hg; exact hg

variable (k : Type u) [CommRing k] [DecidableEq M]

noncomputable section

/-- The inclusion of `k[orbit]` in `k[X]`. -/
def incl (m : M) : Rep.ofMulActionFinsupp k G (D.Fiber m) ⟶ Rep.ofMulActionFinsupp k G X :=
  Rep.ofHom ⟨(lmapDomain k k Subtype.val), fun g => by
    refine Finsupp.lhom_ext fun y c => ?_
    change lmapDomain k k Subtype.val (Representation.ofMulActionFinsupp k G _ g (single y c)) =
      Representation.ofMulActionFinsupp k G X g (lmapDomain k k Subtype.val (single y c))
    rw [Representation.ofMulActionFinsupp_single, lmapDomain_apply, lmapDomain_apply, mapDomain_single,
      mapDomain_single, Representation.ofMulActionFinsupp_single]
    rfl⟩

/-- The restriction of `k[X]` to `k[orbit]`. -/
def restr (m : M) : Rep.ofMulActionFinsupp k G X ⟶ Rep.ofMulActionFinsupp k G (D.Fiber m) :=
  Rep.ofHom ⟨(lcomapDomain Subtype.val Subtype.val_injective), fun g => by
    refine LinearMap.ext fun v => ?_
    ext w
    change (Representation.ofMulActionFinsupp k G X g v) w.1 =
      (Representation.ofMulActionFinsupp k G _ g (comapDomain Subtype.val v _)) w
    rw [Representation.ofMulActionFinsupp_apply, Representation.ofMulActionFinsupp_apply]
    rfl⟩

omit [DecidableEq M] in
theorem restr_apply (m : M) (v : X →₀ k) (w : D.Fiber m) : (D.restr k m).hom v w = v w.1 := rfl

theorem incl_apply (m : M) (u : D.Fiber m →₀ k) (y : X) :
    (D.incl k m).hom u y = if h : D.idx y = m then u ⟨y, h⟩ else 0 := by
  change mapDomain Subtype.val u y = _
  split_ifs with h
  · exact mapDomain_apply_of_injective Subtype.val_injective u ⟨y, h⟩
  · refine mapDomain_notin_range _ _ ?_
    rintro ⟨w, rfl⟩; exact h w.2

theorem incl_restr (m : M) : D.incl k m ≫ D.restr k m = 𝟙 _ := by
  refine Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun u => ?_
  ext w
  change (D.restr k m).hom ((D.incl k m).hom u) w = u w
  rw [restr_apply, incl_apply, dif_pos w.2]

/-- The projection of `k[X]` onto the orbits in a finite set `F`. -/
def proj (F : Finset M) : Rep.ofMulActionFinsupp k G X ⟶ Rep.ofMulActionFinsupp k G X :=
  Rep.ofHom ⟨
    { toFun := fun v => v.filter (fun y => D.idx y ∈ F)
      map_add' := fun _ _ => filter_add
      map_smul' := fun _ _ => filter_smul }, fun g => by
    refine LinearMap.ext fun v => ?_
    ext y
    change ((Representation.ofMulActionFinsupp k G X g v).filter (fun y => D.idx y ∈ F)) y =
      Representation.ofMulActionFinsupp k G X g (v.filter (fun y => D.idx y ∈ F)) y
    rw [Representation.ofMulActionFinsupp_apply, filter_apply, filter_apply,
      Representation.ofMulActionFinsupp_apply, D.idx_smul]⟩

theorem proj_apply (F : Finset M) (v : X →₀ k) :
    (D.proj k F).hom v = v.filter (fun y => D.idx y ∈ F) := rfl

theorem proj_insert {m : M} {F : Finset M} (hm : m ∉ F) :
    D.proj k (insert m F) = D.restr k m ≫ D.incl k m + D.proj k F := by
  refine Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun v => ?_
  ext y
  change (v.filter (fun y => D.idx y ∈ insert m F)) y =
    (D.incl k m).hom ((D.restr k m).hom v) y + (v.filter (fun y => D.idx y ∈ F)) y
  rw [incl_apply, filter_apply, filter_apply]
  by_cases h : D.idx y = m
  · rw [dif_pos h, restr_apply, if_pos (Finset.mem_insert.2 (Or.inl h)),
      if_neg (fun h' => hm (h ▸ h')), add_zero]
  · rw [dif_neg h, zero_add]
    simp only [Finset.mem_insert, h, false_or]

theorem proj_empty : D.proj k ∅ = 0 := by
  refine Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun v => ?_
  ext y
  change (v.filter (fun y => D.idx y ∈ (∅ : Finset M))) y = 0
  rw [filter_apply, if_neg (Finset.notMem_empty _)]

/-- A map of representations that fixes every value of a cycle fixes its class. -/
theorem hmap_eq_self_of_cycle {C : Rep k G} (φ : C ⟶ C) {n : ℕ} (z : cycles C n)
    (h : ∀ a, φ.hom ((show (Fin n → G) →₀ C from iCycles C n z) a) =
      (show (Fin n → G) →₀ C from iCycles C n z) a) :
    hmap φ n (π C n z) = π C n z := by
  change (groupHomology.map (MonoidHom.id G) φ n).hom (π C n z) = _
  rw [π_map_apply]
  congr 1
  apply (ModuleCat.mono_iff_injective (iCycles C n)).1 inferInstance
  have e := congrArg (fun ψ => ψ.hom z)
    (HomologicalComplex.cyclesMap_i (chainsMap (MonoidHom.id G) φ) n)
  refine e.trans ?_
  change ((chainsMap (MonoidHom.id G) φ).f n).hom (iCycles C n z) = _
  rw [chainsMap_id_f_hom_eq_mapRange]
  exact Finsupp.ext fun a => h a

/-- Every class is carried by finitely many orbits. -/
theorem exists_finset_hmap_proj {n : ℕ} (y : groupHomology (Rep.ofMulActionFinsupp k G X) n) :
    ∃ F : Finset M, hmap (D.proj k F) n y = y := by
  induction y using groupHomology_induction_on with
  | h z =>
    let c : (Fin n → G) →₀ (X →₀ k) := iCycles _ n z
    refine ⟨c.support.biUnion fun a => (c a).support.image D.idx,
      hmap_eq_self_of_cycle k _ z fun a => ?_⟩
    change (c a).filter _ = c a
    refine (filter_eq_self_iff _ _).2 fun y hy => Finset.mem_biUnion.2 ⟨a, ?_,
      Finset.mem_image.2 ⟨y, mem_support_iff.2 hy, rfl⟩⟩
    refine mem_support_iff.2 fun h => hy ?_
    rw [h, Finsupp.zero_apply]

/-! ### The homology of a permutation module -/

/-- The image of a fixed vector under a map of representations is fixed. -/
def fixedImage {S : Subgroup G} {C E : Rep k G} (φ : C ⟶ E) (x : fixedBy S C) : fixedBy S E :=
  ⟨φ.hom x, fun s hs => by
    rw [← Rep.hom_comm_apply, x.2 s hs]⟩

theorem hmap_fixedMap {S : Subgroup G} {C E : Rep k G} (φ : C ⟶ E) (n : ℕ) (x : fixedBy S C)
    (z : groupHomology (Rep.trivial k S k) n) :
    hmap φ n (fixedMap S C n x z) = fixedMap S E n (fixedImage k φ x) z :=
  map_fixedMap S φ n x _ rfl z

theorem hmap_add {C E : Rep k G} (φ ψ : C ⟶ E) (n : ℕ) (y : groupHomology C n) :
    hmap (φ + ψ) n y = hmap φ n y + hmap ψ n y :=
  congrArg (fun F => F.hom y) (map_add_right (MonoidHom.id G) φ ψ n)

variable (B : Subgroup G) (hB : ∀ m, B ≤ MulAction.stabilizer G (D.rep m))

/-- The chosen point of an orbit, as a vector of `k[X]` fixed by `B`. -/
def vec (m : M) : fixedBy B (Rep.ofMulActionFinsupp k G X) :=
  ⟨single (D.rep m) 1, fun b hb => by
    change Representation.ofMulActionFinsupp k G X b (single (D.rep m) 1) = _
    rw [Representation.ofMulActionFinsupp_single, hB m hb]⟩

/-- The chosen point of an orbit, as a vector of `k[orbit]` fixed by `B`. -/
def vecFiber (m : M) : fixedBy B (Rep.ofMulActionFinsupp k G (D.Fiber m)) :=
  ⟨single (D.repFiber m) 1, fun b hb => by
    change Representation.ofMulActionFinsupp k G _ b (single (D.repFiber m) 1) = _
    rw [Representation.ofMulActionFinsupp_single]
    congr 1
    exact Subtype.ext (hB m hb)⟩

/-- The map `M →₀ H_n(B) → H_n(G; k[X])`. -/
def permMap (n : ℕ) :
    (M →₀ groupHomology (Rep.trivial k B k) n) →ₗ[k] groupHomology (Rep.ofMulActionFinsupp k G X) n :=
  Finsupp.lsum k fun m => fixedMap B (Rep.ofMulActionFinsupp k G X) n (D.vec k B hB m)

omit [DecidableEq M] in
theorem permMap_single (n : ℕ) (m : M) (z : groupHomology (Rep.trivial k B k) n) :
    D.permMap k B hB n (single m z) = fixedMap B _ n (D.vec k B hB m) z := by
  simp [permMap]

theorem fixedImage_restr (m m' : M) :
    (fixedImage k (D.restr k m) (D.vec k B hB m') : Rep.ofMulActionFinsupp k G (D.Fiber m)) =
      if m' = m then single (D.repFiber m) 1 else 0 := by
  ext w
  change (single (D.rep m') (1 : k)) w.1 = _
  split_ifs with h
  · subst h
    by_cases hw : w = D.repFiber m'
    · subst hw
      exact (single_eq_same (a := D.rep m')).trans (single_eq_same (a := D.repFiber m')).symm
    · have h1 : (w : X) ≠ D.rep m' := fun h => hw (Subtype.ext h)
      rw [single_eq_of_ne h1, single_eq_of_ne hw]
  · rw [single_eq_of_ne, Finsupp.zero_apply]
    intro h'
    exact h (by rw [← D.idx_rep m', ← h']; exact w.2)

theorem hmap_restr_permMap (n : ℕ) (m : M) (f : M →₀ groupHomology (Rep.trivial k B k) n) :
    hmap (D.restr k m) n (D.permMap k B hB n f) =
      fixedMap B _ n (D.vecFiber k B hB m) (f m) := by
  rw [permMap, Finsupp.lsum_apply, map_finsuppSum]
  rw [Finsupp.sum_eq_single m]
  · rw [hmap_fixedMap]
    congr 2
    exact Subtype.ext ((D.fixedImage_restr k B hB m m).trans (if_pos rfl))
  · intro m' _ hm'
    rw [hmap_fixedMap]
    have : fixedImage k (D.restr k m) (D.vec k B hB m') = 0 :=
      Subtype.ext ((D.fixedImage_restr k B hB m m').trans (if_neg hm'))
    rw [this, map_zero, LinearMap.zero_apply]
  · intro _
    rw [map_zero, map_zero]

omit [DecidableEq M] in
theorem hmap_incl_fixedMap (n : ℕ) (m : M) (z : groupHomology (Rep.trivial k B k) n) :
    hmap (D.incl k m) n (fixedMap B _ n (D.vecFiber k B hB m) z) =
      fixedMap B _ n (D.vec k B hB m) z := by
  rw [hmap_fixedMap]
  congr 2
  refine Subtype.ext ?_
  change mapDomain Subtype.val (single (D.repFiber m) (1 : k)) = single (D.rep m) 1
  rw [mapDomain_single]
  rfl

variable [DecidableEq G]

omit [DecidableEq M] in
theorem fixedMap_vecFiber_bijective (n : ℕ) (m : M)
    (hbij : Function.Bijective (homologyMap k (Subgroup.inclusion (hB m)) n)) :
    Function.Bijective (fixedMap B _ n (D.vecFiber k B hB m)) := by
  have hS := fixedMap_bijective (k := k) (S := MulAction.stabilizer G (D.rep m))
    (x₀ := D.repFiber m) (D.fiber_transitive m) (fun g hg => by
      change g • D.rep m = D.rep m
      exact congrArg Subtype.val hg)
    ⟨single (D.repFiber m) 1, fun s hs => by
      change Representation.ofMulActionFinsupp k G _ s (single (D.repFiber m) 1) = _
      rw [Representation.ofMulActionFinsupp_single]
      congr 1
      exact Subtype.ext hs⟩ rfl n
  have e : fixedMap B _ n (D.vecFiber k B hB m) = (fixedMap (MulAction.stabilizer G (D.rep m)) _ n
      ⟨single (D.repFiber m) 1, fun s hs => by
        change Representation.ofMulActionFinsupp k G _ s (single (D.repFiber m) 1) = _
        rw [Representation.ofMulActionFinsupp_single]
        congr 1
        exact Subtype.ext hs⟩) ∘ₗ homologyMap k (Subgroup.inclusion (hB m)) n := by
    refine LinearMap.ext fun z => ?_
    rw [LinearMap.comp_apply, fixedMap_homologyMap]
    rfl
  rw [e, LinearMap.coe_comp]
  exact hS.comp hbij

/-- **The homology of a permutation module.**  If `B` fixes the chosen point of every orbit and
`H_n(B) → H_n(G_{rep m})` is bijective for every orbit, then `M →₀ H_n(B) → H_n(G; k[X])` is
bijective. -/
theorem permMap_bijective (n : ℕ)
    (hbij : ∀ m, Function.Bijective (homologyMap k (Subgroup.inclusion (hB m)) n)) :
    Function.Bijective (D.permMap k B hB n) := by
  have hF := fun m => D.fixedMap_vecFiber_bijective k B hB n m (hbij m)
  constructor
  · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro f hf
    ext m
    have h := D.hmap_restr_permMap k B hB n m f
    rw [hf, map_zero] at h
    exact (hF m).1 (h.symm.trans (map_zero _).symm)
  · intro y
    obtain ⟨F, hFy⟩ := D.exists_finset_hmap_proj k y
    suffices ∀ F : Finset M, hmap (D.proj k F) n y ∈ LinearMap.range (D.permMap k B hB n) by
      obtain ⟨f, hf⟩ := this F
      exact ⟨f, hf.trans hFy⟩
    intro F
    induction F using Finset.induction_on with
    | empty => rw [D.proj_empty, hmap_zero]; exact zero_mem _
    | insert m F hm ih =>
      rw [D.proj_insert k hm, hmap_add]
      refine add_mem ?_ ih
      rw [hmap_comp]
      obtain ⟨w, hw⟩ := (hF m).2 (hmap (D.restr k m) n y)
      rw [← hw, D.hmap_incl_fixedMap, ← D.permMap_single]
      exact LinearMap.mem_range_self _ _

end

end OrbitData

end groupHomology
