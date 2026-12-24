# Mayer cut at b₃ and α_em loop order: what is now bounded

Date: 2026-12-04. Front D, red-team rows 19 and 22 (`docs/audits/2026-12-04-gg-red-team/F-gb-jet-truncation.md`).

## Literature first

- O. Penrose (1967), tree-graph identity for repulsive pair potentials: the connected-graph sum
  resums over spanning trees with factors `1 + g_e` on each tree's interval.
- Procacci–Yuhjtman, arXiv:1508.07379 (`library/arxiv-1508.07379v1`, bib `procacci2016mayer`):
  modern form of the bound; cited until now only by probes.
- Jansen–Kolesnikov (`library/s10955-022-02992-6/`): Ursell functions by the cluster property, as
  used in `UrsellPartitionFunctionB3`.
- Dyson (1949): the geometric chain of insertions, as used in `AlphaEmDysonChain`.

## Row 19: Mayer cut at b₃ (new Lean)

`lean/QOU/MassTheory/MayerPenroseFourSite.lean` (sorry-free, any ordered commutative ring).
The bond weights are fixed by the corpus: `μ_e ∈ (0, 1)`, the trace of the interface letter, so
the Mayer variable `g_e = μ_e − 1` is in the repulsive range where Penrose applies.

- Penrose identity at 3 and 4 sites, proved by `ring` after a generator found the partition of the
  38 connected graphs on 4 sites into 16 tree intervals.
- `phi4_mayer_bounds`: for bond factors in `[1 − γ, 1]`, `−16γ³ ≤ φᵀ₄ ≤ 0`.
- `b4corpus_abs_le`: the corpus's Boolean `b₄` satisfies `|b₄| ≤ 16γ³ + 3γ²`. The extra `3γ²` is the
  three perfect matchings, where the corpus's inclusion–exclusion differs from Ursell.

For `A ≤ 4` the 4-site term is the entire tail beyond `b₃`, so the cut is certified for the light
nuclei, with `γ = max_e (1 − μ_e)` and no bond value inside a proof. Open: Penrose for general `n`
(same scheme, more combinatorics) and which inversion the binding should use (Ursell or Boolean).

## Row 22: α_em loop order (already closed on main; the red-team row is stale)

`lean/QOU/Transcendental/StandardModel/AlphaEmDysonChain.lean` already proves, from the ruled step
`−h²` and the one-factor measure (Carl's tap 2026-11-28):

- `hasSum_formB_ladder`: the all-loop Form B ladder sums to `[2]_q μ₁ α / (1 + h²α)`;
- `ladder_truncation_remainder` (any field): the tail Form B drops is exactly
  `[2]_q μ₁ h⁴ α³ / (1 + h²α)`, about `5.9 × 10⁻¹¹` in `1/α` (≈ `4 × 10⁻⁴` ppb) at the proton pin.

So the Form B truncation error is known exactly and is below the L2 target (`0.0015` ppb). What is
left is a choice: keep the two-term ladder (the `PhotonDysonChain.insertion_sectors` field) or use
the all-loop sum that the rulings already determine. That is on a card for Carl. Form C changes the
two-loop coefficient only; no rule fixes its loops ≥ 3, so Form C has no tail bound yet.
