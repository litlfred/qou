/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Germ

set_option autoImplicit false

/-!
# The rim of a surface above a level

Let a closed triangulated surface have a germ at each point of the level `c` where it goes above the level. The directions
of the half-strips are given by a field `d` (`Above`).

* `Above.out`, `Above.inn`, `Above.next` : the rim is a union of disjoint loops.
* `Above.par` : along an edge of the rim the field `d` changes only in the direction of the edge.
* `Above.exists_wall` : up to some height above the level the surface is the union of the walls over the edges of the rim.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {S : Type} [Fintype S] [DecidableEq S]

/-- **A surface with a germ at each point of a level.** -/
structure Above (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (d : (Fin 3 → ℝ) → Fin 3 → ℝ) : Prop where
  closed : bd Q.P univ = ∅
  simple : ∀ t u, Set.range (Q.P t) = Set.range (Q.P u) → t = u
  side : Q.OneSided φ c
  d1 : ∀ x, φ (d x) = 1
  germ : ∀ x ∈ area ℝ Q.P univ, φ x = c →
    (∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → φ y ≤ c) ∨ ∃ u u', Germ φ (area ℝ Q.P univ) x (d x) u u'

/-- The wall over the segment from `a` to `b`, up to the height `r`. -/
def wall (d : (Fin 3 → ℝ) → Fin 3 → ℝ) (a b : Fin 3 → ℝ) (r : ℝ) : Set (Fin 3 → ℝ) :=
  {y | ∃ t s : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ 0 ≤ s ∧ s ≤ r ∧ y = a + t • (b - a) + s • ((1 - t) • d a + t • d b)}

lemma wall_eq_image (d : (Fin 3 → ℝ) → Fin 3 → ℝ) (a b : Fin 3 → ℝ) (r : ℝ) :
    ∃ K : Set (ℝ × ℝ), K = Set.Icc 0 1 ×ˢ Set.Icc 0 r ∧
      wall d a b r = (fun q : ℝ × ℝ => a + q.1 • (b - a) + q.2 • ((1 - q.1) • d a + q.1 • d b)) '' K := by
  refine ⟨_, rfl, ?_⟩
  ext y
  constructor
  · rintro ⟨t, s, h1, h2, h3, h4, rfl⟩; exact ⟨(t, s), ⟨⟨h1, h2⟩, h3, h4⟩, rfl⟩
  · rintro ⟨⟨t, s⟩, ⟨⟨h1, h2⟩, h3, h4⟩, rfl⟩; exact ⟨t, s, h1, h2, h3, h4, rfl⟩

lemma isClosed_wall (d : (Fin 3 → ℝ) → Fin 3 → ℝ) (a b : Fin 3 → ℝ) (r : ℝ) : IsClosed (wall d a b r) := by
  obtain ⟨K, rfl, h⟩ := wall_eq_image d a b r
  rw [h]
  exact ((isCompact_Icc.prod isCompact_Icc).image (by fun_prop)).isClosed

namespace Above

variable {Q : Triangles S} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {d : (Fin 3 → ℝ) → Fin 3 → ℝ} {a b x : Fin 3 → ℝ}

include φ c d in
/-- An edge of the rim: its ends are at the level, and it is an edge of a triangle above the level. -/
lemma edge (H : Above Q φ c d) (h : (a, b) ∈ bd Q.P (Q.up φ c)) :
    φ a = c ∧ φ b = c ∧ a ≠ b ∧ ∃ z, c < φ z ∧ convexHull ℝ {a, b, z} ⊆ area ℝ Q.P univ := by
  obtain ⟨h1, h2⟩ := mem_bd.1 h
  obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 h1
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
  have h3 : (Q.P t (k + 1), Q.P t k) ∈ dirs Q.P univ := by
    by_contra hcon
    have : (Q.P t k, Q.P t (k + 1)) ∈ bd Q.P univ := mem_bd.2 ⟨mem_dirs.2 ⟨t, mem_univ _, k, rfl⟩, hcon⟩
    rw [H.closed] at this; exact absurd this (notMem_empty _)
  obtain ⟨u, -, l, hl⟩ := mem_dirs.1 h3
  have hu : u ∉ Q.up φ c := fun hu => h2 (mem_dirs.2 ⟨u, hu, l, hl⟩)
  have hu' : ∀ k, φ (Q.P u k) ≤ c := fun k => not_lt.1 fun h => hu (Triangles.mem_up.2 ⟨k, h⟩)
  obtain ⟨l1, l2⟩ := Prod.ext_iff.1 hl
  change Q.P u l = Q.P t (k + 1) at l1
  change Q.P u (l + 1) = Q.P t k at l2
  have k1 : φ (Q.P t k) = c := le_antisymm (l2 ▸ hu' _) (H.side.le ht _)
  have k2 : φ (Q.P t (k + 1)) = c := le_antisymm (l1 ▸ hu' _) (H.side.le ht _)
  refine ⟨k1, k2, fun h => absurd (Q.injective t h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k), Q.P t (k + 1 + 1), ?_, ?_⟩
  · obtain ⟨n, hn⟩ := Triangles.mem_up.1 ht
    rcases (by decide : ∀ l n : Fin 3, n = l ∨ n = l + 1 ∨ n = l + 1 + 1) k n with rfl | rfl | rfl
    exacts [absurd hn k1.not_gt, absurd hn k2.not_gt, hn]
  · refine (convexHull_mono ?_).trans (Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) (mem_univ t))
    rintro _ (rfl | rfl | rfl) <;> exact ⟨_, rfl⟩

lemma level_of_mem (ha : φ a = c) (hb : φ b = c) (hx : x ∈ segment ℝ a b) : φ x = c := by
  obtain ⟨s, t, h1, h2, h3, rfl⟩ := hx
  rw [map_add, map_smul, map_smul, ha, hb, ← add_smul, h3, one_smul]

/-- **On the rim** there are germs, and the edge has their directions. -/
lemma germ_of_edge (H : Above Q φ c d) (h : (a, b) ∈ bd Q.P (Q.up φ c)) (hx : x ∈ segment ℝ a b) :
    ∃ u u', Germ φ (area ℝ Q.P univ) x (d x) u u' ∧
      (a ≠ x → ∃ κ : ℝ, 0 < κ ∧ (a - x = κ • u ∨ a - x = κ • u')) ∧ (b ≠ x → ∃ κ : ℝ, 0 < κ ∧ (b - x = κ • u ∨ b - x = κ • u')) ∧
        ∀ z, c < φ z → convexHull ℝ {a, b, z} ⊆ area ℝ Q.P univ → ∃ μ : ℝ, z - x = (φ z - c) • d x + μ • (b - a) := by
  obtain ⟨ha, hb, hab, z, hz, hT⟩ := H.edge h
  have hxc := level_of_mem ha hb hx
  have hseg : segment ℝ a b ⊆ convexHull ℝ {a, b, z} := (convex_convexHull ℝ _).segment_subset
    (subset_convexHull ℝ _ (Or.inl rfl)) (subset_convexHull ℝ _ (Or.inr (Or.inl rfl)))
  rcases H.germ x (hT (hseg hx)) hxc with g | ⟨u, u', g⟩
  · obtain ⟨ε, h0, hε⟩ := exists_small_comb g (z - x) 0
    have hm : 0 < min ε 1 := lt_min h0 one_pos
    have h1 := hε (min ε 1 / 2) 0 (by rw [abs_of_pos (by linarith)]; linarith [min_le_left ε 1]) (by simpa using h0)
    have h2 : x + (min ε 1 / 2) • (z - x) ∈ convexHull ℝ {a, b, z} := by
      have := (convex_convexHull ℝ {a, b, z}) (hseg hx) (subset_convexHull ℝ _ (Or.inr (Or.inr rfl)) : z ∈ _)
        (a := 1 - min ε 1 / 2) (b := min ε 1 / 2) (by linarith [min_le_right ε 1]) (by linarith) (by ring)
      rwa [show (1 - min ε 1 / 2) • x + (min ε 1 / 2) • z = x + (min ε 1 / 2) • (z - x) by module] at this
    rw [smul_zero, add_zero] at h1
    have h3 := h1 (hT h2)
    rw [map_add, map_smul, map_sub, hxc, smul_eq_mul] at h3
    nlinarith
  · have key : ∀ z, c < φ z → convexHull ℝ {a, b, z} ⊆ area ℝ Q.P univ → ∀ w, w = a ∨ w = b → w ≠ x →
        (∃ κ : ℝ, 0 < κ ∧ (w - x = κ • u ∨ w - x = κ • u')) ∧ ∃ μ : ℝ, z - x = (φ z - φ x) • d x + μ • (w - x) := by
      intro z hz hT w hw hwx
      have hseg : segment ℝ a b ⊆ convexHull ℝ {a, b, z} := (convex_convexHull ℝ _).segment_subset
        (subset_convexHull ℝ _ (Or.inl rfl)) (subset_convexHull ℝ _ (Or.inr (Or.inl rfl)))
      refine g.triangle (Set.Subset.trans ?_ hT) ?_ (by rwa [hxc]) hwx
      · refine convexHull_min ?_ (convex_convexHull ℝ _)
        rintro _ (rfl | rfl | rfl)
        · exact hseg hx
        · rcases hw with rfl | rfl
          exacts [subset_convexHull ℝ _ (Or.inl rfl), subset_convexHull ℝ _ (Or.inr (Or.inl rfl))]
        · exact subset_convexHull ℝ _ (Or.inr (Or.inr rfl))
      · rcases hw with rfl | rfl; exacts [ha.trans hxc.symm, hb.trans hxc.symm]
    refine ⟨u, u', g, fun h => (key z hz hT a (Or.inl rfl) h).1, fun h => (key z hz hT b (Or.inr rfl) h).1, fun z hz hT => ?_⟩
    rw [segment_eq_image'] at hx
    obtain ⟨s, -, rfl⟩ := hx
    dsimp only at key hxc ⊢
    by_cases h1 : a = a + s • (b - a)
    · obtain ⟨-, μ, hμ⟩ := key z hz hT b (Or.inr rfl) fun h2 => hab (h1.trans h2.symm)
      exact ⟨μ * (1 - s), by rw [hμ, hxc]; module⟩
    · obtain ⟨-, μ, hμ⟩ := key z hz hT a (Or.inl rfl) h1
      exact ⟨-(μ * s), by rw [hμ, hxc]; module⟩

/-- **Along an edge the field changes only in the direction of the edge.** -/
lemma par (H : Above Q φ c d) (h : (a, b) ∈ bd Q.P (Q.up φ c)) (hx : x ∈ segment ℝ a b) : ∃ k : ℝ, d x - d a = k • (b - a) := by
  obtain ⟨ha, hb, hab, z, hz, hT⟩ := H.edge h
  obtain ⟨-, -, -, -, -, h1⟩ := H.germ_of_edge h hx
  obtain ⟨-, -, -, -, -, h2⟩ := H.germ_of_edge h (left_mem_segment ℝ a b)
  obtain ⟨μ, h1⟩ := h1 z hz hT
  obtain ⟨ν, h2⟩ := h2 z hz hT
  rw [segment_eq_image'] at hx
  obtain ⟨s, -, rfl⟩ := hx
  dsimp only at h1 ⊢
  have h0 : φ z - c ≠ 0 := by linarith
  refine ⟨(φ z - c)⁻¹ * (ν - μ - s), ?_⟩
  have : (φ z - c) • (d (a + s • (b - a)) - d a) = (ν - μ - s) • (b - a) := by
    have e1 : (φ z - c) • d (a + s • (b - a)) = z - (a + s • (b - a)) - μ • (b - a) := by rw [h1]; abel
    have e2 : (φ z - c) • d a = z - a - ν • (b - a) := by rw [h2]; abel
    rw [smul_sub, e1, e2]; module
  rw [mul_smul, ← this, smul_smul, inv_mul_cancel₀ h0, one_smul]

/-! ## Loops -/

/-- Two edges of triangles from `x` in the same direction have the same end. -/
lemma eq_of_dir {v w u : Fin 3 → ℝ} {κ κ' : ℝ} (hv : (x, v) ∈ dirs Q.P univ ∨ (v, x) ∈ dirs Q.P univ)
    (hw : (x, w) ∈ dirs Q.P univ ∨ (w, x) ∈ dirs Q.P univ) (h0 : 0 < κ) (h0' : 0 < κ') (h : v - x = κ • u) (h' : w - x = κ' • u) :
    v = w := by
  have vert : ∀ {v}, (x, v) ∈ dirs Q.P univ ∨ (v, x) ∈ dirs Q.P univ → ∃ t k, Q.P t k = v := fun h => by
    rcases h with h | h <;> obtain ⟨t, -, k, h⟩ := mem_dirs.1 h
    exacts [⟨t, k + 1, congrArg Prod.snd h⟩, ⟨t, k, congrArg Prod.fst h⟩]
  have key : ∀ {v w : Fin 3 → ℝ} {κ κ' : ℝ}, (∃ t k, Q.P t k = v) → (x, w) ∈ dirs Q.P univ ∨ (w, x) ∈ dirs Q.P univ → 0 < κ → κ < κ' →
      v - x = κ • u → w - x = κ' • u → False := by
    rintro _ w κ κ' ⟨t, k, rfl⟩ hw h0 hlt h h'
    have hm : Q.P t k ∈ openSegment ℝ x w := by
      rw [openSegment_eq_image']
      refine ⟨κ / κ', ⟨div_pos h0 (h0.trans hlt), (div_lt_one (h0.trans hlt)).2 hlt⟩, ?_⟩
      dsimp only
      rw [h', smul_smul, div_mul_cancel₀ _ (h0.trans hlt).ne', ← h]; abel
    rcases hw with hw | hw <;> obtain ⟨s, -, l, hl⟩ := mem_dirs.1 hw <;> obtain ⟨l1, l2⟩ := Prod.ext_iff.1 hl
    · change Q.P s l = x at l1
      change Q.P s (l + 1) = w at l2
      rw [← l1, ← l2] at hm
      exact Q.vertex_notMem_openSegment t s k l hm
    · change Q.P s l = w at l1
      change Q.P s (l + 1) = x at l2
      rw [← l1, ← l2, openSegment_symm] at hm
      exact Q.vertex_notMem_openSegment t s k l hm
  rcases lt_trichotomy κ κ' with g | rfl | g
  · exact (key (vert hv) hw h0 g h h').elim
  · exact sub_left_injective (h.trans h'.symm)
  · exact (key (vert hw) hv h0' g h' h).elim

/-- At a vertex of the rim there are at most two edges of the rim. -/
lemma three (H : Above Q φ c d) {w : Fin 3 → Fin 3 → ℝ}
    (hw : ∀ i, (x, w i) ∈ bd Q.P (Q.up φ c) ∨ (w i, x) ∈ bd Q.P (Q.up φ c)) : ∃ i j, i ≠ j ∧ w i = w j := by
  obtain ⟨u, u', g, -⟩ : ∃ u u', Germ φ (area ℝ Q.P univ) x (d x) u u' ∧ True := by
    rcases hw 0 with h | h
    · obtain ⟨u, u', g, -⟩ := H.germ_of_edge h (left_mem_segment ℝ _ _); exact ⟨u, u', g, trivial⟩
    · obtain ⟨u, u', g, -⟩ := H.germ_of_edge h (right_mem_segment ℝ _ _); exact ⟨u, u', g, trivial⟩
  have hdir : ∀ i, ∃ κ : ℝ, 0 < κ ∧ (w i - x = κ • u ∨ w i - x = κ • u') := by
    intro i
    have hseg : ∀ {a b z : Fin 3 → ℝ}, x = a ∨ x = b → ∀ w, w = a ∨ w = b → convexHull ℝ {x, w, z} ⊆ convexHull ℝ {a, b, z} :=
      fun hx w hw => convexHull_mono (by rintro _ (rfl | rfl | rfl) <;> aesop)
    rcases hw i with h | h
    · obtain ⟨ha, hb, hab, z, hz, hT⟩ := H.edge h
      exact (g.triangle ((hseg (Or.inl rfl) _ (Or.inr rfl)).trans hT) (hb.trans ha.symm) (by rwa [ha]) hab.symm).1
    · obtain ⟨ha, hb, hab, z, hz, hT⟩ := H.edge h
      exact (g.triangle ((hseg (Or.inr rfl) _ (Or.inl rfl)).trans hT) (ha.trans hb.symm) (by rwa [hb]) hab).1
  have hd : ∀ i, (x, w i) ∈ dirs Q.P univ ∨ (w i, x) ∈ dirs Q.P univ := fun i => (hw i).imp
    (fun h => PlaneCrossing.dirs_mono (subset_univ _) (mem_bd.1 h).1) fun h => PlaneCrossing.dirs_mono (subset_univ _) (mem_bd.1 h).1
  choose κ h0 h1 using hdir
  have fin : ∀ i j, i ≠ j → ((w i - x = κ i • u ∧ w j - x = κ j • u) ∨ (w i - x = κ i • u' ∧ w j - x = κ j • u')) →
      ∃ i j, i ≠ j ∧ w i = w j := fun i j hij h => ⟨i, j, hij, by
    rcases h with ⟨h2, h3⟩ | ⟨h2, h3⟩ <;> exact eq_of_dir (hd i) (hd j) (h0 i) (h0 j) h2 h3⟩
  rcases h1 0 with g0 | g0 <;> rcases h1 1 with g1 | g1 <;> rcases h1 2 with g2 | g2
  exacts [fin 0 1 (by decide) (Or.inl ⟨g0, g1⟩), fin 0 1 (by decide) (Or.inl ⟨g0, g1⟩), fin 0 2 (by decide) (Or.inl ⟨g0, g2⟩),
    fin 1 2 (by decide) (Or.inr ⟨g1, g2⟩), fin 1 2 (by decide) (Or.inl ⟨g1, g2⟩), fin 0 2 (by decide) (Or.inr ⟨g0, g2⟩),
    fin 0 1 (by decide) (Or.inr ⟨g0, g1⟩), fin 0 1 (by decide) (Or.inr ⟨g0, g1⟩)]

lemma three' (H : Above Q φ c d) {v₁ v₂ v₃ : Fin 3 → ℝ} (h1 : (x, v₁) ∈ bd Q.P (Q.up φ c) ∨ (v₁, x) ∈ bd Q.P (Q.up φ c))
    (h2 : (x, v₂) ∈ bd Q.P (Q.up φ c) ∨ (v₂, x) ∈ bd Q.P (Q.up φ c)) (h3 : (x, v₃) ∈ bd Q.P (Q.up φ c) ∨ (v₃, x) ∈ bd Q.P (Q.up φ c)) :
    v₁ = v₂ ∨ v₁ = v₃ ∨ v₂ = v₃ := by
  obtain ⟨i, j, hij, h⟩ := H.three (w := ![v₁, v₂, v₃]) (by intro i; fin_cases i <;> assumption)
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | skip
  exacts [Or.inl h, Or.inr (Or.inl h), Or.inl h.symm, Or.inr (Or.inr h), Or.inr (Or.inl h.symm), Or.inr (Or.inr h.symm)]

lemma asymm (h : (a, b) ∈ bd Q.P (Q.up φ c)) : (b, a) ∉ bd Q.P (Q.up φ c) := fun h' => (mem_bd.1 h).2 (mem_bd.1 h').1

omit [DecidableEq S] in
lemma next (h : (a, b) ∈ bd Q.P (Q.up φ c)) : ∃ v, (b, v) ∈ bd Q.P (Q.up φ c) := exists_next Q.coh h

lemma out (H : Above Q φ c d) {b' : Fin 3 → ℝ} (h : (a, b) ∈ bd Q.P (Q.up φ c)) (h' : (a, b') ∈ bd Q.P (Q.up φ c)) : b = b' := by
  obtain ⟨v, hv⟩ := exists_prev Q.coh h
  rcases H.three' (Or.inl h) (Or.inl h') (Or.inr hv) with e | rfl | rfl
  exacts [e, absurd hv (asymm h), absurd hv (asymm h')]

lemma inn (H : Above Q φ c d) {a' : Fin 3 → ℝ} (h : (a, b) ∈ bd Q.P (Q.up φ c)) (h' : (a', b) ∈ bd Q.P (Q.up φ c)) : a = a' := by
  obtain ⟨v, hv⟩ := next h
  rcases H.three' (Or.inr h) (Or.inr h') (Or.inl hv) with e | rfl | rfl
  exacts [e, absurd hv (asymm h), absurd hv (asymm h')]

/-! ## The walls -/

/-- **Near a point of the level the surface above the level consists of the walls.** -/
theorem eventually_wall (H : Above Q φ c d) (hx : φ x = c) :
    ∀ᶠ y in 𝓝 x, c < φ y → (y ∈ area ℝ Q.P univ ↔ ∃ e ∈ bd Q.P (Q.up φ c), y ∈ wall d e.1 e.2 1) := by
  have hclW : IsClosed (⋃ e ∈ (bd Q.P (Q.up φ c) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))), wall d e.1 e.2 1) :=
    Set.Finite.isClosed_biUnion (Finset.finite_toSet _) fun e _ => isClosed_wall _ _ _ _
  -- a point of a wall at the level is on the edge
  have base : ∀ e ∈ bd Q.P (Q.up φ c), x ∈ wall d e.1 e.2 1 → x ∈ segment ℝ e.1 e.2 := by
    rintro ⟨a, b⟩ he ⟨t, s, h1, h2, h3, h4, h5⟩
    obtain ⟨ha, hb, -⟩ := H.edge he
    have : φ x = c + s := by
      rw [h5]; simp only [map_add, map_smul, map_sub, ha, hb, H.d1, smul_eq_mul]; ring
    have : s = 0 := by linarith
    rw [segment_eq_image']
    exact ⟨t, ⟨h1, h2⟩, by rw [h5, this, zero_smul, add_zero]⟩
  by_cases hxA : x ∈ area ℝ Q.P univ
  swap
  · have hxW : x ∉ ⋃ e ∈ (bd Q.P (Q.up φ c) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))), wall d e.1 e.2 1 := fun h => by
      obtain ⟨⟨a, b⟩, he, h⟩ := Set.mem_iUnion₂.1 h
      obtain ⟨-, -, -, z, -, hT⟩ := H.edge (mem_coe.1 he)
      have hseg : segment ℝ a b ⊆ convexHull ℝ {a, b, z} := (convex_convexHull ℝ _).segment_subset
        (subset_convexHull ℝ _ (Or.inl rfl)) (subset_convexHull ℝ _ (Or.inr (Or.inl rfl)))
      exact hxA (hT (hseg (base _ (mem_coe.1 he) h)))
    filter_upwards [(isClosed_area Q univ).isOpen_compl.mem_nhds hxA, hclW.isOpen_compl.mem_nhds hxW] with y h1 h2 _
    exact ⟨fun h => absurd h h1, fun ⟨e, he, h⟩ => absurd (Set.mem_iUnion₂.2 ⟨e, mem_coe.2 he, h⟩) h2⟩
  rcases H.germ x hxA hx with g | ⟨u, u', g⟩
  · have hxW : x ∉ ⋃ e ∈ (bd Q.P (Q.up φ c) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))), wall d e.1 e.2 1 := fun h => by
      obtain ⟨⟨a, b⟩, he, h⟩ := Set.mem_iUnion₂.1 h
      obtain ⟨v, v', g', -⟩ := H.germ_of_edge (mem_coe.1 he) (base _ (mem_coe.1 he) h)
      obtain ⟨ε₁, h01, hε₁⟩ := exists_small_comb g (d x) 0
      obtain ⟨ε₂, h02, hε₂⟩ := exists_small_comb g'.near (d x) 0
      obtain ⟨ε, h0, i1, i2⟩ : ∃ ε > 0, ε ≤ ε₁ ∧ ε ≤ ε₂ := ⟨min ε₁ ε₂, lt_min h01 h02, min_le_left _ _, min_le_right _ _⟩
      have h1 := hε₁ (ε / 2) 0 (by rw [abs_of_pos (by linarith)]; linarith) (by simpa using h01)
      have h2 := hε₂ (ε / 2) 0 (by rw [abs_of_pos (by linarith)]; linarith) (by simpa using h02)
      rw [smul_zero, add_zero] at h1 h2
      have hl : φ (x + (ε / 2) • d x) = c + ε / 2 := by simp [H.d1, hx]
      rw [hl, hx] at h2; rw [hl] at h1
      have := h1 ((h2 (by linarith)).2 ⟨0, le_rfl, Or.inl (by rw [zero_smul, add_zero]; congr 2; ring)⟩)
      linarith
    filter_upwards [g, hclW.isOpen_compl.mem_nhds hxW] with y h1 h2 h3
    exact ⟨fun h => absurd (h1 h) (not_le.2 h3), fun ⟨e, he, h⟩ => absurd (Set.mem_iUnion₂.2 ⟨e, mem_coe.2 he, h⟩) h2⟩
  -- the walls are in the half-strips
  have h1 : ∀ e ∈ bd Q.P (Q.up φ c), ∀ᶠ y in 𝓝 x, c < φ y → y ∈ wall d e.1 e.2 1 → y ∈ area ℝ Q.P univ := by
    rintro ⟨a, b⟩ he
    by_cases hxe : x ∈ wall d a b 1
    swap
    · filter_upwards [(isClosed_wall d a b 1).isOpen_compl.mem_nhds hxe] with y h1 _ h2
      exact absurd h2 h1
    have hxs := base _ he hxe
    obtain ⟨ha, hb, hab, -⟩ := H.edge he
    obtain ⟨k, hk⟩ := H.par he (right_mem_segment ℝ a b)
    obtain ⟨ρ, hρ⟩ := H.par he hxs
    obtain ⟨v, v', g', ga, gb, -⟩ := H.germ_of_edge he hxs
    have hk1 : ∀ᶠ y in 𝓝 x, |φ y - c| * |k| < 1 := by
      have : ContinuousAt (fun y => |φ y - c| * |k|) x := by
        have := φ.continuous_of_finiteDimensional
        fun_prop
      exact this.eventually (gt_mem_nhds (by simp [hx]))
    filter_upwards [g'.near, hk1] with y hy hy1 hyc ⟨t, s, t0, t1, s0, s1, hw⟩
    have hs : φ y - c = s := by
      rw [hw]; simp only [map_add, map_smul, map_sub, ha, hb, H.d1, smul_eq_mul]; ring
    rw [hs, abs_of_nonneg s0] at hy1
    rw [hx, hs] at hy
    have h1k : 0 ≤ 1 + s * k := by
      have := mul_le_mul_of_nonneg_left (neg_abs_le k) s0; nlinarith
    have hy' : ∀ w, w = a ∨ w = b → w ≠ x → ∀ β : ℝ, 0 ≤ β → y = x + β • (w - x) + s • d x → y ∈ area ℝ Q.P univ := by
      intro w hw' hwx β hβ e
      obtain ⟨κ, h0, h⟩ : ∃ κ : ℝ, 0 < κ ∧ (w - x = κ • v ∨ w - x = κ • v') := by
        rcases hw' with rfl | rfl; exacts [ga hwx, gb hwx]
      refine (hy hyc).2 ⟨β * κ, mul_nonneg hβ h0.le, h.imp (fun h => ?_) fun h => ?_⟩ <;> rw [e, h, smul_smul]
    have hdb : d b = d a + k • (b - a) := by rw [← hk]; abel
    have hdx : d x = d a + ρ • (b - a) := by rw [← hρ]; abel
    by_cases hxa : x = a
    · subst hxa
      exact hy' b (Or.inr rfl) hab.symm (t * (1 + s * k)) (mul_nonneg t0 h1k) (by rw [hw, hdb]; module)
    by_cases hxb : x = b
    · subst hxb
      refine hy' a (Or.inl rfl) hab ((1 - t) * (1 + s * k)) (mul_nonneg (by linarith) h1k) ?_
      rw [hw, hdb]; module
    rw [segment_eq_image'] at hxs
    obtain ⟨t₀, ⟨h2, h3⟩, h4⟩ := hxs
    dsimp only at h4
    have h2' : 0 < t₀ := lt_of_le_of_ne h2 fun h => hxa (by rw [← h4, ← h]; simp)
    have h3' : t₀ < 1 := lt_of_le_of_ne h3 fun h => hxb (by rw [← h4, h]; simp)
    set θ := t - t₀ + s * (t * k - ρ) with hθ
    have e : y = x + θ • (b - a) + s • d x := by rw [hw, hdx, hdb, ← h4, hθ]; module
    rcases le_total 0 θ with h5 | h5
    · refine hy' b (Or.inr rfl) (Ne.symm hxb) (θ / (1 - t₀)) (div_nonneg h5 (by linarith)) ?_
      have : b - x = (1 - t₀) • (b - a) := by rw [← h4]; module
      rw [this, smul_smul, div_mul_cancel₀ _ (by linarith)]; exact e
    · refine hy' a (Or.inl rfl) (Ne.symm hxa) (-θ / t₀) (div_nonneg (by linarith) h2) ?_
      have : a - x = (-t₀) • (b - a) := by rw [← h4]; module
      rw [this, smul_smul, show -θ / t₀ * -t₀ = θ by rw [mul_neg, div_mul_cancel₀ _ h2'.ne']; ring]; exact e
  -- each half-strip is in a wall
  have h2 : ∀ {u u' : Fin 3 → ℝ}, Germ φ (area ℝ Q.P univ) x (d x) u u' → ∀ᶠ y in 𝓝 x, c < φ y →
      ∀ α : ℝ, 0 ≤ α → y = x + α • u + (φ y - c) • d x → ∃ e ∈ bd Q.P (Q.up φ c), y ∈ wall d e.1 e.2 1 := by
    intro u u' g
    obtain ⟨⟨a, b⟩, he, hxs, α₀, hα₀, hx'⟩ := g.exists_rim H.side H.simple hx
    obtain ⟨w, hw, κ, hκ, hwx⟩ := exists_end hα₀ g.ne hxs hx'
    dsimp only at hxs hx' hw
    obtain ⟨ha, hb, hab, -⟩ := H.edge he
    obtain ⟨k, hk⟩ := H.par he (right_mem_segment ℝ a b)
    obtain ⟨ρ, hρ⟩ := H.par he hxs
    have hdb : d b = d a + k • (b - a) := by rw [← hk]; abel
    have hdx : d x = d a + ρ • (b - a) := by rw [← hρ]; abel
    rw [segment_eq_image'] at hxs
    obtain ⟨t₀, ⟨h2, h3⟩, h4⟩ := hxs
    dsimp only at h4
    -- the direction `u` along the edge
    obtain ⟨σ, hσ, hσ0, hσ1⟩ : ∃ σ : ℝ, u = σ • (b - a) ∧ (t₀ = 0 → 0 < σ) ∧ (t₀ = 1 → σ < 0) := by
      have hu : u = κ⁻¹ • (w - x) := by rw [hwx, smul_smul, inv_mul_cancel₀ hκ.ne', one_smul]
      have hwx' : w ≠ x := fun h => g.ne (by rw [hu, h, sub_self, smul_zero])
      rcases hw with rfl | rfl
      · refine ⟨κ⁻¹ * (-t₀), by rw [hu, ← h4]; module, fun h => absurd ?_ hwx', fun h => ?_⟩
        · rw [← h4, h]; simp
        · rw [h]; simpa using hκ
      · refine ⟨κ⁻¹ * (1 - t₀), by rw [hu, ← h4]; module, fun h => ?_, fun h => absurd ?_ hwx'⟩
        · rw [h]; simpa using hκ
        · rw [← h4, h]; simp
    have hba : b - a ≠ 0 := sub_ne_zero.2 hab.symm
    have hσn : σ ≠ 0 := fun h => g.ne (by rw [hσ, h, zero_smul])
    -- the conditions on the parameter of the point in the wall
    set D := 1 / (|k| + |ρ| + 1) with hD
    have hD0 : 0 < |k| + |ρ| + 1 := by positivity
    have hsmall : ∀ η : ℝ, 0 < η → ∀ᶠ y in 𝓝 x, |φ y - c| < η ∧ ‖y - x - (φ y - c) • d x‖ < η * ‖u‖ := by
      intro η hη
      have hφ := φ.continuous_of_finiteDimensional
      have c1 : ContinuousAt (fun y => |φ y - c|) x := by fun_prop
      have c2 : ContinuousAt (fun y => ‖y - x - (φ y - c) • d x‖) x := by fun_prop
      exact (c1.eventually (gt_mem_nhds (by simpa [hx] using hη))).and
        (c2.eventually (gt_mem_nhds (by simpa [hx] using mul_pos hη (norm_pos_iff.2 g.ne))))
    -- the parameter is in the unit interval
    have fin : ∃ η > 0, ∀ α s : ℝ, 0 ≤ α → α < η → 0 ≤ s → s < η → s ≤ 1 ∧ 0 < 1 + s * k ∧ 0 ≤ t₀ + α * σ + s * ρ ∧
        t₀ + α * σ + s * ρ ≤ 1 + s * k := by
      have hρ0 : t₀ = 0 → ρ = 0 := fun h => by
        have hxa : x = a := by rw [← h4, h]; simp
        rw [hxa, sub_self] at hρ
        exact (smul_eq_zero.1 hρ.symm).resolve_right hba
      have hρ1 : t₀ = 1 → ρ = k := fun h => by
        have hxb : x = b := by rw [← h4, h]; simp
        rw [hxb, hk] at hρ
        exact (smul_left_injective ℝ hba hρ).symm
      have hM : 0 < 2 * (|k| + |ρ| + |σ| + 1) := by positivity
      have est : ∀ {m η α s : ℝ}, 0 < m → η = m / (2 * (|k| + |ρ| + |σ| + 1)) → 0 ≤ α → α < η → 0 ≤ s → s < η →
          |α * σ| + |s * ρ| + |s * k| + s ≤ m := by
        intro m η α s hm hη h0 h1 h0' h1'
        have e : η * (2 * (|k| + |ρ| + |σ| + 1)) = m := by rw [hη, div_mul_cancel₀ _ hM.ne']
        rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg h0, abs_of_nonneg h0']
        have := mul_le_mul_of_nonneg_right h1.le (abs_nonneg σ)
        have := mul_le_mul_of_nonneg_right h1'.le (abs_nonneg ρ)
        have := mul_le_mul_of_nonneg_right h1'.le (abs_nonneg k)
        have hη0 : 0 ≤ η := h0.trans h1.le
        nlinarith [mul_nonneg hη0 (abs_nonneg σ), mul_nonneg hη0 (abs_nonneg ρ), mul_nonneg hη0 (abs_nonneg k)]
      by_cases t0 : t₀ = 0
      · refine ⟨_, div_pos (by norm_num : (0 : ℝ) < 1 / 2) hM, fun α s a1 a2 a3 a4 => ?_⟩
        have := est (by norm_num) rfl a1 a2 a3 a4
        rw [hρ0 t0, t0]
        have h5 := mul_nonneg a1 (hσ0 t0).le
        have := le_abs_self (α * σ); have := neg_abs_le (s * k); have := abs_nonneg (s * ρ); have := abs_nonneg (α * σ)
        have := abs_nonneg (s * k)
        refine ⟨by linarith, by linarith, by linarith, by linarith⟩
      by_cases t1 : t₀ = 1
      · refine ⟨_, div_pos (by norm_num : (0 : ℝ) < 1 / 2) hM, fun α s a1 a2 a3 a4 => ?_⟩
        have := est (by norm_num) rfl a1 a2 a3 a4
        rw [hρ1 t1, t1]
        have h5 := mul_nonneg a1 (neg_nonneg.2 (hσ1 t1).le)
        have := neg_abs_le (α * σ); have := neg_abs_le (s * k); have := abs_nonneg (s * ρ); have := abs_nonneg (α * σ)
        have := abs_nonneg (s * k)
        refine ⟨by linarith, by linarith, by linarith, by nlinarith⟩
      · have h2' : 0 < t₀ := lt_of_le_of_ne h2 (Ne.symm t0)
        have h3' : t₀ < 1 := lt_of_le_of_ne h3 t1
        have hm : 0 < min t₀ (1 - t₀) / 2 := by have := lt_min h2' (sub_pos.2 h3'); linarith
        refine ⟨_, div_pos hm hM, fun α s a1 a2 a3 a4 => ?_⟩
        have := est hm rfl a1 a2 a3 a4
        have := min_le_left t₀ (1 - t₀); have := min_le_right t₀ (1 - t₀)
        have := le_abs_self (α * σ); have := neg_abs_le (s * k); have := le_abs_self (s * ρ)
        have := neg_abs_le (α * σ); have := neg_abs_le (s * ρ)
        have := abs_nonneg (s * ρ); have := abs_nonneg (α * σ); have := abs_nonneg (s * k)
        refine ⟨by linarith, by linarith, by linarith, by linarith⟩
    obtain ⟨η, hη, hfin⟩ := fin
    filter_upwards [hsmall η hη] with y ⟨y1, y2⟩ hyc α hα hy
    set s := φ y - c with hs
    have hs0 : 0 < s := by rw [hs]; linarith
    rw [abs_of_pos hs0] at y1
    have hαη : α < η := by
      have : y - x - s • d x = α • u := by rw [hy]; abel
      rw [this, norm_smul, Real.norm_eq_abs, abs_of_nonneg hα] at y2
      exact lt_of_mul_lt_mul_right y2 (norm_nonneg _)
    obtain ⟨f1, f2, f3, f4⟩ := hfin α s hα hαη hs0.le y1
    refine ⟨(a, b), he, (t₀ + α * σ + s * ρ) / (1 + s * k), s, div_nonneg f3 f2.le, (div_le_one f2).2 f4, hs0.le, f1, ?_⟩
    dsimp only
    have e : ((t₀ + α * σ + s * ρ) / (1 + s * k)) * (1 + s * k) = t₀ + α * σ + s * ρ := div_mul_cancel₀ _ f2.ne'
    set τ := (t₀ + α * σ + s * ρ) / (1 + s * k)
    calc y = a + (t₀ + α * σ + s * ρ) • (b - a) + s • d a := by rw [hy, hσ, hdx, ← h4]; module
      _ = a + (τ * (1 + s * k)) • (b - a) + s • d a := by rw [e]
      _ = _ := by rw [hdb]; module
  have h1' : ∀ᶠ y in 𝓝 x, ∀ e : (bd Q.P (Q.up φ c)), c < φ y → y ∈ wall d e.1.1 e.1.2 1 → y ∈ area ℝ Q.P univ :=
    Filter.eventually_all.2 fun e => h1 e.1 e.2
  filter_upwards [h1', h2 g, h2 g.symm, g.near] with y h3 h4 h5 h6 h7
  rw [hx] at h6
  refine ⟨fun h => ?_, fun ⟨e, he, h⟩ => h3 ⟨e, he⟩ h7 h⟩
  obtain ⟨α, h8, h9 | h9⟩ := (h6 h7).1 h
  exacts [h4 h7 α h8 h9, h5 h7 α h8 h9]

/-- **Up to some height above the level the surface is the union of the walls.** -/
theorem exists_wall (H : Above Q φ c d) : ∃ δ > 0, ∀ y, c < φ y → φ y < c + δ →
    (y ∈ area ℝ Q.P univ ↔ ∃ e ∈ bd Q.P (Q.up φ c), y ∈ wall d e.1 e.2 1) := by
  set W := ⋃ e ∈ (bd Q.P (Q.up φ c) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))), wall d e.1 e.2 1 with hW
  have hWc := (bd Q.P (Q.up φ c)).finite_toSet.isCompact_biUnion (f := fun e => wall d e.1 e.2 1) fun e _ => by
    obtain ⟨K, rfl, h⟩ := wall_eq_image d e.1 e.2 1
    beta_reduce; rw [h]; exact (isCompact_Icc.prod isCompact_Icc).image (by fun_prop)
  have hAc := (univ : Finset S).finite_toSet.isCompact_biUnion (f := fun t => convexHull ℝ (Set.range (Q.P t))) fun t _ =>
    (Set.finite_range _).isCompact_convexHull ℝ
  set N := interior {y | c < φ y → (y ∈ area ℝ Q.P univ ↔ ∃ e ∈ bd Q.P (Q.up φ c), y ∈ wall d e.1 e.2 1)} with hN
  have hφ := φ.continuous_of_finiteDimensional
  have hK :=
    ((hAc.union hWc).inter_right (isClosed_le (f := fun _ => c) (g := φ) continuous_const hφ)).diff (isOpen_interior (s := {y | c < φ y → (y ∈ area ℝ Q.P univ ↔ ∃ e ∈ bd Q.P (Q.up φ c), y ∈ wall d e.1 e.2 1)}))
  have hmem : ∀ y, c < φ y → y ∈ area ℝ Q.P univ ∪ W → y ∉ ((area ℝ Q.P univ ∪ W) ∩ {y | c ≤ φ y}) \ N → y ∈ N :=
    fun y h1 h2 h3 => by_contra fun h => h3 ⟨⟨h2, h1.le⟩, h⟩
  have out : ∀ y, c < φ y → (y ∈ area ℝ Q.P univ ∪ W → y ∈ N) →
      (y ∈ area ℝ Q.P univ ↔ ∃ e ∈ bd Q.P (Q.up φ c), y ∈ wall d e.1 e.2 1) := fun y h1 h2 => by
    by_cases h : y ∈ area ℝ Q.P univ ∪ W
    · exact interior_subset (h2 h) h1
    · exact ⟨fun h' => absurd (Or.inl h') h, fun ⟨e, he, h'⟩ => absurd (Or.inr (Set.mem_iUnion₂.2 ⟨e, mem_coe.2 he, h'⟩)) h⟩
  rcases (((area ℝ Q.P univ ∪ W) ∩ {y | c ≤ φ y}) \ N).eq_empty_or_nonempty with h0 | h0
  · exact ⟨1, one_pos, fun y h1 _ => out y h1 fun h => hmem y h1 h (by rw [h0]; exact Set.notMem_empty _)⟩
  · obtain ⟨y₀, hy₀, hmin⟩ := hK.exists_isMinOn h0 hφ.continuousOn
    have hlt : c < φ y₀ := lt_of_le_of_ne hy₀.1.2 fun h =>
      hy₀.2 (mem_interior_iff_mem_nhds.2 (H.eventually_wall h.symm))
    refine ⟨φ y₀ - c, sub_pos.2 hlt, fun y h1 h2 => out y h1 fun h => hmem y h1 h fun h' => ?_⟩
    have := hmin h'
    simp only [Set.mem_setOf_eq] at this
    linarith

end Above

end QOU.MathlibExt.PL
