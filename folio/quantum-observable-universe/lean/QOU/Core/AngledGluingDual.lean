import QOU.Core.NeumannGluingEquations

/-!
# Tangent directions with given periods

Let `F` be a cochain on the vertex links of a gluing `G` that is closed and changes its sign when a
side is seen from the other triangle; the flux of a closed normal curve is an example. `dual F` gives
an edge pair of a tetrahedron the sum of `F` over the four sides that lie at it.

* `isTangent_dual`: `dual F` is a tangent direction of the gluing equations.
* `eval_dual`: it has the same period as `F` along every closed normal curve.

For the flux of a curve `C` the period along `C'` is twice the intersection number of `C` and `C'`.
So a symplectic basis gives a tangent direction with any given even periods
(`exists_isTangent_eval`), and a solution of the edge equations with even periods can be changed to a
solution `(c', c'')` of Neumann's equation `U c = d` (`exists_isSolution`). This holds over every
commutative ring, in particular over the integers.

The proof of `eval_dual`: let the face opposite the vertex `k` meet the link of `v` in a side, and let
`a`, `b` be the other two vertices of this face, in cyclic order. The number `F(a,k) − F(b,k)` is the
same from both sides of the face. The cochain of `dual F` differs from `F` by the differences of these
numbers, so the periods agree.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, Theorems 2.4 and 4.1.
-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, §4.
-/

set_option autoImplicit false

namespace QOU.Core.NeumannGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.AngledGluing Finset

variable {n : ℕ} {G : Gluing n} {M : Type*} [AddCommGroup M] {R : Type*} [CommRing R]

/-- The sides at the vertex `v`, in cyclic order. The opposite edge of the tetrahedron has the same
label. -/
theorem edgeLabel_opposite : ∀ v k : Fin 4, v ≠ k →
    edgeLabel (rotFace v k) (rotFace v (rotFace v k)) = edgeLabel v k := by decide

/-- The vertex that is joined to `v` by an edge with the label `c`. -/
def mate (c : Fin 3) (v : Fin 4) : Fin 4 :=
  if edgeLabel v (v + 1) = c then v + 1 else if edgeLabel v (v + 2) = c then v + 2 else v + 3

theorem ne_mate : ∀ c v, v ≠ mate c v := by decide

/-- **The dual of a cochain**: the sum over the four sides at an edge pair. -/
def dual (F : ProperSide n → M) (x : Fin n × Fin 3) : M :=
  ∑ v, F ⟨(x.1, v, mate x.2 v), ne_mate _ _⟩

/-- The value of `F` at the other two ends of a face. -/
def faceDiff (F : ProperSide n → M) (e : ProperSide n) : M :=
  F ⟨(e.1.1, rotFace e.1.2.1 e.1.2.2, e.1.2.2), (rotFace_ne _ _ e.2).2.symm⟩ -
    F ⟨(e.1.1, rotFace e.1.2.1 (rotFace e.1.2.1 e.1.2.2), e.1.2.2), by
      have : ∀ v k, v ≠ k → rotFace v (rotFace v k) ≠ k := by decide
      exact this _ _ e.2⟩

/-- A cochain changes its sign when the side is seen from the other triangle. -/
def IsOdd (h : G.WellFormed) (F : ProperSide n → M) : Prop :=
  ∀ e, F ((linkSides h).cross e) = -F e

theorem faceDiff_cross {h : G.WellFormed} {F : ProperSide n → M} (hF : IsOdd h F)
    (e : ProperSide n) : faceDiff F ((linkSides h).cross e) = faceDiff F e := by
  have h1 := hF ⟨(e.1.1, rotFace e.1.2.1 e.1.2.2, e.1.2.2), (rotFace_ne _ _ e.2).2.symm⟩
  have h2 := hF ⟨(e.1.1, rotFace e.1.2.1 (rotFace e.1.2.1 e.1.2.2), e.1.2.2), by
      have : ∀ v k, v ≠ k → rotFace v (rotFace v k) ≠ k := by decide
      exact this _ _ e.2⟩
  have r1 := rotFace_perm h e.1.1 e.1.2.2 e.1.2.1 e.1.2.2 e.2
  have r2 := rotFace_perm h e.1.1 e.1.2.2 _ _ (rot_ne (rot_ne e.2))
  simp only [rot, rotFace_rotFace_rotFace] at r2
  have e1 : faceDiff F ((linkSides h).cross e) =
      F ((linkSides h).cross ⟨(e.1.1, rotFace e.1.2.1 (rotFace e.1.2.1 e.1.2.2), e.1.2.2), by
        have : ∀ v k, v ≠ k → rotFace v (rotFace v k) ≠ k := by decide
        exact this _ _ e.2⟩) -
      F ((linkSides h).cross
        ⟨(e.1.1, rotFace e.1.2.1 e.1.2.2, e.1.2.2), (rotFace_ne _ _ e.2).2.symm⟩) := by
    refine congrArg₂ (fun a b => F a - F b) (Subtype.ext ?_) (Subtype.ext ?_)
    · exact Prod.ext rfl (Prod.ext r1 rfl)
    · refine Prod.ext rfl (Prod.ext ?_ rfl)
      show rotFace (G.perm e.1.1 e.1.2.2 e.1.2.1)
        (rotFace (G.perm e.1.1 e.1.2.2 e.1.2.1) (G.perm e.1.1 e.1.2.2 e.1.2.2)) = _
      rw [r1, r2]
      rfl
  rw [e1, h1, h2, faceDiff]
  abel

