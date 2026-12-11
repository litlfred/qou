# Mass tower: a chart that is both a class function and obeys the cut law, 2026-12-07

Owner request: preregister a search for a chart that is a braid-class function (like the production
centre chart `E_Z`, which closed N23 on 2026-12-04) and obeys the cut law `chart_chain` (like the trace
chart, `CentreTraceChart.traceChart_chain`). Follows `2026-12-07-chart-as-trace.md`. No production
number, content block or production script is changed. No measured value enters any statement or check.

## Literature checked

- **Markov trace uniqueness.** Jones, *Hecke algebra representations of braid groups and link
  polynomials*, Ann. Math. 126 (1987), Thm 5.1; Ocneanu in Freyd–Yetter–Hoste–Lickorish–Millett–Ocneanu,
  Bull. AMS 12 (1985): for each `z` a unique trace on `H_∞(q)` with `tr(x g_n) = z tr(x)`. A linear
  class function on the tower that is also Markov is therefore one of these; the trace itself is the
  only linear chart, and it is multiplicative across one-strand cuts (connected sum). A quadratic chart
  is needed to see more than `tr(a)`, and that is where the conflict sits.
- **Class functions on Hecke algebras.** Geck–Pfeiffer, *Characters of finite Coxeter groups and
  Iwahori–Hecke algebras* (2000), Ch. 8: trace functions on `H` (linear forms with `τ(hh') = τ(h'h)`)
  form a space of dimension the number of conjugacy classes, spanned by the irreducible characters
  `χ_λ`, and are determined by their values on minimal-length class representatives; Starkey's rule
  (in Geck–Pfeiffer §9) computes `χ_λ(T_w)` for type A. Any class-invariant chart built from linear data
  is a function of the `χ_λ(a)`. The Markov-weighted quadratic `Σ_λ w_λ χ_λ(a) χ_λ(s a)/d_λ` is exactly
  the production centre chart on these words (the transpose fixes `χ_λ`), already shown not to have the
  cut law (B1, ledger M5).
- **Central characters.** For central `z`, `ω_λ(z) = χ_λ(z)/d_λ`; symmetric polynomials in the Jucys–Murphy
  elements give the centre at generic `q` (Dipper–James 1987; Francis–Graham 2006). The centre is not nested along the tower
  (`Z(H_n) ⊄ Z(H_{n+1})`), so a chart through the centre does not intertwine with the inclusion: the
  commuting-square failure of `2026-12-07-chart-as-trace.md` (Popa 1983; Goodman–de la Harpe–Jones
  1989 §4.2).
- **Involutions.** Iwahori–Matsumoto (Publ. IHES 25, 1965): the algebra involution `T_s ↦ −q T_s⁻¹`
  exchanging the trivial and sign representations (`λ ↔ λ'`). Kazhdan–Lusztig (Invent. Math. 53, 1979):
  the antilinear bar involution (`q ↦ q⁻¹`, `T_w ↦ T_{w⁻¹}⁻¹`). Squier (Proc. AMS 90, 1984): the
  braid group is unitary only for an antilinear (q ↦ q⁻¹) form. At real `q₀ > 1` neither twist is a
  positive dagger.
- **Conjugation-invariant multiplicative quadratic forms.** The reduced norm of a central simple
  algebra of degree `d` is conjugation-invariant and multiplicative but has degree `d`; it is quadratic
  only in degree 2 (quaternion algebras), where it is `x̄ x` for the canonical involution. On `H_2`
  the sign-twisted reversal is exactly that involution: `s(x) x = N(x) · 1`. For `n ≥ 3` there is no
  such norm in degree 2 (Hurwitz: composition algebras have dimension 1, 2, 4, 8). The cut law asks for
  less than full multiplicativity (only across one-strand cuts), so Hurwitz does not by itself exclude a
  chart; the Lean no-go below is the precise statement.
