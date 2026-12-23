/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.TriangleHost

set_option autoImplicit false

/-!
# Pulling an arc away from its first end

A link is `R` and an arc `A` from `p` to `q`, on the two sides of a plane (`ArcSplit`). The
homothety with centre `q` and ratio `κ < 1` moves `p` along the plane towards `q`. Then
`R`, the segment `[p, κp]` and the arc `κA` form a link again, Δ-equivalent to the first one.

* `ArcSplit.loose_system` : `R` and `κA`, with the first edge of `κA` starting at `p` instead of
  `κp`, form an edge system, for `κ` near `1`.
* `ArcSplit.exists_loose` : one Δ-move puts the vertex `κp` on that first edge.
* `ArcSplit.reverse` : the same data for the reversed link, which gives the statement at `q`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap PolygonalLink

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- An edge system read off the directed edges of a link. -/
theorem edgeSystem_of_dedges (L : PolygonalLink ℝ E) {I : Type*} {s t : I → E}
    (hinj : Function.Injective fun i => (s i, t i)) (h : edgeSet s t = L.dedges) :
    EdgeSystem ℝ s t := by
  let f : I → L.dedges := fun i => ⟨(s i, t i), h ▸ ⟨i, rfl⟩⟩
  have hf : Function.Bijective f := by
    refine ⟨fun i j e => hinj (congrArg Subtype.val e), fun ⟨e, he⟩ => ?_⟩
    rw [← h] at he
    obtain ⟨i, rfl⟩ := he
    exact ⟨i, rfl⟩
  exact L.edgeSystem.comp_equiv (Equiv.ofBijective f hf)

variable {n : ℕ}

/-- **The link `X` is `R` and an arc from `p` to `q`**, on the two sides of the plane `φ = c`. The
arc touches the plane only in `p` and `q`; the edges of `R` may lie in the plane, but they meet
the segment `[p, q]` only in `p` and `q`. -/
structure ArcSplit (X : PolygonalLink ℝ E) (R : Set (E × E)) (s t : Fin n → E) (p q : E)
    (φ : E →ₗ[ℝ] ℝ) (c : ℝ) : Prop where
  sys : EdgeSystem ℝ (fun o : Option (Fin n) => o.elim q s) (fun o => o.elim p t)
  hp : φ p = c
  hq : φ q = c
  arc : ∀ i, ∀ x ∈ segment ℝ (s i) (t i), φ x ≤ c ∧ (φ x = c → x = p ∨ x = q)
  rest : ∀ e ∈ R, ∀ x ∈ segment ℝ e.1 e.2, c ≤ φ x ∧ (x ∈ segment ℝ p q → x = p ∨ x = q)
  eq : X.dedges = R ∪ edgeSet s t

namespace ArcSplit

variable {X : PolygonalLink ℝ E} {R : Set (E × E)} {s t : Fin n → E} {p q : E}
  {φ : E →ₗ[ℝ] ℝ} {c : ℝ}

lemma tangle (h : ArcSplit X R s t p q φ c) : IsTangle s t p q := ⟨h.sys, φ, c, h.hp, h.hq, h.arc⟩

lemma mem_rest (h : ArcSplit X R s t p q φ c) {e : E × E} (he : e ∈ R) : e ∈ X.dedges := by
  rw [h.eq]; exact Or.inl he

lemma mem_arc (h : ArcSplit X R s t p q φ c) (i : Fin n) : (s i, t i) ∈ X.dedges := by
  rw [h.eq]; exact Or.inr ⟨i, rfl⟩

lemma ne (h : ArcSplit X R s t p q φ c) (i : Fin n) : s i ≠ t i := h.sys.ne (some i)

lemma s_ne_q (h : ArcSplit X R s t p q φ c) (i : Fin n) : s i ≠ q := fun e => by
  have : (some i : Option (Fin n)) = none := h.sys.start_injective e
  exact absurd this (by simp)

lemma t_ne_p (h : ArcSplit X R s t p q φ c) (i : Fin n) : t i ≠ p := fun e =>
  h.ne i ((h.tangle.start_mem (e ▸ right_mem_segment ℝ (s i) (t i))).symm.trans e.symm)

