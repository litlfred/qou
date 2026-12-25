import Mathlib.Tactic
import Mathlib.Data.Fintype.Pi

set_option autoImplicit false

/-!
# Closed plaquette surfaces in `ℤ^d` have at least six faces (S6, epic `qou-f2xg`)

The vacuum-bubble argument for the Wilson loop needs a lower bound on the size of a closed
surface: a bubble with `m` faces only moves the strong-coupling series at order `u^m`. For `ℤ³`
the bound `6 ≤ |S|` is in `CubicalClosedSurfaceSix`; this file proves it in every dimension.

"Closed" means only that every edge of a face lies in a second face of the surface. Nothing is
assumed about orientation or coefficients, so the bound covers ℤ/3 junctions, where three faces
share an edge.

The proof has two steps.

1. **Three faces at every vertex** (`three_le_faces_at`). Two edges at the same corner fix the
   face (`face_of_two_edges`). A face at `u` has two edges at `u`; each lies in a second face, and
   those two faces are different, because if they were equal they would contain both edges and
   so be the first face.
2. **Levels** (`six_le_card`). Give each point the level `Σ_k x_k`. A face spans three levels, from
   its base corner to its far corner. Take a vertex `v` of least level and `w` of greatest level.
   Every face at `v` has base `v`, and every face at `w` has far corner `w`. If no face does both,
   the at least three faces at `v` and the at least three at `w` are six different faces. If one
   face runs from `v` to `w`, the surface spans only three levels, so every face's far corner has
   greatest level. Two different faces at `v` have different far corners (a face is fixed by its
   base and far corner), and the faces at those two far corners are two disjoint sets of at least
   three faces each.
-/

namespace QOU.StandardModel.CubicalClosedSurfaceAnyDim

variable {d : ℕ}

/-- A point of `ℤ^d`. -/
abbrev Pt (d : ℕ) := Fin d → ℤ

/-- The unit vector `e_i`. -/
def e (i : Fin d) : Pt d := Pi.single i 1

/-- A unit square in `ℤ^d`: base `v`, spanning the axes `i < j`. -/
structure Face (d : ℕ) where
  v : Pt d
  i : Fin d
  j : Fin d
  hij : i < j
  deriving DecidableEq

/-- Corner `(a, b)` of a face: `v + a e_i + b e_j`. -/
def corner (F : Face d) (a b : Bool) : Pt d :=
  F.v + (if a then e F.i else 0) + (if b then e F.j else 0)

/-- `u` is a corner of `F`. -/
def Mem (u : Pt d) (F : Face d) : Prop := ∃ a b, u = corner F a b

/-- Being a corner is decidable: there are only four corners to check. -/
instance (u : Pt d) (F : Face d) : Decidable (Mem u F) := by
  unfold Mem; infer_instance

/-- `{u, n}` is an edge of `F`. -/
def EdgeAt (F : Face d) (u n : Pt d) : Prop :=
  ∃ a b, u = corner F a b ∧ (n = corner F (!a) b ∨ n = corner F a (!b))

/-- **Closed:** every edge of a face lies in a second face. -/
def Closed (S : Finset (Face d)) : Prop :=
  ∀ F ∈ S, ∀ u n, EdgeAt F u n → ∃ G ∈ S, G ≠ F ∧ EdgeAt G u n

theorem e_apply_self (i : Fin d) : e i i = 1 := Pi.single_eq_same i 1

theorem e_apply_ne {i k : Fin d} (h : k ≠ i) : e i k = 0 := Pi.single_eq_of_ne h 1

/-- The sign `±1` of a flip. -/
def sgn (a : Bool) : ℤ := if a then -1 else 1

theorem sgn_ne_zero (a : Bool) : sgn a ≠ 0 := by cases a <;> simp [sgn]

theorem sgn_inj {a b : Bool} (h : sgn a = sgn b) : a = b := by
  cases a <;> cases b <;> simp_all [sgn]

