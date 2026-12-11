# M_tower F12f: Newton-polygon slopes and non-abelian Stokes data of the tower recursions

2026-12-01. Lead front F16 (files carry the `f12f_` prefix; the separate F12f mirror test is `f12f_mirror_probe.py` with `f12f_preregistration.md`). Follow-on to F12e (#10554, `2026-12-01-mtower-f12e-stokes-orientation-s2.md`),
items H3/H4 OPEN-with-route. Owner directives, verbatim: *"Non-abelian Stokes"*, *"Go on all"*,
*"Include Stokes etc"*. Pre-registered in `computations/probes/mtower/f12f_stokes_preregistration.md`
(H6–H9) before any computation. Probe only; no paper content changed. F12's mirror test
(R⁻¹ / q⁻¹ trace) is not duplicated.

Files (all in `computations/probes/mtower/`):
- `f12f_coloured_jones_exact.py`: exact recoupling engine for 3-braid closures, all strands
  colour k, sqrt-free (U = G R G, conjugated by G). Matches the F6b numeric engine for p and n,
  k = 1..3, to 10⁻⁶⁹; braid relation and 6j orthogonality hold exactly for k ≤ 4.
- `f12f_jones_modp.py`, `f12f_jk_table.py`: the same engine in GF(P); J_k tables for the 6 lift
  words, k = 1..100, at q = 2 (P = 10⁹+7) and q = 3 (P = 998244353).
- `f12f_guess.py`: minimal-recursion guesser (exact GF(P) linear algebra, nullity 1, ≥ 10
  held-out colours) and Newton-polygon reader.
- `f12f_stokes_slopes_probe.py` (+ `.out.txt`): 10/12 PASS; the 2 FAIL rows are the pre-registered H7 OPEN outcome (no recursion within 100 colours, q = 2 and q = 3). `f12f_ladder_fuchsian.lean`: lean-direct
  exit 0, axioms `propext`, `Classical.choice`, `Quot.sound` only, no sorry.

Conventions: z = q^k, shift σ: z ↦ qz. A recursion Σ a_j(z) y_{k+j} = 0 has Newton polygon at
z = ∞ (the physical end k → ∞ for q > 1) from the points (j, deg a_j). A slope μ means formal
solutions growing like q^{μk²/2}. Stokes data exist iff there are ≥ 2 distinct slopes (RSZ,
library `arxiv-0903.0853v3`, dim 𝓕 = Σ_{i<j} r_i r_j(μ_j − μ_i)).

## Verdicts

| item | verdict |
|---|---|
| H6: F3c colour ladder (raw, and pivot-normalised Kenyon form, any spectral E) | **DERIVED: Fuchsian, single slope 0 at both ends, no Stokes data** |
| H7: coloured-Jones recursions of p, n | **OPEN-with-route** (the minimal recursion is beyond 100 colours) |
| H8: is the orientation r ↦ 1/r a Stokes-sector datum? | **REFUTED-(a)** (structural; independent of H7's slope count) |
| H9: non-pairwise Stokes invariant from binding | **REFUTED-(a)** for every corpus nucleus word in hand (all are connected sums, κ_k ≡ 1); OPEN only for a word with κ_k > 1, and none is in hand |

## H6: the colour ladder has no Stokes data (DERIVED)

- Raw ladder T (diagonal [2], off-diagonal −1), eigen-recursion
  φ_{k+1} = ([2] − E)φ_k − φ_{k−1}: constant coefficients, so slope 0 at both ends.
- Pivot-normalised (prop:colour-ladder-massive-kenyon-chain item 2), D^{−1/2}TD^{−1/2}ψ = Eψ.
  With φ = D^{−1/2}ψ this is φ_{k+1} = ([2] − E r_k)φ_k − φ_{k−1}, where
  r_k = [k+1]/[k] = (qz² − q⁻¹)/(z² − 1) (Lean `pivot_ratio`).
- Clearing the denominator (Lean `cleared_rec`) gives a₂ = a₀ = q(z² − 1) and a₁ of z-degree 2
  (sympy, symbolic q and E). The end points are level at both ends, so the only slope is 0 for
  every E.
- So the 0-to-∞ data of the ladder is a Fuchsian connection matrix (Sauloy), not a Stokes
  matrix. This extends F12e's result for the Doob / q-Chebyshev ladder to the Kenyon chain at
  every spectral parameter. The ladder therefore cannot carry the orientation as a sector datum.

## H7: nucleon recursions (OPEN-with-route)

Controls, all exact in GF(P):
- unknot [k+1]: order 1, slope 0.
- trefoil: order 2, z-degree 10, slopes **{6, 0}**.
- Hopf link: order 2, z-degree 8, slopes **{4, 0}**.

So the guesser recovers the known two-slope structure of nontrivial knots.

Nucleons: with J_k for k = 1..100 at q = 2 and at q = 3, **no recursion of order ≤ 8** exists
for p, n or any of the 6 lift words with (r+1)(D+1) ≤ 100 − r − 10 (see the probe output for
the exact bound). This is consistent with their size: the 6-crossing trefoil # trefoil already
needs order 3 and z-degree 34 (≈ 150 colours). The 11-crossing, 2-component nucleon closures
need more colours than this engine (cost ~ k⁴) reaches.

What is established about p and n:
- They are q-holonomic in k (Garoufalidis–Lê; a finite sum of the 4 lift words).
- Their J_k grows like q^{ck²} (F6b), so slope c ≠ 0 occurs.
- Every nontrivial control has slope 0 as well. Two slopes for p and n are expected, but this
  is **not shown**.

Route:
- (a) A compiled engine (C / numpy in a small prime) to reach k ≈ 400–600.
- (b) Or creative telescoping (qMultiSum) on the recoupling multisum
  Σ_m [m+1]·tr(ρ_m(β)) to get the recursion directly.

## H8: orientation as a sector datum (REFUTED-(a))

1. **q-Stokes data come in one triangle.** RSZ (Intro §"contents", the q-Birkhoff–Malgrange–Sibuya
   theorem) define the Stokes sheaf Λ_I(M₀) as the automorphisms of the graded module M₀ that
   are infinitely tangent to the identity. It is a sheaf of **unipotent** groups over the
   elliptic curve E_q = ℂ*/q^ℤ. The "sectors" are Zariski-open sets of E_q, i.e. q-Borel
   summation directions [λ].
   - Changing [λ] changes the Stokes cocycle **inside the same unipotent group**. That group is
     fixed by the slope filtration.
   - So, unlike the differential (TL–Xu) case used in F12e, there is no pair of opposite
     sectors with upper versus lower Stokes matrices. The J-odd functional s₊ − s₋ that F12e
     said is needed does not exist within one q-difference module.
2. **The orientation is a functor, not a direction.**
   - On the ratio r_k = J_k/J_{k−1}, the orientation r ↦ 1/r is y ↦ 1/y.
   - For rank 1 this is the dual module M ↦ M^∨: slopes μ ↦ −μ, Stokes S ↦ S^{−T}. Dualising
     reverses the filtration, so it is exactly the J-flip of the triangle. But it is applied to
     the module, and it commutes with summation in every direction.
   - In rank 1 there are no Stokes data anyway. Control: 1/[k+1] is q-holonomic of order 1,
     slope 0.
   - For rank ≥ 2, y ↦ 1/y leaves the q-holonomic class. Evidence: for the trefoil (slopes
     {0, 6}), 1/J_k has no recursion of order ≤ 8 within 300 colours. This is a bounded search,
     not a proof.
3. So no choice of summation direction realises f ↦ −f (mod Θ). This matches the pre-registered
   REFUTED-(a) rule.
   - The orientation remains the CHOSEN datum of F12e Part 1/3.
   - The Stokes route cannot select it, in either the abelian (F12e) or the non-abelian q
     setting.
   - The only Stokes-side analogue of the sign is dualisation (M ↦ M^∨), which is the same as
     q ↦ q⁻¹ on the shift direction. That is the R vs R⁻¹ / mirror question, which F12 is
     running.

## H9: non-pairwise Stokes invariant from binding (REFUTED-(a) for the words in hand)

- **Tensor rule.** The Stokes sheaf is built functorially from the module, so the Stokes data of
  a product sequence are generated by the pieces': slopes add, and Stokes cocycles tensor.
  Control, exact in GF(P):
  - trefoil # trefoil: J(T#T)·[k+1] = J(T)² (k = 1..8).
  - Its minimal recursion has order 3, z-degree 34, slopes **{12, 6, 0} = {0,6} + {0,6}**.
  - No new slope appears (300 colours, 157 held-out rows). Lean `rank_one_product` gives the
    rank-1 slope addition.
- **Corpus words.**
  - F6b: J_k(nucleus) = J_p^Z J_n^N / [k+1]^{A−1}, where [k+1]^{−1} is rank 1 and Fuchsian.
  - F2c (`f2c_gg_bond_links_probe.out.txt`, P1.1): the γγ-bond cells (2H in the P and G
    presentations) also factor exactly into their pieces, with deviation 10⁻⁷⁰.
  - So every nucleus module in hand is a subquotient of the tensor product of the pieces'
    modules, and κ_k ≡ 1. Under the cluster-decomposition ruling these words carry zero
    binding and no non-pairwise Stokes invariant.
- **The one non-factorising object** is F2c P1.2, bond·Y with the Borromean bond (4 strands).
  - Its ratio J(bond·Y)[k+1]/(J(Y)J(bond)) is 0.23–0.50 at k ≤ 3, so κ < 1. It is not bound
    under the ruling.
  - It is also outside this 3-strand engine.
- So a non-pairwise Stokes invariant stays **OPEN only conditionally**: it needs a word with
  κ_k > 1, and none exists in the corpus.

## Not established

- The slope count of p and n (H7).
- That 1/J_k is non-holonomic for rank ≥ 2 (bounded search only).
- The Newton-polygon reading in Lean (only the coefficient identities are formalised).
- The RSZ statements are cited from the library text (Introduction, Ch. 3 and 5 summaries), not
  re-proved.
