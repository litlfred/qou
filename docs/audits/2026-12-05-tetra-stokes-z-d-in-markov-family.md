# z_D inside the Geck-Lambropoulou Markov-trace family (2026-12-05)

Issue 12112; lead from PR 12197 audit C2 (`arxiv-0911.4494v2`, Def. markov-B, library `sec-002`). Preregistration committed first: `computations/probes/tetra_stokes_markov_family/PREREGISTRATION.md`. Exact rationals, proton-pin rational q, no float64. Nothing wired. Literature: the family is the Jones-Ocneanu trace (Jones 1987) as written in that paper; Geck-Lambropoulou for other types.

## Dictionary
Paper Hecke relation (s - q_h^{1/2})(s + q_h^{-1/2}) = 0; ours (s - q)(s + 1/q) = 0, so q_h = q^2. Their normalisation Tr_n(a) = c Tr_{n-1}(a) with c = (1 + q t)/(1 - q^2) on the lower algebra, so our normalised trace is tr_n = Tr_n / c^n and our Markov parameter is
  z(t) = -t / c = t (q^2 - 1)/(1 + q t).
This is a Moebius map, so every z is reached: t = z/(q^2 - 1 - q z). The family is the whole Ocneanu/Jones one-parameter family; "z_D lies in it" is automatic and says nothing by itself.

## Results (all exact)
* T3: z_D = q^3/(q^2+1) corresponds to t = -q^3 exactly.
* T4: y_(1^3) = 0 exactly at that z, and sum f y = 1 at n = 3 (y_(3) = 0.5054, y_(2,1) = 0.2473). The vanishing comes from the factor q^2 - 1 - q z = -1/(q^2+1) in t = z/(q^2-1-qz) together with the (1^3) hook factor q^4(q^2-1-qz) + q z = 0, so in the paper's variable the three-row weight vanishes at t = -q^3.
* T5: with the corrected exponent the inverse-crossing relation holds exactly: q^{-1}/c = z_D - (q - 1/q).
* T1 (a finding about the source): the paper's printed relation Tr_n(s_n^{-1} a) = q^{1/2} Tr_{n-1}(a) is inconsistent with its own Hecke relation and the other two relations. Consistency for every t needs q^{-1/2} (checked at five exact t values, including -q^3). With the printed exponent T5 fails. This looks like a typo in the printed formula; I did not see the arXiv source, so it is not established whether it is a typo in the paper or in the library ingest.
* y_(3), y_(2,1) were computed with the same y formula used elsewhere in the corpus (Ocneanu closed form), not an independent Lean artifact; the comparison to the sorry-free Lean weights was not made here.

## What it means for the bulk share (PR 12185)
In the paper's variables the lone-edge share, z, is -t/c with t = -q^3: the bulk edge factor is the Markov weight at the parameter t = -q^3. This adds an independent normalisation check on the dictionary but no new reason for the model to choose z_D (that is the owner's convention D ruling, recorded elsewhere). Scope (b) algebraic identities, no physical claim.

## Addendum: source check and selection rule (preregistration addendum 2, committed first)
* S1 held: the arXiv e-print source of v2 in the library (`library/arxiv-0911.4494v2/source/files/markov.tex`, lines 445-446 and 496) prints `q^{1/2}` for Tr_n(s_n^{-1} a). So the inconsistency is in the paper's v2 source, not the ingest. v1 and the published version were not checked (no network source here). It is a normalisation error in that source, not a different convention, because no choice of t makes the printed value consistent with the stated Hecke relation.
* Selection rule. Define z_N by q^{2N}(q^2-1-qz) + qz = 0, i.e. z_N = q^{2N-1}(q^2-1)/(q^{2N}-1). Then exactly: t_N = -q^{2N-1} (N = 1..4), z_1 = q, z_2 = z_D, and y_lambda(z_N) = 0 precisely for shapes with more than N rows (176 shape checks over all partitions of n = 1..7, zero mismatches; the preregistration said 164 from a miscount of 41 partitions, the true number is 44 per N). So the paper's parameter at convention D is the N = 2 member, the Jones / Temperley-Lieb (sl_2) point of the ladder t_N = -q^{2N-1}, and convention D is the statement "the trace factors through the two-row quotient". The corpus already proves the equivalence both ways (`markovWeights_eq_jones_of_threeRow_eq_zero` and `threeRow_eq_zero_of_jones_ocneanu`); this only re-expresses it in the paper's t. Why N = 2 and not N = 3 is the owner's convention D ruling, not something the relations force.
* Bibliography: the library entry for 0911.4494 has no key in `folio/references/` that I found (grep for the arXiv number returned none), so no bibliography note was added; the typo is recorded here.
