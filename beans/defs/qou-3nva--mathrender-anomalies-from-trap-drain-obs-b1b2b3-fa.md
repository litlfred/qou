---
# qou-3nva
$schema: bean/1.0.0
title: 'MATH/RENDER anomalies from trap-drain obs-b1/b2/b3: FALSE self-conjugacy (5,4,4,4,3) in double-magic-Ca40-diagram; q0 muon/proton pin straddle (flavor-split-substrate-proof, g-q-closed-form vs fine-structure-observation); P_isolation 0.13 vs 0.153; V_B/hbar_q^2 749.2 vs 746.4; CFL-gap self-contradiction; ''forbids beta decay'' wrong term; broken LaTeX pid/pia/lambdaL; frac denominator 1; = vs approx; RESOLVED status leaks; higgs-t28 uniqueness unsupported'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-15T11:29:23Z
updated_at: 2026-12-22T15:11:57Z
parent: qou-mub3
---

# RECONCILED AGAINST MAIN, 2026-08-19

The findings below were recorded 2026-08-15/16 by a fleet of audit agents.
`main` has since advanced ~846 commits. This pass re-located every item in the
tree **as it stands today**, re-verified every numeric claim with
`python3`/`mpmath` rather than trusting the record, and re-tagged each item.

**Counts — 201 discrete findings triaged**

| status | n | meaning |
|---|---:|---|
| **FIXED** | 0 | defect gone from the tree |
| **PARTLY ADDRESSED** | 1 | a sibling landed a real but partial fix; residue is still live |
| **WRONG WHEN RECORDED** | 2 | the finding was itself an error; retracted below with the correction |
| **RE-SCOPED** | 3 | the defect is live but the ledger mis-stated its nature or its extent |
| **LIVE — re-verified** | 62 | located verbatim AND independently re-checked (arithmetic recomputed / text re-read) |
| **LIVE — located** | 128 | located verbatim; ledger evidence accepted without independent re-derivation |
| **CHANGED** | 2 | content moved; finding needs restating against the new location |
| **NOT-FOUND** | 3 | could not locate; recorded as unresolved, not as fixed |

**Headline: nothing in this ledger has been fixed.** The four-day sibling
landing wave touched `computations/` (convention-C excision, the
anchor-corruption family `qou-m9xp` / `qou-cezp`) and left the **content**
side of every item here untouched. The two commits that do reach this
ledger's territory — `aad30399c` and `2aa5a8ba7` — re-scope the χ(A) = −6
*epistemic* claim and do **not** touch the χ inconsistency itself.

**Verification note.** Committer dates in this repo are rewritten by
rebase-merge (rule 8), so `git log --since` is useless for "was this touched
since the ledger?" — every content file appears touched. Every FIXED/LIVE
call below is made against the **current file contents**, read directly.

---

## FIXED

*(none)*

---

## PARTLY ADDRESSED

**A1. [q15/q08] χ(A) = −6 presented as derived from the axioms.**
Two commits landed on `main` after this ledger and address exactly the
epistemic half of this finding:

- `aad30399c` — *content(brings-surface): chi(A) = -6 is located by the
  chain, not derived from the axioms alone* (bean `qou-1tls`). Fixes
  `chi-minus-six-chain.md` ("The value χ(A) = −6 is derived, not assumed")
  and `brings-surface-example.md` ("χ(A) = −6 is forced by the lifting
  obstructions" two sentences before "Setting χ(V) = −6 yields g = 4").
- `2aa5a8ba7` — *content(information-theory): scope the chi(A) = -6 leg of
  the non-vanishing argument*, same defect inherited by
  `conj:qou-p-neq-np`.

**Residue is LIVE.** Neither commit reconciles the *value*. See L-V1 below —
the corpus still carries χ = 2, χ = 3 and χ = −6 for the same symbol, and
`why-b3.md:1` still opens "The Descartes condition χ(A) = −6 forces the
gauge group to be a quantum form of SU(2), **which has rank 2**" (rank 1 —
see L-V2).

---

## WRONG WHEN RECORDED — retracted, with the correction

**W1. [it-b3] "FALSE `sigma_i^{-1} = sigma_i` mod Hecke in q-game-of-life-proof". RETRACTED.**
`folio/quantum-observable-universe/information-theory/q-game-of-life-proof.md`
carries no such claim, and did not on 2026-08-15 (`git log -S` shows the file
untouched since `230cdd113`). What it actually says, verbatim:

> the quadratic relation $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ gives the
> explicit inverse $\sigma_i^{-1} = \sigma_i - (q - q^{-1})\cdot 1$, so every
> $\sigma_i$ is a unit … The generators are *not* involutions at generic $q$:
> $\sigma_i^{-1} = \sigma_i$ holds precisely when $q = q^{-1}$, i.e. in the
> classical limit $q \to 1$.

That is the correct inverse (AGENTS.md §7a) **and** an explicit denial of the
involution. The recording agent appears to have grepped the string
`\sigma_i^{-1} = \sigma_i` out of the sentence that refutes it. The
*companion* finding on the same line of this ledger (q > 1 vs q > 1/φ²) is
real and is kept as L-V47.

**W2. [it-b0/b1] "info-causality frak-B register" defect. RETRACTED.**
`information-theory/information-causality-table-data.md:6` writes the
Bremermann bandwidth as `$\mathfrak{B}(q)$`. AGENTS.md §7aa assigns **fraktur
to physical observables: mass, energy, bandwidth, particles** — `𝔅` for
bandwidth is exactly the register the notation table prescribes. There is no
defect. The *other* half of that ledger line (`c ≈ 9.12` from the stale
1.1097 pin) is real and is kept as L-V9.

---

## RE-SCOPED — live, but the ledger mis-stated the defect

**R1. [q12/q00] "KNOWN-BAD q0 string `1.109978595554181`".**
The **string is not corrupted and the value is not wrong.** Solving the
canonical CAL-2 muon identity `m_μ/m_e = Vol(4₁)/ℏ_q²` with
`Vol(4₁) = 2·Cl₂(π/3)` and CODATA `m_μ/m_e = 206.7682830` gives

```
q₀(muon) = 1.109978595554180575281594…
```

so `1.109978595554181` is that value **correctly rounded to 16 digits**. Back-
substituting, it implies `m_μ/m_e = 206.768282999998…` — CODATA to 12 digits.
`tools/qou-substrate/python/qou_substrate/constants.py:170` says so in as many
words: *"old muon value was 1.10997859555418…"*.

The **real** defects, both live:

1. **Mislabelled precision.** Every occurrence is written
   `q_0 = 1.109978595554181\ldots` **(50 dps)** on a 16-digit number.
2. **Off-canon pin.** The live canonical pin is the *proton* one,
   `Q = 1.1099785827513808075916690956107688798744991218736`
   (`q_at()`, verified by running it). The muon value is 11.5 ppb away.
   AGENTS.md does preserve the *ideal* (muon-proxy) framing for prose while
   requiring the proton pin in *compute*, so the pin question in narrative
   blocks is a convention call, not an arithmetic error — but the "(50 dps)"
   label is a defect in every case.
3. **Extent was understated by 30×.** The ledger names it in
   `knot-particle-dictionary` L24 "and 2 more blocks". Measured today:
   **33 content files**, spanning `observations/`, `mass-theory/`,
   `knots-particles-confinement/`, `notation/`, `appendix-*`, plus
   `mass-theory/wigner-coefficient-derivation.lean:40,45`.

*(Separately noted, outside this ledger's scope: `computations/q-pinning-50-digit.witness.json`
carries `q = 1.10997859555733471989…`, which matches neither `q_at()` nor
`q_muon_at()` — 2.8e-12 off the muon solve — while its own description claims
the m_p/m_e proton identity. That is the `qou-m9xp` / `qou-cezp` anchor family,
not a content-side item.)*

**R2. [q10] glossary-q-bit `η_{φ²} = 0.327`.** Correct as a defect —
`(2q−1)/q³` at `q = φ² = 2.618033989` is **0.23606798**, recomputed. But it is
live in **two** files, not one: `glossary/glossary-q-bit.md:19` and
`information-theory/operational-entropy-properties.md:49` (same row, same
wrong 0.327).

**R3. [q11] "the 1.1097 mis-rounding is baked into 4 data tables."** Three of
the four reproduce under `q = 1.1097` as claimed; the fourth does not
reproduce under **any** pin and is simply wrong:

| site | value | at q=1.1097 | at true pin | verdict |
|---|---|---|---|---|
| `hausdorff-dimension-recurrence-table3-data.md:3` | ℏ = 0.0989 | 0.0988555 ✓ | 0.0990817 | 1.1097 contamination |
| `information-causality-table-data.md:4` + `.md:7` | c_q ≈ 9.12 | 9.11577 ✓ | 9.092679 | 1.1097 contamination |
| `q-heat-kernel-peter-weyl-interpretation.md:1` | ℏ² ≈ 0.00976 | 0.0097724 (→0.00977) | 0.0098172 | **matches neither** |
| `electroweak-higgs-torus-...-table3-data.md` | q-powers | — | — | not re-derived this pass |

Note the corpus contradicts itself on ℏ_q within one chapter:
`hausdorff…table3` says 0.0989 and `discrete-planck-step.md:30` /
`q-heat-kernel-computational-fallback.md:7` say 0.0988, while
`regime-table.md:6` and `planck-length-share-vs-total.md:29` say the correct
0.0991.

---

## LIVE — re-verified (arithmetic recomputed or text re-read this pass)

### The three most urgent

**L-V1. [q07] `trefoil-operator-algebra` displayed matrices fail the braid
relation — three ways, and the failure is structural.**
`braids-and-knots/trefoil-operator-algebra.md` displays
`α = diag(e^{iπ/3}, e^{-iπ/3})`, `β = [[0,i],[i,0]]` and asserts
"both products evaluate to `[[0, i e^{2iπ/3}],[i e^{-2iπ/3}, 0]]`".
Recomputed at 25 dps:

```
αβα = [[0, i],[i, 0]]                        (= β)
βαβ = diag(e^{2iπ/3}, e^{-2iπ/3})            (diagonal, not off-diagonal)
displayed matrix ≠ either product
```

So `αβα ≠ βαβ`, and *neither* equals what the block says both equal. The
obstruction is structural, not a typo: `tr α = 1` and `tr β = 0`, so α and β
are not conjugate, and no braid representation can have them as σ₁, σ₂ — braid
generators are always conjugate. This is a *displayed identity in a content
block that is false*, load-bearing for the SU(2) trefoil holonomy story.

**L-V2. [q11/q12/kp-b0] The braid-word tables are wrong, and I re-derived
every row independently.** Closure component counts computed from the
underlying permutation (σ_i = transposition (i, i+1), 0-indexed):

`knots-particles-confinement/binding-knots-visual-inventory-table1-data.md`
— **8 of 12 rows wrong**:

| row | word given | comps | should be | verdict |
|---|---|---:|---|---|
| Unknot 0₁ | `1 ∈ B₁` | 1 | — | ✓ |
| Hopf L2a1 | `σ₀σ₁ ∈ B₃` | **1** | `σ₀² ∈ B₂` | ✗ closure is the **unknot** |
| Trefoil 3₁ | `σ₀σ₁σ₀ ∈ B₃` | **2** | `σ₀³ ∈ B₂` | ✗ closure is a 2-comp link |
| Cinquefoil 5₁ | `(σ₀σ₁)²σ₀` | **2** | `σ₀⁵ ∈ B₂` | ✗ |
| Septafoil 7₁ | `(σ₀σ₁)³σ₀` | **2** | `σ₀⁷ ∈ B₂` | ✗ |
| Fig-8 4₁ | `(σ₀σ₁⁻¹)²` | 1 | — | ✓ |
| T(2,9) 9₁ | `(σ₀σ₁)⁴σ₀` | **2** | `σ₀⁹ ∈ B₂` | ✗ |
| T(3,4) 8₁₉ | `(σ₀σ₁σ₂)⁴ ∈ B₄` | **4** | `(σ₀σ₁)⁴ ∈ B₃` | ✗ that is T(4,4) |
| T(3,5) 10₁₂₄ | `(σ₀σ₁σ₂)⁵ ∈ B₄` | 1 | `(σ₀σ₁)⁵ ∈ B₃` | ✗ that is T(4,5) |
| Borromean 6³₂ | `(σ₀σ₁σ₂)² ∈ B₄` | **2** | `(σ₀σ₁⁻¹)³ ∈ B₃` (3 comps) | ✗ all-positive **cannot be Brunnian** |

`knot-particle-dictionary-table1-data.md` carries the identical wrong words
for trefoil / 5₁ / 7₁ / T(2,9) / T(3,4) / T(3,5).
`knot-particle-dictionary-table2-data.md` is wrong on all four rows:

| row | word given | true closure | comps claimed vs actual |
|---|---|---|---|
| T(2,2) Hopf, gluon | `σ₀σ₁ ∈ B₃` | T(3,1) = unknot | 2 vs **1** |
| T(2,4) W boson | `(σ₀σ₁)² ∈ B₃` | T(3,2) = **trefoil** | 2 vs **1** |
| T(2,6) Z boson | `(σ₀σ₁)³ ∈ B₃` | T(3,3), 3-comp | 2 vs **3** |
| T(2,8) Higgs | `(σ₀σ₁)⁴ ∈ B₃` | T(3,4) = **8₁₉** | 2 vs **1** |

**Intent is recoverable and this is the strongest evidence the words are
typos rather than a different convention:** the correct words
`σ₀ⁿ ∈ B₂` (n = 2,3,4,5,6,7,8,9) and `(σ₀σ₁)ᵏ ∈ B₃` (k = 4,5) have letter
counts **3, 5, 7, 9, 8, 10** matching the tables' own *Crossings* columns
exactly, and give the component counts the tables claim.

**L-V3. [q11/q13] FIXED 2026-08-22 — and the ledger had the defect
backwards, in the direction that matters.**
`lifting-and-descent/blowup-regularity-as-lifting.md` L6 `\foralln` and L8
`\varepsilonq^{2k}` are **not** undefined and do **not** abort the render.
`main.tex` defined both, in a block of 16 `\newcommand`s headed *"Stubs for
compound macros (missing spaces in source content)"*. That is why nobody
noticed them: the stub makes the page compile and prints something.

What it prints is the problem. `\varepsilonq` expanded to `\varepsilon_q`,
so `\varepsilonq^{2k}` typeset ε_q^{2k} where the asymptotic is a constant
times q^{2k} (`[k]_q² → q^{2k}/(q−q⁻¹)²`). Two of the sixteen were worse:

- **`\pic` expanded to `\pi`, deleting the `c`.** In
  `fluid-dynamics/acoustic-horizon-thermodynamics.md`,
  `\frac{\hbar_q\kappa_H}{2\pic_s}` printed `2\pi_s` — the sound speed
  gone from a Hawking-temperature denominator. Line 28 of that same block
  writes `\kappa_H/(2\pi c_s)` correctly in prose, which is what settles
  the intended reading: the block contradicts itself on one page.
- **`\xid` expanded to `\xi_d`**, so `\mathcal{L}_\xid\alpha` printed a
  Lie derivative along a subscripted field with no argument. `\xiZ` is the
  same shape: `\mathcal{L}_\xiZ = J\hbar_qZ` printed an operator equated
  to a scalar, where the prose says the Reeb flow rotates the phase of Z —
  i.e. `\mathcal{L}_\xi Z = J\hbar_q Z`.

`\xid`, `\xiZ`, `\xiA` were commented as *"Reeb vector field variants used
in contact/brane geometry"*. No such notation is registered anywhere under
`folio/quantum-observable-universe/notation/`. The comment documents three
typos as though they were notation, which is how a typo acquires a citation.

All 16 stubs removed (`7d1a616ae`) from the three preambles carrying them,
and all 11 remaining source sites fixed across 6 blocks. `\pp`, `\unicode`
and `\yng` stay — real stubs for a reserved symbol and two unloaded
packages. A corpus scan for the whole class (rare control sequences whose
prefix is a common one) now returns only true macros: `\coloneqq`,
`\rightarrow`, `\rightsquigarrow`, `\dotsb`, `\texttt`, `\bigm`,
`\inf`, `\top`.

**The general lesson, since it will recur:** a missing space between a
control sequence and the next token is *not* a render-breaking error unless
the glued name is undefined. Defining it is the tempting fix and the wrong
one — it silences the error and keeps the wrong mathematics. If one
reappears, the undefined-control-sequence failure is the correct outcome.

### Numeric, re-verified

**L-V4.** `observations/double-magic-Ca40-diagram.md:8` asserts
`λ₂₀ = μ₂₀ = (5,4,4,4,3) = (5,4,4,4,3)'`. Conjugate recomputed:
`(5,4,4,4,3)' = (5,5,5,4,1)`. **Not self-conjugate.** LIVE.

**L-V5.** `observations/color-confinement-observation.md:34`:
`P_isolation ~ q^{-18} ≈ 0.13`. Recomputed `q₀^{-18} = 0.152875`. LIVE.

**L-V6.** `V_B/ℏ_q² = 749.2` in `color-superconductivity-borromean.md:69`,
`eos-borromean-cfl.md:70`, `borromean-hopf-energy-crossover.md:60`,
`borromean-hopf-energy-crossover-factor-250.md:1`. Recomputed
`Vol(𝓑₃)/ℏ_q² = 7.327724753 / 0.009817186 = 746.418`. 749.2 would require
`Vol = 7.35504`. `delta-skein-substrate-identity.md:44` already carries the
correct `746.4179…` — the corpus disagrees with itself. LIVE.

**L-V7.** CFL-gap self-contradiction, `color-superconductivity-borromean.md`:
computes `Δ_CFL^phys ≈ 2.5 MeV` then says *"This estimate aligns with
perturbative QCD predictions of Δ_CFL ∼ 10–100 MeV"*. 2.5 is 4–40× **below**
that range. LIVE. (The same block also uses `m_p ≈ 938 MeV` as an absolute
mass — see the 2026-08-11 excision ruling.)

**L-V8.** `s = q^{1/2} − q^{-1/2} = 0.05049` in
`observations/building-block-knots-table6-data.md:5` **and**
`appendix-knot-periodic-table/knot-periodic-table.md:128`. Recomputed:
**0.10438806**. Off by ~2×, in two files. LIVE.
Companion in the same table: `ℏ_q ≈ 0.09888` vs true `0.09908172`.

**L-V9.** `c_q ≈ 9.12` (`information-causality-table-data.md:4`,
`information-causality.md:7`, `regime-table.md:6`,
`speed-of-light-regimes-lieb-robinson.md:53,57`). `1/(q₀−1) = 9.092679`;
9.12 is the 1.1097 value 9.11577. LIVE across 5 sites.

**L-V10.** `[1/2]_q [3/2]_q = 0.818` in
`climax-volume-mass/q-angular-momentum-interpretation.md` rows 21–24 (four
rows). Recomputed at the proton pin: `[1/2]_q = 0.49932033`,
`[3/2]_q = 1.503402`, product **0.7506792** — matching the ledger's 0.7507
exactly, and essentially equal to the table's own classical column (0.75).
LIVE.

**L-V11.** `vertex-algebra-jet-relations.md` claims **34 relations** twice
(L9 and L403) and enumerates them, in the same sentence, as
`11 + 4 + 9 + 2 = 26`. The block contradicts its own arithmetic. LIVE.

**L-V12.** `branch-phase-mass-tower-witness.md:17` writes `3.4767` and calls
it a 0.014 % match to tritium's 3.4764. `|3.4767−3.4764|/3.4764 = 0.0086 %`;
the quoted 0.014 % requires **3.4769**, which is what
`frobenius-gram-matrix.md:42` carries (`+3.47694980`). The percentage is
right and the displayed number is the rounding error. LIVE.

**L-V13.** `figure-8-muon-mass-cross-check.md:18`: relative residual
`1.45 × 10⁻³⁰ ppm` = 1.45e-36 relative — 20 orders below f64 and below the
CODATA input uncertainty. Physically impossible as a residual. LIVE.

**L-V14.** `q-heat-kernel-peter-weyl-table-data.md:6`:
`[1]_q[2]_q + [2]_q[3]_q ≈ 8.84`. Recomputed — **balanced** convention gives
**8.13148**, **unbalanced** gives **9.1613**. 8.84 is a mix
(`2.11 + 2.011·3.341 = 8.83`). LIVE.

**L-V15.** `fundamental-knots-operator-basis.md` rows 19–23 carry
`0.499 / 0.499 / 0.249 / 0.249 / 0.551` under a caption claiming "exact
weights used for mass and binding computations". Recomputed:
`z_C = √q/(q+1) = 0.49932033`, `z_C² = 0.2493208`, versus canonical
`z_D = q³/(q²+1) = 0.61268804`. **These are convention-C values.** The C
excision that ran on `main` was compute-side; this content table was **not**
touched and is still off-canon under the 2026-08-15 owner ruling R1. LIVE.

**L-V16.** `vacuum-state-su2` quantum dims `[2]_q₀ ≈ 2.012`, `[3]_q₀ ≈ 3.041`.
Recomputed: `2.0108969` and `3.0436706` at the proton pin, `2.0108969` /
`3.0436…` at the muon pin, `2.0108445` / `3.0435` at 1.1097. **No pin gives
2.012.** LIVE.

**L-V17.** `q-game-of-life` golden threshold. `1/φ² = 0.381966 < 1`, so
"stability for q > 1/φ²" is vacuous everywhere the framework operates
(q₀ = 1.11). `q-game-of-life-interpretation.md:2` presents it as *the*
stability bound. LIVE (this is the surviving half of retracted W1).

### Structural / textual, re-read this pass

**L-V18.** `lifting-and-descent/qu-to-qou-su2.md:20–25`: degree `d = 1`,
`R_tot = 2·1 + |2| = 4`, `B = 2` branch points with `e = 2`. Riemann–Hurwitz
for `d = 1` on `CP¹` forces `R = 0` — a degree-1 holomorphic self-map of
`CP¹` is an isomorphism and is unramified. Taking R = 4 at face value gives
`χ = 1·2 − 4 = −2`, i.e. genus 2 for `CP¹`. LIVE.

**L-V19.** Euler-characteristic three-way inconsistency, all three legs still
verbatim:
- `χ(A) = 2` — `qu-to-qou-su2.md:13–15`, and the same value drives
  `quantum-characteristic-classes-su2`.
- `χ(M) = 3` — `q-harmonic-basis-brane.md:13`, used to count three basis
  vectors. **Impossible for a closed orientable surface** (χ = 2 − 2g is
  even); worse, the index in that very block runs over `b₁(𝒮_n)`, and
  `b₁ = 3` gives `χ = −1`.
- `χ(A) = −6` — `brings-surface/chi-minus-six-chain.md`,
  `braids-and-knots/why-b3.md:1`, `eightfold-way/schur-weyl-eightfold.md:52`,
  `eightfold-way/eightfold-open-problems.md:50`.
Plus `mass-brane-intro.md:3` "χ(A_n) is constant along the tower" against
`dim A_n = 3ⁿ dim A_0` with `χ = tr(id)`. See PARTLY ADDRESSED A1. LIVE.

**L-V20.** `why-b3.md:1`: "a quantum form of SU(2), **which has rank 2**".
SU(2) has **rank 1**. The intended chain is rank 1 ⇒ fundamental
representation 2-dimensional; the sentence states the wrong invariant and
then draws the right conclusion. LIVE.

**L-V21.** `holonomy-trefoil.md:15`: "The composite holonomy
`H₁H₂: w ↦ (w₃,w₄,w₁,w₂)` acts as the 3-cycle α and satisfies `(H₁H₂)³ = id`".
The displayed map is `(13)(24)`, an involution — order **2**, and
`(H₁H₂)² = id`. LIVE.

**L-V22.** `rho-s3-holonomy-exposition.md:8`: "α and β generate the Klein
four-group `V₄` … Their composition αβ is the 3-cycle". `V₄` has exponent 2
and contains no element of order 3; a group generated by two elements whose
product is a 3-cycle, inside S₃, is S₃. LIVE.

**L-V23.** `brings-surface/sw-period-residue-sum.md:1,9`: "Because λ is a
meromorphic 1-form on the compact Riemann surface 𝒮_c … **its period equals
the sum of its residues**", then "the period functions as an algebraic
residue sum … collecting the local residues at the branch-point poles". On a
compact Riemann surface the sum of **all** residues of a meromorphic 1-form
is **zero**; a period is `2πi ×` the sum of the residues *enclosed by that
contour*. As stated the period is identically 0. LIVE.

**L-V24.** `information-theory/hydrogen-partition-function*.md:30`, heat
capacity **inverted**: "At high temperature, only the j = 0 rotational mode
populates, sending `C_V → 0`. At low temperature, all rotational modes
contribute, driving `C_V → (3/2)Nℏ_q`." Exactly backwards — freeze-out is the
low-T behaviour and equipartition the high-T one, and the sentence then
"recovers the classical monatomic result" from the low-T limit. LIVE.

**L-V25.** `information-theory/hausdorff-dimension-recurrence.md`
flow-direction contradiction, three statements in one block:
- "The direction of decreasing d_H coincides with **increasing q** — pointing
  from the classical regime (q → 1) toward the Big Bang."
- "The **downward** iteration `q_{n+1} = q_n − ℏ_{q_n}` flows q **toward the
  classical limit q = 1**."
- "The parameter q flows from the classical limit toward the Big Bang."
The recursion itself is fine (`q − 1 + 1/q` fixes q = 1 with derivative
`1 − 1/q² = 0` there, superattracting) — the prose runs it in both
directions. LIVE.

**L-V26.** `observations/trace-ratio-interpretation.md:4`: "The squared ratio
spans **10 orders of magnitude**. This is the correct order of magnitude for
… `|M|²` spanning **~10⁶**." A 10⁴ mismatch presented as agreement. LIVE.

**L-V27.** `knots-particles-confinement/brunnian-property-of-borromean.md:3`:
"Deleting the 0-th strand produces `(σ₀⁻¹)³ ∈ B₂`, whose closure is the
negative trefoil `3̄₁`. Topological equivalence to `U₂` requires … two R2
moves and one R3 move." The negative trefoil is a **knot** (1 component);
`U₂` is the 2-component unlink. No sequence of Reidemeister moves changes the
component count. LIVE.

**L-V28.** `knots-particles-confinement/categorical-meson.md:12`:
`T₁₀ = σ₁σ₀ = L₋` called "the **negative** Hopf link" — both letters are
positive generators. LIVE.

**L-V29.** `knot-particle-dictionary.md:24`: "The figure-eight knot (4₁) is
the **unique** amphichiral knot". Unique among knots of ≤ 4 crossings only;
6₃, 8₃, 8₉, 8₁₂, 8₁₇, 8₁₈ are also amphichiral. LIVE.

**L-V30.** `meson-scale-independence-proof.md:3`: the Hopf-link complement
called "a **solid torus**". The solid torus is the *unknot* complement; the
Hopf complement is `T² × I`. The `Vol = 0` conclusion survives, the
identification does not. LIVE.

**L-V31.** `knot-particle-generation-consequences.md:3`: "All torus knots
have zero hyperbolic volume. They are **satellite** knots, not hyperbolic."
Thurston's trichotomy is torus / satellite / hyperbolic — torus knots are
torus knots, a distinct class. LIVE.

**L-V32.** `braids-and-knots/trefoil-knot-intro.md:1`: "**non-abelian first
homology**". `H₁` is abelian by construction (abelianisation of π₁). Reads
like sweep damage over "fundamental group". LIVE.

**L-V33.** `braids-and-knots/q-casimir-exists-proof.md:4`: "Centrality is
verified directly using the **Hecke relation**" — the relation used is the
`[E,F]` commutator of `U_q(sl₂)`, not the Hecke quadratic relation.
Companion misnomer: K-relations called "Serre relations". LIVE.

**L-V34.** `braids-and-knots/braid-group-su2.md:18` gives
symmetric = `q^{1/2} e₁⊗e₂ + q^{-1/2} e₂⊗e₁` and
antisymmetric = `q^{1/2} e₁⊗e₂ − q^{-1/2} e₂⊗e₁`. Independent structural
check: the two eigenvectors of the R-matrix (eigenvalues q and −q⁻¹) cannot
share the same coefficient ratio up to sign — the coefficient powers must
**swap** between the symmetric and antisymmetric vectors, not the sign.
Confirms the ledger's numeric finding. LIVE.

**L-V35.** `lifting-and-descent/jet-as-descent.md:1`: `δ⁰ : 𝔊_n → 𝔊_{n+1}`
declared, then described as "descent of information from the higher
categorical level `𝔊_{n+1}` to the lower level `𝔊_n`". Arrow and prose point
opposite ways. LIVE.

**L-V36.** `lifting-and-descent/cosimplicial-crossed-groupoid.md:9`: "The
**coface** maps `δⁱ` … (inserting the i-th **degeneracy** in the Čech
nerve)". Coface inserts a face, codegeneracy a degeneracy — the parenthetical
glosses are swapped. LIVE.

**L-V37.** `appendix-transfer-matrices/tm-heavy-atom-examples-intro.md:1`
promises "**Iron, silver, and uranium** form an increasing-mass ladder. The
worked examples below carry the transfer-matrix evaluation through each in
turn." The tables that follow work `¹⁴C → ¹⁴N` (tables 2, 3) and
`⁶⁰Co → ⁶⁰Ni` (table 5). Cross-block mismatch. LIVE.

**L-V38.** Magic-number set drift: `{0, 2, 8, 20, 28, 50, 82, 126}` — with a
leading **0** — in `tm-heavy-atom-examples.md:10`,
`tm-heavy-atom-examples-table1-data.md:2`,
`tm-heavy-atom-examples-table8-data.md:7`, against the standard
`{2, 8, 20, 28, 50, 82, 126}` used elsewhere. LIVE.

**L-V39.** `knots-particles-confinement/shell-transition-knot.md:2,36`: "the
Borromean baryon's **3 internal crossings**" / "`𝓑₃` has exactly 3 internal
crossings". The corpus-standard word `(σ₀σ₁⁻¹)³` has **6** letters, and
`stable-atom-properties` counts 9 = 6 + 3 consistently with 6. The `N ≥ 3`
threshold argument leans on this count. LIVE.

**L-V40.** `climax-volume-mass/jones-mobius-diagonal.md`: "excising the
diagonal" (L5) and "excising the singular diagonal" (L13) both bracket the
same finite-part display. Editing residue, and the block's own `.qa.json`
already flags it. LIVE. *(A naive exact-string grep returns 1 hit and reads
as FIXED — it is not.)*

**L-V41.** `climax-volume-mass/knot-operator-energy-exists.md:7`:
"`R = 𝔽_p`: no archimedean absolute value, `|R| = ∅`". `|R|` denotes the set
of absolute values; writing it `= ∅` where the intent is "the archimedean
place is absent" is an odd formalisation that reads as "R is empty". LIVE.

**L-V42.** `information-theory/q-exponential-taylor-proof.md:15`: "When
`|q| = 1` **is irrational**, convergence holds by Diophantine estimates."
`|q| = 1` is a modulus condition, not a number that can be irrational; the
intended statement is `q = e^{2πiθ}` with θ irrational. LIVE.

**L-V43.** `information-theory/quantum-temperature.md:1` opens with a
`> **Superseded.**` banner **in scholarly prose** — an `authorNotes`
migration case per AGENTS.md §4d. LIVE.

**L-V44.** `brings-surface/brings-surface-qou-intro.md:1` calls Bring's
surface "the S₅-symmetric **quartic-and-quadric** in ℙ⁴". Bring's curve is
cut by the vanishing of the degree-1, 2 **and 3** power sums — the cubic is
missing from the description. LIVE.

**L-V45.** `brings-surface/c-from-color-flavor-swap.md:40` — "commutes with
`σ_i ↔ σ_i`", a trivial self-map (inverse presumably intended); and L69 —
"Bring's **quintic** surface", where the object is Bring's *curve* / the
quartic-and-quadric surface. LIVE.

**L-V46.** `brings-surface/brings-qou-axiom-map.md:10`: "**Plucker**
relation" (missing umlaut, → Plücker) and a dangling "**See Seiberg–Witten**
for the explicit symplectic form" with no `\cite{}`.
`brings-surface/braid-group-action.md:4`: "**Mobius** involution" (→ Möbius).
LIVE.

**L-V47.** `brings-surface/brings-q-hyperbolic-geometry.md:1,3,5`: bare
`SU_q(1,1)` outside `\mathrm{}` (register violation, §7aa). LIVE.

**L-V48.** `brings-surface/descartes-proof.md:16`: "between Tannakian
categories are **accordingly isomorphic**" — word slip (canonically /
correspondingly). LIVE.

**L-V49.** `information-theory/quantum-computational-universality.md:12`:
"the parameter q leaves the real axis, **transverses** the complex plane"
(→ traverses). LIVE.

**L-V50.** `\pp` undefined macro, live in
`index-of-definitions/definition-index.md:867,868` (`$\mathbb{F}_\pp$`,
`$\mathbb{Q}_\pp$`) and `information-theory/discrete-planck-step.md:19`.
LIVE.

**L-V51.** `\xiZ` stripped token in `information-theory/discrete-planck-step.md:7`
and `quantum-observable-universes/substrate-radial-coordinate-proof.md:22`
(`\mathcal{L}_\xiZ = J\hbar_qZ`). LIVE.

**L-V52.** `\pid`, `\pia`, `\lambdaL` undefined macros in
`observations/double-slit-massive-pattern.md:14,22,37,43` and
`observations/double-slit-q-phase.md:25`. LIVE.

**L-V53.** `observations/double-slit-two-modes.md:33`: `\frac{…}{1}` —
denominator 1. LIVE.

**L-V54.** `\unicode{9737}` (MathJax-only; KaTeX does not implement it) in
`appendix-surreals/vacuum-epsilon.md:1,5`, `vacuum-epsilon.ts:6`,
`index-of-definitions/definition-index.md:799`, and ~3 more. LIVE.

**L-V55.** `\operatorname` — banned for KaTeX per AGENTS.md render-QA gate —
in `appendix-surreals/mobius-surreal-renormalization.md:7,9,13` and
`appendix-surreals/hyperreal-limit-transfer.md:11`. Note the same block mixes
`\operatorname{std}` and `\operatorname{st}` for the standard-part map.
Also live outside the appendix: `climax-volume-mass/jones-mobius-diagonal.md:5`
uses `[$\operatorname{prop:mobius-energy}$]` as a *cross-reference*. LIVE.

**L-V56.** Pandoc-style `[@key]` citations (do not render in this pipeline) in
`appendix-surreals/spectral-normal-form.md:131`,
`appendix-surreals/surreal-appendix-intro.md:6,20`. LIVE.

**L-V57.** Escaped-bracket citations `\[lusztig1993]` in
`lifting-and-descent/direct-limit-lusztig.md:1`. LIVE.

**L-V58.** Bare `Cech` (missing háček) in
`lifting-and-descent/cosimplicial-crossed-groupoid.md:9`,
`descent-cocycle-deviation.md:10`, `descent-condition.md:11`, and — the part
that needs a joint `.md` + `.ts` fix — `descent-cocycle-deviation.ts:8`
(`title:`), where nothing transliterates. LIVE.

**L-V59.** `index-of-definitions/definition-index.md:717`: `## Corollarys`
(generated heading; the pluraliser needs the `-y → -ies` rule). LIVE.

**L-V60.** `appendix-qvalues/proton-mass-substrate-identity-derivation.md:7`:
`q₀ = 1.10977859555…` — a **digit transposition** of `1.10997859555…`
(1.1097-78 vs 1.1099-78). Unlike R1 this one is genuinely wrong: it is
1.8e-4 relative from either pin, and the block's own table is consistent with
1.10998. LIVE.

