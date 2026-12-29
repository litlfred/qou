/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Collar
import BraidKnotOctonion.Topology.PL.Seifert.PlaneMesh

set_option autoImplicit false

/-!
# Every surface has a subdivision without chords at a boundary component

A **chord** at a component `M` of the boundary is an edge that joins two vertices of `M` and does not belong to the boundary. A vertex put
on each chord gives a subdivision whose edges between vertices of `M` are boundary edges.

* `SubdividedBy.deltaEquiv` : a link and its subdivision have the same type,
* `Around.knot` : the part of the boundary around a triangle is one component,
* `rim_of_no_chord`, `SeifertSurface.exists_rim` : **each connected surface with a component `M` and more boundary has a subdivision with the
  property `Rim` at `M`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Shelling

/-- A link and its subdivision have the same type. -/
theorem SubdividedBy.deltaEquiv {N M : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy N M) : DeltaEquiv N M := by
  obtain ⟨G, h1, h2⟩ := h.exists_sync (G := N) (A := N.dedges) (B := ∅) (X := ∅) (by simp) (by simp) (by simp) (by simp)
  refine h1.trans _ _ _ (deltaEquiv_of_dedges_eq (h2.trans ?_))
  rw [Set.empty_union]
  refine Set.Subset.antisymm (fun e he => he.1) fun e he => ⟨he, ?_⟩
  obtain ⟨a, b, hab, τ, τ', t0, t1, t2, e1, e2⟩ := h.edge e he
  exact ⟨(a, b), hab, e1 ▸ pt_mem t0 (t1.le.trans t2), e2 ▸ pt_mem (t0.trans t1.le) t2⟩

/-- An edge of a subdivision on an edge of the link. -/
lemma exists_prev_edge {M : PolygonalLink ℝ (Fin 3 → ℝ)} {x : Fin 3 → ℝ} (h : x ∈ vset M) : ∃ y, (y, x) ∈ M.dedges := by
  obtain ⟨e, he, rfl⟩ := h
  obtain ⟨j, hj⟩ := M.edgeSystem.starts ⟨e, he⟩
  exact ⟨j.1.1, by rw [← hj]; exact j.2⟩

namespace SeifertSurface

variable {K : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K}

lemma Around.knot {M : PolygonalLink ℝ (Fin 3 → ℝ)} {p q r : Fin 3 → ℝ} (h : Around M p q r) (F : Frame ℝ p q r) : M.k = 1 := by
  obtain ⟨N, h1, h2⟩ := h
  obtain ⟨N', h3, h4⟩ := QOU.MathlibExt.PL.exists_triangle F
  have h5 := h4.trans _ _ _ ((deltaEquiv_of_dedges_eq (h3.trans h1.symm)).trans _ _ _ h2.deltaEquiv)
  exact (DeltaEquiv.card_eq h5).symm

