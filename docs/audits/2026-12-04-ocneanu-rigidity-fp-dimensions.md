# Ocneanu rigidity and Frobenius–Perron dimensions in QOU (2026-12-04)

Braided-literature item 4 (survey row 6, `docs/audits/2026-12-04-braided-literature-gaps.md`,
PR 11641). Source: P. Etingof, D. Nikshych, V. Ostrik, *On fusion categories*, Ann. of Math. 162
(2005) 581–642, arXiv math/0203060, held at `library/arxiv-math-0203060v11/` (bib key
`etingof-nikshych-ostrik2002`).

Lean (sorry-free, standard axioms only, no `ℝ`, no empirical input; stated over integral domains, ordered commutative rings or `ℚ`, so no base-ring strangler crossing):

- `folio/quantum-observable-universe/lean/QOU/BringsSurface/FibonacciOcneanuRigidity.lean`
- `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/TLFrobeniusPerronDimension.lean`
- `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/TLLoopValueRigidity.lean` (round 2)
- `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/RationalAssociator/SlTwoInvariantThreeForm.lean` (round 2, Mathlib only)
- `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/SixJLevelFour.lean` (round 3, about 90 s; generator `computations/probes/six-j-level-four/`)

Both compile with `lean --root=.` in a few seconds once `DegreeFiveForcing`,
`FibonacciAtRootOfUnity` and `TLRootOfUnitySMatrixNondegenerate` are built.

## Literature first

| ENO result | Statement (held text) | Used here as |
|---|---|---|
| §2.6, Theorem `van` | `H^i_F(𝒞) = 0` for `i > 0`, any tensor functor between multi-fusion categories (Davydov–Yetter cohomology) | proved in the two smallest cases (below) at `i = 3` |
| §2.7, Theorems `ocnrig`, `multocnrig` | a fusion category has no nontrivial deformations; finitely many with given fusion rules; defined over a number field | `fib_ocneanu_rigid`, `semion_rigid_powerSeries` |
| §2.7, Theorem `ocnrigfun` and remark | tensor functors are rigid, so a fusion category has finitely many braidings | Reading for the sign bits (below) |
| §2.1, Theorem `posi` and remark | `dim 𝒞 ≠ 0` in char 0; totally positive over `ℂ` | `globalDim_mul_eq` (algebraic part) |
| §8 (`moddivi`) | FP dimension = PF eigenvalue of the integer fusion matrix, an algebraic integer; `dim 𝒞 / dim X` algebraic integer | `fusion_eigenvector`, `isIntegral_qIntBal`, `globalDim_mul_eq` |

Also cited: Davydov, *Twisting of monoidal structures* (1997) and Drinfeld, *Quasi-Hopf algebras*
(1990) for `H³_DY(Rep 𝔤) = (Λ³𝔤)^𝔤`.

## What is now proved