private theorem dual_aux (f : Fin 4 → Fin 4 → M) (ht : ∀ v k, v ≠ k →
      f v k + f v (rotFace v k) + f v (rotFace v (rotFace v k)) = 0) : ∀ v k, v ≠ k →
    ∑ w, f w (mate (edgeLabel v k) w) = f v k +
      ((f (rotFace v (rotFace v k)) (rotFace v k) - f k (rotFace v k)) -
        (f k (rotFace v (rotFace v k)) - f (rotFace v k) (rotFace v (rotFace v k)))) := by
  intro v k hvk
  have t := ht k v hvk.symm
  rw [← sub_eq_zero] at t ⊢
  rw [Fin.sum_univ_four]
  fin_cases v <;> fin_cases k <;> first
    | exact absurd rfl hvk
    | (refine Eq.trans ?_ t
       simp only [rotFace, mate, edgeLabel]
       simp
       abel)

/-- **The cochain of the dual** differs from `F` by differences along the sides. -/
theorem linkCochain_dual {h : G.WellFormed} {F : ProperSide n → M}
    (ht : ∀ e, F e + F ((linkSides h).rot e) + F ((linkSides h).rot ((linkSides h).rot e)) = 0)
    (e : ProperSide n) : linkCochain (dual F) e = F e +
      (faceDiff F ((linkSides h).rot e) - faceDiff F ((linkSides h).rot ((linkSides h).rot e))) := by
  obtain ⟨⟨i, v, k⟩, hvk⟩ := e
  have key := dual_aux (fun a b => if hab : a ≠ b then F ⟨(i, a, b), hab⟩ else 0)
    (fun a b hab => by
      have h1 := rot_ne (d := (i, a, b)) hab
      have h2 := rot_ne h1
      simp only [rot] at h1 h2
      simp only [dif_pos hab, dif_pos h1, dif_pos h2]
      exact ht ⟨(i, a, b), hab⟩) v k hvk
  have h0 : ∀ v k, v ≠ k → rotFace v (rotFace v k) ≠ rotFace v k ∧ k ≠ rotFace v k ∧
      k ≠ rotFace v (rotFace v k) ∧ rotFace v k ≠ rotFace v (rotFace v k) := by decide
  obtain ⟨h1, h2, h3, h4⟩ := h0 v k hvk
  simp only [dif_pos (ne_mate _ _), dif_pos (show v ≠ k from hvk), dif_pos h1, dif_pos h2,
    dif_pos h3, dif_pos h4] at key
  refine key.trans (congrArg (_ + ·) ?_)
  simp only [faceDiff, linkSides, rot, rotFace_rotFace_rotFace]

/-! ## The dual is tangent and keeps the periods -/

/-- Differences along the sides have no periods. -/
theorem period_faceDiff {h : G.WellFormed} {p : ProperSide n → M}
    (hp : ∀ e, p ((linkSides h).cross e) = p e) (C : (linkSides h).Curve) :
    C.eval (fun e => p ((linkSides h).rot e) - p ((linkSides h).rot ((linkSides h).rot e))) = 0 := by
  have key : ∀ N, (linkSides h).period
      (fun e => p ((linkSides h).rot e) - p ((linkSides h).rot ((linkSides h).rot e)))
      C.start C.turns N = p C.start - p (walk (linkSides h).move C.start C.turns N) := by
    intro N
    induction N with
    | zero => simp [Sides.period, walk]
    | succ N ih =>
      rw [Sides.period, sum_range_succ, ← Sides.period, ih, walk]
      generalize walk (linkSides h).move C.start C.turns N = d
      cases C.turns N <;> simp [Sides.arc, Sides.move, Sides.exit, sgn, hp, Sides.rot_rot_rot]
  rw [Sides.Curve.eval, key, C.closed, sub_self]

/-- **The dual has the periods of the cochain.** -/
theorem eval_dual {h : G.WellFormed} {F : ProperSide n → M} (hF : IsOdd h F)
    (ht : ∀ e, F e + F ((linkSides h).rot e) + F ((linkSides h).rot ((linkSides h).rot e)) = 0)
    (C : (linkSides h).Curve) : C.eval (linkCochain (dual F)) = C.eval F := by
  rw [show linkCochain (dual F) = _ from funext (linkCochain_dual ht), C.eval_add,
    period_faceDiff (faceDiff_cross hF), add_zero]

