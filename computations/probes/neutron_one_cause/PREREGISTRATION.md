# Preregistration: one cause for ([2]/2)⁶ (pass 8)

Written 2026-12-07, before any computation for this pass. The owner chose "look for one cause
first" after pass 7. Relative to the share ε_share = Tr_s/[2]³, the corrected cell is
ε_share·[2]⁶/24·q⁻²·E0.

## Candidates, fixed now

S1. Squared-dimension (Plancherel) weight: Σ_i m_i·qdim(V_i)² over the irreducibles of
    V^{⊗3} = V₃/₂ ⊕ 2V₁/₂, that is [4]² + 2[2]², over its classical value 4² + 2·2² = 24.
S2. Per-state rule on the doubled space. Apply the ruled per-state rule (quantum trace ÷
    classical dimension) once, on W ⊗ (V^{⊗3})*: the sector together with the conjugate of
    the 3 strands that V³ returns (the virtual pair of pass 4). Then
    qtr(x ⊗ 1) = Tr_s(x)·[2]³ and dim_cl = 3·2³ = 24, so the cell is Tr_s·[2]³/24.

## Tests

T1. S2 gives exactly ε_share·[2]⁶/24 with no extra constant. Predict: yes, by
    multiplicativity of the quantum trace.
T2. S1 differs from (Σ m_i d_i)² = [2]⁶. Predict: S1 is not [2]⁶, and it misses the target
    by more than 0.01 %. If S1 also lands within 0.01 %, the data cannot pick between S1 and S2.
T3. Classical value. Predict: S2 tends to 8/3 at q = 1, so the classical value is still 2.
T4. Corpus. Search for an existing β or mass trace taken over a doubled space
    (W ⊗ W*, End, tr(x†x)). Report what is found. If one exists, S2 is a reuse, not a new step.

## Verdict rule

S2 is a single cause only if T1 and T3 hold and T2 separates it from S1. Even then, the
choice of the doubled space is a modelling step. It stays conditional until the owner accepts it.
