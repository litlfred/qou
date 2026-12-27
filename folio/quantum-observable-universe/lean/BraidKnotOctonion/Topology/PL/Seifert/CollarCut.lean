/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Unfold
import BraidKnotOctonion.Topology.PL.Seifert.Rungs
import BraidKnotOctonion.Topology.PL.Seifert.ConeBound

set_option autoImplicit false

/-!
# Cutting a surface along a curve near a boundary component

`Q` is the set of the vertices of a boundary component of a surface `S` such that edges between two of them are boundary edges. Take the
function that is `0` on `Q`, `1` on the other vertices and affine on each triangle, and subdivide `S` along its level `ρ`.

* `SeifertSurface.exists_ext` : functions on the vertices extend to functions that are affine on each triangle,
* `LevelCut` : the subdivision `S'` along the level `ρ`,
* `LevelCut.vertex` : the vertices of `S'` are the old ones and one point `rungPt` on each rung,
* `LevelCut.rim` : the vertices of the boundary component have the same property in `S'`,
* `LevelCut.frontier` : **the boundary of the triangles at the component consists of the component and of edges that join consecutive rungs.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Shelling

namespace SeifertSurface

variable {K K' : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K} {S' : SeifertSurface K'}

/-- **Functions on the vertices extend to the surface.** -/
theorem exists_ext (S : SeifertSurface K) (η : S.V → ℝ) : ∃ h : (Fin 3 → ℝ) → ℝ, S.PLOn h ∧ ∀ v, h (S.pos v) = η v := by
  have h1 : ∀ x : Fin 3 → ℝ, ∃ y : ℝ, ∀ t w, IsBaryOn (Finset.univ.image (S.tri t)) w → realize S.pos w = x → y = ∑ v, w v * η v := by
    intro x
    by_cases hx : ∃ t w, IsBaryOn (Finset.univ.image (S.tri t)) w ∧ realize S.pos w = x
    · obtain ⟨t, w, hw, e⟩ := hx
      exact ⟨∑ v, w v * η v, fun t' w' hw' e' => by rw [S.meets t t' w w' hw hw' (e.trans e'.symm)]⟩
    · push_neg at hx
      exact ⟨0, fun t w hw e => absurd e (hx t w hw)⟩
  choose h hh using h1
  have hv : ∀ v, h (S.pos v) = η v := fun v => by
    obtain ⟨t, k, rfl⟩ := S.used v
    obtain ⟨h2, h3⟩ := isBaryOn_pair (pos := S.pos) (A := Finset.univ.image (S.tri t)) (x := S.tri t k) (y := S.tri t k)
      (Finset.mem_image_of_mem _ (Finset.mem_univ _)) (Finset.mem_image_of_mem _ (Finset.mem_univ _)) zero_le_one le_rfl (add_zero 1)
    rw [hh _ t _ h2 (h3.trans (by module))]
    simp [Pi.single_apply]
  refine ⟨h, fun t => ?_, hv⟩
  obtain ⟨a, ha⟩ : ∃ a, a = S.pos (S.tri t 0) := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = S.pos (S.tri t 1) := ⟨_, rfl⟩
  obtain ⟨c, hc⟩ : ∃ c, c = S.pos (S.tri t 2) := ⟨_, rfl⟩
  obtain ⟨C⟩ : Nonempty (Coords a b c) := by rw [ha, hb, hc]; exact exists_coords (S.triangles.frame t)
  let ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := (η (S.tri t 1) - η (S.tri t 0)) • C.U + (η (S.tri t 2) - η (S.tri t 0)) • C.V
  refine ⟨ψ, η (S.tri t 0) - ψ a, fun x hx => ?_⟩
  obtain ⟨w, hw, e⟩ := mem_hl_iff.1 hx
  rw [hh x t w hw e]
  have inj := S.tri_injective t
  have hsum : ∀ {M : Type} [AddCommMonoid M] (f : S.V → M), (∀ v ∉ Finset.univ.image (S.tri t), f v = 0) →
      ∑ v, f v = f (S.tri t 0) + f (S.tri t 1) + f (S.tri t 2) := fun f hf => by
    rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.image (S.tri t))) fun v _ hv => hf v hv,
      Finset.sum_image fun i _ j _ e => inj e, Fin.sum_univ_three]
  have s1 := hsum w hw.2.2
  rw [hw.2.1] at s1
  have s2 : x = w (S.tri t 0) • a + w (S.tri t 1) • b + w (S.tri t 2) • c := by
    rw [← e, ha, hb, hc]; exact hsum (fun v => w v • S.pos v) fun v hv => by change w v • S.pos v = 0; rw [hw.2.2 v hv, zero_smul]
  have s3 : x - a = w (S.tri t 1) • (b - a) + w (S.tri t 2) • (c - a) := by
    rw [s2, show w (S.tri t 0) = 1 - w (S.tri t 1) - w (S.tri t 2) by linarith]; module
  have s4 : ψ x - ψ a = (η (S.tri t 1) - η (S.tri t 0)) * w (S.tri t 1) + (η (S.tri t 2) - η (S.tri t 0)) * w (S.tri t 2) := by
    rw [← map_sub, s3]
    simp only [ψ, LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul, C.Ub, C.Vb, C.Uc, C.Vc, smul_eq_mul]
    ring
  rw [hsum (fun v => w v * η v) fun v hv => by change w v * η v = 0; rw [hw.2.2 v hv, zero_mul]]
  linear_combination -s4 + η (S.tri t 0) * s1.symm

