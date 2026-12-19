# Findings: N26 length-6 census (scope (a))

Run: `python3 census.py` -> `census_out.txt`. Exact integers, no floating point.

- Calibration: (s1 s2^-1)^3 gives mu(123) = -1 in this Artin convention (P1 held: |mu| = 1).
- Of the 4^6 = 4096 words in s1^{+-1}, s2^{+-1}: 248 are pure with all pairwise linking 0; **exactly 4** have mu != 0.
- Those 4 are the chiral cubes (s1 s2^-1)^3 and (s1^-1 s2)^3 (mu = -1) and their s1<->s2 swaps (mu = +1). All others give 0. (P2 held, P4 held.)
- **P3 failed**: I predicted 16 words (a number I took from the ranking row's "16 zero-linking length-6 words"); the census finds 4 with mu != 0. The 16 in the row is not reproduced here. I did not find where it comes from; it may count something else (for example the 12 relator rotations of the Lean file are mu = 0 words, and 12 + 4 = 16), which would fit but is a guess.
- Sign: the sign of mu is convention-dependent (direction of the Artin action, orientation). This probe fixes one convention only; it does not check the sign of z/4 against the Lean Heisenberg state machine (`T2BorromeanHeisenbergMilnor`), so that part of the row stays open.
- Not done: Lean injectivity of gamma2/gamma3 on F2 (Witt rank 1). The census removes the "list of length-6 words" gap only as a finite check, not as a Lean theorem.
