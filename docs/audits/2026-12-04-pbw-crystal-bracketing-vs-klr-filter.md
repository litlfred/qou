# PBW crystals by bracketing, and what they can and cannot do for the KLR filter

Date: 2026-12-04. Thread: "Simplify the KLR filter with PBW crystals" (Carl's request to
dispatch siblings on the 13-paper intake, PR #11376).

## Question

Can the Salisbury–Schultze–Tingley (SST) bracketing rule for crystal operators on PBW data replace
the canonical-basis computation in `computations/klr_canonical_basis_filter.py`, for types `A₂`
and `B₃`, by a closed form that is faster and exact? Check agreement with the current filter before
switching anything.

## Short answer

1. **The bracketing rule itself is confirmed exactly.** For the simply braided words of SST §5
   (`iA`, `iBC`), the closed-form bracketing rules agree with Lusztig's braid-move construction of
   `B(∞)` on every Lusztig datum tested, in types `A₂, A₃, A₄, B₂, B₃, B₄`. They are 3× (A₂) to
   about 60× (B₃) faster than the braid-move route, and integer-exact.
2. **It cannot replace the filter's computation, because the two compute different things.** The
   filter does not compute a canonical basis. It sorts `B₃` braid words (3-strand braid group) by
   their image in the Hecke algebra `H₃` of `S₃` (Weyl group of `A₂`), evaluated numerically at
   `q₀` and rounded to 8 decimals. The bracketing rule acts on `B(∞)` of `U_q⁻(𝔤)`, whose elements
   are Kostant partitions, not braid words. There is no map from braid words to `B(∞)` that
   respects the filter's equivalence, so there is nothing for the rule to replace.
3. **An exact and faster fingerprint for the filter does exist, and it agrees.** The image of a word
   in `H₃` over `ℤ[q, q⁻¹]` in the `T_w` basis is a complete invariant of the generic Hecke image.
   It gives **the identical partition** of the filter's words for `L_max = 6, 8, 10` (1,432,
   13,088 and 118,056 words; 552, 2,556 and 11,006 classes; same cemetery kills), with integer
   arithmetic only and 2–3× faster. Nothing has been switched.

## Where the bracketing rule does belong (not done here)

The KLR side of the story is the KLR algebra `R(β)` itself: its simple modules are indexed by
`B(∞)` (Khovanov–Lauda, Lauda–Vazirani), and for a convex order they are indexed by Kostant
partitions through cuspidal decompositions (Kleshchev–Ram; McNamara). Tingley–Webster (SST ref.
[21]) identify the resulting crystal with Lusztig's PBW crystal. So the bracketing rule is the fast
`fᵢ` on **KLR simple modules**. A future filter that enumerates KLR simples of weight `β` (rather
than braid words) could use `BracketingA` / `BracketingB` directly. The bridge from those to the
finite Hecke algebras `H_n` is Brundan–Kleshchev (cyclotomic KLR ≅ blocks of `H_n`), which is the
conditional class `CrystalGraphRealization` in the paper; it is not used here.

## What was computed

All three modules use exact arithmetic (integers, or sympy rational functions in an indeterminate
`q`). No numeric `q`, no measured value, no fitting.

### `computations/pbw_crystal_bracketing.py` (witness `pbw-crystal-bracketing.witness.json`)

- **Reference (R).** Lusztig data on any reduced word; `fᵢ` by braid moves to a word starting with
  `i`, `+1` on the first coordinate (SST Prop. 2.14(i)), and back. Moves: `A₂` (SST Lemma 2.16),
  `B₂` (SST Lemma 2.17 = Berenstein–Zelevinsky Thm 3.1, inverse by exact table per weight).
- **Bracketing (B).** SST §5.1 (type `A_n`, word `iA`) and §5.3 (type `B_n`, word `iBC`), one pass
  over a bracket string.
- **Checks.** (1) B = R on every `(i, c)` in a weight box (570, 3,528, 4,716, 2,326, 9,267 and
  5,072 pairs for `A₂…A₄`, `B₂…B₄`). (2) Every braid path between two reduced words gives the same
  map (up to 85,050 checks in `A₄`). (3) The crystal is `B(∞)`: the Kashiwara–Saito star conditions
  (SST Prop. 2.2) hold, and `{b : ε*ᵢ(b) ≤ λᵢ}` has `dim V(λ)` elements (Weyl dimension formula) for
  every `λ` with `|λ| ≤ 3`, e.g. `B₃`: 7, 8, 21; `B₄`: 9, 16, 36, 84. (4) For `A₂` the weight
  multiplicities of these truncations equal the SSYT crystal in `computations/crystal_basis.py`.

One correction found on the way: `ε*ᵢ` must be read from a word ending in `i* = −w₀(i)`, not in `i`
(`β_N = −w₀ α_{i_N}`). In type `A` this is `n + 1 − i`.

