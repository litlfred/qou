# Preregistration: the weight of a junction between two blocks that share no vertex (2026-12-05)

Route 1 of 3 on the strong-volume deficit (audit `docs/audits/2026-12-05-strong-volume-deficit-map.md`,
issue #11836, beans `qou-h1e0`, `qou-brng`). Written and pushed **before** any value of the probe in
this directory is computed. No AME value is used anywhere in this probe. Nothing is wired.

## Literature (read first)

Hafstad and Teller (1938, `hafstad-teller1938`): binding of 4n nuclei beyond their alphas is a constant
per alpha-alpha contact. Wigner (1937, `wigner1937`): a nucleon saturates against the 3 partners of its
spin-isospin quartet. Brink (1966), Bloch-Brink-Margenau (alpha-cluster models): the alpha-alpha
interaction is short-range and weak because each alpha is a closed (SU(4) singlet) shell; the
interaction between two singlets is an exchange of two-body strength at second order. Corpus: the pair
bond of a nucleon pair is `b_pair = 2 M1(nucleon) - M1(two nucleons joined)`
(`tetrahedral_3d_simplicial_binding.py`, `eval_word_m1`, junction word `(s2 s3^-1)^3`).

## What is being derived

The corpus already defines, by the trace of a word, the weight of a junction between two **nucleon**
blocks. The open object is the same trace when the two blocks are larger and already bonded inside.
The exact word the 24-strand quartet-quartet junction needs is out of reach of the exact engine (spin
chain dimension about 2.7e6 per sector), so this probe measures the junction increment at the sizes
the engine reaches, and reports how it depends on block size:

    J(a,b) = M1(chain_a) + M1(chain_b) - M1(chain_{a+b})

where `chain_m` is m nucleon words V^3 on strands 3i..3i+2 joined in order by junction words
`(s_{3i+2} s_{3i+3}^-1)^3`, the Markov weight is `[j+1]_q` as in `b1_k2_markov`, q is the proton-pinned
q0, and arithmetic is Arb balls (exact, certified). Then `b = J(1,1) = b1_k2_markov`.
Sizes: J(1,1) (6 strands), J(1,2) (9), J(2,2) and J(1,3) (12).

## Predictions

- P1 (saturation). J(1,2) < J(1,1) and J(2,2) < J(1,2): a junction between already-bonded blocks is
  weaker than between free nucleons.
- P2 (target window). J(2,2)/J(1,1) lies in [0.25, 0.45], the neighbourhood of the 0.33 b_pair the
  audit measured against AME. This is checked, not fitted: the window was fixed here before the run.
- P3 (additivity null). If M1 were additive over disjoint junctions then J(a,b) = J(1,1) for all sizes.
  A violation of this is the result of interest, in either direction.
- P4 (scope). No claim is made that a 12-strand dimer-dimer junction equals the 24-strand
  quartet-quartet junction. A trend in block size is reported as a trend. A Conditional row requires a
  compiled Lean class with no instance; none is wired by this probe.

## Disclosure

The audit's measured w_x/b_pair = 0.328 is known to the author. The window in P2 is deliberately wide
and was chosen to contain it; a hit there does not by itself derive the weight, because the block
size at which the engine reaches is not the quartet. Selection of the block size by closeness to 0.33
is forbidden; all four sizes are reported.
