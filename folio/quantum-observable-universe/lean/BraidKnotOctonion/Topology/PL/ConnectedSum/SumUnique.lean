/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.AffineIsotopy
import BraidKnotOctonion.Topology.PL.ConnectedSum.ArcFromSplit

set_option autoImplicit false

/-!
# The connected sum along two marked edges is unique

A plane that splits `M` into `M₁` and `M₂` marks the edge `(q, p)` of `M₁` and the edge `(p, q)` of
`M₂` (`SplitAt`). In dimension three the link type of `M` depends only on the two marked links.

* `HostEquiv N a b N' a' b'` : the edge `(a, b)` of `N` and the edge `(a', b')` of `N'` carry the same
  arcs. It holds along Δ-replacements that take one edge to the other, between two edges of one
  component, and for affine maps of positive determinant.
* `SplitAt.unique` : **if the marked summands agree in this sense, the two links are Δ-equivalent.**

The proof goes through the link with the lower part of `M` and the upper part of `M'`. It has a
summand in common with each of the two.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink Module

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## Edges that carry the same arcs -/

/-- **The edge `(a, b)` of `N` and the edge `(a', b')` of `N'` carry the same arcs.** -/
def HostEquiv (N : PolygonalLink ℝ E) (a b : E) (N' : PolygonalLink ℝ E) (a' b' : E) : Prop :=
  ∀ (M : PolygonalLink ℝ E) (P : ArcClass E), ∀ z ∈ openSegment ℝ a b, ∀ z' ∈ openSegment ℝ a' b',
    (Carries M P N.dedges a b z ↔ Carries M P N'.dedges a' b' z')

namespace HostEquiv

variable {N N' N'' : PolygonalLink ℝ E} {a b c a' b' a'' b'' : E}

lemma mid (a b : E) : lineMap a b (1 / 2 : ℝ) ∈ openSegment ℝ a b :=
  mem_openSegment_iff_lineMap.2 ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩

lemma refl (h : (a, b) ∈ N.dedges) : HostEquiv N a b N a b := fun _ _ _ hz _ hz' =>
  ⟨Carries.slide h hz hz', Carries.slide h hz' hz⟩

lemma symm (h : HostEquiv N a b N' a' b') : HostEquiv N' a' b' N a b := fun M P z hz z' hz' =>
  (h M P z' hz' z hz).symm

lemma trans (h : HostEquiv N a b N' a' b') (h' : HostEquiv N' a' b' N'' a'' b'') :
    HostEquiv N a b N'' a'' b'' := fun M P z hz z' hz' =>
  (h M P z hz _ (mid a' b')).trans (h' M P _ (mid a' b') z' hz')

lemma of_dedges (h : (a, b) ∈ N.dedges) (e : N.dedges = N'.dedges) : HostEquiv N a b N' a b :=
  fun M P z hz z' hz' => by rw [← e]; exact refl h M P z hz z' hz'

variable [FiniteDimensional ℝ E]

/-- Another edge is replaced. -/
lemma delta {d e : E} (h : IsDelta N N' c d e) (hab : (a, b) ∈ N.dedges) (hne : (a, b) ≠ (c, d)) :
    HostEquiv N a b N' a b := fun M P z hz z' hz' =>
  (carries_delta_iff h hab hne hz).trans (refl (N := N') (by rw [h.eq]; exact Or.inl ⟨hab, hne⟩)
    M P z hz z' hz')

/-- The edge itself is replaced. -/
lemma corner (h : IsDelta N N' a b c) : HostEquiv N a b N' a c := fun _ _ _ hz _ hz' =>
  carries_corner_iff h hz hz'

lemma corner' (h : IsDelta N N' a b c) : HostEquiv N a b N' c b := fun _ _ _ hz _ hz' =>
  carries_corner_iff' h hz hz'

end HostEquiv

/-- The arc slides back to the edge before. -/
theorem Carries.prev [FiniteDimensional ℝ E] {M N : PolygonalLink ℝ E} {P : ArcClass E}
    {a b c z z' : E} (h : Carries M P N.dedges b c z') (h1 : (a, b) ∈ N.dedges)
    (h2 : (b, c) ∈ N.dedges) (hz : z ∈ openSegment ℝ a b) (hz' : z' ∈ openSegment ℝ b c) :
    Carries M P N.dedges a b z := by
  obtain ⟨R, hR⟩ := M.exists_reverse
  obtain ⟨S, hS⟩ := N.exists_reverse
  have := (h.reverse hR hS).next (z' := z) ((hS _ _).2 h2) ((hS _ _).2 h1)
    (by rwa [openSegment_symm]) (by rwa [openSegment_symm])
  exact this.reverse hR.symm hS.symm

/-- **Two consecutive edges carry the same arcs.** -/
lemma HostEquiv.next [FiniteDimensional ℝ E] {N : PolygonalLink ℝ E} {a b c : E}
    (h1 : (a, b) ∈ N.dedges) (h2 : (b, c) ∈ N.dedges) : HostEquiv N a b N b c :=
  fun _ _ _ hz _ hz' => ⟨fun h => h.next h1 h2 hz hz', fun h => h.prev h1 h2 hz hz'⟩

section affine

variable [FiniteDimensional ℝ E]

lemma Placed.map {a b p q : E} (h : Placed a b p q) (g : E →ᵃ[ℝ] E) :
    Placed (g a) (g b) (g p) (g q) := by
  obtain ⟨α, β, h0, h1, h2, rfl, rfl⟩ := h
  exact ⟨α, β, h0, h1, h2, g.apply_lineMap _ _ _, g.apply_lineMap _ _ _⟩

/-- **An affine map of positive determinant takes hosts to hosts.** -/
theorem Carries.map (hE : finrank ℝ E = 3) {M N N' : PolygonalLink ℝ E} {P : ArcClass E}
    {a b z : E} {g : E →ᵃ[ℝ] E} (hg : 0 < LinearMap.det g.linear)
    (e : N'.dedges = Prod.map g g '' N.dedges) (h : Carries M P N.dedges a b z) :
    Carries M P N'.dedges (g a) (g b) (g z) := by
  have gi : Function.Injective g := g.linear_injective_iff.1 (injective_of_det_pos hg)
  intro ε hε
  obtain ⟨η, hη, H⟩ := Metric.continuous_iff.1 g.continuous_of_finiteDimensional z ε hε
  obtain ⟨n, s, t, p, q, K, hT, hP, hb, hK, eK, hm⟩ := h η hη
  obtain ⟨K', eK'⟩ := K.exists_map gi
  refine ⟨n, fun i => g (s i), fun i => g (t i), g p, g q, K',
    hT.map g gi (plane_of_injective gi), hP.map g, fun i => ?_,
    Relation.EqvGen.trans _ _ _ hK (deltaEquiv_affine hE hg eK'), ?_, P.map_mem hE hT hm hg⟩
  · rw [← image_segment (𝕜 := ℝ) g]
    rintro _ ⟨x, hx, rfl⟩
    exact H x (hb i hx)
  · have im : edgeSet (fun i => g (s i)) (fun i => g (t i)) =
        Prod.map g g '' edgeSet s t := by unfold edgeSet; rw [← range_comp]; rfl
    rw [eK', eK, insEdges, insEdges, image_union, image_union, image_diff (gi.prodMap gi), im, e,
      image_singleton, image_pair]
    rfl

/-- **The image of a marked link carries the same arcs.** -/
theorem HostEquiv.map (hE : finrank ℝ E = 3) {N N' : PolygonalLink ℝ E} {a b : E}
    (hab : (a, b) ∈ N.dedges) {g : E →ᵃ[ℝ] E} (hg : 0 < LinearMap.det g.linear)
    (e : N'.dedges = Prod.map g g '' N.dedges) : HostEquiv N a b N' (g a) (g b) := by
  have gi := injective_of_det_pos hg
  let l := LinearMap.equivOfDetNeZero g.linear hg.ne'
  have hl : ∀ x, g x = l x + g 0 := fun x => by
    have := g.map_vadd 0 x
    simpa [l] using this
  let i : E →ᵃ[ℝ] E := l.symm.toLinearMap.toAffineMap.comp
    (AffineMap.id ℝ E - AffineMap.const ℝ E (g 0))
  have ig : ∀ x, i (g x) = x := fun x => by
    show l.symm (g x - g 0) = x
    rw [hl x, add_sub_cancel_right, l.symm_apply_apply]
  have hi : 0 < LinearMap.det i.linear := by
    have h1 : i.linear ∘ₗ g.linear = LinearMap.id := by
      ext x
      have h2 := (i.comp g).map_vadd 0 x
      have h3 : ∀ x, (i.comp g) x = x := ig
      rw [h3, h3] at h2
      simpa using h2.symm
    have h4 := congrArg LinearMap.det h1
    rw [LinearMap.det_comp, LinearMap.det_id] at h4
    exact (mul_pos_iff_of_pos_right hg).1 (h4 ▸ one_pos)
  have e' : N.dedges = Prod.map i i '' N'.dedges := by
    have : ∀ x, Prod.map i i (Prod.map g g x) = x := fun x => Prod.ext (ig _) (ig _)
    rw [e, image_image]; simp only [this, image_id']
  have hab' : (g a, g b) ∈ N'.dedges := e ▸ ⟨_, hab, rfl⟩
  intro M P z hz z' hz'
  have hgz : g z ∈ openSegment ℝ (g a) (g b) := by
    rw [← image_openSegment (𝕜 := ℝ) g]; exact ⟨z, hz, rfl⟩
  constructor
  · intro h
    exact (h.map hE hg e).slide hab' hgz hz'
  · intro h
    have := (h.slide hab' hz' hgz).map hE hi e'
    rwa [ig, ig, ig] at this

end affine

/-! ## Split links -/

/-- **The plane `φ = c` splits `M` into `M₁` and `M₂` at `p` and `q`.** -/
def SplitAt (φ : E →ₗ[ℝ] ℝ) (c : ℝ) (p q : E) (M M₁ M₂ : PolygonalLink ℝ E) : Prop :=
  ∃ A B : Set (E × E), p ≠ q ∧ φ p = c ∧ φ q = c ∧
    (∀ e ∈ A, ∀ x ∈ segment ℝ e.1 e.2, φ x ≤ c ∧ (φ x = c → x = p ∨ x = q)) ∧
    (∀ e ∈ B, ∀ x ∈ segment ℝ e.1 e.2, c ≤ φ x ∧ (φ x = c → x = p ∨ x = q)) ∧
    M.dedges = A ∪ B ∧ M₁.dedges = insert (q, p) A ∧ M₂.dedges = insert (p, q) B

theorem planeSplit_iff {M M₁ M₂ : PolygonalLink ℝ E} :
    PlaneSplit M M₁ M₂ ↔ ∃ φ c p q, SplitAt φ c p q M M₁ M₂ := Iff.rfl

/-- **A plane through `p` and `q` splits `M` into `M₁` and `M₂`.** -/
def SplitAlong (p q : E) (M M₁ M₂ : PolygonalLink ℝ E) : Prop := ∃ φ c, SplitAt φ c p q M M₁ M₂

theorem SplitAlong.planeSplit {p q : E} {M M₁ M₂ : PolygonalLink ℝ E} :
    SplitAlong p q M M₁ M₂ → PlaneSplit M M₁ M₂ := fun ⟨φ, c, h⟩ => ⟨φ, c, p, q, h⟩

namespace SplitAt

variable {φ φ' : E →ₗ[ℝ] ℝ} {c c' : ℝ} {p q p' q' : E} {M M₁ M₂ M' M₁' M₂' : PolygonalLink ℝ E}

lemma mem₁ (h : SplitAt φ c p q M M₁ M₂) : (q, p) ∈ M₁.dedges := by
  obtain ⟨A, B, -, -, -, -, -, -, e, -⟩ := h
  rw [e]; exact Or.inl rfl

lemma mem₂ (h : SplitAt φ c p q M M₁ M₂) : (p, q) ∈ M₂.dedges := by
  obtain ⟨A, B, -, -, -, -, -, -, -, e⟩ := h
  rw [e]; exact Or.inl rfl

/-- The two sides change roles. -/
lemma flip (h : SplitAt φ c p q M M₁ M₂) : SplitAt (-φ) (-c) q p M M₂ M₁ := by
  obtain ⟨A, B, hpq, hp, hq, hA, hB, e, e₁, e₂⟩ := h
  refine ⟨B, A, hpq.symm, by simp [hq], by simp [hp],
    fun e he x hx => ?_, fun e he x hx => ?_, by rw [e, union_comm], e₂, e₁⟩
  · obtain ⟨h1, h2⟩ := hB e he x hx
    exact ⟨by simpa using h1, fun h => (h2 (by simpa using h)).symm⟩
  · obtain ⟨h1, h2⟩ := hA e he x hx
    exact ⟨by simpa using h1, fun h => (h2 (by simpa using h)).symm⟩

lemma ne_zero (h : SplitAt φ c p q M M₁ M₂) : φ ≠ 0 := by
  obtain ⟨A, B, hpq, hp, hq, hA, -, -, e₁, -⟩ := h
  rintro rfl
  obtain ⟨⟨e, he⟩, h1⟩ := M₁.edgeSystem.ends ⟨(q, p), by rw [e₁]; exact Or.inl rfl⟩
  change e.1 = p at h1
  have he' := he
  rw [e₁] at he'
  rcases he' with rfl | he'
  · exact hpq h1.symm
  · have hc : (0 : ℝ) = c := by simpa using hp
    exact not_flat hp hq (dedges_ne (a := e.1) (b := e.2) he) (Or.inl h1)
      ((hA e he' _ (right_mem_segment ℝ _ _)).2 (by simpa using hc)) fun z hz => (hA e he' z hz).2

/-- **The lower part of one link and the upper part of another.** -/
theorem exists_glue (h : SplitAt φ c p q M M₁ M₂) (h' : SplitAt φ c p q M' M₁' M₂') :
    ∃ M'', SplitAt φ c p q M'' M₁ M₂' := by
  obtain ⟨A, -, hpq, hp, hq, hA, -, -, e₁, -⟩ := h
  obtain ⟨-, B, -, -, -, -, hB, -, -, e₂⟩ := h'
  have m₁ : (q, p) ∈ M₁.dedges := by rw [e₁]; exact Or.inl rfl
  have m₂ : (p, q) ∈ M₂'.dedges := by rw [e₂]; exact Or.inl rfl
  have iA : ∀ {e}, e ∈ A → e ∈ M₁.dedges := fun h => by rw [e₁]; exact Or.inr h
  have iB : ∀ {e}, e ∈ B → e ∈ M₂'.dedges := fun h => by rw [e₂]; exact Or.inr h
  have hqA : (q, p) ∉ A := fun h => not_flat hp hq hpq.symm (Or.inr rfl) (Or.inl rfl)
    fun z hz => (hA _ h z hz).2
  have hpB : (p, q) ∉ B := fun h => not_flat hp hq hpq (Or.inl rfl) (Or.inr rfl)
    fun z hz => (hB _ h z hz).2
  haveI : Finite A := (M₁.dedges_finite.subset fun _ => iA).to_subtype
  haveI : Finite B := (M₂'.dedges_finite.subset fun _ => iB).to_subtype
  -- an edge of `A` and an edge of `B` meet only in `p` or `q`
  have cross : ∀ e ∈ A, ∀ f ∈ B, ∀ x ∈ segment ℝ e.1 e.2, x ∈ segment ℝ f.1 f.2 →
      (x = e.2 ∧ x = f.1) ∨ (x = e.1 ∧ x = f.2) := by
    intro e he f hf x hx hx'
    have hxc : φ x = c := le_antisymm (hA e he x hx).1 (hB f hf x hx').1
    rcases (hA e he x hx).2 hxc with rfl | rfl
    · refine Or.inr ⟨?_, ?_⟩
      · rcases dedges_meet (iA he) m₁ (fun g => hqA (g ▸ he)) hx (right_mem_segment ℝ _ _) with g | g
        · exact absurd g.2 hpq
        · exact g.1
      · rcases dedges_meet (iB hf) m₂ (fun g => hpB (g ▸ hf)) hx' (left_mem_segment ℝ _ _) with g | g
        · exact g.1
        · exact absurd g.2 hpq
    · refine Or.inl ⟨?_, ?_⟩
      · rcases dedges_meet (iA he) m₁ (fun g => hqA (g ▸ he)) hx (left_mem_segment ℝ _ _) with g | g
        · exact g.1
        · exact absurd g.2.symm hpq
      · rcases dedges_meet (iB hf) m₂ (fun g => hpB (g ▸ hf)) hx' (right_mem_segment ℝ _ _) with g | g
        · exact absurd g.2.symm hpq
        · exact g.1
  -- the edges next to `p` and `q`
  have next₁ : ∀ {y}, (∃ e ∈ M₁.dedges, e.1 = y) → y ≠ q → ∃ e ∈ A, e.1 = y := by
    rintro y ⟨e, he, rfl⟩ hy
    rw [e₁] at he
    rcases he with rfl | he
    · exact absurd rfl hy
    · exact ⟨e, he, rfl⟩
  have next₂ : ∀ {y}, (∃ e ∈ M₂'.dedges, e.1 = y) → y ≠ p → ∃ e ∈ B, e.1 = y := by
    rintro y ⟨e, he, rfl⟩ hy
    rw [e₂] at he
    rcases he with rfl | he
    · exact absurd rfl hy
    · exact ⟨e, he, rfl⟩
  have prev₁ : ∀ {y}, (∃ e ∈ M₁.dedges, e.2 = y) → y ≠ p → ∃ e ∈ A, e.2 = y := by
    rintro y ⟨e, he, rfl⟩ hy
    rw [e₁] at he
    rcases he with rfl | he
    · exact absurd rfl hy
    · exact ⟨e, he, rfl⟩
  have prev₂ : ∀ {y}, (∃ e ∈ M₂'.dedges, e.2 = y) → y ≠ q → ∃ e ∈ B, e.2 = y := by
    rintro y ⟨e, he, rfl⟩ hy
    rw [e₂] at he
    rcases he with rfl | he
    · exact absurd rfl hy
    · exact ⟨e, he, rfl⟩
  have en : ∀ (L : PolygonalLink ℝ E) {e}, e ∈ L.dedges → ∃ f ∈ L.dedges, f.1 = e.2 :=
    fun L e he => by obtain ⟨f, hf⟩ := L.edgeSystem.ends ⟨e, he⟩; exact ⟨f.1, f.2, hf⟩
  have st : ∀ (L : PolygonalLink ℝ E) {e}, e ∈ L.dedges → ∃ f ∈ L.dedges, f.2 = e.1 :=
    fun L e he => by obtain ⟨f, hf⟩ := L.edgeSystem.starts ⟨e, he⟩; exact ⟨f.1, f.2, hf⟩
  let s : A ⊕ B → E := Sum.elim (fun e => e.1.1) fun e => e.1.1
  let t : A ⊕ B → E := Sum.elim (fun e => e.1.2) fun e => e.1.2
  have S : EdgeSystem ℝ s t := by
    refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
    · rintro (e | e)
      · exact dedges_ne (a := e.1.1) (b := e.1.2) (iA e.2)
      · exact dedges_ne (a := e.1.1) (b := e.1.2) (iB e.2)
    · rintro (e | e) (f | f) hij x hx hx'
      · exact dedges_meet (iA e.2) (iA f.2) (fun g => hij (congrArg _ (Subtype.ext g))) hx hx'
      · exact cross e.1 e.2 f.1 f.2 x hx hx'
      · exact (cross f.1 f.2 e.1 e.2 x hx' hx).symm.imp And.symm And.symm
      · exact dedges_meet (iB e.2) (iB f.2) (fun g => hij (congrArg _ (Subtype.ext g))) hx hx'
    · rintro (e | e)
      · by_cases g : e.1.2 = q
        · obtain ⟨f, hf, h1⟩ := next₂ (en M₂' m₂) hpq.symm
          exact ⟨.inr ⟨f, hf⟩, h1.trans g.symm⟩
        · obtain ⟨f, hf, h1⟩ := next₁ (en M₁ (iA e.2)) g
          exact ⟨.inl ⟨f, hf⟩, h1⟩
      · by_cases g : e.1.2 = p
        · obtain ⟨f, hf, h1⟩ := next₁ (en M₁ m₁) hpq
          exact ⟨.inl ⟨f, hf⟩, h1.trans g.symm⟩
        · obtain ⟨f, hf, h1⟩ := next₂ (en M₂' (iB e.2)) g
          exact ⟨.inr ⟨f, hf⟩, h1⟩
    · rintro (e | e)
      · by_cases g : e.1.1 = p
        · obtain ⟨f, hf, h1⟩ := prev₂ (st M₂' m₂) hpq
          exact ⟨.inr ⟨f, hf⟩, h1.trans g.symm⟩
        · obtain ⟨f, hf, h1⟩ := prev₁ (st M₁ (iA e.2)) g
          exact ⟨.inl ⟨f, hf⟩, h1⟩
      · by_cases g : e.1.1 = q
        · obtain ⟨f, hf, h1⟩ := prev₁ (st M₁ m₁) hpq.symm
          exact ⟨.inl ⟨f, hf⟩, h1.trans g.symm⟩
        · obtain ⟨f, hf, h1⟩ := prev₂ (st M₂' (iB e.2)) g
          exact ⟨.inr ⟨f, hf⟩, h1⟩
  obtain ⟨L, hL⟩ := S.exists_link
  refine ⟨L, A, B, hpq, hp, hq, hA, hB, hL.trans ?_, e₁, e₂⟩
  ext e
  constructor
  · rintro ⟨f | f, rfl⟩
    · exact Or.inl f.2
    · exact Or.inr f.2
  · rintro (h | h)
    · exact ⟨.inl ⟨e, h⟩, rfl⟩
    · exact ⟨.inr ⟨e, h⟩, rfl⟩

variable [FiniteDimensional ℝ E]

/-- **Two links with the same lower part**, whose upper summands carry the same arcs. -/
theorem unique_of_left (hE : finrank ℝ E = 3) (h : SplitAt φ c p q M M₁ M₂)
    (h' : SplitAt φ c p q M' M₁ M₂') (H : HostEquiv M₂ p q M₂' p q) : DeltaEquiv M M' := by
  have k := h.mem₂
  have k' := h'.mem₂
  obtain ⟨A, B, hpq, hp, hq, hA, hB, e, e₁, e₂⟩ := h
  obtain ⟨A', B', -, -, -, hA', hB', e', e₁', e₂'⟩ := h'
  have side : ∀ {A : Set (E × E)}, (∀ e ∈ A, ∀ x ∈ segment ℝ e.1 e.2, φ x ≤ c ∧
      (φ x = c → x = p ∨ x = q)) → (q, p) ∉ A := fun hA h =>
    not_flat hp hq hpq.symm (Or.inr rfl) (Or.inl rfl) fun z hz => (hA _ h z hz).2
  have side' : ∀ {B : Set (E × E)}, (∀ e ∈ B, ∀ x ∈ segment ℝ e.1 e.2, c ≤ φ x ∧
      (φ x = c → x = p ∨ x = q)) → (p, q) ∉ B := fun hB h =>
    not_flat hp hq hpq (Or.inl rfl) (Or.inr rfl) fun z hz => (hB _ h z hz).2
  obtain rfl : A' = A := by
    rw [← insert_diff_self_of_notMem (side hA), ← insert_diff_self_of_notMem (side hA'), ← e₁, ← e₁']
  obtain ⟨n, s, t, hK, G⟩ := exists_arcSplit hpq hp hq hA e₁
  obtain ⟨m, s', t', p', q', Y, K', hP, hY, -, -, hS⟩ :=
    ArcSplit.exists_placed (ι := Bool) (X := fun j => if j then M else M')
      (R := fun j => if j then B else B') (s := s) (t := t) (p := p) (q := q) (φ := φ) (c := c)
      (fun j => by cases j; exacts [G M' B' hB' e', G M B hB e]) hK
  have hz : p' ∈ openSegment ℝ p q := by
    obtain ⟨α, β, h0, h1, h2, rfl, -⟩ := hP
    exact mem_openSegment_iff_lineMap.2 ⟨α, ⟨h0, by linarith⟩, rfl⟩
  have hm : (ArcClass.affine s' t' p' q').mem s' t' p' q' :=
    ⟨AffineMap.id ℝ E, by simp, rfl, rfl, rfl⟩
  have r : ∀ {B : Set (E × E)}, (∀ e ∈ B, ∀ x ∈ segment ℝ e.1 e.2, c ≤ φ x ∧
      (φ x = c → x = p ∨ x = q)) → ∀ e ∈ B, ∀ x ∈ segment ℝ e.1 e.2,
      c ≤ φ x ∧ (x ∈ segment ℝ p q → x = p ∨ x = q) := fun hB e he x hx =>
    ⟨(hB e he x hx).1, fun h => (hB e he x hx).2 (apply_segment hp hq h)⟩
  have c1 := (hS true).carries hP (r hB) rfl (side' hB) e₂ hm
  have c2 := (hS false).carries hP (r hB') rfl (side' hB') e₂' hm
  exact Relation.EqvGen.trans _ _ _ (hY true) (Relation.EqvGen.trans _ _ _
    (Carries.unique hE (hS true).tangle k' hz ((H _ _ _ hz _ hz).1 c1) c2)
    (Relation.EqvGen.symm _ _ (hY false)))

/-- The image of a split link. -/
theorem exists_map (h : SplitAt φ c p q M M₁ M₂) {g : E →ᵃ[ℝ] E} (gi : Function.Injective g)
    (hg : ∀ x, φ' (g x) - c' = φ x - c) :
    ∃ L L₁ L₂ : PolygonalLink ℝ E, L.dedges = Prod.map g g '' M.dedges ∧
      L₁.dedges = Prod.map g g '' M₁.dedges ∧ L₂.dedges = Prod.map g g '' M₂.dedges ∧
      SplitAt φ' c' (g p) (g q) L L₁ L₂ := by
  obtain ⟨L, eL⟩ := M.exists_map gi
  obtain ⟨L₁, eL₁⟩ := M₁.exists_map gi
  obtain ⟨L₂, eL₂⟩ := M₂.exists_map gi
  obtain ⟨A, B, hpq, hp, hq, hA, hB, e, e₁, e₂⟩ := h
  refine ⟨L, L₁, L₂, eL, eL₁, eL₂, Prod.map g g '' A, Prod.map g g '' B, gi.ne hpq,
    by linarith [hg p], by linarith [hg q], ?_, ?_, by rw [eL, e, image_union],
    by rw [eL₁, e₁, image_insert_eq]; rfl, by rw [eL₂, e₂, image_insert_eq]; rfl⟩
  · rintro _ ⟨e, he, rfl⟩ x hx
    change x ∈ segment ℝ (g e.1) (g e.2) at hx
    rw [← image_segment (𝕜 := ℝ) g] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    obtain ⟨h1, h2⟩ := hA e he y hy
    exact ⟨by linarith [hg y], fun h => (h2 (by linarith [hg y])).imp (congrArg g) (congrArg g)⟩
  · rintro _ ⟨e, he, rfl⟩ x hx
    change x ∈ segment ℝ (g e.1) (g e.2) at hx
    rw [← image_segment (𝕜 := ℝ) g] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    obtain ⟨h1, h2⟩ := hB e he y hy
    exact ⟨by linarith [hg y], fun h => (h2 (by linarith [hg y])).imp (congrArg g) (congrArg g)⟩

/-- **The connected sum depends only on the two marked summands.** -/
theorem unique (hE : finrank ℝ E = 3) (h : SplitAt φ c p q M M₁ M₂)
    (h' : SplitAt φ' c' p' q' M' M₁' M₂') (H₁ : HostEquiv M₁ q p M₁' q' p')
    (H₂ : HostEquiv M₂ p q M₂' p' q') : DeltaEquiv M M' := by
  obtain ⟨-, -, hpq, hp, hq, -⟩ := id h
  obtain ⟨-, -, hpq', hp', hq', -⟩ := id h'
  obtain ⟨g, dg, rfl, rfl, hg⟩ := exists_affine_match hE h.ne_zero h'.ne_zero hpq hpq'
    (hp.trans hq.symm) (hp'.trans hq'.symm)
  rw [hp, hp'] at hg
  obtain ⟨L, L₁, L₂, e, e₁, e₂, hL⟩ :=
    h.exists_map (g.linear_injective_iff.1 (injective_of_det_pos dg)) hg
  obtain ⟨X, hX⟩ := hL.exists_glue h'
  refine Relation.EqvGen.trans _ _ _ (deltaEquiv_affine hE dg e) (Relation.EqvGen.trans _ X _ ?_ ?_)
  · exact hL.unique_of_left hE hX ((HostEquiv.map hE h.mem₂ dg e₂).symm.trans H₂)
  · exact hX.flip.unique_of_left hE h'.flip ((HostEquiv.map hE h.mem₁ dg e₁).symm.trans H₁)

end SplitAt

/-- **The connected sum depends only on the two marked summands**, whatever the planes. -/
theorem SplitAlong.unique [FiniteDimensional ℝ E] (hE : finrank ℝ E = 3) {p q p' q' : E}
    {M M₁ M₂ M' M₁' M₂' : PolygonalLink ℝ E} (h : SplitAlong p q M M₁ M₂)
    (h' : SplitAlong p' q' M' M₁' M₂') (H₁ : HostEquiv M₁ q p M₁' q' p')
    (H₂ : HostEquiv M₂ p q M₂' p' q') : DeltaEquiv M M' :=
  let ⟨_, _, h⟩ := h
  let ⟨_, _, h'⟩ := h'
  h.unique hE h' H₁ H₂

/-! ## Every edge has a partner -/

/-- **Along a Δ-equivalence every edge goes to an edge that carries the same arcs.** -/
theorem exists_hostEquiv [FiniteDimensional ℝ E] {N N' : PolygonalLink ℝ E}
    (h : DeltaEquiv N N') :
    (∀ a b, (a, b) ∈ N.dedges → ∃ a' b', (a', b') ∈ N'.dedges ∧ HostEquiv N a b N' a' b') ∧
    ∀ a' b', (a', b') ∈ N'.dedges → ∃ a b, (a, b) ∈ N.dedges ∧ HostEquiv N a b N' a' b' := by
  induction h with
  | rel N N' h =>
    rcases h.dedges with e | ⟨a, b, c, h⟩
    · exact ⟨fun x y hxy => ⟨x, y, e ▸ hxy, .of_dedges hxy e.symm⟩,
        fun x y hxy => ⟨x, y, e ▸ hxy, .of_dedges (e ▸ hxy) e.symm⟩⟩
    · constructor
      · intro x y hxy
        by_cases e : (x, y) = (a, b)
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
          exact ⟨x, c, h.ac, .corner h⟩
        · exact ⟨x, y, by rw [h.eq]; exact Or.inl ⟨hxy, e⟩, .delta h hxy e⟩
      · intro x y hxy
        rw [h.eq] at hxy
        rcases hxy with ⟨h1, e⟩ | e | e
        · exact ⟨x, y, h1, .delta h h1 e⟩
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
          exact ⟨x, b, h.mem, .corner h⟩
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
          exact ⟨a, y, h.mem, .corner' h⟩
  | refl N => exact ⟨fun x y h => ⟨x, y, h, .refl h⟩, fun x y h => ⟨x, y, h, .refl h⟩⟩
  | symm _ _ _ ih =>
    exact ⟨fun x y h => (ih.2 x y h).imp fun _ => Exists.imp fun _ k => ⟨k.1, k.2.symm⟩,
      fun x y h => (ih.1 x y h).imp fun _ => Exists.imp fun _ k => ⟨k.1, k.2.symm⟩⟩
  | trans _ _ _ _ _ ih ih' =>
    constructor
    · intro x y h
      obtain ⟨x', y', h1, k1⟩ := ih.1 x y h
      obtain ⟨x'', y'', h2, k2⟩ := ih'.1 x' y' h1
      exact ⟨x'', y'', h2, k1.trans k2⟩
    · intro x y h
      obtain ⟨x', y', h1, k1⟩ := ih'.2 x y h
      obtain ⟨x'', y'', h2, k2⟩ := ih.2 x' y' h1
      exact ⟨x'', y'', h2, k2.trans k1⟩

end QOU.MathlibExt.PL
