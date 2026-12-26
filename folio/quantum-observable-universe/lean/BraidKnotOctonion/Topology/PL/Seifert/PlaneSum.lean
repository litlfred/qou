/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneShift
import BraidKnotOctonion.Topology.PL.Seifert.PlaneCount

set_option autoImplicit false

/-!
# Surfaces of a connected sum

* `SplitAt.exists_surfaces` : let the plane `φ = c` split `M` into two knots `M₁` and `M₂`, and let a subdivision of `M` bound a connected surface
  of Euler characteristic `χ`. **Then knots of the types of `M₁` and `M₂` bound connected surfaces with Euler characteristics
  `χ₁ + χ₂ ≥ χ + 1`.**

*Proof.* The plane is moved into general position to the surface. It cuts the surface in some circles and in one arc, from the point where the knot
goes up to the point where it goes down. The circles bound discs in the plane; with these discs the two halves become surfaces. The boundary of
the lower half is the lower part of `M` with the arc. The type of this knot does not depend on the arc, so it is the type of `M₁`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling PolygonalLink

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {p q : Fin 3 → ℝ} {T : Type} [Fintype T] [DecidableEq T]

omit [DecidableEq T] in
/-- One fan, as a chain of triangles. -/
lemma Shelling.FanOn.chain {P : T → Fin 3 → Fin 3 → ℝ} {v : Fin 3 → ℝ} (h : FanOn P univ v) (i j : T) (hi : ∃ k, P i k = v) (hj : ∃ k, P j k = v) :
    Relation.ReflTransGen (Triangles.Fan P v) i j := by
  have hR := Set.toFinite {j | Relation.ReflTransGen (Triangles.Fan P v) i j}
  exact hR.mem_toFinset.1 (h hR.toFinset (subset_univ _) ⟨i, hR.mem_toFinset.2 .refl, hi⟩
    (fun a ha b _ hab => hR.mem_toFinset.2 (.tail (hR.mem_toFinset.1 ha) hab)) j (mem_univ _) hj)

/-- **A piece of a surface with the whole boundary is a connected surface.** -/
lemma Triangles.exists_piece_surface (Q : Triangles T) (hfan : ∀ v, FanOn Q.P univ v) {Y : Finset T} (hY : Piece Q.P Y) (hb : bd Q.P Y = bd Q.P univ)
    {R : PolygonalLink ℝ (Fin 3 → ℝ)} (hR : R.dedges = (bd Q.P univ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)))) :
    ∃ S : SeifertSurface R, S.Connected ∧ 2 * S.euler = eul Q.P Y := by
  have hf : ∀ v, FanOn (Q.part Y).P univ v := fun v => fanOn_att ((hfan v).of_closed Q.coh (subset_univ _) fun u hu w _ h => hY.2 u hu w h)
  have hL : R.dedges = (bd (Q.part Y).P univ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) := by
    rw [hR, ← hb, show bd (Q.part Y).P univ = bd Q.P Y from by change bd (att Y Q.P) univ = _; rw [bd_att, image_univ_att]]
  have hc : Conn (Q.part Y).P univ := conn_att hY.1
  refine ⟨(Q.part Y).surface (fun v i j => (hf v).chain i j) hL, Triangles.connected_surface _ _ _ hc, ?_⟩
  rw [Triangles.eul_surface]
  change eul (att Y Q.P) univ = _; rw [eul_att, image_univ_att]

