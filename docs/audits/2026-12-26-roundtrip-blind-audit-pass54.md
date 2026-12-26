# RT-3 blind round-trip audit, pass 54 (bean qou-da6d)

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–53: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked; "set aside" = checked and not an error. Findings only;
restatements and kind changes are owner decisions (§4).

## 1. Sample

`scripts/roundtrip-blind-sample.py 22 --offset 0 --unaudited` on a tree with the
pass 48–53 records; first 20 not yet in any audit record. Seventh batch of the
blocks added after pass 47 (population 1,099).

## 2. Lean proof classes

G 19, A 0, T 1, W 0. No `sorry`, `axiom` or `native_decide` (`decide` only on
finite checks in P06 and P20). P03, P04, P06, P09, P10, P11, P13 are thin
wrappers over named lemmas.
Screens: no photon element; convention D only (P05, z ≥ h); no measured value
(v₃ = 2·Cl₂(π/3)/2 normalisation in P01, P20 is the regular ideal tetrahedron).

Set aside after checking:
- P14 `thm:borel-rank-theorem`: leg A asked whether equal ranks for K_*(R) and
  K_*(K) fail at K₁ (K^× has infinite rank). `BorelRanks` is a statement in
  degrees ≥ 2 (`MathlibExt/BorelRankTheorem.lean` header), and leg B's worry that
  `quillenRankTheorem` might be an axiom is unfounded: it is a theorem
  (`:59`) from `borelRankTheorem` (`:45`), proved from `hasBorelDimensions`.
- P10 `prop:q-exponential-taylor-regimes`: leg D read the unit-circle radius
  liminf |1 − qⁿ|^{1/n} / |1 − q| as a root-test slip. The Lean states exactly
  this and proves it (`radius_of_norm_eq_one`), so the Lean is not in doubt; the
  narrative should explain why the last factor suffices.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | thm:finite-volume-relative-simplicial-volume | G | Equivariant map κ to the cusps not constructed; horoball averaging (invariant mean) not built | agent |
| P02 | prop:jet-no-bialgebra-group-like | G | Part 4 needs x torsion-free | agent |
| P03 | thm:kauffman-fusion | G | Item 1 (every endomorphism of V₀ ⊗ V₀ in span{1, e}) under only δ² − 4 non-zero-divisor, vs P12 needing q⁴ − 1, q⁶ − 1 units — check whether End(V₀) = scalars is doing the work; relations (2) checked by leg C | agent |
| P04 | prop:straight-volume-fundamental-cycle | G | Invariance under subdivision asserted | agent |
| P05 | prop:q-beta-eigenphase-hecke-obstruction | G | α, z, h undefined in proof; α(q) ≥ q − 2 holds only for some α; interpretation ("cosine resummation") in statement | agent |
| P06 | prop:three-strand-prefixes-not-stable | G | Part 2 claim never stated in the proof; `BraidRel` defined twice in context | agent |
| P07 | prop:kesten-amenability | G | Five results in one conjunction; last conjunct partly definitional (`Equiv.refl`, `rfl`); unstated local finiteness, symmetric generating w, q > 0, faithful Haar state | agent |
| P08 | prop:cartier-divided-power-bialgebra | G | U not assumed commutative; thesis cited without a key | agent |
| P09 | prop:temperley-lieb-comodule-maps | G | Triangularity order asserted; q a unit; loop sign −(q + q⁻¹) vs +(q + q⁻¹) in P16 | agent |
| P10 | prop:q-exponential-taylor-regimes | G | See §2; q not a root of unity in narrative; asymmetric [n]_q | set aside (Lean), agent (narrative) |
| P11 | prop:nuclear-chamber-graver-enumeration | G | Rests on enumerations not shown (252 regions, 34 circuits, 73 costs, 108-leaf tree) | agent |
| P12 | thm:quantum-quotient-fusion | G | π : O_q(SU₂) → H arbitrary — a smaller image may keep V irreducible while enlarging End; hV assumed; q⁶ − 1, q⁴ − 1, 1 + q² units unstated in narrative | agent |
| P13 | thm:embeddability-closure | G | Heavily undefined (Descartes universe, generator set, two linkings); genus bound reduces to generators' genera | agent |
| P14 | thm:borel-rank-theorem | G | See §2; narrative is an outline of Borel; Borel's result is for rings of integers, extension to orders via commensurability | set aside (Lean), agent (narrative) |
| P15 | lem:frobenius-form-scale-free | T | s⁻¹ on coev and s on lam cancel by smul rewrites; mul, f, lam do no work; s undefined in narrative | agent |
| P16 | prop:temperley-lieb-sum-open-xxz-chain | G | 2 invertible; Δ, η inferred; coproduct convention for item 3 | agent |
| P17 | prop:cp-character-ratio-writhe | G | Checked by legs A, C, D; interpretation (Pauli factor) in statement | agent |
| P18 | prop:frobenius-dual-twisted-bimodule | G | Checked by leg D | — |
| P19 | prop:restricted-partitions-crystal | G | e computed with asymmetric 1 + q + … + q^{m−1}; under σ² = (q − q⁻¹)σ + 1 the quantum characteristic is read from q² | agent |
| P20 | thm:cusped-ideal-simplicial-norm | G | ‖z‖ = |vol z|/v₃ for every cusp-chain cycle needs a one-dimensional H₃ and near-optimal equivariant cycles; two wrong reasons in the narrative (loxodromics fix two ideal points; volume near v₃ by continuity, not "a point in all of them"); Step 4 inverse modulo R₃ + ∂C₄ not shown | agent |

## 4. Owner decisions (none taken here)

1. P12: hypothesis on π (injective, or H = O_q(SU₂)).
2. P03 / P12: which unit hypotheses make End(V ⊗ V) two-dimensional.
3. P19 / P09 / P16: one convention for [n]_q and the loop sign across the
   crystal and Temperley–Lieb blocks.
4. P20: the narrative's two wrong reasons.
