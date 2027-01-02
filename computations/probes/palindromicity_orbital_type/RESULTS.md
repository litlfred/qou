# Results — word-length histogram of the quotient atom, Z = 1..6

Run once on 2027-01-01, after the preregistration was pushed (commit
37fddb7a12). Producer `histogram_probe.py`, witness `histogram.witness.json`.
Exact integer Laurent polynomials; no floating point.

| Z | terms | lengths | histogram | palindrome | page's table |
|---|---|---|---|---|---|
| 1 | 2 | 0..1 | 1, 1 | yes | 0:1, 1:1 — yes |
| 2 | 2 | 1..2 | 1, 1 | yes | 1:1, 2:1 — yes |
| 3 | 6 | 1..4 | 1, 2, 2, 1 | yes | 1:1, 2:2, 3:2, 4:1 — yes |
| 4 | 6 | 3..6 | 1, 2, 2, 1 | yes | 3:1, 4:2, 5:2, 6:1 — yes |
| 5 | 24 | 3..9 | 1, 3, 5, 6, 5, 3, 1 | **yes** | 3:1, 4:3, 5:5, … — **no** |
| 6 | 24 | 6..12 | 1, 3, 5, 6, 5, 3, 1 | **yes** | 7:1, 8:3, 9:5, … — **no** |

## Reading against the preregistered rule

- The Z = 5 histogram is a palindrome. The shells session's report is
  reproduced by independent code. For this model and order the "only if" half
  of `conj:palindromicity-orbital-type` fails at Z = 5: a counterexample.
- Z = 6 is a palindrome as well.
- Rows Z = 1..4 agree with the page entry for entry. Row Z = 5 agrees with the
  page's three printed entries (3:1, 4:3, 5:5); the page truncates the row and
  says "no". Row Z = 6 has the page's counts 1, 3, 5 but starts at length 6
  here and at 7 on the page.

## What is and is not shown

- Shown: for the product order fixed in the preregistration, the histogram is
  a palindrome for every Z from 1 to 6.
- The three histograms that occur are the length distributions of the
  symmetric groups on 2, 3 and 4 points (1,1; 1,2,2,1; 1,3,5,6,5,3,1). That is
  what the shells session's factorisation `atom_even_odd` would give whenever
  every coefficient is nonzero, and such a distribution is always a palindrome.
  This remark is an observation on six cases; it is not proved here, and
  Z ≥ 7 was not run.
- Not shown: anything for another order of the factors. The page defines the
  order only through its helium case; one order was run and no search over
  orders was made.
- Term counts 2, 2, 6, 6, 24, 24 agree with the shells session's counts.
