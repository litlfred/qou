import QOU.Core.AngledGluingCorner

/-!
# Turning functions on the links of a gluing, and the kernel of the gluing equations

`(i, v, k)` with `v ≠ k` is a corner of the triangle that cuts off the vertex `v` of the tetrahedron
`i`: the corner at the edge `{v, k}`. It also names the opposite side, which lies in the face `k`.

* `IsTurning y`: `y` is a function on the corners, and its difference along a side is the same, seen
  from the two triangles at the side. The turns of a closed normal curve give such a function.
* `IsEdgeFun X`: `X` is a function on the edges of the gluing.
* `total X y`: the sum of the values of `X` and of `y` at an edge of a tetrahedron. The sum over an
  edge and the opposite edge is an entry of a row of the gluing equations.

`two_nsmul_eq` is the kernel of the gluing equations, with coefficients in any abelian group `W`.
Let the rows of the edges with coefficients `X` and the row of a closed curve with coefficient `w`
add up to a multiple of `(1, 1, 1)` at every tetrahedron. If the links are connected, some closed
path along their sides crosses the curve once, and `X` is `0` at one edge, then `2 w = 0` and `2 X =
0`.

*Proof.* For the function `y` of the curve, times `w`, there is `P i v` such that `u = 2 y − P` is a
function on the vertices of the links (`vertexFun_around`). So `2 w` times the crossing number of
the curve with a closed path along the sides is `0`. Now `2 y = 0`, so `P` is constant, and `2 X =
P`.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §2.2 and Appendix A.
-/

set_option autoImplicit false

namespace OneLoop

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Finset

variable {n : ℕ} {G : Gluing n} {W : Type*} [AddCommGroup W]

/-- The same edge of the tetrahedron, from the other end. -/
def flip (c : Side n) : Side n := (c.1, c.2.2, c.2.1)

/-- The next corner at the same vertex of the link. -/
def around (G : Gluing n) (c : Side n) : Side n := rot (cross G (rot c))

/-- The difference of `y` along a side. -/
def diff (y : Side n → W) (e : Side n) : W := y (rot e) - y (rot (rot e))

/-- The difference of `y` along each side is the same from both triangles at the side. -/
def IsTurning (G : Gluing n) (y : Side n → W) : Prop :=
  ∀ e : Side n, e.2.1 ≠ e.2.2 → diff y (cross G e) = -diff y e

/-- `X` is a function on the edges of the gluing. -/
structure IsEdgeFun {S : Type*} (G : Gluing n) (X : Side n → S) : Prop where
  flip : ∀ c, X (flip c) = X c
  around : ∀ c : Side n, c.2.1 ≠ c.2.2 → X (around G c) = X c

/-- The value of `X` and the two values of `y` at an edge of a tetrahedron. -/
def total (X y : Side n → W) (c : Side n) : W := X c + (y c + y (flip c))

/-- The sums over the three pairs of opposite edges agree at every tetrahedron. -/
def IsBalanced (T : Side n → W) : Prop :=
  ∀ i, T (i, 0, 1) + T (i, 2, 3) = T (i, 0, 2) + T (i, 1, 3) ∧
    T (i, 0, 1) + T (i, 2, 3) = T (i, 0, 3) + T (i, 1, 2)

/-- `T (v a) + T (v b) − T (a b)` for the face opposite `e.2.2` and its vertex `v = e.2.1`. -/
def apex (T : Side n → W) (e : Side n) : W :=
  T (rot e) + T (rot (rot e)) - T (e.1, (rot e).2.2, (rot (rot e)).2.2)

