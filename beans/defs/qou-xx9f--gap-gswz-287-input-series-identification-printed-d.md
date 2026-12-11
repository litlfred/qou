---
# qou-xx9f
$schema: bean/1.0.0
title: 'GAP: GSWZ (287) input-series identification — printed digits unreproduced'
status: completed
type: task
priority: normal
created_at: 2026-08-10T18:07:20Z
updated_at: 2026-08-29T17:36:51Z
---

# GAP: GSWZ (287) input-series identification — printed digits unreproduced

## Context

`computations/probes/gswz_psi_section_division_probe.py` builds the
m=1 fibre of the GSWZ module generator Ψ_ξ (Def 3.9, arXiv:2412.04241)
and runs the (287) division experiment on the 5₂ series. The
STRUCTURAL result holds: the 5-pole cancellation (mod-5 shadow of
module membership) passes and is construction-specific (1 of 14
variant classes in a 28-point grid), and the Ψ-expansion coefficients
(−Li₀/24 · h + 7·Li₋₂/5760 · h³) are archimedean-validated (mpmath,
error scaling h³/h⁵ exact). The dilog inputs are full-precision
(gswz_coleman_li2_full_precision_probe.py, 8/8).

**What fails**: digit-by-digit reproduction of printed (287) x¹..x³
coefficients — under every grid variant (Bernoulli offset, fibre
Frobenius twists, signs) and any scalar (1+x)^λ prefactor (the
mismatch has α-components). Computed digits recorded in
`gswz_psi_section_division.witness.json`.

## Candidate explanations (adjudicate one)

1. The pdf's displayed subscript "f₅(x)" in (287) is genuine — the
   m=5 fibre series is unprinted, so inputs are unavailable. BUT the
   printed coefficients show no ζ₅, which argues for m=1.
2. f₁ as normalized in (281) carries an unprinted α-dependent
   prefactor vs the printed Φ series (footnote 5 in GSWZ §4.5 warns
   of q-power and ζ₈ factor differences vs [26, Eq. 4]).
3. Transcription mangling of the (287) digit groups (pypdf).

## Session narrowing (2026-08-02)

1. **Transcription ruled out**: pypdf plain + layout modes agree on all
   (287) digit groups.
2. **q^lambda single-exponent hypothesis**: solving the alpha-dependent
   lambda from the x^1 mismatch CONFIRMS x^2 mod 25 (~6 digits,
   nontrivial) but FAILS x^3 mod 5 -> the unprinted normalization is a
   SERIES with a nonzero h^3 term (or the f_5 fibre reading is
   genuine). No further solve attempted (would be a fit: x^4 unprinted,
   nothing left to falsify against).
3. **[26] identified + in uploads**: GZ "Knots, Perturbative Series and
   Quantum Modularity" = library/arxiv-2111.06645v3/2111.06645v3.pdf (SIGMA 20 (2024) 055).
   Its 5_2 series conventions (the ones GSWZ footnote 5 says differ by
   "factors of q and zeta_8") use different notation — the exact
   normalization map GZ-(their Eq 4 region)-vs-GSWZ-(281) is the
   remaining read.