/-- **The dual is a tangent direction** of the gluing equations. -/
theorem isTangent_dual {h : G.WellFormed} {F : ProperSide n → M} (hF : IsOdd h F)
    (hc : (linkSides h).IsClosed F) : IsTangent G (dual F) where
  tet i := by
    simp only [dual]
    rw [sum_comm]
    refine sum_eq_zero fun v _ => ?_
    have e1 : ∀ v, rotFace v (mate 0 v) = mate 2 v ∧ rotFace v (mate 2 v) = mate 1 v := by
      decide
    rw [Fin.sum_univ_three, add_right_comm]
    refine Eq.trans ?_ (hc.tri ⟨(i, v, mate 0 v), ne_mate _ _⟩)
    simp only [linkSides, rot, (e1 v).1, (e1 v).2]
  edge φ hφ := by
    obtain ⟨i, a, b⟩ := φ
    have e0 : ∀ a b : Fin 4, a ≠ b → ∃ v k, v ≠ k ∧ rotFace v k = a ∧ rotFace v (rotFace v k) = b := by
      decide
    obtain ⟨v, k, hvk, rfl, rfl⟩ := e0 a b hφ
    refine (edgeSum_cornerFlag h (dual F) ⟨(i, v, k), hvk⟩).trans ?_
    generalize (⟨(i, v, k), hvk⟩ : ProperSide n) = e
    let S := linkSides h
    let q : ProperSide n → M := fun e => faceDiff F (S.rot (S.rot e))
    have hq : ∀ e, linkCochain (dual F) e = F e + (q (S.around e) - q e) := fun e => by
      rw [linkCochain_dual hc.tri]
      simp only [q, S, Sides.around, Sides.rot_rot_rot, faceDiff_cross hF]
    show ∑ j ∈ range (Function.minimalPeriod S.around e), linkCochain (dual F) (S.around^[j] e) = 0
    simp only [hq, sum_add_distrib, ← Function.iterate_succ_apply' S.around]
    rw [sum_range_sub (fun j => q (S.around^[j] e)), Function.iterate_minimalPeriod, hc.vertex e]
    simp

/-! ## Given periods -/

/-- A symplectic basis over a ring of characteristic `0` is one over the integers. -/
theorem _root_.QOU.Core.AngledGluing.Sides.IsSymplecticBasis.int [CharZero R] {D : Type*}
    [DecidableEq D] {S : Sides D} {ι : Type*} {l m : ι → S.Curve}
    (hB : Sides.IsSymplecticBasis R l m) : Sides.IsSymplecticBasis ℤ l m where
  span c hc hl hm C := by
    have := hB.span (fun e => (c e : R))
      ⟨fun e => by exact_mod_cast congrArg (Int.cast (R := R)) (hc.tri e),
        fun e => by exact_mod_cast congrArg (Int.cast (R := R)) (hc.vertex e)⟩
      (fun j => by rw [Sides.Curve.eval_cast, hl, Int.cast_zero])
      (fun j => by rw [Sides.Curve.eval_cast, hm, Int.cast_zero]) C
    rwa [Sides.Curve.eval_cast, Int.cast_eq_zero] at this
  self := hB.self
  other := hB.other
  ll := hB.ll
  mm := hB.mm

/-- **A tangent direction with given even periods** along a symplectic basis. -/
theorem exists_isTangent_eval {h : G.WellFormed} {ι : Type*} [Fintype ι]
    {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis R l m) (a b : ι → R) :
    ∃ t : Fin n × Fin 3 → R, IsTangent G t ∧ (∀ j, (l j).eval (linkCochain t) = 2 * a j) ∧
      ∀ j, (m j).eval (linkCochain t) = 2 * b j := by
  let F : ProperSide n → R := fun e => ∑ i, (b i * ((l i).flux e : R) + -a i * ((m i).flux e : R))
  have hodd : ∀ C : (linkSides h).Curve, ∀ e, C.flux ((linkSides h).cross e) = -C.flux e :=
    fun C e => (linkSides h).flux_cross C.closed e
  have hF : IsOdd h F := fun e => by
    simp only [F, hodd, ← sum_neg_distrib]
    exact sum_congr rfl fun i _ => by push_cast; ring
  have hc : (linkSides h).IsClosed F := by
    have hi : ∀ i, (linkSides h).IsClosed fun e =>
        b i * ((l i).flux e : R) + -a i * ((m i).flux e : R) := fun i =>
      ((l i).isClosed_flux.mul (b i)).add ((m i).isClosed_flux.mul (-a i))
    refine ⟨fun e => ?_, fun e => ?_⟩
    · simp only [F, ← sum_add_distrib]
      exact sum_eq_zero fun i _ => (hi i).tri e
    · simp only [F]
      rw [sum_comm]
      exact sum_eq_zero fun i _ => (hi i).vertex e
  have hev : ∀ C : (linkSides h).Curve, C.eval (linkCochain (dual F)) =
      ∑ i, (b i * ((l i).crossing C : R) + -a i * ((m i).crossing C : R)) := fun C => by
    rw [eval_dual hF hc.tri]
    simp only [F]
    rw [Sides.Curve.eval_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [Sides.Curve.eval_add, Sides.Curve.eval_mul, Sides.Curve.eval_mul, Sides.Curve.eval_cast,
      Sides.Curve.eval_cast]
    rfl
  refine ⟨dual F, isTangent_dual hF hc, fun j => ?_, fun j => ?_⟩
  · rw [hev, sum_eq_single_of_mem j (mem_univ j) fun i _ hij => ?_]
    · rw [hB.ll, Sides.Curve.crossing_antisymm, hB.self]
      push_cast
      ring
    · rw [hB.ll, Sides.Curve.crossing_antisymm, hB.other j i hij.symm]
      simp
  · rw [hev, sum_eq_single_of_mem j (mem_univ j) fun i _ hij => ?_]
    · rw [hB.mm, hB.self]
      push_cast
      ring
    · rw [hB.mm, hB.other i j hij]
      simp

/-- **A solution of Neumann's equation.** Let the values `x` add up to `1` in every tetrahedron and to
`2` around every edge, and let the sums along the curves be even. Then the equation `U c = d` has a
solution over the same ring. -/
theorem exists_isSolution {h : G.WellFormed} {ι : Type*} [Fintype ι]
    {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis R l m) {x : Fin n × Fin 3 → R}
    (h1 : ∀ i, ∑ c, x (i, c) = 1)
    (h2 : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G x φ = 2)
    (hl : ∀ j, ∃ a, (l j).eval (linkCochain x) = 2 * a)
    (hm : ∀ j, ∃ b, (m j).eval (linkCochain x) = 2 * b) :
    ∃ p q : Fin n → R, IsSolution h l m p q := by
  choose a ha using hl
  choose b hb using hm
  obtain ⟨t, ht, hta, htb⟩ := exists_isTangent_eval hB a b
  have e : logTriple 1 (fun i => x (i, 0) - 1 * t (i, 0)) (fun i => -(x (i, 1) - 1 * t (i, 1))) =
      fun k => x k - 1 * t k := by
    funext ⟨i, c⟩
    have s1 := h1 i
    have s2 := ht.tet i
    rw [Fin.sum_univ_three] at s1 s2
    fin_cases c
    · rfl
    · exact neg_neg _
    · show -(x (i, 1) - 1 * t (i, 1)) - (x (i, 0) - 1 * t (i, 0)) + 1 = x (i, 2) - 1 * t (i, 2)
      linear_combination s2 - s1
  refine ⟨fun i => x (i, 0) - 1 * t (i, 0), fun i => -(x (i, 1) - 1 * t (i, 1)), ⟨fun φ hφ => ?_, fun j => ?_, fun j => ?_⟩⟩
  · rw [e, edgeSum_sub_mul, h2 φ hφ, ht.edge φ hφ]; ring
  · rw [e, eval_sub_mul, ha, hta]; ring
  · rw [e, eval_sub_mul, hb, htb]; ring

/-- The image of a solution under a ring homomorphism is a solution. -/
theorem IsSolution.map {S : Type*} [CommRing S] (f : R →+* S) {h : G.WellFormed} {ι : Type*}
    {l m : ι → (linkSides h).Curve} {p q : Fin n → R} (H : IsSolution h l m p q) :
    IsSolution h l m (fun i => f (p i)) fun i => f (q i) := by
  have e : ∀ k, logTriple 1 (fun i => f (p i)) (fun i => f (q i)) k = f (logTriple 1 p q k) := by
    rintro ⟨i, c⟩
    fin_cases c
    · rfl
    · exact (map_neg f _).symm
    · show f (q i) - f (p i) + 1 = f (q i - p i + 1)
      simp
  refine ⟨fun φ hφ => ?_, fun j => ?_, fun j => ?_⟩
  · simpa only [edgeSum_eq_count, map_sum, map_zsmul, ← e, map_ofNat] using congrArg f (H.edge φ hφ)
  · simpa only [eval_eq_count, map_sum, map_zsmul, ← e, map_zero] using congrArg f (H.l j)
  · simpa only [eval_eq_count, map_sum, map_zsmul, ← e, map_zero] using congrArg f (H.m j)

end QOU.Core.NeumannGluing
