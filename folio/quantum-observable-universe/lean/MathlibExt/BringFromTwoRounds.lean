import MathlibExt.BraidWalkOnTriangulation
import Mathlib.GroupTheory.Coset.Card
import Mathlib.Data.Fintype.Perm

/-!
# Bring's surface is the `{5,4}` tiling with one strip closed

`BraidWalkOnTriangulation` shows that the strip of `σ₁σ₂⁻¹σ₁σ₂⁻¹σ₁σ₂⁻¹` closes after two rounds
on Bring's surface but not in the hyperbolic plane. Here is the converse:

* `closedEquiv`: the rotation group of the `{5,4}` tiling, with the one extra relation that this
  strip closes after two rounds, is exactly `S₅`, the rotation group of Bring's surface.
* `two_rounds_iff_bring`: on a map with five-sided faces, four at a corner, the strip closes
  after two rounds if and only if the map is a quotient of Bring's.

The proof is a coset count. The lemmas `r0, r1, …` are a complete rewriting system for the group
(Knuth–Bendix), found by a small script and checked here line by line by Lean; the 24 words in
`rep` name the 24 pentagons.

-- Ref: [kattan2024] arXiv:2402.08782, for the Farey map as the universal triangular map (a
theorem of D. Singerman, *Universal tessellations*, 1988) and for Bring's surface as a regular map.
-/

namespace BraidWalk

open Equiv BraidModular

/-- The tiling relations together with "two rounds of `(σ₁σ₂⁻¹)³` close". -/
def closedRels : Set (FreeGroup (Fin 2)) :=
  tilingRels ∪ {(.of 1 * (.of 0)⁻¹ * (.of 0)⁻¹ * .of 1 * .of 0 * .of 0) ^ 2}

/-- The group with those relations. -/
abbrev Closed := PresentedGroup closedRels

private def g : Closed := PresentedGroup.of 0
private def gi : Closed := (PresentedGroup.of 0)⁻¹
private def h : Closed := PresentedGroup.of 1

private theorem ax0 : g * gi = 1 := mul_inv_cancel _
private theorem ax1 : gi * g = 1 := inv_mul_cancel _
private theorem ax2 : h * h = 1 :=
  PresentedGroup.one_of_mem (rels := closedRels) (Or.inl (Or.inr (Or.inl rfl)))
private theorem ax3 : g * g * g * g * g = 1 := by
  have : g ^ 5 = 1 := PresentedGroup.one_of_mem (rels := closedRels) (Or.inl (Or.inl rfl))
  simpa only [pow_succ, pow_zero, one_mul] using this
private theorem ax4 : g * h * (g * h) * (g * h) * (g * h) = 1 := by
  have : (g * h) ^ 4 = 1 :=
    PresentedGroup.one_of_mem (rels := closedRels) (Or.inl (Or.inr (Or.inr rfl)))
  simpa only [pow_succ, pow_zero, one_mul] using this
private theorem ax5 : h * gi * gi * h * g * g * (h * gi * gi * h * g * g) = 1 := by
  have : (h * gi * gi * h * g * g) ^ 2 = 1 :=
    PresentedGroup.one_of_mem (rels := closedRels) (Or.inr rfl)
  simpa only [pow_succ, pow_zero, one_mul] using this

/-! ### The rewriting system -/

set_option linter.unusedSimpArgs false