4. **(281) layout extraction**: f_1^{5_2}(x) = <e^w psi_{0,z,1}(w,x)^3>
   / sqrt(delta_52) — NO (1+x)^{1/8}-style prefactor visible (unlike
   the 4_1's (276)); delta_52 vs the printed Phi's sqrt(3a-2) is a
   CONSTANT ratio (absorbed by C, cannot explain the mismatch).
5. Owner is eyeballing the pdf for: (a) the f-subscript in (287)
   (f_5 vs f_1); (b) any factor between (281)'s f_1 and (282)'s Phi_1.

## Next steps

- Read [26] (= GSWZ's ref for the 5₂ series normalization) if
  uploaded, to pin the (281) prefactor exactly.
- Alternatively re-extract page 57 of library/arxiv-2412.04241v2/2412.04241v2.pdf with a
  different tool to rule out (3).
- If (2): solve for the α-dependent prefactor from the x¹ mismatch
  and CONFIRM on x²/x³ (falsifiable — 8 independent digits).

## Key files

- computations/probes/gswz_psi_section_division_probe.py (construction)
- computations/probes/gswz_psi_section_division.witness.json (computed digits)
- docs/audits/2026-07-26-tau-coherence-orbit-program-and-habiro-bridge.md Addendum 10

## Second narrowing (2026-08-02, post-#4585)

GZ §8.1 read: the C_r are Taylor coefficients of log(1 − e(1/6 + w))
— Li_{−r}-type values with a 1/6-Bernoulli offset (peak M = m + 5/6),
i.e. the E-factor is itself a Pochhammer tail with a DIFFERENT shift
than Def 3.9's q^{1/2}. Two zero-free-parameter hypotheses tested
against the solved lambda digits (const mod 5, alpha/alpha2 mod 25):

- uniform-shift: lambda = (B2(s)−B2(1/2))/2 · Σ c_j Li0(ζ_j) over the
  full shift grid s ∈ {a/b : b | 24}, both signs → NONE.
- parallel-scalar: lambda = D · Σ c_j Li0(ζ_j), any rational D with
  |num|,den ≤ 72 (5-unit) → NONE.

CONCLUSION (scope-(a)): the E-factor's tail arguments are NOT the
(275) roots of unity — most plausibly the Nahm z-variable data of the
psi_{0,z,1}(w,x)^3 Gaussian bracket in (281). Next: extract the 5_2
Nahm data (GSWZ §4.5-4.6 / GZ §8.2-8.3) and re-run the shifted-tail
hypothesis with those arguments.

## 2026-08-19 — the owner-eyeball blocker is DISSOLVED (I read the pages myself)

Installed `pymupdf` and rendered the regions at 5–6× instead of relying on
`pypdf` text extraction. Both items I had queued for the owner are answered,
and one of them was answerable all along.

**(a) The f-subscript in (287): it is `f₅`.** Rendered
`library/arxiv-2412.04241v2/2412.04241v2.pdf` p. 57, y≈60–165. The display reads

  `C f₅^{5₂}(x) Ψ_{[ζ₂₄],5}(x)^{−(1+4·5+3·5²+⋯)} Ψ_{[ζ²₂₄],5}(x)^{−(3+5+⋯)} Ψ_{[ζ⁶₂₄],5}(x)^{−(1+5+4·5²+⋯)}`

subscript **5**, superscript `5₂`. Candidate (1) confirmed at the level of
the glyph. `f₅` is a real object in the paper, not a typo — (285) is
`f₅^{5₂}(0)² ≡ (α²+4α)x³ + (α²+4α)x² (mod 5)`.

**BUT the prose one sentence earlier says `f₁`** (p. 56, last line):
"The final experiment to describe here is the integrality of the series
**f₁^{5₂}(x)** after division by the generator Ψ_{ξ,p}(x)."

So the paper's prose and its display disagree. That is not something an
eyeball can settle — it needs the computation.

**(b) Any factor between (281)'s f₁ and (282)'s Φ₁: none beyond the shared
`1/√(3α−2)`.** (281) is `f₁^{5₂}(x) = (1/√δ_{5₂})⟨e^w ψ_{0,z,1}(w,x)³⟩_{3α−2}`
and (282) is `Φ₁^{5₂}(h) = (1/√(3α−2))(1 + …h + …h² + …)`, with
`δ_{5₂} = 3α−2` stated in the line under (281). Same prefactor; the ratio
carries none. Confirms the earlier layout reading (item 4 above).
Footnote 5 says only: "we again use Φ(h) instead of f(x) where q = e^h =
1+x. Also, there are factors of q = e^h and ζ₈ that differ here from the
formulas in [26, Equ. 4]" — i.e. the ζ₈/q discrepancy is against **[26]**,
not between (281) and (282).

## The actual unblock: f₅ is COMPUTABLE from f₁

p. 56, right after (286): *"These computations can be carried out to any
desired order and for any roots of unity by replacing the p-power map with
the Frobenius automorphism described in Section 4.4."* And (286) exhibits
the gluing that links (285)'s `f₅(0)²` to (284)'s `f₁(ζ₅−1)f₁(ζ₅⁻¹−1)`:
`(α²+4α)⁵ ≡ α²+3α+2 (mod 5)`.

So the m=5 fibre is **not** unavailable — it is obtainable from f₁ via the
§4.4 Frobenius gluing. This bean was never blocked on the owner; it is
blocked on implementing that gluing.

## Example 4.3 (p. 54) — the missing context for the whole arc

  `K = Q(α)/(α³−α²+1)`, `z₁ = 1−α²`, `z₂ = z₁²−z₁+2`, `z₃ = z₁`,
  `ξ = [z₁]+[z₂]+[z₃] ∈ B(K)` represents the Bloch element of **5₂**.

This is the source of the `2[z₁]+[z₂]` used throughout the ε_m arc
(verified symbolically in `gswz_epsm_alpha_line_unit_structure_probe.py`).
It also states independently three things that arc derived on its own:
`K₅ ≅ Q_{5²} × Q_5`, "one of degree two and one of degree one" (the two
places of Addendum 32); `μ(K₅)` of orders `5²−1 = 24` and `5−1 = 4` (the
μ₂₄ readout and the `w_F = 4` of Addendum 33's Prop-2.5 hypothesis); and
`ζ₂₄ = lim α^{5^{2s}}`, the Teichmüller lift of α. The (274) exponents
`(1+4·5+3·5²+⋯)`, `(3+5+⋯)`, `(1+5+4·5²+⋯)` are exactly (287)'s Ψ exponents.

## Next steps (revised)

1. Implement the §4.4 Frobenius gluing to produce `f₅` from `f₁`, then
   re-run the (287) division against it. Falsifiable: the printed x¹..x³
   digits.
2. Cheaper first: re-run the existing division experiment under BOTH
   readings (prose `f₁` vs display `f₅`) and report which reproduces the
   printed digits. That decides the prose/display conflict computationally
   rather than by authority.

## 2026-08-19 — RESOLVED: the (287) subscript is a typo for `f₁`

Probe `computations/probes/gswz_287_f1_vs_f5_subscript_resolution_probe.py`,
12/12. (Paths: the pdf moved in the `uploads/ → library/` migration and is
now `library/arxiv-2412.04241v2/2412.04241v2.pdf`, with extracted section
markdown alongside it.)

The glyph is `f₅` and the prose one sentence earlier is `f₁`, and `f₅` is a
real object ((285)), so neither reading can be dismissed on sight. Settled
from **(287)'s own right-hand side** via GSWZ's coordinate-field rule, the
parenthetical after (345):

> "the coordinates here are in K as opposed to K[ζ_m] … because φ(m) ≤ 2 for
> m < 5 … in general, the coordinates are in K[ζ_m + ζ_m⁻¹]."

At m = 5, `ζ₅+ζ₅⁻¹` satisfies `t²+t−1 = 0` (verified symbolically in
`Z[z]/Φ₅`) — a genuine quadratic extension, and one **ramified at 5**
(disc 5; `Φ₅(1+π)` Eisenstein ⇒ `Q₅(ζ₅)` totally ramified of degree 4). It
embeds in neither unramified component of `K₅ = Q_{5²} × Q₅`: there the
valuation is `Z`-valued and squares have even valuation, while `v₅(5) = 1`
is odd. So an m=5 coefficient admits **no** clean powers-of-5 digit
expansion over a K-basis — which is exactly how (287) prints every
coefficient (three coordinates against `{1, α, α²}`, ordinary base-5
digits).

**Control:** the same computation re-derives GSWZ's own `φ(m) ≤ 2` boundary
— `ζ_m+ζ_m⁻¹` is rational for m = 1,2,3,4 (2, −2, −1, 0) and irrational at
m = 5 — so the test fires at 5 and nowhere below, rather than always.

**Three lines converge:** the prose says `f₁`; only `f₁` is ever *defined*
as a series ((281)/(282)), so under the `f₅` reading the paper's own
"experiment" would not be reproducible by a reader, which is the stated
purpose of §4.6; and the printed RHS lives in K with unramified digits.

**LaTeX source would be definitive and is unavailable here.**
`https://arxiv.org/e-print/2412.04241v2` returns `403 CONNECT` from the
sandbox proxy (arxiv.org not allowlisted). If the tarball is ever added to
`library/arxiv-2412.04241v2/`, one grep for the `f_{1}`/`f_{5}` macro
confirms or overturns this in a second — do that before building on it.

## What remains — this is now the WHOLE bean

Candidate (1) is **eliminated**: the inputs are not an unprinted m=5 fibre.
The x¹..x³ printed digits remain unreproduced under the `f₁` reading, so
what is left is **candidate (2)**: an unprinted α-dependent normalisation
between (281)'s `f₁` and the printed `Φ` series. The earlier narrowing
stands — a single `q^λ` exponent confirms x² mod 25 (~6 nontrivial digits)
but fails x³ mod 5, so the normalisation is a *series* with a nonzero h³
term, not a scalar.

Candidate (3) (transcription) was already ruled out, and is now doubly so:
the 6× render agrees with both pypdf modes on every digit group.

## 2026-08-23 — CLOSED as far as the source permits (Addendum 46)

The remaining item — candidate (2), the unprinted normalisation — is **not
resolvable from the printed source**, and this is structural, not a compute
limit.

`exp(A h + B h³)` with `h = log(1+x)`: `x¹` and `x²` are **B-free**, `x³` is
**linear in B** with unit slope. So three printed coefficients support two
parameters and exactly **one** genuine held-out test — `x²` — which the
earlier narrowing already passed at ~6 nontrivial digits. Fitting `B` to `x³`
is exactly-determined.

**Control:** under the one-parameter model `x³` *is* a genuine test, and it
is the one that failed. Adding `h³` to repair it consumes the coefficient
that detected the failure — the over-fitting boundary.

**(288)'s `x²⁰⁰` cannot rescue it:** `Φ₁` is printed only to `h³`, so the
quotient stops at ~`x³` regardless of machinery.

**Status:** candidate (1) eliminated (Addendum 36 — typo for `f₁`);
candidate (3) eliminated (transcription, doubly);
candidate (2) **under-determined by the printed source**. Reopens
immediately given the arXiv LaTeX or the unprinted `Φ₁` coefficients —
`arxiv.org/e-print/2412.04241v2` is 403-blocked from this sandbox.

---

## CLOSED 2026-08-29 (status: completed)

Both items are settled against the printed source:

- **Fibre identification** — the `(287)` subscript is a typo for `f₁`, not
  `f₅` (Addendum 36, `gswz_287_f1_vs_f5_subscript_resolution_probe.py`,
  12/12).
- **Normalisation** — under-determined by the printed source; the parameter
  count is measured, not guessed (Addendum 46,
  `gswz_287_normalisation_underdetermined_probe.py`, 10/10). The honest
  outcome is "stop, do not fit", and that is what is recorded.

**Reopen trigger (cheap, one grep).** If the arXiv LaTeX for
`2412.04241v2` ever lands in `library/arxiv-2412.04241v2/` — still PDF-only
as of 2026-08-29 — one grep for the macro settles the `f₁`/`f₅` reading
directly and would either confirm Addendum 36 or overturn it. Reopen this
bean at that point rather than filing a new one; the analysis above is the
context that grep would be checking.
