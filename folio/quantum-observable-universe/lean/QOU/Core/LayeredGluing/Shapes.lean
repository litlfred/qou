import QOU.Core.LayeredGluing.Basic

/-!
# The gluing equations of a layered triangulation

Give every edge a label, so that the labels `a`, `b` of the two slopes that stay and the labels `d`, `e` of the slope that is removed and
of the slope that is added satisfy Ptolemy's relation `d e = a ^ 2 + b ^ 2` in every layer. Then the shape parameters

* `-b ^ 2 / a ^ 2` at the edges `d` and `e`, `a ^ 2 / (d e)` at the edges `b`, and `d e / b ^ 2` at the edges `a`

solve all gluing equations: the product is `1` around every edge (`edgeProd_layered`) and along every closed normal curve in the links of the
vertices (`curve_layered`). So a solution of Ptolemy's relations that is periodic along the word is a solution of the equations of
Thurston for the complete structure.

**Why.** Cut off the vertex `v` of a tetrahedron. The side of the triangle in the face `k` has the length `len i j / (len v i * len v j)`, where
`i j` is the edge of the face that does not contain `v`. The lengths on the two sides of a face are equal, because they depend only on the labels of
the edges. The parameter of a corner is the quotient of the two sides at it, up to the sign, and the sign is right if the sides in the faces below
get the factor `-1`. So the parameters along a closed curve have the product `1`, and a walk around an edge is such a curve.

The proofs use the additive group of the exponents; the only fact on the sign `s` is `s + s = 0`. Ptolemy's relation is needed only for the
relation between the three parameters of a tetrahedron (`shapes_of_ptolemy`).

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284.
-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {m : ℕ}

/-- The entries of a list of four. -/
theorem entries_four {α : Type*} (a b c d : α) :
    ![a, b, c, d] 0 = a ∧ ![a, b, c, d] 1 = b ∧ ![a, b, c, d] 2 = c ∧ ![a, b, c, d] 3 = d := ⟨rfl, rfl, rfl, rfl⟩

/-- The entries of a list of three. -/
theorem entries_three {α : Type*} (a b c : α) : ![a, b, c] 0 = a ∧ ![a, b, c] 1 = b ∧ ![a, b, c] 2 = c := ⟨rfl, rfl, rfl⟩

