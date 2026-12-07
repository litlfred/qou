# Extensivity of the isospin term from bond locality (2026-12-07)

Issue #12639, bean `qou-8d6i` (strategy Critique 1, lead L1). Scope (a): diagnostic, nothing is wired, and no
measured value enters any statement. Lean: `QOU/Nuclear/BondCountExtensivity.lean`, sorry-free, division-free over a commutative (ordered) ring, with axioms
propext, Classical.choice and Quot.sound only. Exact check: `computations/probes/bond_count_extensivity/`, whose
preregistration was committed before the run (56d193d7e).

## 1. Question

The full twist gives the content `C(λ) = A²/4 − A + T(T+1)`, which is `O(A²)`. The binding needs
`O(A) + O(T²/A)`. Today the `1/A` exists only as the class `ExtensivePairWeight`, which has no instance. Can
locality supply it?

## 2. Literature first

- **Frobenius ratio.** For a transposition `τ` and an irreducible `S^λ` of `S_A`, `χ^λ(τ)/f^λ = C(λ)/binom(A,2)`.
  Sources: Frobenius, *Über die Charaktere der symmetrischen Gruppe* (Sitzungsber. Berlin 1900); Ingram,
  *Some characters of the symmetric group*, Proc. AMS 1 (1950) 358–369. The ratio drives the random
  transposition walk in Diaconis–Shahshahani, Z. Wahrsch. 57 (1981) 159–179.
- **Hecke deformation.** `H_A(q)` is semisimple for generic `q`, and the eigenvalue multiplicities of `T_1` on
  each Specht module are those at `q = 1` (Tits deformation theorem). Sources: Geck–Pfeiffer, *Characters of
  Finite Coxeter Groups and Iwahori–Hecke Algebras* (2000) §7.4 and §8.1; Ram, *A Frobenius formula for the
  characters of the Hecke algebras*, Invent. Math. 106 (1991) 461–488. The Jimbo R-matrix realisation is from
  Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
- **Physics form of the same mechanism.** A short-range interaction makes the isospin potential energy
  `V₁ T(T+1)/A`, because a nucleon meets only the nucleons within range. See Bohr–Mottelson, *Nuclear Structure*
  Vol. I (1969) §2-1, and Wigner, Phys. Rev. 51 (1937) 106 (supermultiplet Casimir). In mean-field models the
  same rescaling of all-to-all couplings is the Kac normalisation (Kac, Uhlenbeck and Hemmer, J. Math. Phys. 4
  (1963) 216). This literature takes the `1/A` from finite range. Here the finite range is a hypothesis about
  bonds, not an input.