lemma s_inj (h : ArcSplit X R s t p q φ c) {i j : Fin n} (e : s i = s j) : i = j := by
  have : (some i : Option (Fin n)) = some j := h.sys.start_injective e
  simpa using this

/-- Inside its edges the arc is off the plane. -/
lemma inner_lt (h : ArcSplit X R s t p q φ c) (i : Fin n) {x : E}
    (hx : x ∈ openSegment ℝ (s i) (t i)) : φ x < c := by
  have hx' := openSegment_subset_segment ℝ _ _ hx
  obtain ⟨h1, h2, -⟩ := openSegment_facts (h.ne i) hx
  refine lt_of_le_of_ne (h.arc i x hx').1 fun e => ?_
  rcases (h.arc i x hx').2 e with rfl | rfl
  · exact h1 (h.tangle.start_mem hx')
  · exact h2 (h.tangle.end_mem hx')

lemma mid (a b : E) : lineMap a b (1 / 2 : ℝ) ∈ openSegment ℝ a b :=
  mem_openSegment_iff_lineMap.2 ⟨_, by constructor <;> norm_num, rfl⟩

/-- No edge of the arc is an edge of `R`. -/
lemma not_rest (h : ArcSplit X R s t p q φ c) (i : Fin n) : (s i, t i) ∉ R := fun hR => by
  have h1 := h.inner_lt i (mid _ _)
  have h2 := (h.rest _ hR _ (openSegment_subset_segment ℝ _ _ (mid _ _))).1
  exact absurd h1 (not_lt.2 h2)

/-- The data for the reversed link. -/
theorem reverse (h : ArcSplit X R s t p q φ c) {X' : PolygonalLink ℝ E} (hX : IsReverse X X') :
    ArcSplit X' {e | (e.2, e.1) ∈ R} t s q p φ c where
  sys := h.sys.swap
  hp := h.hq
  hq := h.hp
  arc i x hx := by
    rw [segment_symm] at hx
    exact ⟨(h.arc i x hx).1, fun e => ((h.arc i x hx).2 e).symm⟩
  rest e he x hx := by
    rw [segment_symm] at hx
    obtain ⟨h1, h2⟩ := h.rest _ he x hx
    exact ⟨h1, fun h3 => (h2 (by rwa [segment_symm])).symm⟩
  eq := by
    ext ⟨a, b⟩
    rw [hX, h.eq]
    constructor
    · rintro (h1 | ⟨i, hi⟩)
      · exact Or.inl h1
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi; exact Or.inr ⟨i, rfl⟩
    · rintro (h1 | ⟨i, hi⟩)
      · exact Or.inl h1
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi; exact Or.inr ⟨i, rfl⟩

/-! ## The homothety -/

variable {κ : ℝ}

lemma homothety_injective (hκ : κ ≠ 0) (q : E) : Function.Injective (homothety q κ : E →ᵃ[ℝ] E) := by
  intro x y e
  simp only [homothety_apply, vsub_eq_sub, vadd_eq_add] at e
  have := smul_right_injective E hκ (add_right_cancel e)
  exact sub_left_injective this

lemma homothety_plane (hκ : 0 < κ) (q : E) (φ : E →ₗ[ℝ] ℝ) (c : ℝ) :
    ∃ (ψ : E →ₗ[ℝ] ℝ) (d k : ℝ), 0 < k ∧ ∀ x, ψ (homothety q κ x) - d = k * (φ x - c) :=
  ⟨φ, φ q + κ * (c - φ q), κ, hκ, fun x => by
    simp only [homothety_apply, vsub_eq_sub, vadd_eq_add, map_add, map_smul, map_sub, smul_eq_mul]
    ring⟩

lemma apply_homothety (hq : φ q = c) (x : E) : φ (homothety q κ x) - c = κ * (φ x - c) := by
  simp only [homothety_apply, vsub_eq_sub, vadd_eq_add, map_add, map_smul, map_sub, smul_eq_mul, hq]
  ring

lemma image_homothety (x y : E) : segment ℝ (homothety q κ x) (homothety q κ y) =
    homothety q κ '' segment ℝ x y :=
  (image_segment (𝕜 := ℝ) (homothety q κ : E →ᵃ[ℝ] E) x y).symm

/-- `p` pushed away from `q`. -/
def push (p q : E) (μ : ℝ) : E := p + μ • (p - q)

/-- The first edge `i₀` starts at `p`, ends inside the half-space, and the other edges meet a small
triangle around it only in its end. -/
structure Near (s t : Fin n → E) (p q : E) (φ : E →ₗ[ℝ] ℝ) (c : ℝ) (i₀ : Fin n) (μ : ℝ) : Prop where
  first : s i₀ = p
  low : φ (t i₀) < c
  pos : 0 < μ
  far : ∀ i ≠ i₀, ∀ x ∈ segment ℝ (s i) (t i), x ∈ convexHull ℝ {push p q μ, p, t i₀} → x = t i₀

variable {i₀ : Fin n} {μ : ℝ}

/-- The preimage of the triangle `p, κx, κp` lies in the small triangle. -/
lemma Near.pull (hn : Near s t p q φ c i₀ μ) (hκ : 0 < κ) (hκ1 : κ ≤ 1) (hκμ : 1 ≤ κ * (1 + μ))
    {x : E} (hx : x ∈ convexHull ℝ {p, homothety q κ (t i₀), homothety q κ p}) :
    ∃ y ∈ convexHull ℝ {push p q μ, p, t i₀}, homothety q κ y = x := by
  set P : E := homothety q κ⁻¹ p
  have hP : homothety q κ P = p := by
    simp only [P, homothety_apply, vsub_eq_sub, vadd_eq_add, add_sub_cancel_right, smul_smul,
      mul_inv_cancel₀ hκ.ne', one_smul, sub_add_cancel]
  have hi : 1 ≤ κ⁻¹ := (one_le_inv₀ hκ).2 hκ1
  have hi2 : κ⁻¹ ≤ 1 + μ := by rwa [inv_le_iff_one_le_mul₀' hκ]
  have hPm : P ∈ segment ℝ p (push p q μ) := by
    refine mem_segment_iff_lineMap.2 ⟨(κ⁻¹ - 1) / μ, ⟨div_nonneg (by linarith) hn.pos.le,
      (div_le_one hn.pos).2 (by linarith)⟩, ?_⟩
    rw [lineMap_apply_module', push, add_sub_cancel_left, smul_smul, div_mul_cancel₀ _ hn.pos.ne']
    simp only [P, homothety_apply, vsub_eq_sub, vadd_eq_add]
    module
  have h1 : ({p, homothety q κ (t i₀), homothety q κ p} : Set E) =
      homothety q κ '' {P, t i₀, p} := by
    rw [image_insert_eq, image_pair, hP]
  rw [h1, ← AffineMap.image_convexHull] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  refine ⟨y, convexHull_min ?_ (convex_convexHull ℝ _) hy, rfl⟩
  have m : ∀ {z}, z ∈ ({push p q μ, p, t i₀} : Set E) → z ∈ convexHull ℝ {push p q μ, p, t i₀} :=
    fun hz => subset_convexHull ℝ _ hz
  rintro z (rfl | rfl | rfl)
  · exact (convex_convexHull ℝ _).segment_subset (m (by simp)) (m (by simp)) hPm
  · exact m (by simp)
  · exact m (by simp)

/-- The starts of the edges when the arc shrinks and its first edge still starts at `p`. -/
def looseS (R : Set (E × E)) (s : Fin n → E) (p q : E) (i₀ : Fin n) (κ : ℝ) : R ⊕ Fin n → E :=
  Sum.elim (fun e => e.1.1) fun i => if i = i₀ then p else homothety q κ (s i)

/-- Their ends. -/
def looseT (R : Set (E × E)) (t : Fin n → E) (q : E) (κ : ℝ) : R ⊕ Fin n → E :=
  Sum.elim (fun e => e.1.2) fun i => homothety q κ (t i)

/-- **`R` and the smaller arc, still attached at `p`, form an edge system.** -/
theorem loose_system (h : ArcSplit X R s t p q φ c) (hn : Near s t p q φ c i₀ μ)
    (hκ : 0 < κ) (hκ1 : κ ≤ 1) (hκμ : 1 ≤ κ * (1 + μ)) :
    EdgeSystem ℝ (looseS R s p q i₀ κ) (looseT R t q κ) := by
  set g : E →ᵃ[ℝ] E := homothety q κ with hg
  have gq : g q = q := homothety_apply_same q κ
  have ginj : Function.Injective g := homothety_injective hκ.ne' q
  have gφ : ∀ y, φ (g y) - c = κ * (φ y - c) := apply_homothety h.hq
  have s0 : looseS R s p q i₀ κ (.inr i₀) = p := by simp [looseS]
  have s1 : ∀ i ≠ i₀, looseS R s p q i₀ κ (.inr i) = g (s i) := fun i hi => by simp [looseS, hi, hg]
  have low : φ (g (t i₀)) < c := by have := gφ (t i₀); nlinarith [hn.low]
  have sp : ∀ {i}, s i = p → i = i₀ := fun e => h.s_inj (e.trans hn.first.symm)
  -- on the plane, the smaller arc has only the image of `p` and `q`
  have up : ∀ {i y}, y ∈ segment ℝ (s i) (t i) → c ≤ φ (g y) → y = p ∨ y = q := by
    intro i y hy hc
    have h1 := gφ y
    have h2 := (h.arc i y hy).1
    exact (h.arc i y hy).2 (by nlinarith)
  let S := looseS R s p q i₀ κ
  let T := looseT R t q κ
  let Q : R ⊕ Fin n → R ⊕ Fin n → Prop := fun i j => ∀ x ∈ segment ℝ (S i) (T i),
      x ∈ segment ℝ (S j) (T j) → (x = T i ∧ x = S j) ∨ (x = S i ∧ x = T j)
  have Qs : ∀ {i j}, Q i j → Q j i := fun h y hy hy' => (h y hy' hy).symm.imp And.symm And.symm
  have r1 : ∀ e f, e ≠ f → Q (.inl e) (.inl f) := fun e f hef x hx hx' =>
    dedges_meet (h.mem_rest e.2) (h.mem_rest f.2) (fun e => hef (Subtype.ext e)) hx hx'
  have r2 : ∀ e, Q (.inl e) (.inr i₀) := fun e x hx hx' => by
    have hx'' : x ∈ segment ℝ p (g (t i₀)) := by rw [← s0]; exact hx'
    have h1 : φ x ≤ c := by
      obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hx''
      rw [apply_lineMap_lin, h.hp]; nlinarith [hγ.1]
    have h2 : x = p := edge_plane h.hp low.ne hx'' (le_antisymm h1 (h.rest _ e.2 x hx).1)
    subst h2
    rcases dedges_meet (h.mem_rest e.2) (h.mem_arc i₀)
      (fun e' => h.not_rest i₀ (e' ▸ e.2)) hx (hn.first ▸ left_mem_segment ℝ _ _) with h3 | h3
    · exact Or.inl ⟨h3.1, s0.symm⟩
    · exact absurd h3.2.symm (h.t_ne_p i₀)
  have r3 : ∀ e, ∀ i ≠ i₀, Q (.inl e) (.inr i) := fun e i hi x hx hx' => by
    have hx'' : x ∈ segment ℝ (g (s i)) (g (t i)) := by rw [← s1 i hi]; exact hx'
    rw [hg, image_homothety] at hx''
    obtain ⟨y, hy, rfl⟩ := hx''
    rcases up hy (h.rest _ e.2 _ hx).1 with rfl | rfl
    · exact absurd (sp (h.tangle.start_mem hy).symm) hi
    · change g y ∈ _ at hx
      rw [gq] at hx
      rcases dedges_meet (h.mem_rest e.2) (h.mem_arc i) (fun e' => h.not_rest i (e' ▸ e.2)) hx hy
        with h3 | h3
      · exact absurd h3.2.symm (h.s_ne_q i)
      · exact Or.inr ⟨gq.trans h3.1, congrArg g h3.2⟩
  have r4 : ∀ i ≠ i₀, Q (.inr i₀) (.inr i) := fun i hi x hx hx' => by
    have hx1 : x ∈ segment ℝ p (g (t i₀)) := by rw [← s0]; exact hx
    have hx2 : x ∈ segment ℝ (g (s i)) (g (t i)) := by rw [← s1 i hi]; exact hx'
    rw [hg, image_homothety] at hx2
    obtain ⟨y, hy, rfl⟩ := hx2
    obtain ⟨y', hy', e⟩ := hn.pull hκ hκ1 hκμ (x := g y) (by
      refine convexHull_mono ?_ (convexHull_pair (𝕜 := ℝ) p (g (t i₀)) ▸ hx1)
      rintro z (rfl | rfl) <;> simp [hg])
    obtain rfl := ginj e
    have h1 : y' = t i₀ := hn.far i hi _ hy hy'
    have h2 : (some i₀ : Option (Fin n)) ≠ some i := fun e => hi (Option.some.inj e).symm
    rcases h.sys.meet h2 (h1 ▸ right_mem_segment ℝ (s i₀) (t i₀)) hy with h3 | h3
    · exact Or.inl ⟨congrArg g h3.1, (congrArg g h3.2).trans (s1 i hi).symm⟩
    · exact absurd (h1.symm.trans (h3.1.trans hn.first)) (h.t_ne_p i₀)
  have r5 : ∀ i ≠ i₀, ∀ j ≠ i₀, i ≠ j → Q (.inr i) (.inr j) := fun i hi j hj hij x hx hx' => by
    have hx1 : x ∈ segment ℝ (g (s i)) (g (t i)) := by rw [← s1 i hi]; exact hx
    have hx2 : x ∈ segment ℝ (g (s j)) (g (t j)) := by rw [← s1 j hj]; exact hx'
    rw [hg, image_homothety] at hx1 hx2
    obtain ⟨y, hy, rfl⟩ := hx1
    obtain ⟨y', hy', e⟩ := hx2
    obtain rfl := ginj e
    have h2 : (some i : Option (Fin n)) ≠ some j := fun e => hij (Option.some.inj e)
    rcases h.sys.meet h2 hy hy' with h3 | h3
    · exact Or.inl ⟨congrArg g h3.1, (congrArg g h3.2).trans (s1 j hj).symm⟩
    · exact Or.inr ⟨(congrArg g h3.1).trans (s1 i hi).symm, congrArg g h3.2⟩
  -- a common end of the two parts lies on the plane
  have ends : ∀ e ∈ X.dedges, (∃ f ∈ R, f.1 = e.2) ∨ ∃ j, s j = e.2 := fun e he => by
    obtain ⟨⟨f, hf⟩, hfe⟩ := X.edgeSystem.ends ⟨e, he⟩
    rw [h.eq] at hf
    rcases hf with hf | ⟨j, rfl⟩
    · exact Or.inl ⟨f, hf, hfe⟩
    · exact Or.inr ⟨j, hfe⟩
  have starts : ∀ e ∈ X.dedges, (∃ f ∈ R, f.2 = e.1) ∨ ∃ j, t j = e.1 := fun e he => by
    obtain ⟨⟨f, hf⟩, hfe⟩ := X.edgeSystem.starts ⟨e, he⟩
    rw [h.eq] at hf
    rcases hf with hf | ⟨j, rfl⟩
    · exact Or.inl ⟨f, hf, hfe⟩
    · exact Or.inr ⟨j, hfe⟩
  have pl : ∀ i, ∀ y ∈ segment ℝ (s i) (t i), c ≤ φ y → y = p ∨ y = q := fun i y hy hc =>
    (h.arc i y hy).2 (le_antisymm (h.arc i y hy).1 hc)
  refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
  · rintro (e | i)
    · exact dedges_ne (a := e.1.1) (b := e.1.2) (h.mem_rest e.2)
    · by_cases hi : i = i₀
      · subst hi; rw [s0]
        exact fun e => low.ne ((congrArg φ (show p = g (t i) from e)).symm.trans h.hp)
      · rw [s1 i hi]; exact fun e => h.ne i (ginj e)
  · rintro (e | i) (f | j) hij
    · exact r1 e f (fun e => hij (congrArg _ e))
    · by_cases hj : j = i₀
      · subst hj; exact r2 e
      · exact r3 e j hj
    · by_cases hi : i = i₀
      · subst hi; exact Qs (r2 f)
      · exact Qs (r3 f i hi)
    · by_cases hi : i = i₀
      · subst hi; exact r4 j (fun e => hij (congrArg _ e.symm))
      · by_cases hj : j = i₀
        · subst hj; exact Qs (r4 i hi)
        · exact r5 i hi j hj (fun e => hij (congrArg _ e))
  · rintro (e | i)
    · rcases ends e.1 (h.mem_rest e.2) with ⟨f, hf, e1⟩ | ⟨j, hj⟩
      · exact ⟨.inl ⟨f, hf⟩, e1⟩
      · have h1 := pl j _ (left_mem_segment ℝ _ _)
          (hj ▸ (h.rest _ e.2 _ (right_mem_segment ℝ _ _)).1)
        have h2 := h1.resolve_right (h.s_ne_q j)
        exact ⟨.inr i₀, s0.trans (h2.symm.trans hj)⟩
    · rcases ends _ (h.mem_arc i) with ⟨f, hf, e1⟩ | ⟨j, hj⟩
      · have h1 := pl i _ (right_mem_segment ℝ _ _)
          ((show f.1 = t i from e1) ▸ (h.rest _ hf _ (left_mem_segment ℝ _ _)).1)
        have h2 := h1.resolve_left (h.t_ne_p i)
        refine ⟨.inl ⟨f, hf⟩, e1.trans ?_⟩
        show t i = g (t i)
        rw [h2, gq]
      · have hj0 : j ≠ i₀ := fun e => h.t_ne_p i (hj.symm.trans (e ▸ hn.first))
        exact ⟨.inr j, (s1 j hj0).trans (congrArg g hj)⟩
  · rintro (e | i)
    · rcases starts e.1 (h.mem_rest e.2) with ⟨f, hf, e1⟩ | ⟨j, hj⟩
      · exact ⟨.inl ⟨f, hf⟩, e1⟩
      · have h1 := pl j _ (right_mem_segment ℝ _ _)
          (hj ▸ (h.rest _ e.2 _ (left_mem_segment ℝ _ _)).1)
        have h2 := h1.resolve_left (h.t_ne_p j)
        refine ⟨.inr j, ?_⟩
        show g (t j) = e.1.1
        rw [h2, gq, ← h2, hj]
    · rcases starts _ (h.mem_arc i) with ⟨f, hf, e1⟩ | ⟨j, hj⟩
      · have h1 := pl i _ (left_mem_segment ℝ _ _)
          ((show f.2 = s i from e1) ▸ (h.rest _ hf _ (right_mem_segment ℝ _ _)).1)
        have h2 := h1.resolve_right (h.s_ne_q i)
        obtain rfl := sp h2
        exact ⟨.inl ⟨f, hf⟩, (e1.trans h2).trans s0.symm⟩
      · have hi : i ≠ i₀ := fun e => h.t_ne_p j (hj.trans (e ▸ hn.first))
        exact ⟨.inr j, (congrArg g hj).trans (s1 i hi).symm⟩

/-- **The vertex `κp` on the first edge.** From the system above, one Δ-move gives `R`, the segment
from `p` to `κp`, and the whole smaller arc. -/
theorem exists_loose (h : ArcSplit X R s t p q φ c) (hn : Near s t p q φ c i₀ μ)
    (hκ : 0 < κ) (hκ1 : κ < 1) (hκμ : 1 ≤ κ * (1 + μ)) {L : PolygonalLink ℝ E}
    (hL : L.dedges = edgeSet (looseS R s p q i₀ κ) (looseT R t q κ)) :
    ∃ Y, DeltaEquiv L Y ∧ ArcSplit Y (R ∪ {(p, homothety q κ p)}) (fun i => homothety q κ (s i))
      (fun i => homothety q κ (t i)) (homothety q κ p) q φ c := by
  set g : E →ᵃ[ℝ] E := homothety q κ with hg
  have gq : g q = q := homothety_apply_same q κ
  have ginj : Function.Injective g := homothety_injective hκ.ne' q
  have gφ : ∀ y, φ (g y) - c = κ * (φ y - c) := apply_homothety h.hq
  have hpq : p ≠ q := h.tangle.ne
  have gp : g p = lineMap p q (1 - κ) := by
    rw [hg, homothety_apply, lineMap_apply_module', vsub_eq_sub, vadd_eq_add]; module
  have φgp : φ (g p) = c := by have := gφ p; rw [h.hp] at this; linarith
  have low : φ (g (t i₀)) < c := by have := gφ (t i₀); nlinarith [hn.low]
  have s0 : looseS R s p q i₀ κ (.inr i₀) = p := by simp [looseS]
  have s1 : ∀ i ≠ i₀, looseS R s p q i₀ κ (.inr i) = g (s i) := fun i hi => by simp [looseS, hi, hg]
  have gpp : g p ≠ p := fun e => by
    have := lineMap_inj hpq ((gp.symm.trans e).trans (lineMap_apply_zero p q).symm); linarith
  have hmem : (p, g (t i₀)) ∈ L.dedges := by rw [hL]; exact ⟨.inr i₀, Prod.ext s0 rfl⟩
  have pgp : segment ℝ p (g p) ⊆ segment ℝ p q := by
    refine (convex_segment p q).segment_subset (left_mem_segment ℝ _ _) ?_
    exact mem_segment_iff_lineMap.2 ⟨1 - κ, ⟨by linarith, by linarith⟩, gp.symm⟩
  have gpq : segment ℝ (g p) q ⊆ segment ℝ p q := by
    refine (convex_segment p q).segment_subset ?_ (right_mem_segment ℝ _ _)
    exact mem_segment_iff_lineMap.2 ⟨1 - κ, ⟨by linarith, by linarith⟩, gp.symm⟩
  have q1 : q ∉ segment ℝ p (g p) := fun hq => by
    rw [gp, left_lineMap (by linarith)] at hq
    obtain ⟨ε, hε, e⟩ := hq
    have := lineMap_inj hpq (e.trans (lineMap_apply_one p q).symm); linarith [hε.2]
  have p1 : p ∉ segment ℝ (g p) q := fun hq => by
    rw [gp, right_lineMap (by linarith)] at hq
    obtain ⟨ε, hε, e⟩ := hq
    have := lineMap_inj hpq (e.trans (lineMap_apply_zero p q).symm); linarith [hε.1]
  have hs : ({p, g (t i₀), g p} : Set E) = {g (t i₀), p, g p} := insert_comm _ _ _
  obtain ⟨Y, hY, eY⟩ := L.exists_delta (c := g p) hmem gpp (fun e => low.ne (e ▸ φgp)) (by
      rintro x ⟨hx, hx'⟩
      exact edge_plane φgp low.ne hx' (apply_segment h.hp φgp hx)) (by
      rw [hL]
      rintro _ ⟨e | i, rfl⟩ x ⟨hx, hx'⟩
      · have h1 := h.rest _ e.2 x hx'
        have hle : φ x ≤ c := by
          have h2 : convexHull ℝ {p, g (t i₀), g p} ⊆ {y | φ y ≤ c} := by
            refine convexHull_min ?_ (convex_halfSpace_le φ.isLinear c)
            rintro w (rfl | rfl | rfl)
            exacts [h.hp.le, low.le, φgp.le]
          exact h2 hx
        have h2 := cone_plane h.hp φgp low.ne (hs ▸ hx) (le_antisymm hle h1.1)
        rcases h1.2 (pgp h2) with rfl | rfl
        · exact left_mem_segment ℝ _ _
        · exact absurd h2 q1
      · by_cases hi : i = i₀
        · subst hi
          have h3 : x ∈ segment ℝ p (g (t i)) := by rw [← s0]; exact hx'
          exact h3
        · have hx2 : x ∈ segment ℝ (g (s i)) (g (t i)) := by rw [← s1 i hi]; exact hx'
          rw [hg, image_homothety] at hx2
          obtain ⟨y, hy, rfl⟩ := hx2
          obtain ⟨y', hy', e⟩ := hn.pull hκ hκ1.le hκμ hx
          obtain rfl := ginj e
          rw [hn.far i hi _ hy hy']
          exact right_mem_segment ℝ _ _)
  refine ⟨Y, hY, (h.tangle.map g ginj (homothety_plane hκ q)).sys |> fun S => ?_⟩
  rw [gq] at S
  refine ⟨S, φgp, h.hq, ?_, ?_, ?_⟩
  · intro i x hx
    rw [hg, image_homothety] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    have h1 := gφ y
    have h2 := (h.arc i y hy).1
    refine ⟨by change φ (g y) ≤ c; nlinarith, fun e => ?_⟩
    change φ (g y) = c at e
    rw [e, sub_self] at h1
    have h3 : φ y = c := by
      have := (mul_eq_zero.1 h1.symm).resolve_left hκ.ne'; linarith
    rcases (h.arc i y hy).2 h3 with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr gq
  · rintro e (he | rfl) x hx
    · obtain ⟨h1, h2⟩ := h.rest e he x hx
      refine ⟨h1, fun h3 => ?_⟩
      rcases h2 (gpq h3) with rfl | rfl
      · exact absurd h3 p1
      · exact Or.inr rfl
    · refine ⟨(apply_segment h.hp φgp hx).ge, fun h3 => Or.inl ?_⟩
      have hx : x ∈ segment ℝ p (g p) := hx
      rw [gp] at hx h3
      obtain ⟨γ, hγ, rfl⟩ := (left_lineMap (by linarith)).1 hx
      obtain ⟨δ, hδ, e⟩ := (right_lineMap (by linarith)).1 h3
      have := lineMap_inj hpq e
      show lineMap p q γ = g p
      rw [gp]; congr 1; linarith [hγ.2, hδ.1]
  · rw [eY, hL]
    ext f
    constructor
    · rintro (⟨⟨e | i, rfl⟩, hne⟩ | rfl | rfl)
      · exact Or.inl (Or.inl e.2)
      · by_cases hi : i = i₀
        · subst hi; refine absurd ?_ hne; exact Prod.ext s0 rfl
        · exact Or.inr ⟨i, Prod.ext (s1 i hi).symm rfl⟩
      · exact Or.inl (Or.inr rfl)
      · refine Or.inr ⟨i₀, ?_⟩
        show (g (s i₀), g (t i₀)) = _
        rw [hn.first]
    · rintro ((hf | rfl) | ⟨i, rfl⟩)
      · refine Or.inl ⟨⟨.inl ⟨f, hf⟩, rfl⟩, ?_⟩
        rintro rfl
        exact absurd (h.rest _ hf _ (right_mem_segment ℝ _ _)).1 (not_le.2 low)
      · exact Or.inr (Or.inl rfl)
      · by_cases hi : i = i₀
        · subst hi; refine Or.inr (Or.inr ?_)
          show (g (s i), g (t i)) = _
          rw [hn.first]
        · refine Or.inl ⟨⟨.inr i, Prod.ext (s1 i hi) rfl⟩, fun e => ?_⟩
          have h1 : g (t i) = g (t i₀) := congrArg Prod.snd e
          have h2 : (some i : Option (Fin n)) = some i₀ := h.sys.end_injective (ginj h1)
          exact hi (Option.some.inj h2)

end ArcSplit

end QOU.MathlibExt.PL
