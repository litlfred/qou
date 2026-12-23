import MathlibExt.BlockEmbedding
import MathlibExt.FreeSubgroupFiniteIndex
import MathlibExt.HomologyConjugate
import MathlibExt.PrimitiveExtension

/-!
# The primitive homology of `E(R)` and of `GL(R)`

Let `R` be a ring and `k` a commutative semisimple `ℚ`-algebra. For `n ≥ 2` the inclusion
`E(R) → GL(R)` is a bijection from the primitive classes in `H_n(E(R); k)` to those in `H_n(GL(R); k)`
(`KTheory.bijOn_primitiveHomology_elementary`, `KTheory.primitiveHomologyEquiv`).

The proof uses neither the plus construction nor a spectral sequence. Let `B` be a finitely generated subgroup
of `K₁(R)`, and `GL_B` its inverse image. Lift a basis of a free subgroup of finite index in `B` to matrices,
and put them in disjoint blocks. This gives a homomorphism `E(R) × Zʳ → GL_B`, which is an isomorphism on
homology: its image has finite index in `GL_B` up to homology, and conjugation by `GL(R)` agrees on finite sets
with conjugation by `E(R)`. The group `Zʳ` has no primitive classes in degrees `n ≥ 2`. The group `GL(R)` is the
directed union of the `GL_B`.
-/

set_option autoImplicit false

open CategoryTheory

namespace KTheory

universe u

variable (R : Type u) [Ring R]

/-- `E(R)` as a subgroup of `GL(R)`. -/
noncomputable abbrev elementaryGL : Subgroup (stableGL R) := (elementary R).subgroupOf (stableGL R)

variable {R}

/-- The inverse image in `GL(R)` of a subgroup of `K₁(R)`. -/
noncomputable abbrev overK (B : Subgroup (KOne R)) : Subgroup (stableGL R) := B.comap kOneMk

theorem elementaryGL_le (B : Subgroup (KOne R)) : elementaryGL R ≤ overK B := fun _ hg =>
  Subgroup.mem_comap.mpr ((kOneMk_eq_one.mpr hg).symm ▸ B.one_mem)

/-- The matrix of `E(R)` moved to a block, as an endomorphism of `E(R)`. -/
noncomputable def pushE {e : ℕ → ℕ} (he : Function.Injective e) : elementaryGL R →* elementaryGL R :=
  ((pushGL he).comp (elementaryGL R).subtype).codRestrict _ fun g =>
    kOneMk_eq_one.mp ((kOneMk_pushGL he g.1).trans (kOneMk_eq_one.mpr g.2))

section Lift

variable {r : ℕ} (φ : (Fin r → FreeGroup PUnit.{u + 1}) →* KOne R) (g : Fin r → stableGL R)

/-- The blocks of indices. -/
def pairBlock (r : ℕ) (i : Fin (r + 1)) (a : ℕ) : ℕ := Nat.pair i a

theorem injective_pair (r : ℕ) : Function.Injective fun x : Fin (r + 1) × ℕ => pairBlock r x.1 x.2 := fun _ _ h =>
  Prod.ext (Fin.ext (Nat.pair_eq_pair.mp h).1) (Nat.pair_eq_pair.mp h).2

/-- The matrices to be put in the blocks. -/
noncomputable def blocks : elementaryGL R × (Fin r → FreeGroup PUnit.{u + 1}) →* (Fin (r + 1) → stableGL R) :=
  Pi.monoidHom (Fin.cases ((elementaryGL R).subtype.comp (MonoidHom.fst _ _)) fun j =>
    (FreeGroup.lift fun _ => g j).comp ((Pi.evalMonoidHom _ j).comp (MonoidHom.snd _ _)))

/-- The homomorphism `E(R) × Zʳ → GL(R)` that puts a matrix and powers of the `g j` in disjoint blocks. -/
noncomputable def splitting : elementaryGL R × (Fin r → FreeGroup PUnit.{u + 1}) →* stableGL R :=
  (blockSum R (e := pairBlock r) (injective_pair r)).comp (blocks g)

theorem splitting_inl (x : elementaryGL R) :
    splitting g (x, 1) = pushGL (injective_block (e := pairBlock r) (injective_pair r) 0) x.1 := by
  have h : blocks g (x, 1) = Pi.mulSingle 0 x.1 := by
    refine funext (Fin.cases ?_ fun j => ?_)
    · exact (Pi.mulSingle_eq_same (M := fun _ => stableGL R) (0 : Fin (r + 1)) x.1).symm
    · exact (map_one (FreeGroup.lift fun _ : PUnit.{u + 1} => g j)).trans (Pi.mulSingle_eq_of_ne (M := fun _ => stableGL R) j.succ_ne_zero x.1).symm
  exact (congrArg (blockSum R (e := pairBlock r) (injective_pair r)) h).trans
    (blockSum_mulSingle (e := pairBlock r) (injective_pair r) 0 x.1)

