# Results: light quark ratios, quantum pressure, PMNS subgroup, θ₁₃, M_R

Preregistration: `2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md`. Bean `qou-osvc`.

## P1. PMNS residual subgroup from the colour/weak split (ran first)

Probe: `computations/standard_model/pmns_subgroup_from_colour_weak_split_probe.py`. Witness:
`pmns-subgroup-colour-weak-split.witness.json`. Exact sympy. The probe assumes the 5 = W ⊕ V
strand split (N34) and the generation group Stab(i) (N55).

| generation strand i | split-preserving part of Stab(i) | outcome |
|---|---|---|
| colour strand (i ∈ W) | Klein four ⟨(w w′), (v v′)⟩, three distinct characters | every Z₃ ⊂ Stab(i) gives **tri-bimaximal**; Z₄ gives bimaximal or one-angle-zero |
| weak strand (i ∈ V) | S₃, not a Klein group | no neutrino Klein group is forced; the route does not apply |

The decision rule asked whether the stabilisers come out as Z₃ plus a Klein group with distinct
characters, with the loci fixed by the corpus. The outcome is **partial, not derived**:

- **What the geometry fixes.** If the generation strand is a colour strand, the colour/weak split
  forces the neutrino Klein group. That removes the democratic pattern, because the normal Klein
  group is never the split stabiliser. It also makes the choice of Z₃ irrelevant, since every Z₃
  gives tri-bimaximal mixing.
- **What is still assumed.**
  (a) The generation strand lies in W. This is new: N55 currently says only "a point stabiliser".
  (b) The neutrino residual group is the split stabiliser. This is the residual-symmetry premise
  of the method.
  (c) G_e has order 3, not 4.
- **Consequence for N56.** It narrows from a choice among four patterns to the three premises
  (a)–(c). θ₁₃ = 0 still holds on this route, so N57 is untouched by P1.

No paper change has been made. Rewording N55 or N56 waits for an owner card.
