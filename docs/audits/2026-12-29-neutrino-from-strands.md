# The neutrino from three strands: its own antiparticle, and what stays open

Bean `qou-8are`. Lean: `QOU/StandardModel/NeutrinoFromStrands.lean`, on top of `QOU/StandardModel/MajoranaFromAxioms.lean`, no `sorry`. Revised 2027-01-01 against today's `def:standard-model`: the theorem now takes the structure `QOU.StandardModel.Axioms` as its hypothesis. "S0", "S1", "S2" are the axioms of `def:standard-model`. No measured value is used. Pages (owner tap 2026-12-29 17:17Z): `def:sm-neutrino`, `prop:sm-neutrino-self-dual`, `prop:sm-no-hidden-label`, `rem:sm-neutrino-scope`; no axiom or named choice is changed.

## 1. The statement (`Axioms.neutrino`)

**Right-handed neutrino.** By S1 it is the state at levels (0,0), Λ⁰W ⊗ Λ⁰V ⊗ L⁰ ≅ ∅ (`Axioms.neutrino_iso_unit`). So it is dual to itself, every dual of it is isomorphic to it, and its full turn is the identity. Every grading of the category is zero on it and on its pair (`Axioms.majorana_allowed`). S0 is not used.

**Left-handed doublet.** ℓ = Λ³W ⊗ V ⊗ L^(3x+y), which is V ⊗ L^(−y) with y ≠ 0 (`doublet_iso`), is *not* its own antiparticle. The hypothesis there is that units of L are counted by an integer.

**Light neutrino.** With the Higgs doublet H = V ⊗ L^y there is an epimorphism ℓ ⊗ H → ∅ (`doublet_higgs_epi`), and its square (ℓH)(ℓH) → ∅, Weinberg's operator, is not zero (`weinberg_ne_zero`). So a Majorana mass for the light neutrino is allowed. It is there only if the coefficient is not zero.

**Allowed, present, how large.** For any two generations the morphisms N ⊗ N' → ∅ are the scalars, each once, 0 included. With 0 the two halves join into a Dirac neutrino. The axioms decide "allowed" and nothing more.

**What changed since December 29.** S0 now names one q for both crossings and asks for carriers, and S1 says that the dual of the even half is the odd half. No statement here uses the shared q or the carriers. Two hypotheses went away, because S0 gives them: that every object has a dual, and that only r = 0 makes r·id_ℓ zero.

## 2. The hidden label

In `NeutralChargeExtension.lean` each object carries a label m that no strand carries. It is the unit with label m that made the neutrino Dirac.

- *S1 excludes it from being the neutrino.* S1 names the state, and it is ∅ with label 0.
- *S0 excludes it from existing.* It has a dual and is not built from the strands (`labelled_unit_not_generated`).
- *The aether sees it.* The aether of that file does not see the label, so it is no universal frame (`frame_sees_label`). The file is a model with a chosen frame only.
- *The Volume I axioms do not exclude it* (by hand, not in Lean). Let M be a finite group of labels in which some 2m ≠ 0, for example ℤ/3, and replace A by A' = A ⊗ R[M], one copy of A for each label, with (∅,m) seen as e_m ⊗ (∅,m).
  - *Frame.* A natural family B ⊗ X → D ⊗ X over labelled objects is one natural family for each label, so it passes through ⊕_m A in exactly one way. Δ(e_m) = e_m ⊗ e_m, S(e_m) = e_(−m).
  - *N1.* The same Ad(A), placed in the copy e_0, is not zero and has no invariant state. (Ad is given as a subobject. If N1 asked that nothing invariant lies in ker ε, it would already fail for the character of V minus its dimension.)
  - *W1.* The integral ∫(a e_m) = ∫a for m = 0 and 0 otherwise is invariant and detects every element.
  - *W0.* The dual of (X,m) is (X^∨,−m), with the same time.
  - *N0, W2, W3* are conditions on V alone.

  So the aether changes and the universe stays. The label is then visible to the aether, but no strand carries it or feels it. S0 is needed to exclude it.

