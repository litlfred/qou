# The ruled ¹⁴C braid word, and why its closure cannot carry the isobar colour

Date: 2026-12-03. Thread "Find ruled ¹⁴C braid word". Lean:
[`QOU/Nuclear/RuledAtomWord14C.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/RuledAtomWord14C.lean)
(lean-direct exit 0, sorry-free; `#print axioms` at most `[propext, Classical.choice, Quot.sound]`).
Probe: [`computations/probes/ruled_atom_word_14c/`](../../computations/probes/ruled_atom_word_14c/)
(preregistration committed first; integers only; 5/5 checks). No measured value enters.

## 1. The word

Nothing new is chosen. With `V(s) = σ_s σ_{s+1}⁻¹`:

| piece | word | source |
|---|---|---|
| nucleon block k (strands 3k..3k+2) | `V(3k)³` (Borromean) | γγ nucleon word; p and n share it (`BetaDecayFoldingWord`) |
| bond k–k+1 | `V(3k+2)³` | ruled bond letter (owner card 2026-11-25; row 2026-11-27) |
| layout | contiguous blocks, chain of A − 1 bonds | `GammaGammaLinearLayout` |

¹⁴C: **β(¹⁴C) = ∏_{k=0}^{13} V(3k)³ · ∏_{k=0}^{12} V(3k+2)³**, 42 strands, 27 cubes,
162 crossings. The bond cubes have disjoint supports, so their order is immaterial.

## 2. Its closure (Lean, `decide +kernel`; probe agrees)

- Writhe 0. The permutation is the identity, so the closure has **42 components**, one per strand.
- Every pair of strands crosses with signed total 0: **all 861 pairwise linking numbers are 0**
  (68 pairs actually cross).
- Not computed: the link type beyond this (e.g. whether the closure is split).

## 3. The colour rule: a no-go

The word does not read the proton number: ¹⁴C, ¹⁴N and ¹⁴O have the **same** word
(`isobar_words_eq`). So for any rule `f` sending a braid word (or its closure) to a colour
N = 2T + 1, a central knot convolution operator acts by the same scalar on ¹⁴C and ¹⁴N
(`colourRule_isobar_eq`). Its contribution to ΔB(¹⁴N − ¹⁴C) is 0. This is scope (b): the
invariant is the Z-independence of the ruled word.

Three ways out, none derived:

| rule | separates the isobars? | status |
|---|---|---|
| N from the closure alone | no (this note) | excluded |
| N from flavour-labelled strands, T by H-var (PR #11063) | no: the ruled letter has w₁ > w₀, so T = A/2 = 7 for both | conditional on H-add, H-var |
| N = 2\|T_z\| + 1 from the labels | yes: T(¹⁴C) = 1, T(¹⁴N) = 0 | a choice (gap G5), not derived |

So the isobar colour must come from the flavour labels plus a principle that picks T from T_z.
The derived principle on record (H-var) picks the wrong T with the ruled bond, for the reason
PR #11078 gives: V(2)³ is an anti-exchange of order h³.

## 4. What would change this

- A ruled bond letter with w₀ > w₁ (physical exchange sign). Then H-var forces T = |T_z| by
  Lieb–Mattis on the chain, and N = 2|T_z| + 1 becomes derived, not chosen.
- Or a word whose crossings depend on flavour (a d-strand not equal to a u-strand as a braid).
  The current rulings say they are equal.
