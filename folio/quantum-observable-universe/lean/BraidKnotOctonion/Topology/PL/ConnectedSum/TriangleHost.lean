/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Triangle

set_option autoImplicit false

/-!
# An arc on one side of a triangle

An arc `A` from `p` to `q` sits on the side `(a, b)` of a triangle `a, b, x`. Its closure by the
segment from `q` to `p` is `K₁`, and `K` is the triangle with the arc inserted.

* `deltaEquiv_of_apex` : when `x` lies on the other side of the plane of the arc, `K₁` and `K` are
  Δ-equivalent. Three Δ-moves take the segment `[q, p]` to the path `q, b, x, a, p`.
* `deltaEquiv_swing` : the apex can move from `x` to a point `y` outside the plane `a, b, x`, when
  the arc misses the two triangles that this move crosses.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap PolygonalLink

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-! ## A triangle as a cone -/

section cone

variable {ψ : E →ₗ[ℝ] ℝ} {d : ℝ} {x u v w y : E}

lemma apply_lineMap_lin (ψ : E →ₗ[ℝ] ℝ) (x y : E) (m : ℝ) :
    ψ (lineMap x y m) = (1 - m) * ψ x + m * ψ y := by
  rw [lineMap_apply_module, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]

lemma apply_segment (hu : ψ u = d) (hv : ψ v = d) (hy : y ∈ segment ℝ u v) : ψ y = d := by
  obtain ⟨γ, -, rfl⟩ := mem_segment_iff_lineMap.1 hy
  rw [apply_lineMap_lin, hu, hv]; ring

