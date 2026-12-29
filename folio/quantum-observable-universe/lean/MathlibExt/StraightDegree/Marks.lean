import MathlibExt.StraightDegree.Geometry
import QOU.Transcendental.MathlibExt.StraightDegree.IsOpenDegree

/-!
# Marking simplices and symmetries

Let `Y` have a geometry of dimension `m + 1` and let `p : Y → M`.

* A *marking simplex* at `y ∈ M` (`Geom.Marks`) is a straight simplex of `Y` of degree `1` at a
  point `x` over `y`, that lies with its hull in an open set on which `p` is injective. Its image
  is a relative cycle of `(M, M ∖ y)`, with class `Geom.Marks.cls`. The same simplex marks all
  points near `y` (`Geom.Marks.exists_nhds`).
* A *symmetry of the degree* (`Geom.DegSym`) is a homeomorphism `f` of `Y` with `deg (f v) (f y) =
  deg v y`. It maps the faces of a nondegenerate simplex to the faces of its image
  (`Geom.DegSym.hull_face`), and marking simplices to marking simplices (`Geom.Marks.trans`).

**Why a symmetry maps faces to faces.** A point of the hull lies on the face opposite to `vⱼ`
exactly when replacing `vⱼ` by the point makes the tuple degenerate, and a tuple is degenerate
exactly when its degree vanishes everywhere.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set MathlibExt.OrderedConeCocycle MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.CycleClass

/-- A symmetry of the degree. -/
def Geom.DegSym {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] (g : Geom d V Y) (f : Y ≃ₜ Y) : Prop :=
  ∀ v y, g.dg (f ∘ v) (f y) = g.dg v y

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y}

/-- The inverse of a symmetry is a symmetry. -/
theorem Geom.DegSym.symm {f : Y ≃ₜ Y} (hf : g.DegSym f) : g.DegSym f.symm := fun v y => by
  rw [← hf]
  congr 1
  · funext i; simp
  · simp

/-- A tuple is degenerate exactly when its degree vanishes everywhere. -/
theorem Geom.vol_eq_zero_iff (v : Fin (m + 2) → Y) :
    g.ω (g.L ∘ v) = 0 ↔ ∀ y, g.dg v y = 0 :=
  ⟨fun h y => by rw [Geom.dg, deg_of_apply_eq_zero h]; rfl,
    fun h => (apply_eq_zero_iff _).2 (h (v 0))⟩

theorem Geom.DegSym.vol_eq_zero_iff {f : Y ≃ₜ Y} (hf : g.DegSym f) (w : Fin (m + 2) → Y) :
    g.ω (g.L ∘ (f ∘ w)) = 0 ↔ g.ω (g.L ∘ w) = 0 := by
  rw [Geom.vol_eq_zero_iff, Geom.vol_eq_zero_iff, f.surjective.forall]
  exact forall_congr' fun y => by rw [hf]

/-- **A symmetry maps the faces of a nondegenerate simplex to the faces of its image.** -/
theorem Geom.DegSym.hull_face {f : Y ≃ₜ Y} (hf : g.DegSym f) {v : Fin (m + 2) → Y}
    (hD : g.ω (g.L ∘ v) ≠ 0) {j : Fin (m + 2)} {y : Y} (hy : y ∈ g.hull (v ∘ j.succAbove)) :
    f y ∈ g.hull ((f ∘ v) ∘ j.succAbove) := by
  have hD' : g.ω (g.L ∘ (f ∘ v)) ≠ 0 := (hf.vol_eq_zero_iff v).not.2 hD
  have hin : f y ∈ g.hull (f ∘ v) := by
    by_contra hn
    have h1 : g.dg (f ∘ v) (f y) = 0 := deg_of_notMem hn
    exact deg_ne_zero hD (Geom.hull_face v j hy) ((hf v y).symm.trans h1)
  have hu : ∀ (w : Fin (m + 2) → Y) (z : Y),
      Function.update (g.L ∘ w) j (g.L z) = g.L ∘ Function.update w j z := fun w z =>
    (Function.comp_update g.L w j z).symm
  have h2 : coord g.ω (g.L ∘ v) (g.L y) j = 0 := coord_face g.ω (X := g.L ∘ v) hy
  refine mem_cone_face g.top hD' hin ?_
  rw [coord, hu] at h2 ⊢
  rw [← Function.comp_update, hf.vol_eq_zero_iff]
  exact h2

variable {M : Type} [TopologicalSpace M] {p : C(Y, M)}

/-- A small positively oriented straight simplex `τ` of `Y` around a point `x` over `y`: its image
in `M` represents the orientation of `M` at `y`. -/
structure Geom.Marks (g : Geom (m + 1) V Y) (p : C(Y, M)) (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) :
    Prop where
  straight : g.FaceStraight τ
  map_eq : p x = y
  nbhd : ∃ U : Set Y, IsOpen U ∧ InjOn p U ∧ range τ ⊆ U ∧ g.hull (vts τ) ⊆ U
  off : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)
  pos : g.dg (vts τ) x = 1

variable {y : M} {τ : C(Δ (m + 1), Y)} {x : Y}

theorem Geom.Marks.inj (H : g.Marks p y τ x) : InjOn p (g.hull (vts τ)) := by
  obtain ⟨U, _, hU, _, h⟩ := H.nbhd
  exact hU.mono h

