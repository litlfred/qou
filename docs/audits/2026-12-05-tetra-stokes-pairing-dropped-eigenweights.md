# Tetrahedral Stokes cell, dual pairing, and the eigen-weights the ruled trace drops (2026-12-05)

Probe `computations/probes/tetra_stokes_pairing/tetra_stokes_pairing_probe.py`, preregistration
`PREREGISTRATION.md` (committed before the run), output `probe.out.txt`. Exact `Fraction` arithmetic at the proton-pin
q0. Scope (a) diagnostic, except where a proved invariant is cited (then scope (b)). Nothing wired, no Derived or
Conditional row, no measured value in any statement.

## Literature first (already in the corpus; read, not re-derived)
Jones 1983 / Wenzl 1988: a Markov trace on H_n(q) factors through the Temperley–Lieb quotient exactly when it
vanishes on shapes with three or more rows. Ocneanu: tr_M = sum y_lambda chi_lambda, closed form in
`QOU/SchurWeyl/OcneanuWeight.lean`. Turaev–Viro / Kirillov–Reshetikhin: tetrahedron weights as q-6j symbols
(`2026-12-05-octahedral-turaev-viro-weight.md`). Non-abelian Stokes: Yekutieli (`2026-06-01-nonabelian-stokes-surface-boundary.md`).
Corpus: `2026-12-05-character-coverage-vs-accuracy-gaps.md` (row R3), `2026-12-05-strong-volume-deficit-map.md`,
`2026-12-05-binding-error-structure.md`.

## What the 32-state table does and does not carry
It is the quark-level character table of Lambda(V + W*). Binding is not computed from it
(`character-coverage-vs-accuracy-gaps` §3). The characters binding uses are those of S_{3A}, through the pairing
below. So a missing eigen-weight, if there is one, is in tr_M on S_{3A}, not in the 32 states.

## Results (probe, exact)
Shape census, n = 3A:

| A | n | shapes | classical Plancherel mass on >= 3 rows | shapes with y = 0 at z_D | Markov mass on >= 3 rows at z_D |
|---|---|---|---|---|---|
| 1 | 3 | 3 | 0.1667 | 1 | 0 |
| 2 | 6 | 11 | 0.8167 | 7 | 0 |
| 3 | 9 | 30 | 0.9866 | 25 | 0 |
| 4 | 12 | 77 | 0.99957 | 70 | 0 |

Normalisation sum f y = 1 holds exactly at z_D, z = q and z = 1 for every row (12 of 12 cells).

Colour-singlet channel. The SU(3) singlet in W^(x)3A is the rectangle (A,A,A). Its weight f*y:
**exactly 0 at z_D and at z = q for A = 1..4**; at the retired z = 1 it is nonzero but **negative**
(-0.01399, -0.000582, -0.000401, -0.000653), and the total Markov mass on >= 3 rows at z = 1 is negative
(-0.014, -0.267, -1.377, -5.479), so z = 1 is not a positive trace (not admissible; also retired by ruling).

Cell ladder (S4): at z_D and z = q the ratios are undefined (0 to 0). At z = 1 the three ratios squared over
rho^2 = [2][3]/[4] = 1.4893 are 0.00116, 0.320, 1.774: none within 1 % of the production ladder (prediction P4 held).
Comparisons made: 9 declared; 3 defined, 6 undefined. No comparison with the deficit factor was made.

Preregistered predictions P1, P2, P3, P4: all held.

## Reading, with its scope
1. (scope (b), proved invariant: three-row vanishing at z_D, Lean `ocneanuWeight_conventionD_eq_zero_of_three_rows`)
   The ruled pairing gives the colour singlet of every nucleus A >= 1 weight zero. The pairing sees only
   shapes with at most two rows, and those carry 0.04 % of the classical weight at n = 12. So the **missing
   eigen-weight is the colour-singlet rectangle (A,A,A)**: present as a state, absent from the trace.
2. (scope (a)) Production does not compute through this pairing for the strong term. Its cell weights are
   b_pair, b_pair*rho, b_pair*rho^2 times a combinatorial port cap min(1, 3/deg), which removes 3/4 of every bulk
   contact (strong-volume-deficit-map §2). So the colour singlet enters production by a count, not by a weight.
   That is the place where the pairing and the production differ, and it is the same factor 3/4 as the bulk
   a_v ratio region (0.63) and the uniform A >= 16 under-binding. This probe does not show that the cap IS the
   dropped weight. It shows the pairing supplies no weight there to replace it with.
3. (scope (a)) No positive Markov parameter in the probe's three values supplies a nonzero singlet weight:
   z_D and z = q give 0, z = 1 gives a negative value. The earlier result that positive Markov traces give
   tau(J) = 1 or at most y_D (`y3-markov-positivity-gap`) points the same way. A second pairing, not another z
   on H_n(q), is what a nonzero singlet weight would need.
4. The Q_beta excess and the isospin scale g are not touched: this probe has no weak or isospin channel.

## Not done (so nobody reads it as done)
The full tetrahedral Stokes walk was not carried out: the four face holonomies, six edge holonomies and the
ordered product around the cell, with the pairing applied at each level. Only the pairing side (shape census
and singlet weight) is exact here. Next steps, each separable: (i) a Hecke character check with an explicit
colour-singlet projector on S_{3A} to see what trace of it a non-TL pairing would carry; (ii) the q-6j weight of the
cell with colour labels, to compare with rho^2 without choosing; (iii) the Q_beta and g channels.

## Verification
`python3 -I computations/probes/tetra_stokes_pairing/tetra_stokes_pairing_probe.py` exits 0. No Lean changed, no
witness written, no content block changed, precision-gates not run (no mpmath in this container; probe uses Fraction only).
