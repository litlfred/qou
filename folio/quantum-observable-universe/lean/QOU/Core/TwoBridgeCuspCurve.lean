import QOU.Core.TwoBridgeSegmentVariables

/-!
# QOU.Core.TwoBridgeCuspCurve — the completeness equation as the holonomy of a closed cusp curve

Cut off a small triangle at each vertex of each tetrahedron of the collapsed 2-bridge
triangulation. The triangles are glued along their sides by the face pairings, and they tile the
link of the ideal vertex. The triangle at the vertex `v` has one side in each face `a ≠ v`. A curve
that enters the triangle through the side `a` and leaves through the side `b` turns round one corner
of the triangle, which lies on the edge from `v` to the fourth vertex; it multiplies the holonomy by
the shape parameter of that edge, or by its inverse, according to the direction of the turn
(Thurston's notes, Ch. 4; Neumann–Zagier 1985). `Word.CuspPath` is this rule for curves in the
collapse, with parameters in any commutative group.

`Word.cuspPath_meridian`: there is a **closed** curve through the triangles of
`S_1, I_2, …, I_{t-1}, N_t`, where `t` is the first crossing after `1` with another letter, whose
holonomy is the quotient of the two sides of the equation `Word.Reduced.meridian`. Hence that
equation says exactly that this curve has trivial holonomy (`Word.meridian_iff_holonomy`).

A curve also collects the elements of the faces it crosses, for any choice of an element of a group
for each face; for a flat cocycle this is the element of the curve in the fundamental group. See
`TwoBridgeMeridian` for the element of the closed curve above in the knot group.

That the curve is isotopic to a meridian of the knot is a statement about the glued space and is
not claimed here.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)} {M : Type*} [CommGroup M]
  {Γ : Type*} [Group Γ]

/-- The vertex of a tetrahedron different from the distinct vertices `v`, `a`, `b`. -/
def fourth (v a b : Fin 4) : Fin 4 := 2 - v - a - b

theorem fourth_ne : ∀ v a b : Fin 4, v ≠ a → v ≠ b → a ≠ b →
    fourth v a b ≠ v ∧ fourth v a b ≠ a ∧ fourth v a b ≠ b := by decide

/-- The direction of the turn from the side `a` to the side `b` of the triangle at `v`: whether
`(v, fourth, a, b)` is an even order of the vertices. -/
def turnDir (v a b : Fin 4) : Bool := inversions ![v, fourth v a b, a, b] % 2 = 0

/-- Turning back reverses the direction. -/
theorem turnDir_swap : ∀ v a b : Fin 4, v ≠ a → v ≠ b → a ≠ b →
    turnDir v b a = !turnDir v a b := by decide

