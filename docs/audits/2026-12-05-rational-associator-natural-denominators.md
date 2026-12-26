# Rational associator tower: explicit even forms through degree 8 and APŠ natural denominators

Date: 2026-12-05. Bean `qou-rat8` (child of `qou-3fdg`). Lean:
`QOU/BraidsAndKnots/RationalAssociator/NaturalDenominators.lean`,
`NaturalDenominatorsLink.lean`. Compute: `computations/rational_associator/even_natural/`.

## Literature first

* A. Alekseev, M. Podkopaeva, P. Ševera, *On rational Drinfeld associators*, Selecta Math. 17
  (2011), [arXiv:1002.2331](https://arxiv.org/abs/1002.2331). Define
  `b_p(n) = ⌊p n/(p−1)² − 1/(p−1)⌋`, `D(n) = ∏_{p ≤ n+1} p^{b_p(n)}`. A rational associator is
  *natural* if its degree-`n` coefficients have denominators dividing `D(n)`. Thm 4.2: natural
  associators exist and natural truncations lift. The proof takes, for each `p`, the unique
  `p`-adic associator fixed by `g_p ∈ GT_p` with `χ(g_p)` generating a dense subgroup of `ℤ_p^×`
  (Thm 3.4), using Drinfeld's surjectivity `χ : GT_p → ℤ_p^×` (Thm 2.1). The prime `p` first
  appears in degree `p − 1`, with a simple pole (Prop 3.5); this is optimal. Thm 5.3: the
  Kontsevich invariant has degree-`n` denominators dividing `D(n)`.
* D. Bar-Natan, *On associators and the Grothendieck–Teichmüller group I*, Selecta Math. 4 (1998),
  q-alg/9606021: rational associators exist, via one associator over some field (KZ over `ℂ`).
* Bar-Natan 1997, *Non-associative tangles*, §6.1 Conj 1: `H⁴` vanishing for horizontal chords,
  computer-checked for degrees `≤ 5` (audit §17s; `GeneralStep.lean`).

## Results

1. **Exact even rational associator through degree 8.** `even_associator.py` solves pentagon
   (Drinfeld form, in `U(𝔱₄)` written as `U(Free(t14,t24,t34)) ⊗ U(𝔱₃)`) and hexagon (repo
   convention `HexagonAction.Hexagon`, `E = exp(X/2)`) degree by degree for `Φ = exp ψ`, `ψ` Lie
   with only even parts, by exact linear algebra over `ℚ`. Results:
   * degree 2: `ψ₂ = [X,Y]/24`; degree 4: the `phi5Poly` parts (reproduced exactly);
   * degree 6: **unique** given `ψ₂, ψ₄` (9 unknowns, 590 equations);
   * degrees 3, 5, 7: the even ansatz is consistent (no odd part needed);
   * degree 8: a **line** of solutions (30 unknowns, 6000 equations, kernel of dimension 1, the
     `grt₁` direction `[σ₃, σ₅]`).
   The assembled `Φ` has pentagon, hexagon and inversion defects **exactly zero** modulo degree 9
   (`natural_choice.py`).
2. **Denominators meet the APŠ bound, sharply.** Common denominators of `Φₙ` against `D(n)`:

   | n | common denominator of `Φₙ` | `D(n)` |
   |---|---|---|
   | 2 | 24 | 24 |
   | 4 | 5760 = 2⁷·3²·5 | 5760 |
   | 6 | 2903040 = 2¹⁰·3⁴·5·7 | 5806080 = 2¹¹·3⁴·5·7 |
   | 8 | 1393459200 = 2¹⁵·3⁵·5²·7 | 1393459200 |

   In degree 8 the solver's first particular solution has `5³` and is **not** natural; the natural
   points of the line are `t₀ + (1/5)ℤ`, and the least-height one is used. So a natural even
   rational associator exists through degree 8, with the bound attained in degrees 2, 4 and 8.
   The prime 5 enters in degree 4 and 7 in degree 6, as APŠ predict (degree `p − 1`).
3. **Lean (sorry-free, no axiom, no analysis).** `D(2), D(4), D(6), D(8)` by `decide`;
   `b_p(n) = 0` for `n < p − 1`, `b_p(p − 1) = 1`; superadditivity of `b_p` and
   `D(m) D(n) ∣ D(m + n)`; natural elements form a graded ring (`NaturalDeg.mul`);
   `Φ₂ … Φ₈` as `(1/c)·(integer polynomial)` with `NaturalDeg n Φₙ`;
   `phi5Poly = 1 + Φ₂ + Φ₄`; the APŠ statement as the named hypothesis
   `NaturalAssociatorsAPS` (no instance) and its level-5 instance from `phi5Poly`.

## What this does and does not close

* It does **not** prove the degree-`≥ 6` step of `GeneralStep.lean` in Lean. The degree-6, 7, 8
  lifts are an exact rational computation (a computer check of the lifting obstruction for this
  associator, extending Bar-Natan's degree-`≤ 5` check), not yet a Lean proof. Next step: a
  certificate-checked Lean `AssocU4 9 (expHalfTrunc 9) Φ₈` (bean follow-up), likely by a
  normal-form evaluator in `U(𝔱₄)` rather than `module`, which already takes minutes at degree 6.
* APŠ's existence proof is **not** algebraic in the QOU sense: Drinfeld's `GT_p` surjectivity
  uses the KZ associator. In the adelic split (`QOU/Core/ArchimedeanStep.lean`) natural
  denominators are finite-place data: for each `p`, the tower stays in a `p`-adic ball of
  explicit radius, while the one archimedean input stays the KZ holonomy
  (`AssociatorKZ.kz_associator`, tagged T2 by the KZ/Drinfeld strangler, bean `qou-tnz5`).
  Nothing here moves that step.
* Evenness and naturality are compatible through degree 8. Whether an even natural associator
  exists in all degrees is not settled by APŠ (their natural associators need not be even).

## Addendum: degrees 9–11 (modular C++ solver)

* Degree 9 needs no odd part. Degree 10 is solvable: 99 unknowns, 56 822 equations, rank 98, so
  there is again a one-dimensional `grt₁` direction (`[σ₃, σ₇]`). This was solved modulo four
  primes; the rationals were reconstructed from three and checked against the fourth.
* `D(10) = 2¹⁹·3⁷·5²·7·11`. The natural points of the degree-10 line are `t ≡ −1/7 (mod 1)`.
  The chosen `Φ₁₀` has common denominator `D(10)/6 = 2¹⁸·3⁶·5²·7·11`, and 11 enters in degree
  10 = p − 1, as APŠ predict.
* The assembled `Φ` has pentagon and hexagon defects zero modulo degree 11 (checked modulo two
  primes), and degree 11 needs no odd part (one prime). Lean: `NaturalDenominatorsTen.lean`
  (`D_ten`, `natural_phiDeg10`).
* So even and natural stay compatible through degree 10.

## Addendum (2026-12-22): degrees 6 to 9 are Lean theorems

* `Φ₉ = 1 + Φ₂ + Φ₄ + Φ₆ + Φ₈` is a group-like rational associator modulo words of length 10:
  `assocU4_ten`, `GL_ten` (`RationalAssociator/KZLevelTen.lean`). So the "next step" above is done,
  one degree further than it asked: degree 9 is free because `Φ₉` is even.
* The checker works on tries of integer coefficients and applies Horner's rule by left
  multiplication (`WordTrie.lean`, `TrieAssociator.lean`), instead of expanding and sorting words.
  The degree-6 pentagon takes the kernel about 4 seconds; the earlier harness
  `computations/rational_associator/even_natural/lean_probe/pentagon6_lie` took 43 minutes. The
  degree-8 pentagon takes about 70 seconds and 5 GB.
* Consequences: the lifting step of `GeneralStep.lean` holds for `3 ≤ d ≤ 9`
  (`steps_expHalfTrunc_le_nine`); the KZ hypothesis holds at levels `N ≤ 10`
  (`kzAssociatorExists_le_ten`); the APŠ statement has a level-10 instance
  (`naturalAssociatorsAPS_ten`); the h-adic Drinfeld category over the tower base is
  unconditional for `n ≤ 9` (`HAdicDrinfeld/TowerBase.lean`).
* Still open: the step for `d ≥ 10`, so `RationalTower`, `KZAssociatorExists` and
  `NaturalAssociatorsAPS` in all degrees.

## Addendum (2026-12-25): the tower in every degree

* The "still open" line above is closed. `RationalAssociator/AllLevels.lean` (#18138) proves Drinfeld's
  theorem: `exists_formal_rational_associator`, `rationalTower`, `pentagonLiftVanishes_expHalfTrunc`,
  `furushoGroupStep_expHalfTrunc` for every `d ≥ 3`. The proof descends the KZ associator over `ℂ`
  (`KZAssociatorExists ℂ`, the one archimedean step, in `QOU/Transcendental/`).
* `RationalAssociator/AllLevelsTower.lean` adds the tower and `KZAssociatorExists K` over every commutative
  `ℚ`-algebra `K`, and the compatible-sequence and quasi-Yang–Baxter corollaries for `exp(t/2)`.
* The explicit elements stop at `Φ₉` (`KZLevelTen.lean`). Degree 10 (`Φ₁₁ = Φ₉ + phiDeg10`) passes the
  inversion, hexagon and group-like tests by the trie checker, each within about 4 GB. The degree-10 pentagon
  test as one kernel check needs more than 15 GB, so it would need a split checker. It was not pursued, because
  existence is now proved in every degree.
* Degree-10 pentagon for the natural `Φ₁₁` (APŠ level 12), **computation only**: an exact-integer mirror of
  `pentTest` gives defect 0. In Lean, level 12 stays open. A staged kernel check (pruned operations, stored
  tries loaded through `addDecl`) passes the right-hand side. The left-hand side needs about 13 GB per piece even
  split 40 ways, so it was stopped. The harness and data are saved for a resume on a larger machine.
* What is still not proved: an algebraic proof of the degree step (Bar-Natan's Conjecture 1, audit
  `2026-11-27-grt-action-pentagon-derivation.md` §17s), and the APŠ denominator bound
  `NaturalAssociatorsAPS` beyond level 10.