theorem Geom.Marks.mem_hull (H : g.Marks p y τ x) : x ∈ g.hull (vts τ) :=
  by_contra fun hn => zero_ne_one ((Geom.dg_eq_zero hn).symm.trans H.pos)

theorem Geom.Marks.vol_ne_zero (H : g.Marks p y τ x) : g.ω (g.L ∘ vts τ) ≠ 0 :=
  fun h => zero_ne_one (((g.vol_eq_zero_iff _).1 h x).symm.trans H.pos)

/-- The image in `M` of a marking simplex is a relative cycle at `y`. -/
theorem Geom.Marks.mem_cyc {k : Type} [CommRing k] (H : g.Marks p y τ x) :
    sg k (p.comp τ) ∈ relCyc (onSetCpx k (inS ({y}ᶜ : Set M))) m := by
  show sbd m (sg k (p.comp τ)) ∈ (onSetCpx k (inS ({y}ᶜ : Set M))).N m
  rw [show sbd m (sg k (p.comp τ)) = _ from sbd_single (A := singular M) m (p.comp τ)]
  refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨(), ?_⟩)
  rintro _ ⟨t, rfl⟩ hy
  have h1 := H.straight j t
  have h2 : p (τ (lin (fv m j) t)) = p x :=
    (show p (τ (lin (fv m j) t)) = y from hy).trans H.map_eq.symm
  rw [H.inj (Geom.hull_face _ _ h1) H.mem_hull h2] at h1
  exact H.off j h1

/-- The class of the marking simplex in `H(M, M ∖ y)`. -/
def Geom.Marks.cls {k : Type} [CommRing k] (H : g.Marks p y τ x) : relHS k M {y}ᶜ (m + 1) :=
  relCls _ m ⟨_, H.mem_cyc (k := k)⟩

/-- The image of a marking simplex under a symmetry over `M` is a marking simplex. -/
theorem Geom.Marks.trans (H : g.Marks p y τ x) {f : Y ≃ₜ Y}
    (hf : g.DegSym f) (hpf : ∀ z, p (f z) = p z) : g.Marks p y ((f : C(Y, Y)).comp τ) (f x) where
  straight j t := hf.hull_face H.vol_ne_zero (H.straight j t)
  map_eq := (hpf x).trans H.map_eq
  nbhd := by
    obtain ⟨U, hU, hi, hτU, hvU⟩ := H.nbhd
    refine ⟨f '' U, f.isOpenMap _ hU, ?_, ?_, fun z hz => ?_⟩
    · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ h
      rw [hpf, hpf] at h
      rw [hi ha hb h]
    · rintro _ ⟨t, rfl⟩; exact ⟨τ t, hτU ⟨t, rfl⟩, rfl⟩
    · refine ⟨f.symm z, hvU ?_, f.apply_symm_apply z⟩
      by_contra hn
      have h1 : g.dg (vts τ) (f.symm z) = 0 := deg_of_notMem hn
      have h2 := hf (vts τ) (f.symm z)
      rw [h1, f.apply_symm_apply, Geom.dg] at h2
      exact deg_ne_zero ((hf.vol_eq_zero_iff _).not.2 H.vol_ne_zero) hz h2
  off j hj := by
    have h1 := hf.symm.hull_face (v := f ∘ vts τ) ((hf.vol_eq_zero_iff _).not.2 H.vol_ne_zero) hj
    refine H.off j ?_
    convert h1 using 2
    · funext i; simp
    · simp
  pos := (hf _ _).trans H.pos

/-- Near a marked point, all points are marked by the same simplex. -/
theorem Geom.Marks.exists_nhds {k : Type} [CommRing k] (hp : IsLocalHomeomorph p)
    (H : g.Marks p y τ x) : ∃ B : Set M, IsOpen B ∧ y ∈ B ∧ (∀ z ∈ B, ∃ x', g.Marks p z τ x') ∧
      sg k (p.comp τ) ∈ relCyc (onSetCpx k (inS Bᶜ)) m := by
  obtain ⟨U, hU, hi, hτU, hvU⟩ := H.nbhd
  let V := {x | (∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)) ∧ g.dg (vts τ) x = 1}
  refine ⟨p '' (U ∩ V), hp.isOpenMap _ (hU.inter (Geom.isOpen_dg H.vol_ne_zero 1)),
    ⟨x, ⟨hvU H.mem_hull, H.off, H.pos⟩, H.map_eq⟩, ?_, ?_⟩
  · rintro _ ⟨x', ⟨_, h1, h2⟩, rfl⟩
    exact ⟨x', H.straight, rfl, ⟨U, hU, hi, hτU, hvU⟩, h1, h2⟩
  · show sbd m (sg k (p.comp τ)) ∈ (onSetCpx k (inS (p '' (U ∩ V))ᶜ)).N m
    rw [show sbd m (sg k (p.comp τ)) = _ from sbd_single (A := singular M) m (p.comp τ)]
    refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨(), ?_⟩)
    rintro _ ⟨t, rfl⟩ ⟨x', ⟨hx', h1, _⟩, hy⟩
    have h2 := H.straight j t
    have h3 : x' = τ (lin (fv m j) t) := hi hx' (hτU ⟨_, rfl⟩) hy
    exact h1 j (h3 ▸ h2)

end MathlibExt.StraightDegree
