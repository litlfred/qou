# Review of an external nine-gap closure document

**Date:** 2026-12-03 · **Base:** main `2e3eaab` · **Thread:** "Vet nine-gap closure proposals"
**Owner, verbatim:** *"review discussion below critically"*.

The document reviewed was pasted into the project thread. It is not in the repository. It proposes
closures for nine open gaps. This audit sorts each proposal as **(a)** correct and cheaply Lean-able,
**(b)** plausible but needing a derivation, or **(c)** fitted after seeing the target, or wrong. Nothing
here changes a content block, a Lean file or a scored cell.

Exact checks: [`computations/probes/nine_gap_review/nine_gap_review_checks.py`](../../computations/probes/nine_gap_review/nine_gap_review_checks.py)
(Part A: SymPy and `Fraction`, 5/5 PASS; Part B: mpmath diagnostics at the proton pin
`q₀ = 1.1099785827513808`, comparison side only).

## Two results that hold

1. **The colour cubic `E_col : h₃(X,z,w) = 0` is isomorphic over ℚ to Cremona 50a1.** `[−1:1:0]` is a
   smooth flex (A1). With `t = 2X+2z+w` (the flex tangent), `u = w`, `v = z`, then `u = −10x`, `v = 25y`,
   the curve becomes `y² − xy/5 − y/50 = x³ − 3x²/50 − x/500 − 1/5000`, with `j = −25/2 = j(50a1)` (A2).
   Point counts agree at nine good primes (A3), so no quadratic twist separates them. This closes the
   first gap stated in `brings-surface/color-elliptic-proof.md`. The external document filed it under
   G3; in the corpus G3 is H¹ irreducibility. Lean formalisation: bean `qou-35z9`.
2. **Jacobian criterion for Bring's complete intersection `p₁ = p₂ = p₃ = 0` in ℙ⁴.** The 3×3 minors are
   `6·(x_j−x_i)(x_k−x_i)(x_k−x_j)` (A4a), so they all vanish exactly when the point has at most two distinct
   coordinates; then `p₁ = p₂ = 0` forces the point to be 0 when 2, 3, 5 are invertible (A4b). The
   document's case list `(a,a,b,b,c)` and its certificate `30(a−b)⁶` are wrong. Genus 4 from the
   Hilbert polynomial `6d − 3` is the arithmetic genus. The document called this G2; in the corpus G2 is
   the degree-selection gap (`qou-khmu`). Lean formalisation: bean `qou-jtei`.

## Verdicts

| # | Proposal | Verdict | Why |
|---|---|---|---|
| 1A | g_A: pre-tau/post-tau factor [2]^2/4 | c | [2]^2/4 = 1+h^2/4 gives 1.2637. The doc used 1+h^2/2 to get 1.2773 without saying so. Choosing different states for numerator and denominator is a selection. Corpus already shows a q-correction is 5.6x short (qou-jbnv). |
| 1B | g_A: pion dressing (m_pi/m_p)^2 | c | Magnitude match only, no coefficient derived. |
| 1C | g_A: Gram-inverse dual pairing on TL_3 | b | A different functional from tr_M; can be computed blind. Noted on qou-jbnv. |
| 2A | Sirlin box 3a/(2pi) ln(m_W/m_e) | c | Arithmetic is 4.17 %, not 2.09 %. m_W is not a calibration. |
| 2B | Score tau_n/Ft ratio | b (dashboard) | Correct: inner Delta_R and V_ud cancel. Comparison side only. Noted on qou-jbnv. |
| 3A | Deuteron x2169 = (1+q)/hbar^3 | c | Corpus already lists three candidate measures (1954, 2169, 271) and says which one is physical is open; picking 2169 because it lands on AME is selection. The doc's Verma derivation is wrong: sum (2m+1)^2 q^(-2m-1) is 880 raw and 184 normalised (a square pole, not cubic), never 2169. |
| 3B | K3 9-strand word, k<=2 | c as stated | The +0.18 % uses the k<=2 truncation chosen against data; #9053 found every gamma-gamma chain unbinds. |
| 3C | GPMT modified trace on the (1^3) block | b | Unchecked idea; no number attached. |
| 4A | Type-B Jucys-Murphy pair kernel | b | Word-dependent, so it can break the P-intertwiner, but the kernel shape and the second parameter Q are choices. Type-B route already under way. |
| 4B | Coideal / quantum symmetric pair | b | Real mathematics (Letzter-Kolb, Balagovic-Kolb K-matrix); would derive T_0 rather than postulate it. |
| 5A | EM unit a*m_pi, 3/4 * a*m_pi = 0.7639 MeV | c | 3/4 picked after seeing 0.7638; the doc's own alternative [3]/[2]^2 gives 0.7666. The 3He-3H split is not pure Coulomb, so a 0.01 % hit is a coincidence. Using m_pi (CAL-3) as a length unit is a legitimate hypothesis only with a pre-registered coefficient. |
| 5B | Strong side chiral factor | c | The stated product is 3.50 MeV, not 2.08. Ad hoc factors. |
| 5C | Connes spectral distance | b, vague | No construction given. |
| 6A | Muon a/(6pi) | c | a/(6pi) = 3.871e-4 vs needed 3.903e-4 (0.8 % off), 1/|S3| chosen after the fact. Its "keep q0 fixed" formulas are wrong in size: a/(12 pi F_Bor) = 4.3e-5 and a/(36 pi) = 6.5e-5 relative, against the needed 2.1e-7 (200-300x too big). |
| 6B | Keep +211 ppb open | agree | Matches the corpus position. |
| 7A | y3^fid = 0.8865 | c | Chosen from seven candidates after seeing ~0.88; y_lambda^2 is not a Plancherel norm. Linear version gives 0.656. |
| 7B | y3 from 9-strand conditional expectation | b | A genuine blind computation. Bean qou-8t9i. |
| 8 G2 | Jacobian smoothness of Bring CI | a (minors), b (genus) | Minors are 6*Vandermonde: correct. The doc's case list and '30(a-b)^6' certificate are wrong; correct case is 'at most two distinct values', needs 2,3,5 invertible. Genus 4 from the Hilbert polynomial 6d-3 is right but is arithmetic genus. Mislabelled: corpus G2 is the degree-selection gap (qou-khmu). Bean qou-jtei. |
| 8 G3 | Nagell map colour cubic -> 50a1 | a | Checked: [-1:1:0] is a smooth flex; Weierstrass model has j = -25/2 = j(50a1); point counts agree at 9 primes, so isomorphic over Q. Closes the gap stated in color-elliptic-proof.md. Mislabelled: corpus G3 is H^1 irreducibility. Bean qou-35z9. |
| 8 | Unique S5 quadric and cubic | b | Quadric part right. For H^0(K) = (2,1^3) there is no invariant cubic, only a sign-semi-invariant one; the claim needs that fix and assumes H^0(K) is that rep. |
| 8 M1b | (2,4,5) Hurwitz bound | already done, and only a bound | 2g-2 = 120/20 = 6 is right and is already in BringOrbifoldSignatures / IrreducibleH1ForcesGenusFour. It gives g >= 4 for a faithful S5 action, not g = 4, and assumes the S5 action. qou-m1bg is about germ stabilisers, not this. |
| 8 M3 | Cellular q-cochain trace | b | Reasonable plan; restriction (2,1^3)|S3 = (1^3)+(2,1) is right. Matches existing qou-m3tr steps. |
| 9A | Drinfeld rational associator | b, overstated | Existence over Q is a theorem, but an associator does not give 'Q[B_n][[h]] isomorphic' to anything, and equivalence with the R-matrix rep needs Drinfeld's twisting theorem, not coherence. Formal h cannot be evaluated at q0. Does not give global KZ solutions. |
| 9B | Deligne FF via growth bound | b | The sketch is the standard proof for P^1 minus points with log poles; 'Liouville' should be 'meromorphic on P^1 is rational'. Not cheap in Lean (Laurent bounds on punctured discs). |
| 9C | qKZ instead of KZ | b | Changes the object; does not answer the KZ question. |