theorem flipA (F : Face d) (a b : Bool) :
    corner F (!a) b - corner F a b = sgn a • e F.i := by
  cases a <;> simp [corner, sgn]

theorem flipB (F : Face d) (a b : Bool) :
    corner F a (!b) - corner F a b = sgn b • e F.j := by
  cases b <;> simp [corner, sgn]

/-- Signed unit vectors are equal only for the same axis and sign. -/
theorem unit_eq {x y : Fin d} {a b : Bool} (h : sgn a • e x = sgn b • e y) : x = y ∧ a = b := by
  have hx := congrFun h x
  simp only [Pi.smul_apply, e_apply_self, smul_eq_mul] at hx
  by_cases hxy : x = y
  · subst hxy
    simp only [e_apply_self, mul_one] at hx
    exact ⟨rfl, sgn_inj hx⟩
  · rw [e_apply_ne hxy, mul_zero, mul_one] at hx
    exact absurd hx (sgn_ne_zero a)

/-- Each step along an edge of `G` from `u` is a signed unit vector along `G.i` or `G.j`. -/
theorem edge_step {G : Face d} {u n : Pt d} (h : EdgeAt G u n) :
    ∃ a b, u = corner G a b ∧ (n - u = sgn a • e G.i ∨ n - u = sgn b • e G.j) := by
  obtain ⟨a, b, rfl, hn | hn⟩ := h
  · exact ⟨a, b, rfl, Or.inl (by rw [hn, flipA])⟩
  · exact ⟨a, b, rfl, Or.inr (by rw [hn, flipB])⟩

theorem corner_inj (G : Face d) {a1 b1 a2 b2 : Bool}
    (h : corner G a1 b1 = corner G a2 b2) : a1 = a2 ∧ b1 = b2 := by
  have hij : G.i ≠ G.j := G.hij.ne
  have hi := congrFun h G.i
  have hj := congrFun h G.j
  simp only [corner, Pi.add_apply] at hi hj
  have ei : e G.j G.i = 0 := e_apply_ne hij
  have ej : e G.i G.j = 0 := e_apply_ne hij.symm
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp only [Bool.false_eq_true, ite_false, ite_true, Pi.zero_apply, e_apply_self, ei, ej,
      add_zero] at hi hj <;> first | exact ⟨rfl, rfl⟩ | omega

theorem corner_cancel {F G : Face d} {a b : Bool} (hi : F.i = G.i) (hj : F.j = G.j)
    (h : corner F a b = corner G a b) : F.v = G.v := by
  simp only [corner, hi, hj] at h
  exact add_right_cancel (add_right_cancel h)

theorem face_ext {F G : Face d} (hv : F.v = G.v) (hi : F.i = G.i) (hj : F.j = G.j) : F = G := by
  cases F; cases G; simp_all

/-- **Two edges at a vertex determine the face.** -/
theorem face_of_two_edges (F G : Face d) (a b : Bool)
    (h1 : EdgeAt G (corner F a b) (corner F (!a) b))
    (h2 : EdgeAt G (corner F a b) (corner F a (!b))) : G = F := by
  have hF : F.i ≠ F.j := F.hij.ne
  obtain ⟨a1, b1, hu1, s1⟩ := edge_step h1
  obtain ⟨a2, b2, hu2, s2⟩ := edge_step h2
  rw [flipA] at s1
  rw [flipB] at s2
  rcases s1 with s1 | s1 <;> rcases s2 with s2 | s2
  · exact absurd ((unit_eq s1).1.trans (unit_eq s2).1.symm) hF
  · obtain ⟨hi, ha⟩ := unit_eq s1
    obtain ⟨hj, hb⟩ := unit_eq s2
    obtain ⟨ha12, hb12⟩ := corner_inj G (hu1.symm.trans hu2)
    have hu : corner F a b = corner G a b := by rw [hu1, ← ha, hb12, ← hb]
    exact (face_ext (corner_cancel hi hj hu) hi hj).symm
  · obtain ⟨hi, -⟩ := unit_eq s1
    obtain ⟨hj, -⟩ := unit_eq s2
    have := F.hij
    have := G.hij
    rw [hi, hj] at *
    exact absurd (lt_trans ‹G.j < G.i› ‹G.i < G.j›) (lt_irrefl _)
  · exact absurd ((unit_eq s1).1.trans (unit_eq s2).1.symm) hF