/-- **Labels of the edges** of a layered triangulation. In the layer `i` the edges of the slope `a` and `b` have the labels `a i` and `b i`, the edges
below have the label `d i` and the edges above the label `e i`. The labels of the next layer are the labels of the same edges. -/
structure Labels (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (M : Type*) where
  /-- The edges with the first slope. -/
  a : Fin m → M
  /-- The edges with the second slope. -/
  b : Fin m → M
  /-- The edge below. -/
  d : Fin m → M
  /-- The edge above. -/
  e : Fin m → M
  a_next : ∀ i, a (σ i) = bif w i then a i else e i
  b_next : ∀ i, b (σ i) = bif w i then e i else b i
  d_next : ∀ i, d (σ i) = bif w i then b i else a i

variable {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {M : Type*}

/-- The label of the edge between two vertices of a tetrahedron with the labels `A`, `B`, `D`, `E`. -/
def lenOf (A B D E : M) (x y : Fin 4) : M :=
  ![![D, D, B, A], ![D, D, A, B], ![B, A, E, E], ![A, B, E, E]] x y

/-- The label of the edge between two vertices of a tetrahedron. -/
def Labels.len (ℓ : Labels σ w M) (i : Fin m) (x y : Fin 4) : M := lenOf (ℓ.a i) (ℓ.b i) (ℓ.d i) (ℓ.e i) x y

/-- The two tetrahedra at a face give its edges the same labels. -/
theorem Labels.len_cross (ℓ : Labels σ w M) (i : Fin m) (c : Fin 2) {k x y : Fin 4} (hx : x ≠ k) (hy : y ≠ k) (hxy : x ≠ y) :
    ℓ.len (beyond σ i k) ((cross (letter σ w i k) c k).2 x) ((cross (letter σ w i k) c k).2 y) = ℓ.len i x y := by
  have up : ∀ (i : Fin m) (c : Fin 2) (k x y : Fin 4), isTop k = true → x ≠ k → y ≠ k → x ≠ y →
      ℓ.len (σ i) ((cross (w i) c k).2 x) ((cross (w i) c k).2 y) = ℓ.len i x y := by
    intro i c k x y hk hx hy hxy
    have ha := ℓ.a_next i
    have hb := ℓ.b_next i
    have hd := ℓ.d_next i
    cases h : w i <;> rw [h] at ha hb hd <;> fin_cases k <;>
      first
      | exact absurd hk (by decide)
      | skip
    all_goals
      fin_cases c <;> fin_cases x <;>
        first
        | exact absurd rfl hx
        | skip
    all_goals
      fin_cases y <;>
        first
        | exact absurd rfl hy
        | exact absurd rfl hxy
        | exact ha
        | exact hb
        | exact hd
  cases hk : isTop k
  · have h2 : ∀ (L : Bool) (c : Fin 2) (k x : Fin 4), (cross L (cross L c k).1 ((cross L c k).2 k)).2 ((cross L c k).2 x) = x := by decide
    have hi : ∀ (L : Bool) (c : Fin 2) (k x y : Fin 4), x ≠ y → (cross L c k).2 x ≠ (cross L c k).2 y := by decide
    have hinj : ∀ {x y : Fin 4}, x ≠ y → (cross (letter σ w i k) c k).2 x ≠ (cross (letter σ w i k) c k).2 y := hi _ _ _ _ _
    have ht := isTop_cross (letter σ w i k) c k
    have h := up (beyond σ i k) (cross (letter σ w i k) c k).1 ((cross (letter σ w i k) c k).2 k) ((cross (letter σ w i k) c k).2 x)
      ((cross (letter σ w i k) c k).2 y) (by rw [ht, hk]; rfl) (hinj hx) (hinj hy) (hinj hxy)
    have e1 : w (beyond σ i k) = letter σ w i k := by simp only [beyond, letter, hk, cond_false]
    have e2 : σ (beyond σ i k) = i := by simp only [beyond, hk, cond_false, Equiv.apply_symm_apply]
    rw [e1, e2, h2, h2] at h
    exact h.symm
  · simp only [beyond, letter, hk, cond_true]
    exact up i c k x y hk hx hy hxy

section Additive

variable [AddCommGroup M] (ℓ : Labels σ w M) (s : M)

/-- The exponents of the shape parameters. -/
def Labels.exponent (x : Fin (m * 2) × Fin 3) : M :=
  let i := (finProdFinEquiv.symm x.1).1
  ![s + 2 • ℓ.b i - 2 • ℓ.a i, 2 • ℓ.a i - ℓ.d i - ℓ.e i, ℓ.d i + ℓ.e i - 2 • ℓ.b i] x.2

/-- The other two vertices of a triangle and a face. -/
def others : Fin 4 → Fin 4 → Fin 4 × Fin 4 :=
  ![![(0, 0), (2, 3), (1, 3), (1, 2)], ![(2, 3), (0, 0), (0, 3), (0, 2)], ![(1, 3), (0, 3), (0, 0), (0, 1)], ![(1, 2), (0, 2), (0, 1), (0, 0)]]

/-- **The side** in the face `k` of the triangle at the vertex `v`. -/
def Labels.side (i : Fin m) (v k : Fin 4) : M :=
  (bif isTop k then 0 else s) + ℓ.len i (others v k).1 (others v k).2 - ℓ.len i v (others v k).1 - ℓ.len i v (others v k).2

omit [AddCommGroup M] in
/-- The labels of the two orders of an edge are equal. -/
theorem Labels.len_comm (i : Fin m) (x y : Fin 4) : ℓ.len i x y = ℓ.len i y x := by
  fin_cases x <;> fin_cases y <;> rfl

variable {s}

omit ℓ in
/-- The two sides at a corner, for a tetrahedron with the labels `A`, `B`, `D`, `E`. -/
theorem lenOf_turn (hs : s + s = 0) {v a b : Fin 4} (ha : a ≠ v) (hb : b ≠ v) (hab : a ≠ b) (A B D E : M) (t : ℤ)
    (ht : inversions ![v, a, b, 2 - v - a - b] % 2 = 1 ∧ t = 1 ∨ inversions ![v, a, b, 2 - v - a - b] % 2 ≠ 1 ∧ t = -1) :
      s + ((bif isTop b then 0 else s) + lenOf A B D E (others v b).1 (others v b).2 - lenOf A B D E v (others v b).1 - lenOf A B D E v (others v b).2) =
      ((bif isTop a then 0 else s) + lenOf A B D E (others v a).1 (others v a).2 - lenOf A B D E v (others v a).1 - lenOf A B D E v (others v a).2) +
        t • ![s + 2 • B - 2 • A, 2 • A - D - E, D + E - 2 • B] (edgeLabel a b) := by
  revert ha hb hab
  fin_cases v <;> fin_cases a <;> fin_cases b <;> intro ha hb hab <;>
    first
    | exact absurd rfl ha
    | exact absurd rfl hb
    | exact absurd rfl hab
    | skip
  all_goals
    obtain ⟨h, rfl⟩ | ⟨h, rfl⟩ := ht <;>
      first
      | exact absurd h (by decide)
      | skip
  all_goals
    clear h ha hb hab
    simp only [lenOf, others, edgeLabel, isTop, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, entries_four, entries_three,
      Nat.reduceLT, decide_true, decide_false, cond_true, cond_false]
    refine sub_eq_zero.1 ?_
    first
    | abel1
    | exact Eq.trans (by abel1) hs

/-- The parameter of a corner is the quotient of the two sides at it. -/
theorem Labels.side_turn (hs : s + s = 0) (i : Fin m) {v a b : Fin 4} (ha : a ≠ v) (hb : b ≠ v) (hab : a ≠ b) :
    s + ℓ.side s i v b = ℓ.side s i v a + (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1) •
      ![s + 2 • ℓ.b i - 2 • ℓ.a i, 2 • ℓ.a i - ℓ.d i - ℓ.e i, ℓ.d i + ℓ.e i - 2 • ℓ.b i] (edgeLabel a b) := by
  exact lenOf_turn hs ha hb hab _ _ _ _ _ (by split_ifs with h; exacts [.inl ⟨h, rfl⟩, .inr ⟨h, rfl⟩])

/-- **The next side** of a curve is the last one plus the exponent of the corner between them. -/
theorem Labels.side_next (hs : s + s = 0) (i : Fin m) (c : Fin 2) {v a b : Fin 4} (ha : a ≠ v) (hb : b ≠ v) (hab : a ≠ b) :
    ℓ.side s (beyond σ i b) ((cross (letter σ w i b) c b).2 v) ((cross (letter σ w i b) c b).2 b) =
      ℓ.side s i v a + (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1) • ℓ.exponent s (cell i c, edgeLabel a b) := by
  have h1 : ∀ (L : Bool) (c : Fin 2) (v b : Fin 4), b ≠ v →
      others ((cross L c b).2 v) ((cross L c b).2 b) = ((cross L c b).2 (others v b).1, (cross L c b).2 (others v b).2) ∨
      others ((cross L c b).2 v) ((cross L c b).2 b) = ((cross L c b).2 (others v b).2, (cross L c b).2 (others v b).1) := by decide
  have h2 : ∀ v b : Fin 4, b ≠ v → (others v b).1 ≠ b ∧ (others v b).2 ≠ b ∧ (others v b).1 ≠ (others v b).2 ∧ v ≠ (others v b).1 ∧
      v ≠ (others v b).2 := by decide
  obtain ⟨g1, g2, g3, g4, g5⟩ := h2 v b hb
  -- the side does not change at the face, up to the sign
  have e : ℓ.side s (beyond σ i b) ((cross (letter σ w i b) c b).2 v) ((cross (letter σ w i b) c b).2 b) = s + ℓ.side s i v b := by
    have hsgn : (bif isTop ((cross (letter σ w i b) c b).2 b) then 0 else s) = s + (bif isTop b then 0 else s) := by
      rw [isTop_cross]; cases isTop b
      · exact hs.symm
      · exact (add_zero s).symm
    rw [Labels.side, Labels.side, hsgn]
    rcases h1 (letter σ w i b) c v b hb with h | h <;> rw [h]
    · rw [ℓ.len_cross i c g1 g2 g3, ℓ.len_cross i c hb.symm g1 g4, ℓ.len_cross i c hb.symm g2 g5]; abel
    · rw [ℓ.len_cross i c g2 g1 g3.symm, ℓ.len_cross i c hb.symm g1 g4, ℓ.len_cross i c hb.symm g2 g5, ℓ.len_comm i (others v b).2]; abel
  have hx : ∀ j, ℓ.exponent s (cell i c, j) = ![s + 2 • ℓ.b i - 2 • ℓ.a i, 2 • ℓ.a i - ℓ.d i - ℓ.e i, ℓ.d i + ℓ.e i - 2 • ℓ.b i] j := fun j => by
    simp only [Labels.exponent, cell, Equiv.symm_apply_apply]
  rw [e, hx]
  exact ℓ.side_turn hs i ha hb hab

/-- The next side, for the layered gluing. -/
theorem Labels.side_follows (hs : s + s = 0) {t t' : Fin (m * 2)} {v a b v' a' : Fin 4} (ha : a ≠ v) (hb : b ≠ v) (hab : a ≠ b)
    (h1 : t' = ((layered σ w).partner t b).1) (h2 : v' = (layered σ w).perm t b v) (h3 : a' = (layered σ w).perm t b b) :
    ℓ.side s (finProdFinEquiv.symm t').1 v' a' = ℓ.side s (finProdFinEquiv.symm t).1 v a +
      (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1) • ℓ.exponent s (t, edgeLabel a b) := by
  obtain ⟨i, c, rfl⟩ := exists_cell t
  subst h1 h2 h3
  rw [partner_cell, perm_cell]
  have hc : ∀ (i : Fin m) (c : Fin 2), (finProdFinEquiv.symm (cell i c)).1 = i := fun i c => by rw [cell, Equiv.symm_apply_apply]
  rw [hc, hc]
  exact ℓ.side_next hs i c ha hb hab

/-- **The exponents add up to zero along every closed normal curve.** -/
theorem Labels.holonomy_exponent (hs : s + s = 0) {γ : ℕ → Seg (m * 2)} {N : ℕ} (h : IsClosedCurve (layered σ w) γ N) :
    holonomy (ℓ.exponent s) γ N = 0 := by
  let f : Seg (m * 2) → M := fun g => ℓ.side s (finProdFinEquiv.symm g.tet).1 g.v g.enter
  have hf : ∀ j, f (γ (j + 1)) = f (γ j) + (γ j).turn • ℓ.exponent s (γ j).corner := fun j => by
    obtain ⟨h1, h2, h3⟩ := h.follows j
    exact ℓ.side_follows hs (γ j).enter_ne (γ j).exit_ne (γ j).ne h1 h3 h2
  have : ∀ n, f (γ n) = f (γ 0) + holonomy (ℓ.exponent s) γ n := by
    intro n
    induction n with
    | zero => simp [holonomy]
    | succ n ih => rw [hf, ih, holonomy, holonomy, Finset.sum_range_succ, add_assoc]
  have e := this N
  rw [h.closed] at e
  exact left_eq_add.1 e

/-- The end of the edge of a flag from which the walk around the edge is seen in the positive direction. -/
def endOf : Fin 4 → Fin 4 → Fin 4 := ![![0, 2, 3, 1], ![3, 1, 0, 2], ![1, 3, 2, 0], ![2, 0, 1, 3]]

/-- **The exponents add up to zero around every edge.** -/
theorem Labels.edgeSum_exponent (hs : s + s = 0) {φ : Flag (m * 2)} (hφ : φ.2.1 ≠ φ.2.2) :
    edgeSum (layered σ w) (ℓ.exponent s) φ = 0 := by
  let G := layered σ w
  let f : Flag (m * 2) → M := fun φ => ℓ.side s (finProdFinEquiv.symm φ.1).1 (endOf φ.2.1 φ.2.2) φ.2.2
  have h1 : ∀ k l : Fin 4, k ≠ l → l ≠ endOf k l ∧ k ≠ endOf k l ∧ inversions ![endOf k l, l, k, 2 - endOf k l - l - k] % 2 = 1 ∧
      edgeLabel l k = edgeLabel k l := by decide
  have h2 : ∀ (L : Bool) (c : Fin 2) (k l : Fin 4), k ≠ l → (cross L c k).2 l ≠ (cross L c k).2 k ∧
      endOf ((cross L c k).2 l) ((cross L c k).2 k) = (cross L c k).2 (endOf k l) := by decide
  have hf : ∀ φ : Flag (m * 2), φ.2.1 ≠ φ.2.2 → (G.next φ).2.1 ≠ (G.next φ).2.2 ∧ f (G.next φ) = f φ + ℓ.exponent s (edgeKey φ) := by
    rintro ⟨t, k, l⟩ hkl
    obtain ⟨g1, g2, g3, g4⟩ := h1 k l hkl
    obtain ⟨i, c, rfl⟩ := exists_cell t
    have h3 := h2 (letter σ w i k) c k l hkl
    rw [← perm_cell (σ := σ)] at h3
    refine ⟨h3.1, ?_⟩
    have := ℓ.side_follows hs g1 g2 hkl.symm (t := cell i c) rfl h3.2 rfl
    rw [if_pos g3, one_zsmul, g4] at this
    exact this
  have : ∀ n, (G.next^[n] φ).2.1 ≠ (G.next^[n] φ).2.2 ∧ f (G.next^[n] φ) = f φ + ∑ j ∈ Finset.range n, ℓ.exponent s (edgeKey (G.next^[j] φ)) := by
    intro n
    induction n with
    | zero => exact ⟨hφ, by simp⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply', Finset.sum_range_succ, ← add_assoc, ← ih.2]
      exact hf _ ih.1
  have e := (this (Function.minimalPeriod G.next φ)).2
  rw [Function.iterate_minimalPeriod] at e
  rw [edgeSum, cycleSum_eq_sum_range]
  exact left_eq_add.1 e

end Additive

section Ring

variable {R : Type*} [CommRing R]

/-- **A periodic solution of Ptolemy's relations**: units as labels of the edges, with `d e = a ^ 2 + b ^ 2` in every layer. -/
structure Ptolemy (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (R : Type*) [CommRing R] extends Labels σ w Rˣ where
  ptolemy : ∀ i, (d i * e i : R) = a i ^ 2 + b i ^ 2

/-- The same labels in the additive notation. -/
def Labels.toAdd (ℓ : Labels σ w Rˣ) : Labels σ w (Additive Rˣ) where
  a i := .ofMul (ℓ.a i)
  b i := .ofMul (ℓ.b i)
  d i := .ofMul (ℓ.d i)
  e i := .ofMul (ℓ.e i)
  a_next i := by rw [ℓ.a_next]; cases w i <;> rfl
  b_next i := by rw [ℓ.b_next]; cases w i <;> rfl
  d_next i := by rw [ℓ.d_next]; cases w i <;> rfl

/-- **The shape parameters** `-b² / a²`, `a² / (d e)` and `d e / b²`. -/
def Labels.shape (ℓ : Labels σ w Rˣ) (x : Fin (m * 2) × Fin 3) : Rˣ :=
  let i := (finProdFinEquiv.symm x.1).1
  ![-(ℓ.b i ^ 2 * (ℓ.a i ^ 2)⁻¹), ℓ.a i ^ 2 * (ℓ.d i * ℓ.e i)⁻¹, ℓ.d i * ℓ.e i * (ℓ.b i ^ 2)⁻¹] x.2

theorem Labels.ofMul_shape (ℓ : Labels σ w Rˣ) (x : Fin (m * 2) × Fin 3) :
    Additive.ofMul (ℓ.shape x) = ℓ.toAdd.exponent (.ofMul (-1)) x := by
  obtain ⟨t, j⟩ := x
  set i := (finProdFinEquiv.symm t).1 with hi
  have h0 : -(ℓ.b i ^ 2 * (ℓ.a i ^ 2)⁻¹) = -1 * ℓ.b i ^ 2 / ℓ.a i ^ 2 := by rw [div_eq_mul_inv, neg_one_mul, neg_mul]
  have h1 : ℓ.a i ^ 2 * (ℓ.d i * ℓ.e i)⁻¹ = ℓ.a i ^ 2 / ℓ.d i / ℓ.e i := by rw [div_div, div_eq_mul_inv]
  have h2 : ℓ.d i * ℓ.e i * (ℓ.b i ^ 2)⁻¹ = ℓ.d i * ℓ.e i / ℓ.b i ^ 2 := by rw [div_eq_mul_inv]
  fin_cases j
  · exact congrArg Additive.ofMul h0
  · exact congrArg Additive.ofMul h1
  · exact congrArg Additive.ofMul h2

theorem ofMul_neg_one_add : Additive.ofMul (-1 : Rˣ) + .ofMul (-1) = 0 := by
  rw [← ofMul_mul, neg_one_mul, neg_neg, ofMul_one]

/-- **The product around every edge is `1`.** -/
theorem Labels.edgeProd_layered (ℓ : Labels σ w Rˣ) {φ : Flag (m * 2)} (hφ : φ.2.1 ≠ φ.2.2) : edgeProd (layered σ w) ℓ.shape φ = 1 := by
  have h := ℓ.toAdd.edgeSum_exponent ofMul_neg_one_add hφ
  rw [edgeSum, cycleSum_eq_sum_range] at h
  simp only [← ofMul_shape] at h
  exact h

/-- **The product along every closed normal curve is `1`.** -/
theorem Labels.curve_layered (ℓ : Labels σ w Rˣ) {γ : ℕ → Seg (m * 2)} {N : ℕ} (h : IsClosedCurve (layered σ w) γ N) :
    ∏ j ∈ Finset.range N, ℓ.shape (γ j).corner ^ (γ j).turn = 1 := by
  have h := ℓ.toAdd.holonomy_exponent ofMul_neg_one_add h
  rw [holonomy] at h
  simp only [← ofMul_shape] at h
  exact h

/-- **Ptolemy's relation** gives the relations between the three parameters `x`, `y`, `z` of a tetrahedron: `(1 - x) y = 1` and `x z = x - 1`. -/
theorem Ptolemy.shape_relations (p : Ptolemy σ w R) (t : Fin (m * 2)) :
    (1 - (p.shape (t, 0) : R)) * p.shape (t, 1) = 1 ∧ (p.shape (t, 0) : R) * p.shape (t, 2) = p.shape (t, 0) - 1 := by
  obtain ⟨i, c, rfl⟩ := exists_cell t
  have h := p.ptolemy i
  have hx : ∀ j, p.shape (cell i c, j) = ![-(p.b i ^ 2 * (p.a i ^ 2)⁻¹), p.a i ^ 2 * (p.d i * p.e i)⁻¹, p.d i * p.e i * (p.b i ^ 2)⁻¹] j := fun j => by
    simp only [Labels.shape, cell, Equiv.symm_apply_apply]
  rw [hx, hx, hx]
  simp only [entries_three, Units.val_neg, Units.val_mul, Units.val_pow_eq_pow_val]
  have ha := (p.a i ^ 2).mul_inv
  have hb := (p.b i ^ 2).mul_inv
  have hD := (p.d i * p.e i).mul_inv
  rw [Units.val_pow_eq_pow_val] at ha hb
  rw [Units.val_mul] at hD
  constructor
  · linear_combination hD + ((p.d i * p.e i)⁻¹ : Rˣ) * (p.b i : R) ^ 2 * ha - ((p.d i * p.e i)⁻¹ : Rˣ) * h
  · linear_combination -((p.a i ^ 2)⁻¹ : Rˣ) * (p.d i * p.e i : R) * hb - ((p.a i ^ 2)⁻¹ : Rˣ) * h - ha

end Ring

end QOU.Core.LayeredGluing
