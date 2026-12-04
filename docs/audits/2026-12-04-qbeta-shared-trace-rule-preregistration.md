# Q_β: one shared trace for the ε gap and the C9-Λ gap (preregistration)

Date 2026-12-04. Issue #11183. Beans `qou-99qc`, `qou-8t9i` (ε / y₃), issue #10846 (C9-Λ).
Readings only. Nothing is wired and no ACCURACY.md number changes.

## 1. Why one rule could fix both

Both Q_β gaps are values of a block-weighted trace on `H₃(q)`,
`τ = y₃·χ₍₃₎ + y₂₁·χ₍₂,₁₎ + y₁₁₁·χ₍₁³₎`:

* **ε route** (`QBetaChiralityReduction`): `Q_β = (h[2]/2)·τ(J)·E₀` with
  `τ(J) = y₃ − y₁₁₁`. The ruled trace (convention D) gives `τ(J) = y_D`, `−43.16 %`.
* **9-strand route** (`cal1_unique`, ruled unit): `Λ = m_e/(−ln τ_e)` with
  `τ_e = τ(σ₁σ₂σ₁)`, the electron word. The ruled trace is again convention D.

The corpus uses **the same trace** (`tr_D`) for both. So the structural rule to test is:

> **Rule S (shared trace).** The decay functional ε and the electron anchor are one
> positive block-weighted trace on `H₃(q)`.

Positivity (`y_λ ≥ 0`) is what makes a trace on a finite-dimensional semisimple algebra a
state (literature in §3). Rule S is not chosen to hit a target: it is the corpus's own
current practice with the convention-D weights left free.

## 2. Structure already known before computing (disclosed)

The `H₃(q)` character table gives `χ₍₂,₁₎(σ₁σ₂σ₁) = 0` (checked symbolically on the
2-dimensional representation with eigenvalues `q, −q⁻¹`), `χ₍₃₎ = q³`, `χ₍₁³₎ = −q⁻³`. So

    τ_e = q³·y₃ − q⁻³·y₁₁₁,   τ(J) = y₃ − y₁₁₁,   τ_e − q³·τ(J) = (q³ − q⁻³)·y₁₁₁.

Neither gap depends on `y₂₁`. While reading I also did the arithmetic for the R1 order-zero
pair in my head and saw `y₁₁₁ < 0`. That one case is therefore not blind; the other three
cases and the Lean statement are written down here before computing them.

## 3. Literature check (done before computing)

* **Traces on finite-dimensional semisimple algebras.** A trace on `⊕ M_{f_λ}` is
  `Σ y_λ·Tr_λ`; it is positive iff every `y_λ ≥ 0` (Goodman–de la Harpe–Jones 1989, §2.2;
  Jones 1983).
* **Positive Markov traces on Hecke algebras.** Classified by Ocneanu and Wenzl
  (Wenzl 1988, `library/wenzl1988`, p. 3): for real `q > 1` the positive Markov traces are
  the fibre-dimension family and the trivial character. The corpus proof on `H₃` is
  `QBetaChiralityMarkovGap.positive_markov_tauJ_dichotomy`.
* **Characters of `H₃(q)`.** Hoefsmit / Kassel–Turaev; the value `χ₍₂,₁₎(T_{w₀}) = 0` is the
  `q`-analogue of `χ₍₂,₁₎((13)) = 0` in `S₃`.
* **KMS states and traces.** For a finite-dimensional algebra a KMS state at inverse
  temperature β is `Tr(e^{−βH}·)/Z` (Bratteli–Robinson II, 5.3.4); a trace is the β = 0 or
  central-`H` case. The 9-strand release and the ruled unit both come from such a state,
  so no published rule lets the two routes use different states on the same algebra
  without a stated reason.
* **Prior corpus work.** No audit treats the two gaps jointly: the y₃ audits never mention
  the electron anchor, and the C9-Λ rounds never vary the trace on `H₃` (grep of
  `docs/audits/2026-12-0[34]-*`, 2026-12-04).

## 4. Targets (from the existing audits, comparison only)

| quantity | value | source |
|---|---|---|
| `τ(J)` needed, order-zero `E₀` | 0.889126 | y₃ Markov-gap audit §1 |
| `τ(J)` needed, tower `E₀` | 0.880397 | same |
| `Λ/m_e` needed, R1 (release `2Λ ln q`) | 7.3365 | C9-Λ round 10 correction |
| `Λ/m_e` needed, R2 (release `1.5751·Λ`) | 0.97199 | C9-Λ round 7 |

`τ_e` needed `= exp(−m_e/Λ)`.

## 5. Predictions

* **P1.** For each of the four pairs (R1 or R2) × (order-zero or tower), the unique `(y₃, y₁₁₁)`
  meeting both targets has `y₁₁₁ < 0`. So no positive shared trace closes both gaps.
  Falsifier: any pair with `y₁₁₁ ≥ 0` and `y₂₁ = (1 − y₃ − y₁₁₁)/2 ≥ 0`.
* **P2.** Each gap alone does admit a positive (non-Markov) trace. So the exclusion is joint.
* **P3 (Lean, generic).** For every block-weighted trace on `H₃` with `y₁₁₁ ≥ 0` and `q ≥ 1`:
  `τ_e ≥ q³·τ(J)`, with equality iff `y₁₁₁ = 0` (convention D is on the equality line).
  No measured value enters the statement.
* **P4 (shared temperature, derived).** With `x = 2 ln q`, the ε route is
  `Q_β = sinh(x)·τ(J)·E₀` and R1 is `Q_β = x·Λ`. If one temperature serves both
  (`Λ = τ(J)·E₀`), the two routes differ by the fixed factor `sinh(x)/x ≈ 1.0073` at the
  proton pin. So no single temperature makes both exact; the needed common factor on `E₀`
  is `0.8891` (ε) against `0.8956` (R1).

If P1 holds, the missing rule is not a shared choice of trace on `H₃`. It must sit in
`E₀` / Λ or in the release form, or the two routes must use different functionals with a
stated reason.