/-- A triangle that contains an inner point of an edge contains the ends of the edge. -/
lemma mem_tri_of_open {t u : S.T} {a b : S.V} (ha : ∃ k, S.tri u k = a) (hb : ∃ k, S.tri u k = b) (hab : a ≠ b) {z : Fin 3 → ℝ}
    (hz : z ∈ openSegment ℝ (S.pos a) (S.pos b)) (ht : z ∈ S.hl t) : (∃ k, S.tri t k = a) ∧ ∃ k, S.tri t k = b := by
  have im : ∀ {t v}, (∃ k, S.tri t k = v) ↔ v ∈ Finset.univ.image (S.tri t) := by simp
  obtain ⟨α, β, a0, b0, h, e⟩ := hz
  obtain ⟨w, hw, hw'⟩ := mem_hl_iff.1 ht
  obtain ⟨h1, h2⟩ := isBaryOn_pair (pos := S.pos) (im.1 ha) (im.1 hb) a0.le b0.le h
  have h3 := S.meets t u w _ hw h1 (hw'.trans (e.symm.trans h2.symm))
  rw [im, im]
  constructor <;> by_contra hc <;> have := hw.2.2 _ hc <;> rw [h3] at this
  · simp [hab] at this; exact a0.ne' this
  · simp [hab.symm] at this; exact b0.ne' this

lemma pos_mem_hl {t : S.T} {v : S.V} : S.pos v ∈ S.hl t ↔ ∃ k, S.tri t k = v := by
  constructor
  · intro h
    obtain ⟨u, k, hk⟩ := S.used v
    obtain ⟨w, hw, hw'⟩ := mem_hl_iff.1 h
    have hv : v ∈ Finset.univ.image (S.tri u) := by rw [← hk]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
    obtain ⟨h1, h2⟩ := isBaryOn_pair (pos := S.pos) hv hv zero_le_one le_rfl (add_zero (1 : ℝ))
    have h3 := S.meets t u w _ hw h1 (hw'.trans (by rw [h2]; module))
    by_contra hc
    have := hw.2.2 v (by simpa using hc)
    rw [h3] at this; simp at this
  · rintro ⟨k, rfl⟩; exact subset_convexHull ℝ _ ⟨k, rfl⟩

/-- A vertex does not lie inside an edge. -/
lemma pos_not_mem_open {a b v : S.V} (h : (a, b) ∈ S.dir) : S.pos v ∉ openSegment ℝ (S.pos a) (S.pos b) := by
  intro hv
  obtain ⟨u, k, e1, e2⟩ := mem_dir.1 h
  have hab : a ≠ b := fun e => absurd (S.tri_injective u (e1.trans (e.trans e2.symm))) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  obtain ⟨t, l, hl⟩ := S.used v
  obtain ⟨w, hw⟩ := isBaryOn_pair (pos := S.pos) (A := {v}) (Finset.mem_singleton_self v) (Finset.mem_singleton_self v) zero_le_one le_rfl (add_zero (1 : ℝ))
  obtain ⟨α, β, a0, b0, h, e⟩ := hv
  have im : ∀ {t v}, (∃ k, S.tri t k = v) → v ∈ Finset.univ.image (S.tri t) := by simp
  obtain ⟨h1, h2⟩ := isBaryOn_pair (pos := S.pos) (im ⟨k, e1⟩) (im ⟨_, e2⟩) a0.le b0.le h
  obtain ⟨h3, h4⟩ := isBaryOn_pair (pos := S.pos) (im ⟨l, hl⟩) (im ⟨l, hl⟩) zero_le_one le_rfl (add_zero (1 : ℝ))
  have h5 := S.meets u t _ _ h1 h3 (h2.trans (e.trans (by rw [h4]; module)))
  have g1 := congrFun h5 a
  have g2 := congrFun h5 b
  by_cases hva : v = a
  · subst hva; simp [hab.symm] at g2; exact b0.ne' g2
  · simp [hab, Ne.symm hva] at g1; exact a0.ne' g1

variable (S) in
/-- The point on a rung at the level `ρ`. -/
def rungPt {Q : Finset S.V} (ρ : ℝ) (r : Rung S.tri Q) : Fin 3 → ℝ := pt (S.pos r.1.1) (S.pos r.1.2) ρ

/-- **The subdivision of a surface along the level `ρ`.** -/
structure LevelCut (S : SeifertSurface K) (S' : SeifertSurface K') (Q : Finset S.V) (ρ : ℝ) (h : (Fin 3 → ℝ) → ℝ) : Prop where
  rimS : Rim S.tri Q
  ref : Refined S S'
  pos : 0 < ρ
  lt : ρ < 1
  pl : S.PLOn h
  zero : ∀ v ∈ Q, h (S.pos v) = 0
  one : ∀ v ∉ Q, h (S.pos v) = 1
  side : ∀ t, (∀ k, h (S'.pos (S'.tri t k)) ≤ ρ) ∨ ∀ k, ρ ≤ h (S'.pos (S'.tri t k))
  new : ∀ z ∈ Set.range S'.pos, z ∈ Set.range S.pos ∨ h z = ρ ∧ ∃ e ∈ S.pdir, (h e.1 - ρ) * (h e.2 - ρ) < 0 ∧ z ∈ openSegment ℝ e.1 e.2

