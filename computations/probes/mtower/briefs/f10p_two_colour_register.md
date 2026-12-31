# F10p pre-registration: two-colour coloured Jones of the nucleon lift links (bean qou-mtrc)

Written 2026-12-31 before any run on new data. Session https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo.

## Why

F10n found no scalar recursion of order ≤ 8 for the one-colour sequence J_k of the lift words a–f (K = 450).
Each lift word closes to a link of two components: A (strand 0, one strand, hence an unknot) and B (strands 1, 2).
The q-holonomic object is the two-colour function J_{a,b} (Garoufalidis–Lê 2005); J_k is its diagonal, whose
recursion can be far larger than those of J_{a,b}.

## Literature (cited, not proved here)

- Garoufalidis, Lê, "The colored Jones function is q-holonomic", Geom. Topol. 9 (2005): J_{a,b} is q-holonomic
  in both colours.
- Kauffman, Lins, "Temperley–Lieb recoupling theory and invariants of 3-manifolds" (1994), Ch. 6–9: twist
  factors, theta, tetrahedron, 6j; the skein module of the solid torus has basis the coloured cores S_c.
- Consequence used as hypothesis H1 below: because A is an unknot, B lies in the solid torus S³ ∖ A and
  J_{a,b} = Σ_c β_c(b) · H(a, c), with H the Hopf pairing (a q-number in (a+1)(c+1)) and c ≤ 2b, c even.

## Engine

`f10p_two_colour_engine.py`: Kauffman–Lins recoupling on three strands with colours (a, b, b), exact in GF(P),
no floating point. Variable A with engine q = A⁻². Framing: each component's self-writhe is removed with the
curl factor ((−1)^k A^{k(k+2)}); mixed crossings carry no correction.

Validation, all required before any guess (a failure voids the run):
- V1 the two recoupling matrices are mutually inverse for every colour triple used;
- V2 the braid relation σ₀σ₁σ₀ = σ₁σ₀σ₁ holds on every space used;
- V3 on the diagonal a = b = k the value equals the F12f engine (`f12f_jones_modp.py`) at q = A⁻² up to the
  monomial ±A^e predicted from the two framing conventions, for all six lift words and k ≤ 8;
- V4 Hopf link (σ₀²σ₁) with colours (a, b): the known value (−1)^{a+b}[(a+1)(b+1)];
- V5 b = 0 gives the unknot value (−1)^a [a+1] for every lift word.

## What is computed and the acceptance rule

