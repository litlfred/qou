/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.LinkTypes
import HeckeTemperleyLieb.LinkDiagramBraidMarkov

set_option autoImplicit false

/-!
# Δ-equivalent links have Reidemeister equivalent diagrams

Issue #8902, stage 5, the direction from space to diagrams. Every nonempty polygonal link in `ℝ³`
is Δ-equivalent to the closure of a braid (Alexander's theorem, `alexanderTheorem_linkTypes`), and
the closure code of that braid is a diagram of it. Two Δ-equivalent links have Reidemeister
equivalent such diagrams, whichever braids are chosen (`reidemeisterEquiv_of_deltaEquiv`).

The proof joins three results that are already proved. Markov's theorem
(`GeomBraid.markov`) turns the Δ-equivalence of the closures into a chain of Markov moves on
braids. The Artin presentation of `QOU.LinkCarrier.Braid` and that of
`QOU.MathlibExt.Braid.BraidGroup` give the same group, by a map that sends stabilisation to
stabilisation (`toArtin`, `toArtin_stab`), so the chain is a chain of Markov moves in the Artin
tower (`markovEquiv_toArtin`). Those moves preserve the Reidemeister class of the closure code
(`PLDiagram.reidemeisterEquiv_of_markovEquiv`).

## What is a DEFINITION here

* `toArtin m : Braid m →* BraidGroup m` — `σᵢ ↦ σᵢ`.
* `diagramOf a` — the closure code of the braid `a`, up to Reidemeister equivalence a diagram of
  the closed link.

## What is a THEOREM here

* `toArtin_stab`, `toArtin_σlast` — the map respects stabilisation and the new generator.
* `markovEquiv_toArtin` — Markov equivalent braids map to Markov equivalent braids of the Artin
  tower.
* `reidemeisterEquiv_of_braidLink_eq` — braids with the same closed link have Reidemeister
  equivalent closure codes.
* `exists_diagram` — every nonempty link is Δ-equivalent to the closure of a braid.
* `reidemeisterEquiv_of_deltaEquiv` — **Δ-equivalent links have Reidemeister equivalent
  diagrams.**

## What this file does not do

The codes are combinatorial and need not be planar, so the Reidemeister equivalence is that of
`PLDiagram.ReidemeisterEquiv`, where a chain may pass through virtual codes. That the chains stay
planar, and the converse (Reidemeister equivalent planar diagrams come from Δ-equivalent links), are
not proved here; see `MathlibExt/LinkDiagramPlanar.lean`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.LinkCarrier PLDiagram
open QOU.MathlibExt.Braid (BraidGroup braidRelators)
open QOU.MathlibExt.MarkovMoves (BraidTower Tot Move)

theorem artin_σ_comm {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 2 ≤ j) :
    (QOU.MathlibExt.Braid.σ i : BraidGroup n) * QOU.MathlibExt.Braid.σ j =
      QOU.MathlibExt.Braid.σ j * QOU.MathlibExt.Braid.σ i := by
  have hr := PresentedGroup.one_of_mem (rels := braidRelators n) (Or.inl ⟨i, j, h, rfl⟩)
  simp only [map_mul, map_inv] at hr
  rwa [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at hr

theorem artin_σ_braid {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) :
    (QOU.MathlibExt.Braid.σ i : BraidGroup n) * QOU.MathlibExt.Braid.σ j *
        QOU.MathlibExt.Braid.σ i =
      QOU.MathlibExt.Braid.σ j * QOU.MathlibExt.Braid.σ i * QOU.MathlibExt.Braid.σ j := by
  obtain ⟨j, hj⟩ := j
  obtain rfl : (i : ℕ) + 1 = j := h
  have hr := PresentedGroup.one_of_mem (rels := braidRelators n) (Or.inr ⟨i, hj, rfl⟩)
  simp only [map_mul, map_inv] at hr
  rwa [mul_inv_eq_one] at hr

/-- The braid group of the link carrier maps to the Artin braid group, `σᵢ ↦ σᵢ`. -/
def toArtin (m : ℕ) : Braid m →* BraidGroup m :=
  lift (fun i => QOU.MathlibExt.Braid.σ i) (fun _ _ h => artin_σ_braid h)
    (fun _ _ h => artin_σ_comm h)

@[simp] theorem toArtin_σ {m : ℕ} (i : Fin m) :
    toArtin m (QOU.LinkCarrier.σ i) = QOU.MathlibExt.Braid.σ i :=
  lift_σ _ _ _ i

theorem toArtin_stab (m : ℕ) (b : Braid m) :
    toArtin (m + 1) (stab m b) = braidIncl m (toArtin m b) := by
  have : (toArtin (m + 1)).comp (stab m) = (braidIncl m).comp (toArtin m) :=
    hom_ext fun i => by
      simp only [MonoidHom.comp_apply, stab, lift_σ, toArtin_σ]
      exact (PresentedGroup.toGroup.of (rels := braidRelators m) (x := i)
        (f := fun i : Fin m => (QOU.MathlibExt.Braid.σ i.castSucc : BraidGroup (m + 1))) _).symm
  exact DFunLike.congr_fun this b

theorem toArtin_σlast (m : ℕ) :
    toArtin (m + 1) (σlast m) = QOU.MathlibExt.Braid.σ (Fin.last m) := by
  simp [σlast]

/-- A braid of the link carrier as an element of the Artin tower. -/
def toTot (a : AnyBraid) : Tot BraidGroup := ⟨a.1, toArtin a.1 a.2⟩

/-- **Markov moves carry over.** Markov equivalent braids map to Markov equivalent braids of the
Artin tower. -/
theorem markovEquiv_toArtin {a b : AnyBraid} (h : QOU.LinkCarrier.MarkovEquiv a b) :
    QOU.MathlibExt.MarkovMoves.MarkovEquiv artinBraidTower (toTot a) (toTot b) := by
  induction h with
  | rel x y hm =>
    cases hm with
    | conj m g b =>
      show QOU.MathlibExt.MarkovMoves.MarkovEquiv artinBraidTower
        ⟨m, toArtin m (g * b * g⁻¹)⟩ ⟨m, toArtin m b⟩
      have h := Relation.EqvGen.rel _ _
        (Move.conj (T := artinBraidTower) m (toArtin m g) (toArtin m b * (toArtin m g)⁻¹))
      rw [QOU.MathlibExt.MarkovMoves.MarkovEquiv]
      simp only [map_mul, map_inv, mul_assoc, inv_mul_cancel, mul_one] at h ⊢
      exact h
    | stabPos m b =>
      show QOU.MathlibExt.MarkovMoves.MarkovEquiv artinBraidTower
        ⟨m + 1, toArtin (m + 1) (stab m b * σlast m)⟩ ⟨m, toArtin m b⟩
      rw [map_mul, toArtin_stab, toArtin_σlast]
      exact Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ (Move.stab m _))
    | stabNeg m b =>
      show QOU.MathlibExt.MarkovMoves.MarkovEquiv artinBraidTower
        ⟨m + 1, toArtin (m + 1) (stab m b * (σlast m)⁻¹)⟩ ⟨m, toArtin m b⟩
      rw [map_mul, map_inv, toArtin_stab, toArtin_σlast]
      exact Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ (Move.stabInv m _))
  | refl => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih ih' => exact Relation.EqvGen.trans _ _ _ ih ih'