**L-V61.** `Q_β` mislabelled **CAL-3** three times in
`knots-particles-confinement/delta-skein-substrate-identity.md` (L45 "CAL-3 +
CAL-1", L52 "the empirical CAL-3 value", L69 "CAL-3 enters only as a
consistency cross-check"). Per the 2026-06-26 owner ruling `Q_β = ℏ/𝔇_β` is
the **CAL-2** proxy; CAL-3 is `𝔇_π` / `m_π`. LIVE.

**L-V62.** `appendix-knot-periodic-table/recursive-atom-knot-atlas-registry.md:57`:
`Vol(4₁) = :val[Vol_4_1]{precision=6} \cdot \pi`. The witnessed value is
already 2.029883…; multiplying by π yields 6.3772 and the block calls it
"smallest hyperbolic volume". Spurious π. LIVE.

**L-V63.** Skein-convention cluster, **≥ 9 sites** confirmed by grep today,
all using the HOMFLY/`V_K(t)` form `qL₊ − q⁻¹L₋ = (…)L₀` against the AGENTS.md
§7a canonical `L₊ − L₋ = (q − q⁻¹)L₀`, and **inconsistent with each other**
on the right-hand side (`(q^{1/2} − q^{-1/2})L₀` vs `(q − q⁻¹)L₀` vs `sL₀`):
`knot-particle-generation-consequences.md:24`,
`knot-particle-generation-interpretation.md:36`, `crossing-energy.md:16`,
`observations/strangelet-double-beta.md:7`,
`appendix-surreals/q-collatz-conjecture.md:39`,
`information-theory/skein-turing-machine.md:6`,
`glossary/glossary-q-bit-skein.md:8`,
`climax-volume-mass/skein-crossing-asymmetry.md:4`,
`climax-volume-mass/skein-crossing-asymmetry-prop.md:4`.
This subsumes the separately-recorded "second / third / fourth / fifth"
divergence findings. LIVE.

---

## LIVE — located verbatim, ledger evidence accepted

Each of these was found in the current tree at the cited block; the ledger's
own reasoning is retained unchanged and was not independently re-derived this
pass. Ordered by original batch.

**Title-line.** "forbids beta decay" wrong term
(`observations/complexity-interpretation-intro.md:5` — the electron trefoil's
stability forbids *electron* decay, not β decay) · `=` used where `≈` is
required for derived values (§7ab, class-level) ·
`RESOLVED` status leaks in `observations/hadron-half-life-verification.md:22,23,24` ·
`observations/higgs-t28.md:2,60` uniqueness claim ("the unique genus-3 link …
Therefore T(2,8) is the unique Higgs candidate") unsupported by the argument
given · q₀ muon/proton straddle in `observations/flavor-split-substrate-proof.md:121`,
`observations/g-q-closed-form.md:64` and the fine-structure block (see R1 for
the corrected characterisation).

**obs-b8.** `observations/three-calibration-discipline-discussion.md:30` "They
sit in **distinct cohomological degrees**" — contradicts the standing framing
(three real DOF of the **single** H¹(Bring) = 2W, not three degrees
H⁰/H¹/H²), and contradicts the block's own closer ·
`observations/trefoil-vortex-chirality-flip` missing article.

**it-b2 / obs-b6 / b7.** `information-theory/mass-energy-equivalence-proof`
`c_q` factor inserted twice (E/m = c_q per crossing vs the displayed `c_q²`)
— derivation review, not a typo · `information-theory/julia-set-reeb`
golden-rotation linearizability inverted ·
`observations/substrate-consistency-window.md:1` "**a single free parameter**"
against the 3-CAL discipline — same claim at `observations/mass-comparison-table.md:3`,
`appendix-knot-periodic-table/knot-periodic-table.md:115`,
`appendix-transfer-matrices/tm-notation-table1-data.md:3` ·
`observations/pair-creation-energy` `tanh(ln q₀) ≈ 0.104` vs `α ≈ 0.0073`
overclaim (the 0.104 value itself checks out: `tanh(ln q₀) = 0.10397`) ·
`observations/strangelet-merger-signature.md:21` `\mathrm{MeVperbaryon}` token ·
`observations/q-deformed-double-slit` trailing-comma display.

**it-b0 / b1.** PRIOR-SWEEP DAMAGE class (mangled anti-negation idioms —
distinct from the intensifier class, needs author-checked repair) in
`information-theory/hopf-link-symmetric-decomposition.md`,
`information-theory/crossing-parity-test.md`, and
`information-theory/composite-crossing-sublimation-criteria.md` (see CHANGED
C1) · `information-theory/gas-constant-derivation` absolute-mass framing
against the 2026-08-11 excision ruling ·
`information-theory/golden-ratio-transport.md:58` `E_{1/q}` font drift (should
be `\mathcal{E}_{1/q}`, matching `\mathcal{E}_q` in the same sentence).

**bs-b0.** `g` symbol collision (genus vs Gauss sum) in
`brings-surface/bring-trefoil-cinquefoil-channel` · `w_k` vs `ω` drift in
`brings-surface/braid-group-action`.

**bs-b1.** X tuple/scalar drift between `brings-surface/color-elliptic` and
`color-bundles` · `SU_2` written for `\mathrm{SU}(2)` (class).

**bs-b2 / it-b4.** Skein divergence in
`embeddability-closure-spectral-filter` (q^{1/2}-normalised — folded into
L-V63) · `C_p` / `C_5` scope mismatch in `cyclotomic-reduction` · bare `=` on
Δ / j / x_T plus dangling `\cdots` in `descartes-elliptic`.

**it-b3.** `prop:p-vs-np-boundary` opens `**Conjecture**` — §3b block-kind
conflict · q₀ numerical values appearing outside the intro / Ch 7 register
(class; see R1 for the 33-file extent).

**bs-b5.** `brings-surface/unit-particle-state.md:5` "In the classical limit
q → 1, this recovers the classical dilogarithm `Li₂(z)`" — flagged for math
review (the ODE limit may be `li(z)`, not `Li₂`); **unresolved, not
adjudicated this pass** · `Φ_n` inverse-Pochhammer vs Faddeev `Φ_q` symbol
collision · Seifert-genus phrasing in `braids-and-knots/torus-knot-generators`.

**bs-b3 / b4, kp-b1 / b2.** `dim_q` vs involution numbers in
`sw-classical-jet-exactness` (q = 1 only) · third q₀ value in
`delta-skein-substrate-identity` matching neither pin, plus internal table
drift · Bolza attribution in `brings-surface/hyperelliptic-quintic.md:22`
(`x⁵ − 1` vs the Bolza curve `y² = x⁵ − x`) · odd-vs-prime in
`genus-filtration-ideal-derivation` · `electroweak-triplet` exposition
duplication (consolidation candidate).

**q00.** Magic-A `B = A·8G·m_e` missing ρ = 2 against the block's own 29.956 ·
CAL-3 mislabel recurrence at registry L370, `mba-chain-map` step 11, and in
witness filenames · `σ_0` in `H_1` (impossible — `H_1` has no generators) ·
0/1-index divergence in the B₃ braid word · photon-pair `(σ₀³)` label
mismatch · diagrams-vs-spec convention conflict.

**q01.** "6 = inverse of −1/12" (should be 12 = multiplicity × binding) ·
muon knot 4₁ vs 5₁ tension between `mba-step09a` and `cal2-higgs` ·
`sm-params-neutrino` "nowhere addressed" against the ledger · bare `&` in a
heading.

**q02.** Borel-rank parity SWAPPED in `appendix-surreals/borel-partial-resolution`
(false in general) · Bloch–Wigner Step 2 false for real z in
`b1-soft-sharpness-theorem-proof` (needs restriction to non-real arguments) ·
eleven-vs-ten rows and the fig-8 status tension in `b1-hyperbolic-rows` ·
`T(2,5) = T(5,2)` double-count · birthday `b(ε) = ω = b(ω)` self-contradiction ·
KL-cell partition vs generic S₃ cells in `on-p-modular-hecke` (unverified) ·
`appendix-surreals-archimedean/wenzl-positivity-implies-substrate-positivity.md:106-107`
"the choice of q₀ is not free — it's **locked by the unitarity** …" overclaim.

**q05.** Knot-assignment tensions (`T_{νν̄}` vacuum-vs-neutrino; up quark
trefoil vs Borromean) · `c₃ = −2` called a "mechanical identification" where
the canonical tier is *near-match* (canonical-watcher) ·
`braids-and-knots/bar-involution-grading-lean-proofs.md:97` "All **33
theorems** / definitions" against a Lean count of 32/37 plus 3 unnarrated ·
"singles" garble in `coxeter-geometric` · `j < k` index-origin leak in
`coxeter-strong-exchange`.

**q03 (appendix-surreals).** `q-collatz-conjecture` self-contradiction
(`κ_C` "reduces to unknot polynomial 1" against the block's own correction
that `C_q(1)` is undefined and the attractor is the 2-cycle
`{q⁻¹, 1 + q⁻¹}`) · `surreal-appendix-conclusion` "isomorphism" overclaim
(the proposition gives an injective **non-surjective** embedding) plus
`q_ω` vs `ζ_ω` drift · `local-infinitesimal-field` three incompatible readings
of the order (`st(ε) = 0` vs `q₀ − 1` at standard order vs an `ω⁻¹`
coefficient) · `infinitesimal-observability` `dim_No ≤ ε` against the worked
example `dim = 1, |ξ| = ε` (norm-weighted vs cardinal) · `kashaev-surreal`
"polynomial in n" dubious — the coloured Jones is q-holonomic, and this is
load-bearing for `J(ζ_ω, ω)` · `rh-surreal-bound` garbled "δ = 0 on the nose
for any standard δ > 0" · `conway-normal-form` "strict inequality ≤" ·
`q-birch-swinnerton-dyer` rank-0 ⇒ trivial torsion non-sequitur (holds only
via `q-bsd-rank-zero`) · `q-bsd-classical-limit` "primes > 3 and multiples"
mischaracterises `{n : n ∤ 6}` (misses 4, 8, 9) · `collatz-three-forms` "gap
collapses to q = 1" garble and "no margin" against the sharp threshold
1.585 < 2 · `sign-sequence-of-braid-invariant` "refines Jones" asserted, but
it is the open content of `conj:jones-birthday`.

**q04.** `yang-mills-surreal-bound` Wilson-loop self-inconsistency
(ω-order > 0 ⇒ `st = 0` **exactly**, not "exponentially suppressed"; L19
`δ ≥ Δ_q` vacuous for standard δ) · `transcendental-accounting` Fact 2
non-sequitur (equal Jones does not determine the coloured `J^{(N)}` or Vol) ·
`two-q-adic-valuation` unbalanced `[2]_q = q + 1` against the corpus-balanced
`q + q⁻¹` (cross-block symbol collision) · `tm-general-form` "a Iwahori"
grammar · `tm-inductive-construction` `M_i` type slip (2×2 matrix vs column
vector) · `tm-heavy-atom-examples` `𝔔_β` vs `\mathcal{Q}_exp` drift.

**q08.** `T`-vs-`σ_i` generator symbol divergence ×2 against §7a — relations
correct, symbol banned: `crossing-energy-categorical-origin`
(`T = P.R` with `(T−q)(T+q⁻¹) = 0`) and `crossing-energy-trefoil`
(`T − T⁻¹ = q − q⁻¹`) · `mobius-energy-frobenius-kernel-proof` `γ(s)` vs
`ϱ(s)` register (γ is reserved for the photon).
*Verified clean by the recording agent, re-affirmed: trm-hopf proton-pin value
to f64 precision, D coefficients exact, degree-6 discriminant roots, φ³ golden
identities.*

**q07.** `trefoil-knot-group` closure claim sloppy (an arbitrary 3-braid
closure is not the trefoil) · `three-strand-color-winding-rigidity` hypothesis
mismatch (`1 − q²` invertible vs the proof's `q⁴ ≠ 1`) ·
`trm-hopf-sigma1-sq-closed-form-proof` self-declared stale C-coefficient
witness, producer re-run outstanding.
*Verified clean: meson fusion / sinh identities (203.14 ppm, 46.9 ppb),
`tr_M(σ₁²)` closed form + Taylor coefficients to 30 dps, rigidity matrix
algebra, Planck-time ratios, `Vol(4₁)` name + value.*

**q06.** `feynman-eigenbasis` skein divergence (folded into L-V63) ·
`knot-notation-convention.md:5` calls `𝔎_μ` amphichiral where Table 1 assigns
the muon `T(2,5) = 5₁`, which is **chiral** (the amphichiral one is
`K_H = 4₁`), plus the e⁻/e⁺ sign assignment flipped against the Table 1
headers · `knot-complement-group` takes complements in `ℙ¹(ℂ) = S²` where the
sibling correctly uses `S³` · photon γ described as "not a knot, a Hecke
element" against Table 1's `K_γ = ∅` (needs a stated reconciliation) ·
`markov-axioms-primitive` narrates its own revision history in prose (§4d
`authorNotes` migration).
*Verified clean: `z_D` 20-digit proton-pin value exact, C-vs-D gap 0.408 %,
`tr M_{4₁} = −0.91068`, θ angles, Catalan / BCH / Hoefsmit algebra.*

**q09.** `vertex-algebra-relations` C-4 `χ(A) = [n]_q! > 0` against C-4b
`tr_M(id) = −6`, unreconciled (this is the χ family again — see L-V19) ·
`a2-from-three-strands` "120° between a root and its negative" (that is 180°;
120° is between simple roots) and its `T₁, T₂` generator naming ·
`q-momentum-properties` `p_q(β^σ) ≠ −p_q` against the sibling's exact
`p_q = w` · `E_x` symbol clash (half-difference vs `q/q⁻¹` under one symbol) ·
decuplet spread 13.5 vs 13.6, and the spacing is of *quadrupled* mass ·
`tr_τ` vs `tr_M` drift in `q-energy`.

**q10.** `meson-mass-splitting` omits the kaon hypercharge-averaging clause
that its own Lean carries (without it GMO = 4b) · `lqg-adm` quotes
`q₀ ~ 1.11` outside the intro/Ch 7 register · `vector-meson-nonet` "two of
three proved content-free" possibly stale against the CG third null ·
`glossary-categorical-transport` tikzcd drops the `ℏ_q` factor and the
jet-arrow direction · `crossing-energy-interpretation` Coulomb 0.3136
tabulated as 0.315, net 0.6272 vs 0.630 · unverifiable Mathlib references
`CompactClosedCategory`, `PivotalCategory` (named in prose; no such
declarations).

**q11.** `hadron-proton-example` `β_Bor = (σ₀⁻¹σ₁)³` is the bar-image of the
corpus standard `(σ₀σ₁⁻¹)³` — same link, but trace consumers may differ
(both give 3 components, verified) — **plus an absolute-mass excision
violation**: a CODATA witness value presented as a framework evaluation
`m_p ≈ 938 MeV` · `chapter-overview` "exact proton and neutron masses"
(same violation) and q₀ mis-rounded to 1.1097 (true 1.10998 → 1.1100) ·
`jet-planck-steps` table 1 and table 2 CONTRADICT (charm step 5 + bottom 7
vs b, s 5 + c 7), "down `u^σ`" ambiguity, and plain `c` for charm colliding
with the crossing column.
*Verified clean: Toffoli tables match the true q₀, compound-β Q-values,
author's-note percentages.*

**q13.** `shell-schur-weyl-self-duality-proof` carries a literal `?` as the
determinant-twist exponent — an unresolved stub inside a proof ·
`brane-boundary-su2` calls `U(1) × S²` (3-dimensional) a "solid-torus
boundary" (that is `T²`, 2-dimensional) · suspected sweep-injected adverb
pattern in the arc-space family ("safely retains", "predictably assigning",
"natively inherits") · `unstable-atom-decay-channel-proof` asserts a "unique
optimal vertex" with no LP objective specified.
*Verified clean: Hecke NF reduction at 4 q-values including the proton pin,
shell / magic tables exact, no numerical q₀ anywhere in that batch.*

**q14.** `descent-lemma-proof` `J¹(A) = A ⊗ Ω¹` against the sibling's
`A ⊕ (Ω¹ ⊗ A)`, and the unit section embeds Ω¹ rather than A ·
`direct-limit-algebra-su2` extra closing paren · `descent-reduction` "inverse
of the Reeb vector field" garble · `descent-involution-su2` `\varTheta`
angle colliding with the archimedean-tuple symbol · systemic de-hedging
intensifier residue ("strictly / precisely / identically / fully").
*Conventions clean: no `\mathcal` categories, τ throughout, no deprecated
5-tuple.*

**q12.** Same wrong trefoil word in `nucleon-hecke-element-normal-form.md:14`
while the sibling proofs in that chapter use the **correct** `σⁿ` words — the
chapter conflicts with itself · `T(2,9)` exceeds the block's own generator
cutoff `m + n ≤ 9` while `T(4,5)` (= 9) is absent · `Li_2^q` range claim
`[0.1, 0.82]` wrong at low z (→ 0 as z → 0; holds only for z ≳ 0.103 — the
upper bound and the `Φ_q` values do check out) · magic numbers applied to A
rather than Z/N in `level-sufficiency-interprets` · 4₁ identity conflict
(table 3: Higgs — confirmed present today; interpretation L40: muon; table 1:
muon = T(2,5)) · κ-table verified exact on the muon pin, no 1.1097
contamination, but it is an unannotated muon-layer witness (migration-posture
note, `qou-1c4y`).

**q15.** `J¹(A)` drift deepens — the batch defines the tensor form
`A ⊗ Ω¹` (dim 3×) while importing sum-only facts (the unit-section inclusion
`A → J¹` is natural only for `E ⊕ (T*M ⊗ E)`), and `jet-prolongation-proof`'s
geometric fibre gives 4× against the block's own 3× count ·
`localized-knot` puts a knot `S¹ → S³` inside the fibre `𝒮_p ≅ CP¹ = S²`,
with "resolved by blowup" asserted rather than established · de-hedging
intensifier flood, chapter-systemic (6 failing blocks; lemma "acts as an
object" against the proof's "is an object") ·
`motivic-perpetual-obstruction` embeds the Lean class name in prose and the
conjecture refers to itself as "This lemma" · `\hat\tau_n` descent involution
colliding with the fibre-functor τ glyph.
*Clean: Čech usage correct in this batch, no coface swap participation, `Φ_q`
series verified, no bad q₀ strings.*

---

## CHANGED — content moved; finding needs restating

**C1. [it-b0/b1] `composite-crossing-sublimation` → `composite-crossing-sublimation-criteria`.**
The block now lives at
`folio/quantum-observable-universe/information-theory/composite-crossing-sublimation-criteria.md`.
The PRIOR-SWEEP-DAMAGE finding still applies; re-target the path.

**C2. [q15] "complementary-subgroups non-cancellation argument fails in
H²(CP¹,ℤ) = ℤ."** There is no block of that name. The claim lives in
**`fluid-dynamics/`**, not `lifting-and-descent/`:
`ns-singularity-descartes-proof.md:17` ("complementary subgroups of
`H²(𝒮, ℬ)`"), `ns-obstruction-tower.md:47` ("κ₀ and δ_n strictly occupy
complementary subgroups whenever κ₀ avoids torsion"), and
`ns-obstruction-computation-interpretation.md:1`. The objection — that in
`H²(CP¹,ℤ) ≅ ℤ` any two nonzero subgroups intersect, and `H²(CP¹,𝒪) = 0` —
is unchanged and untouched, but it is an objection to the **NS-obstruction**
chapter, and the finding should be re-filed there. Note this raises its
severity: `κ_n ≠ 0 unconditionally for all n` is the load-bearing conclusion
of the Navier–Stokes obstruction tower.

---

## NOT-FOUND — could not locate; recorded as unresolved

**N1. [bs-b3/b4] "cyclic-pairing step-count self-inconsistency."** No block,
file, or prose string containing "cyclic pairing" exists in `content/`. Either
the block was renamed beyond recognition or the identifier was garbled when
recorded. Not marked fixed.

**N2. [q02] "log_q-vs-ln mismatch 27.7 vs 2.9 (collatz-hausdorff)."** No
`collatz-hausdorff*` block exists; the Collatz family lives in
`appendix-surreals/` as `collatz-three-forms`, `collatz-no-cycles`,
`collatz-contact-boundary{,-defn}`, and neither `27.7` nor a matching `2.9`
appears in that directory. Not marked fixed.

**N3. [it-b2] "excised-cross-ref debris in three it blocks."** The three
information-theory blocks that reference the excised convention today —
`toffoli-lp-stability.md:21`, `toffoli-lp-stability-proof.md:2,14`, and their
sibling — read as **deliberate, well-scoped withdrawal notes** ("Open
(2026-08-09) … the figure previously quoted here is withdrawn … it came from
a Gram matrix built with the naive length rule under the excised convention C
… the replacement value must be read off a regenerated witness; it is not to
be hand-edited"). That is exactly the honesty discipline the corpus asks for,
not debris. If the original finding meant something else — dangling
`#label` cross-references into blocks that were deleted — it needs restating
with the specific labels. Not marked fixed, but the recorded evidence does
not survive re-reading.

---

## What to hand the owner first

**Refreshed 2026-08-22.** The three items this section previously listed are
resolved: the `trefoil-operator-algebra` matrices were rewritten with a
genuine conjugate pair, 18 braid-word rows were corrected across three
tables, and the q₀ presentation pass landed. What follows is ranked against
the ledger as it now stands (~280 items, 62 % corpus coverage), newest
batches included. Ranking is by *how far the error propagates*, not by how
wrong it looks.

### Tier 1 — wrong mathematics with live downstream consumers

1. **`figure-eight-branching-rule` computes on the wrong knot.** It defines
   `4₁ = σ₀σ₁⁻¹σ₀⁻¹σ₁`, whose closure has Alexander polynomial 1 — the
   **unknot**. The genuine `(σ₀σ₁⁻¹)²` gives `t − 3 + t⁻¹`. Every `b_λ·h²`
   term in the block is therefore computed on the wrong object, and in
   `[2,1]` the true character `q⁴ − 2q² + 1 − 2q⁻² + q⁻⁴` agrees with the
   block's `−1 − h²` only at q = 1. **Three independent confirmations**
   (agents `r07`, `f00`, and a separate implementation in the coordinating
   session). This is the ledger's strongest item.

2. **`c₅` is carried at two different values across five blocks**, and only
   one reproduces the published headline. Proposition + tables 1–2 use
   `−(b²+½) = −1.2527`; the context block + table 3 use
   `3c₃² + b = +12.868`. At `u⁵ = 4.4822e−11` the second gives the
   "+0.04 ppb" result and the first does not. The proposition carries the
   superseded coefficient — so the *statement* block is the wrong one.

3. **A uniqueness proof proves a different operator than its own definition
   gives** (`agent:d01`), and separately **`ω_V` is identically zero**,
   which makes the proposition asserting its properties vacuous. Both are
   structural: the Lean and the prose diverge, so neither audit catches it
   alone.

4. **Convention-C dependence hidden inside identities, not assignments.**
   `toroidal-harmonics-delta-lambda` turns on `w = z² = 1/(2(cosh η + 1))`,
   exact for `z_C` to 1e−31 and off by 51 % for `z_D`;
   `frobenius-s-classification-table2` spells C as `(q^{1/2}+q^{−1/2})⁻¹` and
   it is load-bearing — the "+1" S-eigenvalue and the parent's "exactly one
   S-odd term" are statements about C, and switching to D moves a refuted
   family from `m ≥ 4` to `m ≥ 5`. **No grep over `z = …` finds either.**
   This is the class the detector-blindness taxonomy predicts, now with
   worked instances.

### Tier 2 — claims a referee would stop on

5. **`three-halves-structural-factor` overstates by ~1600×**: it claims
   `Vol(4₁)/ℏ_q²` closes `m_μ/m_e` "to 0.034 %"; the true figure is
   **209.8 ppb**, which is exactly the documented μ–p tension, and zero at
   the muon pin where the relation *is* the pin. Its τ sentence is
   impossible as written (omits ξ₃; the cited witness's own ξ₃ reproduces
   its recorded 0.79443 % exactly).

6. **`topological-mass-trefoil` prints a number matching no pin.** 207.1
   back-solves to q = 1.1098808 — not proton, not either muon value, not the
   1.1097 error. The correct 206.7683 is 2.1e−5 % from CODATA; the printed
   value misses by 0.160 %, understating the block's own result by four
   orders of magnitude.

7. **The excised absolute-mass double-counting is still shipping.**
   `tower-binding-energy-table-data` reproduces its own "mass error" column
   exactly — and that column is the artefact: the underlying binding errors
   are +121.6 % (²D) and −31.4 % (⁴He), pressed below 0.25 % by a
   denominator dominated by `Z·m_p + N·m_n`, i.e. by the calibration.

8. **`𝒲(1) = 0` is false** (it is `z² = 1/4`), and **CODATA α appears inside
   the derivation of α**. Two tautologies are presented as Mathlib gap
   closures. Each is a single block, but each is the kind of thing that
   discredits neighbouring correct work.

9. **Proof steps that do not hold**: step 3(c) of the stratified proof fails
   at λ = (2,1) (22 counterexamples to n = 7); step 3(d) equates a monomial
   to an infinite product; step 4 needs an orthogonality its step 1 does not
   supply.

### Tier 3 — provenance and currency, cheap to fix, corrosive if left

10. **Citations that do not resolve or do not say what is claimed**: a
    witness path containing a space that matches nothing in `computations/`
    (the space is itself sweep damage, so the *sweep created the citation*);
    a witness reporting `allPassed: false` cited as confirming; a witness
    sourced from `_deprecated/` at the old muon pin whose own notes say it
    needs a further iteration; three blocks whose prose names one pin while
    their witness records the other.

11. **Sweep damage, three recurring shapes**: `canonical` substituted for
    `numerical(ly)` ("pinned canonical by the dimensionless ratio"); script
    names replaced by "the canonical formalism" / "the formal derivation",
    leaving quoted percentages provenance-free; sentence-initial lowercase.
    Mechanical, but the second shape destroys provenance rather than merely
    reading badly.

12. **The compound-macro stub class — resolved, recorded as precedent.**
    `main.tex` carried 16 `\newcommand`s that promoted author typos to
    macros so the page would build; two printed wrong mathematics for
    months. Removed, all source sites fixed, and
    `content/pipeline/glued-macro-scan.ts` added. Kept here because the
    tempting fix recurs: **never define the glued name.**

### Recurring classes — what to fix once instead of 300 times

Added 2026-08-22, after fourteen batches. Individual items are listed
per-batch below; these are the shapes that repeat, with instance counts. A
class with a systemic fix is worth more than any single item in it.

**C1. The tolerance is doing the work the evidence should do.** Three
independent instances, and this is the campaign's sharpest finding:

- A predicted `η = 0.1045` sits **4.2σ outside its own fitted 95 % CI**
  `[0.1167, 0.1366]`, and the verdict row reads **"Confirmation"** — because
  that CI overlaps a pre-registered band `[0.08, 0.13]` wide enough to
  swallow the failure. The band confirms; the prediction does not.
- Nine assertions pass with a computed mass of **zero or negative** against
  expected thousands of MeV, because every `tolerance` is twice its
  `expected` (`qou-tol0`).
- That producer sets `tolerance = max(abs(delta_MeV) * 2, 50)` where
  `delta_MeV` **is** the residual — `|delta| ≤ 2|delta|`, true
  unconditionally. A tautology generator, not a loose bound.

None of these is a wrong number, which is why every numeric and staleness
audit passes them. **Systemic fix**: a check that asks, of any passing
assertion, what value would have failed it.
[`witness_assertion_slack_audit.py`](../computations/witness_assertion_slack_audit.py)
does this for witnesses; nothing yet does it for a block's own stated CI.

**C2. The block and its witness disagree, and the block wins.** At least
eight instances: `status: "verified"` against a witness recording
`max_relative_diff = 7.888`; `allPassed: true` from an **empty** assertions
array (twice); a passing assertion concealing a 21.6 % miss; ten table
numbers stale against their own *fresh* witness with the error column
overstating agreement by seven orders of magnitude; a witness whose
assertions cover clause (1) of a three-clause proposition; a citation
resolving only under `_deprecated/`; a number cited "from the witness" that
appears nowhere in `computations/`. **Systemic fix**: `status: "verified"`
should be derived from the witness, never asserted beside it.

**C3. Convention C printed under a convention-D declaration.** The
`Vol(4₁)`-class defect, one layer over. Instances include a block whose
`q=1` weights are D-consistent (a third weight vanishes identically only
under D) while its quoted `tr_M` is the C value — with its own witness
recording `allPassed: false` and a failing residual equal to the C−D gap;
a producer that *prints* the C spelling while *storing* the D value; and a
`.md` labelled D whose Lean sibling computes C. **The denominator settles
it faster than the value**: `q⁸(q+1)` under C against `q⁷(q²+1)²` under D.

**C4. A `lean.ref` that resolves to something weaker than it looks.**
`qou-shdw`: a sibling declaring `∃ c, ∀ i, c i = f i` — inhabited by
`fun i => f i` for any function, both hypotheses unused — while the library
declares **the same name** substantively, so §0a's sibling-first resolution
makes the real theorem unreachable. Plus `exists_axiom_N` lemmas that are
field projections out of a *given* structure; two refs whose Lean proves a
different proposition than the block states; self-assuming projections
(`:= ctx.claim_foo`) in at least five files. **The tell throughout is
hypotheses declared and never used** — mechanical, and not yet checked.

**C5. Wrong knot, right prose.** Five braid words found labelled as one
knot and closing to another, every one caught by computing the closure
rather than reading the label: `4₁` closing to the unknot; `σ₀σ₁σ₀` called
the trefoil closing to the Hopf link; `σ₀σ₁` called Hopf closing to the
unknot; a 5₂ word closing to a 2-component link; `(σ₁σ₂)³` called Borromean
when it is the full twist. Plus a nucleon called a *knot* in a proof whose
next sentence makes knot-vs-link decide the spin. **Systemic fix exists and
was extended this campaign**:
[`braid-word-closure-check.ts`](../content/pipeline/braid-word-closure-check.ts)
now also reads columns headed "Hecke word" (45 → 61 rows, 1 → 3 findings).

**C6. Sweep damage, three sub-shapes.** A **verb-substitution cluster**
(`forms`/`acts as`/`equates to`/`constitutes` where *is* is meant) running
10–21 substitutions per 45 blocks, sometimes leaving no predicate at all;
**token substitution** (`securely` for a lost adverb — 25 sites, 6 fixed;
`canonical` for `numerical`; "the formal derivation" for a script name — 38
occurrences across 27 files in one chapter, destroying provenance); and the
**"non-by definition"** garble. **Note the honest limit**: whether these
were introduced by a sweep or authored that way is **not determinable from
this clone**, which is shallow.

**C7. `trap-superlative` as a defect detector.** Not a defect class but a
finding about the axis: across five batches, roughly **7 in 9** of its hits
— 18 of 23 in one, 8 of 9 in another — attach to a claim the block's own
witness, sibling, or arithmetic refutes. It should be read as a pointer to
check the claim, not as a style verdict, and that is now in the agent brief.

**Coverage note, stated rather than implied.** Per-batch sections below run
through `agent:j00`. Batches `k00`, `l00`, `l01`, `m00`, `n00`, `n01` are
recorded in their commit messages with the same detail but do not yet have
sections here; their load-bearing items are folded into the classes above
and into the tiers.

### What is NOT in this list

Roughly 40 % of the ledger is verified-correct notes — blocks recomputed
from scratch and found right, recorded so a later pass does not re-flag
them. Those are not a backlog. Useful negatives among them include: no table
audited so far discriminates the proton pin from the muon pin at its printed
precision (though `1.1097` *is* excluded by several), and the Hoefsmit
tableaux, Plancherel weights, skew-SYT counts and `Σ 1/dim_q` exact
rationals all check to the last printed digit.

---

## r01 re-audit of the 35 changed blocks — findings recovered from the sidecars

`agent:r01` re-audited the 35 blocks whose `.md` had changed on main after
their original audit (so their old verdicts were deliberately not carried
forward). It completed all 35 with the full ten-category record, then died
on the weekly usage limit **while writing its summary**, so the prose report
was lost. The verdicts survived on disk; this section is reconstructed from
them, not rewritten from memory.

**17 fails over 35 blocks — 4 fixed inline, 13 flagged structural.**

Fixed: meta-commentary openers in `qbeta-ck-truncation-canonical` (twice, one
of them a negation-contrast in the same block), `quantum-peter-weyl-proof`
("This is the key step." deleted), `skein-filtration-trichotomy` ("It is worth
stating why …" → the plain predicate).

Structural, worth the owner's attention:

- **`millennium-unification` is internally contradictory after a correction
  pass.** Paragraphs were inserted establishing that the Navier–Stokes row is
  a *rate comparison*, not a squeeze instance — but the block's opener still
  says "Six … reduce to a single surreal inequality", and a later paragraph
  restates it. The block now claims six and demonstrates five-plus-one.
  `surreal-squeeze-interpretation` carries the same stale "every millennium
  remark reduces to this lemma" currency. Two blocks, one unreconciled edit.
- **A trace-class constant fails on its own step** in
  `p1-spectral-sobolev-proof` — verified by the agent, separate from the
  superlative flag on the same line.
- **Three correction/provenance notes sit in `.md` prose** where §4d puts
  them in `.ts` `authorNotes` (`q-collatz-conjecture`, `qou-p-neq-np`,
  `categorical-mass-markov-proof` — the last also carries a C-vs-D comparison
  table that is probably worth keeping in prose). Flagged rather than moved:
  deleting provenance is the wrong repair.
- `ns-kummer-specialisation` carries the de-hedging intensifier flood in both
  its superlative and nonspeakable dimensions; the proposed repair restores
  plain predicates ("zeroes out only spanning n in {1,2,3,6}" → "vanishes
  exactly when n divides −6").

---

## Reconciliation options worked, 2026-08-21

The three "hand the owner first" items are analysed with the mathematics
recomputed in
[`docs/audits/2026-08-21-three-reconciliations.md`](../docs/audits/2026-08-21-three-reconciliations.md).
Summary of what changed in the understanding of each:

1. **`ex:trefoil-operator-algebra`** — not a typo in the displayed product.
   The block applies the braid relation to a **dihedral** generator pair
   (3-cycle lift, transposition lift) taken from `def:su2-generators`. It is
   impossible as stated: braid generators are conjugate, so `tr α = tr β`,
   but `tr α = 1` and `tr β = 0`. The correct braid pair lives in the same
   group — `s₁ = β`, `s₂ = α²β` — and its composite has eigenvalues
   `e^{±iπ/3}`, which is the three-fold colour phase the block's closing
   sentence wants; the current `αβ` has eigenvalues `±i`. The repair
   improves the physics rather than merely correcting it.
2. **Braid-word tables** — one misconception with two variants: torus words
   written on `p` strands instead of `p−1`. The `T(2,n)` rows keep the right
   crossing count and gain a spurious component; the `T(3,n)` rows get both
   wrong and name `T(4,q)` instead. Correct words recovered for every row.
   **A component-count guard is not sufficient**: `T₃,₅` as written closes
   to a knot and is caught only by crossing count.
3. **q₀ surface** — re-measured, and the item's shape is different from how
   it was ledgered. The mis-rounded `1.1097` is **a Lean problem**: 110 of
   its 127 occurrences are in `.lean`, **79 inside statements** rather than
   comments (`q_approx : |q - 1.1097| < 0.001`, `cfl_gap 1.1097 > 2`). They
   are not false — the slack absorbs the error — but they discharge at a
   point that is not the substrate, so re-pointing them changes proof
   obligations and needs a Lean build this container does not have. The
   old-muon string is the mirror: 30 of 43 occurrences in `.md`, 27 of them
   labelled "(50 dps)" on a 16-digit value.

---

## From agent:r06 (mass-theory nq_00) — 2026-08-21

Fourteen findings, each recomputed by the agent rather than asserted. The
four that carry consequences:

1. **`deuteron-binding-dressing-proton-net`: `+0.12%` is the wrong route's
   number.** The prose credits the `(1−h/2)` dressing with `+0.12%` of
   AME2020. The block's own witness
   (`probes/probe-d-dressing-is-proton-net.witness.json`) records
   `B_cand_err_vs_AME_pct = 0.28666` for exactly that route; `0.11882`
   belongs to `B_via_kashiwara_qbeta_MeV`, which substitutes the Kashiwara
   Q_β for the ansatz one. The claim is **2.4× overstated**, and the same
   figure is repeated in the `.ts` authorNotes. Reproduced independently:
   `h = 0.20906030`, `net(p) = 0.89546985`, `1.1199 × 0.89546985 = 1.002866`.
2. **A convention-C survivor that is load-bearing, not cosmetic.**
   `deuteron-fusion-frame` sets `z = 1/[2]_v = 1/(√q + 1/√q) = 0.49932` —
   z_C exactly — and calls it "the Ocneanu–Markov normalization … not a
   modeling parameter". Its marginal-stability identity `g²(1+[2]_v²) = 1`
   holds **iff** `z = 1/[2]_v`, so the block's "rigidity of the integer 5"
   argument is convention-C-specific and does **not** survive the swap to
   canonical D. `delta-max-uniform-bound` carries the same z_C value.
3. **"Systematically under-predicts by 30% to 76%" is contradicted by the
   block's own Table 2.** The deuteron is **over**-predicted (+41%), and the
   under-prediction range over the other five rows is 32–76%. The sign flip
   is informative rather than incidental: D is the only isotope with no
   same-flavour pair, so `Δ_{T=1}` vanishes there.
4. **"Sub-percent, predictive not calibrated" scores a calibration
   pass-through.** The baseline `Z·m_p + N·m_n + Z·m_e` is CODATA input
   carrying >99 % of the mass, so "sub-percent on the total" restates
   "binding is under 1 % of the mass" — the ⁴He 0.576 % error *is* the
   21.5 MeV binding shortfall over 3728.40 MeV. Same class as the
   2026-08-18 `m_e`-scored-as-a-beat correction.

Table arithmetic, with the identities derived rather than guessed:

- `cyclotomic-orbit-sum-all-depths-table1` row (n=5, N=7) prints the
  fraction `16806/16807` against its own decimal `−1.03650`. From
  `Σ_j Cl_n(2πj/N) = −ζ(n)(N^{n−1}−1)/N^{n−1}` the value is **2400/2401**
  (= −1.036496); the printed fraction gives −1.036866. The other four rows
  satisfy the formula.
- `cyclotomic-trilog-imaginary-closed-form-table`: the closed form
  `(n−1)(n−2)π³/(3n³)` is exactly right, but three decimals are wrong —
  n=6 `0.95672` (true 0.9569838), n=7 `0.90369` (true 0.9039731), n=12
  `0.65779` (true 0.6579264).
- Two tables in one chapter disagree on one quantity: `−1.17751` vs
  `−1.17753` for N=7 (true −1.177525130).
- `canonical-braid-interface-composition-table3` row 1 gives `(1,1,1)` for
  `pppnnn`, but the parent block's own closed form gives `(2,1,2)`; the
  printed triple is the A=4 answer and duplicates row 3. The table is also
  **orphaned** — nothing in the parent `.md` references it.
- `n_pp` means two different things one chapter apart: `Z(Z−1)/2` (pairs)
  in `derived-mass-formula-light-isotopes`, `max(0, Z−1)` (adjacent
  interfaces) in `canonical-braid-interface-composition`. They agree at
  Z=2 and diverge at Z=3.

Infrastructure: `dt-spectrum-bar-eigenspace.ts` has `uses: []` while its
`.md` cross-references `conj:stokes-dt-bps-bridge` twice — §3b propagation
is *not* breached (the statement is unconditional integer arithmetic) but
the dependency is invisible to the graph. `descent-rate-probe-sim.md` is
empty (1 byte), so the `β(d) = 1` evidence that `rem:mass-tower-syt-cells`
cites *through* it is unreachable from the paper.

Recorded clean, so a later pass does not "fix" them: `Vol(4₁) =
2·Cl₂(π/3)` is right in both name and coefficient here, and the `T_w` in
`e-infinity-page-identifications` is the Hecke basis element sanctioned by
the cheat sheet, not a §7a generator violation.

---

## From agent:r07 (mass-theory nq_01) — 2026-08-21

25 findings over 42 blocks. The one that matters most is confirmed twice,
by two independent routes.

### `figure-eight-branching-rule` states a word that closes to the unknot

The block gives `4₁ = σ₀σ₁⁻¹σ₀⁻¹σ₁` — the commutator on three strands.
Cyclic permutation plus `σ₁⁻¹σ₂σ₁ = σ₂σ₁σ₂⁻¹` reduces it to `σ₁σ₂⁻¹`, and
two destabilisations give the **unknot**.

This is not a typo in the prose, and that is what makes it expensive.
`agent:r07` built the 2-dimensional `[2,1]` Hoefsmit representation in
sympy (braid relation verified) and found
`χ(σ₁σ₂⁻¹σ₁⁻¹σ₂) = −q² + 1 − q⁻² = −1 − h²`, which is **exactly Table 1's
entry**, while the true figure-eight `(σ₁σ₂⁻¹)²` gives
`q⁴ − 2q² + 1 − 2q⁻² + q⁻⁴`. So Table 1, `b_λ = −f^{λ/[2,1]}h²`, and every
Table 2 assignment are characters of an unknot-closing braid presented as
`4₁`. Correcting the word alone would leave the tables wrong; they need
regeneration.

Confirmed here by a different method —
[`content/pipeline/braid-alexander.ts`](../content/pipeline/braid-alexander.ts),
reduced Burau over exact `ℤ[t,t⁻¹]`:

| word | Alexander | |
|---|---|---|
| `σ₀σ₁⁻¹σ₀⁻¹σ₁` (as stated) | `1` | the unknot |
| `(σ₀σ₁⁻¹)²` (sibling block) | `1 − 3t + t²` | genuinely `4₁` |
| `σ₀³` (control) | `1 − t + t²` | `3₁` |

The sibling `figure-8-archimedean-illustration` carries the correct word,
so the chapter disagrees with itself.

### Three convention-C leaks, each load-bearing rather than cosmetic

1. `explicit-alpha-k-h3-proof` — the "equivalently `α₃ = z(1+q^{1/2}−q^{−1/2})`"
   step requires `h·z = q^{1/2} − q^{−1/2}`, true only at `z_C`. It
   evaluates to **0.676645** against the correct convention-D **0.691166**,
   a 2.1 % error rather than a restatement. (The statement block's boxed
   `q³(q⁴+1)/(q²+1)²` is exact under D, verified to 1e-31.)
2. `explicit-alpha-k-h4-proof` — the headline `tr_M(r₃) ≈ +0.003463` is a
   convention-C number. With the statement table's exact `(1⁴)` row, sympy
   gives `tr_M(r₃) = 0` **identically in q** under D, and
   `0.003462520932` under C — the quoted value to every digit.
3. `flavor-dressed-mass-from-substrate-split` — its two displays are equal
   iff `1/z = q^{1/2}+q^{−1/2}`, i.e. `z_C`. Both give **1.286429856 MeV**
   there (residual 4e-31); canonical `z_D` gives **1.048397466 MeV**, an
   18.5 % gap. Worth stating neutrally: the C value sits 0.53 % below
   CODATA `Δ_np = 1.29333`, in a block whose closing line stresses that
   `Δ_np` is "no longer an input".

### Claims that do not hold as written

- `em-spectral-completeness` clause (4): `w± = (dim_q V±)²/[2]_q!` cannot
  sum to 1 at `q ≠ 1` — the corpus's own `w_λ = [n]_q!/H_q(λ)²` gives
  `2/[2]_q = 0.99458`, the categorical reading `5.10426`. The fix is
  already in the corpus: the **linear** normalisation the four sibling
  Feynman blocks use, `w_λ = dim_q(V_λ)·dim(S_λ)/dim_q(V^{⊗n})`, is 1
  identically at n=2 because `[2]_q² = [3]_q + 1`. No `.lean` sibling
  exists, so nothing machine-checks the clause.
- `faddeev-phib-uniqueness`: two of three rigidity inputs are false on the
  block's own branch. `Φ_b(z)Φ_b(−z)` is not constant (it swings from
  `6.717e6+1.951e6i` to `−5.527e6−4.287e6i`), but
  `Φ_b(z)Φ_b(−z)/e^{iπz²} = 6994799.44082` at every test point — the
  relation is Faddeev's **Gaussian** inversion, not `= c₀`. And
  σ-unitarity fails: `|Φ_b(0)| = 2644.77` against `|Φ_b(1.1)| = 142623`.
  The branch making the products converge is the one destroying unitarity.
- `frobenius-antipode-unifies-chirality-and-tower`: `S(σᵢ) = σᵢ⁻¹` is not
  an endomorphism of `H_n(R,q)` — `σ⁻¹` satisfies `(x−q⁻¹)(x+q) = 0`, so S
  is the KL **bar involution**, semilinear over `q ↦ q⁻¹`. A sibling
  (`flavor-split-habiro-derivation`) uses the same symbol `S` for
  `T_w ↦ T_{w⁻¹}`, which **fixes** every generator.
- `explicit-alpha-k-h4-proof`: the six length-3 elements of `S₄` are two
  **transpositions** and four 4-cycles, not "3-cycle + 4-cycle" — 3-cycles
  have Coxeter length 2. The counts (6, and 2 classes) are right.
- `feynman-classical-limit`: `z → 0` is false (both conventions give
  `z = 1/2` at `q = 1`) and contradicts the block's own `tr_M(σᵢ) = z`.
- `exceptional-divisor-reeb-intro`: the Garside element `Δ = σ₁σ₂σ₁` closes
  to the **Hopf link**, Seifert-fibered with `V_hyp = 0`; `Δ²` closes to
  `T(3,3)`, also 0. Only the Borromean half of that sentence is right.

### Policy

`frobenius-antipode-neutron-tower-closure` puts an excised-class claim and
an anti-fit violation in six sentences: "dramatically corrects the neutron
mass … sub-ppm match **at the precise optimal mixing value**". Absolute
`m_n` is the excised class (2026-08-11) and is on the L2 miss list; a
parameter tuned to its optimum is a fit, and the next sentence reads it as
"confirms the structural role". No values, no witness, no pin anywhere in
the block.

Two more §7a generator violations (`T` for `σᵢ`): `eigenvalue-product-expansion-proof`,
`feynman-classical-limit`. Token substitution confirmed at 8 further sites,
including bold heads and sentence-initial lowercase "canonical evaluation",
which is what proves a capitalised "Numerical" was replaced.

### Recorded clean, so a later pass does not re-flag them

`five-two-saddle-sum-rule` verifies to **30 dps** (residual 1e-30), with
model epistemic labelling. `flat-tetrahedron-zero-volume`,
`feynman-eigenbasis-decomposition{,-proof}`, `finite-connes-forces-trivial-kernel`
and `flavor-mass-splitting-bound` are correct throughout.
`frobenius-…-interpretation`'s `G/3 = Vol(𝓑₃)/24` is exact because
`Vol(Borromean) = 8G` — though the `24 = |S₄|` reading is an
interpretation, not a consequence.

### Operational

Two agents collided on the shared path `/tmp/rec.sh`, silently zeroing one
helper's variables and costing a block's recording. Agent scratch paths
must be namespaced per batch id.

---

## From agent:r08 (mass-theory nq_02) — 2026-08-21

26 findings over 41 blocks, the densest batch of the campaign. Grouped by
what a reader would have to un-believe.

### The Gram-matrix cluster — four blocks, one tangle

1. **`gram-degeneracy-blocks-connes` gets both halves of one sentence
   wrong.** It states the convention-D star-form spectrum as
   `0, 0.752702^{×3}, 4.230339`, "exactly one null direction, and it is the
   **braid-symmetric** one". Rebuilt at 40 dps: the multiplicity is **×4**,
   not ×3 — the quoted list holds five eigenvalues for a six-dimensional
   form, and ×3 is the *bilinear* multiplicity, precisely the pairing
   confusion `prop:frobenius-gram-matrix` warns against one file away. The
   kernel vector is `(1, −0.900918284, −0.900918284, 0.8116537544,
   0.8116537544, −0.7312337075)` = `(−1/q)^{ℓ(w)}` to ten digits: the
   **q-antisymmetriser**, the `(1³)` block this chapter twice calls the
   radical. The symmetric direction has coefficients `q^ℓ` and is not in
   the kernel.
2. **`frobenius-gram-matrix`: the printed matrix does not produce the
   block's own numbers.** Every quoted value reproduces only with
   `tr_M(e⁻) = hz²+z` substituted (det G = 0 under D, spectrum
   `(−0.752702113, 0, +0.752702113^{×3}, +4.23033923)`; under C
   det G = −0.1892052191). But the block twice says the matrix is written
   with the naive `z³` and that the correction "has still to be
   propagated" — and with the naive entries det G = −0.334741 under D,
   **nonzero**, with no null eigenvalue. "det G = 0 identically" is false
   of the matrix as printed.
3. **`frobenius-gram-matrix-context`: convention-C numbers under an
   explicit convention-D declaration.** It writes "`z = q³/(q²+1)`
   (**convention D**)" and then `hz²+z ≈ 0.5514`, stale `z³ ≈ 0.1245`,
   "off by a factor of 4.4". Under D those are 0.69117, 0.22999 and 3.005;
   0.5514/0.1245/4.43 are the **C** values to every digit.
4. **The LP-dual trio rests on a premise this chapter refutes.** Its Step 1
   asserts non-degeneracy because "every `y_λ(q) ≠ 0`". Under canonical D,
   `y_{(1³)} = 0` at n=3 and det G = 0 — stated in two sibling blocks and
   reproduced independently. Steps 1–5 and both corollaries are
   convention-C statements; `Φ_τ` lives on `H_n/rad`.

### A wrong map, with the right one derived

**`frobenius-s-classification-proof`**'s antipode `(c,d) ↦ (c, d − c·h_A)`
is not an involution (`(1,0) → (1,−h_A) → (1,−2h_A)`) and does not preserve
`det T` (`Δ = −2cd·h_A`), so it cannot support the block's own
"`det` is S-invariant", and it contradicts Table 3's `S(1,−h_A) = (1,0)`.
The correct map is **`(c,d) ↦ (c, −c·h_A − d)`**: involutive,
det-invariant identically, and it reproduces all three table rows. It
agrees with the stated rule on `(1,0)` alone — which is why the `Φ₃`
spot-check still passed.

### Two off-by-ones that change a headline number

- **`graded-hecke-energy-truncation-bound-table`**: the theorem bounds the
  nonzero grades by `ℓ+1`, so the speedup is `p(n)/(ℓ+1)`. The table
  reports `p(n)/ℓ` — 1.5, 2.2, 3.7, 7.0 against the correct 1.0, 1.83,
  3.33, 6.42. **The proton and neutron rows should read 1.0×: no speedup
  at all.**
- **`geometric-invariant-piecewise`**: `ℏ_q² = 0.009817186`, so
  `Vol/ℏ_q²` **multiplies by 101.86** and `CS·ℏ_q²` suppresses. The block
  says the reverse of both.

### Convention C, in the spelling the taxonomy calls invisible

`frobenius-s-classification-proof` defines `z = 1/(q^{1/2}+q^{−1/2})`, and
its table-2 sibling repeats it as `(q^{1/2}+q^{−1/2})^{−1}`. That is
`√q/(q+1) = 0.4993203342` — convention C exactly. This is the
reciprocal-of-sum form recorded in the detector-blindness taxonomy, and it
survived the 2026-08-10 content-only drain.

### A recurrence AGENTS.md §7b names, found twice in one flight

`garside-as-compound-flow` runs the dilogarithm on `Δ₃ = σ₁σ₂σ₁`, whose
closure is the **Hopf link** (`s₁s₂s₁ = (1 3)`, two cycles; cyclic
permutation to `σ₁²σ₂` destabilises to `σ₁²` in `B₂`). Its complement is
`T² × I` — Seifert fibred, volume 0, `D(z) = 0` — so "does not admit a full
Seifert fibration / JSJ contains a hyperbolic piece / positive
Bloch–Wigner sum" is false for that closure. `frobenius-gram-matrix-proof`
misnames the same element "the trefoil". Independently, `agent:r07` found
the same class in `exceptional-divisor-reeb-intro`.

### Numbers that do not reproduce, and a scope-(b) overclaim

`frobenius-cocasimir-refuted-deuteron` quotes "+0.145 m_e"; the signed sum
in its own witness is **+0.2482770936** (per-λ contributions recomputed
independently; the −4.353365006 target is right). The same block writes
"This algebraic refutation eliminates the co-Casimir ansatz as a universal
correction factor" — a scope-(b) exclusion from one numerical probe at one
isotope with no invariant cited, and "algebraic" mislabels a 70-dps mpmath
evaluation.

### Structural

`graded-hecke-energy-truncation-bound` is a `proposition()` whose `uses[]`
lists `conj:gs-graded-markov-trace-existence` directly and whose proof
opens "By [that conjecture]", with no conditional banner — a §3b
propagation violation as written. `gram-matrix-spectral-connection` carries
five separate defects including a struck-through sentence left in published
prose. `full-pole-structure-mass-trace` discharges "Property (1)–(3)" in
its proof and interpretation while the proposition numbers no properties.
Two incompatible Wedderburn weights appear one file apart
(`dim_q·dim/[n]_q!` vs `dim_q²/[n]_q!`, equal only at q=1).

Token substitution: 7 further sites in 3 blocks, including sentences
opening on a bare "canonical" and "extending the the formal derivation
formalism" with a doubled article.

### Recorded because it is good

`ground-state-ordering` is the best block seen in the campaign: an explicit
Lean-backed counterexample, exact unrounded tallies, a scope-(b)
classification with its licensing invariant named, the empirical part
labelled empirical and capped at A ≤ 16, and a refusal to settle the
downstream question. Its one flaw is an *under*-claim — if the gap factors
as `(t−1)` times an all-positive degree-20 polynomial, it holds for every
`q > 1`, not merely "an interval containing the anchor".

---

## From agent:d01 (quantum-observable-universes dq_01) — 2026-08-22

45 blocks, only 4 trap fails — this chapter's prose is clean, and the yield
is mathematical. 15 anomalies; the first three carry consequences.

### The uniqueness proof proves a different operator than the definition gives

`categorical-q-ext-deriv-unique-proof`. Derived rather than eyeballed: with
`P = q⁻¹·id + (1−q⁻¹)π_V` and `π_H = id − π_V`, the **definition** gives

    d_q = P ∘ d

while the **proof** works with

    d′ = q⁻¹ d ∘ π_H + d ∘ π_V = d ∘ P.

Those agree iff `[π_V, d] = 0` — which this chapter's own `d_q² ≠ 0`
result denies. The same hidden hypothesis sits under
`categorical-q-ext-deriv`'s prose claim that `d_q` "acts as `q⁻¹d` on
horizontal forms and as `d` on vertical forms": `π_V` acts on the *output*
of `d`, so that reading needs `d` to preserve the H/V splitting.

### Lichnerowicz Step 4 is off by a factor of 0.8018, and drops a term

The step asserts `q⁻²∇² − ℏ_q²∇_ξ² = ∇*∇`. Its algebra is **correct** —
`q⁻² − ℏ_q² = (2−q)/q`, since `1 − (q−1)² = 2q − q²` and `ℏ_q = 1 − q⁻¹`
gives `qℏ_q = q−1`. But that quantity is not 1: at 30 dps it evaluates to
**0.801836567911** at the proton pin (0.801836547123 at muon), so the
identity is off by ~19.8 %. The same step also drops `L_ξ∇` without
comment.

### A definition whose axiom collapses its own decomposition

`categorical-reeb-brings` computes `ι_ξ dΘ_A = 0` — correct, that *is* the
classical Reeb condition, and it follows correctly from
`ι_{e₃}(ω₊ ∧ ω₋) = 0`. But `def:categorical-reeb`'s axiom
`π_V ∘ d = ι_ξ dΘ_A` then forces `π_V ∘ d = 0`, collapsing the
horizontal/vertical decomposition the chapter is built on. One of the two
is wrong, and the definition is the likelier culprit.

### Naming and typing, in a chapter where both are load-bearing

- **One term, two morphisms.** `def:categorical-reeb` and
  `def:categorical-reeb-derivation` both bold "categorical Reeb
  derivation" for different objects (`ξ` vs `ξ_q`) under different
  normalisations (`Θ_A(ξ) = id₁` vs `ξ_q ∘ Θ = Θ`).
- **The Dirac operator has two fonts**: `𝔇_∇` (fraktur) in
  `prop:categorical-lichnerowicz`, `𝒟_∇` (calligraphic) in all four
  Lagrangian blocks, both citing `def:categorical-dirac-operator`. §7aa
  admits at most one.
- **`Ω_q`** (Reeb period) collides with `Ω^k(A)` (forms) across the
  chapter; `ξ` serves as both Reeb generator and Fourier spectral
  variable.
- **Three codomains for one formula**: `tr_M(exp_q(−s·)·f)` is declared
  into `End_C(A)` by `def:categorical-laplace`, called an element of
  `Hom(1, A)` by its exists-proof, and as a Markov trace lands in
  `Hom(1,1)`. `def:categorical-fourier` repeats the mismatch.
- **Type mismatch** in the Lagrangian's second summand: `ψ* ⊗ 𝒟_∇ψ`
  composes to `Hom(A, Ω¹(A))`, not `End_C(A)`, unless `Ω¹(A) ≅ A` —
  asserted away as "via the rigid pairing".

### Vacuous and near-vacuous statements

`prop:categorical-lagrangian-unique` reads "any endomorphism equal to *the
formula* coincides with `L_q`" — true by substitution. Its proof's preamble
claims uniqueness follows "by enforcing the variational equations", and the
body enforces none; that absent variational characterisation is exactly
what would make the proposition non-vacuous, so deleting the preamble
should be paired with a decision on the claim itself.
`categorical-irreducible-proof` closes on a non sequitur: `∫_A` vanishing
on `Ad(A)` plus *global* non-degeneracy does not give `s = 0` without
non-degeneracy of the **restricted** pairing.

### A banner in the wrong chapter

`categorical-q-ext-deriv-unique` is the only block in this purely
categorical chapter carrying the "sits on the archimedean side of the
substrate wall" note (140 files corpus-wide). It has no real, no `q₀`, no
numeric and no transcendental; its `.ts` has no archimedean tag; its proof
uses only `π_H + π_V = id`. It is also positioned last, so nothing follows
what it announces.

### Verified correct, so a later pass does not re-flag them

The q-Lie bracket's antisymmetry and its `q = 1` limit; `∇_q → ∇` at
`q = 1`; the q-heat resolvent `û = (s + Δ̂_q)⁻¹u₀` including sign and
initial datum; the Bogomolny decomposition's factor 2 and topological term;
Bring's curve `8 = 2g` with `g = 4` and `S₅`-equivariance; and the
`q⁻² − ℏ_q² = (2−q)/q` algebra itself — it is the *use* of it that fails,
not the identity.

---

## From agent:d00 (quantum-observable-universes dq_00) — 2026-08-22

45 blocks, 18 anomalies. The chapter's prose is clean; the yield is in the
mathematics and in one structural pattern that spans six blocks.

### The pattern: a proof preamble that narrates a proof that is not there

Six proof blocks open with the same two-or-three-sentence "The proof
strategy is… / We explicitly…" construction. Two were pure prose and were
deleted inline; four carry formulas or new symbols and are flagged. **Two
of the four describe a method the body never uses:**

- `categorical-dirac-operator-unique-proof` promises "assume a general
  affine operator `α∇ + βι_ξ∇`, apply the categorical constraints, they
  force `α = q⁻¹`, `β = 1−q⁻¹`". No constraint is applied; the body says
  the same combination is "literally the same morphism".
- `categorical-fourier-transform-unique-proof` promises "the
  representation ring structure pins down the labels"; the body is a Wick
  rotation from Laplace uniqueness.

This matters beyond style: in the Dirac case the advertised argument is
precisely the one that would make the proposition non-vacuous (see below),
so the preamble is standing in for missing content rather than decorating
present content.

### Statements that are vacuous or cannot hold

1. **`adjoint-trace`'s Killing-form identity is vacuous where it is true
   and false elsewhere.** The claim is `tr_Ad(f) = tr(ad f) = −2 tr_{ℂ²}(f)`.
   Route: sympy over a `gl(2)` basis. On all three standard `su(2)`
   generators `tr(ad X) = 0` (ad is traceless on a perfect algebra) and
   `tr_{ℂ²}(X) = 0`, so the chain reads `0 = 0 = 0`. Off `su(2)` it fails —
   `f = id` gives `0` against `−4`. And the normalisation is wrong
   regardless: computing `B(X,X)/tr(X²) = −8/−2 = 4` on each generator
   gives **`B(X,Y) = 4 tr(XY)`**, not `−2`.
2. **`categorical-dq-squared-proof`: `ω_V` is identically zero as
   defined.** `ω_V = d(π_V(d 1_A))`, and `d(1_A) = 0` in any first-order
   calculus, so `ω_V = 0` — which makes the proposition's own right-hand
   side vanish for every `α`. The same proof has a degree mismatch:
   `[d, π_V]α = π_H(𝓛_ξ α)` puts degree `deg α + 1` on the left and
   `deg α` on the right. Its "if and only if" also over-claims: the
   prefactor does vanish exactly at `q = 1`, but the product also dies when
   `ω_V = 0`, which given the above is not a hypothetical branch.
3. **`categorical-dirac-operator-unique` is a tautology.** "Any morphism
   decomposing as `α∇ + βι_ξ∇` **with `α = q⁻¹`, `β = 1−q⁻¹`** equals
   `𝒟_∇`" — the same expression equalling itself, as the proof concedes.
   The non-vacuous statement is the classification its preamble advertises.
4. **`braiding-induced-ordering` assumes `c² ≠ id` and never uses it.**
   The proof is a degree-lex well-ordering on words over `{1..n−1}` and
   goes through for any braiding.

### Errors of fact

5. **`brings-coordinate-ring`: `S₅` is not an automorphism group of
   `O_q(B)`.** With `x_i x_j = q x_j x_i` for `i < j`, the transposition
   `(i j)` sends that relation to `x_j x_i = q x_i x_j`, while the ring
   gives `q⁻¹`. Permutations act by algebra automorphisms only if
   `q² = 1`. (Correct in the same block: `g = 4`, `2g = 8` cycles, and
   `Aut(Bring) = S₅` classically.)
6. **`categorical-coordinate-ring-proof`: two specialisation rows are wrong
   as rings.** `ℂ[i]/(i²+1) ≅ ℂ × ℂ` by CRT — `i²+1` splits over `ℂ` — not
   `ℂ`. Rows 2 and 4 are right. The displayed conjugation
   `z → z⁻¹ → qz⁻¹ → q⁻¹z` checks out exactly.
7. **`categorical-action`'s duality maps do not compose**, across five
   blocks. The definition composes `ev_A ∘ (id_{A^∨} ⊗ Φ) ∘ coev_A` while
   declaring `ev_A : A^∨ ⊗ A → 1` and `coev_A : 1 → A ⊗ A^∨`; the proof's
   display then flips to `Φ ⊗ id` and applies `ev_A` to `A ⊗ A^∨`,
   contradicting both propositions and its own prose. One side needs
   fixing consistently across def + 2 props + 2 proofs.
8. **`categorical-dirac-operator-exists-proof` types `ι_ξ` wrongly.** With
   `ι_ξ : Ω¹(A) → A`, `ι_ξ∘∇ : A → A`, so `𝒟_∇ = q⁻¹∇ + (1−q⁻¹)ι_ξ∇` adds
   `A → Ω¹` to `A → A`. The definition's own phrase "its projection onto
   the Reeb direction" says `ι_ξ` should be `Ω¹ → Ω¹`.
9. **`braiding-unit-circle-convention`'s name contradicts its content.**
   The "inside-unit-circle convention" sets `q := λ₊`, and for real `q > 1`
   that root lies *outside*; `|λ₋| = q⁻¹ < 1` is the one inside.
10. **`categorical-fourier-transform-properties`**: "functions identically
    over `𝔽_p`" is false without semisimplicity (`p ∤ |G|`, `q` not a bad
    root of unity). The title also promises Wick rotation, which the body
    never discusses.

Smaller: a §7a violation (`(T−q)(T+q⁻¹) = 0` where the generator must be
`σ_i`, in `braiding-eigenvalue-extraction`); `κ ∈ H²(𝒮, 𝓑)` colliding with
`𝓑` for Bring's curve; `𝒜` for the Frobenius–Hopf object where the chapter
uses `A`; and "intrinsic *topological* invariant" claimed for what is a
categorical uniqueness statement, with nothing topological anywhere in the
Fourier cluster.

### Convention checks, all clean — recorded so they are not re-run

The only numeric in 45 blocks is `q₀ ≈ 1.10998`, and it is **correct**:
recomputed from CAL-2, `Vol(4₁) = 2·Cl₂(π/3) = 2.029883212819307` with
CODATA `m_μ/m_e = 206.7682827` gives `q₀ = 1.10997859564`, whose rounding
at that precision matches both real pins and is not the erroneous `1.1097`.
No Markov `z` appears anywhere in the batch, so no convention-C exposure.
Categories are bold `𝐂` throughout, the fibre functor is always `τ`, the
tuple is always `(𝐂, Θ, G, 𝒮)`, and the deprecated 5-tuple appears
nowhere. No §3b propagation violation, no mass claims, no braid words.

New sweep-damage shape, distinct from the token-substitution class: a
synonym swap for *is* and *ensures* — `operates as`, `acts as`, `secures
positivity`, `securing the smoothness`, `functions identically`, plus
`leverages` twice in proof preambles. Five instances across five blocks.

---

## From agent:d02 (quantum-observable-universes dq_02) — 2026-08-22

42 prose blocks plus 3 data tables. Six trap fails, four inline fixes, and
29 anomalies. One was fixable and is already fixed; the rest are recorded.

### Fixed: a macro collision that silently typeset the wrong operator

`dq-squared-proof` wrote `\mathcal{L}_\xid\alpha`, intending the Lie
derivative along `ξ` of `dα`. But `\xid` is a **real macro** —
`main.tex:222` defines it as `\xi_d` — and LaTeX matches the longest name,
so the PDF rendered `L_{ξ_d}α`. The key cancellation therefore typeset as
`Θ ∧ L_{ξ_d}α = Θ ∧ dL_ξα`, which is not the identity being claimed; on the
KaTeX path it errors instead. Two sites, both in that block, none elsewhere
in `content/`. Rewritten with braces so the macro cannot re-collide.

The agent checked whether `\xid` was a typo or a definition before
reporting it, which is what made this actionable rather than a guess.

### `g-action-on-substrate`: the headline number, and why it survives

The block's result is `N_sym(q₀)` against a target `213.11`, quoted at
`−1.81 %`. Recomputed at 50 dps with the balanced `[n]_q`:

| quantity | printed | recomputed (proton pin) |
|---|---|---|
| `[4]_q²` | 16.892 | **16.88949** |
| `[2]·[4]²·[6]` | ≈ 216.96 | **216.9587226** |
| residual | −1.81 % | **−1.80598 %** |

So `16.892` is a round-then-square artefact (`4.11² = 16.8921`), and the
line that multiplies the printed values gives `216.9884`, disagreeing with
the `216.96` on the same line. **The −1.81 % headline is nonetheless
correct**, because it was computed from full-precision values — which the
pin test confirms: proton and muon agree to eight figures here
(`216.9587226` vs `216.9587285`), while the erroneous `1.1097` rounding
would give `216.8325` and print `−1.75 %`.

Three structural problems in the same block matter more than the rounding:

1. **`⊕` where the derivation needs `⊗`.** The trace display takes `dim_q`
   of a **direct sum** `A^{(W⁺)} ⊕ A^{(W⁻)} ⊕ A^{(Z)}` and the next step
   **multiplies** `[4]·[4]·[6]`. `dim_q` is additive over `⊕`:
   `[2]·([4]+[4]+[6]) = 29.374`, not 216.96. The derivation does not follow
   from its own display.
2. **An input outside the three calibrations.** (G-3) fixes
   `tr_F(ϱ*ϱ) = v²/m_e²` with `v ≈ 246 GeV`, "the empirical Higgs VEV".
   Mitigating, and worth stating because the authorNotes claim every factor
   is derived: (G-4) divides by exactly that trace, so `v` cancels and
   never reaches `N_sym`.
3. **The target has no provenance.** "the CODATA target `N_sym(q₀) =
   213.11`" carries no citation, no derivation and no witness field, and
   the entire −1.81 % rests on it.

Also: `e_H` is called a **rank-1** projector yet assigned trace dimension
`[2]_q`, the value (G-2) gives to *all* of `A^{(H)}`; Table 1 assigns the
photon a trivial `(0,0)` while giving Z the mixed weight, though both are
W³–B mixtures, and its last row ("residual matter sector") is not an
irrep, contradicting (G-1)'s "each `A^{(X)}` carries a unique irreducible
representation"; Table 2 names rows for Goldstones whose `q`-dimensions the
body assigns to the **gauge** components.

### Axioms that do not constrain what they name

`frobenius-hopf-substrate` axiom 3 reads "the Frobenius form `λ` satisfies
`μ∘Δ = (Δ⊗id)∘α∘(id⊗μ)`" — **`λ` never appears in it**, and the two sides
do not compose (`A→A` on the left; `A⊗A⊗A → A⊗A → A⊗A⊗A` on the right).
The standard form is `Δ∘μ = (μ⊗id)∘(id⊗Δ) = (id⊗μ)∘(Δ⊗id)`. In the same
block **the antipode `S` is unconstrained**: it sits in the sextuple and is
named in axiom 2, but no axiom relates it to anything —
`μ∘(S⊗id)∘Δ = η∘ε` is absent, and what axiom 2 states is counit
multiplicativity, not a Hopf compatibility.

### A citation that points at nothing, and a direction reversed

`emergence-to-quantum-flat` says "quantum flatness operates as a derived
consequence of **the instanton axiom**" — which inverts its own proof
(Step 2 *imposes* `B = F_A`, Step 3 *derives* `F_A⁻ = 0`), and
`grep -rn "instanton axiom" content/` returns **that line alone**
corpus-wide. There is no such axiom.

### A mis-attribution that recurs, so it is a pattern not a slip

Both `frobenius-simplification` and `fiber-adjoint-involution-proof`
credit `H⁰(Ad(A)) = 0` to non-degeneracy of the pairing — "any global
parallel section would pair with itself", which is no contradiction. The
corpus's own proof uses SU(2)-emergence plus **Schur**. Two blocks, same
wrong reason.

### Smaller, verified

`frobenius-su2`'s `Δ_μ(f)(g,h) = ∫_G f(xg)\overline{h(x)}dx` types `h` as a
group element on the left and a function on the right; its closer describes
**commutativity**, not associativity (the two-function statement is false
on non-abelian SU(2)). `fiber-adjoint-su2` gives a traceless **Hermitian**
`σ([ℓ])` and an **anti-Hermitian** orbit representative two lines later.
`heisenberg-commutator` equates a scalar to an operator, and `Θ(ξ) = 1`
identically for a normalised Reeb field. `fermion-boson-decomposition` uses
`\mathcal{H}_q^k` for harmonic forms while `notation-collisions.md`
registers `\mathcal{H}_q` as the shuffle Hopf algebra — and
`dilog-pentagon-is-associator`, in this same chapter, uses it that way.
Bare `J` appears in three blocks against the register's "we never write
bare `J`".

### Clean, recorded so it is not re-run

No convention-C `z` in any spelling — `z` does not appear at all. No braid
words. No raw `q₀` literal (only `:val[q_0]{precision=6}`). No absolute-mass
MeV claim. Categories bold `𝐂`, fibre functor `τ`, no deprecated 5-tuple.
No §3b violation: `g-action-on-substrate` is correctly kinded `conjecture`.

`operates as` for *is* occurs **22×** corpus-wide, so it is house style
rather than this batch's defect — worth knowing before someone "fixes" it.

---

## From agent:e00 (predicted-spectra eq_00) — 2026-08-22

37 prose blocks + 8 data tables, 35 anomalies. This is the chapter that
states predictions, and it shows: the findings are about what the numbers
mean, not about prose.

### The α_EM headline changes sign with the pin

`alpha-em-derivation-open-problems` quotes **+5.7 × 10⁻⁸** as its residual.
Every number in the block is **muon**-pinned. At the proton compute default
(the standing directive since 2026-08-07) the same quantity is
**−2.142 × 10⁻⁸** — opposite sign and 2.7× smaller. The `+2/(3π)` row moves
too: −4.180e-6 muon vs −4.259e-6 proton.

`alpha-em-categorical-trace-ratio-table-data` is also muon-pinned, and here
the table **can** distinguish the pins (they differ in the 8th digit of
`δ₉`), so this is not a rounding-invisible case. `1.1097` is excluded.

### "Both models close the 1.6 % energy gap" is false, and backwards

`breit-wheeler-pair-production-derivation`. The algebra checks out
term-by-term — five NF coefficients, `net_bare = 1 + h = 1.209060299`, both
polarisation limits. What fails is the conclusion:

- The **net → MeV conversion is never stated.** Recovering it from the
  block's own numbers gives `0.83205114 MeV/unit`, uncited.
- Under that constant, reaching `2mₑ` needs `φ = 0.0538675`, `s = 0.108282`.
  The block quotes **0.0487** and **0.0978**, low by a factor 1.106.
- Those values give `net = 1.205278 / 1.205165`, **below** the bare
  1.209060 — so `E = 1.0029 / 1.0028 MeV`, **worse than doing nothing**.
- And `φ`, `s` are fitted to `2mₑ` by construction.

### The Λ-vs-Cl₂ guard, live in content

`bring-hyperbolic-knot-bloch-decomposition` §Obs 2 writes
**"Vol(𝓑₃) = 8G = 8·Cl₂(π/4)"**. The value `8G = 7.327724753` is right; the
name is not. `Cl₂(π/4) = 0.9818721511`, so `8·Cl₂(π/4) = 7.854977208`, and
`G = Cl₂(π/2) = 0.9159655942`. This is precisely the shape AGENTS.md
describes — right number under the wrong name — so a grep for the bad name
would flag it while a grep for a bad value would not. Its own sibling
`bloch-wigner-mathlib-filler-table1-data` has it right (`4Cl₂(π/2) = 4G`).

### The wrong-trefoil braid word, third chapter running

`breit-wheeler-pair-production` gives `e⁻ = σ₀σ₁σ₀ "(trefoil)"`. Computed
from the induced permutation: `σ₁σ₂σ₁` induces `(1 3)`, so the closure has
**2 components** and is not a knot at all; Markov-reducing,
`σ₁σ₂σ₁ ~ σ₁²σ₂` destabilises to `σ₁² ∈ B₂` — the **Hopf link**. The
trefoil as a 3-braid is `(σ₁σ₂)²`. `e⁺` inherits it, and the rest of the
chapter uses the correct `e⁻ = T_{2,3} = σ₁³`.

`bring-hyperbolic-knot-bloch-decomposition`'s Markov-closure table is wrong
in **3 of 5 rows** (`σ₁`,`σ₂` → 2 components, not "unknot"; `σ₁σ₂`,`σ₂σ₁` →
1, not "Hopf link"; `σ₁σ₂σ₁` → 2 = Hopf link, not "trefoil"), and it cites
`σ₁³`, which is not an H₃ basis element. The section's conclusion survives;
the table does not. `categorical-neutron-table-data` repeats the same
mislabels on the same six basis elements.

### The Bloch-group five-term relation is inverted

`bloch-group-quotient-construction`. Tested at 30 dps with
`x = 0.3+0.7i`, `y = −0.4+1.3i`: the standard five-term residual is
**0.0**; the block's orientation (with `e₄`, `e₅` reciprocated) gives
**1.979625777**. `e₃ = e₂/e₁` matches the standard form, so no relabelling
rescues `e₄`/`e₅` — and since `D(1/z) = −D(z)`, the block's version flips
two signs.

### Claims that do not follow

- `borel-zagier-qou-volumes`: "**strictly stronger than irrationality**" is
  false. ℚ-linear independence of `{V₁,V₂,V₃}` does not imply any `Vᵢ ∉ ℚ`
  — `{1, √2, √3}` is a counterexample. The statement needs
  `{1, V₁, V₂, V₃}`. Also `Vol(𝓑₃)/Vol(5₂) = 2.591021365`, printed 2.592.
- `bring-hyperbolic-knot-bloch-decomposition`: the conjecture and both
  reduction claims live in `B(ℚ(ζ₁₅))`, but the Borromean class has trace
  field `ℚ(i)`, and **`i ∉ ℚ(ζ₁₅)`** (that needs `4 | 15`). The block's own
  Obs 2 already concludes `ℚ(ζ₆₀)`. Its field table is otherwise fully
  correct. Also `L6a4` **is** the Borromean rings (6³₂), listed as two
  atlas entries, so "the shared volume identity establishes `𝓑₃ ~ L6a4`"
  is an identity restated as a derivation; and "By the **Birman–Hilden**
  theorem, 3-braid closures yield hyperbolic knots up to 10 crossings" is
  misattributed and false as stated.
- `bohr-radius-categorical`: "a₀ at `q₀ ≈ 1.11` yields `5.29 × 10⁻¹¹` m" is
  the CODATA value. With the block's **own** `α_EM = 7.30870156e-3`,
  `a₀ = 5.2835550e-11` m. A calibration pass-through presented as a result.
  Its `.ts` kind is `conjecture` while the `.md` opens "Proposition."
- `bohr-radius-round8-findings`: "three structural properties" followed by
  **four** sections; and "identifying `n = 2k+1` exactly reproduces the Bohr
  `1/n²`" reproduces only the **odd-n subseries** — `1/4` and `1/16` have
  no `k`.
- `alpha-em-categorical-trace-ratio-table-data`: the `.ts` caption calls row
  5 "the CODATA α_EM definition", but `7.30870098e-3` is **not** CODATA
  (`7.2973525693e-3`) — `1/α = 136.8232089`, **0.1555 % high**. Rows 4 and 5
  are the same expression at the same `q₀`, so "exact within 10⁻¹²"
  certifies an identity, not an experiment.

### Convention C, with its dependence measured

`bohr-radius-round8-findings` uses `z = √q/(q+1) = 0.4993203342`. The
displayed `V_H`, `V[1]`, `V[2]` carry `z` **symbolically**, so the
cross-term-cancellation headline is convention-independent; any numerical
evaluation and the "optimal ordering" claim are not. Recording the split
because "flag every C value" without this distinction over-reports.

### Sweep damage: a new shape

Flattened imperative or bulleted lists rewritten as declaratives, producing
sentences with no subject-verb sense — *"The photon holonomy integral
defines over the fibre."*, *"The partition functions evaluate and limits
take k → ∞."*, *"A depth-k contribution defines 1/α_EM."* (four in one
block), plus *"The trace ratio identity determines the substrate-flow value
from the α_EM categorical-trace ratio"* (subject and object are the same
object). Six blocks. Distinct from the token-substitution and synonym-swap
classes already recorded.

Two §7a generator violations in the β-decay cluster (`T² = (q−q⁻¹)T + 1`,
and the skein written `q[L₊] − q⁻¹[L₋] = (q^{1/2}−q^{−1/2})[L₀]`), plus
`β⁻` emitting an **unbarred** `K_{0₁}` — breaking lepton number and
contradicting its own sibling's `L₀⁻ = T_{2,3} ⊔ T_{1,0}^σ`.

### Verified clean, recorded so it is not re-run

All 9 rows of the Breit–Wheeler product table; the `S₃` sign projector;
`V₃² = Δ`; bar-transfer clauses 1 and 3; the `φ²` band and `q₀ ∈ (1, φ²)`;
`dim Λ²ℂ¹⁰ = 45 = 9 + 36`; `α_shift(T_{2,9}) = 9`, `α_shift(T_{3,5}) = 10`;
every cyclotomic degree and `r₂` in the field table; and all four margins in
`bar-self-dual-confinement-band-proof`, which are pin-independent at the
displayed precision.

---

## From agent:e01 (predicted-spectra eq_01) — 2026-08-22

23 prose blocks and 22 data tables. **The tables carried the findings** —
which is the argument for reading them even though they take no trap
verdicts.

### A failing witness cited as confirming evidence

`e-hartree-categorical-derivation` states: *"The H₂ witness gives the
dimensionless ratio `E_bind/E_Hartree ≈ 0.170` … It matches the
standard-physics H₂ ratio ≈ 1/6."*

From `h2-molecular-binding.witness.json`:
`0.8645364577143441 / 27.211467573147633 = 0.03177103386`. **0.170 appears
at no key in the witness.** It is the *experimental* ratio (D₀ → 0.164563,
D_e → 0.174434). And the witness itself records

    {"name":"H2 binding energy within 5% of observed",
     "computed":0.8645, "expected":4.478, "passed":false}
    "allPassed": false

Root cause: tables 2, 3 and 11 are pinned to a **superseded run**. Table 2's
`Φ₁ binding 0.687` / `E_bind 4.64 eV` against the current `0.12847272688` /
`0.86453646` are ratios **5.3474** and **5.3670**; and `4.64/27.30 =
0.169963` is the quoted 0.170 exactly. Table 11's unstated "target" *is*
0.16996, verified across all six rows. Against the current witness those six
candidates score 5.246–6.029, so the mechanism Table 11 calls "a direct
symbolic computation" now supports nothing.

### The quantity to be derived is supplied experimentally in its own evidence

Same block, two different `α_EM` in one place. Table 2 uses the framework
value — recomputed `1/α = q[9]_q[10]_q = 136.823208854`, giving
`m_e c²α² = 27.29609 eV`, **0.3113 % above** the CODATA Hartree. The
witness cited as evidence uses `alpha_EM = 0.007297355976840865`
(`1/α = 137.035935`, i.e. CODATA) → `E_hartree_eV = 27.211467573`.

### Two tautologies presented as Mathlib gap closures

`cl2-pentagon-and-faddeev-partial`.
`Cl₂(0) − Cl₂(0) + Cl₂(0) − Cl₂(0) + Cl₂(0)` has three plus and two minus
terms, so it collapses to a single `Cl₂(0)`; and `Φₙ(0;q) = 1` makes
`(1−q)log Φₙ(0;q) − Li₂(0) = 0 − 0` for every `(q, n)`. The joint Lean
statement is literally `Cl_2(0) = 0 ∧ Li_2(0) = 0`, while the `.ts`
authorNote calls it *"closes a non-trivial portion of substantive Mathlib
gaps (2) and (3)"*. Table 1's own gloss concedes *"pentagon holds by
definition"*. Strict Lean Discipline item 5 / "Axiomatization is NOT a
Proof".

### The Λ-vs-Cl₂ guard, independently confirmed — and the Lean is the right side

`clausen-function-mathlib-filler` writes `Vol(𝓑₃) = 8Cl₂(π/4) = 8G`, where
`8·Cl₂(π/4) = 7.85497720840163` and `8G = 8·Cl₂(π/2) = 7.32772475341775` —
the middle term is **7.195 %** larger than both outer terms. The correct
form is `16Λ(π/4) = 8Cl₂(π/2)`.

**The `.lean` is correct** (`ClausenFunctionMathlibFiller.lean:139`,
`8 * Cl_2 (Real.pi / 2)`), and its docstring carries the smoking gun:
`` `G = Cl_2(π/2)` (NOT `Cl_2(π/2)`) `` — the NOT-clause repeats the thing
it negates, so it was written against `Cl_2(π/4)` and later half-corrected.
Table 1 in the same block self-contradicts. A **third** site is outside this
batch: `mass-theory/binding-scale-catalan-proof.md:4` (`G = Cl₂(π/4)`).

### Tables whose rows contradict themselves

- **`diophantine-valley-table-data`: 4 of 7 rows have a printed `n/p` that
  is not the `n/p` of the same row.** Br 35/44 printed 1.10, actual
  **1.2571**; Zr 40/50 printed 1.20, actual **1.2500**; Sn 50/70 printed
  1.30, actual **1.4000**; W 74/110 printed 1.40, actual **1.4865**. The
  `(p,n)` pairs are real nuclides; the first column is an unchecked
  1.10/1.20/1.30/1.40 decade ladder, and a "threshold-crossing" reading
  does not rescue it.
- **`chebyshev-torus-coefficients`: four mutually inconsistent laws for one
  `cₙ`.** The boxed `U_{n−1}(x/2)`, the block's stated recurrence, the
  correct Hecke transfer, and the referenced table each give different
  sequences — the boxed form needs `−c_{n−1}` and the transfer needs
  `+c_{n−1}`, so they diverge in **sign** from n=3. No single recurrence
  generates the whole table.

### `diophantine-valley` and `elliptic-stability-locus`: right answers, wrong routes

- Three mutually inconsistent normalisations of the Coulomb term appear in
  `diophantine-valley` (coefficients `4c`, `2c`, `c`); **(ii) and (iii)
  equated force `c = 0`**. Only the third matches the textbook SEMF
  `Z* = A/(2 + (a_C/2a_A)A^{2/3})`.
- **Mordell is misapplied**: Mordell–Weil gives *finitely generated*, not
  finite, and a positive-rank curve has infinitely many rational points.
  Finiteness of **integral** points is Siegel's theorem — and the block's
  own points are integral, so Siegel is what it wants.
- `elliptic-stability-locus`'s erbium result is reached by a route other
  than the equation it is presented as following from: the block's own
  `p² = (1−c)/(4c³)` gives **p = 270.93**, and its own match condition gives
  **237.5**, against the stated 67.8. The 67.8 ↔ erbium pairing *is*
  reproducible — via the **textbook** `Z = A/(2+cA^{2/3})` at A = 167,
  giving Z = 68.05.
- Its discriminant is printed 16× small (`−18.95` for `−303.145`), and that
  this is a slip rather than a convention is provable from the same line:
  the printed `j = 129.9` matches `c₄³/Δ` with the **standard** Δ, where
  `−18.95` would give `j = 2077`.

### `em-coupling-bring-zero-mode`: the residual is smaller than the pin shift

The table is arithmetically exact at the **old muon** pin. But
`tree(muon) − tree(proton)` is `1.0801e-5`, **relative 7.894e-8 — larger
than the claimed `+5.7e-8` residual**. Under the proton compute default the
two-term residual becomes **−2.14e-8**, flipping sign. And `+5.7e-8` is
**372σ**, not "approaching `σ_α = 1.5e-10`". Its cited witness
`alpha-em-correction-derivation-attempts.witness.json` **does not exist** —
checked against all 1421 witnesses in `computations/`.

### Recorded clean, including one I expected to fail

`α²/h⁴ = 1/(q²(q⁹−q⁻⁹)²(q¹⁰−q⁻¹⁰)²)` is algebraically exact. Table 10
verified row by row via `[n]_{−q^{±1}} = (−1)^{n+1}[n]_q`. Table 12's
characters reproduce with `χ_{(3,1)}+χ_{(2,1,1)} = −h` exactly. Table 13's
"≈[5]_q amplification" holds (5.280 vs 5.2204, 1.1 %). And the
**convention-D** parenthetical in Mechanism B is *correct* — D is exactly
what makes `det G = 0` and forces the `H_n/rad ≅ TL_n` reading. No
convention-C residue anywhere in this batch.

---

## From agent:e02 (predicted-spectra eq_02) — 2026-08-22

45 blocks, **92 anomalies logged** (full list in the agent's scratch; the
load-bearing ones follow). The trap register here is different from every
other chapter: only 3 fails across the diagnostic five, but 16 on
nonspeakable syntax — nominalisation density consistent with a
de-passivisation sweep, two of whose casualties were left ungrammatical
("The categorical structure defines over the commutative ring").

### Claims that are false, with the route

1. **`hadron-half-life-proof`: "in the classical limit `q→1`, `𝒲(1) = 0`"
   is false.** Computing `tr_M((σ₀σ₁)⁵)` in `H₃(q)` symbolically gives a
   polynomial whose value at `h = 0` is exactly **`z² = 1/4`** (`z(1) = 1/2`
   under both C and D). Independently: at `q = 1`, `H₃(1) = ℂ[S₃]` and
   `(s₀s₁)⁵ = (s₀s₁)² = s₁s₀`, whose trace is `z²`. Beta decay *does*
   vanish at `q = 1` — but by the sibling block's route (`Q = 0`), not this
   one.
2. **`groebner-nf-computation-table2`: 4 of 5 rows wrong.** `Σ_ℓ h(ℓ) = A!`
   at `r = 1`. The table gives 2, 4, 12, 36, 180 against the correct
   **2, 6, 24, 120, 720**. The stated `[3]_r!` is really `[2]_r²`
   (`S₃` has `h = 1,2,2,1`), and `[4]_r!` should have degree 6 — the
   longest element of `S₄` — where the table's has degree 4. **The entries
   are palindromic**, so the block's own Poincaré-duality remark does not
   catch this; only the `r = 1` count does.
3. **`hadron-q-self-correction-proof`: the closing bound is false as
   stated.** "`|δq/q₀| < 0.1 %` for all nuclei" holds along the valley
   (Fe-56 0.031 %, Pb-208 0.093 %, U-238 0.0999 %) and fails for real
   neutron-rich nuclides: **⁴⁰Mg 0.172 %**, ⁶⁰Ca 0.145 %, ²⁴O 0.141 %.
   The formula's supremum is 0.44 %. Its interpretation sibling
   compounds it: `A = 3` is not the maximum — `(A−1)/A²` peaks at `A = 2` —
   and the quoted "0.1–0.4 %" overstates the true 0.221 % maximum by 1.8×.
4. **`francium-extremal-metal` is refuted by its own table.** "The lowest
   ionization energy (4.07 eV)" and "decreases monotonically with `n`",
   against a table showing **Cs 3.89 < Fr 4.07**. All six values are
   correct against NIST; the block concedes the reversal two sentences
   later without withdrawing the claim.
5. **`force-knot-identification`'s skein is wrong and violates §7a.**
   Printed `q[L₊] − q⁻¹[L₋] = (q^{1/2}−q^{−1/2})[L₀]` against §7a's
   `L₊ − L₋ = (q−q⁻¹)L₀`. It is not a correct Jones skein under either
   substitution: with `q = t` the LHS exponents are swapped, with
   `q = t⁻¹` the RHS sign flips. **Load-bearing** — parity violation is
   derived from it two sentences later. The same block says "the three
   `S₃` subgroups of `S₅`"; there are **30** (10 supports × 3 each), so
   the definite description does not denote.
6. **`hadron-half-life-fermi`'s "2.1 ppm deviation from CODATA" matches
   nothing.** The bare `q⁻¹/([9]_q[10]_q)` — the formula named in that very
   sentence — is off by **1553 ppm**; CS-corrected is 0.399 ppm, the
   fixed-point cubic 0.0007 ppm, PSLQ 0.003–0.006 ppm. The nearest corpus
   quantity is the additive zero-mode residual −4.2 ppm, of which 2.1 is
   exactly half. The sentence also attributes the *bare* formula to "the
   Chern–Simons correction".

### The α_EM cluster is not on a common pin, and one witness misdescribes itself

The four routes disagree about which pin they are on: the CS route
reproduces **muon** exactly (137.035944554, 398.6 ppb, κ 1.88804) while the
fixed-point cubic strongly prefers **proton** (0.69 ppb vs 79.5 ppb muon),
PSLQ's "7 ppb" is muon (2.6 ppb proton), and the additive `+5.7×10⁻⁸` is
muon-only — **proton gives `−2.2×10⁻⁸`, opposite sign**. This is the third
independent arrival at that sign flip (e00, e01, e02).

`em-coupling-projection-probe.witness.json` **contradicts itself about its
own pin**: it records `q0Anchor: "proton"` with the proton value, while
`q0_source` and its assertion text both say "muon-anchored", and the
producer says "muon-anchored" in four places. The number is right and the
label is wrong — an inverted layer-straddle, the mirror of the hazard
AGENTS.md documents.

Its `CODATA_ALPHA_INV = "137.035999206"` is commented "CODATA 2018/2022"
and is **neither** (2018: …084, 2022: …177) — it is the LKB/Morel-2020
measurement. Three different unprovenanced α targets appear across this one
block family, and Table 1's headline "399 ppb" does not follow from its own
printed digits (those give 402.0 ppb; 399 is full-precision muon against a
target the table never names).

### Convention C, flagged with an honest limit

`hadron-half-life-proof` uses `1/(q^{1/2}+q^{−1/2}) = 0.4993203 = z_C`
exactly — a detector-blind spelling. The agent explicitly could **not**
determine from the block whether the argument depends on it (it may be an
independent symmetrising normalisation) and flagged it for producer
adjudication rather than asserting dependence. Recording that limit, since
the alternative is a confident guess.

### Verified correct, recorded as negatives

The two-photon normal form matches sympy term for term; all six Markov
traces in `frobenius-gram-matrix-table1-data` including `hz²+z`; the
golden-quartet Galois group entire, including `disc = 400 = 2⁴·5²` and the
Möbius fixed points of `(4−q)/(4q+3)` being exactly `{1/φ, −φ}`; the
Plancherel sums 0.98744 / 1.05056 against the quoted 0.987 / 1.051, tending
to 1 as `q→1`; `Δq_eff = (A−1)/A²·ℏ_q²` derived exactly; crossing numbers 9
and 10 via Murasugi; `Vol(S²)/(3Vol(S³)) = 2/(3π)` exactly.

And `groebner-nf-computation` carries the batch's **only correctly-scoped
durable negative**: "no per-generator transfer matrix can compute
`F_Pauli`" is a scope-(b) exclusion with its licensing invariant named and
verified — the shape the anti-overclaim rule asks for.


## From agent:f02 (mass-theory fq_02) — 2026-08-22

45 blocks, 450 verdicts, 5 inline fixes. Every number below was recomputed
rather than read off; the route is given where it is not obvious.

### A number matching no pin, and a claim off by 1600×

**F02-1. `topological-mass-trefoil` prints 207.1 for `Vol(4₁)/ℏ_q²`.**
Recomputed (`mpmath`, `Vol = 2·clsin(2, π/3) = 2.02988321`, `ℏ_q = 1 − 1/q`):

| pin | q₀ | Vol/ℏ_q² |
|---|---|---|
| proton | 1.1099785827513808 | **206.7683** |
| muon | 1.10997859555733471 | 206.768283 |
| old muon | 1.109978595554181 | 206.768283 |
| the 1.1097 error | 1.1097 | 207.7155 |

The printed 207.1 back-solves to **q = 1.1098808** — a *fourth* value
matching none of the three documented pins and not the known rounding error
either. Against CODATA `m_μ/m_e = 206.7682830` the formula achieves
2.1e-5 %; the printed number misses by **0.160 %**, i.e. the block
understates its own result by four orders of magnitude.

**F02-2. `three-halves-structural-factor` says the same identity closes
`m_μ/m_e` "to 0.034 %".** At the proton pin the true figure is
**+2.10e-5 % = 209.8 ppb** — which is precisely the documented μ–p substrate
tension — and identically **zero** at the muon pin, where the relation *is*
the pin. 0.034 % is ~1600× too large and corresponds to no pin.

**F02-3. Same block: the τ sentence omits ξ₃ and is impossible as written.**
`m_τ/m_e = 3477.23` would need `Vol/ℏ² = 34.137` without ξ₃, far outside any
10-crossing hyperbolic volume. The cited witness carries
`Vol(10₄₃) = 13.83304617` and `predicted_xi_3 = 2.4873628890`, and
`ξ₃·Vol/ℏ² = 3504.8` reproduces the witness's own
`rel_err_percent = 0.79443` exactly. So the muon sentence needs ξ₂
**excluded** and the τ sentence needs ξ₃ **included** — the two were written
from one template and the template is wrong in opposite directions.

### Convention C, including the spelling a source grep cannot see

**F02-4. `terms-2-6-higher-operations-table2-data` is convention-C
throughout.** Recursion `σ^k = A_k σ + B_k`, `tr = A_k z + B_k`:

| k | printed | z_C = 0.4993203 | z_D = 0.6126880 |
|---|---|---|---|
| 1 | 0.49932 | 0.49932 ✓ | 0.612688 |
| 2 | 1.10439 | 1.10439 ✓ | 1.12809 |
| 3 | 0.730204 | 0.730204 ✓ | 0.848527 |
| 4 | 1.25704 | 1.25704 ✓ | 1.30548 |
| 5 | 0.993002 | 0.993002 ✓ | 1.12145 |

All five match C; all five differ from D **in the first printed digit**. The
`1/(q;q)_k` column is independently correct, and the table cannot
distinguish proton from muon pin at its printed precision.

**F02-5. `toroidal-harmonics-delta-lambda` depends on convention C through
an identity, not a constant.** Its bridge turns on
`w = z² = 1/(2(cosh η + 1))`, which holds for `z_C` to 1e-31 and **fails for
`z_D`** (0.3753866 vs 0.2493208, a 51 % gap). This is the class the
detector-blindness taxonomy calls invisible: there is no `z = …` to grep,
only an identity that happens to be true in one convention. The block's ODE
reduction was re-derived by hand and is **exactly correct**, and
`P_{-1/2}/P_{1/2}(√5/2) = 0.9446492234` reproduces its printed 0.944649 to
six digits — the defect is scope, not arithmetic.

### The excised absolute-mass double-counting, still shipping

**F02-6. `tower-binding-energy-table-data` reproduces its own "Mass error"
column exactly** — all 7 values check as `(B_obs − B_pred)/M_atom`. That is
the finding. The underlying **binding** errors are **+121.6 % (²D),
−31.4 % (⁴He), +7.6 %, −10.1 %, −8.2 %, −7.2 %**; they land under 0.25 %
only because the denominator is a mass dominated by `Z·m_p + N·m_n`, i.e. by
the calibration. This is exactly the double-counting the 2026-08-11
absolute-mass excision removes. No pin, no witness, no producer.

**F02-7. `term6-binding-density` — prose vs its own table, factor 6.** The
prose says T₆ enumerates **ordered** triples (~A³); the table gives the
**unordered** `C(Z,3) + C(Z,2)N + Z·C(N,2) + C(N,3) = C(A,3) = A³/6`
(Vandermonde, verified at five (Z,N) pairs). The fitted α absorbs the
factor. The block also concedes α, β are "AME calibration constants", which
`rem:three-calibration-inputs-context` explicitly forbids.

### Citations that resolve to nothing, and a witness that misdescribes itself

**F02-8. A dead witness with a space in its filename.**
`spin-involution-lp-dual-invariance-proof` cites
`computations/canonical evaluation-phiq-pair-knot-markov-trace.witness.json`.
No such file; no `*pair-knot*` anywhere in `computations/`; the quoted
`0.06216177120816107` appears nowhere in the tree. The space is itself the
`canonical` ← script-name sweep substitution, so the citation was *created*
by the sweep. Its sibling citation is real:
`alpha-5-lp-dual-crystal.witness.json` has `allPassed: true` and genuinely
carries `y0_star = 570.6762423449366` and `26.82418994350443` — but
`q0Anchor: "muon"`, which the prose does not disclose.

**F02-9. `tau-amphichiral-sdp-probe.witness.json` straddles the two layers.**
Header says `q0Anchor: proton` (`1.10997858275138…`), while its assertion
`muon_canonical_pin_consistency` computes **206.768283** — the *muon*-pin
value of `Vol(4₁)/ℏ_q²` (proton-pin gives 206.768326). A comparison producer
classified on one layer; the exact hazard AGENTS.md §q₀ describes.

### Statements refuted by their own blocks

**F02-10. `thurston-volume-additivity`.** "One tetrahedron per crossing"
would give 4₁ four tetrahedra; the block's own Extremality section says 4₁
"comprises exactly two". Both the per-crossing sum and the torus-knot
argument rest on the false claim. (`v₃ = 1.0149416`, `2v₃ = 2.0298832` are
correct — not the `8·Cl₂(π/4)` error.)

**F02-11. `staircase-ew-residual`.** The conjecture says the matrix image
"has two nonzero eigenvalues"; the k=4 evidence in the same block says "the
top eigenvalue is degenerate" and cites `e[254]/e[188]` from a 768-dim
spectrum (`f^{(4,3,2,1)} = 768` verified). It also quantifies over all k ≥ 2
while recording k=2 as untestable.

**F02-12. `three-parameters-wedderburn-context`.** Its table maps std → m_e →
mass scale and alt → Q_β → interaction scale. Its H₂ cross-check then says
"Two irreps → q₀ and m_e" and "No standard representation → no interaction
scale needed". H₂'s irreps are sym and **alt**, so by the block's own table
H₂ *has* the interaction scale and *lacks* m_e — the opposite, reached by
silently relabelling std as the interaction scale.

**F02-13. sym/alt swapped across three blocks.**
`rem:three-calibration-inputs-context` maps alt(1³) → CAL-2 → q₀ and
sym(3) → CAL-3; `prop:three-parameters-wedderburn` and
`rem:three-parameters-wedderburn-context` both map sym(3) → q₀ and
alt(1³) → interaction/Q_β. Two against one; the calibration-inputs-context
table is the outlier.

**F02-14. `staircase-corner-hook-proof` — the k=3 pair does not reconcile.**
`q^{1/5} = 2.1087 %` at every real pin (2.1036 % at 1.1097). Applied to the
stated 2.19 % gap it leaves **0.081 %**, not the claimed 0.13 %; landing on
0.13 % would need a 2.057 % factor. The hook identity itself (arm = leg =
k−1, h = 2k−1) is correct.

### Typing, ring and convention errors

**F02-15.** `topological-mass-formula-algebraic-proof` asserts
`Habiro-hat(ℤ[q]) ⊂ ℚ(q)`. Backwards — the Habiro ring is strictly larger
and not contained in ℚ(q).

**F02-16.** `topological-mass-formula-algebraic` states
`Φ₁ = ln|Vol_{q₀}(β)|`, so `m = ln|Vol|/ℏ²`; its own proof and
`prop:topological-mass-formula` both give `Vol(K)/ℏ²`, **no logarithm**. The
statement also claims to bypass "hyperbolic volume conjectures" while its
proof's final step invokes the volume conjecture.

**F02-17.** `topological-mass-formula` — §3b-cond violation. Step 2 rests on
Kashaev–Murakami, carried as "Hypothesis 2" on the Lean structure, but the
`.md` opens with a bare `**Proposition.**` and `uses[]` names no `conj:`.
Clauses 3 and 4 both fail. Same block, one paragraph apart: prose calls Vol
"the imaginary part of the Chern–Simons functional" while the display two
lines later writes `Re tr(…) = Vol(K)`;
`substrate-cohomology-calibration-story` takes Vol as the **real** part
(Neumann–Zagier `Vol + i·CS`). It also cites "Möbius energy" for the CS
correspondence — an unrelated functional.

**F02-18.** `three-calibration-inputs` — ring contradiction: "a ℚ(q₀)-element
`Ô(q₀) ∈ ℤ[q₀^{±1/2}]`". Different rings, and the block's own example breaks
the narrower one (`E₀ = m_e/(q₀(q₀−1))` needs `(q₀−1)⁻¹`).

**F02-19.** `substrate-cohomology-calibration-story` — sign error. Crossing
eigenvalues are `q` and `−q⁻¹`; with `λ = log q` these are `cosh λ + sinh λ`
and `−(cosh λ − sinh λ) = sinh λ − cosh λ`. The block writes "these split as
`cosh λ ± sinh λ`", dropping the minus. It also labels q₀ itself "CAL-2"
(CAL-2 is 𝔇_β; q₀ is what it fixes) and reuses `τ` for a monodromy trace and
`λ` for `log q` — both AGENTS.md-named collisions.

**F02-20.** `tmli-constituent-composite-agreement{,-proof}` — type error plus
sibling contradiction: "`∏ V̂_i` and `tr_M(ρ(β))` evaluate the same element
of `H_N(q)`", but both are scalars, not algebra elements. And
`prf:spin-involution-lp-dual-invariance` states the product convention "does
NOT respect the Hecke-algebra structure", attributing a 1.326× discrepancy
to exactly that gap.

**F02-21.** `tau-all-orders-bridge` — not a dichotomy. "Exactly one of the
following holds", but option 2 adds "coincidentally share only their h²
coefficient" beyond the negation of option 1, so the pair is not exhaustive.
`α₆ = α₈ = 0` and "computations up to h⁸" carry no witness.

**F02-22.** `torus-knot-zero-volume-via-reeb` — closure of `σ₁σ₂` in B₃ is
`T_{3,1}` = the **unknot**, not the trefoil (`(σ₁σ₂)² = T_{3,2}` or `σ₁³`).
The conclusion survives: the unknot has zero volume too.

**F02-23.** `topological-field-ansatz-table-data` — every knot
identification verified (T_{2,3}/T_{2,5}/T_{2,7}, 4₁ amphichiral, Borromean
= 6³₂, deg = m), but the framework use contradicts two siblings: it assigns
4₁ to the **Higgs** while `three-halves-structural-factor` writes
`K_μ = 4₁`, and it assigns **torus** knots to μ and τ, which two blocks in
this same batch prove have zero hyperbolic volume.

**F02-24. Scope discipline.** `terms-2-6-higher-operations` writes an
unscoped "dead-end". The (b)-justifying invariant genuinely exists here
(`HH¹ = HH² = 0`, semisimple, per the block's own table), so the fix is to
*state* it as scope-(b) — not to delete the finding. Its third table row
("Φ_q ≠ finite-dim character") cites no invariant and is scope-(a) at best.

### Sweep damage, three shapes

- **`canonical` ← `numerical(ly)`**: `three-calibration-inputs-proof`
  ("pinned **canonical** by the dimensionless ratio"),
  `three-calibration-inputs` ("pinned **canonical** through its proxy"). Not
  fixed inline — `canonical` is a loaded word in this corpus and the repair
  should be deliberate.
- **Script-name substitution**:
  `spin-involution-lp-dual-invariance-proof` ×3, including "**The** / the
  canonical formalism / (per prop:operator-selection-lp) confirms";
  `staircase-corner-hook-proof` ×2, leaving both quoted percentages
  provenance-free.
- **Sentence-initial lowercase**: `spectral-sequence-collapse-proof`,
  "categorical derivation steps need only enumerate…".

**F02-25. A dangling boilerplate paragraph, twice.** `tau-all-orders-bridge`
and `thurston-volume-additivity` both **end** with the identical stub
"**Archimedean specialisation.** What follows sits on the archimedean
side…" — and nothing follows in either.

**F02-26. `three-calibration-inputs-proof` — stale precision figure.**
`m_p/m_e (6 × 10⁻¹¹)` is the superseded 0.06 ppb; the live value is
0.017 ppb = 1.7e-11.

**F02-27. `three-calibration-inputs-context` — CAL mislabel.**
`E₀^(cal) = Q_β(n)/|Δ(net)| ≈ 4.155` is tagged "(CAL-3 cross-check)" while
the same block states four times that Q_β is the **CAL-2** proxy. Its
numerics all check: `E₀^(N=0) = 4.185981`, `E₀^full = 4.227483`,
`Q_β = 0.783646` (+0.168 % vs CODATA 0.78233, matching its own "0.17 %"),
`4.155/0.78233 = 5.311`, SM count 6+3+4+3+1+1+1 = 19.

### Verified correct — recorded so a later pass does not re-flag them

- **`symbolic-character-table`.** `c_λ = f^λ/2` for self-conjugate λ was
  derived from `χ^λ(odd) = 0` and reproduces **all four rows**
  (2/6/16/20 → 1/3/8/10); the three pair characters check against the S₅
  table at q→1; Plancherel 35.6 % ≈ the stated "36 %".
- **`torus-knot-delta-q-writhe`.** Every writhe correct, and the block
  **understates** its own invariant: `w − m` is identically
  presentation-independent, not merely its parity.
- **`t-beta-markov-frobenius-collapse{,-general}-proof`.** All five steps
  correct, with an honest note that cyclicity goes unused.
- **`terminal-resolution`.** Table internally exact, and the absolute-mass
  excision correctly implemented.
- **`toroidal-harmonics-delta-lambda`'s golden-ratio section** — the
  batch's best example of anti-fit discipline, notwithstanding F02-5.


## From agent:f00 (mass-theory fq_00) — 2026-08-22

45 blocks, 450 verdicts, 2 inline fixes. Only 3 trap fails — this chapter's
prose is in good shape, and the batch's value is entirely in what the
full-context read caught alongside it.

### The wrong knot, confirmed twice by independent routes

**F00-1. `figure-eight-branching-rule` defines 4₁ as a word that closes to
the UNKNOT.** The block gives `4₁ = σ₀σ₁⁻¹σ₀⁻¹σ₁`. Reduced Burau over exact
`ℤ[t,t⁻¹]`, `det(I−B)·(1−t)/(1−t³)`:

| word | Δ(t) | is |
|---|---|---|
| `σ₀σ₁⁻¹σ₀⁻¹σ₁` (the block's) | `1/t ≐ 1` | **unknot** |
| `(σ₀σ₁⁻¹)²` (genuine 4₁) | `−1 + 3/t − 1/t² ≐ t − 3 + t⁻¹` | figure-eight ✓ |
| `σ₀³` in B₂ (control) | `t² − t + 1` | trefoil ✓ |

So **every `b_λ·h²` term in that block is computed on the wrong knot.** In
`[2,1]` the true character is `q⁴ − 2q² + 1 − 2q⁻² + q⁻⁴`, not `−1 − h²`;
the two agree only at q = 1.

This corroborates the same finding reached independently by **agent:r07** on
a different chunk, and I re-verified it a third time in the coordinating
session with a separate sympy implementation. Three routes, one answer.

### A coefficient carried at two values, where only one reproduces the headline

**F00-2. `c₅` disagrees across five blocks.** The proposition and tables 1–2
use `c₅ = −(b² + ½) = −1.2527`; the context block (×2) and table 3 use
`c₅ = 3c₃² + b = +12.868`. At `u⁵ = 4.4822e−11`:

| c₅ | contribution | N=4 → N=5 |
|---|---|---|
| −1.2527 | −0.0561 ppb | −0.57 → −0.63 ppb |
| +12.868 | +0.5768 ppb | −0.57 → **+0.0068 ppb** |

Only the second lands on the published "~0 / +0.04 ppb". **The context block
is right; the proposition carries the superseded coefficient.**

**F00-3. The ladder headline matches no row of its own table.** The
proposition claims −0.0066 ppm; its table 2 gives +6.02 ppb (N=3) and
−0.57 ppb (N=4) — wrong sign and ~10 % off.

**F00-4. `h` is undefined in the ladder proposition.** `α = (z−1)h/2`
requires `h = q − q⁻¹` (which reproduces N=1 = +73.64 ppm against the
printed 73.79); reading `h = ℏ_q` gives +1254 ppm, off by 17×.

**F00-5. `S(q₀) ≈ 0.18689` is not S(q₀).** The block's own formula gives
**0.18720719**. 0.18689 is `Q_β^CODATA/E₀(q₀)` — and the two differ by
exactly the 0.168 % that the same block quotes elsewhere
(`Q_A/Q_CODATA − 1 = 0.167738 %`).

### A retraction, recorded because it is worth as much as the finding

**F00-6. RETRACTED by the auditing agent mid-batch.** It first flagged the
direction gate's "2.1e−7 (210 ppb)" as 18× overstated. On recheck that is
**exact**: "the substrate variable" means the *ladder* variable u, not q, and
`u(proton) = 0.008517234550156142` vs `u(muon) = 0.008517236340043958` is
210.15 ppb. The 18× is the amplification `d ln u/d ln q = 2/(qℏ_q) = 18.19`,
i.e. the agent had found the amplification factor and mistaken it for an
error. Only the block's wording is ambiguous; the number is right.

### The c_k conflation AGENTS.md names, found again

**F00-7.** "Cross-anchor swing ≈ 3.5 % at c₃" is `|−2 − c₃|/2 = 3.46713 %` —
the **gap to the integer candidate**, not the swing. The true swing is
**2.37478 %**. This is precisely the normalisation-mistaken-for-discrepancy
class the AGENTS.md c_k correction was written about.

**F00-8. Stale c₃.** The context block's "−2.010 at the muon pin" is the
pre-#1422 value (current −2.02020024), and it implies a 2.85 % swing.

### Convention C, load-bearing and — unusually — decidable

**F00-9. `frobenius-s-classification-table2` gives
`z = (q^{1/2}+q^{−1/2})⁻¹ = 0.49932033`** — convention C in the spelling the
detector-blindness taxonomy lists. Here it is load-bearing rather than
cosmetic: z enters `Φ₁ = Σ log|z aᵢ + bᵢ|`, and `bar(z_C)/z_C = 1` while
`bar(z_D)/z_D = q⁻⁴`, so the "+1" S-eigenvalue — and the parent block's
"exactly one S-odd term" — is a statement about C, not about the canonical
convention. In the direction gate, switching to D moves the refuted family
from `m ≥ 4` to `m ≥ 5` (`0.998/z_D⁴ = 7.08` passes; `/z_D⁵ = 11.56` fails).

### Proof steps that do not hold

**F00-10. Step 3(c) of the stratified proof is false.** "λ has a box with
hook k ⟺ depth ≥ k" fails at **λ = (2,1)**: hooks are {3,1}, maximum 3, and
there is no hook of length 2. 22 counterexamples up to n = 7.

**F00-11. Step 3(d) is malformed.** `F_n(z) = Σ_λ dim_q⁻¹ z^{|λ|}` is a
monomial, since `|λ| = n` always — coefficient 2.4972905 at n=3, which is the
sibling table's own number — so it cannot equal
`∏(1 − q⁻ᵏz)^{−c_k(n)}·u_n(q)` (at n=3, `c₃(3) = 3`).

**F00-12. Step 4 does not follow from Step 1.** Step 1 gives
`⟨Z^(k), Z^(ℓ)⟩ = 0` for `k + ℓ ≠ N`; Step 4 needs orthogonality for
`k ≠ ℓ`. Under Step 1 the vanishing is `k > N − k_*`, which matches only if
`k_* = N/2`.

**F00-13. `ramified-disc-fusion` clause 3 contradicts its own prose.** The
DFT gives `w_k → ζ^{−k}w_k`, which the prose states correctly; clause 3's
uniform `ζ w_k` is wrong. Separately, C₃ monodromy is already regular — S₃
arises only after adjoining orientation reversals, again as the prose says.

### Provenance

**F00-14. A deprecated witness at the old muon pin.**
`mn-classical-parity-blind` sources `_deprecated/schur-weyl-mn.witness.json`
(`q₀ = 1.1099785955541805`, the **old muon** value), whose own notes say it
"requires ribbon q-weights (next iteration)". Its column "Nonzero χ^λ
partitions" is **false**: 2/6/18/40 partitions have χ ≠ 0, not 1/2/3/5.

**F00-15. Pin-attribution mismatch.** The radius gate says "extraction at
q₀ = 1.10997858…" (proton) while its witness records
`1.1099785955573347…` (**muon**).

**F00-16. Sweep damage.** `partition-sum-…-table5` carries "Deuteron gap
(**the formal derivation**)" in the slot where the sibling row carries a
backticked script name; also "canonical evaluation", "canonical precision
ladder", "via the canonical formalism", "From the canonical formalism",
"canonical anchor (verified)".

**F00-17. Unprovenanced symbols.** `N_sym ≈ 1.90` (hoefsmit table 2) has no
definition, witness or derivation — and its own context block calls the
Plancherel framing "incorrect". `P_n(q,z)` in `qz-bicompletion` is undefined;
`J` in `reeb-exceptional-divisor` is undefined.

**F00-18. Rounding.** `30/8 = 3.75` printed as 3.7 (two rows) beside an exact
7.0; a ratio `1.00039344` printed 1.00036, recomputed from an
already-truncated 2.5009; `955.49/1.019741349 = 936.9925` against a printed
936.994; and "within 0.1 %" is **0.10838 %**, while the parent block's
"within 0.1 %" is **0.1477 %** — refuted by its own table's `−0.14 %`.

### Verified correct — recomputed from scratch, so a later pass does not re-flag

All 20 Hoefsmit pure tableaux and all eight multiplicities 4/2/1/3/3/1/2/4 —
including the counter-intuitive asymmetric 2/1/3 — with
`tr_pure = 41.6949`; all 7 skew-SYT counts; all 8 Plancherel weights
(summing to exactly 1); `Σ 1/dim_q` at n = 3,4,5,6 to the last printed digit,
and the exact 5/2, 19/6, 46/15, **473/144**; `Σ W_λ = 1` for the Frobenius
weights; `8G = 7.32772475342 = 2·V_oct` (**not** the `8·Cl₂(π/4)` error);
`Φ_q(0.989) = 671094`; `u(proton)` to **17 significant digits**; the
per-nucleon shift `1 + 18Z + 21N` exact in all six rows; `V_L(1) = (−2)^{n−1}`;
and the 3-CAL table.

**Pin discrimination — a useful negative.** No table in this batch separates
the proton pin from the muon pin at its printed precision. The erroneous
`1.1097` *is* excluded by `tr_pure` (41.56 vs 41.69), by `Φ_q(0.989)`
(7.0e5 vs 6.7e5) and by the parity-blind figures (6.7143e−1 vs 6.7145e−1) —
but **not** by `partition-sum-table1`, where all three pins print 1.2761.


## Independent re-verification of Tier-1 item 3 — 2026-08-22

Both halves were promoted into the owner brief on one agent's report, so I
re-derived them in the coordinating session before leaving them there. Both
hold, and the Killing-form one is worse than recorded.

**`ω_V` is identically zero — one line, no computation.**
`categorical-dq-squared-proof.md:37` defines
`ω_V = d(π_V(d 1_A)) ∈ Ω²(A)`. In any first-order calculus `d` is a
derivation, so `d(1_A) = d(1_A·1_A) = d(1_A)·1_A + 1_A·d(1_A) = 2 d(1_A)`,
hence `d(1_A) = 0`; `π_V` is linear, so `π_V(0) = 0` and `ω_V = d(0) = 0`.
This needs nothing about the calculus beyond `d` being a derivation. The
middle term the block simplifies to `ω_V ∧_q [ξ, α]` therefore vanishes for
**every** α, which is not what a curvature term is for.

**`adjoint-trace`'s Killing identity — confirmed, plus a type error the
numbers obscure.** Recomputed over the `sl(2)` basis `{H, E, F}` with
sympy:

| check | value |
|---|---|
| `tr(ad X)` for X ∈ {H, E, F} | **0, 0, 0** (perfect algebra) |
| `B(H,H) / tr(H²)` | 8/2 = **4** |
| `B(E,F) / tr(EF)` | 4/1 = **4** |
| `B(F,E) / tr(FE)` | 4/1 = **4** |
| `f = id`: `tr(ad id)` vs `−2 tr_{ℂ²}(id)` | **0 vs −4** |

So on `su(2)` the block's chain `tr_Ad(f) = tr(ad f) = −2 tr_{ℂ²}(f)` reads
`0 = 0 = 0` (su(2) elements are traceless), it fails off `su(2)`, and the
correct normalisation is `B(X,Y) = 4 tr(XY)` — the general `sl(n)` value
`2n·tr(XY)` at n = 2. Both sign and magnitude are wrong.

**And the coefficient is not the real defect.** `tr(ad f)` is a *linear
functional* on the algebra; the Killing form `B(X,Y) = tr(ad X ∘ ad Y)` is
*bilinear*. No linear functional "recovers" a bilinear form, at any
normalisation. Fixing `−2` to `4` would leave the sentence just as wrong,
which is why this is worth stating separately from the arithmetic: the
repair is to write the pairing, not to correct the constant.


## From agent:f01 (mass-theory fq_01) — 2026-08-22

45 blocks, 450 verdicts, 9 inline fixes. `trap-superlative` failed **16
times**, far above this campaign's norm, and the reason is diagnostic rather
than stylistic: **9 of the 16 attach to a claim the block's own witness,
table, or sibling refutes.** In this chapter the unqualified claim is
usually the *carrier* of a substantive error, not decoration on a correct
one. That is worth knowing for how the axis is read elsewhere.

### Five blocks cite a witness that does not support them

**F01-1. `s4-s3-half-symmetric-projection` is marked `status: "verified"`
against a witness that reports failure.**
`lambda-scale-rd-h4-half-symmetric.witness.json` records
`pi_HS_at_q1 = "0"`, `h0 = h2 = h4 = h6 = 0`,
`h0_equals_5_over_2 = **false**`, `h2_equals_minus_G_within_1pct =
**false**`, and `pi_HS_at_q0 = 0.2584333` against a target of 2.4599523
(9.5×). Its `allPassed: true` is **vacuous — the assertions array is
empty.** The agent re-derived `pi_HS_at_q1` from the witness's own
characters: `(1+1+0−1−1)/4 = 0`. And the producer,
`lambda_scale_rd_h4_half_symmetric.py`, tests the **purged** `λ_scale`
ansatz (absorbed 2026-05-23, `ffdd84409`).

**F01-2. `rem-qstar-decay-sector-q0` cites a witness whose passing assertion
asserts the claim the block retracts.** `assertions[2].source` reads *"q\* is
an independent decay-sector determination of q0"*, passed — while the
block's own title says it is **not**, and calls the reasoning circular.
Separately `data/q_star/frac_muon_ward_pct = 80.29605` is the Vol(4₁)-window
fraction, not q\*'s position; recomputed from the stored
`q_star = 1.109978593031523288` the position is **80.27627 %**.

**F01-3. `schur-weyl-mass-decomposition` is marked "verified" against a
witness with `data = {}`**, no assertions, whose own description calls the
object a "candidate". Its "observed 5 %–20 % binding-energy drift" has no
citation, derivation or witness anywhere.

**F01-4. `six-canonical-knot-operators-table-data` is wrong in 2 of 6 rows
against its own producer — confirmed three ways.**
`reeb-flow-garside-closed-form-verification.witness.json` (all assertions
pass) gives `predicted_twists_in_q_pi_units = (0.5, 0, −0.5)` for **both**
3-cycles; the table says "+q,+q,+q uniform" and "−q,−q,−q uniform". (a) The
witness asserts `Σψ = 0` for all six operators, and `(+q,+q,+q)` sums to
`3q`. (b) Concatenating the row's own letters — `(+q,−q,0)` then
`(0,+q,−q)` — over the witness's recorded `n_sub_intervals = 2` averages to
exactly `(0.5, 0, −0.5)`, and the table's **own Garside row already uses
that convention correctly** at `(2/3,−1/3,−1/3)`. (c) The witness gives both
3-cycles the *same* vector, so the table's sign flip is wrong twice over.
The permutation column is entirely correct. Repeated in prose in
`six-canonical-knot-operators-context` and in
`six-operators-via-vertex-factorisation-table-data`.

**F01-5. `sigma-shell-…-table-data` is stale in 4 of 6 rows** against
`sigma-shell-from-beta-chain.witness.json` (row A=2): `y_(3,2,1)` 0.00731845
vs **"0.0"**; `χ^(3,2,1)(β_D)` −1.88451 vs **−1.97227244615**;
`|tr_M(β_D)|` 0.388286 vs **0.575172395398** — the 48 % import-cone drift
AGENTS.md documents for `tr_M_atom`; `y_target` 0.001331 vs **"0.0"**; ratio
1.122 vs `ratio_pct` **"−100.0"**. The witness reports `allPassed: true`
regardless. The table is internally self-consistent (its own inputs
reproduce 0.0013315605 and 0.0011854589), so this is staleness rather than
arithmetic — **except** that ratio 1.12324 is 12.32 %, so "within 12 %" is
false on the table's own numbers.

### Hyperbolic-geometry constants: three errors in one parenthetical

**F01-6.** `s4-s3-half-symmetric-projection-proof`. Recomputed at 30 dps and
confirmed independently in the coordinating session:

| quantity | value | the block says |
|---|---|---|
| `G = Cl₂(π/2)` | 0.915965594177 | — |
| `Λ(π/4)` | 0.457982797089 = **G/2** | "G = Λ(π/4)" — off by 2 |
| `V_oct = 8Λ(π/4)` | 3.66386237671 = **4G** | "G = ½V_oct" — G is V_oct/4 |
| `Vol(ℬ₃) = 8G` | 7.32772475342 = **2·V_oct** | "eight cells" — it is **two** octahedra |

Cross-check: `snappy-cusp-seeding.witness.json` records L6a4 with
`num_tetrahedra = 8` — the 8 is **tetrahedra** (2 octahedra × 4), which is
plausibly where "eight cells" came from. This kills the block's "per-cell
ratio 1/8" and "one of the eight cells". Note `8·Cl₂(π/4) = 7.8549772` is
the *separate* known error and is not what is happening here.

**F01-7. Same block, an unexplained factor of 2.** It derives
`dim_half-sym = 1+3+1 = 5` and a factor `2/5`, then writes
"(5/2) × (2/5) = 1" calling `5/2` the half-symmetric count; `5 × 2/5 = 2`.
The witness independently reports `h0_equals_5_over_2 = false`. The
branching table itself is correct in all 5 rows (`Σ dim² = 24 = 4!`).

### `det T = −1` is not a theorem

**F01-8. `skein-polynomial-transfer-matrix-proof`.** From the block's own
`T_j` and `(c,d)`: `pp → −1` ✓, `nn → −u² + u² − 1 = −1` ✓, but the mixed
p–n row gives **−1.010926552** — 1.0927 % off, at both pins (recomputed
independently). The closed form is `−(q+q⁻¹)²/4`, confirmed from the
eigenvalues `±½(q+q⁻¹)` of `½(σ+σ⁻¹)`, agreeing to 25 digits. The error is
structural: `det` is multiplicative, so `det σ = det σ⁻¹ = −1` says nothing
about their **average**.

### Knot theory and group theory

**F01-9. The Skein relation is written in HOMFLY form.**
`skein-generation-proof` gives `q·L₊ − q⁻¹·L₋ = (q−q⁻¹)L₀`; AGENTS.md §7a
fixes `L₊ − L₋ = (q−q⁻¹)L₀` (from `σ² = (q−q⁻¹)σ + 1` times `σ⁻¹`).
`reidemeister-mass-invariance` **in the same batch** has it right — two
blocks one directory apart disagree on the convention.

**F01-10. A Garside closure called non-torus is the Hopf link.**
`six-operators-via-vertex-factorisation`: "yields a non-torus braid,
contributing a positive hyperbolic JSJ piece". But `σ₁σ₂σ₁ ∼ σ₁²σ₂`
cyclically, `σ₂` occurs once with `σ₁² ∈ B₂`, so Markov destabilisation
gives the closure of `σ₁²` — the **(2,2) torus link = Hopf link, Vol = 0**.
Permutation (13), cycle type (2,1) ⇒ 2 components, confirming. Same claim in
`six-canonical-knot-operators-context`. The 3-cycle half is correct
(`σ₁σ₂` → unknot).

**F01-11. S₃ does not embed in SU(2).** SU(2) has a *unique* element of
order 2: `g² = I` with `det g = 1` forces eigenvalues both `+1` or both
`−1`, i.e. `g = ±I`. S₃ has three involutions. So "the S₃ holonomy of
`ρ : B₃ → SU(2)`" needs SO(3) = PSU(2), or a projective representation.

**F01-12. "Precisely the torus knots" omits the graph-manifold class.**
Zero simplicial volume is torus knots ∪ unknot ∪ their connected sums and
iterated cables. The granny knot `3₁#3₁` has Vol 0 and is not a torus knot
(torus knots are prime). The same block's fermion list also skips the
**muon** — the CAL-2 proxy — between electron and tau.

**F01-13. A hypothesis unsatisfiable in 5 of its own 7 cases.**
`sigma-shell-…-derivation` says "let `λ_shell ⊢ n` be **the** staircase
partition of n" with `n = 3·A_magic`, giving n = 6, 24, 60, 84, 150, 246,
378 — of which only **6 = T₃** and **378 = T₂₇** are triangular. Its title
also says "derivation … **from** compound β-decay chain Q-values" while the
body says "**entirely independent** of 𝔔_β and the AME chain".

**F01-14. "A real q₀ can never flip the sign of S" is false.**
`S = c₃ + Vol(4₁)` is a real function that changes sign between two real
q₀ — and the sibling `rem-qstar` **root-finds that very zero** at
`q* = 1.1099785930315233`, 80.28 % of the way p→μ. (Verified: the probe's
hardcoded `S_TARGET` reproduces exactly from `c₃(μ) = −2.0202002328`,
`c₃(p) = −2.0693425728`, `Vol(4₁) = 2.0298832128`; the ε values check at
+0.0148679 / +1.339 % and −0.0605885 / −5.459 %.)

**F01-15. Wrong π exponent.** `rem-ohtsuki-tower-bar-parity` writes
`κ_n ∈ ℚ(√3)·π^{⌈n/2⌉}`, contradicted by its own `κ₂ = 2π²/27`
(`⌈2/2⌉ = 1`). The canonical producer prints `π^n`:
`κ₅ = (110011/688905)√3π⁵`, `κ₆ = (207892/295245)π⁶`,
`κ₇ = (32729683/26572050)√3π⁷`. Separately, summing the block's own
`T_λ(q⁻¹) = (−1)^{n−1}T_{λ'}(q)` over its 11 blocks gives
`tr_M(β_D)(q⁻¹) = −tr_M(β_D)(q)` at n=6 — the **whole** trace is bar-odd,
which is stronger than, and in tension with, "g₂ is carried by the pair
asymmetries".

**F01-16. A summary table refuted by its own footnote.**
`reidemeister-mass-invariance` gives "Writhe w | × | ✓ | ×\*"; R-III
preserves writhe, as the block's **own footnote** says, and as its own
"Shell number n" row — the same quantity — marks ✓ under R-III.

### Convention C, and one case where the near-match *is* the artifact

**F01-17.** `skein-polynomial-transfer-matrix` sets
`z(q) = 1/(q^{1/2}+q^{−1/2}) = 0.4993203342` (D gives 0.6126880371). The
dependence is load-bearing, not cosmetic: the proof's cancellation step, the
ring `M₂(ℤ[q^{±1/2}])`, and the `deg ≤ A²−1` bound all rest on half-integer
powers that only C produces.

**F01-18. The Reeb pair — the "near-match" is a convention-C artifact.**
`reeb-linking-cwf-normalization` / `reeb-pn-magnitude-criticality` use "the
Markov bond factor `z = 1/[2]_v`" = `√q/(q+1)` = 0.4993203342. The algebra is
z-agnostic and survives; the number is not. Under C, `g_C = 0.4467270679`
gives `5g = 2.2336` against `B(²H) = 2.2246` — **0.408 %**, the quoted
near-match. Under canonical D, `g_D = 0.5224286690` gives `5g = 2.6121` —
**17.42 %**. The agreement is produced by the excised convention.

**F01-19. Convention unstated.** `six-term-mass-formula-complete` and
`…weights-table1-data` carry a factor `z²` with `z` never defined. The agent
**declined to guess** and said so; `z²` differs by 1.506× between the
conventions (0.37536 vs 0.24932).

### Stale figures — including one in AGENTS.md itself

**F01-20. `dc₃/dq ≈ 4.7e6` is wrong; three routes give 3.84e6.** Secant from
the block's own anchors: **3.83746e6**. `2.37 × (1/u³)` at `u = 0.00852`:
**3.83204e6**. The block's own witness: `S_prime_qstar = 3838404.458` with
`inv_u_cubed = 1618467.41` (ratio 2.3717 = the quoted prefactor). 4.7e6
would require `u = 0.0079595`.

**This one propagates into AGENTS.md.** Its §formalize-first-probe precedent
read `dc_3/dq ≈ 4.6e6`, as do five other sites. That figure is the
**stale-c₃ twin of the "≈ 3 %" swing AGENTS.md already corrects** — both
came from the pre-#1422 muon `c₃ = −2.0097` and its 2.88 % swing, and both
should have been re-derived together. **The prune is unaffected**: 3.84e6 is
just as impossible for a smooth real `f`, so the real-q c₃ family stays
killed. Corrected in AGENTS.md and `local/compute-author` §precedent-table
this session, with the routes recorded inline; the four audit-doc sites are
historical records of that analysis and are left as written.

**F01-21. `rem-qstar`'s "≈367× more precise" uses the superseded 0.06 ppb
proton figure** (22/0.06 = 366.67). The live figure is 0.017 ppb ⇒
**1294×**. Its companion "≈0.0007 % muon-ward" recomputes to 0.000744 % at
0.06 ppb but 0.00006 % at 0.017. The witness carries
`proton_over_muon_precision = 366.7`, so producer and prose are stale
together. *Every other rem-qstar figure verifies*: window 0.0491423,
σ(c₃) = 1.262 = 61.0 %, 0.0313σ / 0.00767σ, band [0.8073, 3.3313], 51.36×,
31.98× / 130.3×.

**F01-22. Two comparatives wrong, both flattering.**
`six-term-per-derivation-weights-proof`: "76× improves on … (14.7 % mean)" —
`14.7/0.18406 = ` **79.86×**; and "this **matches** the standalone … fit
(0.13–0.16 % mean)" — 0.184 % is **outside** that range, 15–42 % worse. Also
`α = m_e·8G` hardcoded at 3.74446989 against a recomputed **3.744459660**
(2.73 ppm high). *All 12 error rows and the 0.184 % mean verify exactly* —
but the mean averages in p and n, which are 0.000 **by construction**; over
the 10 genuinely predicted rows it is **0.2209 %**.

### Discipline

**F01-23. §3b propagation violations (2).** `rho-k-h3a-refinement`
(`proposition`, uses `conj:hoefsmit-scattering-pipeline`, no conditional
banner) and `s4-s3-half-symmetric-projection` (`proposition`, uses
`conj:borromean-baryon-mass-formula`, no banner).

**F01-24. Defined-residual laundering — the exact AGENTS.md pattern.**
`rho-k-h3a-refinement`: "the true binding energy lives entirely within
`Δ_λ`" is true **by definition** of `ρ^LO`, and the witness says so outright
— *"exactly by construction (single equation, single unknown)"* — while
recording `balanced_321_heuristic/Delta_lambda = **inf**`
(`χ^{(3,2,1)}(β_D)` vanishes, consistent with (3,2,1) being the bar-odd
self-conjugate block). The `Δ_λ(K)` here is also **K-dependent**, colliding
with the K-independent proved `Δ_λ`.

**F01-25. Sweep damage, measured.**
`six-term-mass-formula-complete-table-data` has **5** occurrences of "the
formal derivation" standing in for script names in a 6-row table — including
the self-evidently broken "the formal derivation, the formal derivation" —
plus a **dead reference** `atomic-tr-m-mpfr-exact representation.witness.json`
(space in the filename; the real files are
`atomic-tr-m-mpfr-50dps[-proton].witness.json`). `…weights-proof` has 3 more,
one leaving "the standalone the *atomic-braid mass formula* … formula's".
Spread: **38 occurrences across 27 files** in mass-theory alone; "the
canonical formalism" appears in **56 files** corpus-wide.

**F01-26. A physics error and a retired target.**
`rho-k-h3a-refinement-interpretation`: "shell structure captured by
liquid-drop formulas" — liquid-drop is precisely what shell structure
*deviates from* (hence Strutinsky corrections). Same block: "Nine evaluation
levels push the mass prediction accuracy to **one part per billion**" — no
citation, no witness, an absolute-mass claim, and a target retired
2026-05-26.

**F01-27. Missing modulus.** `rem-im-q-vs-p-skew`'s Mechanism-2 display
reads `𝔪 = tr_M(ρ(β))` and the next sentence says "The |·| is the modulus".
There are no bars in the display; the block's own `authorNotes` give the
mechanism as `m = |tr_M|`.

**F01-28. An empty math cell.** `six-canonical-knot-operators-table-data`'s
identity row ends `| $$ |`, and the file's `$$` count is **1 (odd)** —
pre-existing, not introduced by the audit.

**F01-29. Refuted by its own table.** `six-term-mass-formula-complete`:
"breaks **cleanly** into six derived terms", "**every** term evaluates
**uniquely**" — against its own rows 2 and 3, marked "PATHOLOGICAL at q₀
archimedean". It is also dimensionally inconsistent (only Term 4 carries
`m_e`). Parallel case: `six-term-per-derivation-weights` claims six terms
while its proof records `T₄ ≡ 0` and `T₆ = 0` for A ≥ 5 — 3 of 6 terms inert
for 8 of the 12 tabulated atoms.

**F01-30. Superseded upstream with no forward pointer.**
`sl2-prolongation-recurrence` calls pinning θ "the last open number",
solvable via `τ = (a₂+a₄)/a₃`; its own downstream consumer
`sl2-period-conserved-quantity` **proves** the true period admits no depth-2
recurrence and that this τ is an `n ≤ 4` germ.

**F01-31. Misc.** `reidemeister-mass-invariance` — absolute `m_p ≈ 938 MeV`
"from Vol(ℬ₃)" (excised, *and* the guardrailed wrong form); R-II marked
"invariant ✓" from "cancel to leading order" though `q − 1/q = 0.2090602988`
is 18.8 % of q; two displays lose the space before `\text{` ("m_bareis
invariant"). `residue-at-root` — a non-sequitur "fulfilling the
three-calibration discipline", and a `ζ_ℓ` vs `ζ_{n_ℓ}` field-vs-ring
inconsistency with its own proof. `skein-mass-from-linking-proof` — contains
no proof, re-displays the lemma, and its only content is duplicated verbatim
in `skein-generation-proof`. `sdp-degeneracy` — "S(2) = {2}" writes the index
where `δ₂` is meant; "prior **canonical** probes" is the
`canonical`←`numerical` substitution. `skein-polynomial-transfer-matrix-proof`
— §7a violation `T² = (q−q⁻¹)T + 1` in the triple-identity table while the
same proof writes it with σ three paragraphs earlier; "All evaluated in
milliseconds" with **no** `computation` field on the `.ts`. Duplicate blocks:
`…weights-table2-data` and `…-table3-data` carry identical data.

### Verified clean — recorded so a later pass does not re-flag

`rivin-concavity-one-tetrahedron` (`Λ′ = −log|2 sin t|`, `Λ″ = −cot t`, and
the at-most-one-negative-cotangent argument all correct);
`sl2-period-conserved-quantity` + proof (`H_{n+1} − H_n = 0` symbolically,
`λ₊ = e^θ`, and the fork correctly scoped to constant-τ `det = 1`);
`shared-denominator-cusp-holonomy` (only "exact initial seed values"
overstates — the recomputed seed distances 0.4004–0.9148 match the block's
own "0.4–0.9"); and the `skein-polynomial-transfer-matrix` degree table, all
6 rows, `A²−1` and `C(A,2)` both correct at A = 2, 3, 4, 14, 56, 210.
Checked and found **not** a defect: "north foundry" is established corpus
terminology (`def:q-reeb-flow-on-color-coords`).


## From agent:g00 (nuclear-interactions gq_00) — 2026-08-22

45 blocks, 450 verdicts, 4 inline fixes, 15 trap fails.

### An impossibility, proved from a standard formula

**G00-1. `bring-z5-descent`: the quotient cannot be a genus-2 hyperelliptic
curve.** The block states that `𝓑_Br/⟨τ⟩` is one. Riemann–Hurwitz,
`2g_X − 2 = n(2g_Y − 2) + Σ_P(e_P − 1)` with `g_X = 4`, `n = 5`, and every
ramification index 5 (the order is prime, so a fixed point is totally
ramified):

| `g_Y` | required `Σ(e−1)` | fixed points | |
|---|---|---|---|
| **0** | 16 | **4** | the unique solution |
| 1 | 6 | 3/2 | impossible |
| 2 | −4 | −1 | impossible |
| 3 | −14 | −7/2 | impossible |

**The quotient is `ℙ¹` with four branch points.** Recomputed independently
in the coordinating session. The block's other two claims — six Sylow
5-subgroups, and `y² = x⁵ − 1` having genus 2 with a `ℤ₅` automorphism —
are both **correct**; only the descent between them is impossible.

### A non-degeneracy claim its own sibling refutes

**G00-2. `confinement-frobenius-reciprocity`** asserts "the Markov trace
`tr_M` is a non-degenerate Frobenius form on `H_n(q)`". Its own
interpretation sibling and `MarkovGramDegenerate.lean` say `det G = 0`
exactly under the canonical convention D. Route: solving the three Markov
conditions for `H₃` at `z_D = q³/(q²+1)` gives `y_(1³) = 0` **identically**,
so the `(1³)` block *is* the radical. Consistency check: `6 − 1 = 5 =
Catalan(3) = dim TL₃`, which is exactly the expected quotient
`H_n/rad ≅ TL_n`.

### Withdrawn numbers still in circulation

**G00-3.** Three blocks carry figures formally withdrawn on 2026-08-09 as
convention-C artifacts at a superseded pin. `b3-local-minimum` keeps
"a negative eigenvalue ≈ −0.956", which `toffoli-lp-stability-proof`
withdraws **by value**. `confinement-operator-selection.witness.json` is
`z = 0.4993203340335982` (convention C) at `q0 = 1.1099785955541805` (old
muon) with `gram_det = −0.1892052530713217` — the determinant
`confinement-nucleon-unit` withdraws by value on both counts. Two tables and
an interpretation block's normal forms are all generated from it.

**G00-4. A block that contradicts itself within one page.**
`confinement-lp`'s Caveat says "the Gram matrix acquires a negative
eigenvalue"; its Quadratic-extension section, updated 2026-08-09, withdraws
that indefinite reading and states the form is **positive semidefinite,
signature (5,0,1)**. The 2026-08-09 pass fixed one section and left the
other. The (5,0,1) signature was confirmed independently.

### Witnesses that pass while missing

**G00-5. `borromean-axial-coupling.witness.json` reports `allPassed: true`
while missing by 21.6 %.** Its `g_A` assertion computes **1.0** against an
expected **1.2754** (PDG 2024) — admitted by `tolerance: 0.5`. It is also
`q0Anchor: "muon"`, undisclosed in the prose. Its LP-dual field set is
complete and correct (gap 1.4e−15).

**G00-6. A number sourced to a witness that does not contain it.**
`beta-decay-energy-scale` says "From the witness: `Δ(net) = −0.188291`". The
string occurs nowhere in `computations/`, and neither cited witness carries
it. It exists only in this block.

**G00-7. A table column with no source.** `confinement-operator-selection`
Table 1's `tr_M` column has no corresponding witness field — the witness
carries `crossing_energy`, `n_demand`, `demand_magnitude` and no Markov
trace — and the column does not scale from `crossing_energy`. **Table 2
breaks its rank-2/3 tie on that unsourced column.** Table 2's `.ts` also
carries no `computation` field.

**G00-8. A witness that under-covers a 3-clause proposition.**
`bar-involution-invariance` is `status: "verified"` against
`brundan-kleshchev-audit.witness.json`, which is `allPassed: true` but whose
assertions cover **clause (1) only**, plus generic Burnside/centre/JM
checks. Nothing tests clause (2) or (3).

**G00-9. A solver claimed but deprecated.** `confinement-misdp`: "We solve
this MISDP via continuous SDP relaxation combined with branch-and-cut." The
only such code is under `computations/_deprecated/`, and the block has no
`computation` field.

### Mathematics

**G00-10. The SEMF factor 4, dropped in two displays whose conclusion is
right.** `beta-stability-interpretation`'s final formula
`p = A/(2 + a_C A^{2/3}/(2a_A))` is the standard, correct
valley-of-stability result. But `∂/∂Z` of `−a_A(A−2Z)²/A` is
`4a_A(A−2Z)/A`, and as printed the stationarity condition and the "Solving
for p" line carry `a_A` — yielding four times the wrong correction. Restore
the 4 in both intermediate displays; the conclusion needs no change.

**G00-11. An LP/SDP bound stated backwards, twice.**
`confinement-sdp-vs-lp`: "the LP provides a lower bound on the SDP". The SDP
is `min_{Φ⪰0}⟨T,Φ⟩`, and restricting Φ to diagonal *shrinks* the feasible
set, so LP ≥ SDP — an **upper** bound. The `.ts` tag `lp-relaxation` inverts
it the same way: diagonal restriction is a restriction, not a relaxation.
Same block: "the rank-1 restriction `Φ = diag(x)`" — `diag(x)` has rank equal
to its nonzero count; and "for most baryonic configurations the Wedderburn
decomposition has 1-dimensional blocks" is false for the baryon case itself,
where `H₃` has dims 1, **2**, 1 and the 2-dimensional `(2,1)` block carries
the isospin singlet's entire weight.

**G00-12. The wrong Borromean word.** `atomic-lp-stability-dressing` writes
"the Borromean braid `(σ₁σ₂)³`". That is the **full twist**, which is the
identity in the 2-dimensional irrep and closes to the (3,3)-torus link. The
corpus-canonical word — used by four blocks in this same batch — is
`(σ₁σ₂⁻¹)³`, which is **not** scalar in that representation. So the
algebraic fact holds only of the wrong word, and the dressed ratio's stated
mechanism rests on the mis-identification.

**G00-13. An underived literal, with an arithmetic theorem on top of it.**
`bareAnnihilationRatio := 0.537` appears in two blocks and
`atomic_lp_stability.lean`, and **nowhere else in the corpus**. Nearest
closed form is `q⁻⁶ = 0.53470` (−0.43 %); `q^{−x} = 0.537` needs
`x = 5.959`. Under the Lean's own stated `(q,−q⁻¹)` vs `(q⁵,−q⁻⁵)` channels
the bare ratio should be `q⁻² = 0.81165` — and the *dressed* `q⁻¹⁰ =
0.352252` **does** follow that rule and matches to 3 dp (and discriminates
the pins: 1.1097 would give 0.3531). The sorry-free
`annihilation_ratios_distinct` proves `0.537 ≠ q₀⁻¹⁰`: arithmetic on a
literal with no derivation. Same file carries the **old muon pin**
`(1.109978595554181 : ℝ)`.

**G00-14. A minimality claim with an unstated restriction.**
`box-braid-irreducibility-proof` §(iii): "no alternative mediator with fewer
crossings exists on the Bring's surface", while placing `T_{3,4}` on that
same surface — and `c(T_{3,4}) = min(8,9) = 8 < 10`. True only under the
flavour-changing restriction asserted one sentence earlier, which the claim
does not carry.

### Structure and notation

**G00-15.** `atomic-braid-mass-crossing-locality-cpt-intro` roadmaps a
section that moved: 4 of 8 named items are not in §8, three now live in
`mass-theory/`, and "crossing-graded mass expansion" exists nowhere.
`atomic-braid-mass-intro` has the same over-scope. By contrast
`branching-qvalue-intro`'s "§8" citation **checks out** — a §3b insertion
makes the manifest's §7 render eighth.

**G00-16.** `color-pairing-binding` cites "the degree-2 amplification ratio
`A₂/A₃`" while its table names its integrals `I₃, I₂, I₁, I₀`; no `A_k` is
defined. `beta-stability` uses `p` for the proton count, which the notation
register reserves for the brane point (`Z` is the proton count) — and writes
`L = Z𝔭 ⊕ N𝔫` correctly one line earlier. `confinement-frobenius-
reciprocity-interpretation` item 1 ends `))**.**`, a bolded full stop.
`bar-involution-invariance-proof`'s section headed "Worked example: n = 3"
contains no n = 3 data, and part (3) has no closing `□`.

**G00-17. Flagged, not asserted.** `anyon-observation-collapse` assigns
*abelian* anyons to generic q and *non-abelian* to `q = e^{2πi/k}`. The
standard reading is the reverse for genericity, while non-abelian anyons
proper do require a root of unity. The agent could not adjudicate from the
block and said so rather than guessing — the right call, recorded as such.

### Verified clean — recomputed, do not re-flag

`archimedean-remainder-exponential-decay`: every numeric reproduces,
including the **exact** identity `Ce^{−cN} = ℏ^{2(N+1)}/(1−ℏ²)` with
`c = −2 ln ℏ_q`. `branching-identity-isospin-weights`: every claim
re-derived from scratch — and its 20-digit `0.24729788674803459841`
back-solves to `q₀ = 1.10997858275138080751`, **the proton pin carried
beyond its own 17-digit float64 literal** (not muon 0.24729788615, not
1.1097's 0.24731078). `box-braid-irreducibility[-proof]`: `c(T_{3,5}) = 10`,
braid index 3, `dim H₃ = 6`, `ℓ(w₀^{S₃}) = 3`, Bring genus 4, Borromean
Brunnian minimality all correct. `confinement-sdp-spectral-gap`:
`q + q⁻¹ = 0 ⟺ q = ±i`, exactly where the eigenvalues `q, −q⁻¹` collide —
the deconfinement claim is right. `wigner-su4-alpha-cluster-probe`:
`4⊗4 = 6⊕10`, `4^{⊗3} = 4⊕20^{⊕3}` (64), p-shell holds exactly 12, and
`8G = 7.32772475341775 = 2V_oct = Vol(𝓑₃)` exactly.
`beta-stability-interpretation`'s accuracy claim is if anything
**pessimistic**: over a 30-nuclide stable sample (C-12 → Bi-209) the formula
gives mean `|Δn| = 0.62`, max 1.92, against a quoted 1.4.

**G00-18. Recorded as a positive.** `colour-tube-floor-overshoots-deuteron`
declares its figures provisional and uncomputed in its own prose and `.ts`,
and grep confirms `2.29580` appears nowhere in `computations/`. The
declaration is accurate. This is the model of the discipline, and is
recorded so it is not mistaken for a missing-witness defect by a later pass.

## A Lean nucleon-mass definition built on convention C, at a fifth q₀

Found in the coordinating session while chasing the skein-convention
question into the Lean tree (`qou-hey2`), and **not** a new open item — the
μ_u/μ_d provenance question is already `qou-37y0`, and
`observations/dressed-quark-numerology-at-q0` names the concern in its own
title. What follows is measurement to attach to those.

[`knots-particles-confinement/knot-particle-generation.lean`](../folio/quantum-observable-universe/knots-particles-confinement/knot-particle-generation.lean)
defines

```lean
noncomputable def q_substrate : ℝ := 1.10997        -- line 34
noncomputable def mu_up   : ℝ := 311.10             -- "from CODATA nucleon masses"
noncomputable def mu_down : ℝ := 312.39             -- "from CODATA nucleon masses"
noncomputable def pairSkeinMass (mu_a mu_b : ℝ) : ℝ :=
  (q_substrate * mu_a + (1 / q_substrate) * mu_b) /
  (Real.sqrt q_substrate + 1 / Real.sqrt q_substrate)
noncomputable def mass_proton_qou  : ℝ := skein_uu + 2 * skein_ud
noncomputable def mass_neutron_qou : ℝ := 2 * skein_ud + skein_dd
```

Four measurements:

1. **`q_substrate = 1.10997` is a fifth q₀ spelling** — a 6-digit truncation,
   distinct from the proton pin, both muon values, and the `1.1097` error.
2. **The denominator is exactly convention C.**
   `1/(√q + 1/√q) = 0.4993203342 = z_C`. The excised Markov convention sits
   inside a nucleon-mass definition in Lean.
3. **Code and docstrings disagree on q.** The docstring values 312.370 /
   312.950 / 313.665 reproduce at the **proton pin** (312.369815 /
   312.950118 / 313.665081); at the file's own `q_substrate = 1.10997` they
   are 312.3637 / 312.9442 / 313.6590.
4. **The two μ values coincide with an exact inversion of CODATA to 5
   significant figures.** Solving `(m_p, m_n)_CODATA → (μ_u, μ_d)` through
   this same formula at the proton pin gives **(311.1012512,
   312.3893261)**, against the file's (311.10, 312.39). Whatever their
   provenance, `mass_proton_qou` cannot be read as a test of anything.

On provenance the corpus is not silent, and the two accounts differ:
`flavor-dressed-mass-from-substrate-split` derives the *difference*
`μ_d − μ_u` from q₀ and `M_N` and says the individual masses "are then
pinned by the baryon-content sum-rule", while this Lean file's docstrings
say both come "from CODATA nucleon masses". Those are compatible only if the
sum-rule's scale is itself CODATA-set. Not adjudicated here; attached to
`qou-37y0`. Note also that these are **absolute nucleon masses in MeV**,
which the 2026-08-11 excision removes as framework predictions regardless of
how the μ are obtained.


## From agent:g01 (nuclear-interactions gq_01) — 2026-08-22

45 blocks, 450 verdicts, 7 fixes, only **8 trap fails** — the prose in this
chapter is clean, and the batch's value is the mathematics under it.

### Two typed-crossing relations, settled by the chapter's own table

**G01-1/2.** `tbl:ground-state-ordering-table1-data` is self-consistent and
gives the crossing operators' spectra. Cayley–Hamilton then forces both
relations, and both are printed wrong. Recomputed independently:

| | trace | det | forced relation | block prints |
|---|---|---|---|---|
| `C_nn` (eigs `{q⁻¹, −q}`) | `−h` | `−1` | **`C_nn² = 1 − h·C_nn`** | `h·C_nn + 1` |
| `C_pn` | `0` | `−(1+h²/4)` | **`C_pn² = (1 + h²/4)·1`** | `h·C_pn + 1 − ¼h²` |

`C_nn` has the sign of the linear term wrong. `C_pn` is wrong twice — there
is **no linear term at all**, and the quadratic enters with a plus — and the
following sentence inherits it. Two sibling blocks (`prop:demand-stability`,
`ex:helium4-derived-nf`) already carry the correct minus form, so the
chapter disagrees with itself.

**G01-3. A proof's table violates the proposition it proves.**
`prop:inductive-gb-reduction` bounds the normal-form count at
`C(A−1, ⌊(A−1)/2⌋)` = 1, 3, 35, 6435 for A = 2, 4, 8, 16. The proof's table
gives 2, 8, 32, 128 = `A²/2`, exceeding the bound at A = 2 (2 > 1) and A = 4
(8 > 3). A *third* rate — "linear growth in the number of nucleons" — is
asserted in `prop:demand-stability`.

### A theorem and its own proof use different functionals

**G01-4. `thm:groebner-shirshov-energy`.** The theorem defines
`E = Σ|c_w|·ℓ(w)`; the proof's Part 3 computes
`|c(q−q⁻¹)| + |c| − |c| = |c||q−q⁻¹|`, dropping `ℓ`. Carrying it,
`ΔE = |c|[(q−q⁻¹)(ℓ−1) − 2]`, which is **negative for every ℓ < 10.5666** at
the proton pin (`q−q⁻¹ = 0.2090602988`) — e.g. `−1.791|c|` at ℓ = 2, the
shortest case. So "every Hecke step increases the total weight" is false
under the theorem's own `E` and true under `Σ|c_w|`. Dropping the `ℓ(w)`
factor makes theorem, proof and monotonicity consistent.

### The Gram cluster — a dead witness, a wrong spectrum, and both conventions

**G01-5.** `prf:confinement-topological` ends "**Witness:**
`confinement-lp.witness.json`", which exists **only** under
`computations/_deprecated/`. Worse, that witness does not reproduce the
block's number: its `gram_eigenvalues` are six distinct nonzero values, while
the block asserts a `{λ₊×3, λ_max, λ₀, λ₋}` structure with `λ₋ ≈ −0.855`.
That value belongs to a **different** witness,
`gram-h3-symbolic-regression`, whose spectrum computes to
`{−0.85506726, 0.10179667, 0.85506726×3, 3.4769498}` — and which carries
`q0 = 1.1099785955541805` (**old muon**) and `z = 0.4993203340335982`
(**convention C**). Under canonical D the same spectrum is
`{4.2303392, 0.7527021×3, 3.07e−17, −0.7527021}`: `λ₋` should read
**−0.7527**, and **only under D is the block's own name "λ₀" literally
correct** (it is 0.1018 under C).

**G01-6.** The two witnesses a sibling block claims to have cross-verified
"to 1e−16" are **different matrices** — `G[0][1]` is 0.4993 (C) against
0.6127 (D), an entrywise gap of 0.113. Under D the recorded
`gram_determinant` is 3.998e−17, i.e. numerically **zero**, which would
refute that block's clause 3 (`det ≠ 0`) — the known D-singularity, bean
`qou-cds2`. Also: `gram-matrix-h3-symbolic.ts`'s authorNote says "the main
theorem is positive-definiteness for u > 1", while the Lean says
`det(G(u)) = −(strictly positive) ≠ 0` and the theorem proved is `det ≠ 0`;
a PD 6×6 has positive determinant, and two sibling blocks correctly state G
is *not* positive definite. And the `.ts` `computation.script` names
`gram_matrix_dual.py` where the file is `gram-matrix-dual.py`.

**G01-7. Right value, wrong name, again.** `gram-matrix-dual.py:45` *prints*
`z = 1/(q^½+q^{−½})` — the convention-C spelling — while *storing*
`z_D = 0.6126880371464652`. Same shape as the `Vol(4₁)` class: the
arithmetic is canonical, the label is not.

**G01-8. RETRACTED by the agent, and the retraction is the finding.** It
first reported a (3,4) transposition bug in both witnesses: Cauchy–Schwarz
is violated there (`|G₃₄| = 1.2197 > √(G₃₃G₄₄) = 0.3646`) and swapping
restores an all-positive spectrum with `det = +0.18920521914`. That reading
is **wrong**. `gram-matrix-dual.py:151–154` builds `G[i,j] = tr_M(b_i·b_j)`
with **no anti-involution** — the indefinite Frobenius *trace form*, not an
inner-product Gram matrix — so a negative eigenvalue and a CS failure are
*expected*, not defects. The corrected entry supersedes the original on all
ten criteria. Worth keeping as a general caution: "Gram matrix" in this
corpus does not imply an inner product.

### The interface band — wrong reduction, better verdict

**G01-9. `prop:interface-band-between-isospin-weights`.** The upper
separation is stated as "equivalent to `q⁵ < q²+1` … holds for
`q < 1.193859`". Under D, `z(q+q⁻¹) = q²` identically, so `z < μ₊` reduces
to **`q⁵ − q⁴ + q³ − q² − 1 < 0`**, threshold **1.249851589** (both roots
recomputed). Direct evaluation confirms the gap: at q = 1.21 and q = 1.24,
`z < μ₊` is TRUE while `q⁵ < q²+1` is FALSE.

**The conclusion is unaffected and strengthened.** Both separations still
hold at q₀, the upper is still the tighter, and the margin is **12.601 %**
rather than 7.56 %. What must change is the sentence claiming that "moving q
upward past 1.193859 closes the upper separation" — it names a q at which it
still holds.

**G01-10. Everything else in that block checks exactly**, and two structural
facts fall out that the block does not state: **`μ₋ + μ₊ = 1` exactly**
(verified to 20 digits — it makes both separations one statement), and
`μ₊ = 0.75270211325196540159` *is* the D-convention Gram eigenvalue
`0.7527021132519656`.

### A genus set, refuted by its own sibling

**G01-11. `rem:hyperelliptic-z5-classification-interpretation` item 2** gives
"genera `g ∈ {4,5,6,…}`". An order-5 automorphism of `ℙ¹` has exactly two
fixed points, so `|Branch| = 5a + ε` with `ε ≤ 2`, and `|Branch| = 2g+2` is
even. `g = 6` needs `|Branch| = 14`; none of 14, 13, 12 is divisible by 5.
Attainable: **{2, 4, 5, 7, 9, 10, 12, …}**, so the text should read
{4, 5, 7, …}. Derived independently, then confirmed against the chapter's
own `prf:hyperelliptic-z5-classification`, which states
`|Branch| ∈ {0,1,2,5,6,7,10,11,12,…}`. The remark's own g = 4 example is
correct.

### A mechanism stated backwards, and a norm that is not one

**G01-12. `prop:gram-weighted-qvalue`.** With `‖δ‖_F = √|Σ λ_α c_α²|`,
domination by the **negative** eigenspace makes the magnitude **large**, and
*balanced* projections **cancel** to a small one. The block asserts the
reverse in both directions, and `rem:gram-weight-eigenstructure` repeats the
inversion. The empirical ordering may well hold; the stated explanation does
not. Both blocks also call `‖·‖_F` "the Frobenius norm induced by the Gram
matrix" while stating that G is indefinite — so `‖δ‖_F²` differs from the
displayed `δ·G·δ` exactly when that is negative.

### Calibration-doctrine violations

**G01-13.** `energy-scale-planck`'s calibration table assigns **H⁰/H¹/H²
degrees** to m_e, m_μ/m_e, Q_β. AGENTS.md is explicit and STRICT: the three
calibrations are the three real DOF of the **single** `H¹(Bring) = 2W`,
"not three distinct degrees". Same block: **Q_β is labelled CAL-3**, where
the 2026-06-26 ruling makes CAL-3 = `𝔇_π` (proxy m_π) and Q_β the **CAL-2**
proxy; and "CAL-2 (q₀)" is loose, since CAL-2 is `𝔇_β`, which *fixes* q₀.

**G01-14. The same formula, two values, neither matching the printed
inputs.** `Q_β/|Δnet|` is given as ≈4.155 MeV in one section and ≈4.179 in
another; the block's own `0.782/0.188 = 4.1596`. Back-solving, 4.155 needs
0.188207 and 4.179 needs 0.187126. The choice is **load-bearing**: the 0.74 %
gap the block computes uses 4.155; with 4.179 it would be 0.17 %. The same
block also reports "the 1 % residual between `E₀` and `m_e c_q² ℏ_q`" — a
residual between a quantity and its own boxed definition.

**G01-15.** `tbl:hydrogen-derived-nf-table2-data` presents an **absolute
mass** total ≈938.8 MeV built from a Borromean-volume term — forbidden as a
framework prediction by the 2026-08-11 excision. Its arithmetic is fine
(`938 + 0 + 0.511 + 0.3 − 1.36e−5 = 938.811`; `Vol(𝓑₃) = 7.328` ✓;
`Vol(T_{2,3}) = 0` ✓).

**G01-16. §7a violation with an entrenched counter-convention.**
`conj:hecke-anyonic-substrate` writes the generator `T_{s_i}` and the
relation `(T−q)(T+1) = 0`; §7a is STRICT on `σ_i` and
`(σ_i−q)(σ_i+q⁻¹) = 0`. Its sibling `thm:groebner-shirshov-energy` uses the
§7a form, so the two disagree. Flagged for an owner/ontologist call rather
than fixed: the Lean ref `QOU.IwahoriHecke.Tw.*` suggests `T_w` is
entrenched on that side.

### Self-contradiction, structure, and unresolved

**G01-17.** `prop:delta-pre-archimedean` — "the choice of which order to use
is an **expository convention**" against its own final section,
"**Necessity** of the ordering for binding".
`rem:confinement-topological-interpretation` — opener "Confinement is
topological, **not** energetic" against its own closer "Confinement is
topology **plus** action minimization", and the `.ts` title agrees with the
closer.

**G01-18.** `conj:geom-universality`'s bold lead declares it "conditional on
hyperbolic volume transcendence" — which appears nowhere in the properties,
the three steps, or `uses[]`. `ex:hydrogen-derived-nf` has a render defect:
two `\xrightarrow` arrows back to back with no node between them.
`ex:helium4-derived-nf`'s atom coefficients sum to **1.888** against a
printed net of 1.889 (its hydrogen sibling sums exactly, so the difference is
worth confirming), and its Markov traces "1.037 versus 1.230" appear nowhere
else and cite no witness. `rem:e-minus-one`'s `.ts` title says `E_{−1}` while
the `.md` writes `𝒮_{−1}` throughout, and bare `E` is deprecated (§7aa).
`descent-mirror-intro.md` is **empty (1 byte)**.
`intro-pair-production-anyon.ts` is a bare `export default prose();` with
**no label**, unlike its sibling section intros.
`conj:cpt-orbit-closure-density`'s "correctness of the fold involution" is
four unconnected assertions followed by "Thus", and its `ρ_F`, called a
packing *density*, takes values in mass units.

**G01-19. Reported as unresolved, not as an error.**
`prop:generator-volume-decomposition` has `V̂_i = z·a_i + b_i`, linear in the
convention-dependent `z`, and names neither C nor D — 23 % apart at q₀. The
agent could not determine which applies from the block and said so.

**G01-20. "|Δnet| = 0.004, an order of magnitude worse"** — the comparison
target is 0.000, so no ratio is defined, and the block's own next bullet puts
every other word above 0.01, making 0.004 **2.5× better** than that floor.

### Checked and clean — named so a later pass does not re-flag

`rem:groebner-reduction-methods`'s reproducibility claim **stands**: bean
`qou-f9th` ("certificate corpus is not reproducible") was **retracted**
2026-08-15 — the 2-adic denominators are exactly `2^pn_count` and the
apparent failure was catastrophic cancellation (log₁₀ cond up to 359 for
⁶⁰Co). All four named Rust engines exist. `conj:geom-universality`
**avoids** the §7b recurring failure mode: Bloch–Wigner is scoped to
hyperbolic knots and torus knots handled separately with Vol = 0.
`prop:content-keyed-interface-refuted` and the two interface blocks are
**model (b)-scope refutations** — invariant named, non-excluded alternatives
named, anti-fit risk on the proposed repair flagged.
`prf:hyperelliptic-z5-classification` re-derived end to end and correct
throughout. `(σ₀σ₁⁻¹)³` confirmed Borromean by closure permutation.
`energy-scale-planck`'s `E₀ = m_e/(q(q−1)) = 4.185981 MeV`, amplification
`−11.09268`, `σ = 13.533 ppb`, `ℏ_q²/(1−ℏ_q²) = 0.9915 %` all verify —
and a **useful pin-negative**: at 4 printed digits `E₀` cannot discriminate
proton from muon (both 4.185981), while the erroneous 1.1097 would give
4.197665, so that value is demonstrably not in use.


## From agent:h00 (mass-endomorphism hq_00) — 2026-08-22

45 blocks, 450 verdicts, 4 fixes. **`trap-superlative` was again the top
failure (9 of 45), and again 7 of the 9 attach to a claim the block's own
witness, sibling, or arithmetic refutes.** Three consecutive batches with
that shape — the axis is functioning as a defect detector, not a style one,
and that is worth knowing when reading its counts elsewhere.

### A block that declares D and prints C, with a decisive independent check

**H00-1. `markov-trace-axiomatic-closed-form`.** Re-derived the closed form
in sympy from the block's own recurrence at the proton pin:

| | tr_M | ρ_p |
|---|---|---|
| convention C | **1.63315337744905357** (printed) | **1124.2973** (printed 1124.3) |
| convention D (canonical) | 1.88431946725497488 | 974.437 |

15.38 % apart. **The denominator settles it without touching the numerics**:
the exact denominators are `q⁸(q+1)` under C and `q⁷(q²+1)²` under D, and the
printed `q¹⁰(q+1)³` carries a `(q+1)` power **D cannot produce**. It matches
neither, so the printed form is not simply a C leak but a third thing.

Its sibling `markov-trace-recursive-reducer` prints **1.884319** — the D
value — for the *same* word `σ₁⁷σ₂⁴` under the *same* declared convention,
and that sibling's `.ts` documents this exact failure mode in its own words:
*"A block citing a witness that disowns itself is how the convention-C values
reached this proposition's table."* The fix was applied to the reducer and
not to this block.

### Verified against a witness that refutes it

**H00-2. `markov-trace-antipode-polynomial-symmetry`** is `status:
"verified"` against `probes/poly-q-proof.witness.json`, which records
`max_relative_diff_across_q = 7.888` and, at q₀,
`tr_M_numeric = 1.6331533774490408` against
`tr_M_pr546_closed_form = 0.43313389325191254` — a factor of ~3.8. The only
field the witness confirms is `anti_self_reciprocal_proved`. The polynomial
identity `q²⁰p(1/q) = −p(q)` **is** correct (re-derived). What the witness
refutes is the *identification* `p(q)/(12q¹⁰) = tr_M(𝓑_p)`. A true lemma
carrying a false attribution — the same shape as the defined-residual rule.

**H00-3.** Same block: "shift(K) … equals 18Z + 21N + 1" gives 19 at (1,0),
but the block's own denominator `12q¹⁰` and its own `deg_q p = 2·shift`
require **shift = 10**. 19 is the *u*-coordinate pole order, from a different
block. It also calls `H_n(q)` a Hopf algebra (it is not; `U_q(sl_n)` is) and
places `𝓑_p` in `B₃` against the cited proposition's `n = 3A + Z = 4`.

### A bolded claim beside the cell that refutes it

**H00-4. `categorical-chain-convergence-mechanisms-table-data`** bolds
"clears 1 ppb" next to its own cell reading **0.0094 ppm = 9.4 ppb**. From
the parent's own bound `|R_N| ≤ ℏ_q^{2(N+1)}/(1−ℏ_q²)` at the proton pin (40
dps): N=3 → **9.38065 ppb**, N=4 → 0.0921 ppb. **Every printed value
reproduces the bound exactly** — only the annotation is wrong, and the same
error is in the parent prose. Useful negative: this table cannot discriminate
the pins (proton and muon both give 9914.52 ppm at N=0).

**H00-5. A table row contradicts the Lean it names.**
`chi-v3-closed-form-proof-table-data` says the polynomial part "vanishes at
q=1"; `chi-v3-closed-form-proof.lean:172–177` computes
`chi_V3_polynomial_part 1 = −1/4` from `−(q⁵+q³−q)/4`. The row is also
internally impossible: the geometric part is 1/4 and the total is stated 0.

**H00-6. A table contradicts its own headline equation.**
`mass-endomorphism-conjecture` asserts `tr_M(Φ^trans) = Vol(K)/ℏ_q² − |tr_M|`.
For the trefoil the block itself states `Vol = 0`, giving **−0.551**; the
table prints **+111.86**, which is `Li₂(q⁻²)/ℏ_q² = 111.8955` — the vacuum
drag. So the *row* is right and the *equation* does not cover it, unremarked.
The 4₁ row is 0.4 % off: `Vol(4₁)/ℏ_q² = 206.7683` (206.5863 after
subtracting `|tr_M|`) against a printed 207.40, which back-solves to
`Vol(4₁) = 2.03787` rather than 2.0298832.

### Mathematics

**H00-7. A failure locus that omits the odd-order roots.**
`hecke-baer-star-generic`'s boxed set `{q : q^{2k} = 1, k ∈ 2..n}` is right;
its "equivalently … primitive 2k-th root … `{ζ₄, ζ₆, …, ζ_{2n}}`" is not.
**Counterexample `q = ζ₃`**: `ζ₃⁶ = 1` puts it in the box at k = 3, and
`[3]_{ζ₃} = 0` directly — but ζ₃ is not a primitive 2k-th root for any k.
Correct enumeration: d even with `4 ≤ d ≤ 2n`, **together with** d odd with
`3 ≤ d ≤ n`.

**H00-8. A regime that excludes nothing.**
`hecke-branching-trace-decomposition-proof`'s "Wenzl positivity regime" is
`q^{1/2} + q^{−1/2} ≥ 2`, which by AM–GM holds for **every** `q > 0`, with
equality only at q = 1. At q₀ it is 2.0027223639. Note the agent's care here:
`1/(q^{1/2}+q^{−1/2}) = z_C` exactly, but it is used as a positivity
inequality and **not** as a Markov parameter, so the block is **not** read as
convention-C-dependent. That distinction is the right one.

**H00-9. A step whose stated reason is checkably wrong.**
`hecke-baer-star-generic-proof` Step 1: under `q ↦ q⁻¹`, `q ↦ q⁻¹` and
`−q⁻¹ ↦ −q`; neither is the other member of `{q, −q⁻¹}`. The map that swaps
them is `q ↦ −q⁻¹` — the *other* involution, and the one that induces
`λ ↦ λ′`. Scope **(a)**: the justification fails; the conclusion may still
hold. The same proof assumes algebraically-closed `R` against a
characteristic-0-field hypothesis, and calls `d_λ` the isotypic dimension
where it is `dim V_λ`.

**H00-10. Another wrong braid word.** `bring-embeddable-knots-table-data`'s
5₂ row gives `σ₁²σ₂⁻¹σ₁σ₂⁻¹`, whose closure has `Δ = −(1−t)³` with
`Δ(1) = 0` and permutation product (13) — a **2-component link**. The correct
word is `σ₁²σ₂²σ₁σ₂⁻¹`, `Δ = 2 − 3t + 2t²`. Verified with
`braid-alexander.ts`. That is the third wrong braid word this campaign, all
found by computing the closure rather than reading the label.

**H00-11. A spectral sequence assembled from mismatched parts.**
`gb-spectral-sequence` asserts `d∘d = 0` for `d = d_H + d_F + d_YB`
(rewriting rules) and cites a classical theorem about the **Hochschild**
differential, introduced two paragraphs later, with nothing connecting them.
Also: "each rule lowers filtration degree" is false for `d_F` and `d_YB`
(both preserve word length); "bounded below" and "exhaustive" are swapped
(the second is separatedness); `tr_M` is typed `→ ℂ` against the proof's own
"values live in R"; and `E_∞^{p,q}` uses `q` as a bidegree.

**H00-12. A circular trace and an unsupported value.** `mass-identity-su2`
defines `tr(φ) = (∫_A ⊗ id)∘Δ∘φ`, then applies `(∫_A ⊗ id)∘Δ` **twice** in
the mass formula. "Integrating this character … yields `𝔪(ϱ) = 1`" is
asserted with no computation, and the naive Haar integral of `χ_{1/2}` is
**0** by orthogonality. It also reuses `\varTheta`, reserved for the QOU
tuple, as the SU(2) rotation angle.

**H00-13. One wrong factor in an otherwise exemplary block.**
`markov-z-reconciliation` says the two parameters "differ by a factor of
`q − 1`"; the actual ratio is `z_J/z_m = (q−1)z_m = 0.0549145`, not
`q − 1 = 0.1099786` — out by `z_m ≈ ½`. The block's own Relation section
gives it correctly.

### Structure

**H00-14.** `homological-shell-condensation` is `.ts` kind **`proposition`**
with tag `open-problem`, `.md` headed "**Proposition (Conjecture — …)**", and
a sibling saying "this remains conjectural" — neither the `conjecture` kind
nor the §3b-cond exception. Everything downstream inherits the provable kind.
Its interpretation sibling also claims magic numbers are "the only nucleon
counts" (sub-magic 6/14/16/32/34 show observed kinks; 126 is neutron-only),
asserts a biconditional on a one-directional argument, and omits n = 28 from
both of its own lists.

**H00-15. The dangling boilerplate banner, now ×3 in one chapter.**
`hecke-algebra-type-scaffold`, `hecke-branching-trace-decomposition` and
`markov-trace-operator-construction` all **end** on "**Archimedean
specialisation.** What follows sits on the archimedean side…" with nothing
following, and the three copies have already drifted in wording.
(`mass-identity` has the good, block-specific version.) This is now the
fourth and fifth instance across the campaign.

**H00-16. Count mismatches (3):** "**two** partial mitigations" followed by
three items; "**three** stages" followed by four; "M1–M4" against a sibling
proposition's three axioms. **Sweep damage:** `mass-identity-C-proof` carries
`\[yekutieli2015]` twice, where its sibling shows the correct `\cite{}` form.
**A chapter-wide `is → forms/provides/constructs` substitution**: ~8 sites in
`gb-spectral-sequence` alone plus singles across seven other blocks; three
unambiguous ones fixed, the rest flagged as a single pass so a partial fix
does not leave the register inconsistent.

**H00-17. Retraction.** The agent first read the 4₁ transient row (207.40) as
a plain arithmetic error; on recheck it is 0.4 % off, not grossly wrong, and
the substantive defect in that table is the **trefoil** row (H00-6) where the
equation genuinely does not apply. Reported that way.

### Verified clean — do not re-flag

`markov-trace-recursive-reducer` (both table entries re-derived exactly under
D: proton 1.88431946725, neutron 1.46403413634; its witness carries 9 real
all-passing assertions with `closed_form::σ_1 = z_D` exactly);
`markov-z-reconciliation`'s `z_m`/`z_J`/`z_−` and its Ocneanu weight formula,
which reproduces the D weights `[4]_q/[2]_q³`, `1/[2]_q²`, `0`
**symbolically**, with `Σ dim·w = 1` under both conventions;
`markov-trace-axiomatic-closed-form-table1-data` (all 8 recurrence rows);
`chi-per-irrep-cyclotomic-closed-forms-table{1,2}-data`;
`markov-trace-antipode-polynomial-symmetry-proof`; `mass-geometric-drag`;
`mass-identity-exists{,-proof}`; and the tower/Φ_q numerics of
`mass-endomorphism-conjecture` (73.8875 / 94.2887 / 99.7474 / 99.9898 %;
`Φ_q(0.989) = 671094`, `Φ_q(1) = 901389`).


## From agent:i00 (predicted-spectra iq_00) — 2026-08-22

45 blocks, 450 verdicts. Trap density is genuinely low — 22 of the 45 are
extracted data tables with no prose — and the read paid off in the numerics.

### Three build-fatal render defects — FIXED, and the obvious detector is wrong

**I00-1.** Two ` ```tex ` fences opened and never closed
(`helium-hopf-diagram` twice, `hydrogen-orbitals` once). Under CommonMark a
**closing** fence carries no info string, so the second ` ```tex ` does not
close the first: the block stays open and the rest of the file is raw
passthrough, which aborts pdflatex.

**Counting fences for parity does not catch this, and I wrote the parity
check first.** It reported **zero problems corpus-wide** while both files
were unbuildable, because `helium-hopf-diagram` had an *even* count (2
openers, 0 closers). The correct check walks fences in order and flags an
info-string fence seen while a block is open —
[`content/pipeline/fence-close-check.ts`](../content/pipeline/fence-close-check.ts),
now in the render battery. Corpus is clean under it: 3628 files, zero.

**I00-2.** `integer-stability` carried `\mathrm*{argmin}`. `\mathrm` has no
starred form; LaTeX errors and KaTeX rejects it. Fixed to `\mathrm{argmin}`
(not `\operatorname*`, which the corpus bans).

### The Λ-vs-Cl₂ swap, caught against its own Lean

**I00-3. `clausen-function-mathlib-filler-table1-data` row 5** gives
`Vol_Borromean = 8·Cl₂(π/4)`. Recomputed at 30 dps:
`Cl₂(π/4) = 0.9818721511`, so `8·Cl₂(π/4) = 7.8549772084` — **7.20 % above**
`Vol(Borromean) = 7.3277247534`. The correct identity is
`8·Cl₂(π/2) = 8G = 16·Λ(π/4)`, which is **exactly what the Lean carrier
says and proves**: `ClausenFunctionMathlibFiller.lean:139` defines
`Vol_Borromean := 8 * Cl_2 (π/2)` and `CatalanValueBounds` proves it against
7.3277247534. Row 3 of the *same table* gives `Catalan_constant = Cl₂(π/2)`
correctly, so the table also contradicts itself. This is the AGENTS.md
argument-swap class, and `qou-zdz5` tracks the corpus-wide drain.

The agent's **self-retraction here is the instructive part**: its first
recorded note asserted `8·Cl₂(π/4) = 7.3277` *without computing it* —
i.e. it reproduced the very error it was auditing — and superseded that
entry on all ten criteria after evaluating the Clausen function.

### Three tables stale against a witness that now fails

**I00-4.** `e-hartree-…-table2/3/11-data`.
`computations/h2-molecular-binding.witness.json` currently records
**`allPassed: false`**, `binding_Phi_diff = 0.12847273`,
`E_bind_eV_predicted = 0.86453646`, and a failing assertion "H2 binding
energy within 5 % of observed" (computed 0.8645 against expected 4.478 eV).
`git show` dates the move to `4326460a4`, *"migration: batch to 116/254 at
the proton pin"*; at `230cdd113` it read 0.687012518563036 / 4.623139099612237
/ `allPassed: true`.

The tables still carry the **pre-migration** numbers — table 3's column is
explicitly labelled "Witness (numerical)" — and table 11's unlabelled "ratio
to target" back-solves to a single consistent 0.1699 where the current
witness gives 0.03177. **Everything is off by the same 5.35×**, which is what
makes it staleness rather than arithmetic. Also: that assertion's *name* says
5 % while its `tolerance` field is 0.25.

**I00-5. A framework Hartree presented as the physical one.**
`e-hartree-…-table2-data` prints `E_HARTREE 27.30 eV`. The table is
internally consistent — `α_EM²/h⁴ = 0.0279636710` at the proton pin ✓,
implying `1/α = 136.8232` and `m_e c²α² = 27.2961` ✓ — but 27.30 eV is
**0.33 % above** the physical 27.2114 eV, unqualified, and the cited witness
itself records `E_hartree_eV = 27.211467573` with CODATA `α_EM`.

### Claims that do not follow

**I00-6. A β-stability threshold formula that its parent's own model
refutes.** `integer-stability-consequences` states
`A_k = (a_C(2k+1)/(2a_A))^{3/2}`. Solving `p*(A) = k + ½` numerically with
the normalisation the parent's `E(p,A)` implies gives
**A₂₀ = 44.97, A₅₀ = 119.78, A₉₁ = 236.55** — the last correctly landing on
uranium — against the stated **0.062, 0.240, 0.586**. The model itself is
sound (`p*(238) = 91.98` vs Z = 92; `p*(208) = 81.98` vs Z = 82).

Coefficient-free argument that the *shape* is wrong: `a_C > 0` forces
`p* < A/2`, so `A_k > 2k+1` always, while the stated form falls **below**
`2k+1` for any realistic `a_C/a_A`. **Second self-retraction:** the agent
first proposed exponent 3 (the large-A limit); that fails too (0.031, 0.46,
2.74), because `a_A` and `a_C·A^{2/3}` are comparable across the whole
physical range (93 vs 27 at A = 238) — **neither** asymptotic limit is
available, so no closed form of this shape is correct.

**I00-7. A valley table disagreeing with its own columns in 4 of 7 rows.**
`diophantine-valley-table-data`, n/p recomputed from its own p and n:
Br **1.2571** (stated 1.10), Zr **1.2500** (1.20), Sn **1.4000** (1.30),
W **1.4865** (1.40); Ca, Pb, U check. The recomputed sequence is also
**non-monotonic** (Br 1.2571 > Zr 1.2500) although the table is ordered as a
monotone crossing ladder, and the parent's model reproduces neither column.

**I00-8. 4₁ called the Higgs boson**, in two blocks. The corpus says
*field*: a sibling in this same chapter states "the Higgs **field** … is the
figure-eight knot 4₁ … the Higgs **boson** excitation (≈125 GeV) is the
torus link T(2,8)". Numerically decisive: `Vol(4₁)/ℏ_q² = 206.77 = m_μ/m_e`,
not 125 GeV.

**I00-9. An invalid link in an implication chain.**
`hyperbolic-volume-transcendence` writes
`irrationality ⟸ ℚ-linear independence ⟸ algebraic independence`. The right
arrow is valid; the left is not as stated — ℚ-linear independence of a *set*
does not make its members irrational unless 1 is adjoined (`{1/2, π, e}` is
ℚ-linearly independent with a rational member). The sibling
`implications-algebraic-independence` derives irrationality from *algebraic*
independence, which **is** valid. Only the middle link needs "1 adjoined".

**I00-10.** `helium-hopf-diagram` says the linking matrix `[[0,1],[1,0]]`
"has rank 1"; `det = −1`, so rank **2**. The downstream arithmetic is
independently correct. Not fixed — the intended claim may be about the
linking *number*, which is 1.

**I00-11. A block contradicting itself within a page.**
`hydrogen-orbitals`: "photon absorption executes **a** Reidemeister I move …
and increases the writhe by +2", against its own display three lines later,
"`w → w+2` ⟺ **two** R-I moves", and against its sibling table. A single R-I
move changes writhe by ±1, so the singular clause is the defect.

### Notation and structure

**I00-12.** `integer-stability` binds `A` to the algebra object in
"(**C**, A, τ) be the Descartes universe" and then to the mass number in the
next sentence, with every display using the second. Two blocks declare
`(Z, N)` and then use `(p, n)` for the same quantities, where the register
reserves `p` for a brane point — their own intro block does it correctly.
`intro-stable-nucleus-torus-knots` writes `T(p, q)` in a sentence that also
invokes "the substrate-parameter flow"; the sibling legend writes `T_{m,n}`
for exactly this reason. `hyperbolic-volumes-prose` states the mass ansatz as
`m(K) = Vol(K)/ℏ_q²`, dropping both the `m_e` scale and the per-block `ρ(K)`,
with no note that absolute mass is excised, and names the mass functional
`𝓜` and `𝔪(K)` two sentences apart with `𝓜` never introduced.

**I00-13.** `hydrogen-shell-writhe`: `.ts` kind `conjecture` against a `.md`
opening "**Proposition (conditional on `conj:borromean-quark`)**", with
§3b-cond rule 4 unmet (`uses[]` holds only `def:electron-knot`), and a
closing paragraph opening "What follows evaluates…" when nothing follows.
The same conjecture is attributed to Milnor in one block and Borel–Zagier in
another.

**I00-14. Unadjudicated, stated rather than guessed.**
`categorical-proton-table1/3-data` carry four-decimal coefficients with no
producer found in any witness, and `−0.0095` appears as table 1's `σ₀`
coefficient *and* table 3's identity coefficient — consistent with a one-row
shift, but with no producer the agent declined to adjudicate.
`intro-jwst-aeon-initiations` names "GLIMPSE-17775" with no `cites[]` at all,
unverifiable offline. And "of the 254 stable nuclides, 166 have even p and
even n" matches no published tally (the standard figure is ~148–150 of
251–254, ≈59 % against the stated 65.4 %) — flagged as needing a source
rather than asserted wrong.

### Verified clean — recomputed, do not re-flag

`hadron-q-self-correction-table-data` (every cell: all six
`ℓ_net = C(p,2) − C(n,2)`, all six `δq = ℓ_net·A⁻²·ℏ_q²`, all six
percentages, `A = p+n` in every row); `hydrogen-orbital-tables` (`w = 2n+1`,
`n²`, `2n²`, the `2Σ(2ℓ+1)` identity, and all four spectral rows —
Lyman-α 10.20 eV/121.6 nm, Balmer-α 1.889/656.3, Paschen-α 0.6611/1875.4);
`knot-formula-table-table2-data` (all eight genus/crossing pairs from
`g = (p−1)(q−1)/2`, `c = min(p(q−1), q(p−1))`, and the photon row's
identity-braid closure to a 4-component unlink);
`e-hartree-…-table12-data` (the Coxeter character table, hooks only,
`(−1)^r q^{n−1−2r}`, reproducing table 7's χ column at q₀);
`e-hartree-…-table7-data` (back-solved weights respect conjugation symmetry,
an independent check the rows are not transcribed noise);
`hyperbolic-volumes-prose` states the Λ/Cl₂ relation **correctly** to all 15
printed digits and is *not* an instance of I00-3; and
`hyperbolic-volume-transcendence`'s volumes, Reid 1991, and pairwise
non-commensurability all check.


## From agent:j00 (quantum-observable-universes jq_00) — 2026-08-22

45 blocks, 450 verdicts, 1 fix. Prose clean again — **4 trap fails in 450**.

### An intensity formula that cannot produce interference

**J00-1. `photon-wavefront-example`.** The propagation phase is written
`e^{ik(r₁+r₂)}`, which does **not depend on the summation index `s`**. So
the sum over slits factors it out entirely and the path-**difference** phase
`k(r₁ − r₂)` — the entire source of double-slit fringes — never appears in
the expression. It should be `e^{ik r_s(x,y)}` *inside* the sum. `y_s` is
also undefined relative to the integration variable `y`.

*Verified correct in the same block*, and worth keeping: the colour
coefficient `(φ₀q − φ₁q⁻¹)` is exactly `φ₀·q + φ₁·(−q⁻¹)`, the two §7a Hecke
eigenvalues.

### A diagram that is zero in every case it illustrates

**J00-2. `pawlowski-leitner-basis`** draws a single composite
`𝟏 → Λ²V_{1/2} ↪ V_{1/2}^{⊗n} → V_j`. By Schur, `Hom(𝟏, V_j) = 0` unless
`j = 0`, so the composite vanishes for every `j ≠ 0` — i.e. for every case
the diagram is meant to depict. It cannot show a basis element of
`Hom(V_j, V^{⊗n})` except trivially.

**J00-3. `pawlowski-leitner-inner-product` indexes a basis that has one
element.** It writes `{T_λ}` with `⟨T_λ, T_μ⟩ = δ_{λμ}‖T_λ‖²`, but
`λ₁ + λ₂ = n` and `λ₁ − λ₂ = 2j` determine `λ` **uniquely** — the basis is
indexed by *tableaux of that one shape*, as the proposition it `uses` says.
The Lean sibling indexes correctly by `Fin num_basis`. Its tikzcd also types
`φ†∘ψ` as landing in `A` where it is an endomorphism of `V_j`.

### A coefficient undefined exactly where the claim is made

**J00-4. `q-dilog-habiro-ring`.** With the corpus's balanced
`[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`, the coefficient `1/(n[n]_q)` is **undefined
whenever `q^{2n} = 1`** — so the coefficients are not in `ℤ[q]^` without
inverting the brackets, and "evaluates the series at any root of unity"
fails at precisely those roots. **The corpus already records this** in its
own words: `appendix-surreals/q-bsd-classical-limit` — "At `𝔾_m` torsion
points `q = ζ_n`, the denominator `[n]_{ζ_n}² = 0`".

### Function algebra, determinant, and radius

**J00-5.** `projective-line-su2` calls `ℂ[z]` the function algebra of `ℙ¹`.
`ℙ¹` is complete, so `𝒪(ℙ¹) = ℂ`; `ℂ[z]` is the affine chart's ring. This is
load-bearing: `def:projective-line-object` uses the function algebra to
*realise* the object as `A^{coT}`. The **Lean sibling states the wrong
version more strongly** — "The coordinate ring `𝒪(ℙ¹) = ℂ[z]`". That same
Lean file carries two self-assuming projections
(`su2_projective_euler_char … := rfl` reading back a field the definition
sets, with `euler_eq` carried as structure data), so every field of
`SU2ProjectiveLineData` is pinned by an accompanying `_eq` axiom — a
container of assumed constants, against Strict Lean Discipline §5.

**J00-6.** `lichnerowicz-wkb-corollary`'s determinant chain is off by a
factor 2 **under its own parent's reading**. The parent gives
`Δ^q_∇ = 𝔇_∇²` on one space with no chiral splitting, so
`−½log det Δ^q = −log|det 𝔇|`, not `−½log det 𝔇`; equating them forces
`det 𝔇 = 1`. The chain *is* consistent if the three determinants live on
different spaces (chiral half vs full) — which "the Pfaffian structure on
chiral spinors" gestures at — but the block never says so and the parent
supplies no splitting.

**J00-7.** `q-dilog-three-contexts` gives the p-adic radius as
`v_p(x) > 1/(p−1)`, which is the convergence radius of **exp**; a
log/dilog-type series `Σ xⁿ/(n[n]_q)` needs only `v_p(x) > 0`. Borrowed from
the wrong series. Relatedly `q-dilog-heat-partition`: summing logarithmic
branches over a spectrum gives a log-**determinant**, not a **di**logarithm —
the `1/n` (or a further integration) is missing from the sentence.

**J00-8.** `q-dilogarithm-pentagon-associator` writes "the *compact*
dilogarithm `Φ_q/Li₂^q`", slashing together the two objects the cheat
sheet's Faddeev-vs-Rogers context-sorting exists to separate — and
`mass-endomorphism-tower` records that the corpus *replaced* `Φ_q`: "the
Faddeev `Φ_q` form was empirically incompatible with isospin symmetry at
q₀".

### Two `definition` blocks whose Lean does not exist

**J00-9. RETRACTED 2026-08-22 — both refs resolve.** The agent reported
that `maximal-torus` and `maximal-torus-su2` name Lean declarations that
exist nowhere, having searched `lean/QOU/` and found all 310 `Torus` hits to
be torus *knots*. That search missed resolution candidate **(1)**, the
content-block sibling, which AGENTS.md §0a checks **first**. Both siblings
exist and carry the declarations:

- `quantum-observable-universes/maximal-torus.lean:35` — `structure MaximalTorus`
- `quantum-observable-universes/maximal-torus-su2.lean:108` — `def su2MaximalTorus`

I repeated the finding in a commit message before checking it, so the
correction is recorded here rather than left implicit.

**What the check did find**, run corpus-wide afterwards: of **1,271** blocks
carrying a `lean.ref`, **10** resolve to nothing under all three candidates
(sibling, `<lakeRoot>/<Decl/Path>.lean`, declaration-name grep) — 0.8 %.
That count is a **lower bound**: candidate 3 accepts a matching leaf name in
any namespace, so a ref pointing at the wrong namespace still resolves. The
ten:

```
qou:QOU.Archimedean.WeierstrassProjection.weierstrassProjection
qou:QOU.BraidKnot.CanonicalMarkovWeightsH3.explicitInstance
qou:QOU.LiftingDescent.QOUInstance.qouMotivicGaloisChar
qou:QOU.BraidKnot.CyclotomicCl3OrbitSum.orbit_sum_general
qou:QOU.BraidKnot.CyclotomicDepth3DimensionSynthesis.dimension_synthesis_upper_bound
qou:QOU.BraidKnot.CyclotomicDimensionSynthesisAllDepths.dimension_synthesis_all_depths
qou:QOU.BraidKnot.CyclotomicTrilogImaginary.closed_form_holds
qou:QOU.BraidKnot.GBResidueSpectralSum.spectral_decomposition
qou:QOU.QBeta.IsSigmaUnitary.sq_eq_one_of_bar_even
qou:QOU.Archimedean.TypeBFoldedCrystalCombinatorics.content_sum_plus_transpose_content_sum_eq_zero
```

**A separate observation from the same scan**: `structure MaximalTorus` is
declared in **three** content-block siblings —
`maximal-torus.lean`, `weight-decomposition-exists.lean` and
`categorical-reeb-exists.lean` — three copies of the same structure rather
than one import. Minor, but it is how two of them drift.

**J00-10.** `observation`'s `lean.ref` names the wrong structure.
`qou:QOU.Intent` formalises the *two-observer commutator* — i.e. the
`rem:two-observer-parallelogram` block — while the sibling `observation.lean`
carries `QOU.Observation`, which is what this `.md` actually describes.
Separately the `.md` says `δq` is determined "via the Hopf coaction" while
that sibling Lean explicitly flags `substrate_shift` as **free data**: "do
not read an inhabitant of `Observation` as evidence that the shift is
coaction-induced."

**J00-11.** `maximal-torus` asserts `T = Aut^⊗(τ|_{⟨V⟩}) ⊂ G`, but
restricting a fibre functor to a full subcategory yields a group *receiving*
a homomorphism from `G` — a quotient in the dictionary — not a subgroup, and
the block's own diagram draws `T ↪ G` from a different characterisation.
**The agent could not adjudicate** whether the two coincide for this
particular `⟨V⟩` and said so rather than guessing.

### Sweep damage: the `secur*` flood — 6 fixed, 19 flagged

**J00-12.** 25 corpus sites of `secur*`, ten of them in this chapter.
Several are nonsense rather than florid, which is what identifies it as
token substitution: *"Liquid H **securely** exists at 20 K"*, *"the bare
`e₊` **securely** resides at the `ℏ_q`-scale"*, *"converges **securely**
within `v_p(x) > 1/(p−1)`"*, *"evaluates **securely** to `Li₂^q`"*.

The six **adverbial** sites are fixed by deletion — each is a pure
intensifier whose removal restores the sentence, no math touched. The 19
**verbal** sites (`secures`, `securing`) are left: there the word carries
the predicate ("`Γ_c(M,𝒮) = 0` secures the injectivity of the jet-bundle
map" reads as *establishes*), and restoring the original verb needs an
author's ear, not a sweep. Same family: "**strictly** orthogonal" in
`pawlowski-leitner-inner-product`, where orthogonality admits no degrees.

Note the agent's care: it deliberately did **not** fire `trap-superlative`
on these, since that would file the verdict under the wrong criterion.

### Notation

**J00-13.** Two independent collisions on `τ`, which the register reserves
for the fibre functor: `laplace-fourier-wick-rotation` writes
`τ = t + iΘ` (two collisions in one formula — `Θ` is the contact form), and
`photon-wavefront-example` writes the torsion phase `τ(y)`. The corpus's own
convention is the opposite: `os-reflection-positivity-from-reeb` quotes the
standard OS `τ` and then **translates it away** ("Euclidean time is the Reeb
parameter `t`"). Also `intro-heisenberg-commutator` uses `\hat{q}` — its
only occurrence in the entire corpus, unregistered, colliding with the
substrate parameter — and does not match the section it introduces, which
uses `[X̂,P̂]_q = Jℏ_q`. And `j1e-local-states.ts` titles `J¹E` where the body
says `J¹𝒮`, with `E` deprecated in favour of `𝒮`.

### Smaller

**J00-14.** `levi-generalisation` asserts Levi **non**-degeneracy while
recording `q(p) = 1 + |⟨L_Θ, F_A^+⟩| ≥ 1`; non-degeneracy should give the
strict `q > 1` the substrate convention wants.
`q-dilogarithm-exists-proof`'s load-bearing step ("has a one-dimensional
solution space at each level") is asserted rather than argued, and the block
has no QED marker where its chapter sibling does.
`q-codifferential-formula`'s numbered list presents the adjoint as
term-by-term replacement; applied in reading order to `Θ ∧ ℒ_ξ` it yields
`ι_ξ ∘ ℒ_ξ*` where the closed formula has `ℒ_ξ* ∘ ι_ξ` — the order reversal
is the only subtle step and goes unmentioned.

**J00-15. The batch's closest call, recorded as a pass.**
`q-dilogarithm-pentagon-associator` carries **six** negation-contrast
constructions. Each survives the substantive-contrast carve-out
individually, so the agent recorded `pass` and said so in the entry; the
residual concern is density, which category 1's rubric does not make the
test. A reviewer could reasonably fail the opener.

**J00-16. Out of batch, via the tables' parent.** `g-action-on-substrate`
quotes `[4]_q² = 16.892`; recomputed `[4]_q = 4.1096824`, squared
**16.88948**. Its `−1.81 %` residual **is correct** — target-normalised;
prediction-normalised it is `−1.774 %`. **Do not "fix" either into the
other** — the same normalisation trap the AGENTS.md c_k correction names.

### q₀ pins — a recorded negative

No q₀ numeral appears in any of the 45 blocks. The only pin-bearing number
in reach is via the tables' parent, using the witnessed
`:val[q_0]{precision=6}`. Recomputing `[2]_q[4]_q²[6]_q` across all five
pins: proton **216.95872**, muon **216.95873**, old-muon 216.95873,
`1.10997` → 216.95483, `1.1097` → **216.83253**. So the printed `216.96`
**cannot discriminate proton from muon** (they diverge at the 8th digit) but
**does exclude** the erroneous `1.1097`.

### Verified correct — do not re-flag

The **PawLei dimension** `(2j+1)n!/((n/2+j+1)!(n/2−j)!)` agrees with the
Clebsch–Gordan multiplicity **and** the two-row SYT hook count for every
`(n,j)` with `n ≤ 10`. `pawLeiDim` in Lean *looks* wrong beside the `.md`'s
`j` — its ℕ-division `(twice_j+1)/2` — but is exactly the ceiling that
compensates the floored `n/2` in the half-integer case: **0 mismatches for
n ≤ 14. It is correct; do not "fix" it.** The `δ_q` adjoint
`(Θ∧ℒ_ξ)* = ℒ_ξ*∘ι_ξ` checks directly *and* cross-checks — substituting
`d_q, δ_q` into `d_qδ_q + δ_qd_q` reproduces `rem:q-laplacian-expansion`
term for term, including its cross bracket and both outer coefficients. The
five-term relation was confirmed numerically at 30 dps on four `(x,y)`
pairs, residuals at the arithmetic floor. Also verified: the
Faddeev–Kashaev operator pentagon; `Φ_b = Φ_{1/b}`; the unit-circle natural
boundary; §7a eigenvalue labelling in `observation-fermion-action`;
`ℏ_{q+δ} − ℏ_q = δ/(q(q+δ))`; Bogomolny `‖F‖² = c₂ + 2‖F⁻‖²`;
`SU(2)/U(1) ≅ ℙ¹(ℂ)`; Levi signature `(n,0)`.

And `q-dilogarithm-pentagon-associator`'s scope paragraph is **the model of
the (a)/(b) discipline** — it names both unformalised links, marking one
"cited rather than machine-checked" and the other "a conjecture class".
Worth keeping intact through any rewrite of that block's dashes.


## CORRECTION — "the sweep destroyed content" is wrong; the tables were never written (2026-08-22)

`agent:k00` reported that a token-substitution sweep had **destroyed** two
whole tables, a section and half a numbered list, replacing them with the
boilerplate *"The canonical values are rigorously evaluated via formal trace
definitions."* I repeated that in the `kq_00` commit message — *"The sweep
has DESTROYED CONTENT, not merely garbled it"* — before checking it.

**Git says otherwise, unambiguously.** For both table files, commit
`230cdd113`:

```
$ git show --numstat 230cdd113 -- .../recomputed-low-isotope-mass-table-table4-data.md
1  0  .../recomputed-low-isotope-mass-table-table4-data.md
$ git cat-file -e 230cdd113^:.../rho-k-graded-expansion-table1-data.md
   → does not exist
```

**One insertion, zero deletions, and neither file existed in the parent
commit.** They were *created* carrying that sentence. Nothing was
overwritten. (`git log --follow` shows earlier commits, which is the rename
heuristic reaching for an unrelated file; `--numstat` on the actual commit is
the authoritative read, and it is 1/0.) The
`tau-M-asymptotic-rep-theory-interpretation` case is the same shape: 37
insertions, **0 deletions**.

**The defect is real and the remedy is the opposite of what was implied.**
The parents genuinely depend on tables that do not exist:

- `recomputed-low-isotope-mass-table.md:72` — "See [Table 4](#tbl:…-table4-data)"
- `rho-k-graded-expansion.md:74` — "See [Table 1](#tbl:…-table1-data)", and
  again at `:98`, where the prose leans on it: *"its naive log-additive form
  degrades accuracy (see Table 1)"*.

So: **placeholder data-blocks were created and cited as though populated.**
There is nothing to recover — the tables have to be authored, or the
references dropped. A recovery pass over git history, which the agent
recommended and I endorsed, would find nothing and waste the attempt.

### The general lesson, since this is the second instance in two turns

An audit agent cannot easily read git history, so its claims about a file's
*past* are inferences from the file's present state, not observations.
Twice in two turns I repeated one before checking:

1. `J00-9` — "these `lean.ref`s resolve to nothing"; both resolve, via the
   content-block sibling the agent's search did not cover.
2. This one — "the sweep destroyed these tables"; they were never written.

Both agents were reporting a real defect and getting the *mechanism* wrong,
and the mechanism is what determines the fix. **Provenance claims — "this
was deleted", "this used to say", "this file does not exist" — get verified
against git or the filesystem before they are repeated.** The numeric
findings in the same reports have held up under recomputation every time;
it is specifically the historical and existence claims that need the second
look.


## CORRECTION — the "two divergent LP solvers" are an implementation and its shim (2026-08-22)

`agent:l01` reported *"two divergent copies of the canonical solver"*:
`tools/pyhecke/python/pyhecke/lp_dual_solver.py` (md5 `5c66b818…`) against
`computations/lp_dual_solver.py` (`ed28cd38…`), with the block pointing at
one and AGENTS.md at the other. I repeated it in a reply and a commit
message.

**Opening the second file settles it.** It is **31 lines** against 834, and
its own docstring says what it is:

> `lp_dual_solver — back-compat re-export shim.` The canonical
> implementation moved to `pyhecke.lp_dual_solver` per workplan v2 item 2c
> (PR #1136). This file is a thin shim that keeps `from lp_dual_solver
> import X` working unchanged for the existing external importers in
> `computations/`.

Its body is `from pyhecke.lp_dual_solver import *` with a `sys.path`
fallback. So there is **one** implementation and **one** re-export of it;
differing md5s is exactly what that looks like, and both citation paths
resolve to the same code. Nothing diverges and nothing needs reconciling.

The only residue is doc-currency: AGENTS.md calls
`computations/lp_dual_solver.py` "the canonical entry point", which is now
the shim rather than the implementation. Functionally harmless — the
re-export makes the sentence true at the level of what you get — but a
reader chasing the algorithm lands on twelve lines of import machinery.

### This is the third provenance inversion in three turns

| claim | reality |
|---|---|
| two `lean.ref`s "resolve to nothing" | both resolve, via the content-block sibling |
| a sweep "destroyed" two tables | `--numstat`: 1 insertion, 0 deletions; never written |
| "two divergent copies" of a solver | an implementation and its documented shim |

Three for three, and each time the *observation* was real — a search
returned nothing, a boilerplate sentence was the file's whole content, two
md5s differed — while the *mechanism* inferred from it was wrong. The
mechanism is what determines the fix, so each one pointed at work that
would have found nothing: a library-tree search, a git-history recovery
pass, a reconciliation of two files that are already one.

Meanwhile **every recomputed number has survived checking** — the Cayley–
Hamilton relations, the hyperbolic constants, `dc₃/dq`, the Riemann–Hurwitz
count, the Jones values, the two table products confirmed against their own
witness.

The split is not about care; these are careful agents. It is that a number
can be recomputed from what is on the page, and a file's history cannot.
Anything about the past, or about what exists elsewhere, is an inference
from present state unless a command was run. **Run the command.**


## CORRECTION TO THE CORRECTION — the clone is shallow, so "never written" is not established either (2026-08-22)

Earlier I corrected `agent:k00`'s *"the sweep destroyed two tables"* to
**"the tables were never written"**, on the strength of

```
$ git show --numstat 230cdd113 -- <table>.md
1  0
$ git cat-file -e 230cdd113^:<table>.md      → does not exist
```

**Both readings are artifacts of a shallow clone.**

```
$ git rev-list --max-parents=0 HEAD | head -3     → three "root" commits
$ git rev-list --parents -n 1 230cdd113           → 230cdd113   (no parent shown)
$ wc -l .git/shallow                              → 19 grafted
$ git show --stat 230cdd113 | tail -1             → 30809 files changed, 12425567 insertions(+)
```

`230cdd113` is a **graft boundary**, not a root. At a boundary git has no
parent to diff against, so it renders the entire tree as additions — which
is exactly what "30809 files changed, 12,425,567 insertions" means, and why
every file in it reports `n insertions, 0 deletions`. `230cdd113^` does not
resolve, so `cat-file -e` on it fails for **every** path, present or absent.
Neither command says anything about whether those tables once held content.

`git fetch --deepen=200` timed out at two minutes without completing, so the
question is **not settleable from this clone**. Settling it needs
`git fetch --unshallow` or a query against the remote.

### What is actually established, from present state only

- The two data-blocks contain one boilerplate sentence and no table. ✓
- Their parents cite them as populated — `recomputed-low-isotope-mass-table.md:72`
  "See [Table 4]", `rho-k-graded-expansion.md:98` "degrades accuracy (see
  Table 1)". ✓
- **Whether they were ever populated: unknown.**

The defect and its remedy are unchanged — a parent citing an empty table is
broken either way, and the fix is to author the table or drop the reference.
What was wrong was my confident account of *how it got that way*, asserted
twice in opposite directions.

`agent:m00` hit the same boundary independently on two different files, ran
the same two commands, and drew the same "as imported" conclusion. It was
being appropriately careful — the new skill rule sent it to git — and the
commands it was told to trust do not mean what they normally mean in a
shallow clone. **That is a gap in the rule I wrote, not in the agent's
work.**

### The rule, amended

Before reading `--numstat` or `cat-file -e` as evidence about a file's past,
check that the commit has a parent in *this* clone:

```sh
git rev-list --parents -n 1 <sha>    # a lone sha means no parent here
test -f .git/shallow && echo shallow
```

At a graft boundary both commands are silent about history and loud in a way
that looks like an answer. A shallow clone cannot tell you what a file used
to contain; it can only tell you what it contains now.


## CORRECTION — the "Archimedean specialisation." banner is a template, not damage (2026-08-22)

I reported a dangling **"Archimedean specialisation.** What follows sits on
the archimedean side…" banner as a defect across five batches, with a
running count that reached "ten instances, three wordings", listed under
sweep damage and structural findings.

`agent:p01` reframed it after measuring, and I re-measured independently:

```
files under content/ containing the banner:      132
...where it is the FINAL paragraph:              129
```

**That is systematic template placement, not damage.** A construct in 132
files, terminal in 129 of them, is how the corpus is written — the two or
three where it is *not* terminal are the anomalies, not the 129.

The narrower observation survives and is worth keeping: where the banner is
terminal, its own phrase *"What follows"* refers to nothing, and several
sit on blocks their `.ts` tags `pre-archimedean`, which the banner
contradicts. But that is a **template-design** question — AGENTS.md §4d's
disposition for status-ish prose is `authorNotes` — and not a per-block
finding to be counted five times.

**Withdrawn**: every per-batch instance count for this item. The batches
that reported it were each correct about their own block and wrong about
what it meant, and I compounded that by adding the counts together.

This is the same error shape as the three provenance inversions, in a
different register: a real observation, generalised without measuring the
base rate. The check that would have caught it — *"how often does this
appear corpus-wide?"* — costs one command.

## Navigation — where the findings after batch `j00` live (2026-08-22)

Per-batch sections in this file stop at `j00`. That is a real gap and it is
not going to be back-filled from memory, because the sessions that produced
`k00`–`p02` have been compacted. What exists instead, and is authoritative:

**Each batch's commit message names its own load-bearing findings.** The
drain commits are `qa(trap-drain): <chapter> <batch> — N blocks, N fixes, N
anomalies [qou-ujp8]`, and from `p02` onward every numeric claim quoted in
one was re-derived in the coordinating session before it was written down.
`git log --oneline --grep='qa(trap-drain)'` is the index.

**The findings severe enough to act on were promoted to their own beans**
rather than left in this ledger. As of 2026-08-22:

| bean | finding |
|---|---|
| `qou-rhax` | **high** — `rh_iff_persistence_axiom` proves `False`. `SpectralPersistence f` is inhabited by `fun h i => h 0 i` for every `f`, and the axiom quantifies over both arguments, so `RiemannHypothesis ζ` follows for every `ζ`; take `ζ ≡ 0`, `s = 1/4`. Blast radius is one file. |
| `qou-etfq` | the `lp-dual-stability` table does not follow from its witness. `Gx` is strictly positive for all four sub-units; the `−0.11` that is the chapter's only negative number sits where `+0.32` is. Three of four rows are reproduced *exactly* by one deterministic map from the true `Gx`; the load-bearing fourth is not. |
| `qou-jbbk` | two Jones values in `building-block-knots` are unattainable by their own polynomials for **any** real `q > 0`, and seven torus rows carry a `q^{1−g²}` shift that hid behind `J(1) = 1`. |
| `qou-ptnp` | three vacuous decls in `p-vs-np-boundary.lean`; one (`nontorsion_full_tree`, whose `NonTorsionReal` argument is unused) is cited as the corpus warrant for the premise fixing `info(n) = 3^{3n}`. |
| `qou-tol0` | 9 mass assertions that cannot fail — `tolerance = max(abs(delta)*2, 50)` where `delta` **is** the residual under test. |
| `qou-vfy1` | 221 blocks record `computation.status: "verified"`; 64 are unsupported by the witness they name. (The "278 `.ts` carry a §4-forbidden `status`" claim is **retracted** — 276 of them are `computation.status`, which §4 does not govern; the real count is **1**.) |
| `qou-umev` | `prop:unit-modulus-eigenvalue` is false in both clauses. |
| `qou-shdw` | a shadowing sibling stub declaring `∃ c, ∀ i, c i = f i`, inhabited by `fun i => f i`, over a library declaration of the same name with real content. |

**This ledger's remaining job** is the recurring-class taxonomy (§"Recurring
classes", C1–C7) and the corrections section, both of which are
cross-batch and do not decay the way a per-batch list does. Read those two
first; use the commit log for anything batch-specific.

One measured note on why the corrections section is the more valuable half:
across this campaign, agent **numeric** findings have survived independent
recomputation every time they were checked, and agent claims about a file's
**past or existence** have inverted three times out of three. The four
corrections recorded above are all of the second kind.


---

# CORRECTION 2026-08-22 — the `definition-index.md` line-number fixes are futile as prescribed

Three findings above target `index-of-definitions/definition-index.md` at
specific lines — **L-V59** (`:717 ## Corollarys`), the `$\mathbb{F}_\pp$` pair
at `:867,868`, and `:799` +~3 more.

**That file is generated**, by `folio-assistant/content/pipeline/generate-index.ts`
(`writeFileSync(INDEX_MD, ...)`, unconditional, no `--check` mode). It is
tracked in git, which is what makes it look hand-editable. Any fix applied to
it is erased on the next generate.

It survived this long only because **the generator could not run in this repo
at all**: it called `requirePaper()` with no argument, which throws in a folio
with more than one paper, and qou has five. So the file was frozen, and
hand-fixing it *worked* — until now.

Fixed in litlfred/folio-assistant#131:

- `requirePaper(process.argv[2])` — the generator runs here again.
- It walked `ch.sections[].blocks` **one level deep**, so every block in a
  nested `subsections` was invisible: **173** of them, including
  `def:archimedean-realization-functor`, which is live, listed at
  `mass-theory.ts:226`, cited by three blocks, and absent from the index.
- `kind + "s"` -> explicit plural table. **L-V59 is closed at the source**:
  the heading now reads `## Corollaries`.

Regenerated in `a6518576e2`: **909 -> 1269** entries, +361 / -1 (the one drop
is `rem:term6-binding-density`, a `remark`, never an indexed kind).

**What this means for the remaining `definition-index.md` items here.** They
are still real, but the fix site moved: a broken `$\mathbb{F}_\pp$` in the
index is a broken `title:` on the block whose row that is, or a defect in how
`generate-index.ts` emits titles. Fix upstream and regenerate; do not edit the
index. Re-derive the line numbers after regenerating — every one above refers
to the 909-entry file and none of them will point at the same row now.

Two further criteria fire on the regenerated file, both newly computed rather
than newly caused: `voice-ai-slop` (hedge tokens counted across 1269 index
rows — likely a false positive on generated output) and `voice-unicode-crash`
(`Λ`, `²`, `≡` in table cells, inherited from upstream block titles). Same
rule: upstream or generator, not the file.

---

## 2026-08-29 — re-verified against main; ledger is now substantially STALE

Branch `claude/cool-johnson-t1wveh`. Ten days of sibling landings since the
2026-08-19 reconciliation have **drained most of the mechanical render-class
defects** — the "nothing has been fixed" headline no longer holds for that
class. Environment note: Lean LSP + folio-assistant pipeline MCP were down this
session, so all edits are HAND render-QA'd (grep battery), NOT machine-validated.

**Re-scanned corpus-wide (folio/quantum-observable-universe), now DRAINED:**
- `\operatorname` (L-V55): 1 hit left, and it is in the **generated**
  `index-of-definitions/definition-index.md` — fix belongs in the generator,
  not the content. All the L-V55 hand-authored sites (mobius-surreal-*,
  hyperreal-limit-transfer) are clean.
- `\pid` / `\pia` / `\lambdaL` (L-V52): **0** hits.
- `\frac{…}{1}` denominator-1 (L-V53): **0** hits.
- `## Corollarys` (L-V59): **0** (and it was a generated heading anyway).
- q₀ digit-transposition `1.10977859555` (L-V60): live file carries the
  **correct** `1.10997859555` — already fixed/never-wrong.
- "rank 2" (L-V20 sibling scan): the 3 remaining "rank 2" strings are all
  **correct** usages (SDP PSD-block rank, Borel rank-2 space, covalent-bond
  rank) — not the SU(2) error.

**FIXED this pass (PR forthcoming, branch claude/cool-johnson-t1wveh):**
- **L-V20** `braids-and-knots/why-b3.md:1` — "SU(2), which has rank 2" → rank 1.
- **L-V58** Čech háček — bare "Cech" → "Čech" at 11 sites across 7 files
  (the 6 listed + `descent-condition-proof.md` + `descent-cocycle-deviation-proof.md`;
  includes the `descent-cocycle-deviation.ts` title).

**FLAGGED — author judgment, NOT guessed (per AGENTS.md anti-guessing):**
- **L-V21** `braids-and-knots/holonomy-trefoil.md:15` — the displayed map
  `H₁H₂: w ↦ (w₃,w₄,w₁,w₂)` is (1 3)(2 4), an involution (order 2), yet the
  text calls it "the 3-cycle α" with "(H₁H₂)³ = id on SO(3)". Genuinely LIVE,
  but the fix is ambiguous: either the displayed permutation is wrong (should
  be a genuine 3-cycle) OR the "3-cycle / ³=id" labelling is wrong. Which side
  is correct depends on how α is defined and used downstream — needs the author.
- **"forbids beta decay"** `observations/complexity-interpretation-intro.md:5`
  — "the electron trefoil [is] a stable building block … This forbids beta
  decay." Beta decay is a nuclear/neutron process; electron stability is the
  wrong referent. The *correct* term is unknown (electron decay? a specific
  categorical channel?) — needs the author.
- **L-V54** `\unicode{9737}` (☉, used as the unknot glyph) in vacuum-epsilon.md,
  casimir-epsilon-vacuum.md, archimedean-stpart.md (+ generated definition-index).
  A real KaTeX render bug, but the replacement is a **notation choice**
  (`\bigcirc` is the conventional unknot glyph and is KaTeX-safe) across
  multiple files — belongs in the notation register / author sign-off, not a
  unilateral swap.

---

## 2026-08-29 — the 3 flagged judgment-calls, RESOLVED with author sign-off

Owner answered the three items flagged above. All fixed on branch
claude/cool-johnson-t1wveh (hand render-QA; folio pipeline down this session).

- **L-V21 + L-V22 (holonomy order).** Owner: "what is lean proved?" — checked.
  `def:braid-twist-flip` / `braid-twist-flip.lean` proves (sorry-free) that
  σ₁, σ₂ are involutions that **commute** (`twist_flip_comm`), generating the
  **Klein four-group V₄**; the definition fixes σ₁σ₂ : w ↦ (w₃,w₄,w₁,w₂) =
  (1 3)(2 4), an **order-2 involution**. So `H₁H₂` is NOT a 3-cycle and
  `(H₁H₂)² = id`, not `³ = id`. Fixed both `holonomy-trefoil.md:15` and
  `rho-s3-holonomy-exposition.md:8` (the latter's "generate V₄" clause was
  already right; only "αβ is the 3-cycle whose cube returns to id" was wrong).
  The displayed permutation was correct throughout — only the label.
- **"forbids beta decay".** Owner: "no intended term. maybe agent
  hallucination. fix." Removed the spurious final sentence from
  `observations/complexity-interpretation-intro.md:5`.
- **L-V54 `\unicode{9737}`.** Owner: "fix." → `\bigcirc` (KaTeX-safe,
  conventional unknot glyph) at all 17 sites across 6 files, incl. the
  VacuumEpsilon.lean docstrings and the generated definition-index line.

## NEW FLAG (found while fixing L-V22) — author judgment, NOT guessed

**`rho-s3-holonomy-exposition.md` has an unresolved S₃-vs-V₄ framing.** The
block is titled "The ρ representation as S₃ holonomy", opens "holonomy of the
symmetric group S₃", and closes "The full S₃ holonomy is generated by these
rotations and reflections" — yet its middle sentence says α, β "generate the
Klein four-group V₄", which is what the Lean (`braid-twist-flip.lean`)
actually proves. These cannot all be right: **V₄ is not a subgroup of S₃**
(|V₄| = 4 ∤ 6 = |S₃|), so two commuting involutions generate V₄, never S₃.
The order fix above is Lean-backed and clean; reconciling the *group* (is the
intended holonomy V₄, as the Lean proves, or S₃, as the title/framing claim?)
is a reframing that touches the block title, its `s3` tag, and 3 sentences —
left for the author. If V₄ is correct, the block should be retitled and the
two "S₃" sentences rewritten; if S₃ is intended, the Lean/definition and the
"generate V₄" clause are what need revisiting.

## 2026-08-29 (later) — S3-vs-V4 RESOLVED by owner: S3 canonical; #6012 holonomy fix REVERTED

The "new flag" above (S3-vs-V4 framing) turned out deeper than a label: the
block `uses` TWO contradictory definitions. `def:su2-generators` builds the
correct S3 ≅ D3 → Dic3 holonomy with α an explicit order-3 3-cycle;
`def:braid-twist-flip` builds commuting involutions → V4. Verified the V4
generators FAIL the braid relation, so they are not a B3/trefoil rep at all.
My #6012 fix had aligned `holonomy-trefoil` to the WRONG (V4) definition.

Owner ruling: **S3 is canonical.** Corrected `rem:holonomy-trefoil`
(now "acts as a 3-cycle … (H1H2)^3 = id", wrong explicit V4 map dropped) and
`rem:rho-s3-holonomy-exposition` ("generate S3 ≅ D3 … αβ is a 3-cycle").
The root cause — `def:braid-twist-flip`'s V4 definition + its proved
`twist_flip_comm` Lean, plus the α notation overload — is filed as **qou-htv4**
(real formalization work; a proved theorem becomes false). Until qou-htv4 lands,
`def:braid-twist-flip` still says V4 while its blocks say S3: a KNOWN, filed
transient inconsistency.


---

## 2026-08-31 — TRANCHE 1 LANDED (PR #6329): L-V4 – L-V10 fixed, and this bean's headline framing is wrong

First items moved off "LIVE" since the ledger was opened. Thirteen content blocks, every
value re-derived at `mp.dps = 40` before editing. **All the recorded figures reproduced** —
the ledger's arithmetic is sound. Two things it got wrong are about *framing* and *extent*.

### 1. The title's lead — "q₀ muon/proton pin straddle" — describes 1 of these 7 findings

Measured against four candidate pins (`1.1097`, `1.10998`, proton `1.1099785827513808`,
CODATA-2022 muon `1.109978595642739`):

| cause | findings |
|---|---|
| stale-q₀ artifact | **L-V9 only** (`9.1158` is the 1.1097 value) |
| premature rounding | L-V6 |
| unexplained | L-V8's `0.05049` |
| pin-independent error | L-V4, L-V5, L-V7, L-V10 |

So a reader triaging this bean by its title will look for pin drift and find, in this cluster,
one instance. Worth restating when the title is next touched.

### 2. Three findings understate their defect

- **L-V4 is not a labelling error.** The block concludes *"Arms equal legs, yielding
  `Σ c(x) = 0`"* — and `(5,4,4,4,3)` has `Σ c(x) = **−5**`. The conclusion was false of the
  exhibited partition. Replaced with `(5,5,4,4,2)` (self-conjugate, `Σ c(x) = 0` verified,
  hooks `9,7,3,1`, same 5 rows / max part 5), diagram redrawn.
- **L-V8's two tables carry two MORE wrong rows**, unflagged: `[2]_q = 2.01099` (true
  `2.01090`, a last-two-digit transposition) and `𝔈_× = 0.10450` (true `0.10453`).
- **L-V6's provenance is identifiable and is not a pin.** `borromean-hopf-energy-crossover`
  shows its working: it rounds `ℏ_q` to `0.0989` then **squares it**, `0.009781` instead of
  `0.0098172`.

### 3. `0.05049` is UNEXPLAINED — recorded rather than guessed

Not a stale-pin value at any of the four; and none of `(√q−1/√q)/2`, `(q−1)/2`, `ln q/2`,
`ℏ_q/2`, `√q−1`, `1−q^{-1/2}` lands on it. The nearest, `1−q^{-1/2} = 0.050833`, is 0.7 %
off — not convincing. If a later agent identifies it, that may point at a whole family.

### Sidecar note, correcting an assumption I nearly made

I expected these to be the `qou-zjfs` 86 %-false-positive class and checked instead: **12 of
the 13 were fully fresh on main** (top-level, per-criterion and content hashes all agreeing).
So the staleness is caused by this branch and was mine to fix, not a pre-existing tooling gap
to point at. Refreshed via the per-directory sweep (258 + 177 + 60 + 15 blocks) with 127
collateral sidecars reverted. `double-magic-Ca40-diagram` was the single one already stale.

### Remaining

**183 findings.** L-V1/L-V2/L-V3 (trefoil matrices, braid-word tables) are the natural next
tranche but need representation-theoretic re-derivation, not arithmetic — a different kind of
work from this one.
## 2026-08-31 — MEASURED: this ledger is ~33 % STALE. Re-check before draining.

I scoped a second tranche (L-V1 trefoil matrices, L-V2 braid words) from the "LIVE —
re-verified" list, then checked each against `main` before editing. **Both were already
fixed.** That prompted a sample.

### The sample: 21 findings checked against `main` this session

| verdict | n | findings |
|---|---|---|
| **already FIXED** (listed LIVE) | **7** | L-V1, L-V2, L-V17, L-V20, L-V21, L-V22, L-V23 |
| still LIVE (confirmed) | 14 | L-V4–L-V10 (fixed in PR #6329), L-V11, L-V12, L-V13, L-V14, L-V16, L-V18, L-V24 |

**≈ 33 % of the sample was already repaired.** The "LIVE — re-verified" tag is dated
2026-08-19; `main` has advanced roughly a thousand commits since. So the headline **190 live**
is probably nearer **~127**, and an agent draining this ledger top-to-bottom will spend about
a third of its effort re-checking work already done — or, worse, "fix" something already
correct.

The repairs are real and good, not cosmetic. `trefoil-operator-algebra` (L-V1) now uses
`s₁ = β`, `s₂ = α²β` — both trace 0, conjugate via α, and I verified at 25 dps that the braid
relation `s₁s₂s₁ = s₂s₁s₂` **holds**, that the displayed common value is right, that
`s₂ = α s₁ α⁻¹`, `s₁² = −I`, and `αβα = β`. That is exactly the structural repair this ledger
prescribed. All three braid-word tables (L-V2) now carry the corrected words, and I re-derived
all twelve closure component counts: every one matches its table's own Components column.

### Two method warnings for whoever drains this

1. **Grep-absence is NOT evidence of a fix.** My first pass marked L-V24 "gone → FIXED" — the
   text is verbatim at `hydrogen-partition-function.md:30`; only LaTeX spacing (`$j = 0$`)
   defeated the search string. Read the site.
2. **This ledger's file paths omit chapter directories** (`vertex-algebra-jet-relations.md` is
   in `climax-volume-mass/`, `vacuum-state-su2.md` in `lifting-and-descent/`,
   `holonomy-trefoil.md` and `rho-s3-holonomy-exposition.md` in `braids-and-knots/`). My first
   check reported five as FILE-GONE; all five exist. `find . -name` before concluding.

### L-V24 fixed here

`hydrogen-partition-function.md:30` had the heat-capacity limits exactly inverted. Corrected,
and "recovers the classical **monatomic** result" → "classical **equipartition** result for
three rotational degrees of freedom" — the block is about rotational modes, and `(3/2)Nk_B`
there is equipartition over three rotational DOF, not the monatomic translational result.

### Sidecar refresh has a CEILING, and it is 40/77

Measured on this block. `--only <crit>` refreshes exactly that one criterion. A **full**
directory sweep (no `--only`) refreshes **40 of 77** criteria: **17** never carry a hash at all
(the `da-*`, `expo-*`, `milnor-*` agent-adjudicated ones, seeded `needs-agent` only) and **20**
remain stale. Three distinct stale hashes coexist in one sidecar, so "the sidecar is fresh" is
not even single-valued.

**Correcting my own claim in PR #6329:** I wrote "sidecars refreshed for exactly these 13
blocks" there having run `--only wall-side-correct` — i.e. **1 criterion of 77 per block**,
not a refresh. The PR body needs that corrected. Recording it here because the overstatement
is the same species this ledger exists to catch.


---

## 2026-08-31 — tranche 3 (on #6335): L-V11, L-V12, L-V16 fixed; **L-V14 ESCALATED, do not "fix" it**

### L-V11 — the real count is 24, and the ledger's 26 is also wrong

This entry records "claims 34 twice, enumerates 11+4+9+2 = 26". Counted the tables:

    table1  J-1a J-1b J-1c J-2a J-2b J-3a J-3b J-3c J-4a J-5 J-6   = 11
    table2  D-1 D-2 D-3 D-4                                        =  4
    table3  JC-1 … JC-9                                            =  9

**J-3c and J-4a — the prose's "plus the 2 inter-level relations" — are already inside the
structural eleven.** So the "+2" is a double-count and the true total is **24**, not 26 and
not 34. Both numbers in the prose were wrong and so was the ledger's replacement. Corrected at
both sites (L9 and L403), with the inter-level pair now described as two *of* the eleven.

### L-V12 — fixed for self-consistency only; the cross-chapter identification is NOT verified

`3.4767` vs tritium `3.4764` is `0.0086 %`, not the stated `0.014 %` — confirmed. This entry
proposes that the value should read `3.4769` because `frobenius-gram-matrix.md:42` carries
`+3.47694980`. **I did not take that route.** That number is a **Gram eigenvalue under
convention C** (also in `markov-gram-bilinear-vs-star.md:56` and `markov-gram-star-positive.md:57`,
both saying "under convention C"), in a different chapter, and nothing establishes it is the
same quantity as this `A = 3` ratio. Importing a convention-C eigenvalue as the value of a
mass-tower ratio, under the 2026-08-15 convention-D ruling, needs an argument this ledger does
not supply.

So I made the block **self-consistent with its own displayed value**: `0.014 %` → `0.0086 %`.
If the intended value really is `3.47695`, the percentage is `0.0158 %` — note that is *not*
`0.014 %` either, so the ledger's "the percentage is right and the number is the rounding
error" does not hold at 5 dp. Whoever establishes the identification should set both.

### L-V16 — `[2]_{q_0}` 2.012 → **2.011**, `[3]_{q_0}` 3.041 → **3.044**

Recomputed at the proton pin: `2.0108969` and `3.0437062`. Both digits were wrong.

### ⚠ L-V14 — ESCALATED. The table has no determinable convention; do not substitute a number.

This entry says row (3) `[1]_q[2]_q + [2]_q[3]_q ≈ 8.84` is "a mix" of balanced (8.13148) and
unbalanced (9.1613). True — but the table cannot simply be moved to one convention, because
**its rows do not agree with each other**:

| row | printed | balanced | unbalanced |
|---|---|---|---|
| (2) `[1][2]` | 2.11 | 2.0109 | **2.1100** ✓ |
| (3) `[1][2]+[2][3]` | 8.84 | 8.1315 | 9.1616 |
| (1³) `[-1][0]+[-2][-1]` | 2.82 | 2.0109 | 1.5429 |

Row (2) is unbalanced. Row (1³) matches **neither** — a finding this ledger does not record.
Setting row (3) to the unbalanced `9.16` would make it agree with row (2) and leave row (1³)
matching nothing. The block needs a convention decision (and, under the 2026-08-15 ruling, a
statement of which convention it is in) rather than a numeric patch. **Left unedited
deliberately.**


---

## 2026-08-31 — L-V13 RETRACTED (the ledger is wrong); L-V18 escalated with three errors, not one

Worked the last two confirmed-live items from the sample. Neither is a fix.

### L-V13 — NOT A DEFECT. Retract it.

The entry reads: *"relative residual `1.45 × 10⁻³⁰ ppm` = 1.45e-36 relative — 20 orders below
f64 and below the CODATA input uncertainty. **Physically impossible as a residual.** LIVE."*

**The "below f64" premise is false, and the block is not claiming a physical residual.**

- `computations/q-pinning-50-digit.witness.json` records `q₀` to **69 digits**. The residual is
  a **round-trip at that precision**, not an f64 computation. 1e-36 is exactly what a 50-dps
  solve reproduces.
- The block's own section is headed **"Structural vanishing of the residual"** and says: *"This
  is exactly the `q₀`-pinning equation read in the forward direction. The CAL-2 calibration
  defines `q₀` as the unique real solution of `m_μ/m_e = Vol(4₁)/ℏ_q²`. Evaluating both sides at
  that `q₀` yields **equality by construction**, up to the 50-dps numerical precision of the
  pinning algorithm and the CODATA `m_μ/m_e` truncation."*

That is the CAL-2 calibration tautology **stated as a tautology** — precisely what AGENTS.md
§q₀-anchor requires, and the opposite of the failure mode the ledger suspected. Nothing to fix.
Left unedited.

### L-V18 — LIVE, and there are THREE errors where the ledger records one

The entry catches that Riemann–Hurwitz forces `R = 0` at `d = 1`. Correct. Two more:

1. **The displayed formula is not Riemann–Hurwitz at all.** The block writes
   `R_tot = 2d + |χ(A)| = 2·1 + |2| = 4`. RH for `f : X → Y` of degree `d` is
   `χ(X) = d·χ(Y) − R`, so for `CP¹ → CP¹`: **`R = 2d − 2`**. There is no reading on which
   `2d + |χ|` is the ramification total.
2. **The block contradicts itself even on its own data.** It states `B = 2` branch points each
   with `e = 2`. Then `R = Σ(e_p − 1) = 2`, **not the 4** it just displayed.
3. The ledger's point: `d = 1` gives `R = 2·1 − 2 = 0`, and a degree-1 holomorphic self-map of
   `CP¹` is an isomorphism — unramified. So the branch points that §(5) *depends on* ("At each
   branch point `p ∈ {0, ∞}`") cannot exist at `d = 1`.

**The self-consistent reading is `d = 2`:** `R = 2d − 2 = 2`, two branch points at `0` and `∞`
each with `e = 2` — the squaring map `z ↦ z²`, the double cover of `CP¹` branched at the two
poles, which is exactly the "north and south poles of `CP¹ ≅ S²`" the block names.

**ESCALATED, not patched.** Setting `d = 2` is a claim about the descent map's degree — content,
not arithmetic — and fixing only the formula while leaving `d = 1` would give `R = 0` and turn
an implicit contradiction into an explicit one two paragraphs later. Same shape as L-V14: the
block needs a decision (is the descent map degree 1, or the double cover its branch structure
implies?), and once that is made all three lines follow.

### Running tally for this ledger

Fixed by me: **11** (L-V4–L-V12, L-V16, L-V24). Already fixed before I arrived: **7**.
Escalated as decisions: **2** (L-V14, L-V18). Retracted as not-a-defect: **1** (L-V13).
Of 21 sampled entries, **three of the ledger's own prescriptions were wrong** — L-V11's
replacement count, L-V12's proposed source value, and L-V13 entirely.
---

## Tranche 5 — the render-class band (L-V50…L-V62), 2026-08-31 · PR #6347

Six fixed, six already fixed, **one false positive whose obvious "fix" is
documented to break the build**, and one new finding recorded rather than
patched.

**FIXED**

| entry | class | actual sites | this ledger said |
|---|---|---|---|
| L-V56 | pandoc `[@key]` → `\cite{key}` | 26 sites / 12 files | 3 / 2 — **8× undercount** |
| L-V57 | escaped `\[key]` → `\cite{key}` | 9 / 6 | 1 file |
| L-V55 | `\operatorname` → `\mathrm` | 6 / 3 | **wrong files entirely** |
| L-V61 | `Q_β` mislabelled CAL-3 | 3 | ✓ |
| L-V62 | spurious `\cdot \pi` on `Vol(4₁)` | 1 | ✓ |
| L-V53 | `\frac{X}{1}` | 1 | ✓ |

All 26 pandoc keys and all 6 escaped keys were resolved against
`content/schema/references.ts` **before** converting. Canonical `\cite{}`
usage in the corpus is 244 sites, so the two odd spellings are outliers, not
a competing convention.

**L-V55 is stale AND an undercount at the same time.** The named sites
(`mobius-surreal-renormalization`, `hyperreal-limit-transfer`,
`jones-mobius-diagonal`) are all clean; the live ones are
`index-of-definitions/definition-index.md:1086` and
`mass-theory/piece-a-specht-character-trace{,-proof}.md`. A prior drain fixed
the named sites and left the class alive elsewhere — precisely what a *class*
entry exists to prevent. **When an entry names sites, re-run the class grep,
not the site list.**

**L-V61 is not a label swap.** CAL-3→CAL-2 would make line 69 read *"predicts
from CAL-1, CAL-2 … CAL-2 enters only as a cross-check"*. The block's real
argument is the CAL-2 **overdetermination**: q₀ pinned through the mass proxy
`m_μ/m_e`, so the empirical decay-width proxy `Q_β` is a cross-check on the
same calibration. Rewritten to say that.

**🛑 L-V50 IS A FALSE POSITIVE — and acting on it is worse than ignoring it**

`\pp` is not undefined. `main.tex:237` has
`\newcommand{\pp}{p}  % prime p — used in p-adic content`, and all 8 live
sites use it correctly. `quantum-observable-universe.ts:29-35` further records
that re-emitting `\newcommand{\pp}{...}` in the KaTeX macros block *"triggered
a fatal `Command \pp already defined` in the pdflatex compile"*. So the entry's
natural reading — *define the missing macro* — is a documented build break.
**Entry retracted.**

**ALREADY FIXED (0 occurrences each):** L-V51 `\xiZ` · L-V52
`\pid`/`\pia`/`\lambdaL` · L-V54 `\unicode{9737}` · L-V58 bare `Cech` (`.md`
and `.ts`) · L-V59 `## Corollarys` → now `## Corollaries` · L-V60 the q₀ digit
transposition.

**NEW — L-V64. Stale muon anchor quoted in prose. NOT patched.**

Two blocks quote the **CODATA-2018** muon pin as canonical:

- `appendix-qvalues/proton-mass-substrate-identity-derivation.md:7` — `1.10997859555…`
- `knots-particles-confinement/delta-skein-substrate-identity.md:40` — `1.109978595554181`

Canonical since `fca08de7d29` (2026-08-28) is CODATA 2022,
`1.109978595642739`. The three muon values (retired frozen A, CODATA-2018 B,
CODATA-2022 C) diverge at the **13th significant digit**, so both quotes are
wrong at the 12+ dps precision they themselves claim.

**Deliberately not patched.** The tables directly beneath both quotes were
computed at B. Changing the quoted anchor without re-running the producers
converts a stale-but-consistent block into an internally inconsistent one.
Belongs with `qou-tekx`, not with a prose sweep.

**Sidecars.** 22 refreshed; **917 of 1645 criteria = 55.7%**. Per block the
ratio runs 35 %–89 %, so the "40/77 ceiling" recorded in tranche 1 is
block-dependent, not a constant — do not quote it as one. The 728 residual are
`needs-agent` classes (twelve of them, on 20 blocks each) that no script
invocation can discharge.

**Method warning (mine).** My first measurement of that sweep said **0 of
1645**, and I nearly committed it. Per-criterion freshness is
`criteria.<c>[-1].field_hash.md`, **not** the top-level `source_hashes.md` — the
top-level block updates regardless, so a script keying on it returns a
plausible number that measures nothing. Read the raw `git diff` of one sidecar
before trusting any aggregate over them.

**RUNNING TALLY, five tranches**

| outcome | count |
|---|---|
| fixed | 17 |
| already fixed on arrival | 13 |
| escalated as author decisions | 2 (L-V14, L-V18) |
| retracted / false positive | 2 (L-V13, L-V50) |
| new entries opened | 1 (L-V64) |

**Five of this ledger's own prescriptions have now proven wrong**: L-V11's
replacement count, L-V12's proposed source value, L-V13 entirely, L-V50
actively harmful, L-V55 pointing at the wrong files. That is 5 of 21 sampled
≈ **24 %**, on top of ~33 % simple staleness. **Every entry is a candidate.
Re-derive before applying, and re-run the class grep rather than the site
list.**

---

## Tranche 6 — the topology / simplicial band (L-V20…L-V36), 2026-08-31 · PR #6347

Eight fixed, three already fixed, one escalated.

**FIXED**

- **L-V27** — resolved by computation, and *every* part of the original was
  wrong. The block claimed deleting the 0-th strand gives `(σ₀⁻¹)³ ∈ B₂`
  closing to the negative trefoil, "equivalent to `U₂` via two R2 and one R3".
  Tracking strand positions through `(σ₀σ₁⁻¹)³` and dropping the crossings the
  deleted strand participates in:

  ```
  delete strand 0: 2 crossings survive, exponent sum 0 -> [s+, s-]
  delete strand 1: 2 crossings survive, exponent sum 0 -> [s-, s+]
  delete strand 2: 2 crossings survive, exponent sum 0 -> [s+, s-]
  ```

  Two crossings not three; exponent sum 0 not −3; a **2-component link** not a
  knot; **one R2 move** not two R2 + one R3. The ledger's own diagnosis (a knot
  cannot be Reidemeister-equivalent to `U₂` — component count is invariant) was
  right, and understated how much was wrong.

- **L-V30** — Hopf complement is `T² × I` (Seifert-fibred), not a solid torus
  (that is the *unknot* complement). **Two sites**, not the one named:
  `meson-scale-independence-proof.md:3` **and**
  `pion-mass-hyperbolic-threshold.md:1`.
- **L-V31** — Thurston's trichotomy is torus / satellite / hyperbolic; torus
  knots are their own class. Rewritten so `Vol = 0` *follows* rather than merely
  accompanies.
- **L-V32** — "non-abelian first homology" → "non-abelian fundamental group".
- **L-V29** — uniqueness scoped to the building-block knot set (`6₃`, `8₃`,
  `8₉`, `8₁₂`, `8₁₇`, `8₁₈` are amphichiral too).
- **L-V35** — the coface *raises* the level; the descent is the codegeneracy
  `σ⁰ = 𝔡_{n+1} : 𝔊_{n+1} → 𝔊_n`. Both directions now match, and `σ⁰`'s type is
  stated.
- **L-V36** — the two parenthetical glosses were swapped (coface inserts a
  *face*, codegeneracy collapses a *degeneracy*).

**ALREADY FIXED:** L-V20 (`rank 2`, 0 occurrences) · L-V21 (the displayed
involution is gone; surviving text agrees with `braid-twist-flip.md:21`, whose
`σ₁σ₂ : w ↦ (w₃,w₁,w₂,w₄)` *is* a 3-cycle) · L-V22 (the live text now states the
opposite explicitly — "the commuting reading (which would give the Klein
four-group `V₄`) violates the braid relation").

**ESCALATED — L-V28, three errors where the ledger records one**

`categorical-meson.md:11-14`:

```
T_01 = s0 s1 = L_+   "the positive Hopf link"
T_10 = s1 s0 = L_-   "the negative Hopf link"
L_H  = s0 s1         "the Hopf link binding the two constituents"
```

1. *(the ledger's finding)* both letters are **positive** generators, and
   AGENTS.md §7a fixes `σᵢ = L₊`, `σᵢ⁻¹ = L₋`.
2. *(new)* `σ₁σ₀ = σ₀⁻¹(σ₀σ₁)σ₀` — `T₁₀` is **conjugate** to `T₀₁` in `B₃`, so
   by Markov they have the **same closure** and cannot denote different links
   under *any* sign convention.
3. *(new)* the closure of `σ₀σ₁` in `B₃` is **not** the Hopf link: its
   permutation is a 3-cycle, so the closure has **one** component, and two
   crossings on three strands give the **unknot**. The Hopf link is the closure
   of `σ₀²` in `B₂`.

Not patched: the 01/10 distinction is presumably crossing *order* (up-type vs
down-type) inside the Hecke word rather than link type, but `L₊`/`L₋` are
skein-convention symbols used corpus-wide, so renaming these three is an author
call.

**Sidecars.** 8 refreshed, **325/614 = 52.9 %** — consistent with tranche 5's
55.7 %, and again nowhere near the "40/77" recorded in tranche 1.

**RUNNING TALLY, six tranches**

| outcome | count |
|---|---|
| fixed | 25 |
| already fixed on arrival | 16 |
| escalated as author decisions | 3 (L-V14, L-V18, L-V28) |
| retracted / false positive | 2 (L-V13, L-V50) |
| new entries opened | 1 (L-V64) |

**A pattern worth naming.** Three separate entries now (L-V27, L-V28, L-V30)
turned out to understate the defect once actually computed, while five others
(L-V11, L-V12, L-V13, L-V50, L-V55) overstated or misdirected it. The ledger is
a good *detector* and an unreliable *diagnosis*. Verify the finding, then
re-derive the fix from scratch.

---

## Tranche 7 — L-V23…L-V37 remainder, 2026-08-31 · PR #6347

Five fixed, one already fixed. Two were settled symbolically rather than by
reading.

**L-V34 — solved, and the ledger's fix was one-sided.** Eigenproblem for the
standard R-matrix on `span{e₁⊗e₂, e₂⊗e₁}` (`R u = v`, `R v = u + (q−q⁻¹)v`):

| eigenvalue | eigenvector | normalised |
|---|---|---|
| `q` | `e₁⊗e₂ + q e₂⊗e₁` | `q^{-1/2}u + q^{1/2}v` |
| `−q⁻¹` | `e₁⊗e₂ − q⁻¹e₂⊗e₁` | `q^{1/2}u − q^{-1/2}v` |

So the **antisymmetric vector in the block is correct**; only the **symmetric**
one has its powers swapped. The block's symmetric vector fails `R·x = q·x` with
residue `((1−q²)/√q, (q²−1)/q^{3/2})`.

**And a quadratic-relation check cannot catch this.** The `M` that the block's
two vectors would force *does* satisfy `(M−q)(M+q⁻¹) = 0`. What breaks is the
normalisation: its off-diagonals are `(q²+1)/2` and `(q²+1)/(2q²)`, so `R` would
send `e₁⊗e₂` to a multiple of `e₂⊗e₁` other than 1. Worth remembering — the
obvious sanity check passes on the wrong answer.

**L-V25 — the block contradicted itself twice over.** The recursion
`q_{n+1} = q_n − ℏ_{q_n} = (q²−q+1)/q` decreases `q` toward the superattracting
fixed point `q = 1` (`q_{n+1} − q_n = −(q−1)/q < 0` for `q > 1`), and line 13
says exactly that. Line 20 then claimed the opposite direction — immediately
before asserting that `d_H` increases as `q` decreases, which only holds in the
direction line 13 gives. Rewritten to run forward in time from the Big Bang
(`q` large) to `q = 1`.

**L-V33** — `[E,F] = (K−K⁻¹)/(q−q⁻¹)` is the **defining commutator of
`U_q(su(2))`**, not "the Hecke relation" (`(σ−q)(σ+q⁻¹) = 0`, a different
algebra); and `KEK⁻¹ = q²E` are the **K-relations**, not Serre relations (the
cubic ones, which do not exist at rank 1). Two misnomers in one sentence.

**L-V37** — extracted the nuclei the sibling tables actually work:
`¹⁴C → ¹⁴N` (t2, t3), `⁶⁰Co → ⁶⁰Ni` (t5), `²¹⁰Bi → ²¹⁰Po` (t6, t7). That **is**
an increasing-mass ladder (A = 14, 60, 210) — just not the promised
Iron/silver/uranium. Intro rewritten to the three that exist.

**L-V26** — a 10⁴ mismatch written as agreement: `|M_q|²` "spans 10 orders of
magnitude. This is the correct order of magnitude for" an observed spread of
`~10⁶`. Rewritten to state the over-span and to label the claim a
consistency-of-scale remark rather than a quantitative match. **The numbers are
unchanged; only the claim about them is.**

**L-V23 already fixed** — no "period equals the sum of its residues" anywhere.

**RUNNING TALLY, seven tranches**

| outcome | count |
|---|---|
| fixed | 30 |
| already fixed on arrival | 17 |
| escalated as author decisions | 3 (L-V14, L-V18, L-V28) |
| retracted / false positive | 2 (L-V13, L-V50) |
| new entries opened | 1 (L-V64) |

**Still unworked:** L-V1, L-V2, L-V15, L-V17, L-V19 (the χ three-way
inconsistency), L-V38–L-V49, L-V63 (the ≥ 9-site skein-convention cluster).
L-V19 and L-V63 are both *clusters* rather than single sites and should be
scoped as their own tranches.

---

## Tranche 8 — L-V19 dissected: **one** wrong leg, not a three-way inconsistency

The entry records four legs in conflict. Checked each independently.

| leg | claim | verdict |
|---|---|---|
| 1 | `χ(A) = tr(id_A) = χ(CP¹) = 2`, `qu-to-qou-su2.md:13` | **CORRECT** |
| 2 | `χ(M) = 3`, `q-harmonic-basis-brane.md:13` | **WRONG — fixed** |
| 3 | `χ(A) = −6`, Bring's surface | **CORRECT** (genus 4: `2 − 2·4 = −6`) |
| 4 | `χ(A_n)` constant vs `dim A_n = 3ⁿ dim A_0` | **NOT A DEFECT** |

**Leg 2 fixed.** Two problems, and the block already contained its own
correction: `χ = 3` is impossible for a closed orientable surface (`χ = 2−2g`
is even), and it is the *wrong invariant* — line 11 of the same block says the
index runs over `1 ≤ i ≤ b₁(𝒮_n)`, so the count of basis vectors is a Betti
number. Rewritten to `b₁(𝒮_0) = 3`, which the stated index range gives and
which is consistent for a brane (`𝒮_n` is not a surface).

**Leg 3 is a notation collision, not an arithmetic conflict.** The letter `A`
denotes `CP¹` in one chapter and Bring's surface in another; both values are
right for their own object. Worth a notation-register entry, not a fix.

**Leg 4 is not a defect at all.** `euler-char-stability-proof.md` defines
`χ(A_n) = tr(id_{A_n}) = ev_n ∘ coev_n` — the **rigidity trace**. In a rigid
monoidal category that is a categorical/quantum dimension and need not equal the
underlying vector-space dimension, so it can be constant while `dim` grows as
`3ⁿ`. The claim carries a proof block, an independent archimedean check
(`euler-char-stability-C.md`, Leray–Serre) and three further restatements.

**Leg 1 is an input to L-V18, which stays escalated.** Do not edit
`qu-to-qou-su2.md:20-25` while that decision is open.

So L-V19 overstates by three legs out of four — the same pattern as L-V11,
L-V12, L-V13, L-V50 and L-V55.

**RUNNING TALLY, eight tranches**

| outcome | count |
|---|---|
| fixed | 31 |
| already fixed on arrival | 17 |
| escalated as author decisions | 3 (L-V14, L-V18, L-V28) |
| retracted / partly retracted | 3 (L-V13, L-V50, L-V19 legs 1/3/4) |
| new entries opened | 1 (L-V64) |

**Still unworked:** L-V1, L-V2, L-V15, L-V17, L-V38–L-V49, L-V63 (the ≥9-site
skein-convention cluster, which deserves its own tranche).

---

## Tranche 9 — L-V63 dissected: **one** defect, not nine, and the ledger has it backwards

The entry flags "≥ 9 sites" using the HOMFLY form *"against the AGENTS.md §7a
canonical"*. Solved the operator-level question before touching anything, and
that framing inverts which sites are wrong.

### §7a is FORCED, and only at the Hecke level

Ask which `(a, z)` make `a·L₊ − a⁻¹·L₋ = z·L₀` hold as an **operator identity**
with `L₊ = σ`, `L₋ = σ⁻¹`, `L₀ = 1`, `σ² = (q−q⁻¹)σ + 1`. Evaluating on both
eigenvectors (`σ` has eigenvalues `q`, `−q⁻¹`) gives two equations with the
unique solution

```
a = 1,   z = q - 1/q
```

So §7a is not one convention among several — it is forced. **But it is forced
at the level of the Hecke generator.** Any `a ≠ 1` form is a statement about the
**normalised invariant**, a different object, and is not a §7a violation.

The ~9 sites writing `qL₊ − q⁻¹L₋ = (q^{1/2}−q^{-1/2})L₀` are the standard
Jones/HOMFLY relation for that invariant, and they agree with each other —
`strangelet-double-beta.md` and `skein-turing-machine.md` write the same thing
as `sL₀` with `s = q^{1/2}−q^{-1/2}` defined on the next line. **Two levels,
both correct.**

### The real defect: two sites mix the levels

Both write `qL₊ − q⁻¹L₋ = (q−q⁻¹)L₀` — Jones-level LHS, Hecke-level RHS,
i.e. `(a,z) = (q, q−q⁻¹)`, which is neither. At the proton `q₀` the two
right-hand sides differ by a factor **2.0027**, so it is not a renormalisation.

**FIXED — `glossary/glossary-q-bit-skein.md:8`.** The block states the relation
and uses it for nothing else, and its own next sentence says the resolution is
*"weighted by the Hecke eigenvalues"* — the operator level. Set to the §7a form.

### 🟡 ESCALATED — `appendix-surreals/q-collatz-conjecture.md:39`

**This is a defect in the argument, not the transcription. Do not "fix" it by
substituting `q^{1/2}−q^{-1/2}`.**

Running the HOMFLY skein chain `unknot → U₂ → Hopf → trefoil` at
`(a,z) = (q, q−q⁻¹)`:

```
P(U_2) = 1     P(Hopf) = 1     P(trefoil) = 1
```

— every link. That is the **`sl(1)` specialisation** `a = q^N` at `N = 1`, and
the invariant is **identically trivial**. (Contrast the `sl(2)`/Jones point
`(q², q−q⁻¹)`, which gives `P(trefoil) = (q⁶+q²−1)/q⁸`.)

**And the block's own conclusion needs exactly that point.** Dividing by `a`
gives `L₊ = a⁻²L₋ + (z/a)L₀`, and the block asserts
`J(L₊) = q⁻²J(L₋) + (1−q⁻²)J(L₀)` is a convex combination. Coefficient sums at
`q₀`:

| `(a, z)` | coeff sum |
|---|---|
| `(q, q−q⁻¹)` — as written | **1.0000000** |
| `(q, q^{1/2}−q^{-1/2})` | 0.9056978 |
| `(q², q−q⁻¹)` — Jones | 0.8284647 |

So the convexity is **real** and holds **only** at the specialisation that makes
the invariant trivial. Substituting the corpus-majority RHS breaks the convexity
the Collatz contraction argument rests on; keeping it leaves the argument
"non-expansive" on a quantity that is 1 for every link. **Neither branch is a
transcription fix** — this needs the author.

**RUNNING TALLY, nine tranches**

| outcome | count |
|---|---|
| fixed | 32 |
| already fixed on arrival | 17 |
| escalated as author decisions | 4 (L-V14, L-V18, L-V28, L-V63/q-collatz) |
| retracted / partly retracted | 4 (L-V13, L-V50, L-V19 legs, L-V63's 9-site framing) |
| new entries opened | 1 (L-V64) |

**Still unworked:** L-V1, L-V2, L-V15, L-V17, L-V38–L-V49.

---

## Tranche 10 — L-V38…L-V49, 2026-08-31

Nine fixed, one retracted, three escalated.

### 🛑 L-V38 RETRACTED — applying it would break the definition it flags

The entry calls the leading `0` in `𝓜 = {0, 2, 8, 20, 28, 50, 82, 126}` "magic-
number set drift". It is not drift; the two sets are different objects.

`𝓜` is labelled **"closed-shell counts"** and exists to feed
`m_≤(X) = largest magic ≤ X`, `n_out(X) = X − m_≤(X)`. Without `0 ∈ 𝓜`, `m_≤`
is **undefined for any nucleon count below 2** — and
`tm-heavy-atom-examples-table8-data.md` covers **hydrogen**. The leading `0` is
what makes `m_≤` total on ℕ.

`shell-transition-knot.md:2` uses `{2, 8, 20, 28, 50, 82, 126}` for *stability
pairs* — the physics magic numbers, where `0` would be wrong. Two sets, two
purposes, both correct. (The entry names 3 sites; there is a 4th,
`predicted-spectra/shell-construction-rules.md:34`, correct in the same way.)

### Fixed

| entry | what |
|---|---|
| **L-V42** | `"When $\|q\|=1$ is irrational"` — a modulus condition, not a number with an irrationality property. Now `q = e^{2πiθ}`, θ irrational. |
| **L-V41** | `\|R\| = ∅` for `R = 𝔽_p`. `\|R\|` is the value set; the trivial absolute value exists, so it is `{0,1}`, never empty. Restated as "no archimedean place". |
| **L-V40** | Editing residue — the excision is stated on **both** sides of the same display. Dropped the second. |
| **L-V45**a | `σᵢ ↔ σᵢ` is the identity map. The bar-involution is `σᵢ ↔ σᵢ⁻¹`, confirmed by the block's own next sentence. |
| **L-V46**a | `Plucker → Plücker`, `Mobius → Möbius` ×2. (The `AUDIT-REPORT.md` hits are Lean **filenames** — left alone.) |
| **L-V47** | bare `$SU_q(1,1)$` → `\mathrm{SU}_q(1,1)`, 3 sites (§7aa). |
| **L-V48** | "accordingly isomorphic" → "correspondingly". |
| **L-V49** | "transverses" → "traverses". |
| **L-V43** | `> **Superseded.**` banner → `authorNotes {kind: "deprecated"}` per §4d. |

**L-V43 note:** safe *here* only because the block is a `definition()`, which
extends `BlockBaseSchema`. On a `prose`/`table`/`equation`/`diagram` block the
field is **silently dropped** (§4d correction). Verified the `.ts` loads with 2
`authorNotes`.

### 🟡 Escalated — three, and one is a near-miss of my own

**L-V46b — I nearly fabricated a citation.** The dangling *"See Seiberg–Witten
for the explicit symplectic form"* has no `\cite{}`. I first "fixed" it with
`\cite{seibergwitten1994}` — **a key that does not exist**. The real ids are
`seiberg1994` and `seiberg-witten1994b`, both N=2 SUSY Yang–Mills papers on
monopole condensation and duality, neither about a symplectic form on `Λ²V` for
`SL(2)`. So the pointer is probably **internal** — but neither
`sw-period-residue-sum.md` nor `sw-classical-jet-exactness.md` mentions a
symplectic form either. Reverted; left dangling and flagged rather than
fabricated. **Check the key exists before writing a `\cite{}`.**

**L-V39 — two readings, and it is load-bearing under both.**
`shell-transition-knot.md:2,36` and `-interpretation.md:3` say `𝓑₃` has
"3 internal crossings" / "crossing number 3". The Borromean rings have crossing
number **6**, and `(σ₀σ₁⁻¹)³` has 6 letters — verified independently in tranche
6 (deleting a strand removes 4 of the 6). *But* 3 may be the intended quantity
under the wrong name: the interpretation block says *"the number of resonant
coupling channels equals the Borromean crossing number"*, and `𝓑₃` has exactly
**3 pairs** of components (6 = 3 pairs × 2). Under that reading the number is
right and only the name is wrong.

Load-bearing either way: the whole `N ≥ 3` threshold rests on it, and
`QOU.Braiding.stability_pairs_correct` is attached. Changing 3 → 6 moves the
threshold to `N = 6` and breaks the shell closures.

**L-V44 / L-V45b — the degree description is wrong, but the naming is a
convention.** `brings-surface-qou-intro.md:1` calls Bring's surface "the
`S₅`-symmetric **quartic-and-quadric** in `ℙ⁴`"; the curve is cut by
`p₁ = p₂ = p₃ = 0`, i.e. a quadric and a **cubic**. And
`c-from-color-flavor-swap.md:69` says "Bring's **quintic** surface". But the
corpus deliberately calls the genus-4 **curve** "Bring's surface" —
`chi-minus-six-chain.md:19`: *"The unique maximally symmetric genus-4 curve is
Bring's surface `Σ₄`"* — across **303** occurrences. Correcting the degree
without settling the curve/surface convention would make one block disagree
with its own chapter.

**RUNNING TALLY, ten tranches**

| outcome | count |
|---|---|
| fixed | 41 |
| already fixed on arrival | 17 |
| escalated as author decisions | 7 |
| retracted / partly retracted | 5 |
| new entries opened | 1 (L-V64) |

**L-V38 is the third entry that would have caused damage if applied literally**,
after L-V50 (a documented build break) and L-V63 (replacing the standard Jones
relation with an operator identity that fails for the normalised invariant).

**Still unworked:** L-V1, L-V2, L-V15, L-V17.

---

## Tranche 11 — the last four (L-V1, L-V2, L-V15, L-V17). **THE LEDGER IS DRAINED.**

Three of the four were already fixed. One was live and is now migrated.

### L-V1 — FIXED, and fixed *correctly*

`trefoil-operator-algebra.md` no longer asserts that `αβα` and `βαβ` both equal
a displayed off-diagonal matrix. It now reads: *"together with `β` it obeys the
**dihedral** relations `αβα = β` and `βαβ⁻¹ = α⁻¹`"* — which matches the
recomputation (`αβα = β`) **and** takes the structural point the ledger made:
`tr α = 1`, `tr β = 0`, so they are not conjugate and cannot be braid
generators. Calling them dihedral rather than braid relations is the right fix,
not a patch over the numbers.

### L-V2 — FIXED, and independently re-verified here

All 12 rows of `binding-knots-visual-inventory-table1-data.md` and both
`knot-particle-dictionary` tables now carry the corrected words. **Recomputed
every closure component count from the underlying permutation — 10/10 rows
verify:**

```
Unknot 0_1      trivial                  comps=1  expect 1  OK
Hopf L2a1       s0^2         in B_2      comps=2  expect 2  OK
Trefoil 3_1     s0^3         in B_2      comps=1  expect 1  OK
Cinquefoil 5_1  s0^5         in B_2      comps=1  expect 1  OK
Septafoil 7_1   s0^7         in B_2      comps=1  expect 1  OK
Fig-8 4_1       (s0 s1^-1)^2 in B_3      comps=1  expect 1  OK
T(2,9) 9_1      s0^9         in B_2      comps=1  expect 1  OK
T(3,4) 8_19     (s0 s1)^4    in B_3      comps=1  expect 1  OK
T(3,5) 10_124   (s0 s1)^5    in B_3      comps=1  expect 1  OK
Borromean 6^3_2 (s0 s1^-1)^3 in B_3      comps=3  expect 3  OK
```

Confirmed *correct*, not merely *changed*.

### L-V17 — FIXED by the convention-D migration, better than a patch

The vacuous "stability for `q > 1/φ²`" is gone. `q-game-of-life{,-proof,
-interpretation}.md` now state that `q_⋆ = 1/φ²` and `q_Φ ≈ 0.4656` are
**convention-C artifacts that do not exist under `z_D`**, and that the
well-definedness condition holds on `q ≠ 1` — which contains the substrate. The
threshold was not corrected; it was dissolved.

### L-V15 — LIVE, and now migrated C → D

Identified all three values exactly **before** changing any:

| operator | closed form | convention C (shown) | convention D |
|---|---|---|---|
| `σ₀`, `σ₁` | `z` | 0.4993203342 → `0.499` | 0.6126880371 → **0.613** |
| `L₊`, `L₋` | `z²` | 0.2493207961 → `0.249` | 0.3753866309 → **0.375** |
| `e⁻` | `z + (q−q⁻¹)z²` | 0.5514434143 → `0.551` | 0.6911664784 → **0.691** |

Three independent confirmations of the identification:

1. `notation-register-table3-data.md:17` states `z_D(q₀) =
   0.61268803714646525160`; computing `q³/(q²+1)` at the proton `q₀` gives
   `0.61268803714646524365` — **19 digits**.
2. `fivefold-sheets-golden-ratio.md:7` gives `P_{7,7} = z + (q−q⁻¹)z²` — the
   same closed form as the `e⁻` row.
3. `toffoli-lp-stability.md:38` records that *"`P_{7,7}(q₀) ≈ 0.5514` … was the
   convention-C diagonal"* — **same object, same number, already corrected in a
   sibling block**. This table is a straggler that sweep missed.

**Why substituting `z_D` is valid here, when AGENTS.md warns it usually is not.**
The warning (`q-game-of-life-proof.md:16`, `MarkovZFullBarCondition.lean`) is
about closed forms *derived through a C-specific route*. These three are not
that: `tr_M(σᵢ) = z` is the stabilisation axiom, `tr_M(σ₀σ₁) = z²` is the
Markov property on the top generator, and the `e⁻` form is the Hecke reduction
of `σ₀σ₁σ₀`. Structural identities in `z`; only `z`'s value changes.

Nothing regenerates the table — the `.ts` declares no `computation`/`witness`,
and the only producers matching these figures live under
`computations/_deprecated/`. Hand-maintained content, so hand-editing is the
correct route. Caption now names the convention and prints the three closed
forms so the column can be re-derived rather than trusted.

---

## FINAL TALLY — eleven tranches, ledger drained

| outcome | count |
|---|---|
| **fixed** | **42** |
| already fixed on arrival | 20 |
| escalated as author decisions | 7 |
| retracted / partly retracted | 5 |
| new entries opened | 1 (L-V64) |

**Open, awaiting the author** — L-V14, L-V18, L-V28, L-V39, L-V44/45b, L-V46b,
L-V63/q-collatz, plus the new L-V64.

**What this ledger turned out to be.** A good detector and an unreliable
diagnosis. Roughly a third of entries were simply stale, and of those still
live, **five were wrong about the defect itself** — three of them in a direction
that would have *damaged* the corpus if applied literally:

- **L-V50** — "define the missing `\pp` macro" is a documented fatal pdflatex break.
- **L-V38** — stripping the leading `0` from `𝓜` makes `m_≤` undefined below X = 2, and table 8 covers hydrogen.
- **L-V63** — "fix" the nine `q^{1/2}` sites and you replace the standard Jones relation with an operator identity that fails for the normalised invariant.

And three entries (**L-V27, L-V28, L-V30**) *understated* the defect once
actually computed.

**Standing advice for the next agent:** verify the finding, re-derive the fix
from scratch, and re-run the *class* grep rather than the entry's site list.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Drain note 2026-12-15

A 201-item content ledger; every fix is a content change, so it needs the owner. Left as is. (thread "Draw the nine paper figures".)


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math/content. Verdict: open; math or content, owned elsewhere or too large for this round; no card. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-20 render-class re-measure (render lane, session https://claude.ai/code/session_01Qmmkt4tjYwXRkDpmxdQaM7)
The five platform render checks (render-value-resolves, -value-outside-math, -tex-outside-math, -math-parses, -kind-label-once; cat-harness-tools PR 2676) report 0 render defects over all folio blocks after qou PRs 14915 and 16075, so the RENDER half of this ledger is clean. What remains is the math/content half (L-V14, L-V18, L-V28, L-V39, L-V44/45b, L-V46b, L-V63, L-V64), which needs the author. Not claimed.

## 2026-12-22 (backlog lane 3, https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)
Re-measured the eight author decisions on main 9676a20141. Already fixed there: L-V14, L-V18, L-V28 (meson word replaced), L-V46b and q-collatz (text gone), L-V44 (intro text gone). L-V39 (Borromean "crossing number 3"): owner card 09:17:58Z "Restate it honestly"; restated, PR to follow #16993. L-V45b ("Bring's quintic" in three blocks) and c_q = 9.12 / 83.2 (1.1097 contamination) fixed in the same PR. L-V64: the remaining 1.1099785955541805 in derived-mass-formula-light-isotopes-comparison is labelled CODATA-2018 there. Close this bean when that PR merges.

## 2026-12-22T10:58:56Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

PR #17180 open (issue #17179), checks clean, waiting for the owner's merge card.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

PR #17180 merged as 029e481fd3: the restatement and its Lean are on main. Done.
