import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Induction over open sets, and its stability under fibre bundles

Let `X` be a topological space and `Q` a property of subsets of `X`. Say that `Q` is *glued* when
`Q ∅` holds and `Q A`, `Q B`, `Q (A ∩ B)` imply `Q (A ∪ B)` for open `A`, `B`: this is what a
Mayer–Vietoris sequence gives. The space `X` *has open induction* (`OpenInduction X`) when every
glued property that holds for all small contractible open sets holds for `X`. Small means: inside
some open neighbourhood `U x` of `x`, for each point `x`.

* `OpenInduction.of_refinement`: a space whose open covers are refined by finite covers, closed
  under intersection, with contractible or empty members has open induction. Triangulated compact
  spaces are examples (`MathlibExt.FibreEulerTower.openInduction_gtri`, in the archimedean layer).
* `OpenInduction.of_bundle`: **the total space of a fibre bundle has open induction when the base
  and the fibre do.** There is no condition on the monodromy, and the total space is not
  triangulated.

**Why the bundle statement holds.** Let `p : E → B` be the bundle and `Q` a glued property on `E`.
Then `W ↦ Q (p⁻¹ W)` is a glued property on `B`, so it is enough to prove `Q (p⁻¹ W)` for the
contractible open `W` in some neighbourhood of a given point `x`. Take a trivialisation over
`U ∋ x`, and for `T ⊆ F` write `U × T` for the corresponding part of `E`. The property of `T`

  "there is a neighbourhood `O` of `x` with `Q (W × T)` for all contractible open `W ⊆ O`"

is glued on the fibre `F`, because two neighbourhoods of `x` can be intersected. It holds for small
contractible `T`, because `W × T` is then a small contractible open set of `E`. So open induction on
the fibre gives it for `T = F`, which is the claim at `x`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt

open Set Topology