variable {φ g} (hg : ∀ j, kOneMk (g j) = φ (Pi.mulSingle j (FreeGroup.of PUnit.unit)))

include hg

theorem kOneMk_splitting_inr : (kOneMk.comp (splitting g)).comp (MonoidHom.inr _ _) = φ := by
  refine MonoidHom.pi_ext fun j y => ?_
  have h₁ : blocks g (1, Pi.mulSingle j y) = Pi.mulSingle j.succ (FreeGroup.lift (fun _ => g j) y) := by
    refine funext (Fin.cases ?_ fun i => ?_)
    · exact (Pi.mulSingle_eq_of_ne (M := fun _ => stableGL R) j.succ_ne_zero.symm _).symm
    · change FreeGroup.lift (fun _ => g i) (Pi.mulSingle (M := fun _ => FreeGroup PUnit.{u + 1}) j y i) = _
      by_cases h : i = j
      · subst h
        rw [Pi.mulSingle_eq_same, Pi.mulSingle_eq_same]
      · rw [Pi.mulSingle_eq_of_ne h, map_one,
          Pi.mulSingle_eq_of_ne fun h' => h (Fin.succ_injective _ h')]
  have h₂ : kOneMk (splitting g (1, Pi.mulSingle j y)) = kOneMk (FreeGroup.lift (fun _ => g j) y) := by
    refine (congrArg (fun z => kOneMk (blockSum R (e := pairBlock r) (injective_pair r) z)) h₁).trans ?_
    rw [blockSum_mulSingle, kOneMk_pushGL]
  refine h₂.trans ?_
  refine DFunLike.congr_fun (f := kOneMk.comp (FreeGroup.lift fun _ => g j))
    (g := φ.comp (MonoidHom.mulSingle (fun _ => FreeGroup PUnit.{u + 1}) j)) (FreeGroup.ext_hom _ _ fun _ => ?_) y
  rw [MonoidHom.comp_apply, FreeGroup.lift_apply_of]
  exact hg j

theorem kOneMk_splitting (x : elementaryGL R × (Fin r → FreeGroup PUnit.{u + 1})) :
    kOneMk (splitting g x) = φ x.2 := by
  have h : x = (x.1, 1) * (1, x.2) := Prod.ext (mul_one _).symm (one_mul _).symm
  have h₁ : kOneMk (splitting g (x.1, 1)) = 1 := by
    rw [splitting_inl, kOneMk_pushGL]
    exact kOneMk_eq_one.mpr x.1.2
  rw [h, map_mul, map_mul, h₁, one_mul]
  exact (DFunLike.congr_fun (kOneMk_splitting_inr hg) x.2).trans (congrArg φ (one_mul _).symm)

end Lift

variable (k : Type u) [CommRing k]

/-- Moving `E(R)` to a block is the identity on homology. -/
theorem homologyMap_pushE {e : ℕ → ℕ} (he : Function.Injective e) (n : ℕ) :
    homologyMap k (pushE (R := R) he) n = homologyMap k (MonoidHom.id (elementaryGL R)) n := by
  refine (homologyMap_eq_of_conj k (pushE he) (MonoidHom.id _) (fun T hT => ?_) n).symm
  obtain ⟨h, hh, H⟩ := exists_pushGL_conj he (hT.image Subtype.val)
  exact ⟨⟨h, hh⟩, fun t ht => Subtype.ext (H t.1 ⟨t, ht, rfl⟩)⟩

/-- An integer other than zero is a unit in a `ℚ`-algebra. -/
theorem isUnit_natCast_of_rat [Algebra ℚ k] {m : ℕ} (hm : m ≠ 0) : IsUnit (m : k) := by
  have h := (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hm : (m : ℚ) ≠ 0)).map (algebraMap ℚ k)
  rwa [map_natCast] at h

variable [IsSemisimpleRing k] [Algebra ℚ k]

