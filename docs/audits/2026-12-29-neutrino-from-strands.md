# The neutrino from three strands: its own antiparticle, and what stays open

Beans `qou-8are`, `qou-sm3a`. Lean: `QOU/StandardModel/NeutrinoFromStrands.lean`, no `sorry`. "S0", "S1", "S2" are the axioms of `def:standard-model`. No measured value is used. Pages (owner tap 2026-12-29 17:17Z): `def:sm-neutrino`, `prop:sm-neutrino-self-dual`, `prop:sm-no-hidden-label`, `rem:sm-neutrino-scope`; no axiom or named choice is changed.

## 1. The statement

**Right-handed neutrino.** By S1 it is the state at levels (0,0), Λ⁰W ⊗ Λ⁰V ⊗ L⁰ = ∅. So it is dual to itself, and every dual of it is isomorphic to it (`nuR_self_dual`). Its pair is ∅ and has a nonzero morphism to ∅ (`nuR_pair`). Every grading of the category is zero on it (`nuR_charge`). The full state (3,2) is ∅ as well, since 3x + 2y = 0 (`fullIso`). S0 is not used.

**Left-handed doublet.** ℓ = Λ³W ⊗ V ⊗ L^(3x+y), which is V ⊗ L^(−y), is *not* its own antiparticle (`doublet_pair_eq_zero`). The hypothesis there is that units of L are counted by an integer.

**Light neutrino.** With the Higgs doublet H = V ⊗ L^y there is an epimorphism ℓ ⊗ H → ∅ (`doublet_higgs_epi`), and its square (ℓH)(ℓH) → ∅, Weinberg's operator, is not zero (`weinberg_ne_zero`). So a Majorana mass for the light neutrino is allowed. It is there only if the coefficient is not zero.

**Allowed, present, how large.** The morphisms νν → ∅ are the scalars, each once, 0 included (`nuRTerms`, `nuR_coefficient`). With 0 the two halves join into a Dirac neutrino. The axioms decide "allowed" and nothing more.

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

## 3. The clause added to N34 (PR 20374)

The clause says that the joint volume form of V and W holds for strands with the charges they carry. Given S0 and S1 it is a theorem: the volume forms of V and W and 3x + 2y = 0 make the five strands neutral for every grading (`joint_neutral`). It is redundant inside `def:standard-model`. Outside that definition, for a flavoured universe without S1, it is still an assumption.

## 4. ν and ν̄

- *Right-handed:* no morphism, crossing, turn or grading tells ν^c from its dual. They are the same object, and its full turn is the identity (`nuR_twist`).
- *Left-handed:* ℓ and ℓ^∨ carry opposite charges, so going around L tells them apart. This is before a Higgs value is chosen.
- *Observed:* what is called ν̄ differs from ν by the charged lepton made with it. For a Majorana neutrino these are the two spin states of one particle. The category has no points of space and no spin, so it cannot state that. The process that would show it is (ℓH)(ℓH) → ∅, seen as double beta decay without neutrinos.

## 5. The heavy scale M_R

The axioms do not fix it. The coefficient of νν → ∅ can be any element of R in any universe that satisfies them, and no axiom mentions it. For every Dirac mass and every light mass, both units, exactly one heavy mass satisfies M_R m = m_D² (`light_mass_free`). S2 puts no condition on the three-by-three matrix of coefficients. A scale needs a further principle. The mass identity does not supply one: it gives the unknot the vacuum value in both framings.

## 6. The framed unknot (N5, `def:neutrino-knot`)

- It does not describe the state ∅: there framing +1 and −1 agree.
- It fits one V strand, so it fits the doublet ℓ. But the electron is the other half of the same strand and has another word. So the word does not follow from S0 and S1. It stays a separate choice, N5.
- "The antineutrino is the mirror, framing −1" also needs the convention N32 (read at 1/q). By W0 the dual keeps its time, so at the same q it has the same framing.

## 7. The definition (now `def:sm-neutrino`)

> **Neutrino.** Let C be the Standard Model.
> 1. The *right-handed neutrino*, written as a left-handed state, is the state at levels (0,0): the empty strand ∅.
> 2. The *lepton doublet* is the state at levels (3,1), ℓ = Λ³W ⊗ V ⊗ L^(3x+y). Three strands of W close up, so ℓ is one strand of V with charge −y.
> 3. Let H = V ⊗ L^y be the Higgs doublet. A *Higgs value* is a map h: ∅ → H in a larger category in which the charge of L is no longer kept. It gives the map p_h: ℓ = ℓ ⊗ ∅ → ℓ ⊗ H → ∅. The *left-handed neutrino* is the part of ℓ that p_h sees. The *left-handed electron* is the kernel of p_h.

**Why a Higgs value is needed.** V has only scalar endomorphisms, so in C every projection of ℓ is 0 or the identity when R has only the idempotents 0 and 1 (`idempotent_trivial`, `scalar_end_tensor`). The two halves are not told apart in C, and C itself contains no Higgs value (`no_higgs_value`). The definition of p_h uses no letters or basis.

## Limits

No Lean model has V, W and L together yet (open item in `qou-sm3a`), so S0 and S1 are not known in Lean to be consistent. The theorems take the consequences of S0 and S1 as hypotheses. The Lean file was compiled with its whole local import cone against Mathlib for Lean 4.35.
