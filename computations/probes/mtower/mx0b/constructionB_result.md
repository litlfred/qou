# qou-mx0b Construction B result: the slot spectral functional on the contact graph

Asked by the M_tower lead (2026-12-01 02:53Z). Pre-registration
`constructionB_preregistration.md` (commit edef7cfec, before any computation). Lean
`QOU/MassTheory/MTower/ContactSpectralFunctional.lean`. Probe `constructionB_probe.py`
(mpmath, 60 digits), output `constructionB_probe.out.txt`.

`F(L) = Tr f(L) = h Σ_m ln det(1 + ε_m L)`, `ε_m = q^{−(2m+1)}`: the production slot function.
`L_{K_N} = (s + Nc)·1 − c·J`: grounded contact Laplacian of `N` nucleons in mutual contact
(complete graph, the max-contact graph for `N ≤ 4`). `B(G) = F(L_G) − Σ_v F(L_v)`.

## Verdicts

| Question | Verdict | Lean |
|---|---|---|
| Cluster-additive over unlinked pieces (`L_A ⊕ L_B`) and extensive | **Yes (DERIVED).** `det(1 + ε(A ⊕ D)) = det(1 + εA) det(1 + εD)` at every slot level. | `det_level_blockDiag` |
| Non-pairwise through the couplings | **Yes, with the wrong sign.** Per level `B(K_N) = (N−1) ln(1 + Nz)`, `z = εc/(1 + εs)`. The connected three-body part is `< 0` and the four-body part is `> 0`, at every scale. | `det_complete`, `det_level_complete`, `triangle_sub_pairwise_cutArg`, `four_body_pos_cutArg` (on cuts, `QOU.Core.ContactSpectralLogCuts`) |
| Can it give the light-nucleus ratios? | **REFUTED-(a), for every shunt `s` and bond `c`.** `B(K₃) < 3 B(K₂)` and `B(K₄) < 6 B(K₂)`, whereas AME gives `³H/²H = 3.813` and `⁴He/²H = 12.72`. No bond scale needs deriving: none can work. | `sum_triangle_sub_pairwise`, `sum_tetra_sub_pairwise` |

## Numbers at `q₀` (comparison only)

| `(s, c)` | `B(K₃)/B(K₂)` | `B(K₄)/B(K₂)` |
|---|---|---|
| `(m², 1)`, T's normalisation | 2.7011 | 4.9530 |
| `(2t, 1/t)`, `2t² = m²`, Kenyon strip weights (K4) | 2.4122 | 4.0995 |
| `(0, 1)`, ungrounded | 2.7001 | 4.9497 |
| AME | 3.8128 | 12.720 |

The ratios rise towards the pairwise values 3 and 6 as `c → 0` and fall as `c` grows
(scan in the output). Identifying the nucleon bond with the ladder bond is a choice; it does
not matter here, because the bound holds at every `(s, c)`.

## Why

`f` is strictly concave with `g(0) = 0`, so `g(Nc) < (N/2) g(2c)`: a concave spectral functional
saturates. Each added contact is worth less than an isolated pair. The data need a
super-pairwise (superadditive) excess: the triton binds 27% above three deuterons, and ⁴He
binds 112% above six. To reverse the sign under Construction B one would need a convex
functional, non-uniform weights, or contact edges that are not all equal. None of these is
in the corpus. The Schur-complement (star–mesh) channel exists, since `u₃ ≠ 0`, but it
subtracts.

## Not done

- Non-uniform bond weights (for example spin or isospin dependent) on `K₃`/`K₄`: they need an
  owner choice of weighting. The bound proof covers uniform weights only.
- `tsum` (infinite level sum) versions: the Lean statements are over any finite nonempty set
  of levels. The infinite sum inherits the strict inequality from the first level plus
  monotone limits. Argued, not formalised.

## Owner ruling (2026-12-01)

The owner answered the card with option 1 (verbatim *"A-E 1"*, relayed by the M_tower lead):
record Construction B as a **proved negative**. Concavity makes the functional sub-pairwise at
every bond scale, and no further variant is to be tried. See
`docs/coordination/owner-rulings.md`.
