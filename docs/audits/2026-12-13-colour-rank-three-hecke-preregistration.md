# Colour rank three from Hecke symmetry: preregistration (2026-12-13)

Gap D. Question: is the rank three of the colour fundamental `W`
(named choice N34) derived, over `R[q]` with no `½` and no `ℂ`, from keeping
the third `q`-antisymmetriser `Y₃ ≠ 0` while `Y₄ = 0` in `H₄(q)`? Or is it a
named choice?

Written before any Lean was run.

## Literature first (all four read from arXiv this session, not from the review)

| Source | What it actually says (checked) |
|---|---|
| Phùng Hồ Hải, math/0305115, §1 | Defines an **even Hecke symmetry of rank r** by `Y_{r+1} = 0`, `Y_r ≠ 0`, and states (citing Gurevich) that then `Y_r` has rank 1. The rank `r` is a property of the chosen `R`; nothing selects a value. §1 also records Gurevich's result that **every vector space of dimension ≥ 2 carries an even Hecke symmetry of rank 2**, so the Hecke rank and the dimension of `V` are different numbers. Hecke relation written `(R + 1)(R − q) = 0`. Works over an algebraically closed field of characteristic zero. |
| Gurevich–Saponov, 1211.5506, §2 (the review says "Gurevich–Pyatov–Saponov"; Pyatov is a co-author of their earlier GPS1, not of this paper) | Bi-rank `(m|n)` = degrees of numerator and denominator of the series `P₋(t) = Σ dim Λᵏ tᵏ`; even means `(m|0)`. For generic `q`, `P₊(t) P₋(−t) = 1` (Koszul, from Gurevich). For skew-invertible `R`, `P₋` factors into `(1 + t)` and `(1 + ct + t²)` with `c ≥ 2` (real negative roots, Edrei), so its coefficients strictly increase to the middle (Prop. 3, the mountain property). §2 does not state `V* ≅ Λ²V`; that duality is the standard consequence of `Λ³ ≅ 𝟙` and is not attributed to this paper here. |
| Banica–Vergnioux, math/0611232 | Prop. 2.1: polynomial growth of a discrete quantum group implies amenability (via the Kesten criterion of Banica [2]). Thm 2.1: duals of compact Lie groups grow like `k^{dim G}`. The quantum Gromov statement is a conjecture. Nothing about Hecke rank. |
| Kyed, 0704.1582 | A compact quantum group is coamenable iff its corepresentation ring (fusion algebra with its dimension function) is amenable (Thm 3.3, Def. 3.1). Setting: C*-algebraic, Haar state. |

Combined reading (mine, not any one paper's): for a Hecke symmetry of rank `m`
the fusion rules are those of `GL(m)` (Hải §1: Littlewood–Richardson
multiplicities, independent of `R`). With Kyed plus the Hiai–Izumi/Kesten
criterion, coamenability makes the dimension function the amenable one, which
gives `dim V = m`. This needs a C*-form (unitarity, Haar state), which is
outside the ring-first setting, and the Hiai–Izumi step is not in the two
papers the review cites.

## What the corpus already has

- N34 (`intro-named-choices.md`): `Λ³W ≅ 𝟙` is an **axiom datum**; the text
  says the volume form "fixes the rank of `W` at three, since `C(k,3) = 1`
  exactly when `k = 3`". That count is the classical dimension of `Λ³` of a
  `k`-dimensional space.
- N46 and `FibreRankGrowth.lean` (2026-12-07): for the weak doublet `V`, the
  axioms admit fibre functors of every rank `n ≥ 2` (Bichon); polynomial growth
  of the fibre ranks gives `n = 2`, sorry-free over `ℤ`.
- The 2026-12-06 audit found the same classical-only count, `C(n,2)`, in the
  rank-two argument for `V`.

## Hypotheses to test (each will be reported, positive or negative)

H1. **Hecke version of the `C(k,3)` count.** For an even, skew-invertible
Hecke symmetry, `dim Λ³ = 1` holds exactly when the Hecke rank is 3. Route:
GS Prop. 3 (mountain) plus palindromy. Expect: true, as a statement about the
Hecke rank `m`, not about `dim W`.

H2. **The fibre dimension of `W` is not fixed by the volume form.** With Hecke
rank 3 and `dim W = d`, `P₋ = 1 + dt + dt² + t³ = (1 + t)(1 + (d−1)t + t²)`.
Expect: GS real-rootedness needs `d − 1 ≥ 2`, so every `d ≥ 3` is allowed by
the series (existence for integer `c` is GS's claim, via Gurevich's
construction; not re-proved here).

H3. **Growth selects `d = 3`.** By Koszul, the ranks `h_k = dim Sym^k W`
satisfy `h_{k+3} = d h_{k+2} − d h_{k+1} + h_k`. Expect: `d = 3` gives
`h_k = (k+1)(k+2)/2` (stated as `2 h_k = (k+1)(k+2)`, no `½`), and `d ≥ 4`
gives `h_k ≥ 2^k`; so polynomial growth (the N46 hypothesis, extended to `W`)
gives `d = 3`.

H4. **Hecke rank three itself.** Expect: nothing in the Hecke-symmetry axioms
selects `r = 3` over `r = 2, 4, …` (Hải: every `r` occurs; Drinfeld–Jimbo
`GL_q(r)` exists for each `r`). So the rank stays the N34 axiom datum.

## Pass / fail

- H1–H3 pass only with sorry-free Lean over `ℤ`/`ℕ`, axioms `propext`,
  `Classical.choice`, `Quot.sound`, and no open class. Cited inputs (GS mountain
  property, Koszul identity) enter as stated hypotheses of a structure, never as
  axioms, and are named in the block text.
- H4 is a literature result; it is reported, not formalised.
- Nothing is wired as Derived. No register row is edited without the owner.
