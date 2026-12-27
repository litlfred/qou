import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.RogAltSwap
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAltScale
import QOU.Core.GluingFaceSum
import Mathlib.Data.Sym.Sym2

/-!
# Labels on the tetrahedra of a gluing

Every tetrahedron of a gluing has its four vertices, and a point on every edge, on every face, and inside. A labelling gives a vector and logarithms of
the determinants to these points. Across a face the vectors change by an element of the group, and the vectors of the vertices also by a factor.

Archimedean step: T3 TileLabels
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.Core.IdealGluingCombinatorics

/-- The points of a tetrahedron. -/
inductive TilePt
  /-- A vertex. -/
  | v (a : Fin 4)
  /-- The point on an edge. -/
  | e (s : Sym2 (Fin 4))
  /-- The point on the face opposite `k`. -/
  | f (k : Fin 4)
  /-- The point inside. -/
  | o

namespace TilePt

/-- The points of a flag that belong together, in the order vertex, edge, face, inside. -/
def Adj : TilePt → TilePt → Prop
  | v a, v b => a ≠ b
  | v a, e s => a ∈ s ∧ ¬ s.IsDiag
  | v a, f k => a ≠ k
  | v _, o => True
  | e s, f k => k ∉ s ∧ ¬ s.IsDiag
  | e s, o => ¬ s.IsDiag
  | f _, o => True
  | _, _ => False

/-- The points on the face opposite `k`. -/
def OnFace (k : Fin 4) : TilePt → Prop
  | v a => a ≠ k
  | e s => k ∉ s
  | f l => l = k
  | o => False

/-- The effect of a map of the vertices. -/
def map (g : Fin 4 → Fin 4) : TilePt → TilePt
  | v a => v (g a)
  | e s => e (s.map g)
  | f k => f (g k)
  | o => o

/-- A function of the vertices, with a constant value at the other points. -/
def ext {M : Type*} (z : M) (w : Fin 4 → M) : TilePt → M
  | v a => w a
  | _ => z

end TilePt

variable {n : ℕ} (G : Gluing n)

/-- **Labels on the tetrahedra of a gluing.** -/
structure TileLabels where
  /-- The vectors. -/
  x : Fin n → TilePt → Fin 2 → ℂ
  /-- The logarithms of the determinants. -/
  c : Fin n → TilePt → TilePt → ℂ
  symm : ∀ i s t, c i t s = c i s t
  log : ∀ i s t, TilePt.Adj s t → IsLogPair (labelP (x i)) (c i) s t
  /-- The factor of a vertex at a face. -/
  w : Fin n → Fin 4 → Fin 4 → ℂ
  /-- The change of the logarithms. -/
  m : Fin n → Fin 4 → Fin 4 → ℂ
  /-- The sign of the factor. -/
  χ : Fin n → Fin 4 → Fin 4 → ℤ
  exp_m : ∀ i k a, a ≠ k → exp (m i k a - χ i k a * (Real.pi * I)) = w i k a
  det : ∀ i k s t, TilePt.OnFace k s → TilePt.OnFace k t → TilePt.Adj s t →
    labelP (x (G.partner i k).1) (s.map (G.perm i k)) (t.map (G.perm i k)) =
      TilePt.ext 1 (w i k) s * TilePt.ext 1 (w i k) t * labelP (x i) s t
  cross : ∀ i k s t, TilePt.OnFace k s → TilePt.OnFace k t → TilePt.Adj s t →
    c (G.partner i k).1 (s.map (G.perm i k)) (t.map (G.perm i k)) = c i s t + TilePt.ext 0 (m i k) s + TilePt.ext 0 (m i k) t

end QOU.HyperbolicVolume.Neumann
