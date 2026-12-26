# Preregistration: two untested ways to supply the proton constant (2026-12-26, bean qou-694w)

Written and committed before either script. Scope (a). Nothing is wired and no comparison with a measured mass is
made. Both items come from the list "What is not excluded" of audit 2026-12-26-proton-trace-class-no-go.
The law is `2 (v s tr_M(V³)/ħ² − 6)`, so a principle has to supply 6 (or 12), independent of `q`, and nothing on the muon
word `V²` or on the lepton words.

## Test A: Kirby colour for SU(N)

Zero-framed surgery on the Borromean rings gives the 3-torus, whose invariant is the number of colours
`C(k+N−1, N−1)` at level `k`. The figure-eight gives the torus bundle of monodromy trace 3, whose invariant is
`Tr(T³S)` up to a nonzero factor. For N ≥ 3 the square of `S` is charge conjugation, so both lifts, `S` and its complex
conjugate, are computed. `SU(2)` was done before and is the control: zero exactly when `k + 2 ≡ ±1 (mod 5)`.

- Range: `2 ≤ N ≤ 12` with at most 400 colours and `k ≤ 24`. Zero is decided exactly, not numerically.
- **Pass:** for a pair `(N, k)`, the muon invariant is zero in both lifts and the number of colours is 6 or 12. Every pair with 6 or 12 colours is
  reported, passing or not.
- **A pass is a derivation only if** the corpus fixes both `N` and `k` without the proton. N = 3 is the colour group. No level is fixed on
  main, so a pass at N = 3 would be a lead and not a result.
- Known by hand: the electron fails for every group. Zero-framed surgery on the Hopf link is the 3-sphere, whose
  invariant is not zero in any modular category. For N = 3 the only level with 6 or 12 colours is `k = 2` (6 colours).

## Test B: three strands of different colours

Three strands carrying the colours `a, b, c` in some order, summed over all orders. The space is the sum over orders of
`V ⊗ V' ⊗ V''`, and the trace is taken on the part of total charge `J`, with weight 1.

- Triples of dimensions `2 ≤ a ≤ b ≤ c ≤ 5`, every `J`. Equal colours are included as controls. Rational values of `s = q^{1/2}`.
- T1. Is the value on `V³` the same at every sample `q`? T2. Is the value zero on `V²`, e, μ and both tau words?
  T3. The value itself. **Pass:** T1, T2 and T3 equal to 6 or 12.
- A nonzero value or two unequal values disprove a claim; equality at sample points does not prove one. Any pass needs a proof.

**Expected by hand before the run, so a pass here is a check and not a discovery by computation.** For three
different colours, a word whose permutation is not the identity moves the orders around, so its trace is zero. `V²` is a
3-cycle and e, μ and both tau words are transpositions, so T2 should hold for every `q`. `V³` is a commutator of two full
twists, so where the channel `J` occurs once per order it acts as 1 and the value is `3! = 6`. I therefore expect a pass
for every triple of different colours in every channel of multiplicity one, and in particular in the singlet when it occurs.
Where the multiplicity is larger I expect the value to depend on `q`.

**What a pass would not show.** It would not select different colours or the channel, it would not give the factor 2, the minus sign, or a reason for
subtracting it from the pole term, and the pole term itself is still read with uncoloured strands. These are to be listed with the result.
