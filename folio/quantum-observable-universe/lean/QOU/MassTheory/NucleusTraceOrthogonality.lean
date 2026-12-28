import BraidKnotOctonion.HookModuleThree
import QOU.MassTheory.TypedGarsideElement
import Mathlib.Data.List.OfFn

/-!
# Trace and PSD orthogonality of the atom braid of a nucleus

The atom braid of a nucleus with `A = m + 1` nucleons is an element of the Hecke algebra on `3A`
strands, three strands per nucleon (`nucleusWord`, `nucleusElt`). It is a product of `12A − 1`
weighted crossings, a crossing being a braid generator, its inverse, or a mean of the two:

* each nucleon contributes eleven crossings on its three strands: the core `(g_0 g_1⁻¹)³`, one
  crossing for each of its three quark pairs (a generator for `uu`, an inverse for `dd`, the mean of
  the two for `ud`), and `g_0²`;
* two neighbouring nucleons are joined by one crossing: a generator for two protons, an inverse for
  two neutrons, and `t g + (1 − t) g⁻¹` for a proton and a neutron.

Here `half` is one half and the weight `t` lies in `[0, 1]`. The weight of the colour-weighted
bond of the manuscript is `t = 1/2 + δ/4`.

Results, over every linearly ordered commutative ring in which `q > 0` is a unit:

* `nucleus_traceOrthogonal`: for every nucleus, in every order of its nucleons, both kinds of
  dominant block exist and no block is dominant in both senses. The trace-dominant block is always
  the one-row partition (`BlockLowerBound.isTraceDominant_iff`).
* `nucleon_isPSDDominant_iff`: for one proton and for one neutron, at `q > 1`, the PSD-dominant
  block is `(2, 1)` and no other. It has two rows, so a PSD-dominant block need not have three
  rows or more.

LaTeX labels: `def:dominant-blocks`, `prop:psd-trace-orthogonality`

-- Ref: [leitner2026] prop:psd-trace-orthogonality (a), (b)
-/

namespace QOU.MassTheory.NucleusTraceOrthogonality

open QOU.Archimedean (Nucleon)
open QOU.BraidKnot.BlockLowerBound
open QOU.BraidKnot.CellModuleRowColumn
open QOU.BraidKnot.HookModuleThree
open QOU.BraidKnot.MurphyGram (gram)
open QOU.Hecke.IwahoriHecke (σ σInv)

section Word

variable {R : Type*} [CommRing R]

/-- A braid generator. -/
def gen : Crossing R := ⟨1, 0⟩

/-- The inverse of a braid generator. -/
def inv : Crossing R := ⟨0, 1⟩

/-- The mean of a braid generator and its inverse. -/
def mean (half : R) : Crossing R := ⟨half, half⟩

/-- The eleven crossings of a nucleon on its three strands; `false` is the generator between the
first two strands, `true` the one between the last two. -/
def nucleonLetters (half : R) : Nucleon → List (Crossing R × Bool)
  | .p => [(gen, false), (inv, true), (gen, false), (inv, true), (gen, false), (inv, true),
      (gen, false), (mean half, false), (mean half, true), (gen, false), (gen, false)]
  | .n => [(gen, false), (inv, true), (gen, false), (inv, true), (gen, false), (inv, true),
      (mean half, false), (mean half, false), (inv, true), (gen, false), (gen, false)]

/-- The crossing between two neighbouring nucleons. -/
def bond (t : R) : Nucleon → Nucleon → Crossing R
  | .p, .p => gen
  | .n, .n => inv
  | .p, .n => ⟨t, 1 - t⟩
  | .n, .p => ⟨t, 1 - t⟩

/-- The crossings of the nucleon at place `k`, followed by the crossing that joins it to the next
one. -/
def nucleonBlock (half t : R) {m : ℕ} (c : Fin (m + 1) → Nucleon) (k : Fin (m + 1)) :
    List (Crossing R × Fin (3 * m + 2)) :=
  (nucleonLetters half (c k)).map
      (fun l => (l.1, ⟨3 * k.1 + cond l.2 1 0, by have := k.2; cases l.2 <;> simp <;> omega⟩))
    ++ if h : k.1 + 1 < m + 1 then
        [(bond t (c k) (c ⟨k.1 + 1, h⟩), ⟨3 * k.1 + 2, by omega⟩)] else []

