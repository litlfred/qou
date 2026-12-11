# The ruled γγ bond V(s)³ carries almost no binding in any chart (2026-11-30)

Epic `qou-mtwr`, front F2c, PR #10489. Producer
`computations/probes/mtower/f2c_gg_bond_links_probe.py` (output `.out.txt` beside it), branch
`claude/mtower-f2c_gg_bond_links`. Every number is mpmath at COMPUTE_DPS (70), convention D, proton
pin. Nothing was fitted, and AME was never used to select anything. Research record only: no
content block, ruling or producer changed.

## Inputs

- **Bond:** V(s)³ = (σ_s σ_{s+1}⁻¹)³ at s = 3j + 2. This is the cheapest passing pure-junction γγ
  word (owner card 1 of 2026-11-25; `computations/probes/gg_deuteron_bond/results.md`). By the
  2026-11-22 ruling a bond enters the newer nucleon.
- **Nucleons:**
  - cell P: the production p and n words of `atom_braid_word_3A`, sign-weighted lift;
  - cell G: the γγ nucleons V³ (p = n).
- **Colour engine:** F6b's U_q(sl₂) spin-k/2 quantum trace, both the link chart (framing-corrected)
  and the ribbon chart (blackboard framing).

## Mechanism

1. **Cut.** The shared strand s still cuts the word, so the closure is a connected sum along
   strand s of nucleon a with the new link (bond · b). Checked directly on H₆ at colour 1:
   deviation 3e-70.
2. **The bond links.** J_k(bond·Y)·[k+1] / (J_k(Y)·J_k(Borromean)) is 0.498, 0.344, 0.331 for
   Y = p at k = 1, 2, 3, not 1. All pairwise linking numbers are 0, because V³ is a pure
   Borromean braid. So the linking is triple linking of the shared strand with the newer nucleon.
3. **β ≈ [k+1].** The bond factor β_k(Y) = J_k(bond·Y)/J_k(Y) depends only on the newer nucleon:
   pp = np and pn = nn, exactly. It is close to [k+1]:

   | k | β (Y = p) | β (Y = n) | [k+1] |
   |---|---|---|---|
   | 1 | 2.01284 | 2.01161 | 2.01090 |
   | 2 | 3.09194 | 3.05605 | 3.04371 |
   | 3 | 4.48085 | 4.20768 | 4.10971 |

   A connected sum contributes 1/[k+1], so the γγ bond nearly cancels it, and the bonded nucleus
   is almost a split union. V³ has writhe 0, so the ribbon factor is the same (2.0130 and 2.0121
   at k = 1). Single-crossing bonds have β = aθ_k + b/θ_k instead: pp 1.232, nn 0.812, pn 1.022.

## Binding per nucleon, cell P, K = 1, 2, 3

| Chart | ²H | ⁴He | Single-crossing ²H, for contrast |
|---|---|---|---|
| link, free = split union | −0.0004, −0.0032, −0.0248 | −0.0018, −0.0163, −0.1328 | 0.686, 0.967, 1.278 |
| ribbon, Σf(1/r), whole nucleus | 0.190, 0.389, 0.484 | 0.215, 0.437, 0.536 | 0.167, 0.358, 0.453 |
| ribbon, Σf(r), whole nucleus | −0.473, −0.935, −3.175 | −2.319, −4.680, −12.60 | +0.448, +0.377, −1.993 |
| ribbon, piece by piece, f(1/r) | 7.0e-5, 0.0021, 0.0085 | 1.2e-4, 0.0029, 0.0105 | see note |

In the whole-nucleus ribbon rows, S_atom/A goes to 0 as A grows (¹²C about 1e-9). B/A is then
just the free nucleons' tower share, so those rows do not see the bond. Read only the
piece-by-piece row for the bond. It is exactly additive over bonds and small.

## Two structural facts found on the way

- **Non-extensivity (P5).** For split ²H (p and n on six strands, no bond),
  M(p ⊔ n) − M(p) − M(n) at K = 1 is:
  - −0.381 for f(1/r);
  - 0.443 for g(1/r);
  - 0.945 for f(r);
  - 1.768 for g(r);
  - 0 for h·ln J.

  Whole-nucleus f readings are not extensive. Their atom-term collapse is a failure of
  extensivity, not of orientation.
- **The definition is the link chart (P6).** def:mass-identity takes
  (1+q²)ⁿ q^(−n−2w) τ = [2]ⁿ q^(−2w) τ = θ₁^(−w) J^fr₁, with θ₁ = q². Measured: the definition's
  value equals the link-chart J₁ for p and n to 7e-71, and differs from the ribbon J^fr₁ (5.117 vs
  2.702 for p). So the definition removes the ribbon twist. The ribbon chart's framing is not the
  definition's framing.

## Note: the cut-normalisation convention

For single-crossing bonds the bond letter is its own piece, so there are two cuts. Which side
absorbs each 1/[k+1] is a convention the corpus leaves open. The pre-registered rule ("divide a
piece by [k+1] for each cut strand it shares with an earlier piece") also divides the newer
nucleon, so the single-crossing piece-by-piece column carries a nucleon renormalisation term. It
is recorded, not adjusted. The γγ column has only one cut per bond and is unaffected.

## Consistency with earlier results

The keV-scale γγ deuteron (+6.3 keV, −99.7 % against AME; `gg_deuteron_bond/results.md`) and the
production-block γγ chain (unbound by 3–4 keV; `QOU/Mass/LightNucleiGGChainSign.lean`) are the
k = 1 shadow of β₁ ≈ [2].

## Owner decisions taken (2026-11-30)

1. Pursue binding in the framed (ribbon) chart.
2. Revisit the orientation.
3. Apply f piece by piece.
4. Revisit the γγ bond rule.
5. Priority order "3 1 2": record (this note), then revisit the γγ rule, then the cut convention.