/-- **The boundary of a half has the type of the summand.** -/
lemma Through.exists_boundary {K M₁ G : PolygonalLink ℝ (Fin 3 → ℝ)} (hT : Through K φ c p q) {A : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hA : IsLoop (insert (p, q) A))
    (hpq : (p, q) ∉ A) (hlev : ∀ e ∈ A, φ e.1 = c ∧ φ e.2 = c) (Q : Triangles T)
    (hQ : (bd Q.P univ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) = lowEdges K φ c ∪ ↑A) {z : Fin 3 → ℝ} (hz : c < φ z) (h1 : DeltaEquiv M₁ G)
    (hG : G.dedges = {(q, z), (z, p)} ∪ lowEdges K φ c) (hk : M₁.k = 1) :
    IsLoop (bd Q.P univ) ∧ ∃ R : PolygonalLink ℝ (Fin 3 → ℝ), R.dedges = (bd Q.P univ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) ∧ DeltaEquiv M₁ R := by
  have m : ∀ {e}, e ∈ bd Q.P univ ↔ e ∈ lowEdges K φ c ∨ e ∈ A := fun {e} => by
    rw [← mem_coe, hQ]; rfl
  have mix : ∀ {a b d}, (a, b) ∈ lowEdges K φ c → (a, d) ∈ A → False := fun {a b d} h h' => by
    obtain rfl : a = p := hT.low_fst h (hlev _ h').1
    obtain rfl := hA.out (mem_insert_of_mem h') (mem_insert_self _ _)
    exact hpq h'
  have next : ∀ {a b}, (a, b) ∈ bd Q.P univ → ∃ d, (b, d) ∈ bd Q.P univ := fun {a b} h => by
    have h2 : 0 < ((bd Q.P univ).filter fun e => e.2 = b).card := card_pos.2 ⟨_, mem_filter.2 ⟨h, rfl⟩⟩
    rw [← card_out_eq_card_in Q.coh] at h2
    obtain ⟨⟨x, d⟩, hx⟩ := card_pos.1 h2
    obtain ⟨h3, h4⟩ := mem_filter.1 hx
    exact ⟨d, by rw [← show x = b from h4]; exact h3⟩
  obtain ⟨R, hR⟩ := Q.exists_link (F := bd Q.P univ) (fun e h => (mem_filter.1 h).1) (fun {a b d} h h' => by
      rcases m.1 h with h | h <;> rcases m.1 h' with h' | h'
      exacts [dedges_fst_unique h.1 h'.1, (mix h h').elim, (mix h' h).elim, hA.out (mem_insert_of_mem h) (mem_insert_of_mem h')])
    next (fun h => exists_prev Q.coh h) (fun h h' => (mem_bd.1 h).2 (mem_bd.1 h').1)
  obtain ⟨G', g1, g2⟩ := exists_apex (R := R) (U := lowEdges K φ c) hA (mem_insert_self _ _) hT.hne hT.hq hz
    (fun e he hne => hlev e ((mem_insert.1 he).resolve_left hne))
    (fun e he x hx => (convex_halfSpace_le φ.isLinear c).segment_subset (hT.low_le he).1 (hT.low_le he).2 hx)
    (fun e he h => hT.nplane he.1 h.1 h.2) (fun e he h => hT.low_fst he h) (by rw [hR, hQ, erase_insert hpq])
  have hRM : DeltaEquiv M₁ R := Relation.EqvGen.trans _ _ _ h1 (Relation.EqvGen.trans _ _ _ (deltaEquiv_of_dedges_eq (by rw [hG, g2, Set.union_comm]))
    (Relation.EqvGen.symm _ _ g1))
  exact ⟨isLoop_of_knot (L := R) (by rw [← hRM.card_eq, hk]) hR.symm, R, hR, hRM⟩

/-- A number a little larger than `c`. -/
lemma exists_little {F : Set ℝ} (hF : F.Finite) (c : ℝ) : ∃ c', c < c' ∧ ∀ x ∈ F, c < x → c' < x := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨c + 1, by linarith, by simp⟩
  | @insert a F _ _ ih =>
    obtain ⟨c', h1, h2⟩ := ih
    by_cases ha : c < a
    · refine ⟨min c' ((c + a) / 2), lt_min h1 (by linarith), fun x hx hcx => ?_⟩
      rcases hx with rfl | hx
      · exact (min_le_right _ _).trans_lt (by linarith)
      · exact (min_le_left _ _).trans_lt (h2 x hx hcx)
    · refine ⟨c', h1, fun x hx hcx => ?_⟩
      rcases hx with rfl | hx
      exacts [(ha hcx).elim, h2 x hx hcx]

