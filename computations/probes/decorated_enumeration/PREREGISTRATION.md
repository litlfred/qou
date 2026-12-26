# Preregistration: decorated finite enumeration at D = 4 against the 27 SM rows

Written and committed before the probe runs (thread "Enumerate SM terms from vertex graph", PR 14078, issue 14053).

## Question

Given (P1)–(P5) below, does a mechanical enumeration of all Lorentz-scalar, gauge-invariant monomials of mass dimension at most 4 reproduce exactly the 27 operator rows of the SM-36 synopsis (rows 1–27, `QouOperatorClass` in `StandardModel/StandardModelCompletenessAndObstructions.lean`, where they are declared by hand)?

## Premises (each a named choice or an open premise, none derived here)

- **P1, matter (N35/N36, N37 sign, `window_complete`).** One generation of left-handed Weyl fields = Λ^even(colour ⊕ weak*), colour of dimension 3 and weak of dimension 2, a colour strands and b weak strands, hypercharge Y = b/2 − a/3. This gives Q (3,2,1/6), u^c (3̄,1,−2/3), d^c (3̄,1,1/3), L (1,2,−1/2), e^c (1,1,1), ν^c (1,1,0).
- **P2, gauge group.** SU(3) × SU(2) × U(1)_Y, with the colour determinant (ε tensor) invariant (N34, Λ³ colour ≅ 1).
- **P3, scalar.** One scalar doublet H on one weak strand, Λ¹ weak*, (1,2,+1/2). This is the "single doublet" premise of rows 21–23; it is not forced by P1 (H is in the odd part).
- **P4, PowerCountingCut, D = 4.** Dimensions: fermion 3/2, H 1, field strength 2, derivative 1.
- **P5, bookkeeping.** Lorentz scalars only; an operator and its hermitian conjugate count once; total derivatives dropped (one IBP relation per vector with one fewer derivative); no equations of motion (kinetic terms kept). Repeated fields are symmetrised (bosons) or antisymmetrised (fermions) over the full Lorentz × gauge state.

## Method

Invariants are counted exactly with the Weyl-group formula n₀ = Σ_w ε(w) m(ρ − wρ) on weight multisets of SU(2)_L × SU(2)_R (Lorentz) × SU(3) × SU(2), with total hypercharge zero. Classes: all multisets of building blocks (ψ, ψ†, H, H†, F_L, F_R per group, derivatives distributed over fields) with dimension ≤ 4.

## Row map (fixed now)

- F_L² + F_R² per group → rows 1–3; F_L² − F_R² for SU(3) → row 4.
- ψ†Dψ per field → rows 5–10; its gauge-current pieces, one per (field, group) under which the field is charged → rows 11–20.
- H†D²H → 21; H†H → 22; (H†H)² → 23.
- Q u^c H, Q d^c H†, L e^c H† → 24–26; L ν^c H and ν^c ν^c → 27.

## Pass criterion and predictions

- **Pass:** every one of the 27 rows is produced (0 misses).
- **Predicted extras (written now):** the constant (dimension 0); θ terms F_L² − F_R² for SU(2) and U(1). In the SM these are dropped for reasons outside the enumeration: the constant is not a vertex, the U(1) θ is a total derivative with no topological charge on R⁴, the SU(2) θ can be rotated away using the B+L anomaly. Any other extra is a finding.
- **What it does not test:** that braid relations or Hecke structure select these rows. If the run passes, the selection comes from P1–P5 (the labels and the cut), and the braid relations play no role at D = 4. That is reported either way.
