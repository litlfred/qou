import QOU.Core.GluingFaceSum
import Mathlib.Data.ZMod.Basic

/-!
# Gluings with ordered vertices

An order of the vertices of each tetrahedron that agrees across the faces determines the constant of the signed sum over the faces
(`QOU.Core.GluingFlags.exists_sum_faces`) modulo three.

**Why.** The constant `C` is the same for all terms `Φ` of the faces. So one term is sufficient to find it. The order gives the term
`triangle (r a) (r b) (r c)`, with values modulo three: it changes its sign if the first two vertices change places, and it goes from `x` to `1 - x`
if the last two change places. There is no such term over the integers, because the two rules give `3 = 0`.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §4 (ordered simplicial complexes).
-/

set_option autoImplicit false

namespace QOU.Core.GluingFlags

open QOU.Core.IdealGluingCombinatorics Equiv Finset

variable {n : ℕ} {G : Gluing n}

/-- **An order of the vertices** of each tetrahedron that agrees across the faces. -/
structure VertexOrder (G : Gluing n) where
  /-- The rank of a vertex. -/
  r : Fin n → Fin 4 → ℤ
  inj : ∀ i, Function.Injective (r i)
  mono : ∀ i k a b, a ≠ k → b ≠ k → r i a < r i b → r (G.partner i k).1 (G.perm i k a) < r (G.partner i k).1 (G.perm i k b)

/-- The number of a triangle with vertices of the ranks `a`, `b`, `c`. -/
def triangle (a b c : ℤ) : ZMod 3 := if a < b then (if b < c then 0 else 1) else if a < c then 0 else 2

theorem triangle_swap_first {a b c : ℤ} (h : a ≠ b) : triangle b a c = -triangle a b c := by
  unfold triangle
  split_ifs <;> first | (exfalso; omega) | decide

theorem triangle_swap_second {a b c : ℤ} (h : b ≠ c) : triangle a c b = -triangle a b c + 1 := by
  unfold triangle
  split_ifs <;> first | (exfalso; omega) | decide

/-- The number of a tetrahedron with ranks `r` of its vertices. -/
def orderNumber (r : Fin 4 → ℤ) : ZMod 3 :=
  triangle (r 0) (r 1) (r 2) - triangle (r 0) (r 1) (r 3) + triangle (r 0) (r 2) (r 3) - triangle (r 1) (r 2) (r 3)

/-- **The signed sum over the faces of a gluing with ordered vertices.** The integer `C` is known modulo three. -/
theorem VertexOrder.exists_sum_faces (W : VertexOrder G) (h : G.WellFormed) : ∃ C : ℤ, (C : ZMod 3) = ∑ i, orderNumber (W.r i) ∧
    ∀ {M : Type} [AddCommGroup M] {κ : M} {Φ : Fin n → Fin 4 → Fin 4 → Fin 4 → Fin 4 → M} {X : Fin n × Fin 4 → M},
    (∀ i, ∀ σ : Perm (Fin 4), Φ i (σ 1) (σ 0) (σ 2) (σ 3) = -Φ i (σ 0) (σ 1) (σ 2) (σ 3)) →
    (∀ i, ∀ σ : Perm (Fin 4), Φ i (σ 0) (σ 2) (σ 1) (σ 3) = -Φ i (σ 0) (σ 1) (σ 2) (σ 3) + κ) →
    (∀ f, X f + X f = 0) →
    (∀ i, ∀ σ : Perm (Fin 4), Φ (G.partner i (σ 3)).1 (G.perm i (σ 3) (σ 0)) (G.perm i (σ 3) (σ 1)) (G.perm i (σ 3) (σ 2)) (G.perm i (σ 3) (σ 3)) =
      Φ i (σ 0) (σ 1) (σ 2) (σ 3) + X (i, σ 3)) →
    ∑ i, (Φ i 0 1 2 3 - Φ i 0 1 3 2 + Φ i 0 2 3 1 - Φ i 1 2 3 0) = ∑ f ∈ faceRep G, X f + C • κ := by
  obtain ⟨C, hC⟩ := QOU.Core.GluingFlags.exists_sum_faces h
  refine ⟨C, ?_, hC⟩
  have ne : ∀ (i : Fin n) (σ : Perm (Fin 4)) {a b : Fin 4}, a ≠ b → W.r i (σ a) ≠ W.r i (σ b) := fun i σ a b hab e => hab (σ.injective (W.inj i e))
  have key := hC (M := ZMod 3) (κ := 1) (X := fun _ => 0) (Φ := fun i a b c _ => triangle (W.r i a) (W.r i b) (W.r i c))
    (fun i σ => triangle_swap_first (ne i σ (by decide))) (fun i σ => triangle_swap_second (ne i σ (by decide))) (fun _ => add_zero 0) fun i σ => by
      have m : ∀ {a b : Fin 4}, a ≠ 3 → b ≠ 3 → (W.r (G.partner i (σ 3)).1 (G.perm i (σ 3) (σ a)) < W.r (G.partner i (σ 3)).1 (G.perm i (σ 3) (σ b)) ↔
          W.r i (σ a) < W.r i (σ b)) := fun {a b} ha hb => by
        have ha' : σ a ≠ σ 3 := fun e => ha (σ.injective e)
        have hb' : σ b ≠ σ 3 := fun e => hb (σ.injective e)
        refine ⟨fun h1 => ?_, W.mono i _ _ _ ha' hb'⟩
        rcases lt_trichotomy (W.r i (σ a)) (W.r i (σ b)) with h2 | h2 | h2
        · exact h2
        · rw [W.inj i h2] at h1; exact (lt_irrefl _ h1).elim
        · exact (lt_asymm h1 (W.mono i _ _ _ hb' ha' h2)).elim
      simp only [triangle, m (show (0 : Fin 4) ≠ 3 by decide) (show (1 : Fin 4) ≠ 3 by decide), m (show (1 : Fin 4) ≠ 3 by decide) (show (2 : Fin 4) ≠ 3 by decide),
        m (show (0 : Fin 4) ≠ 3 by decide) (show (2 : Fin 4) ≠ 3 by decide), add_zero]
  rw [Finset.sum_const_zero, zero_add, zsmul_one] at key
  exact key.symm

end QOU.Core.GluingFlags