theorem exists_cut (S : SeifertSurface K) (hs : S.Simple) {Q : Finset S.V} (hQ : Rim S.tri Q) {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) :
    ∃ (K' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface K') (h : _), LevelCut S S' Q ρ h := by
  obtain ⟨h, h2, h3⟩ := S.exists_ext fun v => if v ∈ Q then 0 else 1
  obtain ⟨K', S', r, h4, h5⟩ := S.exists_level h ρ hs h2
  exact ⟨K', S', h, hQ, r, h0, h1, h2, fun v hv => by rw [h3, if_pos hv], fun v hv => by rw [h3, if_neg hv], h4, h5⟩

lemma mem_dirs_iff {S : SeifertSurface K} {a b : S.V} : (a, b) ∈ dirs S.tri Finset.univ ↔ (S.pos a, S.pos b) ∈ S.pdir := by
  rw [S.dirs_univ, S.pdir_eq]
  constructor
  · exact fun h => ⟨_, h, rfl⟩
  · rintro ⟨⟨c, d⟩, h, e⟩
    obtain ⟨e1, e2⟩ := Prod.mk.inj e
    rw [← S.pos_injective e1, ← S.pos_injective e2]; exact h

lemma mem_bd_iff {S : SeifertSurface K} {a b : S.V} : (a, b) ∈ bd S.tri Finset.univ ↔ (S.pos a, S.pos b) ∈ K.dedges := by
  rw [S.dedges_eq_image]
  constructor
  · exact fun h => ⟨_, h, rfl⟩
  · rintro ⟨⟨c, d⟩, h, e⟩
    obtain ⟨e1, e2⟩ := Prod.mk.inj e
    rw [← S.pos_injective e1, ← S.pos_injective e2]; exact h