- **Averaging.** Conjugation-averaging the trace chart over the braid image is not available (infinite
  group; the finite Hecke unit group is not available at generic `q`). The finite route is the
  Elrifai–Morton super summit set (ledger, ruled backup 2026-12-04 18:02Z); it does not apply to the
  P-cell words, which are Hecke combinations, not braids.
- **Library scan.** `scripts/library-question-scan.py "Hecke algebra class function Markov trace
  conjugation invariant quadratic form"`: top hits `black-samson-phd2010sp`, `hdr` (Geck),
  `arxiv-math-0405508v1` (Markov traces on Iwahori–Hecke algebras), Jones Bull. AMS 1985,
  `arxiv-0911.4494v2` (geometry of Markov traces), `arxiv-math-9806163v1` (weights of Markov traces).
  Verdict: background on traces and characters; titles and scan context only were checked; none states
  a conjugation-invariant quadratic chart with a cut law. Nothing on point.
- **Corpus.** `2026-12-04-mass-tower-unknowns-ledger.md` §"N23 research path: the bar anti-involution
  as dagger" already has the bar-dagger chart `R̂^ι` (class-invariant by construction; illustrative
  check; G-cell shadow at K = 20: `b(G) = −6.127`, unbinds the deuteron; `R̂^ι(bond.G, k = 5) = 0.45`),
  the SSS route and the centre projection (route 3, adopted). `2026-11-30-mtower-open-questions.md` Q7;
  `CentreAveragingRing.lean`; `2026-12-07-chart-as-trace.md`. Not in the corpus before this audit: the
  cut law and idle-strand law for `R̂^ι`, any statement of which paired charts can be class functions,
  and a no-go.

## Candidates and preregistration

`computations/probes/mtower/class_cut_chart/PREREGISTRATION.md` (commit `bc06086f63`, before any
number). Candidates `Z` (centre, production), `h` (trace chart, reversal dagger), `sq` (`J(W W)`),
`iota` (group-algebra star `σ ↔ σ⁻¹`, equal to the bar dagger on these words since every letter has
`d/h ∈ {0, −1, −1/2}`), `omega` (Hecke sign twist `σ ↦ −σ⁻¹`, the reversal composed with
Iwahori–Matsumoto), `tr2` (`|tr|²` only; `R̂ ≡ 1`, recorded, not computed). Probe
`class_cut_chart_probe.py`, output `class_cut_chart_probe.out.txt`; arb 360 bits.

### Two deviations from the preregistration, stated before the results

1. **Cut-law normalisation (ii).** The preregistered bar was `[k+1] R̂(x) = R̂(Y1) R̂(bond.Y2)`, taken
   from `chart_chain_normalised`. That is wrong for the production chart: `R̂ = [k+1]ⁿ Q/J²` is the
   ratio of the *normalised* Markov trace `τ = J/[k+1]ⁿ`, for which `chain_tr`/`chain_paired_tr` give
   `R̂(x) = R̂(Y1) R̂(bond.Y2)` with no interface factor (`chart_chain` itself). Under the preregistered
   form every candidate fails, including `h`, which Lean proves; the defect is then exactly
   `[k+1] − 1` (3.11 at k = 3). The gate below uses the normalised form; both are printed in the output.
   The docstring of `ChainChartFactorisation.chart_chain_normalised` identifies the production chart with
   `cᴺ · R`; the theorem is correct but that identification is not (production `R̂` is `R`). Flagged,
   not edited here.
2. **(v) kernel element.** The preregistration wrote `r = (σ₀ − l1/B)(σ₀ − l2/B)` for the stated
   condition `ρ₁(φ_B r) = 0`; that formula does not meet the condition. The probe uses
   `r = σ₀² − (l1 + l2) σ₀ + l1 l2`, which does (checked: `τ(r) = τ(r σ₁) = 0` to 10⁻¹⁰⁴).

## Results (pass/fail per preregistered check)

