import QOU.Core.AngledGluingScaling
import QOU.Core.AngledGluingTangent
import QOU.Core.LinkFrame

/-!
# Corners of the vertex links and flags of the gluing

A corner of a vertex link lies at an edge of a tetrahedron. Going around a vertex of the links is
going around an edge of the gluing, so sums around edges are sums around vertices of the links.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n} {R : Type*} [CommRing R]

/-- The flag of the edge at a corner. -/
def cornerFlag (e : Side n) : Flag n :=
  (e.1, rotFace e.2.1 e.2.2, rotFace e.2.1 (rotFace e.2.1 e.2.2))

theorem edgeKey_cornerFlag {e : Side n} (he : e.2.1 ≠ e.2.2) :
    edgeKey (cornerFlag e) = sideKey e := by
  have : ∀ v k, v ≠ k → edgeLabel (rotFace v k) (rotFace v (rotFace v k)) = edgeLabel v k := by
    decide
  exact Prod.ext rfl (this _ _ he)

private theorem rotFace_odd_aux : ∀ a b c d : Fin 4, inversions ![a, b, c, d] % 2 = 1 →
    Function.Injective ![a, b, c, d] → ∀ v k, v ≠ k →
      rotFace (![a, b, c, d] v) (![a, b, c, d] k) =
        ![a, b, c, d] (rotFace v (rotFace v k)) := by decide +kernel

/-- An odd correspondence of vertices reverses the order of the sides. -/
theorem rotFace_perm (h : G.WellFormed) (i : Fin n) (f v k : Fin 4) (hv : v ≠ k) :
    rotFace (G.perm i f v) (G.perm i f k) = G.perm i f (rotFace v (rotFace v k)) := by
  have e : G.perm i f = ![G.perm i f 0, G.perm i f 1, G.perm i f 2, G.perm i f 3] := by
    ext x
    fin_cases x <;> rfl
  have h1 := h.2.2.2.2 i f
  have h2 := perm_injective h i f
  rw [e] at h1 h2 ⊢
  exact rotFace_odd_aux _ _ _ _ h1 h2 v k hv

theorem cornerFlag_around (h : G.WellFormed) {e : Side n} (he : e.2.1 ≠ e.2.2) :
    cornerFlag (rot (cross G (rot e))) = G.next (cornerFlag e) := by
  have h1 := rot_ne he
  have h2 := rot_ne h1
  simp only [rot] at h1 h2
  simp only [cornerFlag, rot, cross, Gluing.next]
  rw [rotFace_perm h _ _ _ _ h1, rotFace_rotFace_rotFace, rotFace_perm h _ _ _ _ he,
    rotFace_perm h _ _ _ _ h2, rotFace_rotFace_rotFace]

theorem cornerFlag_injective : Function.Injective fun e : ProperSide n => cornerFlag e.1 := by
  have : ∀ v k v' k', v ≠ k → v' ≠ k' → rotFace v k = rotFace v' k' →
      rotFace v (rotFace v k) = rotFace v' (rotFace v' k') → v = v' ∧ k = k' := by decide
  rintro ⟨⟨i, v, k⟩, h⟩ ⟨⟨i', v', k'⟩, h'⟩ e
  simp only [cornerFlag, Prod.mk.injEq] at e
  obtain ⟨rfl, e1, e2⟩ := e
  obtain ⟨rfl, rfl⟩ := this _ _ _ _ h h' e1 e2
  rfl

/-- The next corner at the same vertex of the links. -/
def aroundSide (h : G.WellFormed) (e : ProperSide n) : ProperSide n :=
  ⟨rot (cross G (rot e.1)), rot_ne (cross_ne h (rot_ne e.2))⟩

theorem cornerFlag_iterate (h : G.WellFormed) (e : ProperSide n) (j : ℕ) :
    cornerFlag ((aroundSide h)^[j] e).1 = G.next^[j] (cornerFlag e.1) :=
  (Function.Semiconj.iterate_right (f := fun e : ProperSide n => cornerFlag e.1)
    (fun e => cornerFlag_around h e.2) j) e

theorem minimalPeriod_aroundSide (h : G.WellFormed) (e : ProperSide n) :
    Function.minimalPeriod (aroundSide h) e = Function.minimalPeriod G.next (cornerFlag e.1) :=
  minimalPeriod_eq_of_injective cornerFlag_injective (fun e => cornerFlag_around h e.2) e

