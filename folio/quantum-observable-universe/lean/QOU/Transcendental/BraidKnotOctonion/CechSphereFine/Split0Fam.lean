import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ConnFamily
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 7 of 18: `split0_fam`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 split0_fam
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}
namespace BoxData
variable {κ : Type} [DecidableEq κ]

/-- Halve box `v` in `u₀`: the halves are `a < u₀ < (a+3b)/4` (index `none`) and
`(3a+b)/4 < u₀ < b` (index `some v`). -/
noncomputable def split0 (D : BoxData κ) (v : κ) : BoxData (Option κ) where
  i x := D.i (splitR v x)
  a x := x.elim (D.a v) fun j => if j = v then (3 * D.a v + D.b v) / 4 else D.a j
  b x := x.elim ((D.a v + 3 * D.b v) / 4) D.b
  c x := D.c (splitR v x)
  d x := D.d (splitR v x)
  hab x := by
    have := D.hab v
    cases x with
    | none => simp only [Option.elim]; linarith
    | some j =>
      simp only [Option.elim]
      split_ifs with h
      · subst h; linarith
      · exact D.hab j
  hcd x := D.hcd _
  ha x := by
    have := D.ha v; have := D.hab v
    cases x with
    | none => exact D.ha v
    | some j =>
      simp only [Option.elim]
      split_ifs with h
      · subst h; linarith
      · exact D.ha j
  hb x := by
    have := D.hb v; have := D.hab v
    cases x with
    | none => simp only [Option.elim]; linarith
    | some j => exact D.hb j
  hc x := D.hc _
  hd x := D.hd _

theorem split0_fam (D : BoxData κ) (v : κ) :
    (D.split0 v).fam = splitFam D.fam v
      (box (D.i v) (D.a v) ((D.a v + 3 * D.b v) / 4) (D.c v) (D.d v))
      (box (D.i v) ((3 * D.a v + D.b v) / 4) (D.b v) (D.c v) (D.d v)) := by
  funext x
  cases x with
  | none => rfl
  | some j =>
    by_cases h : j = v
    · subst h; simp [fam, split0]
    · rw [splitFam_some_ne h]; simp [fam, split0, h]
end BoxData
end CentralExtension.Cech