/-- The three faces at a vertex give the same value. -/
theorem apex_rot {T : Side n → W} (hT : IsBalanced T) (hf : ∀ c, T (flip c) = T c) {e : Side n}
    (he : e.2.1 ≠ e.2.2) : apex T (rot e) = apex T e := by
  obtain ⟨i, v, k⟩ := e
  obtain ⟨h1, h2⟩ := hT i
  have s : ∀ a b, T (i, a, b) = T (i, b, a) := fun a b => hf (i, b, a)
  have e1 := s 1 0
  have e2 := s 2 0
  have e3 := s 3 0
  have e4 := s 2 1
  have e5 := s 3 1
  have e6 := s 3 2
  have g2 : T (i, 0, 1) = T (i, 0, 2) + T (i, 1, 3) - T (i, 2, 3) := by rw [← h1]; abel
  have g3 : T (i, 1, 2) = T (i, 0, 2) + T (i, 1, 3) - T (i, 0, 3) := by rw [← h1, h2]; abel
  fin_cases v <;> fin_cases k <;> first
    | exact absurd rfl he
    | (simp only [apex, rot, rotFace, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
        Matrix.cons_val, e1, e2, e3, e4, e5, e6, g2, g3]; abel)

/-- The side of the same face at the vertex `rot e`. -/
def sideA (e : Side n) : Side n := (e.1, (rot e).2.2, e.2.2)

/-- The side of the same face at the vertex `rot (rot e)`. -/
def sideB (e : Side n) : Side n := (e.1, (rot (rot e)).2.2, e.2.2)

theorem rotFace_facts : ∀ v f : Fin 4, v ≠ f →
    rotFace (rotFace v f) f = rotFace v (rotFace v f) ∧
      rotFace (rotFace v f) (rotFace v (rotFace v f)) = v ∧
      rotFace (rotFace v (rotFace v f)) f = v ∧
      rotFace (rotFace v (rotFace v f)) v = rotFace v f := by decide

theorem sideA_ne {e : Side n} (he : e.2.1 ≠ e.2.2) : (sideA e).2.1 ≠ (sideA e).2.2 :=
  (rotFace_ne _ _ he).2.symm

theorem sideB_ne {e : Side n} (he : e.2.1 ≠ e.2.2) : (sideB e).2.1 ≠ (sideB e).2.2 := by
  have : ∀ v f : Fin 4, v ≠ f → rotFace v (rotFace v f) ≠ f := by decide
  exact this _ _ he

/-- Twice `y`, corrected by a term that depends only on the triangle. -/
def vertexFun (X y : Side n → W) (c : Side n) : W := y c + y c - apex (total X y) c

theorem vertexFun_rot (X y : Side n → W) (hT : IsBalanced (total X y))
    (hX : ∀ c, X (flip c) = X c) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    vertexFun X y (rot e) = diff y e + diff y (sideA e) - diff y (sideB e) - apex X e := by
  have hf : ∀ c, total X y (flip c) = total X y c := fun c => by
    change X (flip c) + (y (flip c) + y c) = X c + (y c + y (flip c))
    rw [hX, add_comm (y (flip c))]
  rw [vertexFun, apex_rot hT hf he]
  obtain ⟨i, v, f⟩ := e
  obtain ⟨h1, h2, h3, h4⟩ := rotFace_facts v f he
  simp only [apex, total, diff, sideA, sideB, rot, flip, h1, h2, h3, h4]
  abel

theorem vertexFun_rot_rot (X y : Side n → W) (hT : IsBalanced (total X y))
    (hX : ∀ c, X (flip c) = X c) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    vertexFun X y (rot (rot e)) = vertexFun X y (rot e) - (diff y e + diff y e) := by
  have hf : ∀ c, total X y (flip c) = total X y c := fun c => by
    change X (flip c) + (y (flip c) + y c) = X c + (y c + y (flip c))
    rw [hX, add_comm (y (flip c))]
  rw [vertexFun, vertexFun, apex_rot hT hf (rot_ne he), diff]
  abel

theorem rot_cross (h : G.WellFormed) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    rot (cross G e) = ((G.partner e.1 e.2.2).1, G.perm e.1 e.2.2 e.2.1,
      G.perm e.1 e.2.2 (rot (rot e)).2.2) := by
  simp only [rot, cross]
  rw [rotFace_perm h _ _ _ _ he]

theorem rot_rot_cross (h : G.WellFormed) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    rot (rot (cross G e)) = ((G.partner e.1 e.2.2).1, G.perm e.1 e.2.2 e.2.1,
      G.perm e.1 e.2.2 (rot e).2.2) := by
  rw [rot_cross h he]
  simp only [rot]
  rw [rotFace_perm h _ _ _ _ (rotFace_ne _ _ (rotFace_ne _ _ he).1).1, rotFace_rotFace_rotFace]