/-- **The inverse image of a finitely generated subgroup of `K₁(R)`.** -/
theorem bijOn_primitiveHomology_overK (B : Subgroup (KOne R)) [Group.FG B] (n : ℕ) :
    Set.BijOn (homologyMap k (Subgroup.inclusion (elementaryGL_le B)) (n + 2))
      (primitiveHomology k (elementaryGL R) (n + 2)) (primitiveHomology k (overK B) (n + 2)) := by
  obtain ⟨r, φ, hφ, hφ'⟩ := CommGroup.exists_free_finiteIndex B
  choose g hg using fun j => kOneMk_surjective (φ (Pi.mulSingle j (FreeGroup.of PUnit.unit)) : KOne R)
  have hψ := kOneMk_splitting (φ := B.subtype.comp φ) hg
  let πB : overK B →* B := (kOneMk (R := R)).subgroupComap B
  have hπB : Function.Surjective πB := fun b => by
    obtain ⟨x, hx⟩ := kOneMk_surjective b.1
    exact ⟨⟨x, Subgroup.mem_comap.mpr (hx.symm ▸ b.2)⟩, Subtype.ext hx⟩
  let S : Subgroup (overK B) := φ.range.comap πB
  have : S.Normal := inferInstanceAs (φ.range.comap πB).Normal
  have hS : S.index ≠ 0 := (φ.range.index_comap_of_surjective hπB).symm ▸ hφ'.index_ne_zero
  have : S.FiniteIndex := ⟨hS⟩
  let πS : S →* φ.range := πB.subgroupComap φ.range
  have hπS : Function.Surjective πS := fun b => by
    obtain ⟨x, hx⟩ := hπB b.1
    exact ⟨⟨x, Subgroup.mem_comap.mpr (hx.symm ▸ b.2)⟩, Subtype.ext hx⟩
  let ψB : elementaryGL R × (Fin r → FreeGroup PUnit.{u + 1}) →* overK B :=
    (splitting g).codRestrict _ fun x => Subgroup.mem_comap.mpr ((hψ x).symm ▸ (φ x.2).2)
  have hψB x : πB (ψB x) = φ x.2 := Subtype.ext (hψ x)
  let ψ : elementaryGL R × (Fin r → FreeGroup PUnit.{u + 1}) →* S :=
    ψB.codRestrict _ fun x => Subgroup.mem_comap.mpr ((hψB x).symm ▸ ⟨x.2, rfl⟩)
  have hE (x : elementaryGL R) : πB (Subgroup.inclusion (elementaryGL_le B) x) = 1 :=
    Subtype.ext (kOneMk_eq_one.mpr x.2)
  let j : elementaryGL R →* S := (Subgroup.inclusion (elementaryGL_le B)).codRestrict _ fun x =>
    Subgroup.mem_comap.mpr ((hE x).symm ▸ one_mem _)
  have he := injective_block (e := pairBlock r) (injective_pair r) 0
  have b₁ (n : ℕ) : Function.Bijective (homologyMap k ψ n) := by
    refine homologyMap_bijective_of_split k (j := j) (π := πS) (φ := φ.rangeRestrict) (ψ := ψ)
      (F := pushE he) ?_ hπS (fun s => ⟨fun h => ?_, ?_⟩) ⟨?_, φ.rangeRestrict_surjective⟩ (fun x => Subtype.ext (hψB x))
      (fun x => Subtype.ext (Subtype.ext (splitting_inl g x))) (fun n => ?_) n
    · exact fun x y h => Subtype.ext (congrArg (fun z : S => z.1.1) h)
    · exact ⟨⟨s.1.1, kOneMk_eq_one.mp (congrArg (fun z : φ.range => (z.1.1 : KOne R)) h)⟩, rfl⟩
    · rintro ⟨x, rfl⟩
      exact Subtype.ext (hE x)
    · exact fun x y h => hφ (congrArg Subtype.val h)
    · rw [homologyMap_pushE]
      exact homologyMap_bijective_of_bijective k _ Function.bijective_id n
  have b₂ (n : ℕ) : Function.Bijective (homologyMap k S.subtype n) := by
    refine homologyMap_subtype_bijective k S (isUnit_natCast_of_rat k hS) (fun x T hT => ?_) n
    obtain ⟨s, hs, H⟩ := exists_elementary_conj_eq x.1 (hT.image fun t : S => t.1.1)
    exact ⟨j ⟨s, hs⟩, fun t ht => Subtype.ext (H _ ⟨t, ht, rfl⟩)⟩
  have b₃ (n : ℕ) : Function.Bijective (homologyMap k (S.subtype.comp ψ) n) := by
    refine (congrArg Function.Bijective (funext fun x => ?_)).mpr ((b₂ n).comp (b₁ n))
    exact homologyMap_comp k ψ S.subtype n x
  have key := bijOn_primitiveHomology k b₃ (primitiveHomology_free_pi k r n)
  rwa [homologyMap_eq_of_conj k ((S.subtype.comp ψ).comp (MonoidHom.inl _ _))
    (Subgroup.inclusion (elementaryGL_le B)) fun T hT => ?_]
  obtain ⟨h, hh, H⟩ := exists_pushGL_conj he (hT.image Subtype.val)
  refine ⟨Subgroup.inclusion (elementaryGL_le B) ⟨h, hh⟩, fun t ht => Subtype.ext ?_⟩
  exact (H t.1 ⟨t, ht, rfl⟩).trans (congrArg (h * · * h⁻¹) (splitting_inl g t).symm)

