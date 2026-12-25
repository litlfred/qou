# Preregistration: does the Markov trace vanish on odd-H2 vertices?

Written before the trace probe runs. Follow-up to PREREGISTRATION.md (crossing compressions all nonzero).

**Trace.** Markov trace on H_n(q) (tr(1)=1, tr(a T_{n-1} b) = z tr(ab)), exact at q = 2, convention D: z = q^3/(q^2+1). Sanity check (must hold, else the trace is wrong): tr(e_(1^3)) = 0 (y_(1^3) = 0 under D).

**Tests** (slots A,B in {e_(3), e_(2,1)} on strands 1-3 / 4-6 of H_6, joining crossing T_3):
- T1: tr((A x B)) for the four pairs. Prediction: nonzero.
- T2: tr((A x B) T_3) for the four pairs. Prediction: nonzero for all, including the mixed pairs (odd in H2).

**Pass / fail.** A trace selection rule is supported only if both mixed values vanish while both unmixed values do not. Otherwise negative, scope (a): the Markov trace of slot projectors gives no Z2; the symmetry stays a premise.