/-- Every property of subsets that holds for `∅`, passes from open `A`, `B`, `A ∩ B` to `A ∪ B`, and
holds for all small contractible open sets, holds for the whole space. -/
def OpenInduction (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ Q : Set X → Prop, Q ∅ →
    (∀ A B, IsOpen A → IsOpen B → Q A → Q B → Q (A ∩ B) → Q (A ∪ B)) →
    (∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ W ⊆ U, IsOpen W → ContractibleSpace W → Q W) → Q univ

namespace OpenInduction

variable {X Y E B F : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E]
  [TopologicalSpace B] [TopologicalSpace F]

/-- A glued property that holds on a family of open sets closed under intersection holds on the
finite unions of its members. -/
theorem biUnion_mem {Q : Set X → Prop} (h0 : Q ∅)
    (hglue : ∀ A B, IsOpen A → IsOpen B → Q A → Q B → Q (A ∩ B) → Q (A ∪ B))
    {𝒢 : Set (Set X)} (hopen : ∀ W ∈ 𝒢, IsOpen W) (hinter : ∀ W ∈ 𝒢, ∀ W' ∈ 𝒢, W ∩ W' ∈ 𝒢)
    (hQ : ∀ W ∈ 𝒢, Q W) {ι : Type*} [DecidableEq ι] (s : Finset ι) :
    ∀ W : ι → Set X, (∀ i ∈ s, W i ∈ 𝒢) → Q (⋃ i ∈ s, W i) := by
  induction s using Finset.induction_on with
  | empty =>
    intro W _
    rwa [show (⋃ i ∈ (∅ : Finset ι), W i) = ∅ by simp]
  | insert j s _ ih =>
    intro W hW
    have hj := hW j (Finset.mem_insert_self j s)
    have hs : ∀ i ∈ s, W i ∈ 𝒢 := fun i hi => hW i (Finset.mem_insert_of_mem hi)
    rw [Finset.set_biUnion_insert]
    refine hglue _ _ (hopen _ hj) (isOpen_biUnion fun i hi => hopen _ (hs i hi)) (hQ _ hj)
      (ih W hs) ?_
    rw [inter_iUnion₂]
    exact ih (fun i => W j ∩ W i) fun i hi => hinter _ hj _ (hs i hi)

/-- A space has open induction when each open cover is refined by a finite cover from a family of
open sets that is closed under intersection and has contractible or empty members. -/
theorem of_refinement
    (h : ∀ U : X → Set X, (∀ x, IsOpen (U x) ∧ x ∈ U x) → ∃ 𝒢 : Set (Set X),
      (∀ W ∈ 𝒢, IsOpen W) ∧ (∀ W ∈ 𝒢, ∀ W' ∈ 𝒢, W ∩ W' ∈ 𝒢) ∧
      (∀ W ∈ 𝒢, W = ∅ ∨ ContractibleSpace W ∧ ∃ x, W ⊆ U x) ∧
      ∃ (n : ℕ) (W : Fin n → Set X), (∀ i, W i ∈ 𝒢) ∧ ⋃ i, W i = univ) :
    OpenInduction X := by
  intro Q h0 hglue hloc
  choose U hUo hxU hU using hloc
  obtain ⟨𝒢, hopen, hinter, hc, n, W, hW, hcov⟩ := h U fun x => ⟨hUo x, hxU x⟩
  have hQ : ∀ W ∈ 𝒢, Q W := fun W hW => by
    rcases hc W hW with rfl | ⟨h1, x, hx⟩
    · exact h0
    · exact hU x W hx (hopen W hW) h1
  have := biUnion_mem h0 hglue hopen hinter hQ Finset.univ W fun i _ => hW i
  rwa [show (⋃ i ∈ (Finset.univ : Finset (Fin n)), W i) = univ by simpa using hcov] at this

/-- Open induction is invariant under homeomorphism. -/
theorem of_homeomorph (e : X ≃ₜ Y) (h : OpenInduction X) : OpenInduction Y := by
  intro Q h0 hglue hloc
  have key := h (fun A => Q (e.symm ⁻¹' A)) (by simpa using h0)
    (fun A B hA hB a b c => by
      change Q (e.symm ⁻¹' (A ∪ B))
      rw [preimage_union]
      exact hglue _ _ (hA.preimage e.symm.continuous) (hB.preimage e.symm.continuous) a b
        (by rwa [← preimage_inter]))
    (fun x => by
      obtain ⟨U, hU, hxU, h⟩ := hloc (e x)
      refine ⟨e ⁻¹' U, hU.preimage e.continuous, hxU, fun W hW hWo hWc => ?_⟩
      refine h _ (fun y hy => by simpa using hW hy) (hWo.preimage e.symm.continuous) ?_
      rw [← e.image_eq_preimage]
      exact (e.image W).symm.contractibleSpace)
  simpa using key

/-- The part of the total space over `W` whose fibre coordinate is in `T` is `W × T`. -/
def box (p : C(E, B)) {U W : Set B} (hWU : W ⊆ U) (e : p ⁻¹' U ≃ₜ U × F)
    (he : ∀ z, ((e z).1 : B) = p z) (T : Set F) :
    ↥(p ⁻¹' W ∩ {z | ∃ h : p z ∈ U, (e ⟨z, h⟩).2 ∈ T}) ≃ₜ W × T where
  toFun z := (⟨p z, z.2.1⟩, ⟨(e ⟨z, hWU z.2.1⟩).2, z.2.2.2⟩)
  invFun wf := ⟨(e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2)).1, by
    have h := he (e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2))
    rw [Homeomorph.apply_symm_apply] at h
    refine ⟨show p _ ∈ W from h ▸ wf.1.2, (e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2)).2, ?_⟩
    rw [Subtype.coe_eta, Homeomorph.apply_symm_apply]
    exact wf.2.2⟩
  left_inv z := by
    have h : e ⟨z, hWU z.2.1⟩ = (⟨p z, hWU z.2.1⟩, (e ⟨z, hWU z.2.1⟩).2) :=
      Prod.ext (Subtype.ext (he _)) rfl
    apply Subtype.ext
    change (e.symm (⟨p z, hWU z.2.1⟩, (e ⟨z, hWU z.2.1⟩).2)).1 = z.1
    rw [← h, Homeomorph.symm_apply_apply]
  right_inv wf := by
    have h := he (e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2))
    rw [Homeomorph.apply_symm_apply] at h
    refine Prod.ext (Subtype.ext h.symm) (Subtype.ext ?_)
    change (e ⟨(e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2)).1, _⟩).2 = wf.2
    rw [Subtype.coe_eta, Homeomorph.apply_symm_apply]
  continuous_toFun := by
    refine Continuous.prodMk ((p.continuous.comp continuous_subtype_val).subtype_mk _) ?_
    exact (continuous_snd.comp (e.continuous.comp (continuous_subtype_val.subtype_mk _))).subtype_mk _
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_subtype_val.comp (e.symm.continuous.comp ?_)) _
    exact Continuous.prodMk ((continuous_subtype_val.comp continuous_fst).subtype_mk _)
      (continuous_subtype_val.comp continuous_snd)