/-- Two rules that overlap in one word give a new equation. -/
private theorem cp {l r l' r' s p : Closed} (a : l = r) (b : l' = r') (w : l * s = p * l') :
    r * s = p * r' := by rw [← a, w, b]

private theorem r0 : g * gi = 1 := by
  simpa only [mul_assoc] using ax0
private theorem r0' (x : Closed) : g * (gi * (x)) = x := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r0
private theorem r1 : gi * g = 1 := by
  simpa only [mul_assoc] using ax1
private theorem r1' (x : Closed) : gi * (g * (x)) = x := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r1
private theorem r2 : h * h = 1 := by
  simpa only [mul_assoc] using ax2
private theorem r2' (x : Closed) : h * (h * (x)) = x := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r2
private theorem r3 : g * (g * (g * (g * g))) = 1 := by
  simpa only [mul_assoc] using ax3
private theorem r3' (x : Closed) : g * (g * (g * (g * (g * (x))))) = x := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r3
private theorem r4 : g * (h * (g * (h * (g * (h * (g * h)))))) = 1 := by
  simpa only [mul_assoc] using ax4
private theorem r4' (x : Closed) : g * (h * (g * (h * (g * (h * (g * (h * (x)))))))) = x := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r4
private theorem r5 : h * (gi * (gi * (h * (g * (g * (h * (gi * (gi * (h * (g * g)))))))))) = 1 := by
  simpa only [mul_assoc] using ax5
private theorem r5' (x : Closed) : h * (gi * (gi * (h * (g * (g * (h * (gi * (gi * (h * (g * (g * (x)))))))))))) = x := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r5
private theorem r6 : g * (g * (g * g)) = gi := by
  have e := cp (s := g * (g * (g * g))) (p := gi) r1 r3
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r6' (x : Closed) : g * (g * (g * (g * (x)))) = gi * (x) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r6
private theorem r7 : g * (g * g) = gi * gi := by
  have e := cp (s := g * (g * g)) (p := gi) r1 r6
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r7' (x : Closed) : g * (g * (g * (x))) = gi * (gi * (x)) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r7
private theorem r8 : gi * (gi * gi) = g * g := by
  have e := cp (s := g * g) (p := gi) r1 r7
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r8' (x : Closed) : gi * (gi * (gi * (x))) = g * (g * (x)) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r8
private theorem r9 : h * (g * (h * (g * (h * (g * h))))) = gi := by
  have e := cp (s := h * (g * (h * (g * (h * (g * h)))))) (p := gi) r1 r4
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r9' (x : Closed) : h * (g * (h * (g * (h * (g * (h * (x))))))) = gi * (x) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r9
private theorem r10 : g * (h * (g * (h * (g * h)))) = h * gi := by
  have e := cp (s := g * (h * (g * (h * (g * h))))) (p := h) r2 r9
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r10' (x : Closed) : g * (h * (g * (h * (g * (h * (x)))))) = h * (gi * (x)) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r10
private theorem r11 : h * (g * (h * (g * h))) = gi * (h * gi) := by
  have e := cp (s := h * (g * (h * (g * h)))) (p := gi) r1 r10
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r11' (x : Closed) : h * (g * (h * (g * (h * (x))))) = gi * (h * (gi * (x))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r11
private theorem r12 : h * (gi * (h * gi)) = g * (h * (g * h)) := by
  have e := cp (s := g * (h * (g * h))) (p := h) r2 r11
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r12' (x : Closed) : h * (gi * (h * (gi * (x)))) = g * (h * (g * (h * (x)))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r12
private theorem r13 : g * (h * (g * (h * g))) = h * (gi * h) := by
  have e := cp (s := g) (p := h * (gi * h)) r12 r1
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r13' (x : Closed) : g * (h * (g * (h * (g * (x))))) = h * (gi * (h * (x))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r13
private theorem r14 : h * (g * (h * g)) = gi * (h * (gi * h)) := by
  have e := cp (s := h * (g * (h * g))) (p := gi) r1 r13
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r14' (x : Closed) : h * (g * (h * (g * (x)))) = gi * (h * (gi * (h * (x)))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r14
private theorem r15 : g * (h * (g * (h * (gi * gi)))) = h * (gi * (h * (g * g))) := by
  have e := cp (s := gi * gi) (p := h * (gi * h)) r12 r8
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r15' (x : Closed) : g * (h * (g * (h * (gi * (gi * (x)))))) = h * (gi * (h * (g * (g * (x))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r15
private theorem r16 : gi * (h * (gi * (h * (g * g)))) = h * (g * (h * (gi * gi))) := by
  have e := cp (s := g * g) (p := h * (g * h)) r14 r7
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r16' (x : Closed) : gi * (h * (gi * (h * (g * (g * (x)))))) = h * (g * (h * (gi * (gi * (x))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r16
private theorem r17 : gi * (gi * (h * (g * (h * (gi * gi))))) = g * (g * (h * (gi * (h * (g * g))))) := by
  have e := cp (s := h * (g * (h * (gi * gi)))) (p := g * g) r7 r15
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r17' (x : Closed) : gi * (gi * (h * (g * (h * (gi * (gi * (x))))))) = g * (g * (h * (gi * (h * (g * (g * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r17
private theorem r19 : gi * (gi * (h * (g * (g * (h * (gi * (gi * (h * (g * g))))))))) = h := by
  have e := cp (s := gi * (gi * (h * (g * (g * (h * (gi * (gi * (h * (g * g)))))))))) (p := h) r2 r5
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r19' (x : Closed) : gi * (gi * (h * (g * (g * (h * (gi * (gi * (h * (g * (g * (x))))))))))) = h * (x) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r19
private theorem r20 : gi * (h * (g * (g * (h * (gi * (gi * (h * (g * g)))))))) = g * h := by
  have e := cp (s := gi * (h * (g * (g * (h * (gi * (gi * (h * (g * g))))))))) (p := g) r0 r19
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r20' (x : Closed) : gi * (h * (g * (g * (h * (gi * (gi * (h * (g * (g * (x)))))))))) = g * (h * (x)) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r20
private theorem r21 : h * (g * (g * (h * (gi * (gi * (h * (g * g))))))) = g * (g * h) := by
  have e := cp (s := h * (g * (g * (h * (gi * (gi * (h * (g * g)))))))) (p := g) r0 r20
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r21' (x : Closed) : h * (g * (g * (h * (gi * (gi * (h * (g * (g * (x))))))))) = g * (g * (h * (x))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r21
private theorem r22 : g * (g * (h * (gi * (gi * (h * (g * g)))))) = h * (g * (g * h)) := by
  have e := cp (s := g * (g * (h * (gi * (gi * (h * (g * g))))))) (p := h) r2 r21
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r22' (x : Closed) : g * (g * (h * (gi * (gi * (h * (g * (g * (x)))))))) = h * (g * (g * (h * (x)))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r22
private theorem r23 : g * (h * (gi * (gi * (h * (g * g))))) = gi * (h * (g * (g * h))) := by
  have e := cp (s := g * (h * (gi * (gi * (h * (g * g)))))) (p := gi) r1 r22
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r23' (x : Closed) : g * (h * (gi * (gi * (h * (g * (g * (x))))))) = gi * (h * (g * (g * (h * (x))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r23
private theorem r24 : h * (gi * (gi * (h * (g * g)))) = gi * (gi * (h * (g * (g * h)))) := by
  have e := cp (s := h * (gi * (gi * (h * (g * g))))) (p := gi) r1 r23
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r24' (x : Closed) : h * (gi * (gi * (h * (g * (g * (x)))))) = gi * (gi * (h * (g * (g * (h * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r24
private theorem r25 : gi * (gi * (h * (g * (g * (h * gi))))) = h * (gi * (gi * (h * g))) := by
  have e := cp (s := gi) (p := h * (gi * (gi * (h * g)))) r24 r0
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r25' (x : Closed) : gi * (gi * (h * (g * (g * (h * (gi * (x))))))) = h * (gi * (gi * (h * (g * (x))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r25
private theorem r26 : gi * (gi * (h * (g * (g * (h * g))))) = h * (gi * (gi * (h * (gi * gi)))) := by
  have e := cp (s := g) (p := h * (gi * (gi * h))) r24 r7
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r26' (x : Closed) : gi * (gi * (h * (g * (g * (h * (g * (x))))))) = h * (gi * (gi * (h * (gi * (gi * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r26
private theorem r27 : gi * (h * (g * (g * (h * gi)))) = g * (h * (gi * (gi * (h * g)))) := by
  have e := cp (s := gi * (h * (g * (g * (h * gi))))) (p := g) r0 r25
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r27' (x : Closed) : gi * (h * (g * (g * (h * (gi * (x)))))) = g * (h * (gi * (gi * (h * (g * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r27
private theorem r29 : g * (g * (h * (gi * (gi * (h * g))))) = h * (g * (g * (h * gi))) := by
  have e := cp (s := h * (g * (g * (h * gi)))) (p := g) r0 r27
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r29' (x : Closed) : g * (g * (h * (gi * (gi * (h * (g * (x))))))) = h * (g * (g * (h * (gi * (x))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r29
private theorem r30 : g * (h * (gi * (gi * (h * (gi * gi))))) = gi * (h * (g * (g * (h * g)))) := by
  have e := cp (s := gi * (h * (g * (g * (h * g))))) (p := g) r0 r26
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r30' (x : Closed) : g * (h * (gi * (gi * (h * (gi * (gi * (x))))))) = gi * (h * (g * (g * (h * (g * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r30
private theorem r31 : gi * (gi * (h * (gi * (gi * (h * g))))) = g * (h * (g * (g * (h * gi)))) := by
  have e := cp (s := h * (gi * (gi * (h * g)))) (p := g) r7 r29
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r31' (x : Closed) : gi * (gi * (h * (gi * (gi * (h * (g * (x))))))) = g * (h * (g * (g * (h * (gi * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r31
private theorem r32 : g * (g * (h * (g * (g * (h * gi))))) = gi * (h * (gi * (gi * (h * g)))) := by
  have e := cp (s := gi * (h * (gi * (gi * (h * g))))) (p := g) r0 r31
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r32' (x : Closed) : g * (g * (h * (g * (g * (h * (gi * (x))))))) = gi * (h * (gi * (gi * (h * (g * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r32
private theorem r33 : gi * (h * (gi * (gi * (h * (gi * gi))))) = g * (g * (h * (g * (g * (h * g))))) := by
  have e := cp (s := h * (g * (g * (h * g)))) (p := gi) r8 r26
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r33' (x : Closed) : gi * (h * (gi * (gi * (h * (gi * (gi * (x))))))) = g * (g * (h * (g * (g * (h * (g * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r33
private theorem r35 : h * (g * (g * (h * (g * (g * (h * g)))))) = g * (h * (g * (g * (h * (g * (h * gi)))))) := by
  have e := cp (s := gi * (h * (gi * gi))) (p := h) r12 r33
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r12, r12'] at e
  exact e.symm
private theorem r35' (x : Closed) : h * (g * (g * (h * (g * (g * (h * (g * (x)))))))) = g * (h * (g * (g * (h * (g * (h * (gi * (x)))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r35
private theorem r36 : gi * (h * (g * (h * (gi * (gi * (h * g)))))) = h * (g * (h * (gi * (gi * (h * gi))))) := by
  have e := cp (s := h * gi) (p := gi * h) r16 r27
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r36' (x : Closed) : gi * (h * (g * (h * (gi * (gi * (h * (g * (x)))))))) = h * (g * (h * (gi * (gi * (h * (gi * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r36
private theorem r37 : gi * (h * (g * (g * (h * (g * g))))) = g * (h * (gi * (gi * (h * gi)))) := by
  have e := cp (s := gi * gi) (p := gi * (h * (g * (g * h)))) r27 r8
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r0, r0'] at e
  exact e.symm
private theorem r37' (x : Closed) : gi * (h * (g * (g * (h * (g * (g * (x))))))) = g * (h * (gi * (gi * (h * (gi * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r37
private theorem r38 : g * (g * (h * (gi * (gi * (h * gi))))) = h * (g * (g * (h * (g * g)))) := by
  have e := cp (s := h * (g * (g * (h * (g * g))))) (p := g) r0 r37
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r38' (x : Closed) : g * (g * (h * (gi * (gi * (h * (gi * (x))))))) = h * (g * (g * (h * (g * (g * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r38
private theorem r39 : gi * (gi * (h * (gi * (gi * (h * gi))))) = g * (h * (g * (g * (h * (g * g))))) := by
  have e := cp (s := h * (gi * (gi * (h * gi)))) (p := g) r7 r38
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r39' (x : Closed) : gi * (gi * (h * (gi * (gi * (h * (gi * (x))))))) = g * (h * (g * (g * (h * (g * (g * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r39
private theorem r40 : g * (g * (h * (g * (g * (h * (g * g)))))) = gi * (h * (gi * (gi * (h * gi)))) := by
  have e := cp (s := gi * (h * (gi * (gi * (h * gi))))) (p := g) r0 r39
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e.symm
private theorem r40' (x : Closed) : g * (g * (h * (g * (g * (h * (g * (g * (x)))))))) = gi * (h * (gi * (gi * (h * (gi * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r40
private theorem r41 : g * (h * (gi * (gi * (h * (g * (h * gi)))))) = gi * (h * (gi * (gi * (h * (g * h))))) := by
  have e := cp (s := h * gi) (p := gi * (h * (g * g))) r27 r12
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r7, r7'] at e
  exact e
private theorem r41' (x : Closed) : g * (h * (gi * (gi * (h * (g * (h * (gi * (x)))))))) = gi * (h * (gi * (gi * (h * (g * (h * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r41
private theorem r42 : h * (g * (g * (h * (gi * gi)))) = g * (g * (h * (gi * (gi * h)))) := by
  have e := cp (s := gi) (p := g * (g * (h * (gi * (gi * h))))) r29 r0
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r42' (x : Closed) : h * (g * (g * (h * (gi * (gi * (x)))))) = g * (g * (h * (gi * (gi * (h * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r42
private theorem r43 : gi * (h * (gi * (h * (g * (h * (gi * gi)))))) = h * (gi * (gi * (h * (gi * (gi * h))))) := by
  have e := cp (s := g * (h * (gi * gi))) (p := h * g) r14 r42
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r7, r7'] at e
  exact e
private theorem r43' (x : Closed) : gi * (h * (gi * (h * (g * (h * (gi * (gi * (x)))))))) = h * (gi * (gi * (h * (gi * (gi * (h * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r43
private theorem r44 : h * (gi * (h * (g * (h * (gi * gi))))) = gi * (h * (g * (g * (h * (g * h))))) := by
  have e := cp (s := h * (gi * (h * (g * (h * (gi * gi)))))) (p := g) r0 r43
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r30, r30'] at e
  exact e
private theorem r44' (x : Closed) : h * (gi * (h * (g * (h * (gi * (gi * (x))))))) = gi * (h * (g * (g * (h * (g * (h * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r44
private theorem r47 : h * (gi * (h * (g * (h * gi)))) = gi * (h * (g * (h * (gi * h)))) := by
  have e := cp (s := g) (p := h * (gi * (h * (g * (h * gi))))) r44 r1
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r13, r13'] at e
  exact e.symm
private theorem r47' (x : Closed) : h * (gi * (h * (g * (h * (gi * (x)))))) = gi * (h * (g * (h * (gi * (h * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r47
private theorem r48 : gi * (h * (g * (h * (gi * (h * g))))) = h * (gi * (h * (g * h))) := by
  have e := cp (s := g) (p := h * (gi * (h * (g * h)))) r47 r1
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r48' (x : Closed) : gi * (h * (g * (h * (gi * (h * (g * (x))))))) = h * (gi * (h * (g * (h * (x))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r48
private theorem r49 : h * (g * (h * (gi * (h * g)))) = g * (h * (gi * (h * (g * h)))) := by
  have e := cp (s := h * (g * (h * (gi * (h * g))))) (p := g) r0 r48
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r49' (x : Closed) : h * (g * (h * (gi * (h * (g * (x)))))) = g * (h * (gi * (h * (g * (h * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r49
private theorem r52 : gi * (h * (g * (g * (h * (g * (h * gi)))))) = h * (gi * (gi * (h * (gi * (h * g))))) := by
  have e := cp (s := gi * gi) (p := h * (gi * (h * (g * h)))) r47 r8
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r12, r12', r14, r14'] at e
  exact e
