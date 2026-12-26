# RT-3 blind round-trip audit, pass 55 (bean qou-da6d)

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–54: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked; "set aside" = checked and not an error. Findings only;
restatements and kind changes are owner decisions (§4).

## 1. Sample

`scripts/roundtrip-blind-sample.py 40 --offset 0 --unaudited` on a tree with the
pass 48–54 records returned 27 unaudited blocks; this pass takes the first 20.
Seven remain for pass 56.

## 2. Lean proof classes

G 18, A 1, T 0, W 1. No `sorry`, `axiom` or `native_decide` (`decide` on finite
facts in P03's context).

Screens: P06 `prop:photon-polarization` is the photon block and uses the ruled
fourth term σ₀σ₁⁻¹; three legs checked its discriminant
(h² + 3)(h² − 1)·φ₀₁² independently (the σ₀σ₁ form would give −3 at φ₀₁ = 0
instead). No convention C; no measured value.

Set aside after checking:
- P12 `lem:nakayama-twist-properties`: leg A feared the Nakayama hypothesis hν
  was missing. The proof uses `hν (dag a) (dag y)`, so it is in scope via the
  section's `include`. Not an error.
- P13 `prop:frobenius-positivity-separation`: leg A feared an `omit` of the
  ordered-ring instance made the backward direction false. The theorem is
  proved in Lean, so the statement holds in its actual context.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | prop:wenzl-bridge-ribbon-trace | G | "End(1) = R when R is a field and 1 simple" needs R algebraically closed or the extension split; twist convention (ϑ vs ϑ⁻¹) unstated | agent |
| P02 | prop:nucleon-q-tensor-element | G | Hypothesis q² ≠ 1 makes the "exactly when q² = 1" clauses vacuous; particle labels in statement | agent |
| P03 | lem:riemann-hurwitz | G | ℓ(k) undefined; Artinian χ mixes length and dimension meanings | agent |
| P04 | prop:graded-trace-residue-vanishing | G | Wrapper over `gradedTrace_eq_zero`; may reduce to res(0) = 0; conditional on the residue conjecture — propagation check | agent |
| P05 | prop:quantum-six-j-identities | G | Telescoping not shown; one of four sign cases unaccounted for; pentagon labels rely on `tetra` vanishing off admissible triples | agent |
| P06 | prop:photon-polarization | G | Photon form correct (σ₀σ₁⁻¹); item 3 "tr(Y±r) = ±2r ≠ 0" fails at Δ = 0; ordered ring needed for sign claims; polarisation names are interpretation | verified (form), agent (rest) |
| P07 | prop:sl-n-color-framing | G | σ convention and x = q^{1/N} undefined; N invertible unstated; factor-2 mismatch between item 2 and item 3's c = (C₂ − 2C_F)/2 | agent |
| P08 | prop:s5-free-hypermap-least-genus-four | G | Cases g = 0, 2, 3 not shown ("peel the base hypermap") | agent |
| P09 | prop:bring-canonical-ring-serre-duality | G | Divides by 50 with only 10 invertible stated (char ≠ 2, 5); smoothness at 3 not established; η defined on one chart | agent |
| P10 | prop:cauchy-decomposition | G | Ranks and total 56 checked; three-quark paragraph is interpretation with underived premises | agent |
| P11 | prop:exceptional-algebras-local-modules | G | Hard-coded E₈ level-28 labels; θ_i − θ_j invertible needs [m] invertible, unargued; base of [m] undefined; ι unused; Kirillov–Ostrik is over ℂ | agent |
| P12 | lem:nakayama-twist-properties | G | See §2; ν bijective, λ linear unstated in narrative | set aside |
| P13 | prop:frobenius-positivity-separation | G | See §2 | set aside |
| P14 | prop:tangent-torsor-lifting | G | One sub-field by `rfl`; hypotheses unstated in narrative | agent |
| P15 | prop:weierstrass-gauss-manin-connection | G | Witness polynomial checked (sympy, two legs); five-coefficient comparison omitted; needs 2 invertible; N₁, N₂, Q₂ undefined; 8Δ vs 1/(4Δ) | agent |
| P16 | prop:quartet-singlet-closure | A | Class `ClosesOnlyOnZeroWeight` carries `closes S ↔ WeightZero S` as its field, and WeightZero S is "S empty or everything"; the theorem unfolds the field (§3b-cond item 5); conditional on `conj:closes-only-on-zero-weight`; Wigner SU(4) reading in statement | verified |
| P17 | prop:artin-faithful-action | G | Braid-relation check and conjugation formulas pointed to; left/right action unstated | agent |
| P18 | prop:twisted-induction-coinduction | W | Bijectivity of the forward map of `twistedAmbidextrousEquiv`, already defined; narrative claims more than is formalised (says so itself) | agent |
| P19 | prop:jet-no-bialgebra-primitive | G | No-go: hypotheses inconsistent in characteristic 0; hypotheses unstated in narrative | agent |
| P20 | thm:conway-gonshor-sign-expansion | G | Product embedding and sign persistence sketched; walk description hard to parse | agent |

## 4. Owner decisions (none taken here)

1. P16: the class carries the conclusion; restate with genuine hypotheses or
   make the block a conjecture.
2. P04 / P16: conjecture propagation for blocks conditional on a conjecture.
3. P07: the factor 2 between items 2 and 3.
4. P09: the characteristic hypothesis (2 and 5 invertible).
