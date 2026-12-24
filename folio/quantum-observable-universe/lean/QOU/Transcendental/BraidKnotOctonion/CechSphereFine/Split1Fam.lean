import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.Split0Fam
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ConnFamily

/-!
# `CechSphereFine`, step 8 of 18: `split1_fam`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 split1_fam
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}
namespace BoxData
variable {κ : Type} [DecidableEq κ]

/-- Halve box `v` in `u₁`. -/
noncomputable def split1 (D : BoxData κ) (v : κ) : BoxData (Option κ) where
  i x := D.i (splitR v x)
  a x := D.a (splitR v x)
  b x := D.b (splitR v x)
  c x := x.elim (D.c v) fun j => if j = v then (3 * D.c v + D.d v) / 4 else D.c j
  d x := x.elim ((D.c v + 3 * D.d v) / 4) D.d
  hab x := D.hab _
  hcd x := by
    have := D.hcd v
    cases x with
    | none => simp only [Option.elim]; linarith
    | some j =>
      simp only [Option.elim]
      split_ifs with h
      · subst h; linarith
      · exact D.hcd j
  ha x := D.ha _
  hb x := D.hb _
  hc x := by
    have := D.hc v; have := D.hcd v
    cases x with
    | none => exact D.hc v
    | some j =>
      simp only [Option.elim]
      split_ifs with h
      · subst h; linarith
      · exact D.hc j
  hd x := by
    have := D.hd v; have := D.hcd v
    cases x with
    | none => simp only [Option.elim]; linarith
    | some j => exact D.hd j

theorem split1_fam (D : BoxData κ) (v : κ) :
    (D.split1 v).fam = splitFam D.fam v
      (box (D.i v) (D.a v) (D.b v) (D.c v) ((D.c v + 3 * D.d v) / 4))
      (box (D.i v) (D.a v) (D.b v) ((3 * D.c v + D.d v) / 4) (D.d v)) := by
  funext x
  cases x with
  | none => rfl
  | some j =>
    by_cases h : j = v
    · subst h; simp [fam, split1]
    · rw [splitFam_some_ne h]; simp [fam, split1, h]
end BoxData
end CentralExtension.Cech