private theorem r52' (x : Closed) : gi * (h * (g * (g * (h * (g * (h * (gi * (x)))))))) = h * (gi * (gi * (h * (gi * (h * (g * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r52
private theorem r53 : g * (h * (gi * (gi * (h * (gi * (h * g)))))) = h * (g * (g * (h * (g * (h * gi))))) := by
  have e := cp (s := g * g) (p := h * (g * (h * (gi * h)))) r49 r7
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r12, r12', r14, r14'] at e
  exact e
private theorem r53' (x : Closed) : g * (h * (gi * (gi * (h * (gi * (h * (g * (x)))))))) = h * (g * (g * (h * (g * (h * (gi * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r53
private theorem r55 : h * (gi * (gi * (h * (g * (h * gi))))) = g * (h * (g * (g * (h * (gi * h))))) := by
  have e := cp (s := h * (gi * (gi * (h * (g * (h * gi)))))) (p := gi) r1 r41
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r31, r31'] at e
  exact e
private theorem r55' (x : Closed) : h * (gi * (gi * (h * (g * (h * (gi * (x))))))) = g * (h * (g * (g * (h * (gi * (h * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r55
private theorem r56 : g * (h * (g * (g * (h * (gi * (h * g)))))) = h * (gi * (gi * (h * (g * h)))) := by
  have e := cp (s := g) (p := h * (gi * (gi * (h * (g * h))))) r55 r1
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r56' (x : Closed) : g * (h * (g * (g * (h * (gi * (h * (g * (x)))))))) = h * (gi * (gi * (h * (g * (h * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r56
private theorem r58 : h * (g * (g * (h * (gi * (h * g))))) = gi * (h * (gi * (gi * (h * (g * h))))) := by
  have e := cp (s := h * (g * (g * (h * (gi * (h * g)))))) (p := gi) r1 r56
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r58' (x : Closed) : h * (g * (g * (h * (gi * (h * (g * (x))))))) = gi * (h * (gi * (gi * (h * (g * (h * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r58
private theorem r59 : h * (g * (h * (gi * (gi * (h * gi))))) = g * (h * (gi * (h * (g * (g * h))))) := by
  have e := cp (s := h * (g * g)) (p := g * (h * g)) r15 r24
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r0, r0', r37, r37'] at e
  exact e