theorem sideA_cross (h : G.WellFormed) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    sideA (cross G e) = cross G (sideB e) := by
  rw [sideA, rot_cross h he]
  rfl

theorem sideB_cross (h : G.WellFormed) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    sideB (cross G e) = cross G (sideA e) := by
  rw [sideB, rot_rot_cross h he]
  rfl

theorem around_rot_rot (e : Side n) : around G (rot (rot e)) = rot (cross G e) := by
  rw [around, rot_rot_rot]

/-- A function on the edges takes the same value at the three edges of a face, seen from both sides.
-/
theorem IsEdgeFun.rot_rot_cross {S : Type*} {X : Side n → S} (hX : IsEdgeFun G X)
    (h : G.WellFormed) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    X (rot (rot (cross G e))) = X (rot e) := by
  have := hX.around (rot (rot (cross G e))) (rot_ne (rot_ne (cross_ne h he)))
  rw [around_rot_rot, cross_cross h] at this
  exact this.symm

theorem IsEdgeFun.rot_cross {S : Type*} {X : Side n → S} (hX : IsEdgeFun G X)
    {e : Side n} (he : e.2.1 ≠ e.2.2) : X (rot (cross G e)) = X (rot (rot e)) := by
  rw [← around_rot_rot]
  exact hX.around _ (rot_ne (rot_ne he))

theorem apex_cross {X : Side n → W} (hX : IsEdgeFun G X) (h : G.WellFormed) {e : Side n}
    (he : e.2.1 ≠ e.2.2) : apex X (cross G e) = apex X e := by
  have h3 := hX.rot_rot_cross h (sideA_ne he)
  have h4 : rot (sideA e) = (e.1, (rot e).2.2, (rot (rot e)).2.2) :=
    Prod.ext rfl (Prod.ext rfl (rotFace_facts _ _ he).1)
  have h5 : rot (rot (cross G (sideA e))) =
      (OneLoop.flip ((cross G e).1, (rot (cross G e)).2.2, (rot (rot (cross G e))).2.2)) := by
    rw [OneLoop.rot_rot_cross h (sideA_ne he), OneLoop.rot_rot_cross h he, OneLoop.rot_cross h he,
        h4]
    rfl
  rw [h4, h5, hX.flip] at h3
  rw [apex, apex, h3, hX.rot_cross he, hX.rot_rot_cross h he, add_comm (X (rot e))]

/-- **`vertexFun` is a function on the vertices of the links.** -/
theorem vertexFun_around (h : G.WellFormed) {X y : Side n → W} (hX : IsEdgeFun G X)
    (hy : IsTurning G y) (hT : IsBalanced (total X y)) {c : Side n} (hc : c.2.1 ≠ c.2.2) :
    vertexFun X y (around G c) = vertexFun X y c := by
  have he := rot_ne hc
  have hc' : vertexFun X y c = vertexFun X y (rot (rot (rot c))) := by rw [rot_rot_rot]
  rw [hc', vertexFun_rot_rot X y hT hX.flip he, vertexFun_rot X y hT hX.flip he, around,
    vertexFun_rot X y hT hX.flip (cross_ne h he), sideA_cross h he, sideB_cross h he, hy _ he,
    hy _ (sideA_ne he), hy _ (sideB_ne he), apex_cross hX h he]
  abel

/-- The triangle across a side. -/
def Adjacent (G : Gluing n) (p q : Fin n × Fin 4) : Prop :=
  ∃ k, p.2 ≠ k ∧ q = ((cross G (p.1, p.2, k)).1, (cross G (p.1, p.2, k)).2.1)

/-- The links of the vertices form one connected surface: there is one cusp. -/
def HasOneCusp (G : Gluing n) : Prop := ∀ p q, Relation.ReflTransGen (Adjacent G) p q

/-- A closed path along the sides of the links: each side starts at the vertex where the one before
ends. -/
structure IsSidePath (G : Gluing n) (e : ℕ → Side n) (M : ℕ) : Prop where
  ne : ∀ j, (e j).2.1 ≠ (e j).2.2
  next : ∀ j, ∃ m, (around G)^[m] (rot (rot (e j))) = rot (e (j + 1))
  closed : e M = e 0