lemma exists_cone (hu : ψ u = d) (hv : ψ v = d) (hy : y ∈ convexHull ℝ {x, u, v}) :
    ∃ m : ℝ, ∃ y' ∈ segment ℝ u v, y = lineMap y' x m ∧ ψ y - d = m * (ψ x - d) := by
  rw [convexHull_insert (by simp), convexHull_pair] at hy
  simp only [mem_convexJoin, mem_singleton_iff, exists_eq_left] at hy
  obtain ⟨y', hy', hy⟩ := hy
  rw [segment_symm] at hy
  obtain ⟨m, -, rfl⟩ := mem_segment_iff_lineMap.1 hy
  exact ⟨m, y', hy', rfl, by rw [apply_lineMap_lin, apply_segment hu hv hy']; ring⟩

/-- The triangle meets the plane of its base only in the base. -/
lemma cone_plane (hu : ψ u = d) (hv : ψ v = d) (hx : ψ x ≠ d) (hy : y ∈ convexHull ℝ {x, u, v})
    (h : ψ y = d) : y ∈ segment ℝ u v := by
  obtain ⟨m, y', hy', rfl, e⟩ := exists_cone hu hv hy
  rw [h, sub_self] at e
  obtain rfl : m = 0 := (mul_eq_zero.1 e.symm).resolve_right (sub_ne_zero.2 hx)
  rwa [lineMap_apply_zero]

/-- The triangle meets a segment from its apex to a point `w` of the plane outside the base only in
the apex. -/
lemma cone_edge (hu : ψ u = d) (hv : ψ v = d) (hw : ψ w = d) (hx : ψ x ≠ d)
    (hwuv : w ∉ segment ℝ u v) (hy : y ∈ convexHull ℝ {x, u, v}) (h : y ∈ segment ℝ w x) :
    y = x := by
  obtain ⟨m, y', hy', rfl, e⟩ := exists_cone hu hv hy
  obtain ⟨m', -, e'⟩ := mem_segment_iff_lineMap.1 h
  have e2 := congrArg ψ e'
  rw [apply_lineMap_lin, hw] at e2
  have hmm : m' = m := by
    have : (m' - m) * (ψ x - d) = 0 := by rw [sub_mul, ← e, ← e2]; ring
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 hx))
  subst hmm
  have h3 : (1 - m') • (w - y') = 0 := by
    have := sub_eq_zero.2 e'
    rw [lineMap_apply_module, lineMap_apply_module] at this
    rw [← this]; module
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h3 with h4 | h4
  · obtain rfl : m' = 1 := by linarith
    exact lineMap_apply_one _ _
  · exact absurd (sub_eq_zero.1 h4 ▸ hy') hwuv

/-- An edge from the plane to a point outside it meets the plane only at its start. -/
lemma edge_plane (hu : ψ u = d) (hx : ψ x ≠ d) (hy : y ∈ segment ℝ u x) (h : ψ y = d) : y = u := by
  have : y ∈ segment ℝ u u := cone_plane (x := x) hu hu hx (by
    rw [pair_eq_singleton, convexHull_pair, segment_symm]; exact hy) h
  simpa using this

end cone

/-- The Δ-move with a new vertex outside a plane that contains every edge near it. -/
theorem exists_delta_off (L : PolygonalLink ℝ E) {u v w : E} (huv : (u, v) ∈ L.dedges)
    {ψ : E →ₗ[ℝ] ℝ} {d : ℝ} (hu : ψ u = d) (hv : ψ v = d) (hw : ψ w ≠ d)
    (h : ∀ e ∈ L.dedges, Disjoint (segment ℝ e.1 e.2) (convexHull ℝ {w, u, v}) ∨
      (ψ e.1 = d ∧ ψ e.2 = d)) :
    ∃ L', DeltaEquiv L L' ∧ L'.dedges = (L.dedges \ {(u, v)}) ∪ {(u, w), (w, v)} := by
  have hs : ({u, v, w} : Set E) = {w, u, v} := by
    ext x; simp only [mem_insert_iff, mem_singleton_iff]; tauto
  refine L.exists_delta huv (fun e => hw (e ▸ hu)) (fun e => hw (e ▸ hv)) ?_ ?_
  · rintro x ⟨hx, hx'⟩
    rw [segment_symm ℝ w v] at hx'
    refine cone_edge hu hu hv hw (by simpa using (dedges_ne huv).symm) ?_ hx'
    rw [pair_eq_singleton, convexHull_pair, segment_symm]; exact hx
  · rintro e he x ⟨hx, hx'⟩
    rw [hs] at hx
    rcases h e he with h1 | ⟨h1, h2⟩
    · exact absurd hx (Set.disjoint_left.1 h1 hx')
    · exact cone_plane hu hv hw hx (apply_segment h1 h2 hx')

variable {n : ℕ} {s t : Fin n → E} {a b p q x y : E}

/-- The edges of the triangle `a, b, x` with the arc inserted on `(a, b)`. -/
def triEdges (a b x : E) (s t : Fin n → E) (p q : E) : Set (E × E) :=
  {(b, x), (x, a)} ∪ edgeSet s t ∪ {(a, p), (q, b)}

lemma Placed.apply (h : Placed a b p q) {ψ : E →ₗ[ℝ] ℝ} {d : ℝ} (hp : ψ p = d) (hq : ψ q = d) :
    ψ a = d ∧ ψ b = d := by
  obtain ⟨α, β, -, h1, -, rfl, rfl⟩ := h
  rw [apply_lineMap_lin] at hp hq
  have h0 : (β - α) * (ψ b - ψ a) = 0 := by linarith
  have h2 : ψ b - ψ a = 0 := (mul_eq_zero.1 h0).resolve_left (by linarith)
  have h3 : ψ b = ψ a := by linarith
  rw [h3] at hp ⊢
  constructor <;> linarith

lemma Placed.facts (h : Placed a b p q) (hab : a ≠ b) : p ∉ segment ℝ q b ∧ q ∉ segment ℝ p a ∧
    b ∉ segment ℝ p a ∧ Disjoint (segment ℝ p a) (segment ℝ q b) := by
  obtain ⟨α, β, h0, h1, h2, rfl, rfl⟩ := h
  have hpa : ∀ {x}, x ∈ segment ℝ (lineMap a b α) a → ∃ ε ∈ Icc 0 α, lineMap a b ε = x :=
    fun {x} hx => by rw [segment_symm] at hx; exact (left_lineMap h0.le).1 hx
  have hqb : ∀ {x}, x ∈ segment ℝ (lineMap a b β) b → ∃ ε ∈ Icc β 1, lineMap a b ε = x :=
    fun {x} hx => (right_lineMap h2.le).1 hx
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, Set.disjoint_left.2 fun x hx hx' => ?_⟩
  · obtain ⟨ε, hε, e⟩ := hqb h
    have := lineMap_inj hab e; linarith [hε.1]
  · obtain ⟨ε, hε, e⟩ := hpa h
    have := lineMap_inj hab e; linarith [hε.2]
  · obtain ⟨ε, hε, e⟩ := hpa h
    have := lineMap_inj hab (e.trans (lineMap_apply_one a b).symm); linarith [hε.2]
  · obtain ⟨ε, hε, rfl⟩ := hpa hx
    obtain ⟨δ, hδ, e⟩ := hqb hx'
    have := lineMap_inj hab e; linarith [hε.2, hδ.1]

/-- **The closed arc is the arc on a triangle**, when the apex of the triangle lies on the other
side of the plane of the arc. -/
theorem deltaEquiv_of_apex (hT : IsTangle s t p q) (hP : Placed a b p q) (hab : a ≠ b)
    {ψ : E →ₗ[ℝ] ℝ} {d : ℝ} (hp : ψ p = d) (hq : ψ q = d)
    (H : ∀ i, ∀ y ∈ segment ℝ (s i) (t i), ψ y ≤ d ∧ (ψ y = d → y = p ∨ y = q)) (hx : d < ψ x)
    {K K₁ : PolygonalLink ℝ E} (eK₁ : K₁.dedges = insert (q, p) (edgeSet s t))
    (eK : K.dedges = triEdges a b x s t p q) : DeltaEquiv K₁ K := by
  obtain ⟨ha, hb⟩ := hP.apply hp hq
  obtain ⟨f1, f2, f3, f4⟩ := hP.facts hab
  have hx' : ψ x ≠ d := hx.ne'
  have ne : ∀ {y}, ψ y = d → y ≠ x := fun h e => hx' (e ▸ h)
  have hqp : q ≠ p := hT.ne.symm
  -- the arc meets a triangle over the plane only at `p` or `q`
  have arc : ∀ {u v}, ψ u = d → ψ v = d → ∀ i, ∀ y ∈ segment ℝ (s i) (t i),
      y ∈ convexHull ℝ {x, u, v} → y ∈ segment ℝ u v ∧ (y = p ∨ y = q) := by
    intro u v hu hv i y hy hy'
    have h1 : ψ y = d := by
      obtain ⟨y', hy1, hy2⟩ : ∃ y', y' ∈ convexHull ℝ {x, u, v} ∧ y' = y := ⟨y, hy', rfl⟩
      have h2 : convexHull ℝ {x, u, v} ⊆ {y | d ≤ ψ y} := by
        refine convexHull_min ?_ (convex_halfSpace_ge ψ.isLinear d)
        rintro w (rfl | rfl | rfl)
        · exact hx.le
        · exact hu.ge
        · exact hv.ge
      exact le_antisymm (H i y hy).1 (h2 hy')
    exact ⟨cone_plane hu hv hx' hy' h1, (H i y hy).2 h1⟩
  have hsegx : ∀ {u v}, ψ u = d → ψ v = d → u ≠ v →
      segment ℝ u x ∩ segment ℝ x v ⊆ {x} := by
    rintro u v hu hv huv y ⟨hy, hy'⟩
    rw [segment_symm ℝ x v] at hy'
    refine cone_edge hu hu hv hx' (by simpa using huv.symm) ?_ hy'
    rw [pair_eq_singleton, convexHull_pair, segment_symm]; exact hy
  -- the segment `(q, p)` goes over the apex
  obtain ⟨L₁, h₁, e₁⟩ := K₁.exists_delta (a := q) (b := p) (c := x) (by rw [eK₁]; exact Or.inl rfl)
    (ne hq).symm (ne hp).symm (hsegx hq hp hqp) (by
      rw [eK₁]
      rintro e (rfl | ⟨i, rfl⟩) y ⟨hy, hy'⟩
      · exact hy'
      · rw [show ({q, p, x} : Set E) = {x, q, p} by
          ext x; simp only [mem_insert_iff, mem_singleton_iff]; tauto] at hy
        exact (arc hq hp i y hy' hy).1)
  -- the segment `(q, x)` goes over `b`
  have hqb : q ≠ b := fun e => f1 (by
    obtain ⟨α, β, h0, h1, h2, -, hq⟩ := hP
    have := lineMap_inj hab ((hq.symm.trans e).trans (lineMap_apply_one a b).symm); linarith)
  have hpa : p ≠ a := fun e => by
    obtain ⟨α, β, h0, h1, h2, hp, -⟩ := hP
    have := lineMap_inj hab ((hp.symm.trans e).trans (lineMap_apply_zero a b).symm); linarith
  obtain ⟨L₂, h₂, e₂⟩ := L₁.exists_delta (a := q) (b := x) (c := b) (by rw [e₁]; simp)
    hqb.symm (ne hb) (by
      rintro y ⟨hy, hy'⟩
      exact edge_plane hb hx' hy' (apply_segment hq hb hy)) (by
      rw [e₁, eK₁]
      rw [show ({q, x, b} : Set E) = {x, q, b} by
          ext x; simp only [mem_insert_iff, mem_singleton_iff]; tauto]
      rintro e (⟨rfl | ⟨i, rfl⟩, h⟩ | rfl | rfl) y ⟨hy, hy'⟩
      · exact absurd rfl h
      · obtain ⟨h1, rfl | rfl⟩ := arc hq hb i y hy' hy
        · exact absurd h1 f1
        · exact left_mem_segment ℝ _ _
      · exact hy'
      · rw [segment_symm] at hy'
        rw [cone_edge hq hb hp hx' f1 hy hy']
        exact right_mem_segment ℝ _ _)
  -- the segment `(x, p)` goes over `a`
  obtain ⟨L₃, h₃, e₃⟩ := L₂.exists_delta (a := x) (b := p) (c := a)
    (by rw [e₂, e₁]; exact Or.inl ⟨by simp, by simp [(ne hq).symm]⟩)
    (ne ha) hpa.symm (by
      rintro y ⟨hy, hy'⟩
      rw [segment_symm] at hy
      exact edge_plane ha hx' hy (apply_segment ha hp hy')) (by
      rw [e₂, e₁, eK₁]
      rw [show ({x, p, a} : Set E) = {x, p, a} from rfl]
      rintro e (⟨⟨rfl | ⟨i, rfl⟩, h⟩ | rfl | rfl, h'⟩ | rfl | rfl) y ⟨hy, hy'⟩
      · exact absurd rfl h
      · obtain ⟨h1, rfl | rfl⟩ := arc hp ha i y hy' hy
        · exact right_mem_segment ℝ _ _
        · exact absurd h1 f2
      · exact absurd rfl h'
      · exact hy'
      · exact absurd hy' (Set.disjoint_left.1 f4
          (cone_plane hp ha hx' hy (apply_segment hq hb hy')))
      · rw [cone_edge hp ha hb hx' f3 hy hy']
        exact left_mem_segment ℝ _ _)
  refine Relation.EqvGen.trans _ _ _ h₁ (Relation.EqvGen.trans _ _ _ h₂
    (Relation.EqvGen.trans _ _ _ h₃ (deltaEquiv_of_dedges_eq ?_)))
  rw [e₃, e₂, e₁, eK₁, eK, triEdges]
  have hs : ∀ i, s i ≠ x ∧ t i ≠ x := fun i => by
    constructor <;> intro e
    · have := (H i _ (left_mem_segment ℝ _ _)).1; rw [e] at this; linarith
    · have := (H i _ (right_mem_segment ℝ _ _)).1; rw [e] at this; linarith
  ext f
  have g1 : f = (q, p) → f ∉ edgeSet s t := by
    rintro rfl ⟨i, hi⟩
    have : (some i : Option (Fin n)) = none := hT.sys.start_injective (congrArg Prod.fst hi)
    exact absurd this (by simp)
  have g2 : f = (q, x) → f ∉ edgeSet s t := by
    rintro rfl ⟨i, hi⟩; exact (hs i).2 (congrArg Prod.snd hi)
  have g3 : f = (x, p) → f ∉ edgeSet s t := by
    rintro rfl ⟨i, hi⟩; exact (hs i).1 (congrArg Prod.fst hi)
  have g4 : f = (x, p) → ¬ f = (q, b) := by
    rintro rfl h; exact ne hq (congrArg Prod.fst h).symm
  have g5 : f = (x, p) → ¬ f = (b, x) := by
    rintro rfl h; exact ne hb (congrArg Prod.fst h).symm
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  generalize (f ∈ edgeSet s t) = P1 at g1 g2 g3 ⊢
  generalize (f = (q, p)) = C1 at g1 ⊢
  generalize (f = (q, x)) = C2 at g2 ⊢
  generalize (f = (x, p)) = C3 at g3 g4 g5 ⊢
  generalize (f = (q, b)) = C4 at g4 ⊢
  generalize (f = (b, x)) = C5 at g5 ⊢
  generalize (f = (x, a)) = C6
  generalize (f = (a, p)) = C7
  clear * - g1 g2 g3 g4 g5
  by_cases P1 <;> by_cases C4 <;> by_cases C5 <;> by_cases C6 <;> by_cases C7 <;>
    simp_all
  exact fun h h' => h.resolve_left h'

/-! ## Moving the apex -/

/-- The triangle `a, b, x` as a host. -/
theorem triangleSystem (hab : a ≠ b) {ψ : E →ₗ[ℝ] ℝ} {d : ℝ} (ha : ψ a = d) (hb : ψ b = d)
    (hx : ψ x ≠ d) : EdgeSystem ℝ (fun o : Option Bool => o.elim a fun k => if k then b else x)
      (fun o => o.elim b fun k => if k then x else a) := by
  have hax : a ≠ x := fun e => hx (e ▸ ha)
  have hbx : b ≠ x := fun e => hx (e ▸ hb)
  let S : Option Bool → E := fun o => o.elim a fun k => if k then b else x
  let T : Option Bool → E := fun o => o.elim b fun k => if k then x else a
  let R : Option Bool → Option Bool → Prop := fun i j => ∀ y ∈ segment ℝ (S i) (T i),
      y ∈ segment ℝ (S j) (T j) → (y = T i ∧ y = S j) ∨ (y = S i ∧ y = T j)
  have Rs : ∀ {i j}, R i j → R j i := fun h y hy hy' => (h y hy' hy).symm.imp And.symm And.symm
  have r1 : R none (some true) := fun y hy hy' => by
    have := edge_plane hb hx hy' (apply_segment ha hb hy)
    exact Or.inl ⟨this, this⟩
  have r2 : R none (some false) := fun y hy hy' => by
    have h1 : y ∈ segment ℝ a x := by rw [segment_symm]; exact hy'
    have := edge_plane ha hx h1 (apply_segment ha hb hy)
    exact Or.inr ⟨this, this⟩
  have r3 : R (some true) (some false) := fun y hy hy' => by
    have h1 : y ∈ segment ℝ x a := hy'
    have : y = x := cone_edge ha ha hb hx (by simpa using hab.symm)
      (by rw [pair_eq_singleton, convexHull_pair]; exact h1) hy
    exact Or.inl ⟨this, this⟩
  refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
  · rintro (_ | _ | _)
    exacts [hab, hax.symm, hbx]
  · rintro (_ | _ | _) (_ | _ | _) hij
    exacts [absurd rfl hij, r2, r1, Rs r2, absurd rfl hij, Rs r3, Rs r1, r3, absurd rfl hij]
  · rintro (_ | _ | _)
    exacts [⟨some true, rfl⟩, ⟨none, rfl⟩, ⟨some false, rfl⟩]
  · rintro (_ | _ | _)
    exacts [⟨some false, rfl⟩, ⟨some true, rfl⟩, ⟨none, rfl⟩]

/-- The triangle with the arc inserted is a link. -/
theorem exists_triEdges (hT : IsTangle s t p q) (hP : Placed a b p q) (hab : a ≠ b)
    {ψ : E →ₗ[ℝ] ℝ} {d : ℝ} (ha : ψ a = d) (hb : ψ b = d) (hx : ψ x ≠ d)
    (hd : ∀ i, Disjoint (segment ℝ (s i) (t i)) (segment ℝ b x ∪ segment ℝ x a)) :
    ∃ K : PolygonalLink ℝ E, K.dedges = triEdges a b x s t p q := by
  obtain ⟨K, hK⟩ := (hT.edgeSystem_ins (triangleSystem hab ha hb hx) hP fun k i => by
    cases k
    · exact ((hd i).mono_right subset_union_right).symm
    · exact ((hd i).mono_right subset_union_left).symm).exists_link
  refine ⟨K, ?_⟩
  rw [hK, IsTangle.edgeSet_ins, triEdges]
  congr 2
  ext e
  constructor
  · rintro ⟨_ | _, rfl⟩
    · exact Or.inr rfl
    · exact Or.inl rfl
  · rintro (rfl | rfl)
    · exact ⟨true, rfl⟩
    · exact ⟨false, rfl⟩

/-- **The apex moves from `x` to `y`.** The functional `χ` is constant on `a, b, x` and `μ` is
constant on `a, b, y`. The arc misses the triangles `y, b, x` and `x, y, a`. -/
theorem deltaEquiv_swing {χ μ : E →ₗ[ℝ] ℝ} {k l : ℝ} (hP : Placed a b p q)
    (ka : χ a = k) (kb : χ b = k) (kx : χ x = k) (ky : χ y ≠ k)
    (la : μ a = l) (lb : μ b = l) (ly : μ y = l) (lx : μ x ≠ l)
    (d₁ : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {y, b, x}))
    (d₂ : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {x, y, a}))
    {K K' : PolygonalLink ℝ E} (eK : K.dedges = triEdges a b x s t p q)
    (eK' : K'.dedges = triEdges a b y s t p q) : DeltaEquiv K K' := by
  have hpq : ∀ {φ : E →ₗ[ℝ] ℝ} {c}, φ a = c → φ b = c → φ p = c ∧ φ q = c := fun {φ c} h h' => by
    obtain ⟨α, β, -, -, -, rfl, rfl⟩ := hP
    rw [apply_lineMap_lin, apply_lineMap_lin, h, h']; constructor <;> ring
  obtain ⟨kp, kq⟩ := hpq ka kb
  obtain ⟨lp, lq⟩ := hpq la lb
  obtain ⟨L, h, e⟩ := exists_delta_off K (u := b) (v := x) (w := y) (by rw [eK]; simp [triEdges])
    kb kx ky (by
      rw [eK]
      rintro e (((rfl | rfl) | ⟨i, rfl⟩) | rfl | rfl)
      exacts [Or.inr ⟨kb, kx⟩, Or.inr ⟨kx, ka⟩, Or.inl (d₁ i), Or.inr ⟨ka, kp⟩, Or.inr ⟨kq, kb⟩])
  obtain ⟨L', h', e'⟩ := exists_delta_off K' (u := y) (v := a) (w := x)
    (by rw [eK']; simp [triEdges]) ly la lx (by
      rw [eK']
      rintro e (((rfl | rfl) | ⟨i, rfl⟩) | rfl | rfl)
      exacts [Or.inr ⟨lb, ly⟩, Or.inr ⟨ly, la⟩, Or.inl (d₂ i), Or.inr ⟨la, lp⟩, Or.inr ⟨lq, lb⟩])
  refine Relation.EqvGen.trans _ _ _ h (Relation.EqvGen.trans _ _ _ (deltaEquiv_of_dedges_eq ?_)
    (Relation.EqvGen.symm _ _ h'))
  rw [e, e', eK, eK', triEdges, triEdges]
  have hy1 : ∀ {u}, χ u = k → u ≠ y := fun h e => ky (e ▸ h)
  have hx1 : ∀ {u}, μ u = l → u ≠ x := fun h e => lx (e ▸ h)
  ext f
  have g1 : f = (b, x) → f ∉ edgeSet s t := by
    rintro rfl ⟨i, hi⟩
    refine Set.disjoint_left.1 (d₁ i) (left_mem_segment ℝ _ _) ?_
    rw [show s i = b from congrArg Prod.fst hi]
    exact subset_convexHull ℝ _ (by simp)
  have g2 : f = (y, a) → f ∉ edgeSet s t := by
    rintro rfl ⟨i, hi⟩
    refine Set.disjoint_left.1 (d₂ i) (left_mem_segment ℝ _ _) ?_
    rw [show s i = y from congrArg Prod.fst hi]
    exact subset_convexHull ℝ _ (by simp)
  have g3 : f = (b, x) → ¬ f = (x, a) ∧ ¬ f = (a, p) ∧ ¬ f = (q, b) := by
    rintro rfl
    exact ⟨fun h => hx1 lb (congrArg Prod.fst h), fun h => hx1 lp (congrArg Prod.snd h).symm,
      fun h => hx1 lb (congrArg Prod.snd h).symm⟩
  have g4 : f = (y, a) → ¬ f = (b, y) ∧ ¬ f = (a, p) ∧ ¬ f = (q, b) := by
    rintro rfl
    exact ⟨fun h => hy1 kb (congrArg Prod.fst h).symm, fun h => hy1 ka (congrArg Prod.fst h).symm,
      fun h => hy1 kq (congrArg Prod.fst h).symm⟩
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  generalize (f ∈ edgeSet s t) = P1 at g1 g2 ⊢
  generalize (f = (b, x)) = C1 at g1 g3 ⊢
  generalize (f = (y, a)) = C2 at g2 g4 ⊢
  generalize (f = (x, a)) = C3 at g3 ⊢
  generalize (f = (b, y)) = C4 at g4 ⊢
  generalize (f = (a, p)) = C5 at g3 g4 ⊢
  generalize (f = (q, b)) = C6 at g3 g4 ⊢
  generalize (f = (y, x)) = C7
  clear * - g1 g2 g3 g4
  by_cases C1 <;> by_cases C2 <;> simp_all <;> tauto

end QOU.MathlibExt.PL