/-- The closure code of a braid: a diagram of its closed link. -/
noncomputable def diagramOf (a : AnyBraid) : Bundled := braidGroupClosure (toTot a).2

/-- Braids with the same closed link have Reidemeister equivalent closure codes. -/
theorem reidemeisterEquiv_of_braidLink_eq {a b : AnyBraid}
    (h : braidLink a.1 a.2 = braidLink b.1 b.2) :
    ReidemeisterEquiv (diagramOf a) (diagramOf b) := by
  have hm : QOU.LinkCarrier.MarkovEquiv a b := (GeomBraid.markov a b).1 h
  exact reidemeisterEquiv_of_markovEquiv (p := toTot a) (q := toTot b) (markovEquiv_toArtin hm)

/-- Every nonempty link is Δ-equivalent to the closure of a braid, so it has a diagram
`diagramOf a`. -/
theorem exists_diagram (L : PolygonalLink ℝ (Fin 3 → ℝ)) (hL : 0 < L.k) :
    ∃ a : AnyBraid, braidLink a.1 a.2 = ⟦L⟧ := by
  obtain ⟨a, ha⟩ := alexanderTheorem_linkTypes ⟨⟦L⟧, hL⟩
  exact ⟨a, congrArg Subtype.val ha⟩

/-- **Δ-equivalent links have Reidemeister equivalent diagrams.** If the closures of the braids
`a` and `b` are Δ-equivalent to `L` and `L'`, and `L` is Δ-equivalent to `L'`, then the closure codes
of `a` and `b` are Reidemeister equivalent. -/
theorem reidemeisterEquiv_of_deltaEquiv {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {a b : AnyBraid}
    (ha : braidLink a.1 a.2 = ⟦L⟧) (hb : braidLink b.1 b.2 = ⟦L'⟧) (h : DeltaEquiv L L') :
    ReidemeisterEquiv (diagramOf a) (diagramOf b) :=
  reidemeisterEquiv_of_braidLink_eq (ha.trans ((Quotient.sound h).trans hb.symm))

end QOU.MathlibExt.PL.GeomBraid