section Union

variable (R) in
/-- The inverse images of the finitely generated subgroups of `K₁(R)` are directed. -/
theorem directed_overK : Directed (· ≤ ·) fun T : {T : Set (KOne R) // T.Finite} =>
    overK (Subgroup.closure T.1) := (directed_closure (KOne R)).mono_comp _ fun _ _ h => Subgroup.comap_mono h

variable (R) in
/-- They exhaust `GL(R)`. -/
theorem iSup_overK : ⨆ T : {T : Set (KOne R) // T.Finite}, overK (Subgroup.closure T.1) = ⊤ :=
  eq_top_iff.mpr fun g _ => (le_iSup (fun T : {T : Set (KOne R) // T.Finite} =>
    overK (Subgroup.closure T.1)) ⟨{kOneMk g}, Set.finite_singleton _⟩)
      (Subgroup.mem_comap.mpr (Subgroup.subset_closure (Set.mem_singleton _)))

variable (R) in
/-- **The primitive homology of `E(R)` and of `GL(R)`.** For `n ≥ 2` the inclusion induces a bijection from the
primitive classes in `H_n(E(R); k)` to those in `H_n(GL(R); k)`, for every ring `R` and every commutative
semisimple `ℚ`-algebra `k`. -/
theorem bijOn_primitiveHomology_elementary {n : ℕ} (hn : 2 ≤ n) :
    Set.BijOn (homologyMap k (elementaryGL R).subtype n) (primitiveHomology k (elementaryGL R) n)
      (primitiveHomology k (stableGL R) n) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have : Nonempty {T : Set (KOne R) // T.Finite} := ⟨⟨∅, Set.finite_empty⟩⟩
  have fg (T : {T : Set (KOne R) // T.Finite}) : Group.FG (Subgroup.closure T.1) :=
    have : Finite T.1 := T.2
    Group.closure_finite_fg T.1
  refine ⟨fun x hx => map_mem_primitiveHomology k _ hx, fun x hx y hy h => ?_, fun y hy => ?_⟩
  · let T₀ : {T : Set (KOne R) // T.Finite} := ⟨∅, Set.finite_empty⟩
    obtain ⟨T, hT, e⟩ := exists_homologyMap_inclusion_eq_zero k (directed_overK R) (iSup_overK R) (n + 2)
      (i := T₀) (homologyMap k (Subgroup.inclusion (elementaryGL_le _)) (n + 2) (x - y)) (by
        rw [← homologyMap_comp]
        exact (map_sub _ _ _).trans (sub_eq_zero.mpr h))
    have := fg T
    refine (bijOn_primitiveHomology_overK k (Subgroup.closure T.1) n).injOn hx hy (sub_eq_zero.mp ?_)
    rw [← map_sub]
    rw [← homologyMap_comp] at e
    exact e
  · obtain ⟨T, z, hz, rfl⟩ := exists_primitive_homologyMap_eq k (directed_overK R) (iSup_overK R) hy
    have := fg T
    obtain ⟨x, hx, rfl⟩ := (bijOn_primitiveHomology_overK k (Subgroup.closure T.1) n).surjOn hz
    exact ⟨x, hx, homologyMap_comp k (Subgroup.inclusion (elementaryGL_le _)) (overK _).subtype (n + 2) x⟩

variable (R) in
/-- The isomorphism of the primitive parts, for `n ≥ 2`. -/
noncomputable def primitiveHomologyEquiv {n : ℕ} (hn : 2 ≤ n) :
    primitiveHomology k (elementaryGL R) n ≃ₗ[k] primitiveHomology k (stableGL R) n :=
  LinearEquiv.ofBijective ((homologyMap k (elementaryGL R).subtype n).restrict fun _ hx =>
    map_mem_primitiveHomology k _ hx) (bijOn_primitiveHomology_elementary R k hn).bijective

end Union

end KTheory