theorem iterate_around_ne (h : G.WellFormed) {c : Side n} (hc : c.2.1 ≠ c.2.2) (m : ℕ) :
    ((around G)^[m] c).2.1 ≠ ((around G)^[m] c).2.2 := by
  induction m with
  | zero => exact hc
  | succ m ih =>
    rw [Function.iterate_succ_apply']
    exact rot_ne (cross_ne h (rot_ne ih))

theorem iterate_around_eq (h : G.WellFormed) {S : Type*} {u : Side n → S}
    (hu : ∀ c : Side n, c.2.1 ≠ c.2.2 → u (around G c) = u c) {c : Side n} (hc : c.2.1 ≠ c.2.2)
    (m : ℕ) : u ((around G)^[m] c) = u c := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', hu _ (iterate_around_ne h hc m), ih]

/-- The differences of a function on the vertices add up to `0` along a closed path. -/
theorem IsSidePath.sum_diff (h : G.WellFormed) {e : ℕ → Side n} {M : ℕ} (hp : IsSidePath G e M)
    {u : Side n → W} (hu : ∀ c : Side n, c.2.1 ≠ c.2.2 → u (around G c) = u c) :
    ∑ j ∈ range M, diff u (e j) = 0 := by
  have h1 : ∀ j, diff u (e j) = u (rot (e j)) - u (rot (e (j + 1))) := fun j => by
    obtain ⟨m, hm⟩ := hp.next j
    rw [diff, ← hm, iterate_around_eq h hu (rot_ne (rot_ne (hp.ne j)))]
  rw [sum_congr rfl fun j _ => h1 j, sum_range_sub' (fun j => u (rot (e j))), hp.closed, sub_self]

/-- **The kernel of the gluing equations.** -/
theorem two_nsmul_eq (h : G.WellFormed) (hG : HasOneCusp G) {X : Side n → W} (hX : IsEdgeFun G X)
    {y : Side n → ℤ} (hy : IsTurning G y) {e : ℕ → Side n} {M : ℕ} (hp : IsSidePath G e M)
    (h1 : ∑ j ∈ range M, diff y (e j) = 1) (w : W)
    (hT : IsBalanced (total X fun c => y c • w)) {c₀ : Side n} (hc₀ : c₀.2.1 ≠ c₀.2.2)
    (h0 : X c₀ = 0) : w + w = 0 ∧ ∀ c : Side n, c.2.1 ≠ c.2.2 → X c + X c = 0 := by
  set z : Side n → W := fun c => y c • w with hz
  have hd : ∀ e, diff z e = diff y e • w := fun e => (sub_smul _ _ _).symm
  have hzt : IsTurning G z := fun e he => by rw [hd, hd, hy e he, neg_smul]
  have hu : ∀ c : Side n, c.2.1 ≠ c.2.2 → vertexFun X z (around G c) = vertexFun X z c :=
    fun c hc => vertexFun_around h hX hzt hT hc
  have hw : w + w = 0 := by
    have h2 := hp.sum_diff h hu
    have h3 : ∀ j, diff (vertexFun X z) (e j) = diff y (e j) • (w + w) := fun j => by
      rw [diff, vertexFun_rot_rot X z hT hX.flip (hp.ne j), hd, smul_add]
      abel
    rwa [sum_congr rfl fun j _ => h3 j, ← sum_smul, h1, one_smul] at h2
  have hz2 : ∀ c, z c + z c = 0 := fun c => by rw [hz, ← smul_add, hw, smul_zero]
  have hf : ∀ c, total X z (flip c) = total X z c := fun c => by
    change X (flip c) + (z (flip c) + z c) = X c + (z c + z (flip c))
    rw [hX.flip, add_comm (z (flip c))]
  have hu' : ∀ c, vertexFun X z c = -apex (total X z) c := fun c => by
    rw [vertexFun, hz2, zero_sub]
  -- `apex` depends only on the triangle, and is the same in all triangles
  have h3 : ∀ (i : Fin n) (v k k' : Fin 4), v ≠ k → v ≠ k' →
      apex (total X z) (i, v, k) = apex (total X z) (i, v, k') := by
    intro i v k k' hk hk'
    have h4 : ∀ v k k' : Fin 4, v ≠ k → v ≠ k' →
        k' = k ∨ k' = rotFace v k ∨ k' = rotFace v (rotFace v k) := by decide
    rcases h4 v k k' hk hk' with rfl | rfl | rfl
    · rfl
    · exact (apex_rot hT hf (e := (i, v, k)) hk).symm
    · exact ((apex_rot hT hf (rot_ne (d := (i, v, k)) hk)).trans
        (apex_rot hT hf (e := (i, v, k)) hk)).symm
  have h5 : ∀ c d : Side n, c.2.1 ≠ c.2.2 → d.2.1 ≠ d.2.2 →
      apex (total X z) c = apex (total X z) d := by
    intro c d hc hd
    have key : ∀ p q : Fin n × Fin 4, Relation.ReflTransGen (Adjacent G) p q →
        ∀ k l, p.2 ≠ k → q.2 ≠ l →
          apex (total X z) (p.1, p.2, k) = apex (total X z) (q.1, q.2, l) := by
      intro p q hpq
      induction hpq with
      | refl => exact fun k l hk hl => h3 _ _ _ _ hk hl
      | @tail q r _ hr ih =>
        intro k l hk hl
        obtain ⟨m, hm, rfl⟩ := hr
        rw [ih k m hk hm]
        have hs : (rot (rot (q.1, q.2, m))).2.1 ≠ (rot (rot (q.1, q.2, m))).2.2 :=
          rot_ne (rot_ne hm)
        have h6 := hu _ hs
        rw [around_rot_rot, hu', hu', neg_inj, apex_rot hT hf (cross_ne h hm),
          apex_rot hT hf (rot_ne hm), apex_rot hT hf hm] at h6
        rw [← h6]
        exact h3 _ _ _ _ (cross_ne h hm) hl
    exact key (c.1, c.2.1) (d.1, d.2.1) (hG _ _) c.2.2 d.2.2 hc hd
  -- the sum of the values at the two ends of an edge
  have h7 : ∀ c : Side n, c.2.1 ≠ c.2.2 →
      apex (total X z) c + apex (total X z) (flip c) = X c + X c := by
    intro c hc
    have hr := rot_ne (rot_ne hc)
    have h8 : apex (total X z) c = apex (total X z) (rot (rot c)) := by
      rw [apex_rot hT hf (rot_ne hc), apex_rot hT hf hc]
    have h9 : ∀ v k : Fin 4, v ≠ k → rotFace k (rotFace v (rotFace v k)) = rotFace v k ∧
        rotFace k (rotFace v k) = v ∧ k ≠ rotFace v (rotFace v k) := by decide
    obtain ⟨i, v, k⟩ := c
    obtain ⟨a1, a2, a3⟩ := h9 v k hc
    change _ + apex (total X z) (i, k, v) = _
    rw [h8, h3 i k v (rotFace v (rotFace v k)) (Ne.symm hc) a3]
    have a4 := hf (i, v, k)
    have a5 := hf (i, v, rotFace v k)
    simp only [apex, rot, a1, a2, rotFace_rotFace_rotFace] at a4 a5 ⊢
    simp only [OneLoop.flip] at a4 a5
    rw [a4, a5]
    have a6 : total X z (i, v, k) + total X z (i, v, k) = X (i, v, k) + X (i, v, k) := by
      have b1 := hz2 (i, v, k)
      have b2 := hz2 (OneLoop.flip (i, v, k))
      calc _ = X (i, v, k) + X (i, v, k) + (z (i, v, k) + z (i, v, k)) +
          (z (OneLoop.flip (i, v, k)) + z (OneLoop.flip (i, v, k))) := by rw [total]; abel
        _ = _ := by rw [b1, b2, add_zero, add_zero]
    rw [← a6]
    abel
  refine ⟨hw, fun c hc => ?_⟩
  rw [← h7 c hc, h5 c c₀ hc hc₀, h5 (OneLoop.flip c) (OneLoop.flip c₀) hc.symm hc₀.symm,
      h7 c₀ hc₀, h0,
    add_zero]

end OneLoop
