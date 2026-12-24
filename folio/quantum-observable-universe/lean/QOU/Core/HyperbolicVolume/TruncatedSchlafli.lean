import QOU.Core.HyperbolicVolume.TruncatedChain
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Ring

/-!
# Schläfli's formula for a truncated tetrahedron: the algebra

Take the boundary of a truncated tetrahedron, with a symmetric function `L` (the logarithm of a
distance) and a symmetric function `Θ` (a rate of turning) of two of its points. A triangle
`a b c` contributes `faceTerm`. Assume that

* on the face `l`, `Θ a b = φ l a + φ l b`;
* at the point `(i, j)` the functions `φ` of the two faces that meet in the edge `i j` differ by
  `± e i j`;
* the nearer and the farther triangle at a vertex satisfy
  `L (i, j) (i, k) = L (j, i) (k, i) + g i j + g i k`.

Then all lengths cancel, and the sum over the boundary is `-2 ∑ e i j (g i j + g j i)`, over the six
edges.

-- Ref: [milnor1994] J. Milnor, The Schläfli differential equality.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedChain

variable {M : Type*} [CommRing M]

/-- The term of a triangle with sides `la`, `lb`, `lc` and rates of turning `θa`, `θb`, `θc`. -/
def faceTerm (la lb lc θa θb θc : M) : M :=
  la * (θb - θc) + lb * (θc - θa) + lc * (θa - θb)

/-- The two faces that meet in the edge `i j`, in increasing order. -/
def oth : Fin 4 → Fin 4 → Fin 4 × Fin 4 :=
  ![![(0, 0), (2, 3), (1, 3), (1, 2)], ![(2, 3), (0, 0), (0, 3), (0, 2)],
    ![(1, 3), (0, 3), (0, 0), (0, 1)], ![(1, 2), (0, 2), (0, 1), (0, 0)]]

/-- The sign of the permutation `i, j, oth i j`. -/
def par : Fin 4 → Fin 4 → M :=
  ![![0, 1, -1, 1], ![-1, 0, 1, -1], ![1, -1, 0, 1], ![-1, 1, -1, 0]]