### `computations/pbw_a2_transition_q0.py` (witness `pbw-a2-transition-q0.witness.json`)

The `A₂` case of Saito's theorem (SST Thm 2.12) and of Kuniba–Okado–Yamada's γ = Φ at `q = 0`,
by direct computation in `U_q⁻(sl₃)`. With root vectors `Z = F₂F₁ − qF₁F₂` (word 121) and
`Y = F₁F₂ − qF₂F₁` (word 212) and divided powers, the change of basis on every weight
`xα₁ + yα₂`, `x, y ≤ 6` (140 basis vectors):

- has all entries in `A = ℚ[q]_(q)`;
- is a signed permutation matrix at `q = 0`;
- and that permutation is exactly the combinatorial `R`, `(a,b,c) ↦ (b+c−m, m, a+b−m)`.

Example, weight `α₁ + α₂`: rows `F₂F₁, Y`, columns `Z, F₁F₂`: `[[1, q], [−q, 1 − q²]]`,
determinant 1, identity at `q = 0`. The three other `q^{±1}` choices for the two root vectors fail
the lattice test, so among those four the normalisation is forced.

### `computations/hecke_h3_exact_fingerprint.py` (witness `hecke-h3-exact-fingerprint.witness.json`)

Exact `T_w`-basis image in `H₃(ℤ[q^{±1}])` with the filter's normalisation
`T_i² = (q − q⁻¹)T_i + 1`. Compared partition-for-partition with
`r5_full_canonical_knot_solver.chi_fingerprint`:

| `L_max` | words | classes (current) | classes (exact) | same partition | same cemetery kills |
|---|---|---|---|---|---|
| 6 | 1,432 | 552 | 552 | yes | yes (56) |
| 8 | 13,088 | 2,556 | 2,556 | yes | yes (512) |
| 10 | 118,056 | 11,006 | 11,006 | yes | yes (2,828) |

Note: the filter's module docstring says the filter compresses 13,088 words at `L_max = 8` to 138
classes. With the enumeration and fingerprint in `r5_full_canonical_knot_solver.py` as they are now,
the count is 2,556 (both fingerprints). The 138 figure is stale or came from a different pruning;
the docstring has not been changed.

### Lean: `MathlibExt/CitedPBWCrystal.lean` (sorry-free, lean-direct verified)

| claim node | Lean | status |
|---|---|---|
| `arxiv-1606.01978v2#lemma:2.16` | `moveA2_involutive`, `moveA2_weight` | proved |
| `arxiv-1606.01978v2#lemma:2.17` | `moveB2_weight` | proved |
| `arxiv-1606.01978v2#lemma:4.19` | `lemma_4_19`, `lemma_4_19'` | proved |
| `arxiv-1606.01978v2#lemma:4.20` | `lemma_4_20` (for all integer data) | proved |
| `arxiv-1606.01978v2#theorem:4.5` | rank 2 = the two lemmas above | higher rank by computation only |
| `arxiv-1606.01978v2#theorem:2.12`, `#theorem:2.5` | — | not stated: `U_q`, `B(∞)` are not in Mathlib, and a named hypothesis about them would have no human semantic content (Lean ruling 2026-11-28) |

## Literature

- B. Salisbury, A. Schultze, P. Tingley, *Combinatorial descriptions of the crystal structure on
  certain PBW bases*, arXiv:1606.01978 (library `arxiv-1606.01978v2`): Def 4.1, Thm 4.5, Lemmas
  2.16–2.18, 4.19–4.21, §5.
- Y. Saito, *PBW basis of quantized universal enveloping algebras*, Publ. RIMS 30 (1994) (SST Thm
  2.12); *Quantized coordinate rings, PBW-type bases and q-boson algebras*, arXiv:1411.7824
  (uniform proof of γ = Φ).
- A. Kuniba, M. Okado, Y. Yamada, SIGMA 9 (2013) 049, arXiv:1302.6298 (γ = Φ).
- A. Berenstein, A. Zelevinsky, *Total positivity in Schubert varieties*, Comment. Math. Helv. 72
  (1997), Thm 3.1 (the `B₂` transition).
- P. Tingley, B. Webster, *Mirković–Vilonen polytopes and KLR algebras*, Compos. Math. 152 (2016)
  (PBW crystal = KLR crystal).
- M. Kashiwara, Y. Saito, *Geometric construction of crystal bases*, Duke 89 (1997) (the star
  characterisation used in check 3).

## Reproduce

```
cd computations
python3 pbw_crystal_bracketing.py --witness      # ~3 min
python3 pbw_a2_transition_q0.py 6 --witness       # ~45 s
python3 hecke_h3_exact_fingerprint.py 6 8 10 --witness   # ~35 s
scripts/lean-verify.sh folio/quantum-observable-universe/lean/MathlibExt/CitedPBWCrystal.lean
```
