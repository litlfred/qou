# M_tower F12m: the states on the K₀-valued mass, derived from the paper's categorical axioms (upstream)

2026-12-01. Owner, verbatim: *"push this viewpoint as far as poisisble (up and downstream ...
catefgridcal),... Scalar masses become states on that ring: "which trace" turns into "which state",
each forced by a named structural axiom: lean prove all assertions"*. The classification of all
traces is F12n's; this memo derives the states in use from the structures of `def:quantum-universe`
(transcription functor τ, Frobenius–Hopf aether A, balancing twist) and
`def:quantum-observable-universe` (rigidity, volume constraint).

Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/SuqStatesUpstream.lean`
(namespace `QOU.MTower.SuqStatesUpstream`), built on `SuqStates.lean` (F12l, PR #10635).
lean-direct `-DautoImplicit=false -s 65536` exit 0; `#print axioms`: propext, Classical.choice and
Quot.sound only; no sorry.

## Structure → state → status

| structure (paper axiom) | state on K₀ / trace | what forces it | status | Lean |
|---|---|---|---|---|
| any multiplicative state | φ[V_k] = [k+1]_δ, δ = φ[V₁] | Clebsch–Gordan + φ[V₀] = 1 | **proved**; and every δ occurs | `multiplicative_states_iff`, `chebyshev_multiplicative` |
| transcription functor τ (monoidal, `def:quantum-universe` item 3) | d_k = rank τ(V_k) = [k+1]_{d₁} | rank is additive and multiplicative | **proved** given d₀ = 1 and CG for ranks | `fibre_state_forced` |
| τ with rank τ(V₁) = 2 | classical dimension k + 1 | as above | **proved** given d₁ = 2 | `fibre_state_two` |
| volume constraint Λ²V ≅ 𝟙 (QOU axiom 5) | the Λ² summand of V₁⊗V₁ has value 1 | holds for **every** δ | **does not pin δ** at the level of states | `volume_summand_one` |
| volume constraint + classical exterior square of τ V | rank 2 | C(N,2) = 1 | **proved**, but the bridge is an extra premise | `classical_exterior_pins_two` (and `exteriorSquareDim_eq_one_iff`, `VolumeConstraintForcesFibreTwo.lean`) |
| pivotal structure (balancing twist + rigidity) | δ = tr K = q + q⁻¹ on ℂ², then the quantum dimension | pivotal element K = diag(q, q⁻¹) | **proved** on the 2-dim fundamental; the other pivotal structure −K gives −(q + q⁻¹) | `pivotal_trace_V1`, `pivotal_trace_V1_neg`, `qdim_bridge` |
| pivotal at q = 1 | classical dimension | tr K = 2 | **proved** | `pivotal_trace_V1_at_one` |
| mass trace = categorical trace of the fibre action on V^{⊗3} | Jones / z_D | row cap at N = 2 | **conditional** on `MassTraceIsFibreCategorical` and N = 2 (existing) | `markovWeights_eq_jones_of_volume_constraint` |
| symmetric Frobenius form (QUA axiom 3, QOU axiom 2) on H₂ | unital trace t(T) = z, Gram det 1 + (q − q⁻¹)z − z² | symmetry and non-degeneracy | **does not pick τ₀**: z = 0 (det 1) and z = z_D (det 21/25 at q = 2) both pass | `frobenius_gram_det_tau0`, `frobenius_axioms_admit_zD` |
| Frobenius form normalised t(T_w) = δ_{w,1} | τ₀ = Molien | {T_w}, {T_{w⁻¹}} dual bases | **proved** on H₂; the normalisation is the Molien ruling, not an axiom of the paper | `SuqStates.frobenius_h2_iff` |

## Findings

1. **The classical dimension is forced by the fibre functor only once rank τ(V₁) = 2 is known, and the
   volume constraint does not supply that at the level of states.** For every δ the multiplicative
   state gives the complement of V₂ in V₁ ⊗ V₁ the value δ² − [3]_δ = 1, so the categorical statement
   Λ²V ≅ 𝟙 is compatible with every fibre rank. The step N = 2 in `VolumeConstraintForcesFibreTwo.lean`
   reads axiom 5 through the classical exterior square of τ V (rank C(N,2)). That needs τ to send the
   q-exterior square to the classical Λ²(τ V), which is the bridge the caveat on
   `def:quantum-observable-universe` already records as unavailable. Literature context (not formalised
   here): Bichon (2003) gives monoidal equivalences between Rep O(SL_q(2)) and comodule categories of
   quantum groups of bilinear forms of every dimension n ≥ 2, i.e. fibre functors with rank τ(V₁) = n on
   the same category. The classification of these is F12n's.
   **Consequence:** dim τ(V₁) = 2 is a hypothesis, not a consequence of the stated axioms. This bears on
   F3c's Koide row (Q = 2/3 iff d² = 4, `koide_two_thirds_iff`) and on link 1 of the D-forcing chain.
2. **The pivotal state is derived from the pivotal element on the fundamental**, up to the sign torsor
   (±K). With rank 2 it gives the quantum dimension, hence the Markov weight [k+1]/[2]^k after
   normalisation. That this state is the MASS state still rests on the existing open premise
   `MassTraceIsFibreCategorical`.
3. **The Frobenius axioms do not single out τ₀.** On H₂ symmetry is automatic and non-degeneracy holds on
   an open set of z, including z_D. τ₀ is singled out by the normalisation t(T_w) = δ_{w,1}; in this
   corpus that is the Molien ruling (owner 2026-09-05, extended to the slot 2026-12-01). So the colour
   weight is ruled, not derived from the axioms of a quantum universe.

## Choices surfaced (reported, not adopted)

- The bridge "τ sends the q-exterior square to the classical exterior square of τ V" (or directly
  "rank τ(V₁) = 2") as an axiom. Not in the paper today.
- The normalisation t(T_w) = δ_{w,1} of the Frobenius form, i.e. the Molien ruling, as the source of τ₀.

No content block is changed by this memo.

## Ruling and placement (2026-12-01)

First owner card answer: "Named open premise (Rec.)". Superseded the same day: the owner ruled that
rank τ(V₁) = 2 is DERIVED from unitarity plus Bichon–De Rijdt–Vaes (F20, PR #10667). The paper block
is `prop:transcription-fibre-rank-two` (quantum-observable-universes, sec:aether-parameter, after
`su2-characters-and-quantum-dimension`, where q is introduced). Its hypothesis is the dagger
(unitarity) hypothesis of `lem:su2-emergence-dagger-unitarity`. Lean, ported from F20:
`n_le_sum_of_prod_one`, `even_of_neg_pow_pos`, `unitary_rank_two`, `q0_qtwo_lt_four`,
`classical_dim_of_unitary`. The BDV classification is cited (`bichon-de-rijdt-vaes2006`, added to
folio/references with its ORDER line), not formalised. Finding 1 above stands as stated for the
axioms without unitarity. Linked from `conj:koide-fibre-generation-weight` item 3 and
`rem:mass-roles-as-states`; the Koide Conditional rests only on the layering premise (the generation
weight is post-τ). Owner rule #10648.

Not linked, reported: `prop:spin-labels` asserts dim τ(V_j) = 2j + 1. With rank two now derived
from unitarity, it would cite this proposition plus the unitarity hypothesis; left to the owner.
