import QOU.BraidsAndKnots.HomflySplit
import BraidKnotOctonion.MassTraceMarkovClass

/-!
# The two Markov relations agree along `toCox`

Markov's theorem on the geometric side (`GeomBraid.markov`) is stated for the link carrier's
braid groups `QOU.LinkCarrier.Braid m` and their relation `QOU.LinkCarrier.MarkovEquiv`. The
coloured Jones functionals of the trace towers are stated for the Artin groups `BraidGroupN m`
and the relation `MarkovEquiv artinTower`. This file shows that the presentation map `toCox`
carries the first relation into the second, so a Markov invariant of the Artin tower is an
invariant of the closed link.

The two relations differ in form: the carrier's conjugation move is `g b g⁻¹ ↝ b` and its
stabilisation removes a strand, while the tower's moves are `a b ↝ b a` and an added strand. The
first is the second with `a = g`, `b = b g⁻¹`; the second is the inverse of the first.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.LinkCarrier

open QOU.IwahoriHecke.BraidGroup (BraidGroupN braidGen)
open QOU.IwahoriHecke.TensorEmbed (coxA)
open QOU.IwahoriHecke.BraidTower (braidTower braidTower_gen)
open QOU.MathlibExt.MarkovMoves (Tot Move)
open QOU.Torsion.MassTraceMarkovClass (artinTower)

/-- A braid of the link carrier, read in the Artin tower. -/
def toTot (a : AnyBraid) : Tot BraidGroupN := ⟨a.1, toCox a.1 a.2⟩

/-- Adding a strand commutes with `toCox`. -/
theorem toCox_stab (m : ℕ) (b : Braid m) : toCox (m + 1) (stab m b) = braidTower (toCox m b) := by
  have h : (toCox (m + 1)).comp (stab m) = (braidTower (m := m)).comp (toCox m) :=
    hom_ext fun i => by
      simp only [MonoidHom.comp_apply, stab_σ, toCox_σ, braidTower_gen]
  exact DFunLike.congr_fun h b

/-- **One carrier Markov move is a tower Markov equivalence.** -/
theorem markovEquiv_toTot_of_step {a b : AnyBraid} (h : MarkovStep a b) :
    QOU.MathlibExt.MarkovMoves.MarkovEquiv artinTower (toTot a) (toTot b) := by
  cases h with
  | conj m g b =>
    have e : toCox m (g * b * g⁻¹) = toCox m g * (toCox m b * (toCox m g)⁻¹) := by
      simp [mul_assoc]
    have e' : toCox m b * (toCox m g)⁻¹ * toCox m g = toCox m b := by group
    show QOU.MathlibExt.MarkovMoves.MarkovEquiv artinTower ⟨m, _⟩ ⟨m, _⟩
    have h := Relation.EqvGen.rel _ _
      (Move.conj (T := artinTower) m (toCox m g) (toCox m b * (toCox m g)⁻¹))
    rw [e', ← e] at h
    exact h
  | stabPos m b =>
    show QOU.MathlibExt.MarkovMoves.MarkovEquiv artinTower ⟨m + 1, _⟩ ⟨m, _⟩
    have e : toCox (m + 1) (stab m b * σlast m) = artinTower.incl m (toCox m b) * artinTower.gen m := by
      simp [toCox_stab, σlast, artinTower]
    rw [e]
    exact Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ (Move.stab m _))
  | stabNeg m b =>
    show QOU.MathlibExt.MarkovMoves.MarkovEquiv artinTower ⟨m + 1, _⟩ ⟨m, _⟩
    have e : toCox (m + 1) (stab m b * (σlast m)⁻¹) =
        artinTower.incl m (toCox m b) * (artinTower.gen m)⁻¹ := by
      simp [toCox_stab, σlast, artinTower]
    rw [e]
    exact Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ (Move.stabInv m _))

/-- **Markov equivalent carrier braids are Markov equivalent in the Artin tower.** -/
theorem markovEquiv_toTot {a b : AnyBraid} (h : MarkovEquiv a b) :
    QOU.MathlibExt.MarkovMoves.MarkovEquiv artinTower (toTot a) (toTot b) := by
  induction h with
  | rel _ _ h => exact markovEquiv_toTot_of_step h
  | refl => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih₁ ih₂ => exact Relation.EqvGen.trans _ _ _ ih₁ ih₂

end QOU.LinkCarrier
