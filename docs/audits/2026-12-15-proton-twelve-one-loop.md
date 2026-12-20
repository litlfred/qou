# The 12 is not the 1-loop invariant of the proton's 3-manifolds (2026-12-15)

Candidate B of the plan (`2026-12-15-proton-law-plan-of-attack.md`, PR #14717). Scope (a), negative. Nothing is wired and no number moves. Preregistration: [`PREREGISTRATION.md`](../../computations/probes/proton_twelve_one_loop/PREREGISTRATION.md), committed in eaef466f8 before the run.

## Literature first

The 1-loop invariant `τ_M = ±½ det(A Δ_{z''} + B Δ_z⁻¹) z^{f''} z''^{−f}` is from Dimofte–Garoufalidis (arXiv:1202.6268, Def. 1.2), with `τ_{4₁} = ±½√−3` (§3.1). The 1-loop conjecture is proved for fundamental shadow links, the Borromean rings included (pandey-wong-2023). The corpus already had the Borromean 1-loop term's ħ-derivative (zero), but not its value against the 12.

## Result ([`result.json`](../../computations/probes/proton_twelve_one_loop/result.json); exact sympy, shapes checked exactly against every gluing equation from SnapPy 3.3.2)

| manifold | role | shapes | \|τ\|² | \|τ\|⁻² | hit |
|---|---|---|---|---|---|
| `4₁` (m004) | gate | ζ₆ (2 tetrahedra) | 3/4 (gate passes) | 4/3 | no |
| `m203` = M_V | class 4[ζ] | ζ₆ (4) | 3 | 1/3 | no |
| Borromean (L6a4) | β_Bor closure | i-type (8) | 64 | 1/64 | no |

**Verdict.** No arm equals 12, so it is a miss under the preregistered rule. The 1-loop invariants are 3/4, 3 and 64, and none of them is 12 without an added factor. Adding one afterwards is excluded, because 12 has too many readings already: for example 16·(3/4) = 4·3 = 12 is exactly the kind of after-the-fact multiplier the rule forbids. By-product: |τ(m203)| = 2|τ(4₁)|, the same factor 2 as in the class (4[ζ] = 2·2[ζ]).

What is left of candidate B: the 2-loop and higher invariants `S_{M,n}` (n ≥ 2) of m203 and the Borromean complement. They are not computed here.
