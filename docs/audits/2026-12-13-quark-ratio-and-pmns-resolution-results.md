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

## P2. θ₁₃ from the Hecke deformation

Probe: `computations/standard_model/pmns_theta13_hecke_deformation_probe.py`; witness
`pmns-theta13-hecke-deformation.witness.json`. Setup: the (3,1) representation of H₄(q) in Young's
orthogonal form; the neutrino Klein group from P1, lifted to the commuting pair (σ₁, σ₃); each
order-3 permutation lifted to T_w along its reduced word; proton-pinned q₀; 50 dps.

| Z₃ (fixed strand) | reduced word | reactor entry at q₀ |
|---|---|---|
| fixes 1 or 4 (two-letter words) | σ₂σ₃, σ₃σ₂, σ₁σ₂, σ₂σ₁ | 0 (below 10⁻¹⁰⁰) |
| fixes 3 or 2 (four-letter words) | e.g. σ₁σ₂σ₃σ₂ | 0.0025978, 0.0039381 |

**Verdict: no derived θ₁₃.** The deformation adds no parameter, but its output depends on which
Z₃ lift is used. Through the strand order of the Hecke lift, that is a choice. The preregistered
rule requires one knob-free value, so N57 stays a named choice. Scope (a): this deformation route
only.
*Comparison (boundary only, not used above):* PDG sin²θ₁₃ ≈ 0.0220. The nonzero values fall short
by a factor of about 6–8.

## P3. M_R from a frame-coaction reflection

Not posable. The corpus frame coaction δ_X : X → A ⊗ X (`dirac-operator-origin-remark`,
`pre-transcription-functor-boundary-spine`) maps each object to itself; its first-order part is
the connection. The only conjugation in the coordinate Hopf object is the antipode S, which relates
δ_X to δ_{X*}, and an antipode carries no scale. For the hypercharge-neutral ν_R (Y = 0, self-dual),
a Majorana-type pairing could sit in δ_{ν_R} composed with S. Its size would still need a grading,
which is the tower level k again. **k = 14 stays a choice.** Scope (a).

## Q1. Light quark ratio from CAL-3 plus chirality

With the corpus kaon/pion core m_K/m_π = √([3]_q[4]_q), the leading-order chiral relation
m_s/m̂ = 2(m_K/m_π)² − 1 becomes the closed form **m_s/m̂ = 2[3]_q[4]_q − 1**, which is 23 at
q = 1 and 24.0173 at q₀.
**Status: Selected**, because it inherits N40 (the (3,4) channel). It also uses leading-order
chiral perturbation theory, which is a literature identification (Weinberg 1977; Gasser–Leutwyler
1982).
*Comparison (boundary only):* Weinberg's leading-order value from physical meson masses is 25.9.
FLAG 2024 gives 27.42(12). The −12 % gap to FLAG is the expected size of NLO chiral corrections;
it is not a framework miss. m_u/m_d still needs the EM split ε_EM, a choice (Kaplan–Manohar), so it
is not derived.

## Q2. Quantum pressure

Not posable. No corpus block assigns quark flavours or generations to vertices of a tower
induction graph (searched `fluid-dynamics/`, `tower-quantum-pressure*`, `Gen1QuarkRays.lean`, which
maps quark labels into the Hopf cone, not into a tower graph). So no quantum-pressure value can be
read off for a quark without a choice made after the fact. Scope (a); nothing was fitted.

## Summary

| test | outcome | named choice after the test |
|---|---|---|
| P1 subgroup | partial: the colour/weak split forces the Klein group, and every Z₃ then gives TBM | N56 narrows to: generation strand in W; neutrino group = split stabiliser; G_e of order 3 |
| P2 θ₁₃ | no single value (0, 0.0026, 0.0039, by lift) | N57 stays |
| P3 M_R | not posable | k = 14 stays |
| Q1 m_s/m̂ | 2[3]_q[4]_q − 1 = 24.02, Selected via N40 | N40 |
| Q2 pressure | not posable | — |