K = 6 for (iii) and N1–N3; k = 1..3 for (i), (ii). "PASS" = every arb ball of the difference contains 0.

| check | Z | h | sq | iota | omega |
|---|---|---|---|---|---|
| (i) class, 6 pieces × 4 conjugators × k ≤ 3 | PASS (≤ 5·10⁻¹⁰⁷) | FAIL (moves up to 1591 %) | PASS | PASS (≤ 1.2·10⁻¹⁰²) | PASS |
| (ii) cut law, 3 chains × k ≤ 3 (normalised) | FAIL (rel. defect 0.47) | PASS (≤ 9·10⁻¹⁰²) | FAIL (0.17) | PASS (≤ 6·10⁻¹⁰⁰) | PASS |
| (ii) as preregistered (`[k+1]` form) | FAIL | FAIL | FAIL | FAIL | FAIL |
| (iii) idle strand, k ≤ 6 | FAIL | PASS | PASS | PASS | PASS |
| N1 not constant | PASS | PASS | PASS | PASS | PASS |
| N2 `R̂ > 0` | PASS | PASS | FAIL (G, k = 4) | PASS | FAIL (every odd-length piece) |
| N3 `R̂ ≥ 1` (reported) | PASS | PASS | FAIL | FAIL (n, bond.n, bond.G at k = 5, 6) | FAIL |
| (v) function of the operator `ρ₁(W)` | — | yes (difference 0) | — | no (`ΔQ = 2.615`) | no (`ΔQ = 3.298`) |