private theorem r59' (x : Closed) : h * (g * (h * (gi * (gi * (h * (gi * (x))))))) = g * (h * (gi * (h * (g * (g * (h * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r59
private theorem r60 : g * (g * (h * (gi * (h * (g * (g * h)))))) = h * (g * (h * (gi * (gi * (h * g))))) := by
  have e := cp (s := h * gi) (p := g) r15 r59
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one, r27, r27'] at e
  exact e.symm
private theorem r60' (x : Closed) : g * (g * (h * (gi * (h * (g * (g * (h * (x)))))))) = h * (g * (h * (gi * (gi * (h * (g * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r60
private theorem r61 : g * (h * (gi * (h * (g * (g * (h * g)))))) = h * (g * (h * (gi * (gi * h)))) := by
  have e := cp (s := g) (p := h * (g * (h * (gi * (gi * h))))) r59 r1
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r61' (x : Closed) : g * (h * (gi * (h * (g * (g * (h * (g * (x)))))))) = h * (g * (h * (gi * (gi * (h * (x)))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r61
private theorem r62 : h * (gi * (h * (g * (g * (h * g))))) = gi * (h * (g * (h * (gi * (gi * h))))) := by
  have e := cp (s := h * (gi * (h * (g * (g * (h * g)))))) (p := gi) r1 r61
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r62' (x : Closed) : h * (gi * (h * (g * (g * (h * (g * (x))))))) = gi * (h * (g * (h * (gi * (gi * (h * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r62
private theorem r63 : h * (g * (h * (gi * (gi * (h * (g * h)))))) = g * (g * (h * (gi * (h * (g * g))))) := by
  have e := cp (s := h) (p := g * (g * (h * (gi * (h * (g * g)))))) r60 r2
    (by simp only [mul_assoc, one_mul, mul_one])
  simp only [mul_assoc, one_mul, mul_one] at e
  exact e
