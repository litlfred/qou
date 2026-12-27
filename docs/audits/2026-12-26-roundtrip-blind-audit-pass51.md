# RT-3 blind round-trip audit, pass 51 (bean qou-da6d)

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–50: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked; "set aside" = checked and not an error. Findings only;
restatements and kind changes are owner decisions (§4).

## 1. Sample

`scripts/roundtrip-blind-sample.py 22 --offset 0 --unaudited` on a tree with the
pass 48–50 records; first 20 not yet in any audit record. Fourth batch of the
blocks added after pass 47 (population 1,099).

## 2. Lean proof classes

G 17, A 0, T 1, W 2. No `sorry`, `axiom` or `native_decide`.
Screens: no photon element in either form; convention D only (P13); no measured value.

Set aside after checking:
- P06 `prop:gm-automorphisms`: leg A read "likely false without `IsDomain`"
  (idempotent counterexample over ℤ × ℤ). The counterexample is right for a
  ring with idempotents, but the `omit [IsDomain R] in` in the packet belongs to
  the preceding lemma; `eq_one_or_neg_one_of_surjective` keeps the section's
  `variable [IsDomain R]` (`GmAutomorphisms.lean:86`). Not an error.
- P19 `prop:strange-down-ratio-no-word`: leg C asked whether 23 is a measured
  ratio. It is `2[3][4] − 1` at q = 1, derived in the block and the Lean header.
  Not a measured value.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | prop:truncated-category-every-root | G | Splitting V_i ⊗ V_1 asserted; "Duals" step cancels a summand over a general ring; "field of characteristic N" forces N prime; q = −A² vs P15 loop sign | agent |
| P02 | prop:markov-theorem | W | `fun a b => Subtype.ext_iff.trans (markov a b)`: the same claim as `markovTheorem_linkTypes`, which the context already uses; holds largely by construction of the quotient | verified |
| P03 | prop:knot-indexed-convolution-grid-hoefsmit | G | Hoefsmit couplings c_ρ and the three-term identity not written down; axial-distance sign unstated | agent |
| P04 | prop:formal-group-law-comultiplication | G | Δ, ε undefined in proof | agent |
| P05 | prop:twisted-centre-symmetric-traces | W | Bijectivity from `.bijective` of an equivalence defined in context; formula part `rfl` | agent |
| P06 | prop:gm-automorphisms | G | See §2 (set aside) | set aside |
| P07 | prop:separable-algebras-level-k | G | Unstated: K algebraically closed, A connected, θ_A = id, ζ primitive 4(k+2)-th root, A a direct sum of simple L_j; "without assuming A commutative" goes beyond Kirillov–Ostrik; recursion values asserted | agent |
| P08 | prop:sweedler-antipode-from-frobenius | G | Attribution "Collins and Duncan" — classical source is Larson–Sweedler / Radford | agent |
| P09 | thm:rees-dualizing-complex | G | Base a general commutative ring; item 4 (balanced ⇒ rigid) is Van den Bergh over a field; Step 5 length argument needs R artinian | agent |
| P10 | prop:su2-level-four-conformal-embedding | G | Lean is ℕ arithmetic 12l(l+3) = 8l(4l+2) ⇔ l = 1, `sixDynkin` unused; "q⁴[5]_q > 5q⁴" garbled; interpretation in statement | verified (Lean shape), agent (rest) |
| P11 | thm:closed-braid-alexander | G | AD = D(I − B) needs A = I − Jacobian, unstated; hypotheses on a_a referenced, not stated; word-order convention | agent |
| P12 | lem:matrix-block-higman-norm | G | "n = 0 in R" clashes with matrix-size index n; τ_u, N_c undefined | agent |
| P13 | prop:per-nucleon-shift-additive-linearity | G | Trace factorisation over blocks asserted; δ = (q−1)²(1−q⁻⁴)/3 unexplained; d_pp = 0, d_nn = −h unstated. Order arithmetic consistent. Atom-word bond letters non-canonical per owner ruling 2026-11-15 | agent |
| P14 | prop:cemetery-group-emergence | G | Definitions missing; counterexample needs the grading shift ⟨1⟩ to count as −1 | agent |
| P15 | prop:type-d-algebra-level-k | G | Needs 2 and A² − A⁻² invertible; L_k ⊗ L_k ≅ 𝟏 not derived from the stated fusion; loop value A² + A⁻² opposite in sign to Kauffman | agent |
| P16 | lem:s5-no-euclidean-generating-vector | G | Two product identities "by direct computation" not shown (third-kind checked by leg C) | agent |
| P17 | prop:knot-holonomy-self-dual-routes | G | Narrative proof defers to Lean; amphichiral bullet conflates ρ̄ ≅ ρ with ρ ≅ ρ*; which 3-dim representation unstated | agent |
| P18 | prop:mtower-product-form | G | h, [n]_q, branch of ln undefined in proof | agent |
| P19 | prop:strange-down-ratio-no-word | G | Lean reduces to |Fix π| ≠ 23·|Fix π′| (2^n cancels); q = 1 argument excludes an identity in q, not a numerical match at q₀ — the statement should say which | verified (cancellation), agent (scope) |
| P20 | prop:primitive-braid-rep-conductor-seven | T | Lean is `N ∣ 3 ∨ N ∣ 4 ∨ N ∣ 7 → 6 ≤ N → N = 7` by `omega`; the matrix context is unused; "not real" must mean projectively | verified |

## 4. Owner decisions (none taken here)

1. P20, P10, P19: the Lean carries only the final arithmetic step; whether the
   statement should be restated or the arithmetic step labelled as such.
2. P17: self-dual vs conjugate-isomorphic in the amphichiral route.
3. P15 / P01: one sign convention for the loop value (A² + A⁻² vs −A² − A⁻²).
4. P09: field vs commutative ring as the base for the balanced ⇒ rigid item.
