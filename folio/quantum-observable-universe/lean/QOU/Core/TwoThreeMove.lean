import QOU.Core.SimplexGluing

/-!
# The 2–3 move on glued tetrahedra

Two tetrahedra with a common face form a bipyramid: two ends `0`, `1` and an equator of three points. It can also be cut into three tetrahedra around the
axis that joins the two ends. Here the vertices of the three tetrahedra are numbered as follows: in the tetrahedron `k` the vertices `0`, `1` are the ends, and `2`, `3` are
the points `k + 1`, `k + 2` of the equator. In the tetrahedron `s` of the two, the vertex `0` is the end `s`, and `vert s k` is the number of the point `k` of the equator.

* `Glue.IsMove G G'`: the gluing `G` has three such tetrahedra, the gluing `G'` has the two instead, and all other faces are glued in the same way.
* `Glue.Rep`: a point of a tetrahedron of `G` and a point of a tetrahedron of `G'` are the same point of the bipyramid.
* `Glue.IsMove.rel_right`, `Glue.IsMove.rel_left`: points that are glued in `G` are glued in `G'`, and the other way round.

**Why.** Choose the bipyramid so that the two ends together are `θ` times the three points of the equator, with `3 θ = 2`. A point with the coordinates `a`, `b` at the ends and
`a ≤ b` loses `a` at both ends and gains `θ a` at each point of the equator. Then it lies in the tetrahedron of the end `1`. In the other direction, a point of one of the two tetrahedra
loses its smallest coordinate `c` on the equator at all three points, and gains `η c` at both ends, with `θ η = 1`.
Coordinates are in any ordered commutative ring with such `θ`, `η`.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Finset

namespace Point

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Coordinates with sum `1`, none of them `1`, have two that are not zero. -/
theorem two_le_card {f : Fin 4 → R} (h1 : ∑ i, f i = 1) (h : ∀ i, f i ≠ 1) : 2 ≤ (univ.filter fun i => f i ≠ 0).card := by
  by_contra hc
  have hle : (univ.filter fun i => f i ≠ 0).card ≤ 1 := by omega
  rw [← sum_filter_ne_zero] at h1
  obtain h0 | ⟨i, hi⟩ := Nat.le_one_iff_eq_zero_or_eq_one.1 hle |>.imp card_eq_zero.1 card_eq_one.1
  · rw [h0, sum_empty] at h1; exact zero_ne_one h1
  · rw [hi, sum_singleton] at h1; exact h i h1

/-- No coordinate is `1`. -/
theorem coord_ne_one (p : Point (Fin 4) R 2) (i : Fin 4) : p.coord i ≠ 1 := fun h => by
  have hs := p.sum_eq
  rw [← add_sum_erase _ _ (mem_univ i), h, add_eq_left, sum_eq_zero_iff_of_nonneg fun j _ => p.nonneg j] at hs
  have : (univ.filter fun j => p.coord j ≠ 0) ⊆ {i} := fun j hj => by
    by_contra hji
    exact (mem_filter.1 hj).2 (hs j (mem_erase.2 ⟨fun e => hji (mem_singleton.2 e), mem_univ j⟩))
  have := (p.card.trans (card_le_card this)).trans_eq (card_singleton i)
  omega

variable {θ η : R}

/-- The coordinates in the tetrahedron of the end `s`, for a point of a tetrahedron around the axis. -/
def downFun (θ : R) (s : Fin 2) (f : Fin 4 → R) : Fin 4 → R :=
  ![![max (f 0) (f 1) - min (f 0) (f 1), θ * min (f 0) (f 1), f 2 + θ * min (f 0) (f 1), f 3 + θ * min (f 0) (f 1)],
    ![θ * min (f 0) (f 1), max (f 0) (f 1) - min (f 0) (f 1), f 2 + θ * min (f 0) (f 1), f 3 + θ * min (f 0) (f 1)]] s

/-- The coordinates in a tetrahedron around the axis, for a point of the tetrahedron of the end `s`. -/
def upFun (η : R) (s : Fin 2) (f : Fin 4 → R) : Fin 4 → R :=
  ![![f 0 + η * min (f 1) (min (f 2) (f 3)), η * min (f 1) (min (f 2) (f 3)) + (f 1 - min (f 1) (min (f 2) (f 3))),
      f 2 - min (f 1) (min (f 2) (f 3)), f 3 - min (f 1) (min (f 2) (f 3))],
    ![η * min (f 0) (min (f 2) (f 3)) + (f 0 - min (f 0) (min (f 2) (f 3))), f 1 + η * min (f 0) (min (f 2) (f 3)),
      f 2 - min (f 0) (min (f 2) (f 3)), f 3 - min (f 0) (min (f 2) (f 3))]] s