Every prediction held except the cut-law normalisation (deviation 1). `omega = (−1)^m iota` on a word of
`m` letters, as predicted (p, n: 11 letters, negative; G: 6 letters, equal). Sample values, k = 1..3:
`R̂^ι(p) = 9.67, 71.8, 408`; `R̂^ι(G) = 1.0029, 1.060, 1.552` (= the ledger's shadow);
`R̂^h(p) = 4.04, 8.59, 14.2`; `R̂^Z(p) = 2.53, 3.98, 2.83`.

**(iv) Bindings.** Computed only where `x = 1/R̂` stays in the disc `|x| < q₀` of the slot function on
every piece: `Z` and `h` (same as the chart-as-trace audit: e.g. B(⁴He, G) = 0.7197 centre, 0.4827
trace). For `iota`, `sq`, `omega` `x` leaves the disc (listed in the output), so no K = 6 binding
exists; the ledger's K = 20 G-cell value for `iota` (`b(G) = −6.127`, unbound deuteron) stands.

**Gate.** With the normalised cut law, `iota` passes the preregistered gate ((i), (ii), (iii), N1, N2);
nothing else does. With the cut-law bar exactly as preregistered, no candidate passes.

## What is proved

`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/ClassCutChart.lean`, lean-direct
(Lean 4.24.0, restored cache), no `sorry`, over `CommRing R` (an `IsDomain R` hypothesis only where a
product must vanish), no field class.

| Theorem | Statement | Axioms |
|---|---|---|
| `paired_conj_of_central` | `s` anti-multiplicative, `s g · g` central ⇒ `tr(s(gag⁻¹) gag⁻¹) = tr(s a · a)` | propext |
| `paired_symm` | `tr ∘ s = tr`, `s` involutive ⇒ `tr(s u · v) = tr(s v · u)` | none |
| `central_of_paired_conj` | symmetric nondegenerate paired form, `2` cancellable, invariance under `Ad_g` ⇒ `s g · g` central | propext, Classical.choice, Quot.sound |
| `blk_mul` | on a block `P`, `a P + b gP` multiply as `R[g]/(g² − hg − 1)` | propext, Quot.sound |
| `block_twist_scalar` | `g` non-scalar on block `P`, `x` with the same Hecke relation, `xP = ζ(g − h)P` ⇒ `ζ = −1` | propext, Classical.choice, Quot.sound |
| `no_faithful_class_chart` | **no-go**: symmetric, faithful paired form (`tr(s x x) = 0 ⇒ x = 0`), `g² = hg + 1`, `h = q − q⁻¹ ≠ 0`, a simple block on which `g` is non-scalar ⇒ `tr(s a · a)` is **not** invariant under conjugation by `g`; witness: `(g + q⁻¹)P` is isotropic | propext, Classical.choice, Quot.sound |
| `hecke_twist` | `x = h − g` satisfies the Hecke relation and `x g = −1` (the forced scalar twist) | propext, Quot.sound |
| `grouplike_collapse` | `s gᵢ · gᵢ = cᵢ` central ⇒ `s w · w = c₁⋯cₘ` for every word | propext |

Together with `CentreTraceChart.traceChart_chain` (any anti-multiplicative, window-preserving `s`; no
additivity or linearity needed, so it covers the antilinear bar dagger) and `traceChart_idle`:

- every paired-trace chart `tr(s a · a)/tr(a)²` has the cut law and the idle-strand law;
- it is class-invariant under `g` if `s g · g` is central (always), and only if (symmetric,
  nondegenerate case);
- on an operator algebra with a simple block where a Hecke generator is non-scalar, a symmetric
  class-invariant paired form is isotropic, hence not faithful, hence not positive. In particular the
  faithful trace chart `h` is not a class function (this is the 58–84 %, here up to 1591 %);
- a class-invariant paired chart with scalar twists is, on every single braid, `ζ^e tr(1)/tr(w)²`: a
  `|tr|²` chart.

## What is open

- `iota` (= the bar dagger on these words) is the one candidate that passes (i)–(iii) with `R̂ > 0`.
  Its costs are exact, not numerical accidents: it is a function of the word in the braid group algebra,
  not of the operator `ρ_k(W)` ((v)); it is not positive (no Cauchy–Schwarz, `R̂ < 1` on n, bond.n,
  bond.G at k ≥ 5, so `x` leaves the slot-function disc); on braids it collapses to `[k+1]^{2n}/J_k²`;
  and the ledger's K = 20 shadow unbinds the deuteron. Adopting it would change every binding; that is
  an owner decision and nothing here adopts it.
- The no-go is stated for paired forms that are symmetric (`tr ∘ s = tr`, `s` involutive) and maps on
  the operator algebra. It does not cover non-symmetric forms such as `iota` (`tr ∘ ι` is the mirror
  image), nor quadratic charts outside the paired family (`sq`, `Z`); for those the evidence is the probe
  (`sq` and `Z` fail the cut law numerically), not a theorem. Scope (a): these constructions, alone, fail;
  no ingredient is excluded beyond the Lean statement.
- The block hypotheses of the no-go (a simple block where `g` is non-scalar, Schur on it) are true for
  `H_n(q)`, `n ≥ 3`, at generic `q`, and for the colour-k images; they are hypotheses in Lean, not
  discharged against `HeckeAlgebra` here.
- Colour `k ≥ 2` cut law: checked numerically to k = 3 for `h`, `iota`, `omega`; the Lean statement
  still needs the cabled trace to be a braided Markov tower (B2).

## Verdict

Within the natural family of paired-trace charts `tr(s a · a)/tr(a)²` (the family that carries the cut
law), class invariance and a faithful symmetric form exclude each other on any block where a Hecke
generator is non-scalar: proved in Lean. The class-invariant members exist (central twist), keep the cut
law and the idle-strand law, and the bar/star chart `iota` passes the preregistered gate once the
cut-law normalisation slip in the preregistration is corrected; but it is word-level rather than
operator-level, not positive, leaves the slot-function domain at k ≥ 5, collapses to a `|tr|²` chart on
braids, and was already found (ledger) to unbind the deuteron. No chart found here is a drop-in
replacement for the centre chart; N23, B1 and B5 keep their status.
