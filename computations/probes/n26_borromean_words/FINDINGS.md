# Findings: N26 length-6 census (scope (a))

Run: `python3 census.py` -> `census_out.txt`. Exact integers, no floating point.

- Calibration: (s1 s2^-1)^3 gives mu(123) = -1 in this Artin convention (P1 held: |mu| = 1).
- Of the 4^6 = 4096 words in s1^{+-1}, s2^{+-1}: 248 are pure with all pairwise linking 0; **exactly 4** have mu != 0.
- Those 4 are the chiral cubes (s1 s2^-1)^3 and (s1^-1 s2)^3 (mu = -1) and their s1<->s2 swaps (mu = +1). All others give 0. (P2 held, P4 held.)
- **P3 failed**: I predicted 16 words (a number I took from the ranking row's "16 zero-linking length-6 words"); the census finds 4 with mu != 0. The 16 in the row is not reproduced here. I did not find where it comes from; it may count something else (for example the 12 relator rotations of the Lean file are mu = 0 words, and 12 + 4 = 16), which would fit but is a guess.
- Sign: the sign of mu is convention-dependent (direction of the Artin action, orientation). This probe fixes one convention only; it does not check the sign of z/4 against the Lean Heisenberg state machine (`T2BorromeanHeisenbergMilnor`), so that part of the row stays open.
- Not done: Lean injectivity of gamma2/gamma3 on F2 (Witt rank 1). The census removes the "list of length-6 words" gap only as a finite check, not as a Lean theorem.

## Extension to all strands (owner: "All of them", 2026-12-19)
`census_n.py` repeats the census on B_n for n = 3, 4, 5 (all generators s1..s_{n-1}, all triples i<j, k, exact integers). The first census already used all three strands of the Borromean system (B3); this adds extra strands, which a longer braid could use.
Not preregistered before running (extension added after the P1-P4 run); the prediction below is mine from the n=3 result and is recorded as made before the n=4,5 output was read: nonzero mu only on cubes of adjacent generators.
- n=3: 248 pure zero-linking words, 4 with mu != 0 (as before).
- n=4: 1172 / 8. n=5: 3416 / 12. That is 4(n-2) words, all |mu| = 1.
- Every hit is a chiral cube in two adjacent generators s_i, s_{i+1}, hitting only the adjacent triples {i,i+1,i+2}. No triple of non-adjacent strands gets mu != 0 at length 6.
- Still scope (a): length 6 only, B_n for n <= 5, one Artin convention.