/-- The factor of the holonomy for the turn from the side `a` to the side `b` at the vertex `v` of
the tetrahedron `x`. -/
def turnFactor (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (x : Fin (n + 1) × Fin 4) (v a b : Fin 4) :
    M := pw (turnDir v a b) (s x (quad s(v, fourth v a b)))

/-- A place on a curve in the link: a tetrahedron, the vertex that is cut off, and the face through
which the curve has entered. -/
abbrev CuspPlace (n : ℕ) := (Fin (n + 1) × Fin 4) × Fin 4 × Fin 4

/-- **Curves in the link of the ideal vertex** of the collapse, with their holonomy `m` and the
product `g` of the elements `el` of the faces they cross. -/
inductive CuspPath (w : Word n) (s : Fin (n + 1) × Fin 4 → Fin 3 → M)
    (el : Fin (n + 1) × Fin 4 → Fin 4 → Γ) (P : CuspPlace n) : CuspPlace n → M → Γ → Prop
  | refl : CuspPath w s el P P 1 1
  | step {x y : Fin (n + 1) × Fin 4} {v a b g : Fin 4} {σ : Fin 4 → Fin 4} {m : M}
      {u : Γ} (h : CuspPath w s el P (x, v, a) m u) (hx : ¬ w.Removed x) (hy : ¬ w.Removed y)
      (hva : v ≠ a) (hvb : v ≠ b) (hab : a ≠ b)
      (ht : w.diagram.Through cut (x, b) (y, g) σ) :
      CuspPath w s el P (y, σ v, g) (m * turnFactor s x v a b) (u * el x b)

/-- One step, with the values named. -/
theorem CuspPath.next {s : Fin (n + 1) × Fin 4 → Fin 3 → M}
    {el : Fin (n + 1) × Fin 4 → Fin 4 → Γ} {P : CuspPlace n}
    {x y : Fin (n + 1) × Fin 4} {v v' a b g : Fin 4} {σ : Fin 4 → Fin 4} {m m' : M} {u u' : Γ}
    (h : w.CuspPath s el P (x, v, a) m u) (hx : ¬ w.Removed x) (hy : ¬ w.Removed y)
    (hv : v ≠ a ∧ v ≠ b ∧ a ≠ b) (ht : w.diagram.Through cut (x, b) (y, g) σ) (hσ : σ v = v')
    (hm : m * turnFactor s x v a b = m') (hu : u * el x b = u') :
    w.CuspPath s el P (y, v', g) m' u' := by
  subst hσ hm hu
  exact h.step hx hy hv.1 hv.2.1 hv.2.2 ht

/-- The vertex that the curve follows in the middle column. -/
def cuspVertex (b : Bool) : Fin 4 := if b then 2 else 3

theorem turnFactor_south (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (x : Fin (n + 1) × Fin 4) :
    ∀ b, turnFactor s x 0 (fa b) (fb b) = pw b (s x 0) := by
  intro b
  have h : ∀ b, turnDir 0 (fa b) (fb b) = b ∧ quad s(0, fourth 0 (fa b) (fb b)) = 0 := by decide
  rw [turnFactor, (h b).1, (h b).2]

theorem turnFactor_middle (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (x : Fin (n + 1) × Fin 4) :
    ∀ b, turnFactor s x (cuspVertex b) 1 0 = (pw b (s x 0))⁻¹ := by
  intro b
  have h : ∀ b, turnDir (cuspVertex b) 1 0 = !b ∧
      quad s(cuspVertex b, fourth (cuspVertex b) 1 0) = 0 := by decide
  rw [turnFactor, (h b).1, (h b).2, pw_not]

/-- The curve from `S_1` down the middle column to the crossing `j`, where it enters `I_j`, or `N_j`
at the first change of letter. -/
theorem cuspPath_down (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → M)
    (el : Fin (n + 1) × Fin 4 → Fin 4 → Γ) :
    ∀ (d : ℕ) (j : Fin (n + 1)), j.val = d + 2 → j ≤ p →
      (∀ m, one < m → m < j → w.letter m = w.letter one ∧ el (w.I m) 0 = 1) →
      w.CuspPath s el (w.S one, 0, fa (w.letter one))
        (if w.letter j = w.letter one then w.I j else w.N j, cuspVertex (w.letter one), 1)
        (pw (w.letter one) (s (w.S one) 0 * (∏ k ∈ Ioo one j, s (w.I k) 0)⁻¹))
        (el (w.S one) (fb (w.letter one))) := by
  have h1 := h.one_val
  have hv : ∀ b, (0 : Fin 4) ≠ fa b ∧ (0 : Fin 4) ≠ fb b ∧ fa b ≠ fb b := by decide
  have hc : ∀ b, cuspVertex b ≠ 1 ∧ cuspVertex b ≠ 0 ∧ (1 : Fin 4) ≠ 0 := by decide
  have hf : ∀ b, permFirstInner b 0 = cuspVertex b := by decide
  have hm : ∀ b, (![1, 0, 2, 3] : Fin 4 → Fin 4) (cuspVertex b) = cuspVertex b := by decide
  intro d
  induction d with
  | zero =>
    intro j hj hjp _
    have hoj : one.val + 1 = j.val := by omega
    have he : Ioo one j = ∅ := by
      ext k; simp only [mem_Ioo, Fin.lt_def, notMem_empty, iff_false]; omega
    have hr := row_first_inner h hoj
    have hS := (isTet_iff h _).1 (isTet_S (w := w) le_rfl h.one_lt)
    rw [he, prod_empty, inv_one, mul_one]
    split_ifs with hl
    · have r := hr.1 hl
      exact CuspPath.refl.next hS ((isTet_iff h _).1 r.2.1) (hv _) r.2.2.1 (hf _)
        (by rw [one_mul, turnFactor_south]) (one_mul _)
    · have r := hr.2 hl
      exact CuspPath.refl.next hS ((isTet_iff h _).1 r.2.1) (hv _) r.2.2.1 (hf _)
        (by rw [one_mul, turnFactor_south]) (one_mul _)
  | succ d ih =>
    intro j hj hjp hall
    have hij : (pr j).val + 1 = j.val := by change j.val - 1 + 1 = _; omega
    have hlt : pr j < j := Fin.lt_def.2 (by omega)
    have ho : one < pr j := Fin.lt_def.2 (by omega)
    obtain ⟨hli, hel⟩ := hall _ ho hlt
    have q := ih (pr j) (by omega) (hlt.le.trans hjp) fun m a b => hall m a (b.trans hlt)
    rw [if_pos hli] at q
    have hI := (isTet_iff h _).1 (isTet_I (w := w) ho (hlt.trans_le hjp))
    have hprod : ∏ k ∈ Ioo one j, s (w.I k) 0 =
        (∏ k ∈ Ioo one (pr j), s (w.I k) 0) * s (w.I (pr j)) 0 := by
      have he : Ioo one j = insert (pr j) (Ioo one (pr j)) := by
        ext k
        simp only [mem_Ioo, mem_insert, Fin.ext_iff, Fin.lt_def] at ho ⊢
        omega
      rw [he, prod_insert (by simp), mul_comm]
    have hfac : pw (w.letter one) (s (w.S one) 0 * (∏ k ∈ Ioo one (pr j), s (w.I k) 0)⁻¹) *
        turnFactor s (w.I (pr j)) (cuspVertex (w.letter one)) 1 0 =
        pw (w.letter one) (s (w.S one) 0 * (∏ k ∈ Ioo one j, s (w.I k) 0)⁻¹) := by
      rw [turnFactor_middle, ← pw_inv, ← pw_mul, hprod, mul_inv, mul_assoc]
    split_ifs with hl
    · have hjp' : j < p := hjp.lt_of_ne (by
        rintro rfl
        obtain ⟨i, a, b, c⟩ := h.exists_ne
        rcases b.eq_or_lt with rfl | b
        · exact c hl
        · exact c (hall i a b).1)
      have r := row_middle_II hij ho hjp' (hl.trans hli.symm)
      exact q.next hI ((isTet_iff h _).1 r.2.1) (hc _) r.2.2.1 (hm _) hfac (by rw [hel, mul_one])
    · have r := row_middle_IN hij ho hjp fun e => hl (e.trans hli)
      exact q.next hI ((isTet_iff h _).1 r.2.1) (hc _) r.2.2.1 (hm _) hfac (by rw [hel, mul_one])

/-- **The closed curve** through `S_1, I_2, …, I_{t-1}, N_t` and its holonomy. If the elements of the
faces down the middle column are `1`, the curve has the element of its two other faces. -/
theorem cuspPath_meridian (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → M)
    (el : Fin (n + 1) × Fin 4 → Fin 4 → Γ) {t : Fin (n + 1)} (ht : w.First one t) (htp : t ≤ p)
    (hel : ∀ m, one < m → m < t → el (w.I m) 0 = 1) :
    w.CuspPath s el (w.S one, 0, fa (w.letter one)) (w.S one, 0, fa (w.letter one))
      (pw (w.letter one)
        (s (w.S one) 0 * (s (w.N t) 0 * ∏ k ∈ Ioo one t, s (w.I k) 0)⁻¹))
      (el (w.S one) (fb (w.letter one)) * el (w.N t) 0) := by
  have h1 := h.one_val
  have h2 := Fin.lt_def.1 ht.1
  have hall : ∀ m, one < m → m < t → w.letter m = w.letter one := fun m a b => by
    by_contra e; exact absurd (ht.2.2 m a e) (not_le.2 b)
  have q := cuspPath_down h s el (t.val - 2) t (by omega) htp fun m a b => ⟨hall m a b, hel m a b⟩
  rw [if_neg ht.2.1] at q
  have r := row_first_outer h ht.1 ht.2.1 ht.2.2
  obtain ⟨τ, r1, r2⟩ := r.2.2.1.symm
  have hc : ∀ b, cuspVertex b ≠ 1 ∧ cuspVertex b ≠ 0 ∧ (1 : Fin 4) ≠ 0 := by decide
  have ho : ∀ b, permFirstOuter b 0 = cuspVertex b := by decide
  refine q.next ((isTet_iff h _).1 r.2.1) ((isTet_iff h _).1 r.1) (hc _) r1
    (by rw [← ho, r2]) ?_ rfl
  rw [turnFactor_middle, ← pw_inv, ← pw_mul, mul_inv, mul_assoc, mul_comm (s (w.N t) 0)⁻¹]

theorem pw_eq_one (b : Bool) (g : M) : pw b g = 1 ↔ g = 1 := by
  cases b
  · exact inv_eq_one
  · exact Iff.rfl

/-- **The completeness equation says that this closed curve has trivial holonomy.** -/
theorem meridian_iff_holonomy (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (t : Fin (n + 1)) :
    pw (w.letter one)
        (s (w.S one) 0 * (s (w.N t) 0 * ∏ k ∈ Ioo one t, s (w.I k) 0)⁻¹) = 1 ↔
      s (w.N t) 0 * ∏ k ∈ Ioo one t, s (w.I k) 0 = s (w.S one) 0 := by
  rw [pw_eq_one, mul_inv_eq_one, eq_comm]

end Word

end QOU.Core.OctahedralGluing
