# E4 preregistration: index vertex operators by H1 of Bring's curve (AGMV theta functions)

Written and committed **before** any computation for E4 was run (2026-12-13).
Sub-gap E4 of the structural-gaps synthesis (PR #14200,
`docs/audits/2026-12-13-structural-gaps-attack-synthesis.md` §6, §11). Labelled
SPECULATION there.

## What AGMV supplies (literature first)

Alvarez-Gaumé–Moore–Vafa 1986 (`library/alvarez-gaume-moore-vafa-1986-theta-functions-modular-invari`):
on a genus-g surface X, the sectors of a chiral boson with momentum lattice Λ are
labelled by H1(X; ℤ) ⊗ Λ (loop momenta and windings), and the lattice sum is a theta
function with characteristics; the characteristics are the spin structures
(H1(X; ℤ/2) torsor), and for chiral fermions (bosonized on the SO(2n) weight lattice,
AGMV §5–6) the partition function in spin structure α is proportional to θ[α](0).
So AGMV indexes **sectors** by abelian data: elements of H¹(X; Λ) = Hom(H1(X; ℤ), Λ)
and theta characteristics. A labelling compatible with Bring's symmetry is an
**S5-equivariant** element, i.e. a point of Hom_{S5}(H1(X; ℤ), Λ).

Corpus inputs: H1(X; ℤ) is free of rank 8 and rationally 2·(2,1³)
(`BringH1Standard.lean`; probe B of PR #10930); H1(X; ℤ)_{S5} = 0 (PR #10930);
the S5-orbits on the 256 theta characteristics and the unique S5-invariant one, q0,
which is even (`BringThetaCharacteristicsSymplectic.lean`, after Braden–Disney-Hogg
2024); no even theta constant vanishes (`BringQuadric.lean`); exact orbits on
H1(X; F2) (PR #14207).

## Hypothesis

**H-E4.** AGMV theta functions index vertex operators by H1(X; ℤ) in a way that
supplies the missing map from loops on Bring to the braid word group (synthesis §6:
"needs a homomorphism π1(Bring) → word group, which nothing supplies").

## Tests and predictions

- **T1 (Lean, generic ring).** For a finite group G acting additively on M, a
  character χ : G → {±1}, and a target A with no |G|-torsion: if the twisted norm
  N_χ(x) = Σ_g χ(g)·g·x vanishes on M, every χ-equivariant additive map M → A is zero.
  *Prediction:* provable sorry-free.
- **T2 (exact integer compute, cellular {5,4} map of PR #10930).** For χ ∈ {1, sgn}:
  N_χ = 0 on H1(X; ℤ); Hom_{S5}(H1, ℤ_χ) = 0; coinvariants (H1 ⊗ χ)_{S5} finite.
  *Prediction:* χ = 1 reproduces 0; χ = sgn gives rank 0 (torsion not predicted;
  reported as found).
- **T3 (exact compute).** Rank of Hom_{S5}(H1(X; ℤ), Λ) for
  Λ ∈ {A4 root lattice (standard), A4 ⊗ sgn, ℤ⁵ permutation (D5 / SO(10) weight
  coordinates), ℤ⁵ signed permutation}.
  *Prediction:* 0, 2, 0, 2.
- **T4 (consequence of T1 + T2).** Any homomorphism π1(X) → B_n that is equivariant
  for some S5-action on B_n by automorphisms has exponent sum (writhe) zero on every
  loop, since Aut(B_n) acts on B_n^ab = ℤ through ±1.

## Verdict rule

- If T2 finds Hom_{S5}(H1, ℤ_χ) ≠ 0 for χ = 1 or sgn, H-E4 is **alive** in the
  word-group reading (positive).
- If T2 holds as predicted, H-E4 **fails** for any word-group target read through its
  abelianization (scope (b) for that reading: the invariant is the vanishing of the
  1- and sgn-isotypic parts). It does not exclude a non-abelian map; that stays open.
- T3 then says what an equivariant AGMV labelling **needs**: a momentum lattice
  carrying the sign-twisted standard representation. Any reading of that as SU(5) or
  SO(10) physics is speculation and will be labelled so.

No empirical input enters any test.