## Pattern

The rejected numbers share one shape: a dimensionless factor chosen from several candidates after the
target was known (the `3/4`, `1/|S₃|`, the squared Markov weights, the measure behind `×2169`), or a
quoted figure that the stated formula does not produce (`2.09 %`, `2.08 MeV`, `1.2773`). Accuracy of
such a match is not evidence for it under the no-fitting rule. The 2026-12-02 review of a similar document,
[`2026-12-02-adversarial-gaps-doc-review.md`](2026-12-02-adversarial-gaps-doc-review.md), found the same.

## Beans

`qou-35z9` (50a1 map), `qou-jtei` (Bring Jacobian), `qou-8t9i` (blind y₃ conditional expectation),
note appended to `qou-jbnv` (g_A Gram-inverse pairing; τ_n/Ft ratio on the dashboard).

## Follow-up, same day: the three beans

- **`qou-35z9` — done in Lean.** The isomorphism is projective linear. With
  `M = [[−1,−1,−3],[−3,2,1],[2,2,1]]` (det 25) and `M' = 5M⁻¹ = [[0,−1,1],[1,1,2],[−2,0,−1]]`,
  `50a1 ∘ M = 25·h₃`, `h₃ ∘ M' = 5·50a1` and `M M' = M' M = 5·I`, all over a generic commutative ring
  (`QOU/BringsSurface/ColourCubicIso50a1.lean`, `ring` proofs, sorry-free). So the curves are isomorphic
  over `ℤ[1/5]`, which fits conductor 50 = 2·5². The flex `[−1:1:0]` goes to the point at infinity.
- **`qou-jtei` — done in Lean.** `QOU/BringsSurface/BringJacobianSmooth.lean`, over a field with
  `2, 3, 5 ≠ 0`: the minors are `6·Vandermonde`, and a vector with `p₁ = p₂ = 0` and all minors zero is
  `0`. `p₃` is not needed. In characteristic 5 the all-ones vector is a counterexample (also proved).
  Lean-direct exit 0, `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`.
- **`qou-8t9i` — no object to compute.** The 9-strand model of PR #10848 is a KMS release
  `2Λ ln q₀` and defines no coupler element of `H₉(q)`. With coupler 1 the restriction to `H₃` is the
  Markov trace itself (0.5054). The isospin-block restrictions were already done in PR #8618
  (`z_D`, 1/3, 0, 1). Any other coupler is a choice. Bean set to draft until the model defines one.

`brings-surface/color-elliptic-proof.md` still says the 50a1 equivalence is not established. Changing
that sentence is a content edit and waits for the owner.
