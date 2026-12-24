# N-table: N18, N26, N32, N34 against today's tools (2026-12-20)

Owner, 2026-12-20 16:46Z: *"Wrap up and formalize what you can. Work untouched rows."* Tools tried on each row:
condition 3(b) (Noetherian vacuum algebra, fibre rank ≤ 2), condition 5 (two-strand chirality), generator
observability (clause 3 of the flavoured universe), the frame coaction, the jet order, and the dequantised
action (PR 16259). No measured value enters any statement below.

| row | result | Lean | proposed row change |
|---|---|---|---|
| N26 | **narrowed**: purity is forced by closability whenever a word joins unlike strands; with clause 3 (W not self-dual) every quark–antiquark word is pure, so the meson's even power σ₀^{2g} is derived | new `QOU/PreTranscription/T0LabelledClosurePurity.lean` | one sentence; still a choice for words on one repeated object (three quarks, the lepton ladder) and for the electron exception |
| N18 | **narrowed**: the electroweak-trace sub-clause ("the invariance is the undeformed adjoint action") is the definition's canonical post-transcription readout | on main: `SectorTracialStateUniqueness.tracial_state_eq`, `OpenStrandTraceUniqueness.diag_twisted_tracial_forces_scalar` | drop the sub-clause; N18 keeps only slot-level independence (the log-determinant premise) |
| N32 | **no narrowing**: the conditions are mirror-symmetric, so no condition picks how a CP image is read | on main: `T2ChiralLoopRoot`, `DeckInvolution.IsHecke.mir`, `.deck` | none, unless the owner adopts CPT mass equality as an axiom |
| N34 | **no narrowing** of existence: a second generator with a cubic volume form is new structure | — | none, unless the owner moves the volume form into the definition as the colour case of condition 5 |

## N26: closability forces purity on unlike strands

A braid β ∈ B_n with strands labelled X₁, …, Xₙ is a morphism X₁ ⊗ ⋯ ⊗ Xₙ → X_{π(1)} ⊗ ⋯ ⊗ X_{π(n)},
π its permutation. The closure is a categorical trace (`T0BraidClosureMarkov`), so it needs an endomorphism:
the labels must be carried to themselves. For simple labels, Schur's lemma makes every morphism between
non-isomorphic labels zero, so a mismatch cannot be repaired by an isomorphism.

- `perm_eq_one_of_injective_labels`: pairwise distinct labels carried to themselves ⇒ π = 1 (pure).
- `label_const_on_orbit`: each closure component (cycle of π) carries one label.
- `pure_iff_one_strand_per_component`: pure ⇔ every closure component has one strand. So N26's
  "one strand per constituent" is the link-level statement "one closure component per constituent",
  which is invariant under conjugation and Markov moves (owner ruling 2026-12-13, class not word).
- `two_strand_label_preserving_iff`: two unlike strands close under σ₀^m exactly when m is even.
- `const_labels_preserved`: with one repeated label nothing is forced (non-vacuity of the remaining case).

Consequence. A quark strand carries W ⊠ V and an antiquark strand its dual. Clause 3 gives
Hom(𝟙, W ⊗ W) = 0, so W ≇ W^∨, while V ≅ V^∨ (Λ²V ≅ 𝟙). So the two strands of a quark–antiquark word are
unlike, and the word must be pure: on two strands σ₀^{2g}, closure T(2, 2g). The meson's evenness is derived
from clause 3, not chosen.

What stays chosen in N26: words whose strands are one object (three quarks on W ⊠ V; the lepton ladder,
whose two strands are not shown to be unlike), the prescribed linking and non-splitness, and the electron
exception σ₀σ₁σ₀ (permutation a transposition, two strands in one component, allowed only between like strands).

## N18: the electroweak-trace sub-clause is the canonical readout

The N18 row ends: "What N18 assumes here is that the invariance is the undeformed adjoint action; the quantum
adjoint action would give the quantum trace." The pivotal element K acts on τ(V₁) as a module endomorphism,
a post-transcription operator. def:quantum-observable-universe (canonical two-layer readout) reads such
operators by the standard module trace, the unique normalised tracial functional:

- a tracial functional with τ(1) = 1 on n × n matrices, n a unit, is tr/n (`tracial_state_eq`), giving
  tr(K)/2 = [2]_q/2;
- the quantum alternative A ↦ tr(K A)/[2]_q is not tracial unless K is scalar, i.e. q² = 1
  (`diag_twisted_tracial_forces_scalar`), so it is not a readout of that layer.

What is left is already listed in the Scope of ident:electroweak-higgs-torus-link-triplet as a choice of
that selected formula: the tree normalises the V₁ factor and reads V₃, V₅, V₇ as closed loops. N18 then keeps
one premise, slot-level independence (= the log-determinant reading, owner card 2026-12-19).

## N32: mirror symmetry of the conditions (negative)

Every condition is unchanged under reversing the braiding and inverting the twist: 3(b) does not use the
braiding; the condition-5 scalar −s⁻¹ becomes −s with twist s⁻¹; the Hecke relation at q becomes the Hecke
relation at q⁻¹ (`DeckInvolution.IsHecke.mir`, `.deck`); the loop value d = q + q⁻¹ is mirror-invariant
and q is d plus a chirality bit (`T2ChiralLoopRoot`). So "read the CP image in the same model" and "read it
in the mirror model" are both definable from the conditions, and nothing in them picks one. N32 is the
choice of the second, equivalent to CPT mass equality (the row already says so). Retiring it needs an axiom
(CPT), not a derivation.

## N34: existence of the cubic volume form (negative)

Clause 4 is stated with w = τ(ε₃⁻¹), so it already presupposes the volume form. For a quadratic AS-regular
algebra of global dimension 3, the Koszul top W₃ = (R ⊗ W) ∩ (W ⊗ R) has rank one and is spanned by the
(twisted) superpotential (Dubois-Violette 2007; Bocklandt–Schedler–Wemyss 2010; Mori–Smith 2016): the volume
form is the Koszul top of the colour vacuum ring. This identifies the datum; it does not produce it. The
existence of a second generator with a cubic coform is new structure ("Nothing in the framework produces W",
flavoured-universe Scope). Retiring N34 means moving the volume form into the definition as the colour case of
condition 5, as was done for N46 with condition 3(b).

## Not done
- Lepton ladder: whether its two strands are unlike objects is not settled; if they are, its evenness is
  derived the same way.
- The superpotential identification for N34 is quoted from memory of Dubois-Violette 2007, Bocklandt–Schedler–Wemyss 2010 and Mori–Smith 2016; not re-read this session and not formalised.

## N34 follow-up: no ℤ/3 grading from three strands (negative)

The owner asked (17:46Z) for hints on W. One new idea was the order-3 element σ₀σ₁ of B₃ modulo the full twist
(B₃/⟨Δ²⟩ ≅ PSL(2,ℤ) ≅ ℤ/2 ∗ ℤ/3) as the source of the N-ality phase. It cannot grade the category generated by
V: if V has degree g in a grading group G, then Λ²V ≅ 𝟙 ⊂ V ⊗ V forces 2g = 0, so for G = ℤ/3 the grading is
trivial (the same computation as the central-phase paragraph of the flavoured universe, ω² = 1 on V). So the ℤ/3
of B₃ can name the phase that W must carry but cannot produce W. The remaining routes are the corpus's own
(bean qou-y7vg gerbe; octonions, imported).
