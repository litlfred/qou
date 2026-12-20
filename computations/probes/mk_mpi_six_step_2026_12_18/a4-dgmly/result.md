# A4 result: no natural vector/axial pair in the corpus has ratio 1 + ℏ_q; DGMLY cannot reproduce the addend

**Date:** 2026-12-18 · **Repo:** /tmp/qou @57934ec33 (read only) · Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), written before any evaluation.
Scripts and outputs: `a4_dgmly.py` → `a4_dgmly_output.txt` (T1 table, sweep); `t3.py` → `t3_output.txt` (T3);
`jets.py` → `jets_output.txt`. **Correction:** the T3 block at the end of `a4_dgmly.py` swaps the log multiplier for
P14 (it uses ½ where it should use 2). `t3.py` is the corrected T3 and the only one used below. No measured value enters any test.

Target: `x = 1 + ℏ_q = (2q−1)/q`. Model addend `(α/π)(1 + ln x)`.

## T1 (exact ratio identity) and T2 (label gate): all outcomes

| id | pair (source) | X_A/X_V | T1 | T2 |
|---|---|---|---|---|
| P1 | χ_(2,1)/χ_(3), "axial = standard, vector = symmetric" (`AxialCoupling.lean`). Words: σ1, σ1², σ1σ2, σ1⁵, Δ², σ1σ2⁻¹, (σ1σ2⁻¹)³, half-Borromean, 3-tube colour sum | e.g. σ1: `(q²−1)/q²`; all 9 words: products of h, cyclotomic factors and monomials | **fail (all 9)** | — |
| P2 | same, χ/dim | P1 ÷ 2 | **fail (all 9)** | — |
| P3 | sign block (1³) vs (3) and vs (2,1), raw and normalised | e.g. σ1: `−q⁻²`, `−1/(q²−1)` | **fail (all)** | — |
| sweep | all 160 reduced words of length 1–4 in σ1^±, σ2^±, 3 block pairs × {raw, normalised} | — | **0 hits** | — |
| P4 | J/ψ-vector `E_+` vs η_c-pseudoscalar `E_−` (`LongWavelengthEffectiveActionSu2AndFluxTube.lean`): T₁ eigenvalues, H_hyp eigenvalues, cleared traces | `−q²`; `−1`; `tr E_+/tr E_−` and `tr(E_±H_hyp)` ratios | **fail (all 4)** | — |
| P5 | H₂ idempotent Markov traces `tr P_a / tr P_s` and inverse, at `z_D = q³/(q²+1)` and `z = 1` | Laurent ratios without the factor 2q−1 | **fail (4)** | — |
| P6 | `(1+ℏ_q)/(1+ℏ_{1/q})`; bar-even/odd parts of 1+ℏ_q (both orders) | `(2q−1)/(q(2−q))`, etc. | **fail (3)** | — |
| P7 | `(1+ℏ)/(1−ℏ)` | `2q−1` (= q·x; monomial diagnostic only) | **fail** | — |
| P8 | qdim Sym²/Λ², U_q(sl₂) and U_q(sl₃) | `[3]`, `[4]/[2]` | **fail** (zero at q = ½ impossible) | — |
| P9 | Hoefsmit `a₋₂/a₂` | `−q⁴` | **fail** | — |
| P10 | `[5]/[3]` vs `G = 3−4/[3]`; `[3]/[2]²`; `⟨A⟩/⟨M_V⟩ = 2` | — | **fail (3)** (note: 2 = lim_{q→∞} x, not x) | — |
| P11 | `(1−ℏ²)/(1−ℏ)` (`HbarQCanonical.lean`) | `x` | **PASS** | **fail**: no V/A/parity label |
| P12 | `η_q / q⁻²` (operational entropy) | `x` | **PASS** | **fail** |
| P13 | `(2q−1)/q`, constituent factor over the symmetric eigenvalue | `x` | **PASS** | **fail** |
| P14 | `d_H / q⁻¹` (Hausdorff dimension) | `x²` | **PASS** | **fail** |
| P15 | `q/(1+ℏ)`, Reeb vs Planck endpoint | `q²/(2q−1)` (= q/x, diagnostic only) | **fail** | — |

So **no pair that the corpus labels vector/axial, vector/pseudoscalar, sym/antisym, bar-even/odd or ±-parity has
ratio x, x⁻¹, x^{±2} or √x^{±1}** (Groups I–II: 0 of 72 named pairs, 0 of ≤960 sweep tests). The only passes
(P11–P14) are tautologies. Each level is `(2q−1)ᵏ` times a monomial, divided by a monomial, so the ratio is x by
construction. None carries a V/A-type label. They fail T2 and are therefore not "natural DGMLY pairs".