/-- **Step 1: at least three faces meet at every vertex** of a closed surface. -/
theorem three_le_faces_at (S : Finset (Face d)) (hS : Closed S) (F₀ : Face d) (hF₀ : F₀ ∈ S)
    (a b : Bool) : 3 ≤ (S.filter (fun G => Mem (corner F₀ a b) G)).card := by
  obtain ⟨G₁, hG₁, hG₁F, e₁⟩ :=
    hS F₀ hF₀ _ _ ⟨a, b, rfl, Or.inl rfl⟩
  obtain ⟨G₂, hG₂, hG₂F, e₂⟩ :=
    hS F₀ hF₀ _ _ ⟨a, b, rfl, Or.inr rfl⟩
  have h12 : G₁ ≠ G₂ := by
    intro h
    subst h
    exact hG₁F (face_of_two_edges F₀ G₁ a b e₁ e₂)
  have mem_of_edge : ∀ {G : Face d} {u n : Pt d}, EdgeAt G u n → Mem u G := by
    rintro G u n ⟨a', b', hu, -⟩; exact ⟨a', b', hu⟩
  have hsub : ({F₀, G₁, G₂} : Finset (Face d)) ⊆ S.filter (fun G => Mem (corner F₀ a b) G) := by
    intro G hG
    simp only [Finset.mem_insert, Finset.mem_singleton] at hG
    rcases hG with rfl | rfl | rfl
    · exact Finset.mem_filter.mpr ⟨hF₀, a, b, rfl⟩
    · exact Finset.mem_filter.mpr ⟨hG₁, mem_of_edge e₁⟩
    · exact Finset.mem_filter.mpr ⟨hG₂, mem_of_edge e₂⟩
  have hcard : ({F₀, G₁, G₂} : Finset (Face d)).card = 3 := by
    rw [Finset.card_insert_of_notMem, Finset.card_pair h12]
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
    exact ⟨Ne.symm hG₁F, Ne.symm hG₂F⟩
  exact hcard ▸ Finset.card_le_card hsub

/-! ### Steps 2 and 3: at least eight vertices, then double counting -/

/-- The four corners of a face. -/
def cornerSet (F : Face d) : Finset (Pt d) :=
  (Finset.univ : Finset (Bool × Bool)).image (fun ab => corner F ab.1 ab.2)

theorem mem_cornerSet {u : Pt d} {F : Face d} : u ∈ cornerSet F ↔ Mem u F := by
  simp only [cornerSet, Finset.mem_image, Finset.mem_univ, true_and, Prod.exists, Mem]
  constructor
  · rintro ⟨a, b, h⟩; exact ⟨a, b, h.symm⟩
  · rintro ⟨a, b, h⟩; exact ⟨a, b, h.symm⟩

theorem card_cornerSet (F : Face d) : (cornerSet F).card = 4 := by
  rw [cornerSet, Finset.card_image_of_injective]
  · rfl
  · rintro ⟨a1, b1⟩ ⟨a2, b2⟩ h
    obtain ⟨h1, h2⟩ := corner_inj F h
    exact Prod.ext h1 h2

/-- The vertices of a surface. -/
def verts (S : Finset (Face d)) : Finset (Pt d) := S.biUnion cornerSet

theorem mem_verts {S : Finset (Face d)} {u : Pt d} : u ∈ verts S ↔ ∃ F ∈ S, Mem u F := by
  simp [verts, mem_cornerSet]