| Gap | Result | Lean |
|---|---|---|
| Structural reason for the Fibonacci no-go (#11371) | **First order:** at a Fibonacci solution over a domain with `5 ≠ 0`, every solution of the linearised pentagon equations has `a = d = e = 0` and `Bc + Cb = 0`, i.e. it is `s·(0, B, −C, 0, 0)` with `s = b/B`, the tangent of the vertex rescaling gauge; conversely every gauge tangent solves them. So `H³_DY = 0` for Fibonacci in the gauge-fixed coordinates. The linearisation is checked to be the `t`-coefficient by `ring`. | `PentagonTangent`, `pentagon_expand`, `fib_tangent_eq_gauge`, `fib_gauge_tangent` |
| Same, all orders | Every solution of the twelve pentagon equations over `R⟦ħ⟧` (`R` a domain, `5 ≠ 0`) is a constant Fibonacci solution up to the gauge `B ↦ uB`, `C ↦ u⁻¹C` by a unit power series. | `PentagonEqs`, `PentagonEqs.map`, `fib_reduce`, `pentagonEqs_of`, `golden_rigid`, `fib_ocneanu_rigid` |
| Semion, level 1 | `κ² = 1` over `R⟦ħ⟧`, `R` a domain with `2 ≠ 0`, forces `κ` constant: the Kazhdan–Wenzl / Frobenius–Schur sign of `TLSignTwist` cannot be deformed, only chosen. | `semion_rigid_powerSeries` |
| FP dimension of `τ` | In every ordered commutative ring the Galois pair `x + y = 1`, `xy = −1` has exactly one positive member, which is `> 1` and the larger: FPdim τ; Yang–Lee is the negative one. | `fib_fp_unique` |
| FP vector at level `k` | `[n] + [n+2] = [2][n+1]`, `[k+2] = 0`, so `([1], …, [k+1])` is a `[2]`-eigenvector of the `A_{k+1}` fusion matrix `N_{f_1}`. | `qIntBal_fusion`, `qIntBal_boundary`, `fusionOne`, `fusion_eigenvector` |
| Simple current | `[k+1] = 1` at a primitive `2(k+2)`-th root; at `k = 3`, `[4] = 1`. | `qIntBal_simple_current`, `level_three_simple_current` |
| Algebraic integrality | every `[n]` at a root of unity is integral over `ℤ`; `−(ζ−ζ⁻¹)²` and `dim 𝒞 = Σ[j+1]²` are integral and `−(ζ−ζ⁻¹)² · dim 𝒞 = 2(k+2)` (from `globalDimSq_eq`, already on main). | `isIntegral_qIntBal`, `isIntegral_neg_qDelta_sq`, `globalDim_mul_eq` |
| Rigidity at **every** level `k` (dimension level) | `U'_{k+2}(ζ + ζ⁻¹) = dim 𝒞 = Σ[j+1]²`: the derivative of the boundary polynomial at the loop value is the global dimension. Hence if `2(k+2) ≠ 0`, every power series `δ(ħ)` with `[k+2]_{δ(ħ)} = 0` and `δ(0) = ζ + ζ⁻¹` is constant. The nondegeneracy that isolates the fusion point is exactly `dim 𝒞 ≠ 0`, the Blanchard–Wassermann hypothesis that ENO remove in char 0. | `derivative_identity` (`(X²−4)U'_n = nV_n − XU_n`), `eval_U`, `eval_V`, `boundary_derivative_eq_globalDim`, `simple_root_rigid`, `loopValue_rigid` |
| The one direction of the tower | `(Λ³𝔰𝔩₂*)^{𝔰𝔩₂} = R·det` over any commutative ring: every alternating 3-form is `c·det`, `det` is `ad`-invariant (ad is traceless), and the Cartan form `κ(a,[b,c])` is `2·det`. This is `H³_DY(Rep 𝔰𝔩₂)`, the single class `ħ` along which the KZ associator deforms, against `H³ = 0` at fusion points. | `alternating_eq_smul_det`, `det_ad_invariant`, `cartan_eq_two_det`, `invariant_three_forms` |
| **6j-symbols at `k = 4`, full F-symbol level** | The integer-spin part of `SU(2)_4` (simples `0, 1, 2`, `1⊗1 = 0⊕1⊕2`, `1⊗2 = 1`, `2⊗2 = 0`): Kirillov–Reshetikhin 6j in the square-root-free vertex gauge `Δ(x,y,z)√[z+1]` are 49 rationals. The pentagon holds for all `3⁹` label choices (kernel `decide`). The linearised pentagon system has rank 41 = 49 − 8, with 8 the rank of the gauge map on 11 vertices. In Lean: gauge directions are tangent, and every tangent vector is `gauge (xOf t)` (explicit certificate). So `H³_DY = 0` at `k = 4` is proved, not cited. Cross-check: equals the colour engine's unitary q-6j (PR 11620) conjugated by the vertex gauge, max deviation 6e-30 at generic q. | `Fq`, `pentagon`, `pentagon_K`, `linPent`, `gauge`, `gauge_tangent`, `xOf`, `tangent_eq_gauge` |

## Links between unknowns (Readings, not formalised)

1. **Why the tower cannot reach Fibonacci by deformation.** The rational associator tower is an
   `ħ`-adic deformation of the symmetric category `Rep 𝔰𝔩₂`, which is not fusion; its
   Davydov–Yetter group `H³_DY = (Λ³𝔤)^𝔤` is one-dimensional, the direction `ħ`. At a fusion
   point `H³_DY = 0` (ENO `van`). So the tower meets the level-`k` categories only by
   specialising `ħ = 1/(k+2)`, which is the KZ step and stays in `QOU/Transcendental/`.
   `no_fib_pentagon_rat` (`√5 ∉ ℚ`) is the arithmetic shadow of this; rigidity is the reason.
2. **Bar-Natan Conjecture 1 is not closed by ENO.** `GeneralStep.lean` reduces the degree `≥ 6`
   step to `H⁴_Harr(A^P_hor) = 0` (named hypothesis). ENO `van` gives `H⁴_DY = 0` at every fusion
   level, but there is no algebraic map from the formal tower to a fusion level (that map is the
   archimedean KZ evaluation). A route "vanishing at all levels `k` plus density in `ħ`" would
   still need Kazhdan–Lusztig and an interpolation argument. Recorded as an open route, not a
   result.
3. **Sign bits (qou-pm7s, qou-h0zz).** ENO `ocnrigfun`: a fusion category has finitely many braidings
   and no braiding deforms. Together with `semion_rigid_powerSeries`, each open sign bit (χ, C,
   KW sign) is a discrete choice: no continuous parameter can interpolate between the two
   values, so "record both, adopt none" is the correct status until an algebraic argument picks
   one. This agrees with PR 11641 (sign is an embedding choice at even level).
4. **Transcendental strangler.** ENO §2.7: every fusion category is defined over a
   number field, and for quantum-group categories over a cyclotomic one. So every F-symbol,
   R-symbol and dimension read off a root-of-unity level is an algebraic number, never a
   transcendental: these quantities belong outside `QOU/Transcendental/` by a theorem, not a
   convention. Formalised here only for dimensions (`isIntegral_qIntBal`).
5. **Total positivity.** `−(ζ^a − ζ^{−a})² = 4 sin²(aπ/(k+2)) > 0` in each real embedding, and
   `globalDim_mul_eq` holds for every primitive root at once, so `dim 𝒞` is totally positive.
   The sine evaluation is the only archimedean step and is not formalised.

## Not done

- General-level Davydov–Yetter vanishing for the TL F-symbols (6j-symbols) at `k ≥ 4`: needs
  the 6j-symbols as data in Lean; the Fibonacci and semion cases are the ones the corpus uses.
- The identification `H³_DY(Rep 𝔤) ≅ (Λ³𝔤)^𝔤` itself is cited (Drinfeld 1990, Davydov 1997,
  EGNO §7.22), not formalised; only the invariant-theory side is Lean.
- Full `SU(2)_4` (round 4, `HeckeTemperleyLieb/SixJLevelFourFull.lean`, about 3 min and 5 GB):
  the 329 F-symbols lie in `ℚ(√3)`, and no vertex gauge `√3^n` makes them rational (an `𝔽₂`
  obstruction). The pentagon holds for all `5⁹` labels in Lean. `H³_DY = 0` for the full
  category is an exact `ℚ(√3)` computation (rank `299 = 329 − 30`), not yet a Lean certificate.
- Levels `k ≥ 5` (round 5, computation, not Lean; owner's pick on the card, keep computations and
  move on): `computations/probes/six-j-level-four/levelk.py` computes the full `SU(2)_k` F-symbols
  exactly over `K = ℚ(2cos π/(k+2))` (cubic at `k = 5`, quartic at `k = 6`; an earlier draft of
  this note said `ℚ(√5)`, `ℚ(√2)`, which was wrong). The pentagon holds at every admissible outer
  configuration for `k = 4..10` (0 failures). `levelk_modp.py` certifies `H³_DY = 0`: ranks
  mod a split prime are lower bounds, and `L·G = 0` caps `rank L + rank G` at the number of
  entries, so equality forces `ker L = im G` over `K`.

  | k | entries | rank L | vertices | rank G | H³_DY |
  |---|---|---|---|---|---|
  | 4 | 329 | 299 | 35 | 30 | 0 |
  | 5 | 784 | 734 | 56 | 50 | 0 |
  | 6 | 1680 | 1603 | 84 | 77 | 0 |
  | 7 | 3312 | 3200 | 120 | 112 | 0 |
  | 8 | 6105 | 5949 | 165 | 156 | 0 |
  | 9 | 10648 | 10438 | 220 | 210 | 0 |

  Pattern: `rank G = #vertices − (k + 1)` (one trivially acting scalar per simple). A
  uniform-in-`k` proof still needs the Biedenharn–Elliott identity for the Racah sum, which is
  not in Lean.
- The PF theorem itself (uniqueness of the positive eigenvector) for general `k`.

No axiom, core definition or master parameter changes. No production wiring.