/-- A sum around an edge is a sum around a vertex of the links. -/
theorem edgeSum_cornerFlag {M : Type*} [AddCommGroup M] (h : G.WellFormed)
    (x : Fin n × Fin 3 → M) (e : ProperSide n) : edgeSum G x (cornerFlag e.1) =
      ∑ j ∈ Finset.range (Function.minimalPeriod (aroundSide h) e),
        x (sideKey ((aroundSide h)^[j] e).1) := by
  rw [edgeSum, cycleSum_eq_sum_range, minimalPeriod_aroundSide]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← cornerFlag_iterate h, edgeKey_cornerFlag ((aroundSide h)^[j] e).2]

theorem sideKey_rot {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    sideKey (rot d) = ((sideKey d).1, (sideKey d).2 + 2) := by
  have : ∀ v k, v ≠ k → edgeLabel v (rotFace v k) = edgeLabel v k + 2 := by decide
  exact Prod.ext rfl (this _ _ hd)

theorem sideKey_rot_rot {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    sideKey (rot (rot d)) = ((sideKey d).1, (sideKey d).2 + 1) := by
  have : ∀ v k, v ≠ k → edgeLabel v (rotFace v (rotFace v k)) = edgeLabel v k + 1 := by decide
  exact Prod.ext rfl (this _ _ hd)

/-- The leading value minus the trailing value of one segment, in terms of its corner. -/
theorem sgn_mul_sub (b : Bool) (L : Fin n × Fin 3 → R) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    (sgn b : R) * (L ((sideKey (exitSide (!b) d)).1, (sideKey (exitSide (!b) d)).2 + 1) -
      L ((sideKey (exitSide (!b) d)).1, (sideKey (exitSide (!b) d)).2 + 2)) =
      L (sideKey (exitSide b d)) - L (sideKey d) := by
  have a1 : ∀ c : Fin 3, c + 1 + 1 = c + 2 := by decide
  have a2 : ∀ c : Fin 3, c + 1 + 2 = c := by decide
  have a3 : ∀ c : Fin 3, c + 2 + 1 = c := by decide
  have a4 : ∀ c : Fin 3, c + 2 + 2 = c + 1 := by decide
  cases b
  · simp only [exitSide, Bool.not_false, if_true, Bool.false_eq_true, if_false, sideKey_rot hd,
      sideKey_rot_rot hd, a3, a4, sgn]
    push_cast
    ring
  · simp only [exitSide, Bool.not_true, if_true, Bool.false_eq_true, if_false, sideKey_rot hd,
      sideKey_rot_rot hd, a1, a2, sgn]
    push_cast
    ring

/-- An angle is less than the half turn. -/
theorem IsAngled.lt [LinearOrder R] [IsStrictOrderedRing R] {w : R} {p : Fin n × Fin 3 → R}
    (hp : IsAngled G w p) (x : Fin n × Fin 3) : p x < w := by
  obtain ⟨i, c⟩ := x
  have h := hp.tet i
  rw [Fin.sum_univ_three] at h
  have h0 := hp.pos i 0
  have h1 := hp.pos i 1
  have h2 := hp.pos i 2
  fin_cases c <;> simp <;> linarith

/-- The angles at a vertex of the links add up to two half turns. -/
theorem IsAngled.sum_around [LinearOrder R] {w : R} {p : Fin n × Fin 3 → R}
    (hp : IsAngled G w p) (h : G.WellFormed) (e : ProperSide n) :
    ∑ j ∈ Finset.range (Function.minimalPeriod (aroundSide h) e),
      p (sideKey ((aroundSide h)^[j] e).1) = 2 * w := by
  rw [← edgeSum_cornerFlag h, hp.edge]
  have : ∀ v k, v ≠ k → rotFace v k ≠ rotFace v (rotFace v k) := by decide
  exact this _ _ e.2

/-- The vertex links as a triangulated surface. -/
def linkSides (h : G.WellFormed) : Sides (ProperSide n) where
  rot d := ⟨rot d.1, rot_ne d.2⟩
  cross d := ⟨cross G d.1, cross_ne h d.2⟩
  rot_rot_rot d := Subtype.ext (rot_rot_rot d.1)
  rot_ne d e := by
    have : ∀ v k, v ≠ k → rotFace v k ≠ k := by decide
    exact this _ _ d.2 (congrArg (fun d : ProperSide n => d.1.2.2) e)
  cross_cross d := Subtype.ext (cross_cross h d.1)
  cross_ne d e := by
    have e : cross G d.1 = d.1 := congrArg Subtype.val e
    have e1 : (G.partner d.1.1 d.1.2.2).1 = d.1.1 := congrArg (fun d : Side n => d.1) e
    have e2 := congrArg (fun d : Side n => d.2.2) e
    exact h.1 _ _ (Prod.ext e1 ((h.2.2.1 _ _).symm.trans e2))

end QOU.Core.AngledGluing