## 3. The joint volume form

Given S0 and S1 the determinant of the strands with the charges they carry is neutral for every grading: this is `Axioms.determinant_neutral` in `MajoranaFromAxioms.lean`. Outside `def:standard-model`, for a flavoured universe without S1, it is still an assumption.

## 4. ν and ν̄

- *Right-handed:* no morphism, crossing, turn or grading tells ν^c from its dual. They are the same object, and its full turn is the identity.
- *Left-handed:* ℓ and ℓ^∨ carry opposite charges, so going around L tells them apart. This is before a Higgs value is chosen.
- *Observed:* what is called ν̄ differs from ν by the charged lepton made with it. For a Majorana neutrino these are the two spin states of one particle. The category has no points of space and no spin, so it cannot state that. The process that would show it is (ℓH)(ℓH) → ∅, seen as double beta decay without neutrinos.

## 5. The heavy scale M_R

The axioms do not fix it. The coefficient of νν → ∅ can be any element of R in any universe that satisfies them, and no axiom mentions it. For every Dirac mass and every light mass, both units, exactly one heavy mass satisfies M_R m = m_D². `prop:majorana-exponent-free` says the same for each power of q² − 1. S2 puts no condition on the three-by-three matrix of coefficients. A scale needs a further principle. The mass identity does not supply one: it gives the unknot the vacuum value in both framings.

## 6. The framed unknot (`def:neutrino-knot`)

- It does not describe the state ∅: there framing +1 and −1 agree.
- It fits one V strand, so it fits the doublet ℓ. But the electron is the other half of the same strand and has another word. So the word does not follow from S0 and S1. It stays a separate choice. (Row N5 of the named choices is now about the charged leptons only.)
- "The antineutrino is the mirror, framing −1" also needs the word to be read at 1/q. By W0 the dual keeps its time, so at the same q it has the same framing.

## 7. The definition (now `def:sm-neutrino`)

> **Neutrino.** Let C be the Standard Model.
> 1. The *right-handed neutrino*, written as a left-handed state, is the state at levels (0,0): the empty strand ∅.
> 2. The *lepton doublet* is the state at levels (3,1), ℓ = Λ³W ⊗ V ⊗ L^(3x+y). Three strands of W close up, so ℓ is one strand of V with charge −y.
> 3. Let H = V ⊗ L^y be the Higgs doublet. A *Higgs value* is a map h: ∅ → H in a larger category in which the charge of L is no longer kept. It gives the map p_h: ℓ = ℓ ⊗ ∅ → ℓ ⊗ H → ∅. The *left-handed neutrino* is the part of ℓ that p_h sees. The *left-handed electron* is the kernel of p_h.

**Why a Higgs value is needed.** V has only scalar endomorphisms, so in C every projection of ℓ is 0 or the identity when R has only the idempotents 0 and 1 (`idempotent_trivial`, `scalar_end_tensor`). The two halves are not told apart in C, and with an integer count of L it contains no Higgs value. The definition of p_h uses no letters or basis.

## Limits

- `Axioms` is stated before transcription and without the clause "every dualisable object lies in the sector of V, W, L". `prop:sm-no-hidden-label` is about that clause and has its own Lean statement, for any strands of label 0.
- The Higgs value and the two halves of ℓ live in a larger category that has no Lean model.
- `no_hidden_label` asks that equality of labels can be decided, so that no classical step enters. Classically every group of labels has this.
- That the Volume I axioms allow the hidden label is checked by hand only (section 2).
- The axioms are consistent in Lean: `axioms_hold` in `StandardModelOfDatum.lean` gives a model with V, W and L together.

Checked 2027-01-01 with Lean 4.35.0: the file and its whole local import cone compile, and both theorems use only `propext`, `Classical.choice` and `Quot.sound`.
