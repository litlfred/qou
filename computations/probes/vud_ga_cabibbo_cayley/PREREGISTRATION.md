# Preregistration: structure of conj:weak-axial-cabibbo-cayley (bean qou-wk5c)

Written 2026-12-18, before any run (SM-conditionals sibling S2, conditional A).

## Why

`conj:weak-axial-cabibbo-cayley` asserts two closed forms:
g_A^(0) = (5/3)[3]/[2]^2 and |V_ud|^2 : |V_us|^2 = [2]^2 : 4h^2 (h = q - 1/q).
The 2026-12-17 conditional-rows audit (row 729) found no derivation of the
depletion factor and no record of alternatives. This probe asks four exact,
symbolic questions. Nothing is fitted; no measured value is used until the
labelled comparison section C, which runs after S1-S4 and changes nothing.

## Structural questions (exact, sympy over Q(q))

S1. Markov-trace weights at the SU(2) specialisation (TL_n, tr normalised,
    tr(U_i) = 1/[2]): is 1 - [2]^-2 equal to tr(f_2) (Jones-Wenzl, 2 strands)
    and to tr(p_(3)) + tr(one minimal (2,1) idempotent) in TL_3? List every
    "depletion" a single Young block of H_2/H_3 at SU(2) could give
    (tr of each central idempotent, of each minimal idempotent, and 1 minus
    each), with its q = 1 value. Output: the census and whether (5/3)[3]/[2]^2
    is the unique member with a stated property (it will not be; the census
    records that the choice is a selection unless a rule picks it).
S2. No-go test: is 4h^2/[2]^2 (or |V_us|^2) a ratio tr(p)/tr(p') of Markov
    traces of nonzero idempotents in TL_n, n <= 4? Rule: any such ratio is a
    ratio of positive integers at q = 1, and 4h^2/[2]^2 vanishes at q = 1, so
    the expected answer is "no for all n"; the probe checks the q = 1 values and
    also finds the signed combination of TL_2 traces equal to h^2/[2]^2.
S3. q-free sum rule: eliminate q between the two clauses. Expected (derived by
    hand before the run): |V_ud|^2 (48 g_num - 55 g_den) = 5 g_den, i.e.
    5/|V_ud|^2 = 48 g_A^(0) - 55. Verify symbolically.
S4. Three generations: with A's weights and 3x3 unitarity, |V_ub|^2 = 0 and the
    Jarlskog quartet is real (J = 0). Verify on a symbolic unitary with
    V_13 = 0; check that V_cb, V_td are not forced to vanish.

## Comparison (labelled, after S1-S4; outside any proof)

C1. Insert PDG 2024 |V_ud| = 0.97373(31) into S3 and report the implied
    g_A^(0); insert FLAG 2024 g_A = 1.246(28) and PDG lambda = 1.2754(13)
    and report the implied |V_ud|. Report |V_us| at the proton pin
    q0 = 1.1099785827513808 against PDG 0.2243(8) and against the
    first-row deficit Delta_CKM = -0.0015..-0.0021 (Seng 2022).
C2. Report |V_ub| = 0 and J = 0 against PDG 2024 |V_ub| = 3.82e-3,
    J = 3.08e-5.

## Reading rule, fixed now

- S1: if more than one census member is "natural" (single block, positive
  trace), the depletion is recorded as a selection in the dossier.
- S2: a "no" for all n is recorded as a no-go: the Cabibbo channel weights
  are not a ratio of quantum dimensions or Markov weights.
- S3/S4: pass = identity holds in Q(q) (resp. Q-algebra), fail otherwise.
- C1/C2 are reported as numbers only and never feed back into S1-S4.