/-- Four numbers that are not negative and have the sum `1`. If one is `1`, the others are `0`. -/
theorem eq_zero_of_eq_one {a b c d : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (h : a + b + c + d = 1) (h1 : a = 1) : b = 0 ∧ c = 0 ∧ d = 0 :=
  ⟨by linarith, by linarith, by linarith⟩

/-- From a tetrahedron around the axis to the tetrahedron of the end `s`. -/
def down (h3 : 3 * θ = 2) (s : Fin 2) (p : Point (Fin 4) R 2) : Point (Fin 4) R 2 :=
  have hθ : 0 < θ := by nlinarith
  have n := p.nonneg
  have hs : p.coord 0 + p.coord 1 + p.coord 2 + p.coord 3 = 1 := by rw [← p.sum_eq, Fin.sum_univ_four]
  have hm : 0 ≤ min (p.coord 0) (p.coord 1) := le_min (n 0) (n 1)
  have hM := min_add_max (p.coord 0) (p.coord 1)
  have hmM := min_le_max (a := p.coord 0) (b := p.coord 1)
  have hsum : ∑ i, downFun θ s p.coord i = 1 := by
    rw [Fin.sum_univ_four]
    fin_cases s <;> simp only [downFun, Fin.zero_eta, Fin.mk_one, Matrix.cons_val] <;> linear_combination hs + hM + min (p.coord 0) (p.coord 1) * h3
  have hnn : ∀ i, 0 ≤ downFun θ s p.coord i := fun i => by
    have := mul_nonneg hθ.le hm
    have := n 2
    have := n 3
    fin_cases s <;> fin_cases i <;> simp only [downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;> linarith
  { coord := downFun θ s p.coord
    nonneg := hnn
    sum_eq := hsum
    card := two_le_card hsum fun i hi => by
      have z : ∀ x : R, 0 ≤ x → θ * x = 0 → x = 0 := fun x _ h => (mul_eq_zero.1 h).resolve_left hθ.ne'
      have hm2 : 2 * min (p.coord 0) (p.coord 1) ≤ 1 := by linarith [n 2, n 3]
      have small : θ * min (p.coord 0) (p.coord 1) ≠ 1 := fun h => by nlinarith
      have big : min (p.coord 0) (p.coord 1) = 0 → p.coord 2 = 0 → p.coord 3 = 0 → False := fun h h2 h3 => by
        rcases min_choice (p.coord 0) (p.coord 1) with e | e <;> rw [e] at h
        · exact p.coord_ne_one 1 (by linarith)
        · exact p.coord_ne_one 0 (by linarith)
      have h0 := mul_nonneg hθ.le hm
      rw [Fin.sum_univ_four] at hsum
      have k0 := hnn 0; have k1 := hnn 1; have k2 := hnn 2; have k3 := hnn 3
      have n2 := n 2
      have n3 := n 3
      fin_cases s <;> fin_cases i <;>
        simp only [downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] at hi hsum k0 k1 k2 k3 <;>
        first
        | exact small hi
        | exact big (z _ hm (by linarith)) (by linarith) (by linarith)
        | exact p.coord_ne_one 2 (by linarith)
        | exact p.coord_ne_one 3 (by linarith) }

/-- From the tetrahedron of the end `s` to a tetrahedron around the axis. -/
def up (h3 : 2 * η = 3) (s : Fin 2) (p : Point (Fin 4) R 2) : Point (Fin 4) R 2 :=
  have hη : 0 < η := by linarith
  have n := p.nonneg
  have hs : p.coord 0 + p.coord 1 + p.coord 2 + p.coord 3 = 1 := by rw [← p.sum_eq, Fin.sum_univ_four]
  have hsum : ∑ i, upFun η s p.coord i = 1 := by
    rw [Fin.sum_univ_four]
    fin_cases s <;> simp only [upFun, Fin.zero_eta, Fin.mk_one, Matrix.cons_val]
    · linear_combination hs + min (p.coord 1) (min (p.coord 2) (p.coord 3)) * h3
    · linear_combination hs + min (p.coord 0) (min (p.coord 2) (p.coord 3)) * h3
  have key : ∀ x : R, 0 ≤ x → 0 ≤ min x (min (p.coord 2) (p.coord 3)) ∧ min x (min (p.coord 2) (p.coord 3)) ≤ x ∧
      min x (min (p.coord 2) (p.coord 3)) ≤ p.coord 2 ∧ min x (min (p.coord 2) (p.coord 3)) ≤ p.coord 3 := fun x hx =>
    ⟨le_min hx (le_min (n 2) (n 3)), min_le_left _ _, (min_le_right _ _).trans (min_le_left _ _), (min_le_right _ _).trans (min_le_right _ _)⟩
  have hnn : ∀ i, 0 ≤ upFun η s p.coord i := fun i => by
    have n0 := n 0
    have n1 := n 1
    obtain ⟨a0, a1, a2, a3⟩ := key _ (n 0)
    obtain ⟨b0, b1, b2, b3⟩ := key _ (n 1)
    have := mul_nonneg hη.le a0
    have := mul_nonneg hη.le b0
    fin_cases s <;> fin_cases i <;> simp only [upFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;> linarith
  { coord := upFun η s p.coord
    nonneg := hnn
    sum_eq := hsum
    card := two_le_card hsum fun i hi => by
      obtain ⟨a0, a1, a2, a3⟩ := key _ (n 0)
      obtain ⟨b0, b1, b2, b3⟩ := key _ (n 1)
      have z : ∀ x : R, 0 ≤ x → η * x ≤ 0 → x = 0 := fun x hx h =>
        (mul_eq_zero.1 (le_antisymm h (mul_nonneg hη.le hx))).resolve_left hη.ne'
      have ha := mul_nonneg hη.le a0
      have hb := mul_nonneg hη.le b0
      have n0 := n 0
      have n1 := n 1
      have n2 := n 2
      have n3 := n 3
      rw [Fin.sum_univ_four] at hsum
      have k0 := hnn 0; have k1 := hnn 1; have k2 := hnn 2; have k3 := hnn 3
      fin_cases s <;> fin_cases i <;>
        simp only [upFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] at hi hsum k0 k1 k2 k3 <;>
        first
        | (have e := z _ b0 (by linarith); rw [e] at hi hsum k0 k1 k2 k3;
           first
           | exact p.coord_ne_one 0 (by linarith)
           | exact p.coord_ne_one 1 (by linarith)
           | exact p.coord_ne_one 2 (by linarith)
           | exact p.coord_ne_one 3 (by linarith))
        | (have e := z _ a0 (by linarith); rw [e] at hi hsum k0 k1 k2 k3;
           first
           | exact p.coord_ne_one 0 (by linarith)
           | exact p.coord_ne_one 1 (by linarith)
           | exact p.coord_ne_one 2 (by linarith)
           | exact p.coord_ne_one 3 (by linarith)) }

end Point

/-! ## The two cuts of the bipyramid -/

/-- The vertices of the tetrahedron `k` around the axis, seen from the tetrahedron of the end `s`. The other end goes to the point `k` of the equator, which the
tetrahedron `k` does not have. -/
def bip (s : Fin 2) (k : Fin 3) : Equiv.Perm (Fin 4) :=
  ![![1, ⟨![0, 2, 3, 1], ![0, 3, 1, 2], by decide, by decide⟩, ⟨![0, 3, 1, 2], ![0, 2, 3, 1], by decide, by decide⟩],
    ![⟨![1, 0, 3, 2], ![1, 0, 3, 2], by decide, by decide⟩, ⟨![3, 0, 2, 1], ![1, 3, 2, 0], by decide, by decide⟩,
      ⟨![2, 0, 1, 3], ![1, 2, 0, 3], by decide, by decide⟩]] s k

/-- The vertex `k` of the equator in the tetrahedron of the end `s`. -/
def vert (s : Fin 2) (k : Fin 3) : Fin 4 := ![![1, 2, 3], ![1, 3, 2]] s k

namespace Glue

variable {T : Type*}

/-- A face on the boundary of the bipyramid, or of one of the other tetrahedra. -/
def Outer : T ⊕ Fin 3 → Fin 4 → Prop
  | .inl _, _ => True
  | .inr _, f => f = 0 ∨ f = 1

/-- The same face in the other cut, with the numbers of the vertices. -/
def out : T ⊕ Fin 3 → Fin 4 → (T ⊕ Fin 2) × Equiv.Perm (Fin 4)
  | .inl t, _ => (.inl t, 1)
  | .inr k, f => if f = 0 then (.inr 1, bip 1 k) else (.inr 0, bip 0 k)

/-- **A 2–3 move**: `G` has three tetrahedra around an axis, `G'` has the two tetrahedra of the same bipyramid instead, and the outer faces are glued in the same
way. -/
structure IsMove (G : Glue (T ⊕ Fin 3) (Fin 4)) (G' : Glue (T ⊕ Fin 2) (Fin 4)) : Prop where
  axis : ∀ i, G (.inr i) 2 (.inr (i + 1)) (Equiv.swap 2 3)
  face : G' (.inr 0) 0 (.inr 1) (Equiv.swap 2 3)
  left : ∀ t k t' σ, G t k t' σ → (∃ i, t = .inr i ∧ (k = 2 ∧ t' = .inr (i + 1) ∨ k = 3 ∧ t' = .inr (i + 2)) ∧ σ = Equiv.swap 2 3) ∨
    Outer t k ∧ Outer t' (σ k) ∧ G' (out t k).1 ((out t k).2 k) (out t' (σ k)).1 ((out t' (σ k)).2 * σ * (out t k).2⁻¹)
  right : ∀ s k s' σ, G' s k s' σ → (∃ a : Fin 2, s = .inr a ∧ k = 0 ∧ s' = .inr (1 - a) ∧ σ = Equiv.swap 2 3) ∨
    ∃ t l t' τ, Outer t l ∧ Outer t' (τ l) ∧ G t l t' τ ∧ s = (out t l).1 ∧ k = (out t l).2 l ∧ s' = (out t' (τ l)).1 ∧
      σ = (out t' (τ l)).2 * τ * (out t l).2⁻¹

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {θ η : R}

/-- **Two names of one point of the bipyramid**: a point of a tetrahedron of `G`, and a point of a tetrahedron of `G'`. -/
inductive Rep (hθ : 3 * θ = 2) : (T ⊕ Fin 3) × Point (Fin 4) R 2 → (T ⊕ Fin 2) × Point (Fin 4) R 2 → Prop
  | other (t : T) (p : Point (Fin 4) R 2) : Rep hθ (.inl t, p) (.inl t, p)
  | near (s : Fin 2) (k : Fin 3) (p : Point (Fin 4) R 2) (h : p.coord (![1, 0] s) ≤ p.coord (![0, 1] s)) :
      Rep hθ (.inr k, p) (.inr s, (p.down hθ s).map (bip s k))

/-- Every point of the first cut has a name in the second. -/
theorem Rep.exists_right (hθ : 3 * θ = 2) (x : (T ⊕ Fin 3) × Point (Fin 4) R 2) : ∃ y, Rep hθ x y := by
  obtain ⟨t | k, p⟩ := x
  · exact ⟨_, .other t p⟩
  · rcases le_total (p.coord 1) (p.coord 0) with h | h
    · exact ⟨_, .near 0 k p h⟩
    · exact ⟨_, .near 1 k p h⟩

/-- The names of a point in the second cut, read from there. -/
theorem rep_iff (hθ : 3 * θ = 2) (hη : 2 * η = 3) (s : Fin 2) (k : Fin 3) (p q : Point (Fin 4) R 2) :
    Rep (T := T) hθ (.inr k, p) (.inr s, q) ↔ (∀ i, q.coord (vert s k) ≤ q.coord (vert s i)) ∧ p = (q.map (bip s k)⁻¹).up hη s := by
  have hθη : θ * η = 1 := by
    have : (6 : R) * (θ * η) = 6 := by linear_combination (2 * η) * hθ + 2 * hη
    nlinarith
  have hp := p.nonneg
  have hq := q.nonneg
  have h0 : 0 < θ := by linarith
  have h1 : 0 < η := by linarith
  constructor
  · intro h
    cases h with | near _ _ _ h => ?_
    have hm : 0 ≤ θ * min (p.coord 0) (p.coord 1) := mul_nonneg h0.le (le_min (hp 0) (hp 1))
    refine ⟨fun i => ?_, Point.ext (funext fun i => ?_)⟩
    · have n2 := hp 2
      have n3 := hp 3
      change Point.downFun θ s p.coord ((bip s k).symm (vert s k)) ≤ Point.downFun θ s p.coord ((bip s k).symm (vert s i))
      obtain ⟨e, e'⟩ := (by decide : ∀ s k i, (bip s k).symm (vert s k) = ![1, 0] s ∧
        ((bip s k).symm (vert s i) = ![1, 0] s ∨ (bip s k).symm (vert s i) = 2 ∨ (bip s k).symm (vert s i) = 3)) s k i
      rw [e]
      rcases e' with e' | e' | e' <;> rw [e'] <;> fin_cases s <;>
        simp only [Point.downFun, Fin.zero_eta, Fin.mk_one, Matrix.cons_val, le_refl] <;> linarith
    · have e : (((p.down hθ s).map (bip s k)).map (bip s k)⁻¹).coord = Point.downFun θ s p.coord :=
        funext fun j => congrArg (Point.downFun θ s p.coord) ((bip s k).symm_apply_apply j)
      change p.coord i = Point.upFun η s (((p.down hθ s).map (bip s k)).map (bip s k)⁻¹).coord i
      rw [e]
      have n2 := hp 2
      have n3 := hp 3
      have c : ∀ m, η * (θ * m) = m := fun m => by linear_combination m * hθη
      have m1 : ∀ m x y : R, 0 ≤ x → 0 ≤ y → min m (min (x + m) (y + m)) = m := fun m x y hx hy =>
        min_eq_left (le_min (by linarith) (by linarith))
      fin_cases s
      · have h : p.coord 1 ≤ p.coord 0 := h
        have e1 := min_eq_right h
        have e2 := max_eq_left h
        fin_cases i <;> simp only [Point.upFun, Point.downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;>
          rw [e1, m1 _ _ _ n2 n3] <;> first | (rw [e2, c]; ring) | (rw [c]; ring) | ring
      · have h : p.coord 0 ≤ p.coord 1 := h
        have e1 := min_eq_left h
        have e2 := max_eq_right h
        fin_cases i <;> simp only [Point.upFun, Point.downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;>
          rw [e1, m1 _ _ _ n2 n3] <;> first | (rw [e2, c]; ring) | (rw [c]; ring) | ring
  · rintro ⟨h, rfl⟩
    have c : ∀ m, θ * (η * m) = m := fun m => by linear_combination m * hθη
    set q' := q.map (bip s k)⁻¹ with hq'
    have n := q'.nonneg
    have back : q'.map (bip s k) = q := Point.ext (funext fun i => congrArg q.coord ((bip s k).apply_symm_apply i))
    have low : q'.coord (![1, 0] s) ≤ q'.coord 2 ∧ q'.coord (![1, 0] s) ≤ q'.coord 3 := by
      have a := h (k + 1)
      have b := h (k + 2)
      fin_cases s <;> fin_cases k <;> exact ⟨a, b⟩
    have e : ∀ h, Rep (T := T) hθ (.inr k, q'.up hη s) (.inr s, ((q'.up hη s).down hθ s).map (bip s k)) := fun h => .near s k _ h
    have e1 : (q'.up hη s).down hθ s = q' := Point.ext (funext fun i => by
      change Point.downFun θ s (Point.upFun η s q'.coord) i = q'.coord i
      fin_cases s
      · have hm : min (q'.coord 1) (min (q'.coord 2) (q'.coord 3)) = q'.coord 1 := min_eq_left (le_min low.1 low.2)
        have h2 : η * q'.coord 1 + (q'.coord 1 - q'.coord 1) ≤ q'.coord 0 + η * q'.coord 1 := by linarith [n 0]
        fin_cases i <;> simp only [Point.upFun, Point.downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, hm, min_eq_right h2,
          max_eq_left h2] <;> first | ring1 | linear_combination c (q'.coord 1)
      · have hm : min (q'.coord 0) (min (q'.coord 2) (q'.coord 3)) = q'.coord 0 := min_eq_left (le_min low.1 low.2)
        have h2 : η * q'.coord 0 + (q'.coord 0 - q'.coord 0) ≤ q'.coord 1 + η * q'.coord 0 := by linarith [n 1]
        fin_cases i <;> simp only [Point.upFun, Point.downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, hm, min_eq_left h2,
          max_eq_right h2] <;> first | ring1 | linear_combination c (q'.coord 0))
    rw [e1, back] at e
    refine e ?_
    change Point.upFun η s q'.coord _ ≤ Point.upFun η s q'.coord _
    fin_cases s
    · have hm : min (q'.coord 1) (min (q'.coord 2) (q'.coord 3)) = q'.coord 1 := min_eq_left (le_min low.1 low.2)
      simp only [Point.upFun, Fin.zero_eta, Matrix.cons_val, hm]
      linarith [n 0]
    · have hm : min (q'.coord 0) (min (q'.coord 2) (q'.coord 3)) = q'.coord 0 := min_eq_left (le_min low.1 low.2)
      simp only [Point.upFun, Fin.mk_one, Matrix.cons_val, hm]
      linarith [n 1]

/-- Every point of the second cut has a name in the first. -/
theorem Rep.exists_left (hθ : 3 * θ = 2) (hη : 2 * η = 3) (y : (T ⊕ Fin 2) × Point (Fin 4) R 2) : ∃ x, Rep hθ x y := by
  obtain ⟨t | s, q⟩ := y
  · exact ⟨_, .other t q⟩
  · obtain ⟨k, -, hk⟩ := exists_min_image univ (fun i => q.coord (vert s i)) univ_nonempty
    exact ⟨_, (rep_iff hθ hη s k _ q).2 ⟨fun i => hk i (mem_univ i), rfl⟩⟩

theorem map_swap_swap (q : Point (Fin 4) R 2) : (q.map (Equiv.swap 2 3)).map (Equiv.swap 2 3) = q :=
  Point.ext (funext fun i => congrArg q.coord ((by decide : ∀ i : Fin 4, (Equiv.swap (2 : Fin 4) 3).symm ((Equiv.swap (2 : Fin 4) 3).symm i) = i) i))

/-- The two ends give the same point, seen from the two sides of the common face. -/
theorem down_swap (hθ : 3 * θ = 2) (k : Fin 3) (p : Point (Fin 4) R 2) :
    ((p.down hθ 0).map (bip 0 k)).map (Equiv.swap 2 3) = (p.down hθ 1).map (bip 1 k) := by
  refine Point.ext (funext fun i => ?_)
  change Point.downFun θ 0 p.coord ((bip 0 k).symm ((Equiv.swap 2 3).symm i)) = Point.downFun θ 1 p.coord ((bip 1 k).symm i)
  rw [(by decide : ∀ k i, (bip 0 k).symm ((Equiv.swap 2 3).symm i) = Equiv.swap 0 1 ((bip 1 k).symm i)) k i]
  generalize (bip 1 k).symm i = j
  fin_cases j <;> rfl

theorem down_zero (hθ : 3 * θ = 2) (s : Fin 2) (k : Fin 3) (p : Point (Fin 4) R 2) :
    ((p.down hθ s).map (bip s k)).coord 0 = max (p.coord 0) (p.coord 1) - min (p.coord 0) (p.coord 1) := by
  change Point.downFun θ s p.coord ((bip s k).symm 0) = _
  rw [(by decide : ∀ s k, (bip s k).symm 0 = ![0, 1] s) s k]
  fin_cases s <;> rfl

/-- The next tetrahedron around the axis, when the point lies on the face between them. -/
theorem up_next (hη : 2 * η = 3) {s : Fin 2} {k : Fin 3} {q : Point (Fin 4) R 2} (h : ∀ i, q.coord (vert s k) ≤ q.coord (vert s i)) :
    ((q.map (bip s k)⁻¹).up hη s).coord 2 = q.coord (vert s (k + 1)) - q.coord (vert s k) ∧
      (q.coord (vert s (k + 1)) = q.coord (vert s k) →
        ((q.map (bip s k)⁻¹).up hη s).map (Equiv.swap 2 3) = (q.map (bip s (k + 1))⁻¹).up hη s) := by
  have a := h 0
  have b := h 1
  have c := h 2
  have c0 : ∀ s k j, (q.map (bip s k)⁻¹).coord j = q.coord (bip s k j) := fun _ _ _ => rfl
  have tab : ∀ s k, bip s k (![0, 1] s) = 0 ∧ bip s k (![1, 0] s) = vert s k ∧ bip s k 2 = vert s (k + 1) ∧ bip s k 3 = vert s (k + 2) := by decide
  obtain ⟨t0, t1, t2, t3⟩ := tab s k
  obtain ⟨u0, u1, u2, u3⟩ := tab s (k + 1)
  rw [show k + 1 + 1 = k + 2 by rw [add_assoc]; rfl] at u2
  rw [show k + 1 + 2 = k by rw [add_assoc]; exact add_zero k] at u3
  have h1 := h (k + 1)
  have h2 := h (k + 2)
  have m1 : min (q.coord (vert s k)) (min (q.coord (vert s (k + 1))) (q.coord (vert s (k + 2)))) = q.coord (vert s k) := min_eq_left (le_min h1 h2)
  have f2 : ((q.map (bip s k)⁻¹).up hη s).coord 2 = q.coord (vert s (k + 1)) - q.coord (vert s k) := by
    change Point.upFun η s (q.map (bip s k)⁻¹).coord 2 = _
    fin_cases s <;> simp only [Point.upFun, Fin.zero_eta, Fin.mk_one, Matrix.cons_val, c0] at t0 t1 t2 t3 m1 ⊢ <;> rw [t1, t2, t3, m1]
  refine ⟨f2, fun e => Point.ext (funext fun i => ?_)⟩
  have m2 : min (q.coord (vert s (k + 1))) (min (q.coord (vert s (k + 2))) (q.coord (vert s k))) = q.coord (vert s k) := by
    rw [e]; exact min_eq_left (le_min h2 le_rfl)
  change Point.upFun η s (q.map (bip s k)⁻¹).coord ((Equiv.swap 2 3).symm i) = Point.upFun η s (q.map (bip s (k + 1))⁻¹).coord i
  fin_cases s <;> simp only [Fin.zero_eta, Fin.mk_one, Matrix.cons_val] at t0 t1 t2 t3 u0 u1 u2 u3 m1 m2 e <;> fin_cases i
  all_goals
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, (by decide : (Equiv.swap (2 : Fin 4) 3).symm 0 = 0), (by decide : (Equiv.swap (2 : Fin 4) 3).symm 1 = 1),
      (by decide : (Equiv.swap (2 : Fin 4) 3).symm 2 = 3), (by decide : (Equiv.swap (2 : Fin 4) 3).symm 3 = 2), Point.upFun, Matrix.cons_val, c0, t0, t1, t2, t3, u0, u1,
      u2, u3, m1, m2] <;> linarith

variable {G : Glue (T ⊕ Fin 3) (Fin 4)} {G' : Glue (T ⊕ Fin 2) (Fin 4)}

/-- On an outer face, the two names are the same point of the same triangle. -/
theorem rep_out (hθ : 3 * θ = 2) {t : T ⊕ Fin 3} {k : Fin 4} (ho : Outer t k) {p : Point (Fin 4) R 2} (hp : p.coord k = 0) :
    Rep hθ (t, p) ((out t k).1, p.map (out t k).2) := by
  have n := p.nonneg
  rcases t with t | i
  · exact .other t p
  · rcases ho with rfl | rfl
    · have e : p.down hθ 1 = p := Point.ext (funext fun i => by
        change Point.downFun θ 1 p.coord i = p.coord i
        have h0 : θ * p.coord 0 = 0 := by rw [hp, mul_zero]
        have h1 := min_eq_left (hp.trans_le (n 1))
        have h2 := max_eq_right (hp.trans_le (n 1))
        fin_cases i <;> simp only [Point.downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, h1, h2] <;> linarith)
      have := Rep.near (T := T) (hθ := hθ) 1 i p (hp.trans_le (n 1))
      rwa [e] at this
    · have e : p.down hθ 0 = p := Point.ext (funext fun i => by
        change Point.downFun θ 0 p.coord i = p.coord i
        have h0 : θ * p.coord 1 = 0 := by rw [hp, mul_zero]
        have h1 := min_eq_right (hp.trans_le (n 0))
        have h2 := max_eq_left (hp.trans_le (n 0))
        fin_cases i <;> simp only [Point.downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, h1, h2] <;> linarith)
      have := Rep.near (T := T) (hθ := hθ) 0 i p (hp.trans_le (n 0))
      rwa [e] at this

namespace IsMove

variable (hm : IsMove G G')
include hm

/-- Two names of a point in the second cut are glued there. -/
theorem agree_right (hθ : 3 * θ = 2) {x : (T ⊕ Fin 3) × Point (Fin 4) R 2} {y y' : (T ⊕ Fin 2) × Point (Fin 4) R 2} (h : Rep hθ x y) (h' : Rep hθ x y') :
    Rel G' y y' := by
  have key : ∀ (k : Fin 3) (p : Point (Fin 4) R 2), p.coord 1 ≤ p.coord 0 → p.coord 0 ≤ p.coord 1 →
      Rel G' (.inr 0, (p.down hθ 0).map (bip 0 k)) (.inr 1, (p.down hθ 1).map (bip 1 k)) := fun k p h1 h2 => by
    rw [← down_swap]
    exact .rel _ _ (.mk hm.face (by rw [down_zero, le_antisymm h2 h1, max_self, min_self, sub_self]))
  cases h with
  | other t p => cases h'; exact Rel.refl _
  | near s k p h =>
    cases h' with | near s' _ _ h' => ?_
    fin_cases s <;> fin_cases s'
    · exact Rel.refl _
    · exact key k p h h'
    · exact (key k p h' h).symm
    · exact Rel.refl _

/-- Two names of a point in the first cut are glued there. -/
theorem agree_left (hθ : 3 * θ = 2) (hη : 2 * η = 3) {x x' : (T ⊕ Fin 3) × Point (Fin 4) R 2} {y : (T ⊕ Fin 2) × Point (Fin 4) R 2} (h : Rep hθ x y)
    (h' : Rep hθ x' y) : Rel G x x' := by
  obtain ⟨t | s, q⟩ := y
  · cases h; cases h'; exact Rel.refl _
  · obtain ⟨_ | k, p⟩ := x
    · cases h
    obtain ⟨_ | k', p'⟩ := x'
    · cases h'
    have key : ∀ k, (∀ i, q.coord (vert s k) ≤ q.coord (vert s i)) → (∀ i, q.coord (vert s (k + 1)) ≤ q.coord (vert s i)) →
        Rel G (.inr k, (q.map (bip s k)⁻¹).up hη s) (.inr (k + 1), (q.map (bip s (k + 1))⁻¹).up hη s) := fun k h h' => by
      have e := le_antisymm (h' k) (h (k + 1))
      obtain ⟨e1, e2⟩ := up_next hη h
      rw [← e2 e]
      exact .rel _ _ (.mk (hm.axis k) (by rw [e1, e, sub_self]))
    obtain ⟨h1, rfl⟩ := (rep_iff hθ hη s k p q).1 h
    obtain ⟨h2, rfl⟩ := (rep_iff hθ hη s k' p' q).1 h'
    rcases (by decide : ∀ k k' : Fin 3, k' = k ∨ k' = k + 1 ∨ k = k' + 1) k k' with rfl | rfl | rfl
    · exact Rel.refl _
    · exact key k h1 h2
    · exact (key k' h2 h1).symm

omit hm in
/-- Across a face at the axis the name in the second cut stays. -/
theorem rep_axis (hθ : 3 * θ = 2) (hη : 2 * η = 3) {i : Fin 3} {p : Point (Fin 4) R 2} {y : (T ⊕ Fin 2) × Point (Fin 4) R 2} (hp : p.coord 2 = 0)
    (h : Rep hθ (.inr i, p) y) : Rep hθ (.inr (i + 1), p.map (Equiv.swap 2 3)) y := by
  obtain ⟨_ | s, q⟩ := y
  · cases h
  obtain ⟨h1, rfl⟩ := (rep_iff hθ hη s i p q).1 h
  obtain ⟨e1, e2⟩ := up_next hη h1
  have e := sub_eq_zero.1 (e1.symm.trans hp)
  exact (rep_iff hθ hη s (i + 1) _ q).2 ⟨fun j => e.trans_le (h1 j), e2 e⟩

/-- **Points glued in the first cut are glued in the second.** -/
theorem rel_right (hθ : 3 * θ = 2) (hη : 2 * η = 3) {x x' : (T ⊕ Fin 3) × Point (Fin 4) R 2} (h : Rel G x x') :
    ∀ {y y'}, Rep hθ x y → Rep hθ x' y' → Rel G' y y' := by
  induction h with
  | refl => exact fun h h' => hm.agree_right hθ h h'
  | symm _ _ _ ih => exact fun h h' => (ih h' h).symm
  | trans _ b _ _ _ ih ih' =>
    obtain ⟨z, hz⟩ := Rep.exists_right hθ b
    exact fun h h' => (ih h hz).trans (ih' hz h')
  | rel _ _ h =>
    obtain ⟨hG, hk⟩ := h
    rename_i t t' k σ p
    intro y y' hy hy'
    rcases hm.left _ _ _ _ hG with ⟨i, rfl, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩, rfl⟩ | ⟨o, o', hG'⟩
    · exact hm.agree_right hθ (rep_axis hθ hη hk hy) hy'
    · have := rep_axis hθ hη (show (p.map (Equiv.swap 2 3)).coord 2 = 0 from hk) hy'
      rw [map_swap_swap, show i + 2 + 1 = i by rw [add_assoc]; exact add_zero i] at this
      exact hm.agree_right hθ hy this
    · have hk' : (p.map σ).coord (σ k) = 0 := (Point.map_coord σ p k).trans hk
      have s := Step.mk (p := p.map (out t k).2) hG' ((Point.map_coord _ _ _).trans hk)
      have e : (p.map (out t k).2).map ((out t' (σ k)).2 * σ * (out t k).2⁻¹) = (p.map σ).map (out t' (σ k)).2 :=
        Point.ext (funext fun j => by
          change p.coord ((out t k).2.symm (((out t' (σ k)).2 * σ * (out t k).2⁻¹).symm j)) = p.coord (σ.symm ((out t' (σ k)).2.symm j))
          congr 1
          rw [Equiv.symm_apply_eq, Equiv.symm_apply_eq]
          simp [Equiv.Perm.mul_apply])
      rw [e] at s
      exact (hm.agree_right hθ hy (rep_out hθ o hk)).trans ((Relation.EqvGen.rel _ _ s).trans _ _ _ (hm.agree_right hθ (rep_out hθ o' hk') hy'))

/-- **Points glued in the second cut are glued in the first.** -/
theorem rel_left (hθ : 3 * θ = 2) (hη : 2 * η = 3) {y y' : (T ⊕ Fin 2) × Point (Fin 4) R 2} (h : Rel G' y y') :
    ∀ {x x'}, Rep hθ x y → Rep hθ x' y' → Rel G x x' := by
  induction h with
  | refl => exact fun h h' => hm.agree_left hθ hη h h'
  | symm _ _ _ ih => exact fun h h' => (ih h' h).symm
  | trans _ b _ _ _ ih ih' =>
    obtain ⟨z, hz⟩ := Rep.exists_left hθ hη b
    exact fun h h' => (ih h hz).trans (ih' hz h')
  | rel _ _ h =>
    obtain ⟨hG, hk⟩ := h
    rename_i s s' k σ q
    intro x x' hx hx'
    rcases hm.right _ _ _ _ hG with ⟨a, rfl, rfl, rfl, rfl⟩ | ⟨t, l, t', τ, o, o', hG', rfl, rfl, rfl, rfl⟩
    · refine hm.agree_left hθ hη ?_ hx'
      cases hx with | near _ i p h => ?_
      rw [down_zero, sub_eq_zero] at hk
      have e : p.coord 0 = p.coord 1 := le_antisymm
        ((le_max_left _ _).trans (hk.trans_le (min_le_right _ _))) ((le_max_right _ _).trans (hk.trans_le (min_le_left _ _)))
      fin_cases a
      · have := Rep.near (T := T) (hθ := hθ) 1 i p e.le
        rwa [← down_swap] at this
      · have := Rep.near (T := T) (hθ := hθ) 0 i p e.ge
        rw [← map_swap_swap (Point.map _ _), down_swap] at this
        exact this
    · have hq : q = (q.map (out t l).2⁻¹).map (out t l).2 :=
        Point.ext (funext fun i => (congrArg q.coord ((out t l).2.apply_symm_apply i)).symm)
      generalize q.map (out t l).2⁻¹ = p at hq
      subst hq
      have hl : p.coord l = 0 := (Point.map_coord _ _ _).symm.trans hk
      have hl' : (p.map τ).coord (τ l) = 0 := (Point.map_coord τ p l).trans hl
      have e : (p.map (out t l).2).map ((out t' (τ l)).2 * τ * (out t l).2⁻¹) = (p.map τ).map (out t' (τ l)).2 :=
        Point.ext (funext fun j => by
          change p.coord ((out t l).2.symm (((out t' (τ l)).2 * τ * (out t l).2⁻¹).symm j)) = p.coord (τ.symm ((out t' (τ l)).2.symm j))
          congr 1
          rw [Equiv.symm_apply_eq, Equiv.symm_apply_eq]
          simp [Equiv.Perm.mul_apply])
      rw [e] at hx'
      exact (hm.agree_left hθ hη hx (rep_out hθ o hl)).trans
        ((Relation.EqvGen.rel _ _ (Step.mk hG' hl)).trans _ _ _ (hm.agree_left hθ hη (rep_out hθ o' hl') hx'))

end IsMove

end Glue

end QOU.Core.SimplexGluing