Group IV: the corpus has **no model ρ or a₁ level**. m_ρ appears only as a PDG comparator (vector nonet blocks), and
a₁ appears nowhere. The DGMLY reading therefore has no physical meson pair to attach to.

## T3 (DGMLY prefactor with no freedom), run on the four T1 passes anyway

Levels are read as M² in units of m_π². `D(q) = (3/4)·X_AX_V/(X_A−X_V)·ln(X_A/X_V)` is compared with `F = 1 + ln x`.

| id | K = X_AX_V/(X_A−X_V) | coefficient of ln x | is coefficient 1 an identity? | D ≡ F? | jet of D at q = 1+ε (F = 1 + ε − 3ε²/2 + …) |
|---|---|---|---|---|---|
| P11 | (2q−1)/(q(q−1)) | 3(2q−1)/(4q(q−1)) | no (real roots q ≈ 0.349, 2.151 only) | **no** | 3/4 − 3ε/8 − … |
| P12 | (2q−1)/(q²(q−1)) | 3(2q−1)/(4q²(q−1)) | no (isolated roots) | **no** | 3/4 − 9ε/8 + … |
| P13 | q(2q−1)/(q−1) | 3q(2q−1)/(4(q−1)) | no (no real roots) | **no** | 3/4 + 9ε/8 − … |
| P14 (r = x²) | (2q−1)²/(q(q−1)(3q−1)) | 3(2q−1)²/(2q(q−1)(3q−1)) | no (isolated root) | **no** | 3/4 − 7ε²/8 + … |

The roots are listed only to show that the equality is not an identity. They were not compared with q₀ or with any data.

**General obstruction (independent of the corpus):** if `X_A/X_V = x`, then `D = (3/4)·X_V·x/(x−1)·ln x`.
`D ≡ 1 + ln x` would need `X_V = (4/3)(x−1)(1+ln x)/(x ln x)`, which is not a rational function of q, so no Laurent
level can supply it. The two terms of the model also behave in incompatible ways. DGMLY's degenerate limit
(M_A → M_V) gives a constant `(3/4)X_V(1)`, which is 3/4 for every corpus level above. The model's constant is 1.
DGMLY's log coefficient `(3/4)X_V·x/(x−1)` has a pole at q = 1, but the model's coefficient is the constant 1.
Matching the log coefficient pointwise needs `X_V/m_π² = 4(q−1)/(3(2q−1)) < 2/3` for every q > 1, which would place the
"vector" level below the pion. Finally, as `em/report.md` #2 already notes, DGMLY shifts π± and K± equally (Dashen),
so on m_K²/m_π² its sign is negative. A Weinberg-sum-rule log therefore cannot be the addend's log.

## Verdict

A4 is **closed negative**. The corpus contains no vector/axial (or parity-paired) pair of levels whose ratio or
squared ratio is 1 + ℏ_q. The pairs with ratio exactly x are trivial rewritings of `(2q−1)/q`. Even granting such a pair, the
DGMLY prefactor computed with no freedom matches the model's `1 + ln x` neither as an identity nor in its
constant (3/4 vs 1) nor in its log coefficient. Keep `em/report.md`'s classification of DGMLY as "shape only".

## Side observations (not findings)

- The corpus's own V/A Hecke assignment (`AxialCoupling.lean`: vector = (3), axial = (2,1)) gives
  `χ_(2,1)(σ1)/χ_(3)(σ1) = 1 − q⁻²`, not `1 + ℏ_q`.
- `x = 2 − q⁻¹ = 2 + λ₋` (λ₋ = −q⁻¹ the antisymmetric eigenvalue) and `x → 2` as q → ∞. That is the KSRF/Weinberg value
  `M_A²/M_V² = 2`, where DGMLY gives ln 2. Neither "2 + λ₋" nor this limit is a corpus object, so neither was tested as a
  candidate.

## Prior art to track (from `lit/lit-review.md` rows 16–22; none in `library/`)

Das–Guralnik–Mathur–Low–Young PRL 18 (1967) 759; Weinberg PRL 18 (1967) 507 (spectral-function sum rules);
Kawarabayashi–Suzuki PRL 16 (1966) 255 and Riazuddin–Fayyazuddin PR 147 (1966) 1071 (KSRF, M_A² = 2M_V²); Manuel–Rius
hep-ph/9806385; Moussallam hep-ph/9701400; Donoghue–Pérez hep-ph/9611331.