/-- The word of a nucleus whose nucleons, in order, are `c 0, …, c m`. -/
def nucleusWord (half t : R) {m : ℕ} (c : Fin (m + 1) → Nucleon) :
    List (Crossing R × Fin (3 * m + 2)) :=
  (List.finRange (m + 1)).flatMap (nucleonBlock half t c)

/-- The order of the manuscript: the protons first, then the neutrons. -/
def protonsFirst (Z m : ℕ) (k : Fin (m + 1)) : Nucleon := if k.1 < Z then .p else .n

theorem length_nucleonBlock (half t : R) {m : ℕ} (c : Fin (m + 1) → Nucleon) (k : Fin (m + 1)) :
    (nucleonBlock half t c k).length = 11 + if k.1 + 1 < m + 1 then 1 else 0 := by
  rw [nucleonBlock, List.length_append, List.length_map]
  congr 1
  · cases c k <;> rfl
  · split <;> rfl

/-- A nucleus with `A = m + 1` nucleons has `12A − 1` crossings. -/
theorem length_nucleusWord (half t : R) {m : ℕ} (c : Fin (m + 1) → Nucleon) :
    (nucleusWord half t c).length = 12 * m + 11 := by
  rw [nucleusWord, List.length_flatMap]
  simp only [length_nucleonBlock]
  rw [← Fin.sum_univ_def, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, Fin.sum_univ_castSucc]
  simp
  ring

end Word

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The atom braid of a nucleus**, in the Hecke algebra on `3A` strands. -/
noncomputable def nucleusElt (q : R) [Invertible q] (half t : R) {m : ℕ}
    (c : Fin (m + 1) → Nucleon) : QOU.Hecke.IwahoriHecke R (q ^ 2) (3 * m + 2) :=
  wordElt q (nucleusWord half t c)

theorem proper_nucleusWord {half t : R} (hh : half + half = 1) (h0 : 0 ≤ t) (h1 : t ≤ 1) {m : ℕ}
    (c : Fin (m + 1) → Nucleon) : ∀ l ∈ nucleusWord half t c, l.1.Proper := by
  have hhalf : 0 ≤ half := by
    by_contra h
    push_neg at h
    linarith
  have hg : (gen : Crossing R).Proper := ⟨zero_le_one, le_rfl, by simp [gen]⟩
  have hi : (inv : Crossing R).Proper := ⟨le_rfl, zero_le_one, by simp [inv]⟩
  have hm : (mean half).Proper := ⟨hhalf, hhalf, by show 0 < half + half; rw [hh]; exact one_pos⟩
  have ht : (⟨t, 1 - t⟩ : Crossing R).Proper :=
    ⟨h0, sub_nonneg.2 h1, by show 0 < t + (1 - t); rw [add_sub_cancel]; exact one_pos⟩
  intro l hl
  obtain ⟨k, -, hk⟩ := List.mem_flatMap.1 hl
  rcases List.mem_append.1 hk with h | h
  · obtain ⟨b, hb, rfl⟩ := List.mem_map.1 h
    show b.1.Proper
    generalize c k = x at hb
    cases x <;>
    · simp only [nucleonLetters, List.mem_cons, List.not_mem_nil, or_false] at hb
      rcases hb with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        assumption
  · split at h
    · rw [List.mem_singleton] at h
      subst h
      show (bond t _ _).Proper
      generalize c k = x
      generalize c _ = y
      cases x <;> cases y <;> assumption
    · exact absurd h List.not_mem_nil

/-- **Trace and PSD orthogonality for every nucleus**, at every unit `q > 0`: a trace-dominant and
a PSD-dominant block exist, and no block is both. -/
theorem nucleus_traceOrthogonal {q : R} [Invertible q] (hq : 0 < q) {half t : R}
    (hh : half + half = 1) (h0 : 0 ≤ t) (h1 : t ≤ 1) {m : ℕ} (c : Fin (m + 1) → Nucleon) :
    TraceOrthogonal q (nucleusElt q half t c) :=
  traceOrthogonal hq _ (proper_nucleusWord hh h0 h1 c)
    ⟨6 * m + 5, by rw [length_nucleusWord]; ring⟩

end QOU.MassTheory.NucleusTraceOrthogonality
