-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.MoveAlong

set_option autoImplicit false

/-!
# Moving one part of the boundary of a surface

Let a surface have the boundary `K`, and let `M` be a link made of some components of `K`. A Δ-move of `M` alone may cross
the rest of `K`. The push of the whole space that realizes the move carries the rest of `K`, and the surface, with it.

* `PolygonalLink.exists_part` : edges of a link that close up are the edges of a link,
* `SeifertSurface.BoundsPart L M χ` : a link of the type of `L` bounds a connected surface of Euler characteristic `χ`, and a part of this
  link subdivides `M`,
* `SeifertSurface.boundsPart_iff_of_deltaEquiv` : **this depends only on the type of `M`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- **Edges of a link that close up are the edges of a link.** -/
theorem PolygonalLink.exists_part {K : PolygonalLink ℝ (Fin 3 → ℝ)} {P : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hP : P ⊆ K.dedges)
    (h : ∀ e ∈ P, ∃ q, (e.2, q) ∈ P) : ∃ M : PolygonalLink ℝ (Fin 3 → ℝ), M.dedges = P := by
  haveI : Finite P := K.dedges_finite.subset hP
  choose q hq using h
  let f : P → P := fun e => ⟨_, hq e.1 e.2⟩
  have hf : Function.Injective f := fun e e' h => by
    have h2 : e.1.2 = e'.1.2 := congrArg (fun x : P => x.1.1) h
    exact Subtype.ext (Prod.ext (dedges_snd_unique (hP e.2) (h2 ▸ hP e'.2)) h2)
  have h : EdgeSystem ℝ (fun e : P => e.1.1) fun e : P => e.1.2 := by
    refine ⟨fun i j u u' hu hu' e => ?_, fun i => ⟨f i, rfl⟩, fun i => ?_⟩
    · obtain ⟨h3, h4⟩ := K.edgeSystem.inj ⟨i.1, hP i.2⟩ ⟨j.1, hP j.2⟩ u u' hu hu' e
      exact ⟨Subtype.ext (congrArg (fun x : K.dedges => x.1) h3), h4⟩
    · obtain ⟨j, rfl⟩ := Finite.surjective_of_injective hf i
      exact ⟨j, rfl⟩
  obtain ⟨M, hM⟩ := h.exists_link
  refine ⟨M, hM.trans ?_⟩
  ext e
  exact ⟨by rintro ⟨i, rfl⟩; exact i.2, fun he => ⟨⟨e, he⟩, rfl⟩⟩

/-- A point of a link lies on one of its half-open edges. -/
lemma dedge_unique {K : PolygonalLink ℝ (Fin 3 → ℝ)} {a b a' b' : Fin 3 → ℝ} (h : (a, b) ∈ K.dedges) (h' : (a', b') ∈ K.dedges)
    {τ τ' : ℝ} (h0 : 0 ≤ τ) (h1 : τ < 1) (h0' : 0 ≤ τ') (h1' : τ' < 1) (e : pt a b τ = pt a' b' τ') : (a, b) = (a', b') := by
  have e' : (1 - τ) • a + τ • b = (1 - τ') • a' + τ' • b' := by
    have : ∀ (a b : Fin 3 → ℝ) (τ : ℝ), (1 - τ) • a + τ • b = pt a b τ := fun a b τ => by unfold pt; module
    rw [this, this, e]
  exact congrArg Subtype.val (K.edgeSystem.inj ⟨_, h⟩ ⟨_, h'⟩ τ τ' ⟨h0, h1⟩ ⟨h0', h1'⟩ e').1

/-- **The part of a subdivision that subdivides a part.** -/
theorem SubdividedBy.exists_part {K K₁ M : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy K K₁) (hM : M.dedges ⊆ K.dedges) :
    ∃ M₁ : PolygonalLink ℝ (Fin 3 → ℝ), M₁.dedges ⊆ K₁.dedges ∧ SubdividedBy M M₁ := by
  obtain ⟨M₁, hM₁⟩ := K₁.exists_part (P := {e ∈ K₁.dedges | ∃ a b, (a, b) ∈ M.dedges ∧ ∃ τ τ', 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧
    e.1 = pt a b τ ∧ e.2 = pt a b τ'}) (fun e he => he.1) (by
      rintro ⟨x, y⟩ ⟨he, a, b, hab, τ, τ', t0, t1, t2, e1, e2⟩
      obtain ⟨z, hz⟩ := exists_next he
      refine ⟨z, hz, ?_⟩
      obtain ⟨a', b', hab', κ, κ', k0, k1, k2, e3, e4⟩ := h.edge _ hz
      refine ⟨a', b', ?_, κ, κ', k0, k1, k2, e3, e4⟩
      rcases t2.lt_or_eq with t2 | rfl
      · rw [← dedge_unique (hM hab) hab' (t0.trans t1.le) t2 k0 (k1.trans_le k2) (e2.symm.trans e3)]; exact hab
      · obtain ⟨c, hc⟩ := exists_next hab
        rw [← dedge_unique (hM hc) hab' le_rfl one_pos k0 (k1.trans_le k2) (by rw [pt_zero, ← e3]; exact (e2.trans pt_one).symm)]; exact hc)
  refine ⟨M₁, fun e he => (show e ∈ {e | _} from hM₁ ▸ he).1, fun e he => ?_, fun e he => (show e ∈ {e | _} from hM₁ ▸ he).2⟩
  obtain ⟨q, hq⟩ := h.vtx e (hM he)
  refine ⟨q, ?_⟩
  rw [hM₁]
  obtain ⟨a', b', hab', κ, κ', k0, k1, k2, e3, e4⟩ := h.edge _ hq
  refine ⟨hq, a', b', ?_, κ, κ', k0, k1, k2, e3, e4⟩
  rw [← dedge_unique (hM he) hab' le_rfl one_pos k0 (k1.trans_le k2) (by rw [pt_zero]; exact e3)]; exact he

namespace SeifertSurface

variable {L M M' : PolygonalLink ℝ (Fin 3 → ℝ)} {a b c : Fin 3 → ℝ}

/-- A link of the type of `L` bounds a connected surface of Euler characteristic `χ`, and a part of this link subdivides `M`. -/
def BoundsPart (L M : PolygonalLink ℝ (Fin 3 → ℝ)) (χ : ℤ) : Prop :=
  ∃ (K : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface K) (M₁ : PolygonalLink ℝ (Fin 3 → ℝ)), DeltaEquiv L K ∧ S.Simple ∧
    S.Connected ∧ S.euler = χ ∧ M₁.dedges ⊆ K.dedges ∧ SubdividedBy M M₁

/-- The image of a part under a push. -/
lemma exists_part_image {K K' M : PolygonalLink ℝ (Fin 3 → ℝ)} {g : (Fin 3 → ℝ) → Fin 3 → ℝ} (h : K'.dedges = Prod.map g g '' K.dedges)
    (hM : M.dedges ⊆ K.dedges) : ∃ M' : PolygonalLink ℝ (Fin 3 → ℝ), M'.dedges ⊆ K'.dedges ∧ M'.dedges = Prod.map g g '' M.dedges := by
  obtain ⟨M', hM'⟩ := K'.exists_part (P := Prod.map g g '' M.dedges) (h ▸ image_mono hM) (by
    rintro _ ⟨e, he, rfl⟩
    obtain ⟨q, hq⟩ := exists_next he
    exact ⟨g q, _, hq, rfl⟩)
  exact ⟨M', hM' ▸ h ▸ image_mono hM, hM'⟩

theorem boundsPart_forward (h : IsDelta M M' a b c) {χ : ℤ} : BoundsPart L M χ → BoundsPart L M' χ := by
  rintro ⟨K, S, M₁, hL, hs, hc, rfl, hsub, hM⟩
  rcases frame_or h with hF | ⟨r, r0, r1, rfl⟩
  · obtain ⟨C⟩ := exists_coords hF
    obtain ⟨N₀, hN₀⟩ := h.exists_outside C
    set N := max 1 N₀
    have hN : 1 ≤ N := le_max_left _ _
    obtain ⟨K₁, S₁, K₂, S₂, r₁, h1, h2, h3, h4, h5, h6⟩ :=
      S.exists_push (Coords.up_slope (C := C) hN) hs (Set.finite_singleton (pt a b (1 / 2)))
    obtain ⟨M₂, hsub₂, hM₂⟩ := r₁.sub.exists_part hsub
    obtain ⟨M₃, hsub₃, hM₃⟩ := exists_part_image h2 hsub₂
    exact ⟨K₂, S₂, M₃, (hL.trans _ _ _ r₁.delta).trans _ _ _ h6, h3, h4 (r₁.conn hc), h5.trans r₁.euler, hsub₃,
      h.subdivided_up (hN₀ N (le_max_right _ _)) (hM.trans hM₂) (fun f hf => h1 f (S₁.dedges_subset_pdir (hsub₂ hf)) _ rfl) hM₃⟩
  · obtain ⟨K₁, S₁, r₁, h1, -⟩ := S.exists_vertices (Set.finite_singleton (pt a b r)) hs
    obtain ⟨M₂, hsub₂, hM₂⟩ := r₁.sub.exists_part hsub
    exact ⟨K₁, S₁, M₂, hL.trans _ _ _ r₁.delta, r₁.simple, r₁.conn hc, r₁.euler, hsub₂,
      h.subdivided_vertex r0 r1 (hM.trans hM₂) fun f hf => h1 f (S₁.dedges_subset_pdir (hsub₂ hf)) _ rfl⟩

theorem boundsPart_backward (h : IsDelta M M' a b c) {χ : ℤ} : BoundsPart L M' χ → BoundsPart L M χ := by
  rintro ⟨K, S, M₁, hL, hs, hc, rfl, hsub, hM⟩
  rcases frame_or h with hF | ⟨r, r0, r1, rfl⟩
  · obtain ⟨C⟩ := exists_coords hF
    obtain ⟨N₀, hN₀⟩ := h.exists_outside C
    set N := max 1 N₀
    have hN : 1 ≤ N := le_max_left _ _
    obtain ⟨K₁, S₁, K₂, S₂, r₁, h1, h2, h3, h4, h5, h6⟩ := S.exists_push (Coords.down_slope (C := C) hN) hs Set.finite_empty
    obtain ⟨M₂, hsub₂, hM₂⟩ := r₁.sub.exists_part hsub
    obtain ⟨M₃, hsub₃, hM₃⟩ := exists_part_image h2 hsub₂
    exact ⟨K₂, S₂, M₃, (hL.trans _ _ _ r₁.delta).trans _ _ _ h6, h3, h4 (r₁.conn hc), h5.trans r₁.euler, hsub₃,
      h.subdivided_down hN (hN₀ N (le_max_right _ _)) (hM.trans hM₂) hM₃⟩
  · exact ⟨K, S, M₁, hL, hs, hc, rfl, hsub, (h.subdividedBy r0 r1).trans hM⟩

/-- **The surface follows the motion of a part of its boundary.** -/
theorem boundsPart_iff_of_deltaEquiv (h : DeltaEquiv M M') {χ : ℤ} : BoundsPart L M χ ↔ BoundsPart L M' χ := by
  have cg : ∀ {M M' : PolygonalLink ℝ (Fin 3 → ℝ)}, M.dedges = M'.dedges → BoundsPart L M χ → BoundsPart L M' χ := by
    rintro M M' e ⟨K, S, M₁, hL, hs, hc, hχ, hsub, hM⟩
    exact ⟨K, S, M₁, hL, hs, hc, hχ, hsub, fun f hf => hM.vtx f (e ▸ hf), fun f hf => by
      obtain ⟨a, b, hab, r⟩ := hM.edge f hf
      exact ⟨a, b, e ▸ hab, r⟩⟩
  have h' : Relation.EqvGen Move M M' := h
  clear h
  induction h' with
  | rel M M' h =>
    rcases h.dedges with h | ⟨a, b, c, h⟩
    · exact ⟨cg h.symm, cg h⟩
    · exact ⟨boundsPart_forward h, boundsPart_backward h⟩
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

end SeifertSurface

end QOU.MathlibExt.PL
