/-
  The q-tetrahedron: combinatorics first, evaluation separately.

  A *q-tetrahedron* is the complete graph `K₄` on `Fin 4` with a colour (a spin label
  `n ∈ ℕ`) on each of its six edges. Its *faces* are the four triangles, the face `v`
  being the one opposite the vertex `v`. A colouring is *admissible* when each face is an
  admissible triple `(a, b, c)`: `a + b + c` even and each colour at most the sum of the
  other two (Kauffman–Lins).

  This file is only the combinatorial object and its face gluing, so that q-tetrahedra
  can be glued into finite complexes (shared with the Kirchhoff/Bring thread). The
  Temperley–Lieb evaluation (the quantum `6j`-symbol over a commutative ring `R` with the
  needed quantum factorials invertible) is a separate file and is not stated here.

  No field, no order, no numerics.

  -- Ref: [kauffman-lins1994] Kauffman, Lins, Temperley–Lieb recoupling theory (1994)
-/
import Mathlib.Data.Sym.Sym2
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Order.Fin.Basic

namespace QOU.QTetrahedron

/-- An admissible triple of colours (Kauffman–Lins). -/
def AdmissibleTriple (a b c : ℕ) : Prop :=
  (a + b + c) % 2 = 0 ∧ a ≤ b + c ∧ b ≤ a + c ∧ c ≤ a + b

instance (a b c : ℕ) : Decidable (AdmissibleTriple a b c) := by
  unfold AdmissibleTriple; infer_instance

theorem admissibleTriple_zero : AdmissibleTriple 0 0 0 := by decide

/-- A q-tetrahedron: a colour on each edge of `K₄`. Only off-diagonal values are used. -/
structure QTet where
  col : Sym2 (Fin 4) → ℕ

namespace QTet

/-- The underlying graph is `K₄`. -/
def graph : SimpleGraph (Fin 4) := ⊤

/-- The three vertices of the face opposite `v`, in increasing order. -/
def faceVerts (v : Fin 4) : Fin 3 → Fin 4 := v.succAbove

/-- The three edges of the face opposite `v`. -/
def faceEdges (v : Fin 4) : Fin 3 → Sym2 (Fin 4) :=
  ![s(faceVerts v 0, faceVerts v 1), s(faceVerts v 1, faceVerts v 2),
    s(faceVerts v 0, faceVerts v 2)]

/-- The colours of the face opposite `v`. -/
def faceCols (T : QTet) (v : Fin 4) : ℕ × ℕ × ℕ :=
  (T.col (faceEdges v 0), T.col (faceEdges v 1), T.col (faceEdges v 2))

/-- Every face of `T` is an admissible triple. -/
def Admissible (T : QTet) : Prop :=
  ∀ v : Fin 4, AdmissibleTriple (T.faceCols v).1 (T.faceCols v).2.1 (T.faceCols v).2.2

/-- The uncoloured q-tetrahedron (all colours `0`). -/
def zero : QTet := ⟨fun _ => 0⟩

theorem zero_admissible : zero.Admissible := fun _ => admissibleTriple_zero

/-- The face opposite `v` does not contain `v`. -/
theorem faceVerts_ne (v : Fin 4) (i : Fin 3) : faceVerts v i ≠ v :=
  Fin.succAbove_ne v i

/-- The three vertices of a face are distinct, so its edges are edges of `K₄`. -/
theorem faceVerts_injective (v : Fin 4) : Function.Injective (faceVerts v) :=
  Fin.succAbove_right_injective

/-- A *face gluing* of `T` to `T'`: a relabelling `f` of the vertices sending the face
opposite `v` onto the face opposite `v'` and preserving the colours of that face. -/
structure FaceGlue (T T' : QTet) (v v' : Fin 4) where
  f : Fin 4 ≃ Fin 4
  hv : f v = v'
  hcol : ∀ i j : Fin 4, i ≠ v → j ≠ v → T'.col (Sym2.map f s(i, j)) = T.col s(i, j)

/-- Every q-tetrahedron glues to itself along any face. -/
def FaceGlue.refl (T : QTet) (v : Fin 4) : FaceGlue T T v v where
  f := Equiv.refl _
  hv := rfl
  hcol := fun i j _ _ => by simp

/-- A face gluing can be reversed. -/
def FaceGlue.symm {T T' : QTet} {v v' : Fin 4} (g : FaceGlue T T' v v') :
    FaceGlue T' T v' v where
  f := g.f.symm
  hv := by rw [Equiv.symm_apply_eq]; exact g.hv.symm
  hcol := fun i j hi hj => by
    have hi' : g.f.symm i ≠ v := fun h => hi (by simpa [g.hv] using congrArg g.f h)
    have hj' : g.f.symm j ≠ v := fun h => hj (by simpa [g.hv] using congrArg g.f h)
    have := g.hcol (g.f.symm i) (g.f.symm j) hi' hj'
    simp only [Sym2.map_pair_eq, Equiv.apply_symm_apply] at this
    simp only [Sym2.map_pair_eq]
    exact this.symm

/-- Face gluings compose. -/
def FaceGlue.trans {T T' T'' : QTet} {v v' v'' : Fin 4} (g : FaceGlue T T' v v')
    (g' : FaceGlue T' T'' v' v'') : FaceGlue T T'' v v'' where
  f := g.f.trans g'.f
  hv := by simp [g.hv, g'.hv]
  hcol := fun i j hi hj => by
    have hi' : g.f i ≠ v' := fun h => hi (g.f.injective (h.trans g.hv.symm))
    have hj' : g.f j ≠ v' := fun h => hj (g.f.injective (h.trans g.hv.symm))
    have h1 := g'.hcol (g.f i) (g.f j) hi' hj'
    have h2 := g.hcol i j hi hj
    simp only [Sym2.map_pair_eq, Equiv.trans_apply] at h1 h2 ⊢
    rw [h1, h2]

end QTet

end QOU.QTetrahedron
