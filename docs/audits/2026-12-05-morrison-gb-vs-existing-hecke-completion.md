# Morrison planar-algebra papers versus the Groebner–Shirshov Hecke machinery QOU already has

Date: 2026-12-05. Addendum to
[`2026-12-05-morrison-planar-algebra-groebner-assessment.md`](2026-12-05-morrison-planar-algebra-groebner-assessment.md)
(PR 12219) and
[`2026-12-05-morrison-four-more-g2-spider-thesis.md`](2026-12-05-morrison-four-more-g2-spider-thesis.md)
(PR 12223). Issue 12212.

## Answer in four lines

1. QOU already has Groebner–Shirshov (GS) Hecke completion in Lean, for every number of generators. The Morrison papers add no new GS content for Hecke or Temperley–Lieb (TL) normal forms.
2. The earlier PR 12219 wording ("Hecke has a known GS basis (reduced words), which could shrink word searches") is wrong in two ways. The defining relations are not a GS basis for n ≥ 4, and the dedup measurement (PR 12222) found no speed gain. This addendum replaces it.
3. The only place a Morrison-style rewriting argument would still be new is the web and spider systems (G2, sl_n for n ≥ 4). There confluence is unproved, and the sources say so (see below).
4. Scope: all of this is scope (a) bookkeeping about methods. Nothing here is an empirical input to a proof.

## What QOU already has (measured by reading the files, 2026-12-05)

Line and `sorry` counts are from `grep` on current main. Re-measure before quoting.

| Piece | Where | What it gives | Size / sorry |
|---|---|---|---|
| Diamond lemma, composition lemma, normal forms, quotient basis | `folio/unital-groebner-bases/lean/UGB/GrobnerShirshov/{DiamondLemma,CompositionLemma,NormalForms,Quotient,NormalFormBasisProof}.lean` | The general GS framework in Lean | `DiamondLemma` 1095 lines, 0 sorry |
| Quadratic rewriting systems | `QOU/GrobnerShirshov/QuadraticPBW.lean` | Quadratic PBW-type criterion | 279 lines, 0 sorry |
| Naive Hecke relations are not a GS basis for n = 4 | `QOU/GrobnerShirshov/HeckeGS.lean` | `NotAGSBasis.hecke_not_gs_basis_four`; S-polynomial σ₂σ₃σ₂σ₁ − σ₃σ₂σ₁σ₃ is a new critical pair; the old axiom was deleted | 901 lines, 1 sorry |
| Bokut–Shiao completion, all n | `QOU/GrobnerShirshov/HeckeCompletion.lean` | `heckeCompleted_isGrobnerShirshovBasis`: the rule family σᵢσᵢ₋₁⋯σⱼσᵢ → σᵢ₋₁σᵢσᵢ₋₁⋯σⱼ is a GS basis for every number of generators. The family carries no q | 18834 lines, 378 defs, 564 theorems, 2 sorry |
| H₃ is already GS | `QOU/GrobnerShirshov/HeckeGSThree.lean` | Defining relations suffice at n = 3; 6 normal forms, convention D degree-lex | 643 lines, 0 sorry |
| Chain element normal form | `QOU/GrobnerShirshov/HeckeChainNormalForm.lean`, `HeckeChainEveryPath.lean`, `HeckeReducedCost.lean` | The block-ordered chain element reduces by Hecke rules only, along every reduction path | 374, 334, 183 lines, 0 sorry |
| Refutations of false framework claims | `NormalFormExistsRefutation.lean`, `LocalConfluenceSupportRefutation.lean`, `LocalConfluenceRefutation.lean` | Coefficient and support pitfalls for UGB-style claims | 0 sorry |
| H₄ Wedderburn coordinates | `QOU/HeckeTemperleyLieb/HeckeH4WedderburnCoord.lean` (+ `HeckeH4WedderburnMul*.lean`) | 24×24 coordinate matrix for H₄(q) ≅ K×K×M₂×M₃×M₃ with product identities | 1546 lines, 2 sorry |
| Also present | `QSerre*`, `LiePBW`, `SplayPBW`, `UqSu2PBWCorollary`, `ElectricalTL` | U_q(sl₂) and related PBW / GS bases | not re-read here |

I read headers and statements, not every proof. The sorry counts are the ones I counted; the two in `HeckeCompletion` and the one in `HeckeGS` were not inspected for which claim they sit under.

## The speed question (PR 12222)

`computations/probes/hecke_nf_dedup/FINDINGS.md` measured how many distinct Hecke elements occur among words. Distinct elements are 19–34 % of words (n=3, L=5: 263 of 1365; n=5, L=4: 1143 of 4681), identical under the convention D two-row quotient. The preregistered prediction P1 (ratio ≥ 0.9) was wrong; the stop rule fired. Verdict: no-go for speed, since existing probes run in 0.6–5.5 s and the dedup key costs about as much as the test it saves. Revisit only for n ≥ 6 or word length ≥ 8. Cheaper alternatives are `reduce_free` and prefix-tree caching.

So "GS normal forms could shrink word searches" is not supported, and I withdraw it.

## Planar-algebra verdicts, relative to what exists

| Morrison source | Earlier verdict | Relative to QOU's existing GS Hecke work |
|---|---|---|
| 0909.4099 (jellyfish evaluation) | plausible for termination only | Termination argument (measure Σ 4^d) is new method, but the target algebra is not Hecke/TL. No overlap, no saving. |
| 1208.3637 (jellyfish relations) | plausible, marginal | Same. Linear algebra on Jones quadratic tangles, not rewriting. |
| 1003.0022 (HOMFLYPT-type skein) | skein half easy | The TL/Hecke skein side is already covered by the completed GS basis. Its z is q − q⁻¹, not the Markov weight z_D. |
| 0907.0256 (G2 spider) | plausible, not shorter | Web basis as normal form is the one genuinely new GS target. Confluence rests on Euler-measure induction plus a computer base case. Not in the corpus. |
| 0704.1503 (thesis), 1210.6437 | no for n ≥ 4 | Sources say no rewriting system is known. Affirmed later by Cautis–Kamnitzer–Morrison. |
| 1302.5148 | no | States that unsupervised GB algorithms cannot draw the needed conclusions. |
| 1310.8566, 1406.2389, 1509.00038 | no | Odometer enumeration, not rewriting. |
| 1002.0168 | plausible | Elimination ideals; unrelated to Hecke completion. |
| 0701339, 1108.5386, 1404.3955, 1606.07165, 1808.05060 | no | Unchanged. |

Net: for TL and Hecke, QOU is ahead of these papers as a formal GS treatment. The one open GS-flavoured target is a confluent rewriting system for the G2 or sl_n (n ≥ 4) webs, which the literature itself lists as unavailable or unproved. I did not attempt it.

## What this does not claim

- It does not claim the 2 `sorry`s in `HeckeCompletion` are harmless; that needs a separate read.
- It does not claim the G2 web system cannot be made confluent, only that no source here provides it.
- No comparison of proof length was done against QOU's Lean; the "shorter?" column remains a statement about the papers' own arguments.

## Open items

- Decide whether a G2 web normal-form class (class only, no instance) is worth stating in Lean. Owner's call.
- The S5 thread still owns the reading of 1004.0665 and 1710.07362.
