# Preregistration: is S_cell = hbar^2/q a Markov-trace weight of a vertex word? (2026-12-12, owner "try derive... trace")

Scope (a), Conditional, not wired. Not blind: S_cell = hbar^2/q and G3 (-e(1+e)^2 on the sign character) were found first.
Corpus first: convention D Markov trace, z_D = q^3/(q^2+1), y_(1^3) = 0 (`ConventionDAdmissibleRoots`, `ocneanuWeight_conventionD_eq_zero_of_three_rows`);
vertex words from the forces catalogue (PR 13815): photon/quark vertex s0 s1^-1, W s0^4. Literature: Jones/Ocneanu Markov trace on H_3(q).
Exact arithmetic (Fractions) at q = 9/4 and 7/3; H_3 irreps (1, 2, 1) built exactly, braid relation checked.

**T1 (setup).** Weights y solve tr(1)=1, tr(s1)=z_D, y_(111)=0; the third equation tr(s1 s2)=z_D^2 is a check. Prediction: it holds.
**T2 (named vertex words).** tr of s1, s1 s2^-1, s1^2, s1^4, s1 s2, s1 s2^-1 squared, and of -s(1+s)^2 (G3 element).
Prediction: none equals hbar^2/q at either q; the G3 element equals it only under the sign character, not under the Markov trace.
**T3 (word search).** All words of length <= 4 in s1^{+-1}, s2^{+-1}: count those with trace in {hbar^2/q, hbar^2, 1/q} times {1, z_D, z_D^2}.
Prediction: at most one or two hits, each a trivial rewrite of a single-generator word; so no vertex word singles out S_cell.
**T4 (all strands).** The words live on 3 strands (the all-strands rule); a 2-strand version is read from the same table by deleting s2.
Nothing wired. A hit would be reported as a Reading, with the search size.