namespace LevelCut

variable {Q : Finset S.V} {ρ : ℝ} {h : (Fin 3 → ℝ) → ℝ} (c : LevelCut S S' Q ρ h)

include c in
lemma level (r : Rung S.tri Q) : h (S.rungPt ρ r) = ρ := by
  rw [rungPt, c.pl.edge (mem_dirs_iff.1 r.2.2.2) c.pos.le c.lt.le, c.zero _ r.2.1, c.one _ r.2.2.1]; ring

include c in
/-- **The vertices of the subdivision.** -/
lemma vertex (z : S'.V) : (∃ v, S'.pos z = S.pos v) ∨ ∃ r : Rung S.tri Q, S'.pos z = S.rungPt ρ r := by
  rcases c.new _ ⟨z, rfl⟩ with ⟨v, hv⟩ | ⟨h1, ⟨x, y⟩, h2, h3, h4⟩
  · exact Or.inl ⟨v, hv.symm⟩
  right
  obtain ⟨t, k, e⟩ := h2
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
  have hd : (S.tri t k, S.tri t (k + 1)) ∈ dirs S.tri Finset.univ := mem_dirs.2 ⟨t, Finset.mem_univ _, k, rfl⟩
  have h5 := c.pos; have h6 := c.lt
  have key : ∀ {a b : S.V}, a ∈ Q → b ∉ Q → (a, b) ∈ dirs S.tri Finset.univ → S'.pos z ∈ openSegment ℝ (S.pos a) (S.pos b) →
      ∃ r : Rung S.tri Q, S'.pos z = S.rungPt ρ r := by
    rintro a b ha hb hab ⟨α, β, a0, b0, hs, e⟩
    have e1 : S'.pos z = pt (S.pos a) (S.pos b) β := by rw [← e, show α = 1 - β by linarith]; unfold pt; module
    have h7 := c.pl.edge (mem_dirs_iff.1 hab) b0.le (by linarith)
    rw [← e1, h1, c.zero _ ha, c.one _ hb] at h7
    refine ⟨⟨(a, b), ha, hb, hab⟩, ?_⟩
    rw [e1, show β = ρ by linarith]; rfl
  simp only at h3 h4
  by_cases ha : S.tri t k ∈ Q <;> by_cases hb : S.tri t (k + 1) ∈ Q
  · rw [c.zero _ ha, c.zero _ hb] at h3; exact absurd h3 (not_lt.2 (mul_self_nonneg _))
  · exact key ha hb hd h4
  · exact key hb ha ((c.rimS.rung hb ha).2 hd) (openSegment_symm ℝ (S.pos (S.tri t k)) _ ▸ h4)
  · rw [c.one _ ha, c.one _ hb] at h3; exact absurd h3 (not_lt.2 (mul_self_nonneg _))

include c in
lemma old (v : S.V) : ∃ z, S'.pos z = S.pos v := c.ref.range ⟨v, rfl⟩

variable (S') in
/-- The vertices of the boundary component in the subdivision. -/
noncomputable def inner (_ : LevelCut S S' Q ρ h) : Finset S'.V := (Set.toFinite {z : S'.V | ∃ v ∈ Q, S'.pos z = S.pos v}).toFinset

lemma mem_inner {z : S'.V} : z ∈ c.inner S' ↔ ∃ v ∈ Q, S'.pos z = S.pos v := by simp [inner]

lemma mem_inner_iff {z : S'.V} : z ∈ c.inner S' ↔ h (S'.pos z) = 0 := by
  rw [mem_inner]
  constructor
  · rintro ⟨v, hv, e⟩; rw [e, c.zero v hv]
  · intro h0
    rcases c.vertex z with ⟨v, e⟩ | ⟨r, e⟩
    · refine ⟨v, by_contra fun hv => ?_, e⟩
      rw [e, c.one v hv] at h0; exact one_ne_zero h0
    · rw [e, c.level] at h0; exact absurd h0 c.pos.ne'

include c in
/-- The boundary edges of the component are not subdivided. -/
lemma edge_mem {v w : S.V} (hv : v ∈ Q) (hw : w ∈ Q) (hvw : (v, w) ∈ dirs S.tri Finset.univ) : (S.pos v, S.pos w) ∈ K'.dedges := by
  have h1 : (S.pos v, S.pos w) ∈ K.dedges := mem_bd_iff.1 (mem_bd.2 ⟨hvw, by
    obtain ⟨t, -, x, ht⟩ := exists_is hvw; exact (c.rimS.edge ht hv hw).1⟩)
  obtain ⟨q, hq⟩ := c.ref.sub.vtx _ h1
  obtain ⟨a, b, hab, τ, τ', t0, t1, t2, e1, e2⟩ := c.ref.sub.edge _ hq
  simp only at e1 e2 hq
  have h2 := dedge_unique h1 hab le_rfl one_pos t0 (t1.trans_le t2) (by rw [pt_zero]; exact e1)
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h2
  have h3 : h q = 0 := by rw [e2, c.pl.edge (mem_dirs_iff.1 hvw) (t0.trans t1.le) t2, c.zero v hv, c.zero w hw]; ring
  obtain ⟨z, hz⟩ : ∃ z, S'.pos z = q := by
    rw [S'.dedges_eq_image] at hq
    obtain ⟨⟨y, z⟩, -, e⟩ := hq; exact ⟨z, (Prod.mk.inj e).2⟩
  obtain ⟨u, -, hu⟩ := c.mem_inner.1 (c.mem_inner_iff.2 (hz ▸ h3))
  rcases t2.lt_or_eq with t2 | rfl
  · refine absurd ?_ (pos_not_mem_open (v := u) (S.dirs_univ ▸ hvw))
    rw [← hu, hz, e2]
    exact ⟨1 - τ', τ', by linarith, by linarith, by ring, by unfold pt; module⟩
  · rw [e2, pt_one] at hq; exact hq

include c in
/-- A boundary edge with one end on the component belongs to the component. -/
lemma edge_const {x y : S'.V} (hxy : (S'.pos x, S'.pos y) ∈ K'.dedges) : x ∈ c.inner S' ↔ y ∈ c.inner S' := by
  obtain ⟨a, b, hab, τ, τ', t0, t1, t2, e1, e2⟩ := c.ref.sub.edge _ hxy
  simp only at e1 e2
  have hab' := hab
  rw [S.dedges_eq_image] at hab'
  obtain ⟨⟨a, b⟩, hd, e⟩ := hab'
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
  obtain ⟨h1, h2⟩ := mem_bd.1 hd
  have h3 : a ∈ Q ↔ b ∈ Q := by
    constructor
    · exact fun ha => by_contra fun hb => h2 ((c.rimS.rung ha hb).1 h1)
    · exact fun hb => by_contra fun ha => h2 ((c.rimS.rung hb ha).2 h1)
  have h4 : h (S.pos a) = h (S.pos b) := by
    by_cases ha : a ∈ Q
    · rw [c.zero a ha, c.zero b (h3.1 ha)]
    · rw [c.one a ha, c.one b fun hb => ha (h3.2 hb)]
  rw [c.mem_inner_iff, c.mem_inner_iff, e1, e2, c.pl.edge (mem_dirs_iff.1 h1) t0 (t1.le.trans t2),
    c.pl.edge (mem_dirs_iff.1 h1) (t0.trans t1.le) t2, h4, sub_self, mul_zero, mul_zero]

/-- **The boundary component in the subdivision.** -/
theorem rim : Rim S'.tri (c.inner S') where
  inj := S'.tri_injective
  coh := S'.coherent
  edge := by
    intro t x y z ht hx hy
    obtain ⟨v, hv, e1⟩ := c.mem_inner.1 hx
    obtain ⟨w, hw, e2⟩ := c.mem_inner.1 hy
    obtain ⟨T, hT⟩ := c.ref.hl_subset t
    have mem : ∀ {x' u}, (∃ k, S'.tri t k = x') → S'.pos x' = S.pos u → ∃ k, S.tri T k = u := fun h1 h2 =>
      pos_mem_hl.1 (h2 ▸ hT (pos_mem_hl.2 h1))
    have k1 := mem ht.at.1 e1
    have k2 := mem ht.at.2.1 e2
    have hvw : v ≠ w := fun e => ht.ne S'.tri_injective (S'.pos_injective (e1.trans (e ▸ e2.symm)))
    have two : (∃ u, Is S.tri T v w u) ∨ ∃ u, Is S.tri T w v u := by
      obtain ⟨⟨k, rfl⟩, ⟨l, rfl⟩⟩ := And.intro k1 k2
      rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ k = l + 1) k l with rfl | rfl | rfl
      exacts [absurd rfl hvw, Or.inl ⟨_, k, rfl, rfl, rfl⟩, Or.inr ⟨_, l, rfl, rfl, rfl⟩]
    constructor
    · rcases two with ⟨u, hu⟩ | ⟨u, hu⟩
      · have := c.edge_mem hv hw (hu.edge (Finset.mem_univ _))
        rw [← e1, ← e2] at this
        exact (mem_bd.1 (mem_bd_iff.2 this)).2
      · have := c.edge_mem hw hv (hu.edge (Finset.mem_univ _))
        rw [← e1, ← e2] at this
        exact absurd (ht.edge (Finset.mem_univ _)) (mem_bd.1 (mem_bd_iff.2 this)).2
    · intro hz
      obtain ⟨u, hu, e3⟩ := c.mem_inner.1 hz
      obtain ⟨k, hk⟩ := mem ht.at.2.2 e3
      have hvu : u ≠ v := fun e => ht.rot.rot.ne S'.tri_injective (S'.pos_injective (e3.trans (e ▸ e1.symm)))
      have hwu : u ≠ w := fun e => ht.rot.ne S'.tri_injective (S'.pos_injective (e2.trans (e ▸ e3.symm)))
      have third : ∀ {a b x}, Is S.tri T a b x → u ≠ a → u ≠ b → u = x := by
        rintro a b x ⟨l, f1, f2, f3⟩ h1 h2
        rcases (by decide : ∀ k l : Fin 3, k = l ∨ k = l + 1 ∨ k = l + 2) k l with rfl | rfl | rfl
        exacts [absurd (hk.symm.trans f1) h1, absurd (hk.symm.trans f2) h2, hk.symm.trans f3]
      rcases two with ⟨x, hx⟩ | ⟨x, hx⟩
      · exact (c.rimS.edge hx hv hw).2 (third hx hvu hwu ▸ hu)
      · exact (c.rimS.edge hx hw hv).2 (third hx hwu hvu ▸ hu)
  rung := by
    intro x y hx hy
    constructor
    · intro h1
      by_contra h2
      exact hy ((c.edge_const (mem_bd_iff.1 (mem_bd.2 ⟨h1, h2⟩))).1 hx)
    · intro h1
      by_contra h2
      exact hy ((c.edge_const (mem_bd_iff.1 (mem_bd.2 ⟨h1, h2⟩))).2 hx)
  fan := fun v _ i j => S'.fan v i j
  conn := by
    intro E hE ⟨x₀, hx₀⟩ hcl
    obtain ⟨v₀, hv₀, e₀⟩ := c.mem_inner.1 (hE hx₀)
    have h1 := c.rimS.conn {v | v ∈ Q ∧ ∃ x ∈ E, S'.pos x = S.pos v} (fun v hv => hv.1) ⟨v₀, hv₀, x₀, hx₀, e₀⟩ (by
      rintro v ⟨hv, x, hx, e1⟩ w hw hvw
      obtain ⟨y, hy⟩ := c.old w
      refine ⟨hw, y, hcl x hx y (c.mem_inner.2 ⟨w, hw, hy⟩) ?_, hy⟩
      have := c.edge_mem hv hw hvw
      rw [← e1, ← hy] at this
      exact (mem_bd.1 (mem_bd_iff.2 this)).1)
    refine Set.Subset.antisymm hE fun x hx => ?_
    obtain ⟨v, hv, e⟩ := c.mem_inner.1 hx
    obtain ⟨-, y, hy, e'⟩ : v ∈ {v | v ∈ Q ∧ ∃ x ∈ E, S'.pos x = S.pos v} := h1 ▸ (Finset.mem_coe.2 hv)
    rwa [S'.pos_injective (e.trans e'.symm)]

end LevelCut

end SeifertSurface

end QOU.MathlibExt.PL