/-- **The surfaces of the two summands.** -/
theorem SplitAt.exists_surfaces {M M₁ M₂ K₀ : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SplitAt φ c p q M M₁ M₂) (h₁ : M₁.k = 1) (h₂ : M₂.k = 1)
    (hsub : SubdividedBy M K₀) (S : SeifertSurface K₀) (hs : S.Simple) (hc : S.Connected) :
    ∃ (R₁ R₂ : PolygonalLink ℝ (Fin 3 → ℝ)) (S₁ : SeifertSurface R₁) (S₂ : SeifertSurface R₂), DeltaEquiv M₁ R₁ ∧ DeltaEquiv M₂ R₂ ∧
      S₁.Connected ∧ S₂.Connected ∧ S.euler + 1 ≤ S₁.euler + S₂.euler := by
  -- a vector that is not in the plane
  obtain ⟨e, he⟩ : ∃ e, φ e = 1 := by
    obtain ⟨v, hv⟩ : ∃ v, φ v ≠ 0 := by
      by_contra hcon; push_neg at hcon; exact h.ne_zero (LinearMap.ext hcon)
    exact ⟨(φ v)⁻¹ • v, by rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hv]⟩
  -- the plane in general position
  obtain ⟨c', hcc, hc'⟩ := exists_little (((vset_finite M).image φ).union ((Set.finite_range S.pos).image φ)) c
  have hv : ∀ v ∈ vset M, c < φ v → c' < φ v := fun v hv => hc' _ (Or.inl ⟨v, hv, rfl⟩)
  have hS : ∀ v, φ (S.pos v) ≠ c' := fun v hv => by
    have := hc' (φ (S.pos v)) (Or.inr ⟨_, ⟨v, rfl⟩, rfl⟩) (by rw [hv]; exact hcc); linarith
  obtain ⟨K, S', N, D, r, o, mesh⟩ := PL.exists_mesh S hs he hS
  have m : ∀ {x}, x ∈ bd S'.triangles.P univ ↔ x ∈ K.dedges := fun {x} => by rw [← S'.bd_triangles]; exact mem_coe.symm
  have m₀ : ∀ {x}, x ∈ bd S.triangles.P univ ↔ x ∈ K₀.dedges := fun {x} => by rw [← S.bd_triangles]; exact mem_coe.symm
  obtain ⟨p', q', hT, ⟨G₁, z₁, z1, d1, g1⟩, G₂, z₂, z2, d2, g2⟩ := h.exists_shift hcc hv (hsub.trans r.sub) (by
    rintro ⟨a, b⟩ hx
    obtain ⟨t, -, k, e⟩ := mem_dirs.1 (mem_bd.1 (m.2 hx)).1
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    exact (o t).imp (fun h => ⟨h k, h (k + 1)⟩) fun h => ⟨h k, h (k + 1)⟩)
  have on : ∀ {a b}, (a, b) ∈ K.dedges → ∃ x y, (x, y) ∈ bd S.triangles.P univ ∧ a ∈ segment ℝ x y := fun {a b} hab => by
    obtain ⟨x, y, h1, τ, τ', t0, t1, t2, e1, -⟩ := r.sub.edge _ hab
    simp only at e1
    exact ⟨x, y, m₀.2 h1, e1 ▸ pt_mem t0 (by linarith)⟩
  have hhull : ∀ i, ∃ j, ∀ k, S'.triangles.P i k ∈ convexHull ℝ (Set.range (S.triangles.P j)) := r.hull
  have hQs : ∀ t u, Set.range (S.triangles.P t) = Set.range (S.triangles.P u) → t = u := fun t u h => hs t u fun v => by
    have key : ∀ t, Bisect.Has S.tri t v ↔ S.pos v ∈ Set.range (S.triangles.P t) := fun t =>
      ⟨fun ⟨k, hk⟩ => ⟨k, congrArg S.pos hk⟩, fun ⟨k, hk⟩ => ⟨k, S.pos_injective hk⟩⟩
    rw [key, key, h]
  have H : PlaneCrossing S'.triangles φ c' p' q' :=
    { side := o
      nlev := fun s => by obtain ⟨j, hj⟩ := hhull s; exact not_level (p := S.triangles.P j) (S'.triangles.frame s) (hS _) hj
      fan := S'.fanOn_triangles
      two := fun hvc w hw => Triangles.two_neighbours S.triangles S'.triangles (fun t k => hS _) hhull hQs hvc hw
      onep := fun h h' => by
        obtain ⟨y, hy, -⟩ := hT.pout
        obtain ⟨a, b, h1, h2⟩ := on hy
        exact Triangles.one_neighbour S.triangles S'.triangles (fun t k => hS _) hhull hT.hp h1 h2 h h'
      oneq := fun h h' => by
        obtain ⟨y, hy, -⟩ := hT.qout
        obtain ⟨a, b, h1, h2⟩ := on hy
        exact Triangles.one_neighbour S.triangles S'.triangles (fun t k => hS _) hhull hT.hq h1 h2 h h'
      hne := hT.hne
      hp := hT.hp
      hq := hT.hq
      out := fun h h' => dedges_fst_unique (m.1 h) (m.1 h')
      inn := fun h h' => dedges_snd_unique (m.1 h) (m.1 h')
      fst := fun h h' => hT.fst _ (m.1 h) h'
      snd := fun h h' => hT.snd _ (m.1 h) h'
      nplane := fun h h' => hT.nplane (m.1 h) h'
      pout := hT.pout.imp fun _ h => ⟨m.2 h.1, h.2⟩
      pin := hT.pin.imp fun _ h => ⟨m.2 h.1, h.2⟩
      qin := hT.qin.imp fun _ h => ⟨m.2 h.1, h.2⟩
      qout := hT.qout.imp fun _ h => ⟨m.2 h.1, h.2⟩ }
  -- the boundary of a half without its edges in the plane
  have low : ∀ {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {d : ℝ} {x y : Fin 3 → ℝ}, PlaneCrossing S'.triangles ψ d x y →
      ∀ e, e ∈ bd S'.triangles.P (S'.triangles.low ψ d) \ S'.triangles.level ψ d ↔ e ∈ lowEdges K ψ d := fun {ψ d x y} H ⟨a, b⟩ => by
    rw [mem_sdiff]
    constructor
    · rintro ⟨h1, h2⟩
      have h3 : ¬(ψ a = d ∧ ψ b = d) := fun h => h2 (Triangles.mem_level.2 ⟨h1, h.1, h.2⟩)
      refine ⟨m.1 (H.bd_of_bd_low h1 h3), ?_⟩
      obtain ⟨h4, h5⟩ := PlaneCrossing.level_le (mem_bd.1 h1).1
      by_contra hcon
      push_neg at hcon
      exact h3 ⟨le_antisymm h4 hcon.1, le_antisymm h5 hcon.2⟩
    · rintro ⟨h1, h2⟩
      refine ⟨H.bd_low_of_bd (m.2 h1) h2, fun h => ?_⟩
      obtain ⟨-, h3, h4⟩ := Triangles.mem_level.1 h
      rcases h2 with h2 | h2 <;> simp only at h2 <;> linarith
  obtain ⟨A, hA, hAl, T₁, T₂, _, _, _, _, Q₁, Q₂, f1, f2, b1, b2, hfin⟩ := H.exists_halves he mesh (S'.conn_triangles (r.conn hc))
  have hlev : ∀ e ∈ A, φ e.1 = c' ∧ φ e.2 = c' := fun ⟨a, b⟩ h => (Triangles.mem_level.1 (hA h)).2
  have hpA : (p', q') ∉ A := fun h => H.q_level (hA h)
  obtain ⟨l₁, R₁, r1, r2⟩ := hT.exists_boundary hAl hpA hlev Q₁ (by
    ext e; rw [b1, mem_coe, mem_union, low H]; rfl) z1 d1 g1 h₁
  obtain ⟨l₂, R₂, r3, r4⟩ := hT.neg.exists_boundary (A := A.image Prod.swap) (z := z₂)
    (by have := hAl.swap; rwa [image_insert] at this) (fun h => hpA (mem_image_swap.1 h))
    (fun ⟨a, b⟩ h => by have := hlev _ (mem_image_swap.1 h); exact ⟨by simpa using this.2, by simpa using this.1⟩) Q₂ (by
      ext e; rw [b2, mem_coe, mem_union, low H.neg]; rfl) (by simpa using z2) d2 g2 h₂
  obtain ⟨Y₁, Y₂, y1, y2, y3, y4, hle⟩ := hfin l₁ l₂
  obtain ⟨S₁, s1, s2⟩ := Q₁.exists_piece_surface f1 y1 y2 r1
  obtain ⟨S₂, s3, s4⟩ := Q₂.exists_piece_surface f2 y3 y4 r3
  refine ⟨R₁, R₂, S₁, S₂, r2, r4, s1, s3, ?_⟩
  rw [S'.eul_triangles, r.euler, ← s2, ← s4] at hle
  linarith

end QOU.MathlibExt.PL