- **Corpus.** `QOU/Nuclear/IsospinTwistWrithe.lean` (2026-11-27) proves the multiplicative form: under the block
  log-determinant, the `T(T+1)` coefficient of a word is `e(w)/(N(N−1))`, where `e` is the writhe.
  `FilteredLocality.lean` and `ChainChartFactorisation.lean` (PRs #12607 and #12623) give a precision radius
  that does not depend on system size.

## 3. Result

| statement | Lean |
|---|---|
| A trace invariant under conjugation sends `Σ_{e∈E} g_e x g_e⁻¹` to `\|E\| τ(x)` | `sum_conj_trace` |
| Under the cited Frobenius ratio, the bond sum averages on `S^λ` to `\|E\|[(q−q⁻¹)/2 + (q+q⁻¹)/2 · C(λ)/binom(A,2)]` | `bond_average`, class `FrobeniusTwoRowRatio` (cited) |
| Bounded coordination `2\|E\| ≤ zA` gives `0 ≤ A·α(A) ≤ 2z` for the pair weight `α = 2\|E\|/(A(A−1))` | `bounded_of_coordination`, class `IsBondPairWeight` |
| Bonds of range at most `N` number at most `N·A`, so `z = 2N` | `card_rangePairs_le`, `boundedCoordination_of_range` |
| Blocks of at most `k` strands with all pairs inside each block give `2\|E\| ≤ (k−1)A`: deuteron pairs `z = 1`, α tetrahedra (`K₄`) `z = 3` | `blocks_bond_count`, `tetrahedron_bonds` |
| A tree (`A − 1` bonds) gives `A·α(A) = 2` exactly, for every `A ≥ 2` | `tree_weight` |
| `ExtensivePairWeight` implies the weaker `BoundedPairWeight` | `bounded_of_extensive` |
| **No-go:** the all-pairs weight `α ≡ 1` (the full twist) is not `BoundedPairWeight` | `allPairs_not_bounded` |

So a bond sum carries an `O(A)` bulk, `|E|(q−q⁻¹)/2 + (q+q⁻¹)|E|(A−4)/(4(A−1))`, and an isospin part
`(q+q⁻¹)|E| T(T+1)/(A(A−1))`, which is `O(T²/A)` once `|E| = O(A)`. Both parts are linear in `C(λ)` at every real
`q`: the trace of a single generator class has no `[2T+1]_q` and no `sinh` growth. The `sinh` growth in the
strategy file comes from additive sums of Jucys–Murphy elements, which are long words, not from bonds.

The exact check (`check.py`, `check.out`) confirms `bond_average` with no float arithmetic. It covers
`q = 11/10`, `A = 2 … 8`, every `T`, and path, ring, star and all-pairs bond sets: 92 sector checks, all exact. The
all-pairs control has `A·α = A`, which grows, as the no-go says.

## 4. What this settles and what it does not

- **Settled.** The `1/A` is not a normalisation put in by hand. It is `|E|/binom(A,2)`, the fraction of pairs
  that are bonded, and finite range makes that `O(1/A)`. It agrees with the writhe result:
  one bond is one letter of writhe.
- **`ExtensivePairWeight` as stated** (`A·α = c` exactly, for all `A ≥ 1`) holds for trees from `A = 2` on, and
  fails at `A = 1`, where a lone nucleon has no bond. A general bond graph gives `z/(A−1)` up to surface terms,
  not exactly `c/A`. `BoundedPairWeight` is the statement that bonds satisfy, and the downstream use needs only
  that.
- **Surface.** With `|E(A)| = zA/2 − s(A)` (bonds missing at the surface), `A·α(A) = (zA − 2s)/(A − 1)`. The
  isospin coefficient then carries a surface factor `1 − 2s/(zA)`. This is the same count as the
  contact-dependent bond budget of route A (owner ruling 2026-12-05). The shape of `s(A)` is not derived here.
- **Open: which word (gap G5).** That the nucleus energy is a bond sum, and how many bonds it has, is a reading.
  Filtered locality gives a finite radius, which supplies `boundedCoordination_of_range`, but the radius is set
  by colour truncation. The mass-tower thread notes it is slow at large `q`, ratio `1/(1+q⁻²)` per colour. The
  cut law for colour `k` through a cable idempotent `P` is proved in PR #12649 (`CableCut.lean`: `cable_cut`,
  `cable_chain`; head 8909c068, not yet merged). It is unconditional for colour 2. For `k ≥ 3` the only
  remaining input is that the q-symmetriser absorbs each cable generator. `LocalityRenewal` there makes the
  tail past radius `N` exactly `ρᴺ` times the same law.
- **Open: which functional.** `bond_average` is the per-state average over the multiplet, which is the canonical
  trace onto the centre. `IsospinTwistWrithe` uses the block log-determinant. Both give the same `|E|/binom(A,2)`
  count. Neither is shown to be the functional of the binding pipeline.

## 5. Surface bond deficit on the production FCC placement

Preregistration: `computations/probes/bond_count_extensivity/PREREGISTRATION-surface.md` (committed first, 72e8f8f5a).
Probe: `surface_bonds.py`; output in `surface_bonds.out`. This is pure counting of nearest-neighbour bonds among the
first `A` sites of `build_fcc_shell_ordering`, with `g_bond(A) = 2|E(A)|/(12A) = 1 − s(A)/(6A)`.

| A | 4 | 16 | 28 | 44 | 68 | 80 | 100 | 140 | 200 | 300 |
|---|---|---|---|---|---|---|---|---|---|---|
| \|E(A)\| | 6 | 48 | 96 | 162 | 282 | 330 | 426 | 624 | 921 | 1446 |
| g_bond | 0.250 | 0.500 | 0.571 | 0.614 | 0.691 | 0.688 | 0.710 | 0.743 | 0.768 | 0.803 |

- **S1, partly failed.** `0 < g_bond < 1` everywhere, but `g_bond` is not monotone on closures: 68 → 80 goes
  0.6912 → 0.6875.
- **S2, passed.** The slope of `ln(1 − g_bond)` against `ln A` over `20 ≤ A ≤ 300` is −0.318, close to −1/3. So
  the bond deficit is a surface term, `s(A) ∝ A^(2/3)`.