/-- **Schläfli's formula, the algebra.** -/
theorem surface_faceTerm {L Θ : Fin 4 × Fin 4 → Fin 4 × Fin 4 → M} {φ : Fin 4 → Fin 4 × Fin 4 → M}
    {e g : Fin 4 → Fin 4 → M} (hL : ∀ a b, L a b = L b a)
    (hΘ : ∀ l a b, a ≠ b → a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ l ≠ a.1 ∧ l ≠ a.2 ∧ l ≠ b.1 ∧ l ≠ b.2 →
      Θ a b = φ l a + φ l b)
    (he : ∀ i j, i ≠ j → φ (oth i j).2 (i, j) = φ (oth i j).1 (i, j) + par i j * e i j)
    (he' : ∀ i j, e i j = e j i)
    (hg : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → L (i, j) (i, k) = L (j, i) (k, i) + g i j + g i k) :
    surface (fun a b c => faceTerm (L a b) (L b c) (L c a) (Θ a b) (Θ b c) (Θ c a)) =
      -2 * (e 0 1 * (g 0 1 + g 1 0) + e 0 2 * (g 0 2 + g 2 0) + e 0 3 * (g 0 3 + g 3 0) +
        e 1 2 * (g 1 2 + g 2 1) + e 1 3 * (g 1 3 + g 3 1) + e 2 3 * (g 2 3 + g 3 2)) := by
  have t0 := hΘ 3 (0, 1) (0, 2) (by decide) (by decide)
  have t1 := hΘ 2 (0, 1) (1, 0) (by decide) (by decide)
  have t2 := hΘ 3 (0, 1) (1, 2) (by decide) (by decide)
  have t3 := hΘ 2 (0, 1) (1, 3) (by decide) (by decide)
  have t4 := hΘ 3 (0, 1) (2, 0) (by decide) (by decide)
  have t5 := hΘ 3 (0, 1) (2, 1) (by decide) (by decide)
  have t6 := hΘ 2 (0, 1) (3, 0) (by decide) (by decide)
  have t7 := hΘ 2 (0, 1) (3, 1) (by decide) (by decide)
  have t8 := hΘ 3 (0, 2) (0, 1) (by decide) (by decide)
  have t9 := hΘ 1 (0, 2) (0, 3) (by decide) (by decide)
  have t10 := hΘ 3 (0, 2) (1, 2) (by decide) (by decide)
  have t11 := hΘ 1 (0, 2) (2, 0) (by decide) (by decide)
  have t12 := hΘ 1 (0, 2) (2, 3) (by decide) (by decide)
  have t13 := hΘ 1 (0, 2) (3, 0) (by decide) (by decide)
  have t14 := hΘ 1 (0, 2) (3, 2) (by decide) (by decide)
  have t15 := hΘ 2 (0, 3) (0, 1) (by decide) (by decide)
  have t16 := hΘ 1 (0, 3) (0, 2) (by decide) (by decide)
  have t17 := hΘ 1 (0, 3) (2, 3) (by decide) (by decide)
  have t18 := hΘ 1 (0, 3) (3, 0) (by decide) (by decide)
  have t19 := hΘ 2 (0, 3) (3, 1) (by decide) (by decide)
  have t20 := hΘ 1 (0, 3) (3, 2) (by decide) (by decide)
  have t21 := hΘ 2 (1, 0) (0, 1) (by decide) (by decide)
  have t22 := hΘ 3 (1, 0) (1, 2) (by decide) (by decide)
  have t23 := hΘ 2 (1, 0) (1, 3) (by decide) (by decide)
  have t24 := hΘ 3 (1, 0) (2, 0) (by decide) (by decide)
  have t25 := hΘ 3 (1, 0) (2, 1) (by decide) (by decide)
  have t26 := hΘ 2 (1, 0) (3, 0) (by decide) (by decide)
  have t27 := hΘ 2 (1, 0) (3, 1) (by decide) (by decide)
  have t28 := hΘ 3 (1, 2) (0, 1) (by decide) (by decide)
  have t29 := hΘ 3 (1, 2) (1, 0) (by decide) (by decide)
  have t30 := hΘ 0 (1, 2) (1, 3) (by decide) (by decide)
  have t31 := hΘ 3 (1, 2) (2, 0) (by decide) (by decide)
  have t32 := hΘ 0 (1, 2) (2, 1) (by decide) (by decide)
  have t33 := hΘ 0 (1, 2) (2, 3) (by decide) (by decide)
  have t34 := hΘ 0 (1, 2) (3, 1) (by decide) (by decide)
  have t35 := hΘ 0 (1, 2) (3, 2) (by decide) (by decide)
  have t36 := hΘ 2 (1, 3) (0, 1) (by decide) (by decide)
  have t37 := hΘ 2 (1, 3) (0, 3) (by decide) (by decide)
  have t38 := hΘ 2 (1, 3) (1, 0) (by decide) (by decide)
  have t39 := hΘ 0 (1, 3) (1, 2) (by decide) (by decide)
  have t40 := hΘ 0 (1, 3) (2, 1) (by decide) (by decide)
  have t41 := hΘ 0 (1, 3) (3, 1) (by decide) (by decide)
  have t42 := hΘ 0 (1, 3) (3, 2) (by decide) (by decide)
  have t43 := hΘ 3 (2, 0) (0, 1) (by decide) (by decide)
  have t44 := hΘ 1 (2, 0) (0, 2) (by decide) (by decide)
  have t45 := hΘ 3 (2, 0) (1, 2) (by decide) (by decide)
  have t46 := hΘ 3 (2, 0) (2, 1) (by decide) (by decide)
  have t47 := hΘ 1 (2, 0) (2, 3) (by decide) (by decide)
  have t48 := hΘ 1 (2, 0) (3, 0) (by decide) (by decide)
  have t49 := hΘ 3 (2, 1) (0, 1) (by decide) (by decide)
  have t50 := hΘ 3 (2, 1) (1, 0) (by decide) (by decide)
  have t51 := hΘ 0 (2, 1) (1, 2) (by decide) (by decide)
  have t52 := hΘ 0 (2, 1) (1, 3) (by decide) (by decide)
  have t53 := hΘ 3 (2, 1) (2, 0) (by decide) (by decide)
  have t54 := hΘ 0 (2, 1) (2, 3) (by decide) (by decide)
  have t55 := hΘ 1 (2, 3) (0, 2) (by decide) (by decide)
  have t56 := hΘ 1 (2, 3) (0, 3) (by decide) (by decide)
  have t57 := hΘ 0 (2, 3) (1, 2) (by decide) (by decide)
  have t58 := hΘ 0 (2, 3) (1, 3) (by decide) (by decide)
  have t59 := hΘ 1 (2, 3) (2, 0) (by decide) (by decide)
  have t60 := hΘ 0 (2, 3) (3, 2) (by decide) (by decide)
  have t61 := hΘ 2 (3, 0) (0, 1) (by decide) (by decide)
  have t62 := hΘ 1 (3, 0) (0, 2) (by decide) (by decide)
  have t63 := hΘ 1 (3, 0) (0, 3) (by decide) (by decide)
  have t64 := hΘ 2 (3, 0) (1, 0) (by decide) (by decide)
  have t65 := hΘ 2 (3, 0) (3, 1) (by decide) (by decide)
  have t66 := hΘ 1 (3, 0) (3, 2) (by decide) (by decide)
  have t67 := hΘ 2 (3, 1) (0, 1) (by decide) (by decide)
  have t68 := hΘ 2 (3, 1) (0, 3) (by decide) (by decide)
  have t69 := hΘ 2 (3, 1) (1, 0) (by decide) (by decide)
  have t70 := hΘ 0 (3, 1) (1, 2) (by decide) (by decide)
  have t71 := hΘ 0 (3, 1) (1, 3) (by decide) (by decide)
  have t72 := hΘ 0 (3, 1) (2, 1) (by decide) (by decide)
  have t73 := hΘ 2 (3, 1) (3, 0) (by decide) (by decide)
  have t74 := hΘ 0 (3, 1) (3, 2) (by decide) (by decide)
  have t75 := hΘ 1 (3, 2) (0, 2) (by decide) (by decide)
  have t76 := hΘ 1 (3, 2) (0, 3) (by decide) (by decide)
  have t77 := hΘ 0 (3, 2) (1, 2) (by decide) (by decide)
  have t78 := hΘ 0 (3, 2) (1, 3) (by decide) (by decide)
  have t79 := hΘ 0 (3, 2) (2, 3) (by decide) (by decide)
  have t80 := hΘ 1 (3, 2) (3, 0) (by decide) (by decide)
  have t81 := hΘ 0 (3, 2) (3, 1) (by decide) (by decide)
  have l0 := hL (0, 2) (0, 1)
  have l1 := hL (0, 3) (0, 1)
  have l2 := hL (0, 3) (0, 2)
  have l3 := hL (1, 0) (0, 1)
  have l4 := hL (1, 2) (0, 1)
  have l5 := hL (1, 2) (1, 0)
  have l6 := hL (1, 3) (0, 1)
  have l7 := hL (1, 3) (0, 3)
  have l8 := hL (1, 3) (1, 0)
  have l9 := hL (1, 3) (1, 2)
  have l10 := hL (2, 0) (0, 1)
  have l11 := hL (2, 0) (0, 2)
  have l12 := hL (2, 0) (1, 2)
  have l13 := hL (2, 1) (0, 1)
  have l14 := hL (2, 1) (1, 0)
  have l15 := hL (2, 1) (1, 2)
  have l16 := hL (2, 1) (1, 3)
  have l17 := hL (2, 1) (2, 0)
  have l18 := hL (2, 3) (0, 2)
  have l19 := hL (2, 3) (0, 3)
  have l20 := hL (2, 3) (1, 2)
  have l21 := hL (2, 3) (1, 3)
  have l22 := hL (2, 3) (2, 0)
  have l23 := hL (3, 0) (0, 1)
  have l24 := hL (3, 0) (0, 2)
  have l25 := hL (3, 0) (0, 3)
  have l26 := hL (3, 0) (1, 0)
  have l27 := hL (3, 1) (0, 1)
  have l28 := hL (3, 1) (0, 3)
  have l29 := hL (3, 1) (1, 0)
  have l30 := hL (3, 1) (1, 2)
  have l31 := hL (3, 1) (1, 3)
  have l32 := hL (3, 1) (2, 1)
  have l33 := hL (3, 1) (3, 0)
  have l34 := hL (3, 2) (0, 2)
  have l35 := hL (3, 2) (0, 3)
  have l36 := hL (3, 2) (1, 2)
  have l37 := hL (3, 2) (1, 3)
  have l38 := hL (3, 2) (2, 3)
  have l39 := hL (3, 2) (3, 0)
  have l40 := hL (3, 2) (3, 1)
  have g0 := hg 0 1 2 (by decide) (by decide) (by decide)
  have g1 := hg 0 1 3 (by decide) (by decide) (by decide)
  have g2 := hg 0 2 3 (by decide) (by decide) (by decide)
  have g3 := hg 1 0 2 (by decide) (by decide) (by decide)
  have g4 := hg 1 0 3 (by decide) (by decide) (by decide)
  have g5 := hg 1 2 3 (by decide) (by decide) (by decide)
  have g6 := hg 2 0 1 (by decide) (by decide) (by decide)
  have g7 := hg 2 0 3 (by decide) (by decide) (by decide)
  have g8 := hg 2 1 3 (by decide) (by decide) (by decide)
  have g9 := hg 3 0 1 (by decide) (by decide) (by decide)
  have g10 := hg 3 0 2 (by decide) (by decide) (by decide)
  have g11 := hg 3 1 2 (by decide) (by decide) (by decide)
  have e0 : φ 3 (0, 1) = φ 2 (0, 1) + e 0 1 :=
    (he 0 1 (by decide)).trans (by rw [show (par 0 1 : M) = 1 from rfl, one_mul]; rfl)
  have e1 : φ 3 (0, 2) = φ 1 (0, 2) + -e 0 2 :=
    (he 0 2 (by decide)).trans (by rw [show (par 0 2 : M) = -1 from rfl, neg_one_mul]; rfl)
  have e2 : φ 2 (0, 3) = φ 1 (0, 3) + e 0 3 :=
    (he 0 3 (by decide)).trans (by rw [show (par 0 3 : M) = 1 from rfl, one_mul]; rfl)
  have e3 : φ 3 (1, 0) = φ 2 (1, 0) + -e 0 1 :=
    (he 1 0 (by decide)).trans (by rw [show (par 1 0 : M) = -1 from rfl, neg_one_mul, he' 1 0]; rfl)
  have e4 : φ 3 (1, 2) = φ 0 (1, 2) + e 1 2 :=
    (he 1 2 (by decide)).trans (by rw [show (par 1 2 : M) = 1 from rfl, one_mul]; rfl)
  have e5 : φ 2 (1, 3) = φ 0 (1, 3) + -e 1 3 :=
    (he 1 3 (by decide)).trans (by rw [show (par 1 3 : M) = -1 from rfl, neg_one_mul]; rfl)
  have e6 : φ 3 (2, 0) = φ 1 (2, 0) + e 0 2 :=
    (he 2 0 (by decide)).trans (by rw [show (par 2 0 : M) = 1 from rfl, one_mul, he' 2 0]; rfl)
  have e7 : φ 3 (2, 1) = φ 0 (2, 1) + -e 1 2 :=
    (he 2 1 (by decide)).trans (by rw [show (par 2 1 : M) = -1 from rfl, neg_one_mul, he' 2 1]; rfl)
  have e8 : φ 1 (2, 3) = φ 0 (2, 3) + e 2 3 :=
    (he 2 3 (by decide)).trans (by rw [show (par 2 3 : M) = 1 from rfl, one_mul]; rfl)
  have e9 : φ 2 (3, 0) = φ 1 (3, 0) + -e 0 3 :=
    (he 3 0 (by decide)).trans (by rw [show (par 3 0 : M) = -1 from rfl, neg_one_mul, he' 3 0]; rfl)
  have e10 : φ 2 (3, 1) = φ 0 (3, 1) + e 1 3 :=
    (he 3 1 (by decide)).trans (by rw [show (par 3 1 : M) = 1 from rfl, one_mul, he' 3 1]; rfl)
  have e11 : φ 1 (3, 2) = φ 0 (3, 2) + -e 2 3 :=
    (he 3 2 (by decide)).trans (by rw [show (par 3 2 : M) = -1 from rfl, neg_one_mul, he' 3 2]; rfl)
  unfold surface hexagon quad faceTerm
  simp only [t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, t15, t16, t17,
    t18, t19, t20, t21, t22, t23, t24, t25, t26, t27, t28, t29, t30, t31, t32, t33, t34, t35,
    t36, t37, t38, t39, t40, t41, t42, t43, t44, t45, t46, t47, t48, t49, t50, t51, t52, t53,
    t54, t55, t56, t57, t58, t59, t60, t61, t62, t63, t64, t65, t66, t67, t68, t69, t70, t71,
    t72, t73, t74, t75, t76, t77, t78, t79, t80, t81]
  simp only [l0, l1, l2, l3, l4, l5, l6, l7, l8, l9, l10, l11, l12, l13, l14, l15, l16, l17,
    l18, l19, l20, l21, l22, l23, l24, l25, l26, l27, l28, l29, l30, l31, l32, l33, l34, l35,
    l36, l37, l38, l39, l40]
  simp only [g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11]
  simp only [e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11]
  ring

end QOU.HyperbolicVolume.TruncatedChain
