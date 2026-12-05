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
