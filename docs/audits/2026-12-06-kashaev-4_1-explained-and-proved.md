# The 4₁ Kashaev invariant and the volume: what each reading can carry (2026-12-06)

Thread "Explain and Lean-prove Kashaev 4_1 volume issue". Companion to
[`2026-12-05-kashaev-value-carrier.md`](2026-12-05-kashaev-value-carrier.md) (PR #11765).
Lean: `QOU/Transcendental/MassTheory/KashaevCarrierFacts.lean` and `KashaevCarrierBridge.lean`.
Nothing here is compared with a measured value, nothing is wired, no number below enters a proof.

## 0. Correction to the 2026-12-05 audit (read first)

That audit says the Andersen–Hansen asymptotic is "cited, not formalised". **That is out of date.**
The corpus already proves `⟨4₁⟩_N ∼ 3^{−1/4}·N^{3/2}·e^{N·Vol(4₁)/2π}` sorry-free:
`QOU.Knot.FigureEightVolume.tendsto_kashaev_constant` and `tendsto_log_kashaev_constant`
(`QOU/Transcendental/BraidKnotOctonion/KashaevConstant.lean`, built on `KashaevFullSum`,
`KashaevPeakValue`, `KashaevTailBound` and the Euler–Maclaurin/Stirling–Robbins files). So the
value no-go is now **unconditional** (`not_kashaevValueCarrier_kashaev`), not conditional on a cited
bound. Found by the corpus-grep step I skipped when I first read the audit.

## 1. What the Kashaev invariant of 4₁ is

Take `q = exp(2πi/N)`. Then

    ⟨4₁⟩_N = Σ_{k=0}^{N−1} |(1−q)(1−q²)⋯(1−q^k)|²,   |1−q^j|² = 2 − 2cos(2πj/N).

Every term is a product of nonnegative numbers, so the sum is positive (Lean:
`kashaevTerm_nonneg`, `one_le_kashaevSum`). Worked values (Lean-proved for N = 2, 3):

| N | terms | ⟨4₁⟩_N |
|---|---|---|
| 2 | 1, 4 | **5** (`kashaevSum_two`) |
| 3 | 1, 3, 9 | **13** (`kashaevSum_three`) |
| 4 | 1, 2, 4, 16 | 27 |
| 5 | 1, 1.382, 5, 18.09, 25 | 50.47 |
| 6 | last term 36 | 89 |

(N ≥ 4 rows: scratch mpmath, 40 dps, not a committed witness.)

The last term is always exactly **N²** (Lean: `kashaevTerm_last`, from `∏_{j<N}(1−q^j) = N`).
This matters below: the `N²` that looks like "Vol/ħ² order" is *this* term, which contains no volume.

## 2. Why the volume shows up, in one picture

The terms rise, peak near `k ≈ 5N/6`, then the last one drops back to `N²`. The peak is huge. The
shape of the peak is the figure-eight complement's two ideal tetrahedra: each regular ideal
tetrahedron has volume `v₃ = Cl₂(π/3) ≈ 1.01494`, so `Vol(4₁) = 2v₃ = 2·Cl₂(π/3) ≈ 2.02988`.
The corpus proves the peak value through `−(N/π)·Λ(5π/6)`, which is `N·Vol/2π`. Result (corpus,
proved): `⟨4₁⟩_N ≈ 3^{−1/4}·N^{3/2}·exp(N·Vol/2π)`. With `ħ = 2π/N`:

    ⟨4₁⟩_N ≈ 3^{−1/4}·(2π/ħ)^{3/2}·exp(Vol/ħ).

Scratch check: `⟨4₁⟩_N / (3^{−1/4}N^{3/2}e^{N·Vol/2π})` = 1.0056, 1.0028, 1.0014 at N = 100, 200, 400.

## 3. The three readings, and what each carries

The mass identity needs `Vol/ħ²`. Three things one can read off the family:

| reading | what it is | order in N | carries |
|---|---|---|---|
| **value** | `⟨4₁⟩_N` | `e^{Vol/ħ}`, exponentially large | nothing of order `1/ħ²`; it is far above it |
| **log** | `log⟨4₁⟩_N` | `N·Vol/2π = Vol/ħ` | `Vol/ħ`, one power of `1/ħ` short |
| **ħ-derivative of the log** | `−∂_ħ log⟨4₁⟩_N` | `Vol/ħ²` | **exactly the needed order** |

The last row is the energy reading of PR #9692. Lean (generic, from the asymptotic):
`tendsto_log_div` (log/N → b), `tendsto_log_diff` (log K(N+1) − log K(N) → b),
`tendsto_hbar_derivative` (the finite ħ-difference quotient over N² → b/2π = Vol/(2π)², the coefficient of N² = (2π/ħ)² in Vol/ħ²),
and for the actual invariant `tendsto_hbar_derivative_kashaev`.

## 4. The four obstructions, now with their status

| id | claim | status |
|---|---|---|
| K1 | the value outgrows `N²` | **proved** (unconditional): `not_kashaevValueCarrier_kashaev` |
| K2 | the log is order `Vol/ħ`, not `Vol/ħ²` | **proved**: `tendsto_log_div` for `kashaev` |
| K3 | only the ħ-derivative reaches `Vol/ħ²` | **proved**: `tendsto_hbar_derivative_kashaev` |
| K4a | a real `q > 1` is never a root of unity, so `q₀` is not a point of the family | **proved**: `real_gt_one_not_rootOfUnity` |
| K4b | `ħ_q = 1 − q⁻¹ < log q` for all `q > 1`, so the two ħ's never agree, and `(log q/ħ_q)² > 1` | **proved**: `one_sub_inv_lt_log`, `one_lt_sq_log_div_hbar` |
| K4c | matching `ħ = log q₀` needs `N = 2π/log q₀`; `≈ 60.22` | **probe** (a fact about the pinned `q₀`, not a theorem): the identity `ħ = log q ⇔ N = 2π/log q` is proved (`hbar_match_iff`); the value is the earlier probe's |

Interpretation, flagged as a **reading**: the family lives at `|q| = 1`, roots of unity; the
mass tower lives at real `q₀ > 1`. K4a/K4b say these are different points of the `q` plane and
different ħ normalisations, so no choice of `N` makes them coincide.

## 5. What a carrier would have to look like — options

Prose mirror of the choice the person may want to make. Nothing here is wired.

1. **Derivative readout (ħ-derivative of the log).** *Means:* define the mass-identity slope as
   `−∂_ħ log⟨4₁⟩`. *Costs:* `def:mass-identity` currently compares by value, so this changes the
   comparison from value to a derivative; Lean statements are already proved above. *Risks:*
   derivative in a discrete family is a difference quotient; the continuous ħ needs the
   Murakami–Yokota deformation `e^{(2πi+u)/N}` (library `arxiv-1002.0126v1`), proved for 4₁ only
   for small `u`. *Commits to:* the mass identity being a derivative, not a value statement.
2. **Leading-exponent (log) carrier.** *Means:* use `Vol/ħ` (the log) and take the extra `1/ħ`
   from elsewhere in the formula. *Costs:* the source of the extra `1/ħ` must be named.
   *Risks:* that factor is exactly what the current pin fits as `12` in `12·m_e`. *Commits to:*
   a second named object.
3. **q-tetrahedra (state-integral) route.** *Means:* the person's picture. Dimofte–Garoufalidis
   (library `arxiv-1202.6268v2`) write `⟨4₁⟩` as a state integral of two Faddeev quantum
   dilogarithms, one per tetrahedron, with `Vol = 2v₃`. *Reading, not proved:* each tetrahedron
   contributes `e^{v₃/ħ}`, so the exponent splits `Vol/ħ = 2·v₃/ħ`. This is the same exponent, so
   it does not escape K1/K2: it explains where `Vol` comes from, not how a value carries `1/ħ²`.
4. **A different object (twist/filling or Schläfli).** The Schläfli formula `dVol = −½Σℓ dθ`
   is itself a derivative of volume in an angle, structurally like option 1. *Reading, untested.*
5. **No-op.** The live proton pin keeps `12·m_e` (12 a fit) and `Vol/ħ²` stays a CAL-2 proxy.

*Recommendation (judgement, not a finding):* option 1, because it is the only readout the Lean
now shows to have the right order, and it is the energy reading the corpus already uses.

## 6. Lean index

| declaration | status |
|---|---|
| `kashaevSum_two`, `kashaevSum_three`, `kashaevTerm_last`, `kashaevTerm_nonneg`, `one_le_kashaevSum` | proved |
| `KashaevAsymptotic` (class) | content proved for 4₁ in the corpus; discharged by `kashaevAsymptotic_kashaev` |
| `tendsto_log_div`, `tendsto_log_diff`, `tendsto_hbar_derivative`, `not_valueCarrier` | proved, generic over the class |
| `not_kashaevValueCarrier_kashaev`, `tendsto_hbar_derivative_kashaev` | proved, unconditional |
| `kashaevSum_eq_kashaev` | proved (`kashaev_eq_sum`) |
| `real_gt_one_not_rootOfUnity`, `hbar_match_iff`, `one_sub_inv_lt_log`, `one_lt_sq_log_div_hbar` | proved |

## 7. Literature (library, read first)

- Kashaev 1997; Murakami–Murakami 2001 (colored Jones at `e^{2πi/N}`): `arxiv-1002.0126v1`.
- Garoufalidis–Zagier, quantum modularity of `⟨4₁⟩`: `arxiv-1905.02045v3`, `arxiv-1511.05628v1`
  (all summands positive for 4₁, so Laplace's method applies).
- Andersen–Hansen 2006: `arxiv-math-0506456v1`.
- Dimofte–Garoufalidis, gluing equations and state integrals: `arxiv-1202.6268v2`.
- Zagier, dilogarithm: `zagier-the-dilogarithm-function`; Neumann–Zagier 1985.

## 8. Leads, preregistered (written before any run)

- **L1 exponential growth from the finite sum, not from Laplace.** Prediction: provable from the
  Riemann sum of `log(2−2cos t)` against `Cl₂`; the corpus already did it, so this is closed.
- **L2 does `Vol` split as `2v₃` inside the Lean peak value?** Prediction: yes, since
  `VOL_4_1 = 2·Cl₂(π/3)` by definition. Test: state it as a lemma. Trivial, so low value.
- **L3 real-`q` continuation.** Prediction (reading): at `u = −2πi + t` the deformed volume
  `V₄₁(u) = Vol + a₂u²` (corpus `FigureEightComplexVolume`) stops being the hyperbolic volume;
  test: is the family at real `q` a different regime? Open; needs the owner's go.

Hand-off: the framing-weight thread is told that the volume sits in the log of the invariant and
reaches `1/ħ²` only through an ħ-derivative, so a volume-controlled conductance would need a
derivative readout, not a value one.