/-- Two edges with a common inner point have the same ends. -/
lemma ends_of_open {a b x y : S.V} (h : (a, b) ∈ dirs S.tri Finset.univ) (h' : (x, y) ∈ dirs S.tri Finset.univ) {z : Fin 3 → ℝ}
    (hz : z ∈ openSegment ℝ (S.pos a) (S.pos b)) (hz' : z ∈ openSegment ℝ (S.pos x) (S.pos y)) : (x = a ∧ y = b) ∨ (x = b ∧ y = a) := by
  have im : ∀ {t v}, (∃ k, S.tri t k = v) → v ∈ Finset.univ.image (S.tri t) := by simp
  obtain ⟨t, -, c, ht⟩ := exists_is h
  obtain ⟨u, -, d, hu⟩ := exists_is h'
  have hab := ht.ne S.tri_injective
  have hxy := hu.ne S.tri_injective
  obtain ⟨α, β, a0, b0, hs, e⟩ := hz
  obtain ⟨α', β', a0', b0', hs', e'⟩ := hz'
  obtain ⟨h1, h2⟩ := isBaryOn_pair (pos := S.pos) (im ht.at.1) (im ht.at.2.1) a0.le b0.le hs
  obtain ⟨h3, h4⟩ := isBaryOn_pair (pos := S.pos) (im hu.at.1) (im hu.at.2.1) a0'.le b0'.le hs'
  have h5 := S.meets t u _ _ h1 h3 (h2.trans (e.trans (e'.symm.trans h4.symm)))
  have g1 : x = a ∨ x = b := by
    by_contra hcon
    push_neg at hcon
    have := congrFun h5 x
    simp [hcon.1, hcon.2, hxy] at this; exact a0'.ne this
  have g2 : y = a ∨ y = b := by
    by_contra hcon
    push_neg at hcon
    have := congrFun h5 y
    simp [hcon.1, hcon.2, hxy.symm] at this; exact b0'.ne this
  rcases g1 with rfl | rfl <;> rcases g2 with rfl | rfl
  exacts [absurd rfl hxy, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, absurd rfl hxy]

/-- The vertices of the surface on the part `M` of the boundary. -/
noncomputable def on (S : SeifertSurface K) (M : PolygonalLink ℝ (Fin 3 → ℝ)) : Finset S.V := (Set.toFinite {v | S.pos v ∈ vset M}).toFinset

lemma mem_on {M : PolygonalLink ℝ (Fin 3 → ℝ)} {v : S.V} : v ∈ S.on M ↔ S.pos v ∈ vset M := by simp [on]

/-- An edge between two vertices of `M` that does not belong to the boundary. -/
def Chord (S : SeifertSurface K) (M : PolygonalLink ℝ (Fin 3 → ℝ)) (e : (Fin 3 → ℝ) × (Fin 3 → ℝ)) : Prop :=
  e ∈ S.pdir ∧ e.1 ∈ vset M ∧ e.2 ∈ vset M ∧ e ∉ K.dedges ∧ e.swap ∉ K.dedges

/-- **Without chords, the component has the property `Rim`.** -/
theorem rim_of_no_chord (hc : S.Connected) {M : PolygonalLink ℝ (Fin 3 → ℝ)} (hM : M.dedges ⊆ K.dedges) (hk : M.k = 1)
    (hb : ∃ z ∈ vset K, z ∉ vset M) (h : ∀ e, ¬S.Chord M e) : Rim S.tri (S.on M) := by
  have nxt : ∀ {x y}, x ∈ vset M → (x, y) ∈ K.dedges → (x, y) ∈ M.dedges := by
    rintro x y ⟨⟨x, z⟩, h1, rfl⟩ h2
    rw [← dedges_fst_unique (hM h1) h2]; exact h1
  have prv : ∀ {x y}, y ∈ vset M → (x, y) ∈ K.dedges → (x, y) ∈ M.dedges := by
    intro x y hy h2
    obtain ⟨z, h1⟩ := exists_prev_edge hy
    rw [← dedges_snd_unique (hM h1) h2]; exact h1
  have snd : ∀ {x y}, (x, y) ∈ M.dedges → y ∈ vset M := fun h1 => by
    obtain ⟨z, hz⟩ := PolygonalLink.exists_next h1; exact ⟨_, hz, rfl⟩
  have bdry : ∀ {t a b c}, Is S.tri t a b c → a ∈ S.on M → b ∈ S.on M → (a, b) ∈ bd S.tri Finset.univ := by
    intro t a b c ht ha hb
    have h1 := ht.edge (Finset.mem_univ t)
    by_contra h2
    refine h (S.pos a, S.pos b) ⟨mem_dirs_iff.1 h1, mem_on.1 ha, mem_on.1 hb, fun h3 => h2 (mem_bd_iff.2 h3), fun h3 => ?_⟩
    exact (mem_bd.1 (mem_bd_iff.2 h3)).2 h1
  refine ⟨S.tri_injective, S.coherent, fun {t a b c} ht ha hb' => ⟨(mem_bd.1 (bdry ht ha hb')).2, fun hc' => ?_⟩, fun {a b} ha hb' => ⟨fun h1 => ?_, fun h1 => ?_⟩,
    fun v _ i j => S.fan v i j, fun E hE hE0 hcl => ?_⟩
  · -- a triangle with three boundary edges is the whole surface
    have h1 : ({t} : Finset S.T) = Finset.univ := by
      refine hc.conn.eq_of_bd_subset S.coherent (Finset.subset_univ _) (Finset.singleton_nonempty t) ?_
      rintro ⟨x, y⟩ h2
      obtain ⟨u, hu, k, e⟩ := mem_dirs.1 (mem_bd.1 h2).1
      obtain rfl := Finset.mem_singleton.1 hu
      have h3 : Is S.tri u x y (S.tri u (k + 2)) := ⟨k, (Prod.mk.inj e).1, (Prod.mk.inj e).2, rfl⟩
      rcases ht.cases h3 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
      exacts [bdry ht ha hb', bdry ht.rot hb' hc', bdry ht.rot.rot hc' ha]
    obtain ⟨z, ⟨e, he, rfl⟩, hz⟩ := hb
    rw [S.dedges_eq_image] at he
    obtain ⟨⟨x, y⟩, h2, rfl⟩ := he
    obtain ⟨u, hu, k, e⟩ := mem_dirs.1 (mem_bd.1 h2).1
    obtain rfl : u = t := by rw [← h1] at hu; exact Finset.mem_singleton.1 hu
    refine hz (mem_on.1 ?_)
    obtain ⟨l, rfl, rfl, rfl⟩ := ht
    obtain rfl : S.tri u k = x := (Prod.mk.inj e).1
    rcases (by decide : ∀ k l : Fin 3, k = l ∨ k = l + 1 ∨ k = l + 2) k l with rfl | rfl | rfl
    exacts [ha, hb', hc']
  · by_contra h2
    exact hb' (mem_on.2 (snd (nxt (mem_on.1 ha) (mem_bd_iff.1 (mem_bd.2 ⟨h1, h2⟩)))))
  · by_contra h2
    exact hb' (mem_on.2 ⟨_, prv (mem_on.1 ha) (mem_bd_iff.1 (mem_bd.2 ⟨h1, h2⟩)), rfl⟩)
  · have hL := isLoop_of_knot hk (F := M.dedges_finite.toFinset) (by simp)
    have h1 := hL.conn (M.dedges_finite.subset (Set.sep_subset M.dedges fun e => ∃ v ∈ E, S.pos v = e.1)).toFinset (by
        intro e he; simp only [Set.Finite.mem_toFinset, Set.mem_sep_iff] at he ⊢; exact he.1) (by
        obtain ⟨v, hv⟩ := hE0
        obtain ⟨e, he, e1⟩ := mem_on.1 (hE hv)
        exact ⟨e, by simp only [Set.Finite.mem_toFinset, Set.mem_sep_iff]; exact ⟨he, v, hv, e1.symm⟩⟩) (by
        intro x y z h2 h3
        simp only [Set.Finite.mem_toFinset, Set.mem_sep_iff] at h2 h3 ⊢
        obtain ⟨h2, v, hv, rfl⟩ := h2
        have h4 := hM h2
        rw [S.dedges_eq_image] at h4
        obtain ⟨⟨v', w⟩, h4, e⟩ := h4
        obtain ⟨e1, rfl⟩ := Prod.mk.inj e
        obtain rfl := S.pos_injective e1
        exact ⟨h3, w, hcl _ hv w (mem_on.2 ⟨_, h3, rfl⟩) (mem_bd.1 h4).1, rfl⟩)
    refine Set.Subset.antisymm hE fun v hv => ?_
    obtain ⟨e, he, e1⟩ := mem_on.1 hv
    have h2 : e ∈ M.dedges_finite.toFinset := by simpa using he
    rw [← h1] at h2
    simp only [Set.Finite.mem_toFinset, Set.mem_sep_iff] at h2
    obtain ⟨-, w, hw, e2⟩ := h2
    rwa [← S.pos_injective (e2.trans e1)]

/-- **Every connected surface has a subdivision without chords at a component.** -/
theorem exists_rim (S : SeifertSurface K) (hs : S.Simple) (hc : S.Connected) {M : PolygonalLink ℝ (Fin 3 → ℝ)} (hM : M.dedges ⊆ K.dedges)
    (hk : M.k = 1) (hb : ∃ z ∈ vset K, z ∉ vset M) :
    ∃ (K' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface K') (M' : PolygonalLink ℝ (Fin 3 → ℝ)), Refined S S' ∧ M'.dedges ⊆ K'.dedges ∧
      SubdividedBy M M' ∧ (∃ z ∈ vset K', z ∉ vset M') ∧ Rim S'.tri (S'.on M') := by
  generalize hn : {e | S.Chord M e}.ncard = n
  induction n using Nat.strong_induction_on generalizing K M with
  | _ n ih =>
    by_cases hex : ∃ e, S.Chord M e
    · obtain ⟨⟨a, b⟩, he⟩ := hex
      obtain ⟨h1, ha, hb', h2, h3⟩ := id he
      obtain ⟨K₁, S₁, r₁, h4, h5⟩ := S.exists_insert hs h1 (κ := 1 / 2) (by norm_num) (by norm_num)
      set m := pt a b (1 / 2) with hm
      obtain ⟨M₁, hM₁, hs₁⟩ := r₁.sub.exists_part hM
      obtain ⟨t, k, e⟩ := id h1
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      have hab := mem_dirs_iff.2 h1
      have mo : m ∈ openSegment ℝ (S.pos (S.tri t k)) (S.pos (S.tri t (k + 1))) :=
        ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, by rw [hm]; unfold pt; module⟩
      -- the new vertex is not on the boundary
      have hmK : ∀ {x y}, (x, y) ∈ K.dedges → ∀ τ : ℝ, 0 ≤ τ → τ < 1 → pt x y τ ≠ m := by
        intro x y hxy τ t0 t1 e
        rw [S.dedges_eq_image] at hxy
        obtain ⟨⟨x, y⟩, h6, e'⟩ := hxy
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj e'
        rcases t0.lt_or_eq with t0 | rfl
        · have : m ∈ openSegment ℝ (S.pos x) (S.pos y) := ⟨1 - τ, τ, by linarith, t0, by ring, by rw [← e]; unfold pt; module⟩
          rcases ends_of_open hab (mem_bd.1 h6).1 mo this with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          exacts [h2 (mem_bd_iff.1 h6), h3 (mem_bd_iff.1 h6)]
        · rw [pt_zero] at e
          exact pos_not_mem_open (S.dirs_univ ▸ hab) (e ▸ mo)
      have vert : ∀ {x y}, (x, y) ∈ K.dedges → ∀ τ : ℝ, 0 ≤ τ → τ < 1 → pt x y τ ∈ Set.range S₁.pos → τ = 0 := by
        intro x y hxy τ t0 t1 h6
        rw [h4] at h6
        rcases h6 with h6 | ⟨v, hv⟩
        · exact absurd h6 (hmK hxy τ t0 t1)
        · by_contra hne
          rw [S.dedges_eq_image] at hxy
          obtain ⟨⟨x, y⟩, h6, e'⟩ := hxy
          obtain ⟨rfl, rfl⟩ := Prod.mk.inj e'
          refine pos_not_mem_open (v := v) (S.dirs_univ ▸ (mem_bd.1 h6).1) ?_
          rw [hv]
          exact ⟨1 - τ, τ, by linarith, lt_of_le_of_ne t0 (Ne.symm hne), by ring, by unfold pt; module⟩
      have rg : ∀ {x y}, (x, y) ∈ K₁.dedges → x ∈ Set.range S₁.pos ∧ y ∈ Set.range S₁.pos := by
        intro x y hxy
        rw [S₁.dedges_eq_image] at hxy
        obtain ⟨⟨x, y⟩, -, e'⟩ := hxy
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj e'
        exact ⟨⟨_, rfl⟩, _, rfl⟩
      have sub : vset M₁ ⊆ vset M := by
        rintro _ ⟨⟨x, y⟩, h6, rfl⟩
        obtain ⟨c, d, h7, τ, τ', t0, t1, t2, e1, -⟩ := hs₁.edge _ h6
        simp only at e1
        have h8 := vert (hM h7) τ t0 (t1.trans_le t2) (e1 ▸ (rg (hM₁ h6)).1)
        rw [h8, pt_zero] at e1
        exact ⟨_, h7, e1.symm⟩
      have keep : K.dedges ⊆ K₁.dedges := by
        rintro ⟨x, y⟩ h6
        obtain ⟨q, hq⟩ := r₁.sub.vtx _ h6
        obtain ⟨c, d, h7, τ, τ', t0, t1, t2, e1, e2⟩ := r₁.sub.edge _ hq
        simp only at e1 e2 hq
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj (dedge_unique h6 h7 le_rfl one_pos t0 (t1.trans_le t2) (by rw [pt_zero]; exact e1))
        rcases t2.lt_or_eq with t2 | rfl
        · exact absurd (vert h6 τ' (t0.trans t1.le) t2 (e2 ▸ (rg hq).2)) (t0.trans_lt t1).ne'
        · rw [e2, pt_one] at hq; exact hq
      have hmM : m ∉ vset M := by
        rintro ⟨⟨x, y⟩, h6, e1⟩
        exact hmK (hM h6) 0 le_rfl one_pos (by rw [pt_zero]; exact e1)
      have key : ∀ e, S₁.Chord M₁ e → S.Chord M e ∧ e ≠ (S.pos (S.tri t k), S.pos (S.tri t (k + 1))) := by
        rintro e ⟨g1, g2, g3, g4, g5⟩
        have g2 := sub g2
        have g3 := sub g3
        rcases h5 e g1 with g | g | g
        · exact absurd (g ▸ g2) hmM
        · exact absurd (g ▸ g3) hmM
        · exact ⟨⟨g.1, g2, g3, fun g6 => g4 (keep g6), fun g6 => g5 (keep g6)⟩, g.2.1⟩
      obtain ⟨K₂, S₂, M₂, r₂, g1, g2, g3, g4⟩ := ih _ (by
          rw [← hn]
          refine Set.ncard_lt_ncard ⟨fun e he => (key e he).1, fun h => (key _ (h he)).2 rfl⟩ (S.pdir_finite.subset fun e he => he.1))
        S₁ r₁.simple (r₁.conn hc) hM₁ ((DeltaEquiv.card_eq hs₁.deltaEquiv).symm.trans hk) (by
          obtain ⟨z, ⟨e, h6, rfl⟩, h7⟩ := hb
          obtain ⟨q, hq⟩ := r₁.sub.vtx e h6
          exact ⟨_, ⟨_, hq, rfl⟩, fun h => h7 (sub h)⟩) rfl
      exact ⟨K₂, S₂, M₂, r₁.trans r₂, g1, hs₁.trans g2, g3, g4⟩
    · push_neg at hex
      exact ⟨K, S, M, .refl hs, hM, ⟨fun _ he => ⟨_, he⟩, fun e he => ⟨e.1, e.2, he, 0, 1, le_rfl, one_pos, le_rfl, pt_zero.symm, pt_one.symm⟩⟩, hb, rim_of_no_chord hc hM hk hb hex⟩

end SeifertSurface

end QOU.MathlibExt.PL