/-- The level `Σ_k x_k` of a point. -/
def lev (p : Pt d) : ℤ := ∑ k, p k

theorem lev_add_e (p : Pt d) (i : Fin d) : lev (p + e i) = lev p + 1 := by
  simp only [lev, Pi.add_apply, Finset.sum_add_distrib, e, Fintype.sum_pi_single']

theorem lev_corner (F : Face d) (a b : Bool) :
    lev (corner F a b) = lev F.v + (if a then 1 else 0) + (if b then 1 else 0) := by
  cases a <;> cases b <;> simp [corner, lev_add_e]

theorem e_inj {a b : Fin d} (h : e a = e b) : a = b := by
  by_contra hab
  have := congrFun h a
  rw [e_apply_self, e_apply_ne hab] at this
  exact one_ne_zero this

theorem pair_inj {a b c c' : Fin d} (hab : a < b) (hcc : c < c')
    (h : e a + e b = e c + e c') : a = c ∧ b = c' := by
  have ha := congrFun h a
  have hb := congrFun h b
  simp only [Pi.add_apply, e, Pi.single_apply] at ha hb
  have hab' : a ≠ b := hab.ne
  have hcc' : c ≠ c' := hcc.ne
  split_ifs at ha hb <;> simp_all
  omega

/-- At a vertex of least level, every face has that vertex as its base corner. -/
theorem base_of_min {S : Finset (Face d)} {v : Pt d} (hmin : ∀ u ∈ verts S, lev v ≤ lev u)
    {F : Face d} (hF : F ∈ S) (hv : Mem v F) : F.v = v := by
  obtain ⟨a, b, rfl⟩ := hv
  have h00 := hmin (corner F false false) (mem_verts.mpr ⟨F, hF, false, false, rfl⟩)
  rw [lev_corner, lev_corner] at h00
  cases a <;> cases b <;> simp at h00 <;> first | omega | simp [corner]

/-- At a vertex of greatest level, every face has that vertex as its top corner. -/
theorem top_of_max {S : Finset (Face d)} {w : Pt d} (hmax : ∀ u ∈ verts S, lev u ≤ lev w)
    {F : Face d} (hF : F ∈ S) (hw : Mem w F) : corner F true true = w := by
  obtain ⟨a, b, rfl⟩ := hw
  have h11 := hmax (corner F true true) (mem_verts.mpr ⟨F, hF, true, true, rfl⟩)
  rw [lev_corner, lev_corner] at h11
  cases a <;> cases b <;> simp at h11 <;> first | rfl | omega

/-- Two faces with the same base and the same far corner are equal. -/
theorem face_eq_of_base_top {F G : Face d} (hv : F.v = G.v)
    (ht : corner F true true = corner G true true) : F = G := by
  simp only [corner, ite_true, hv, add_assoc] at ht
  obtain ⟨hi, hj⟩ := pair_inj F.hij G.hij (add_left_cancel ht)
  exact face_ext hv hi hj

/-- Every vertex of a closed surface lies on at least three of its faces. -/
theorem three_le_at_vertex {S : Finset (Face d)} (hS : Closed S) {u : Pt d}
    (hu : u ∈ verts S) : 3 ≤ (S.filter (Mem u)).card := by
  obtain ⟨F, hF, a, b, rfl⟩ := mem_verts.mp hu
  exact three_le_faces_at S hS F hF a b

/-- Two disjoint sets of at least three faces each force six faces. -/
theorem six_of_disjoint {S A B : Finset (Face d)} (hA : A ⊆ S) (hB : B ⊆ S)
    (hAB : Disjoint A B) (h3A : 3 ≤ A.card) (h3B : 3 ≤ B.card) : 6 ≤ S.card := by
  have := Finset.card_le_card (Finset.union_subset hA hB)
  rw [Finset.card_union_of_disjoint hAB] at this
  omega

/-- **Six-face bound in every dimension.** A nonempty closed surface of unit
plaquettes in `ℤ^d` has at least six faces. -/
theorem six_le_card {S : Finset (Face d)} (hS : Closed S) (hne : S.Nonempty) :
    6 ≤ S.card := by
  -- vertices of least and greatest level
  have hV : (verts S).Nonempty := by
    obtain ⟨F, hF⟩ := hne
    exact ⟨corner F false false, mem_verts.mpr ⟨F, hF, false, false, rfl⟩⟩
  obtain ⟨v, hv, hvmin⟩ := (verts S).exists_min_image lev hV
  obtain ⟨w, hw, hwmax⟩ := (verts S).exists_max_image lev hV
  set A := S.filter (Mem v)
  set B := S.filter (Mem w)
  have hA3 := three_le_at_vertex hS hv
  have hB3 := three_le_at_vertex hS hw
  have hAbase : ∀ F ∈ A, F.v = v := fun F hF =>
    base_of_min hvmin (Finset.mem_filter.mp hF).1 (Finset.mem_filter.mp hF).2
  have hBtop : ∀ F ∈ B, corner F true true = w := fun F hF =>
    top_of_max hwmax (Finset.mem_filter.mp hF).1 (Finset.mem_filter.mp hF).2
  by_cases hdis : Disjoint A B
  · exact six_of_disjoint (Finset.filter_subset _ _) (Finset.filter_subset _ _) hdis hA3 hB3
  -- some face runs from `v` to `w`: then every face's far corner has greatest level
  obtain ⟨F, hFA, hFB⟩ := Finset.not_disjoint_iff.mp hdis
  have hlw : lev w = lev v + 2 := by
    rw [← hBtop F hFB, lev_corner, hAbase F hFA]; simp; ring
  have htopmax : ∀ G ∈ S, ∀ u ∈ verts S, lev u ≤ lev (corner G true true) := by
    intro G hG u hu
    have h1 := hwmax u hu
    have h2 := hvmin (corner G false false) (mem_verts.mpr ⟨G, hG, false, false, rfl⟩)
    rw [lev_corner] at h2 ⊢
    simp at h2 ⊢
    omega
  -- two distinct faces at `v`, with distinct far corners
  obtain ⟨F₀, hF₀, F₁, hF₁, h01⟩ : ∃ F₀ ∈ A, ∃ F₁ ∈ A, F₀ ≠ F₁ := by
    obtain ⟨x, y, z, hx, hy, -, hxy, -, -⟩ := Finset.two_lt_card_iff.mp hA3
    exact ⟨x, hx, y, hy, hxy⟩
  have hF₀S := (Finset.mem_filter.mp hF₀).1
  have hF₁S := (Finset.mem_filter.mp hF₁).1
  have ht : corner F₀ true true ≠ corner F₁ true true := fun h =>
    h01 (face_eq_of_base_top ((hAbase F₀ hF₀).trans (hAbase F₁ hF₁).symm) h)
  have hm0 : corner F₀ true true ∈ verts S := mem_verts.mpr ⟨F₀, hF₀S, true, true, rfl⟩
  have hm1 : corner F₁ true true ∈ verts S := mem_verts.mpr ⟨F₁, hF₁S, true, true, rfl⟩
  refine six_of_disjoint (Finset.filter_subset (Mem (corner F₀ true true)) S)
    (Finset.filter_subset (Mem (corner F₁ true true)) S) ?_
    (three_le_at_vertex hS hm0) (three_le_at_vertex hS hm1)
  rw [Finset.disjoint_left]
  intro G hG0 hG1
  rw [Finset.mem_filter] at hG0 hG1
  apply ht
  rw [← top_of_max (htopmax F₀ hF₀S) hG0.1 hG0.2, ← top_of_max (htopmax F₁ hF₁S) hG1.1 hG1.2]

end QOU.StandardModel.CubicalClosedSurfaceAnyDim