1. H1 test. For fixed b, the sequence a ↦ J_{a,b} (A's framing removed as above) is tested against the fixed
   constant-coefficient annihilator Π_{c} (E − A^{2(c+1)})(E − A^{−2(c+1)}), c = 0, 2, …, 2b. Nothing is fitted:
   the annihilator is fixed in advance. Verdict "H1 holds for b" only if it kills the sequence at every a tested
   (at least 20 values of a beyond the order).
2. β_c(b) mod P is then read off by an exact linear solve over-determined by ≥ 5 values of a.
3. Recursions for β_c(b) in b (z = A^{2b}... powers of A in b) at fixed c-offset, and in c at fixed b, are
   guessed with the F12f/F10n acceptance rule, unchanged: nullity 1, ≥ 10 held-out rows, and the same (r, D)
   at a second value of A. A guessed recursion is reported as a guess. If none is found the result is a lower
   bound in the F10n form.

No physical comparison is made. No measured value enters. Nothing is fitted or selected.

## Amendment 1 (2026-12-31, after validation and the first H1 run; before any recursion guess)

Two statements above were wrong as written. Both are corrected here, and what was actually run is recorded.

- V3. The relation between the two engines on the diagonal was not predicted in advance: my predicted monomial
  was wrong. The relation was then read off from the data and is the exact monomial
  F12f = (−1)^k A^{k(k+2)·wr} · (Kauffman–Lins bracket), the same for the six lift words and for the controls
  trefoil (wr 4) and T # T (wr 6), k ≤ 8. V3 is therefore a consistency check of that fixed form over
  8 words × 8 colours, not a blind prediction. The curl direction (the closure of a positive generator is a kink
  of value curl⁻¹) was fixed by V4 and V5, which are blind (known Hopf and unknot values).
- H1. The bound c ≤ 2b was wrong: B meets a spanning disc of A in W points, where W is the wrapping number of B
  in the solid torus S³ ∖ A, and W can exceed the braid index 2 of B. The corrected statement is c ≤ W·b,
  c ≡ W·b (mod 2). First run (`f10p_h1_beta_A3.out.txt`, W = 2): H1 holds for word a and fails for b–f. The
  fixed annihilators for W = 2, 3, 4 were then run for b = 1, 2, 3: W = 2 for a; W = 3 for c, d, e; W = 4 for b, f
  (W ≤ 4 because each word has at most 8 mixed crossings). No coefficient is fitted in this step: for each W
  the annihilator is fixed. From here on every β table solve is over-determined by 6 values of a, which
  re-tests H1 with the word's W at every b.

The recursion step (item 3) is unchanged, with z a power of A in b.

## Amendment 2 (2026-12-31, after the first recursion guesses; before the confirmation run below)

What was run that the register did not list, all exact and all exploratory (chosen after seeing data):

- Line recursions of β_c(b) (item 3, as registered), A = 3, b ≤ 60: found only for word c along the top lines
  (order 1, z-degree 4, 8, 12, 21 for c = W·b − 2j, j = 0..3; order 2 for j = 4); none of order ≤ 4 for a, d;
  none in the c direction or at fixed c. Not yet repeated at the second A.
- Change of basis to Habiro's (Newton) coefficients ω_n(b) (`f10p_habiro.py`), exact, nothing fitted.
  Word a: ω_n(b) at fixed n has order 1 in b, and the fixed-annihilator test T1 (`f10p_askey.py`) gives
  (−1)^b ω_n(b) [b−n]!/[b+n+1]! = a Laurent polynomial in A^{4b} of span [−n, n], n ≤ 18.
- T2 (`f10p_askey.py`), a three-term recursion in n with coefficients linear in A^{±4b}: FAILS for n ≥ 2.
  Negative result, kept.
- Double Newton coefficients C_{n,m} (`f10p_binewton.py`): support exactly n ≤ m ≤ 2n for word a, n ≤ 30.
- Bivariate guess (`f10p_biguess.py`), word a: one recursion with shifts
  S7 = {(0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,2)}, degree ≤ 7 in each of A^{4n}, A^{4m}, 218 monomials;
  nullity 1 with 625 spare rows at A = 3 and at A = 5, the same monomial support at both; none at degree 6.
  By the acceptance rule this is an accepted GUESS. It is not proved.

Confirmation, registered now and not yet run: word a at a third value A = 7 and with b ≤ 80 (the data above
stop at b = 60). Fixed in advance: the shift set S7, degree 7, and the 218-monomial support found above.
Pass: the system restricted to that support has nullity exactly 1 on the b ≤ 80 data at A = 7, and the full
degree-7 system on S7 also has nullity 1. Anything else is a failure of the guess and is reported as such.

The same pipeline is then applied to the other lift words (b, f with W = 4; c, d with W = 3), acceptance rule
unchanged (nullity 1, ≥ 10 spare rows, same shape at a second A). The shapes for those words are not known in
advance, so those are guesses in the same sense, not confirmations.

## Amendment 3 (2026-12-31, written while the A = 7 confirmation is still running)

Added step, conditional on the guessed bivariate recursion of word a (`f10p_diagonal.py`):

- C_{n,m} is generated for n ≤ K from rows n = 0, 1 by the recursion (solved for the (2,2) shift), and the
  one-colour sequence y_k = J_{k,k}/Δ_k² = Σ C_{n,m} h_n(X_k) h_m(X_k) is formed for k ≤ K. y_k is a function of
  z = A^{4k}.
- Checks that do not depend on the guess: the generated C equals the table for every (n, m) with m ≤ 60, and
  y_k equals the engine value for every k ≤ 60. First run (K = 300): both hold with zero mismatches.
- A recursion of y_k in k is then guessed with the F10n rule (nullity 1, ≥ 10 held-out rows, same (r, D) at a
  second A). Any recursion found this way is a guess resting on a guess, and is to be re-tested against the
  independent F10n engine values of J_k (k ≤ 450) before it is reported as accepted. First run (K = 300, order
  ≤ 8): none. A run with K = 2000, order ≤ 12 is started now.

## Results (2026-12-31)

- Confirmation of amendment 2: PASSES (`f10p_confirm_a_A7.out.txt`). Word a, A = 7, b ≤ 80: the full degree-7
  system on S7 has nullity 1 (1833 rows, 448 unknowns), its support equals the 218 monomials fixed in advance,
  and the system restricted to that support has nullity 1. The bivariate recursion of C_{n,m} for word a is an
  accepted, once-confirmed GUESS. It is not proved.
- Second A for item 3: the β line results (`f10p_guess_beta_A3.out.txt`, `…A5.out.txt`) are identical at A = 3
  and A = 5, so the first-order top-line recursions of word c (j = 0..3) and its order-2 one (j = 4) are accepted
  guesses; a and d have none of order ≤ 4 within b ≤ 60.
- Amendment 3, K = 2000 (`f10p_diagonal_a_A3_K2000.out.txt`): the generated C equals the table and y_k equals
  the engine for k ≤ 60 (zero mismatches); y_k has NO recursion of order ≤ 12 with (r+1)(D+1) ≤ K − r − 10,
  z = A^{4k}. This lower bound is conditional on the guessed bivariate recursion and was run at A = 3 only.
- Word f, bivariate: none in the boxes 2×2, 3×2, 2×3, 4×2 (degree ≤ 9–12, rows n ≤ 60), and none in the 3×3 box
  with degrees up to (8,8) on the full table (3032 rows). A nullity-7 hit at degree 9 on the rows n ≤ 60 only is
  NOT accepted (nullity ≠ 1, partial rows). Word b: search not finished. Words c, d (odd W): the double Newton
  step is not set up for odd W; not done.
- Word f, full table (3032 rows), box {0..3}², degree (9,9), 1600 unknowns (`f10p_bisearch_f_full99.out.txt`):
  the solution space has dimension 7 at A = 3 and at A = 5; it is empty at (9,8) and (8,9). So recursions for
  word f exist in that box with 1432 spare rows, but the registered rule asks for nullity 1, so no single
  recursion is accepted. Open: a minimal generator (smaller shift set or sparse support) of that 7-dimensional
  space.
- Word b (`f10p_bisearch_b_A3.out.txt`, A = 3, rows n ≤ 60): no bivariate recursion in the shift boxes 2×2
  (degree ≤ 12), 3×2 and 2×3 (≤ 10), 4×2, 3×3 and 2×4 (≤ 9), 4×3 and 4×4 (≤ 7). A lower bound only; the full
  n range and larger shapes were not run.