- **S3, passed.** `g_bond` lies below the continuum Law H factor of the sector-share thread at both quoted points:
  0.571 against 0.70 at A = 28, and 0.768 against 0.84 at A = 200. A lost surface bond removes the whole pair, while
  the density factor only thins it, so the bond count gives the stronger reduction. Neither factor is compared with
  data here.

## 6. Building blocks and confinement levels (owner questions, 2026-12-07 01:36Z and 01:38Z)

- **Blocks.** All-pairs inside blocks of bounded size is extensive (`blocks_bond_count`). The confinement
  filtration uses only Hecke blocks `λ ⊢ k` with `k ≤ k_max(K, q)` (`def:confinement-level`). If `k_max` stays bounded
  as `A` grows, it supplies bounded coordination. That is not proved; it is gap G5.
- **Gröbner–Shirshov.** The normal form is non-local, but the Markov trace is local
  (`trace-locality-gs-non-locality`). `bond_average` uses only the trace. The confinement level is read off the
  normal form, so the level itself is not local.
- **Energy by level.** By definition, a lower level means a lower energy. With `E(λ, q) = |d_q(λ) − 1|/[k]_q!` (q-hook
  dimension, symmetric q-integers, q = 11/10, exact fractions), the cheapest non-trivial block of `H_k` has energy
  0.165 at k = 3, 0.042 at k = 4, 0.0051 at k = 6 and 1.4·10⁻⁶ at k = 10. It falls with `k`, so this energy does not
  suppress large blocks, and the `A² → A` fall-off is the bond count, not an energy drop. This reading of `d_q`
  may differ from the corpus convention.

## 7. Does k_max stay bounded on the ruled nucleus word? (owner card 2026-12-07 06:47Z, "Do all of these")

Preregistration: `computations/probes/bond_count_extensivity/PREREGISTRATION-kmax.md` (committed first, 845abedfc).
Probe: `kmax_ruled_word.py`; output in `kmax_ruled_word.out`. The reading of `k_max` is the parabolic support: the
largest connected block of simple reflections used by the Hecke expansion of the word. The word is the ruled
nucleus word of `RuledAtomWord14C.lean` (nucleon cubes `V(3k)³`, bond cubes `V(3k+2)³`, `n = 3A`). The arithmetic is
exact: residues mod `2³¹ − 1` at `q = 11`, cross-checked over `Q` at `q = 11/10` for `A ≤ 2`.

| A | n | letters | Hecke terms | k_par |
|---|---|---|---|---|
| 1 | 3 | 18 | 5 | 3 |
| 2 | 6 | 54 | 85 | 6 |
| 3 | 9 | 90 | 1445 | 9 |

- **K1, passed:** a single nucleon needs blocks of size 3.
- **K2, passed for A ≤ 3:** `k_par = 3A`, so `k_max` grows with `A`. For this word, the confinement truncation
  does not bound how many strands an operator couples, and it does not supply bounded coordination. Only `A ≤ 3`
  is computed; there is no proof for general `A`.
- **K3, failed:** the Demazure product of the letters does not appear in the expansion. Its coefficient cancels,
  because `T_s⁻¹ = T_s − (q − q⁻¹)` cancels the `(q − q⁻¹)` from a repeated letter. So the general mechanism
  proposed in the preregistration is wrong, even though K2 holds where it was computed.

**What does bound the ruled word.** Its bond structure: `A` nucleon blocks joined in a chain by `A − 1` bond cubes.
That is a tree of blocks, so `tree_weight` gives `A·α(A) = 2` exactly. The mass-tower cut law (`chain_tr`,
`ChainChartFactorisation.lean`) makes `ln tr` additive over the `A` blocks and `A − 1` interfaces. So the
locality of this word is in its cut structure (bonds), not in its confinement level. That the isospin energy
reads this bond structure is still gap G5. `colourRule_isobar_eq` shows that the closure alone cannot do it.

## 8. The deuteron (light-band finding, `2026-12-07-light-band-shell-probe.md`)

That audit finds that ²H carries 11.0 of the 13.0-point light-band rise. The cause is the ladder's odd-odd step
`d/2 ∝ 1/A`, evaluated at `A = 2`. Under the bond reading, a deuteron is one block of `k = 2` with one bond, so
`z = 1`. `bond_average` makes its isospin part proportional to `T(T+1)`, and that is exactly zero on the `T = 0`
ground state, for every `A`. So the bond reading has no odd-odd step at `N = Z`, and nothing of the size of the
ladder's +23 MeV shift arises from the symmetry term. This is a structural statement, not a fit. The odd-odd step
itself is a pairing-type effect and is outside this file.
