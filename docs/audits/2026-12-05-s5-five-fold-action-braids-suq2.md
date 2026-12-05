# Where does a five-fold S₅ action show on braids and on SU_q(2)? Does S₅ averaging close gaps? (2026-12-05)

Owner prompts (2026-12-05): a five-fold / S₅ action should be visible on braids and on SU(2); "see if this can
help close gaps"; "SU_q(2) too"; "that should permute/average over representations?".
Builds on `2026-12-05-bring-a5-kernel-action.md`, `2026-12-05-generation-label-on-su2-bring-pair.md`,
`2026-12-04-bring-su2-weyl-deformation-duality.md`. Probe `computations/probes/s5_averaging/`
(exact integers and Fractions; Q(√5) as pairs; no float64). Nothing is wired.

## Literature (read first; cited from memory, not re-read this session)
- Schur–Weyl–Jimbo: (ℂ²)^{⊗n} = ⊕ V_λ ⊗ S^λ over partitions with **at most two rows**; U_q(sl₂) and the Hecke
  algebra H_n(q) are mutual centralisers. At q = e^{iπ/5} the Temperley–Lieb quotient gives Fibonacci
  ([2] = φ, [5] = 0).
- S₅ → A₅: exactly one S₅ irrep splits, (3,1,1) → 3 ⊕ 3′ (characters (1±√5)/2 on 5-cycles); the rest stay irreducible.
- Brieskorn–Slodowy, McKay (2I ↔ affine E₈; ℤ/5 ↔ A₄): already cited in the Weyl-deformation audit.

## Preregistration (before the run)
- **P1.** Only (3,1,1) splits on restriction S₅ → A₅. Negative if any other shape splits.
- **P2.** Shapes with ≤ 2 rows (the only ones SU_q(2) Schur–Weyl sees on 5 strands: (5),(4,1),(3,2), spins 5/2, 3/2, 1/2)
  are all A₅-irreducible. Negative if the splitting shape has ≤ 2 rows.
- **P3.** S₅-character of (3,1,1) on 5-cycles is rational (= 1) while its A₅ pieces are in ℚ(√5): S₅ averaging removes √5 there.
- **P4.** Galois-averaging (φ ↦ 1−φ) the Fibonacci quantum integers gives rational values ([2] ↦ 1/2).
- **Gap test (stated before running).** S₅ averaging "helps" a gap only if the gap quantity lives on the (3,1,1) block or
  on an A₅-only datum. Otherwise it is a no-op.

## Results (all passed; `s5_averaging_out.txt`)
| Item | Result |
|---|---|
| P1 | only (3,1,1) (dim 6) has restriction norm 2 |
| P2 | (5),(4,1),(3,2) dims 1,4,5, spins 5/2,3/2,1/2, all norm 1 |
| P3 | χ_(3,1,1)(5-cycle) = 1 |
| P4 | [2],[3] = φ → average 1/2; [1],[4] → 1; [5] = 0 |

## Reading
1. **Braid side.** The S₅ action is the quotient B₅ → S₅ (and S₅ acting on pure braids by conjugation). Any Markov
   trace is conjugation-invariant, so averaging a trace over S₅ is a no-op. The only place S₅ averaging does work is the
   A₅-only 2 ↔ 2′ / 3 ↔ 3′ swap (odd permutations realise the outer automorphism, √5 ↦ −√5).
2. **SU_q(2) side.** Schur–Weyl for spin-½ on 5 strands sees only ≤ 2-row shapes, and every one of them is A₅-irreducible.
   The √5-splitting block (3,1,1) has three rows and does not occur in SU_q(2). So the binary icosahedral doublet 2 / 2′
   of the Dirac-kernel audit does **not** come from tensor powers of the SU_q(2) fundamental on 5 strands; it needs
   SU_q(3)-type shapes or the curve geometry itself.
3. **Convention D closes the loop.** Under convention D the Ocneanu weight vanishes on every shape with ≥ 3 rows
   (`QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows`, sorry-free, cited not re-proved). On 5 strands the
   Markov-trace sector is therefore exactly the two-row sector, dimension² sum 42 of 120, and on that sector S₅ and A₅
   agree. Consequence: **the S₅-vs-A₅ distinction (the G2 "lift A₅ from fibre to base" question) is invisible to every
   convention-D trace.** It can only be tested on the (3,1,1) block, which D kills, or on geometry (Bring kernels).
4. **Fibonacci / Galois.** The Galois swap φ ↦ 1−φ on the root-of-unity quantum dimensions is the same √5 swap as the
   odd-permutation outer automorphism. Averaging over it gives rational values, but averaging a positive weight family
   with its Galois conjugate mixes Fibonacci with Yang–Lee (non-unitary), so it is not an admissible replacement for a
   unitary weight (cf. `2026-12-04-bring-degree-five-forcing.md`).

## Verdict on "does it help close gaps?"
Scope (a): **no gap closes by S₅ averaging.** For the convention-D trace sector it is provably a no-op (item 3). It does
show *why* the A₅/S₅ question (G2) cannot be settled from traces, which narrows where to look: the Bring kernel
geometry. No numbers move; no dashboard row; no Lean class compiled, so nothing is wired.
Not claimed: that k ↦ −k of the generation label equals the S₅/A₅ bit (open step in the A₅ kernel audit).

## Untested leads (named, not run)
- Whether SU_q(3) / three-row shapes at q a 10th root carry the 3 ⊕ 3′ with Fibonacci-type fusion (would need convention D relaxed).
- Averaging over words (needs the γγ/SDP outcome set, bean qou-ales), as in the braided-averaging audit.