/-- **The total space of a fibre bundle has open induction when the base and the fibre do.** -/
theorem of_bundle (hB : OpenInduction B) (hF : OpenInduction F) (p : C(E, B))
    (hloc : ∀ x : B, ∃ U : Set B, IsOpen U ∧ x ∈ U ∧
      ∃ e : p ⁻¹' U ≃ₜ U × F, ∀ z, ((e z).1 : B) = p z) : OpenInduction E := by
  intro Q h0 hglue hQ
  have key := hB (fun W => Q (p ⁻¹' W)) (by simpa using h0) (fun A B hA hB a b c => by
    change Q (p ⁻¹' (A ∪ B))
    rw [preimage_union]
    exact hglue _ _ (hA.preimage p.continuous) (hB.preimage p.continuous) a b
      (by rwa [← preimage_inter])) ?_
  · simpa using key
  intro x
  obtain ⟨U, hUo, hxU, e, he⟩ := hloc x
  let D : Set F → Set E := fun T => {z | ∃ h : p z ∈ U, (e ⟨z, h⟩).2 ∈ T}
  have hD : ∀ T, IsOpen T → IsOpen (D T) := fun T hT => by
    have h1 : D T = Subtype.val '' ((fun z => (e z).2) ⁻¹' T) := by
      ext z
      constructor
      · rintro ⟨h, hz⟩; exact ⟨⟨z, h⟩, hz, rfl⟩
      · rintro ⟨z, hz, rfl⟩; exact ⟨z.2, hz⟩
    rw [h1]
    exact (hUo.preimage p.continuous).isOpenMap_subtype_val _
      (hT.preimage (continuous_snd.comp e.continuous))
  have hfib := hF (fun T => ∃ O, IsOpen O ∧ x ∈ O ∧ O ⊆ U ∧
      ∀ W ⊆ O, IsOpen W → ContractibleSpace W → Q (p ⁻¹' W ∩ D T)) ?_ ?_ ?_
  · obtain ⟨O, hO, hxO, hOU, h⟩ := hfib
    refine ⟨O, hO, hxO, fun W hW hWo hWc => ?_⟩
    have h1 : p ⁻¹' W ∩ D univ = p ⁻¹' W :=
      inter_eq_left.2 fun z hz => ⟨hOU (hW hz), mem_univ _⟩
    change Q (p ⁻¹' W)
    exact h1 ▸ h W hW hWo hWc
  · refine ⟨U, hUo, hxU, Subset.rfl, fun W _ _ _ => ?_⟩
    have h1 : p ⁻¹' W ∩ D ∅ = ∅ := by
      ext z
      constructor
      · rintro ⟨-, _, hz⟩; exact hz.elim
      · exact fun hz => hz.elim
    rwa [h1]
  · rintro S T hS hT ⟨O, hO, hxO, hOU, h⟩ ⟨O', hO', hxO', -, h'⟩ ⟨O'', hO'', hxO'', -, h''⟩
    refine ⟨O ∩ (O' ∩ O''), hO.inter (hO'.inter hO''), ⟨hxO, hxO', hxO''⟩,
      fun _ hy => hOU hy.1, fun W hW hWo hWc => ?_⟩
    have h1 : p ⁻¹' W ∩ D (S ∪ T) = (p ⁻¹' W ∩ D S) ∪ (p ⁻¹' W ∩ D T) := by
      rw [← inter_union_distrib_left]
      congr 1
      ext z
      constructor
      · rintro ⟨h, hz | hz⟩
        · exact Or.inl ⟨h, hz⟩
        · exact Or.inr ⟨h, hz⟩
      · rintro (⟨h, hz⟩ | ⟨h, hz⟩)
        · exact ⟨h, Or.inl hz⟩
        · exact ⟨h, Or.inr hz⟩
    have h2 : (p ⁻¹' W ∩ D S) ∩ (p ⁻¹' W ∩ D T) = p ⁻¹' W ∩ D (S ∩ T) := by
      rw [← inter_inter_distrib_left]
      congr 1
      ext z
      constructor
      · rintro ⟨⟨h, hz⟩, _, hz'⟩; exact ⟨h, hz, hz'⟩
      · rintro ⟨h, hz, hz'⟩; exact ⟨⟨h, hz⟩, h, hz'⟩
    have hWp := hWo.preimage p.continuous
    rw [h1]
    exact hglue _ _ (hWp.inter (hD S hS)) (hWp.inter (hD T hT))
      (h W (fun _ hy => (hW hy).1) hWo hWc) (h' W (fun _ hy => (hW hy).2.1) hWo hWc)
      (h2 ▸ h'' W (fun _ hy => (hW hy).2.2) hWo hWc)
  · intro y
    obtain ⟨N, hN, hzN, hNQ⟩ := hQ (e.symm (⟨x, hxU⟩, y)).1
    have hM : IsOpen {uf : U × F | (e.symm uf).1 ∈ N} :=
      hN.preimage (continuous_subtype_val.comp e.symm.continuous)
    obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 hM ⟨x, hxU⟩ y hzN
    refine ⟨v, hv, hyv, fun T hT hTo hTc => ⟨Subtype.val '' u, hUo.isOpenMap_subtype_val _ hu,
      ⟨_, hxu, rfl⟩, by rintro _ ⟨w, -, rfl⟩; exact w.2, fun W hW hWo hWc => ?_⟩⟩
    have hWU : W ⊆ U := fun w hw => by obtain ⟨w, -, rfl⟩ := hW hw; exact w.2
    refine hNQ _ ?_ ((hWo.preimage p.continuous).inter (hD T hTo)) ?_
    · rintro z ⟨hzW, hzU, hzT⟩
      have h1 : e ⟨z, hzU⟩ ∈ u ×ˢ v := by
        refine ⟨?_, hT hzT⟩
        obtain ⟨w, hw, hwz⟩ := hW hzW
        rwa [show (e ⟨z, hzU⟩).1 = w from Subtype.ext ((he _).trans hwz.symm)]
      have h2 := huv h1
      rwa [mem_setOf_eq, Homeomorph.symm_apply_apply] at h2
    · obtain ⟨eW⟩ := ContractibleSpace.hequiv_unit W
      obtain ⟨eT⟩ := ContractibleSpace.hequiv_unit T
      exact ((box p hWU e he T).toHomotopyEquiv.trans (eW.prodCongr eT)).contractibleSpace

end OpenInduction

end MathlibExt

end