private theorem r63' (x : Closed) : h * (g * (h * (gi * (gi * (h * (g * (h * (x)))))))) = g * (g * (h * (gi * (h * (g * (g * (x))))))) := by
  simpa only [mul_assoc, one_mul] using congrArg (· * x) r63

/-- Reduce a word to its shortest form. -/
local macro "norm" : tactic => `(tactic| simp only [pow_succ, pow_zero, mul_assoc, one_mul,
    mul_one,     r0, r0', r1, r1', r2, r2', r7, r7', r8, r8', r12, r12', r14, r14', r15, r15',
    r16, r16', r17, r17', r24, r24', r26, r26', r27, r27', r29, r29', r30, r30', r31, r31', r32,
    r32', r33, r33', r35, r35', r36, r36', r37, r37', r38, r38', r39, r39', r40, r40', r42, r42',
    r47, r47', r49, r49', r52, r52', r53, r53', r55, r55', r58, r58', r59, r59', r60, r60', r62,
    r62', r63, r63'])

/-- One word for each of the 24 pentagons (`0 = φ`, `1 = φ⁻¹`, `2 = α`). -/
private def rep : Fin 24 → Closed := ![
  1,
  h,
  g * h,
  gi * h,
  g * (g * h),
  gi * (gi * h),
  h * (g * h),
  h * (gi * h),
  g * (h * (gi * h)),
  gi * (h * (g * h)),
  h * (g * (g * h)),
  h * (gi * (gi * h)),
  g * (g * (h * (gi * h))),
  g * (h * (g * (g * h))),
  g * (h * (gi * (gi * h))),
  gi * (h * (gi * (gi * h))),
  h * (g * (h * (gi * h))),
  h * (gi * (h * (g * h))),
  g * (h * (g * (h * (gi * h)))),
  gi * (h * (gi * (h * (g * h)))),
  h * (g * (g * (h * (gi * h)))),
  h * (g * (h * (gi * (gi * h)))),
  g * (g * (h * (g * (h * (gi * h))))),
  h * (g * (g * (h * (g * (h * (gi * h))))))]
private theorem rep_g (i : Fin 24) : ∃ (j : Fin 24) (k : ℕ), g * rep i = rep j * g ^ k := by
  fin_cases i
  · exact ⟨0, 1, by
      change g * (1) = (1) * g ^ 1
      norm⟩
  · exact ⟨2, 0, by
      change g * (h) = (g * h) * g ^ 0
      norm⟩
  · exact ⟨4, 0, by
      change g * (g * h) = (g * (g * h)) * g ^ 0
      norm⟩
  · exact ⟨1, 0, by
      change g * (gi * h) = (h) * g ^ 0
      norm⟩
  · exact ⟨5, 0, by
      change g * (g * (g * h)) = (gi * (gi * h)) * g ^ 0
      norm⟩
  · exact ⟨3, 0, by
      change g * (gi * (gi * h)) = (gi * h) * g ^ 0
      norm⟩
  · exact ⟨7, 4, by
      change g * (h * (g * h)) = (h * (gi * h)) * g ^ 4
      norm⟩
  · exact ⟨8, 0, by
      change g * (h * (gi * h)) = (g * (h * (gi * h))) * g ^ 0
      norm⟩
  · exact ⟨12, 0, by
      change g * (g * (h * (gi * h))) = (g * (g * (h * (gi * h)))) * g ^ 0
      norm⟩
  · exact ⟨6, 0, by
      change g * (gi * (h * (g * h))) = (h * (g * h)) * g ^ 0
      norm⟩
  · exact ⟨13, 0, by
      change g * (h * (g * (g * h))) = (g * (h * (g * (g * h)))) * g ^ 0
      norm⟩
  · exact ⟨14, 0, by
      change g * (h * (gi * (gi * h))) = (g * (h * (gi * (gi * h)))) * g ^ 0
      norm⟩
  · exact ⟨9, 1, by
      change g * (g * (g * (h * (gi * h)))) = (gi * (h * (g * h))) * g ^ 1
      norm⟩
  · exact ⟨15, 2, by
      change g * (g * (h * (g * (g * h)))) = (gi * (h * (gi * (gi * h)))) * g ^ 2
      norm⟩
  · exact ⟨10, 3, by
      change g * (g * (h * (gi * (gi * h)))) = (h * (g * (g * h))) * g ^ 3
      norm⟩
  · exact ⟨11, 0, by
      change g * (gi * (h * (gi * (gi * h)))) = (h * (gi * (gi * h))) * g ^ 0
      norm⟩
  · exact ⟨18, 0, by
      change g * (h * (g * (h * (gi * h)))) = (g * (h * (g * (h * (gi * h))))) * g ^ 0
      norm⟩
  · exact ⟨16, 1, by
      change g * (h * (gi * (h * (g * h)))) = (h * (g * (h * (gi * h)))) * g ^ 1
      norm⟩
  · exact ⟨22, 0, by
      change g * (g * (h * (g * (h * (gi * h))))) = (g * (g * (h * (g * (h * (gi * h)))))) * g ^ 0
      norm⟩
  · exact ⟨17, 0, by
      change g * (gi * (h * (gi * (h * (g * h))))) = (h * (gi * (h * (g * h)))) * g ^ 0
      norm⟩
  · exact ⟨20, 3, by
      change g * (h * (g * (g * (h * (gi * h))))) = (h * (g * (g * (h * (gi * h))))) * g ^ 3
      norm⟩
  · exact ⟨21, 2, by
      change g * (h * (g * (h * (gi * (gi * h))))) = (h * (g * (h * (gi * (gi * h))))) * g ^ 2
      norm⟩
  · exact ⟨19, 4, by
      change g * (g * (g * (h * (g * (h * (gi * h)))))) = (gi * (h * (gi * (h * (g * h))))) * g ^ 4
      norm⟩
  · exact ⟨23, 4, by
      change g * (h * (g * (g * (h * (g * (h * (gi * h))))))) = (h * (g * (g * (h * (g * (h * (gi * h))))))) * g ^ 4
      norm⟩
private theorem rep_h (i : Fin 24) : ∃ (j : Fin 24) (k : ℕ), h * rep i = rep j * g ^ k := by
  fin_cases i
  · exact ⟨1, 0, by
      change h * (1) = (h) * g ^ 0
      norm⟩
  · exact ⟨0, 0, by
      change h * (h) = (1) * g ^ 0
      norm⟩
  · exact ⟨6, 0, by
      change h * (g * h) = (h * (g * h)) * g ^ 0
      norm⟩
  · exact ⟨7, 0, by
      change h * (gi * h) = (h * (gi * h)) * g ^ 0
      norm⟩
  · exact ⟨10, 0, by
      change h * (g * (g * h)) = (h * (g * (g * h))) * g ^ 0
      norm⟩
  · exact ⟨11, 0, by
      change h * (gi * (gi * h)) = (h * (gi * (gi * h))) * g ^ 0
      norm⟩
  · exact ⟨2, 0, by
      change h * (h * (g * h)) = (g * h) * g ^ 0
      norm⟩
  · exact ⟨3, 0, by
      change h * (h * (gi * h)) = (gi * h) * g ^ 0
      norm⟩
  · exact ⟨16, 0, by
      change h * (g * (h * (gi * h))) = (h * (g * (h * (gi * h)))) * g ^ 0
      norm⟩
  · exact ⟨17, 0, by
      change h * (gi * (h * (g * h))) = (h * (gi * (h * (g * h)))) * g ^ 0
      norm⟩
  · exact ⟨4, 0, by
      change h * (h * (g * (g * h))) = (g * (g * h)) * g ^ 0
      norm⟩
  · exact ⟨5, 0, by
      change h * (h * (gi * (gi * h))) = (gi * (gi * h)) * g ^ 0
      norm⟩
  · exact ⟨20, 0, by
      change h * (g * (g * (h * (gi * h)))) = (h * (g * (g * (h * (gi * h))))) * g ^ 0
      norm⟩
  · exact ⟨19, 0, by
      change h * (g * (h * (g * (g * h)))) = (gi * (h * (gi * (h * (g * h))))) * g ^ 0
      norm⟩
  · exact ⟨21, 0, by
      change h * (g * (h * (gi * (gi * h)))) = (h * (g * (h * (gi * (gi * h))))) * g ^ 0
      norm⟩
  · exact ⟨18, 0, by
      change h * (gi * (h * (gi * (gi * h)))) = (g * (h * (g * (h * (gi * h))))) * g ^ 0
      norm⟩
  · exact ⟨8, 0, by
      change h * (h * (g * (h * (gi * h)))) = (g * (h * (gi * h))) * g ^ 0
      norm⟩
  · exact ⟨9, 0, by
      change h * (h * (gi * (h * (g * h)))) = (gi * (h * (g * h))) * g ^ 0
      norm⟩
  · exact ⟨15, 0, by
      change h * (g * (h * (g * (h * (gi * h))))) = (gi * (h * (gi * (gi * h)))) * g ^ 0
      norm⟩
  · exact ⟨13, 0, by
      change h * (gi * (h * (gi * (h * (g * h))))) = (g * (h * (g * (g * h)))) * g ^ 0
      norm⟩
  · exact ⟨12, 0, by
      change h * (h * (g * (g * (h * (gi * h))))) = (g * (g * (h * (gi * h)))) * g ^ 0
      norm⟩
  · exact ⟨14, 0, by
      change h * (h * (g * (h * (gi * (gi * h))))) = (g * (h * (gi * (gi * h)))) * g ^ 0
      norm⟩
  · exact ⟨23, 0, by
      change h * (g * (g * (h * (g * (h * (gi * h)))))) = (h * (g * (g * (h * (g * (h * (gi * h))))))) * g ^ 0
      norm⟩
  · exact ⟨22, 0, by
      change h * (h * (g * (g * (h * (g * (h * (gi * h))))))) = (g * (g * (h * (g * (h * (gi * h)))))) * g ^ 0
      norm⟩

/-! ### The count -/

private theorem cover (x : Closed) : ∃ (i : Fin 24) (k : ℕ), x = rep i * g ^ k := by
  have hg : ∀ y : Closed, (∃ (i : Fin 24) (k : ℕ), y = rep i * g ^ k) →
      ∃ (i : Fin 24) (k : ℕ), g * y = rep i * g ^ k := by
    rintro _ ⟨i, k, rfl⟩
    obtain ⟨j, l, e⟩ := rep_g i
    exact ⟨j, l + k, by rw [← mul_assoc, e, mul_assoc, pow_add]⟩
  have hh : ∀ y : Closed, (∃ (i : Fin 24) (k : ℕ), y = rep i * g ^ k) →
      ∃ (i : Fin 24) (k : ℕ), h * y = rep i * g ^ k := by
    rintro _ ⟨i, k, rfl⟩
    obtain ⟨j, l, e⟩ := rep_h i
    exact ⟨j, l + k, by rw [← mul_assoc, e, mul_assoc, pow_add]⟩
  have hx : x ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := closedRels))) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hx using Subgroup.closure_induction_left with
  | one => exact ⟨0, 0, rfl⟩
  | mul_left y hy z _ ih =>
    obtain ⟨i, rfl⟩ := hy
    fin_cases i
    · exact hg z ih
    · exact hh z ih
  | inv_mul_cancel y hy z _ ih =>
    obtain ⟨i, rfl⟩ := hy
    fin_cases i
    · have e : (PresentedGroup.of 0 : Closed)⁻¹ * z = g * (g * (g * (g * z))) := by
        rw [inv_mul_eq_iff_eq_mul]
        change z = g * (g * (g * (g * (g * z))))
        have := congrArg (· * z) ax3
        simpa only [mul_assoc, one_mul, eq_comm] using this
      change ∃ (i : Fin 24) (k : ℕ), (PresentedGroup.of 0 : Closed)⁻¹ * z = rep i * g ^ k
      rw [e]
      exact hg _ (hg _ (hg _ (hg _ ih)))
    · have e : (PresentedGroup.of 1 : Closed)⁻¹ * z = h * z := by
        rw [inv_mul_eq_iff_eq_mul]
        change z = h * (h * z)
        rw [← mul_assoc, ax2, one_mul]
      change ∃ (i : Fin 24) (k : ℕ), (PresentedGroup.of 1 : Closed)⁻¹ * z = rep i * g ^ k
      rw [e]
      exact hh _ ih

private theorem g_pow_mod (k : ℕ) : g ^ k = g ^ (k % 5) := by
  have h5 : g ^ 5 = 1 := by simpa only [pow_succ, pow_zero, one_mul] using ax3
  conv_lhs => rw [← Nat.div_add_mod k 5, pow_add, pow_mul, h5, one_pow, one_mul]

private def enum (p : Fin 24 × Fin 5) : Closed := rep p.1 * g ^ (p.2 : ℕ)

private theorem enum_surjective : Function.Surjective enum := fun x => by
  obtain ⟨i, k, rfl⟩ := cover x
  exact ⟨(i, ⟨k % 5, Nat.mod_lt _ (by decide)⟩), by rw [enum, ← g_pow_mod]⟩

theorem closedRels_bring : ∀ r ∈ closedRels, FreeGroup.lift ![bRot, bHalf] r = 1 := by
  rintro r (hr | rfl)
  · exact lift_tilingRels bRot_pow bHalf_sq bCorner_pow r hr
  · simp only [map_pow, map_mul, map_inv, FreeGroup.lift_apply_of, Matrix.cons_val_zero,
      Matrix.cons_val_one]
    decide +kernel

/-- The map to the rotation group of Bring's surface. -/
def toBring : Closed →* Perm (Fin 5) := PresentedGroup.toGroup closedRels_bring

theorem toBring_surjective : Function.Surjective toBring := by
  rw [← MonoidHom.range_eq_top, eq_top_iff]
  have hc : Subgroup.closure {finRotate 5, swap (0 : Fin 5) (finRotate 5 0)} = ⊤ :=
    Perm.closure_cycle_adjacent_swap (isCycle_finRotate) (support_finRotate) 0
  rw [← hc, Subgroup.closure_le]
  rintro x (rfl | rfl)
  · exact ⟨PresentedGroup.of 0, PresentedGroup.toGroup.of _⟩
  · exact ⟨PresentedGroup.of 1, PresentedGroup.toGroup.of _⟩

theorem toBring_injective : Function.Injective toBring := by
  have hf : Finite Closed := Finite.of_surjective _ enum_surjective
  have h1 : Nat.card Closed ≤ 120 := by
    simpa using Nat.card_le_card_of_surjective _ enum_surjective
  have h2 : Nat.card (Perm (Fin 5)) = 120 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_perm, Fintype.card_fin]; rfl
  have h3 : Nat.card (Perm (Fin 5)) ≤ Nat.card Closed :=
    Nat.card_le_card_of_surjective _ toBring_surjective
  exact ((Nat.bijective_iff_surjective_and_card _).2
    ⟨toBring_surjective, le_antisymm (h1.trans h2.ge) h3⟩).1

/-- **The `{5,4}` tiling with one strip closed is Bring's surface.** Its rotation group is
`S₅`. -/
noncomputable def closedEquiv : Closed ≃* Perm (Fin 5) :=
  MulEquiv.ofBijective toBring ⟨toBring_injective, toBring_surjective⟩

/-- **Two rounds of `(σ₁σ₂⁻¹)³` close on a map with five-sided faces, four at a corner, exactly
when that map is a quotient of Bring's.** Here `H` is the rotation group, `φ` a fifth of a turn
and `α` a half-turn about a side. -/
theorem two_rounds_iff_bring {H : Type*} [Group H] {φ α : H} (h5 : φ ^ 5 = 1)
    (h2 : α * α = 1) (h4 : (φ * α) ^ 4 = 1) :
    (∀ m, walk (regE φ α h2) coneF (List.replicate 2 protonWord).flatten (m, 0) = (m, 0)) ↔
      ∃ ψ : Perm (Fin 5) →* H, ψ bRot = φ ∧ ψ bHalf = α := by
  constructor
  · intro hw
    have hp := (proton_regular h2 2 (1 : H)).1 (hw 1)
    have hr : ∀ r ∈ closedRels, FreeGroup.lift ![φ, α] r = 1 := by
      rintro r (hr | rfl)
      · exact lift_tilingRels h5 h2 h4 r hr
      · simpa only [map_pow, map_mul, map_inv, FreeGroup.lift_apply_of, Matrix.cons_val_zero,
          Matrix.cons_val_one] using hp
    refine ⟨(PresentedGroup.toGroup hr).comp closedEquiv.symm.toMonoidHom, ?_, ?_⟩
    · have : closedEquiv.symm bRot = PresentedGroup.of 0 := by
        rw [MulEquiv.symm_apply_eq]
        exact (PresentedGroup.toGroup.of closedRels_bring (x := 0)).symm
      change PresentedGroup.toGroup hr (closedEquiv.symm bRot) = φ
      rw [this]; exact PresentedGroup.toGroup.of hr
    · have : closedEquiv.symm bHalf = PresentedGroup.of 1 := by
        rw [MulEquiv.symm_apply_eq]
        exact (PresentedGroup.toGroup.of closedRels_bring (x := 1)).symm
      change PresentedGroup.toGroup hr (closedEquiv.symm bHalf) = α
      rw [this]; exact PresentedGroup.toGroup.of hr
  · rintro ⟨ψ, rfl, rfl⟩ m
    rw [proton_regular]
    simp only [← map_inv, ← map_mul, ← map_pow]
    rw [show (bHalf * bRot⁻¹ * bRot⁻¹ * bHalf * bRot * bRot) ^ 2 = 1 by decide +kernel, map_one]

end BraidWalk
