# Preregistration: character splay of nucleon clusters in Temperley–Lieb (bean qou-splp, Probe B). Pushed before running.

Source: owner evening paste 2026-11-30, claim register row P12 (bean `qou-splp`): *Zelevinsky / Temperley–Lieb character splay of two nucleons [2,1]*[2,1] -> [4,2] + [3,3] in TL_6(q) and 4N -> [6,6] in TL_12.* Probe A (the formal-group splay) is on main; this file is Probe B only.

Scope: exploratory, exact, representation theory only. No binding value is computed and no measured value is read (binding work stays paused, see the bean). Nothing here enters a proof or a content block.

## What is computed

Over a field where TL_n(q) is semisimple (q generic, in particular the corpus pin, which is a real q > 1 and not a root of unity), the irreducible TL_n-modules are the two-row partitions of n. TL_n is the quotient of the Hecke algebra H_n by the two-sided ideal I_n of the blocks with three or more rows. So for modules M of TL_a and N of TL_b,

  TL_{a+b} ⊗_{TL_a ⊗ TL_b} (M ⊠ N) = (H_{a+b} ⊗_{H_a ⊗ H_b} (M ⊠ N)) / I_{a+b}·(…),

the two-row isotypic part of the Hecke induction product. By Tits deformation the Hecke induction multiplicities are the Littlewood–Richardson coefficients. So the splay of k three-strand nucleons [2,1] is the two-row part of s_{21}^k.

Two independent routes, which must agree:

- R1. Full Littlewood–Richardson at k = 2 (planned: sympy Schur bialternants in 6 variables; see the amendment below), then keep the parts with at most two rows. For k = 4 only R2 is run (the two-variable map is a ring homomorphism).
- R2. Two variables: s_{a,b}(x1, x2) = (x1 x2)^b h_{a-b}(x1, x2); multiply and decompose by leading monomial (exact integers), k = 2 and 4.

## Controls (a failure stops the run)

- C1. R1 dimension count at k = 2: Σ c_λ f^λ over all λ equals C(6,3)·(f^{21})² = 80.
- C2. R1 and R2 agree on the two-row part at k = 2.

## Predictions (committed before running, by hand)

- P1 (two nucleons, TL_6). s_{21}² = s_{42} + s_{411} + s_{33} + 2 s_{321} + s_{3111} + s_{222} + s_{2211}. Two-row part: **[4,2] + [3,3], each with multiplicity one.** The paste's claim holds exactly.
- P2 (four nucleons, TL_12). In two variables s_{21} = x1x2·s_1, so s_{21}^4 = (x1x2)^4 (s_4 + 3 s_{31} + 2 s_{22}) = **s_{8,4} + 3 s_{7,5} + 2 s_{6,6}.** The paste's "4N -> [6,6]" holds as a component, **with multiplicity two, and it is not the only component**; [6,6] is the unique component with spin zero (equal rows), occurring twice, matching the two spin-zero channels of (spin ½)^⊗4.
- P3. At a root of unity the TL algebra is not semisimple and these multiplicities become composition-factor counts; this probe does not compute that case and claims nothing about it.

## Amendment (2026-12-20, before any result was read)

The 6-variable bialternant route for R1 did not finish in two minutes (sympy determinants) and was stopped with no output. R1 is computed instead as an S_6 character inner product (Frobenius reciprocity with Murnaghan–Nakayama characters, exact integers), which is still independent of R2. Controls and predictions are unchanged.
