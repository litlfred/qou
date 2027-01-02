# The constant 2/(3π) in 1/α: six readings, no rule that picks one (2027-01-02)

Block: the leading-order clause of `def:em-coupling-form-b-additive`, which is
`def:em-coupling-bring-zero-mode`, and its reading `rem:photon-ir-zero-mode-bring`.
Lean: [`QOU/Electromagnetism/TwoOverThreePiRules.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/TwoOverThreePiRules.lean)
(new), built on [`ZeroModeReadingFree.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/ZeroModeReadingFree.lean) (main).
Follows [`2027-01-02-em-conjectures-drain.md`](2027-01-02-em-conjectures-drain.md).

This is a research note. It changes no page, number, label or definition. No measured value
enters any statement or proof. No reading is chosen here by how well it matches.

## Verdict

**No rule in the model picks the reading.** None of the four candidate rules selects the harmonic
1-forms over the other five readings without data: the Form B definition, the one-loop β
coefficient from the strand content, a₀ = 1/(4π), and the Reeb circle. Each one is proved in Lean
either to leave the count free, or to give a different number. The readings are proved free, and
every reading has a model under any premise P.

**The label is honest, and is too mild.** The number 2/(3π) was found by its numerical match
*before* any reading of it existed. Commit `a919646cae` (2026-05-03) adds it with "an additive form
emerged with a striking numerical match" (the text of `alpha-em-derivation-open-problems.md` at the
parent commit). Three readings followed, in this order:

1. Vol(S²)/(3·Vol(S³)). The factor 3 is not explained.
2. Harmonic 1-forms on Σ₄ × S¹. This was rejected because 9/(24π²) is "∼5.6× smaller than the
   required 2/(3π)" (author note in `em-coupling-bring-zero-mode.ts`).
3. Harmonic 1-forms on Σ₄. This one was kept.

So both the constant and its reading were chosen by the miss.

**The smallest missing premise.** One sentence would pick the reading: *"the infrared term of
1/α is the large-time heat trace of the real 1-form Laplacian of Bring's surface, divided by
its Gauss–Bonnet area, with coefficient 1"*. In the β language the same premise reads
S·L = 1 (`beta_oneForms_iff`). Nothing on main states it, and nothing on main implies it. The
model's own α, the normalised trace of `prop:em-coupling-projection`, gives the tree term and
nothing else. That is the reading `none`.

## 1. What is on main

- **Clause.** `em-coupling-form-b-additive.md`, §Leading order: "At order α⁰ Form B is the additive
  Bring zero-mode form, 1/α = q[9]_q[10]_q + 2/(3π) + O(α). The zero-mode reading is part of this
  choice: … one of six canonical zero-mode readings that give six different couplings".
- **The six readings.** They are listed in `rem:photon-ir-zero-mode-bring` ("Why it is a choice") and
  are the inductive type `Reading` in `ZeroModeReadingFree.lean`.
- **Where the selection is recorded:**
  - `choices.md` (selected-to-derived, 2027-01-01), the recorded clauses and the sweep list;
  - the last sentence of "Why it is a choice" in `rem:photon-ir-zero-mode-bring`;
  - the author note "Failed: harmonic 1-form zero-mode on M_Bring × S¹" in
    `folio/meqou-empirics/predicted-spectra/em-coupling-bring-zero-mode.ts`;
  - `2027-01-02-em-conjectures-drain.md` §1, "How the reading was reached".
- **Producers.** The 1/α rows of the page are computed by
  `computations/master_atlas_jacobian_80dps.py`, in `_alpha_em_inv_form_b_at` and
  `_alpha_em_inv_form_c_bloch_b3_at`. The zero mode is hard-coded there as `mpf(8)/(mpf(12)*mp.pi)`,
  and the file writes `master-atlas-80dps.witness.json`. The companion ladder is
  `computations/alpha_em_schwinger_ladder_probe.py` (the same hard-coded term). The leading-order
  table comes from `computations/alpha_em_form_ladder_probe.py`
  (`alpha-em-form-ladder.witness.json`).

## 2. The six readings

All six are evaluated at the proton pin q₀ = 1.1099785827513808…, the same pin as the page, at
80 digits. The only change between rows is the constant z = n/(12π), where n is the count at
genus 4. The rest is main's Form B and Form C cubics, unchanged. The reference is CODATA 2022,
137.035999177(21), read from `qou_substrate.codata`.

The σ_pred column is propagated from q₀ with σ_q = 9.21 × 10⁻¹³. This is the σ of main's witness,
divided by |∂(1/α)/∂q|. It is 7.77 × 10⁻¹⁰ in every row, because z does not depend on q. "Pull" is
(value − CODATA)/σ_exp.

Main's two row values are reproduced exactly: 137.035999126951 for Form B and 137.035999173696
for Form C.

| Reading | Count n (g = 4) | z | 1/α, Form C | rel. | pull (σ_exp) | 1/α, Form B | pull (σ_exp) |
|---|---|---|---|---|---|---|---|
| none (tree only) | 0 | 0 | 136.823793488 | −1.55 × 10⁻³ | −1.01 × 10⁷ | 136.823793441 | −1.01 × 10⁷ |
| harmonic functions b₀ | 1 | 1/(12π) | 136.850319199 | −1.36 × 10⁻³ | −8.84 × 10⁶ | 136.850319152 | −8.84 × 10⁶ |
| **harmonic 1-forms b₁ = 2g (main)** | 8 | 2/(3π) | **137.035999174** | −2.4 × 10⁻¹¹ | **−0.157** | 137.035999127 | −2.38 |
| holomorphic differentials g | 4 | 1/(3π) | 136.929896331 | −7.74 × 10⁻⁴ | −5.05 × 10⁶ | 136.929896284 | −5.05 × 10⁶ |
| all harmonic forms 2g + 2 | 10 | 5/(6π) | 137.089050596 | +3.87 × 10⁻⁴ | +2.53 × 10⁶ | 137.089050549 | +2.53 × 10⁶ |
| Euler χ = 2 − 2g | −6 | −1/(2π) | 136.664639226 | −2.71 × 10⁻³ | −1.77 × 10⁷ | 136.664639179 | −1.77 × 10⁷ |

Leading order alone (1/α = T + z, with no O(α) terms) gives 136.823208854 (none), 136.849734677,
137.035415444 (main: −4.26 × 10⁻⁶), 136.929312149, 137.088467092 and 136.664053910.

Three other readings come from the rules of §4. None of them is on the page:

| Reading | 1/α, Form C | rel. |
|---|---|---|
| Σ₄ × S¹, 1-forms, 9/(24π²) | 136.861788770 | −1.27 × 10⁻³ |
| Reeb bundle with Euler class ≠ 0, 8/(24π²) | 136.857567072 | −1.30 × 10⁻³ |
| β route, S = 8, L = 1: 16/(3π) | 138.521439051 | +1.08 × 10⁻² |

One reading sits within 1σ. It is the one that was kept, and it was kept after the comparison.
The others miss by 10⁶ to 10⁷ σ. This is the pattern of a selection against the target.

## 3. Literature checked

Held library (`library/`, 1117 entries), searched for "vacuum polari", "Uehling" and 3π in
`sections/`:

- **CODATA 2010** (`arxiv-1203.5425v1`, p. 10, eqs. (45)–(48)). The Uehling part of the
  hydrogen level shift is E_VP = (α/π)(Zα)⁴/n³ · H(Zα) m_e c², with V₄₀ = −4/15 δ_ℓ0,
  V₅₀ = 5π/48 δ_ℓ0 and V₆₁ = −2/15 δ_ℓ0. None of these coefficients is 2/(3π).
- **The QCD running coupling** (`arxiv-1604.08082v5`, §2). In QED, only the vacuum-polarisation
  graphs (Serber–Uehling first) make the coupling depend on Q². The review is qualitative and
  gives no coefficient.
- **Corpus notes on point.** `2026-12-29-charged-strand-response.md` asked whether a charged strand
  gives the constant 2/(3π), and found that it does not. `2027-01-02-all-strands-one-photon-loop.md`
  found that 2/(3π) is the one-loop coefficient of one Dirac fermion of unit charge, and that all
  charged fermions give 8 · 2/(3π). `2027-01-02-what-one-over-alpha-consists-of.md` §6 names the
  running as a premise of N64, with the length of the bare part missing.

Standard QED facts. They are cited from memory with section locators, and the books were not
re-read for this note:

- **One-loop β function and running.** β(e) = e³/(12π²) for one Dirac fermion of unit charge
  (Peskin and Schroeder, *An Introduction to QFT*, 1995, §12.2; Gell-Mann and Low, Phys. Rev. 95
  (1954) 1300). Equivalently, with b = (4/3) Σ Q²:

  μ dα/dμ = (2/(3π)) α², so α⁻¹(μ) = α⁻¹(μ₀) − (2/(3π)) Σ Q² ln(μ/μ₀).

  **This is the QED 2/(3π), and it multiplies a logarithm.** It becomes a constant only at a
  chosen ratio of scales, ln(μ/μ₀) = 1/ΣQ².
- **Vacuum polarisation at one loop.** Π₂(q²) = −(2α/π) ∫₀¹ x(1−x) ln(…) dx (Peskin and
  Schroeder §7.5). Because ∫ x(1−x) dx = 1/6, the leading log is (α/(3π)) ln(Q²/m²), which is
  (2α/(3π)) ln(Q/m). The constant beside the log in the on-shell scheme is −5/3 in the same
  units, so the finite part is not 2/(3π).
- **Uehling potential.** δV(r) = −(Zα/r)(2α/(3π)) ∫₁^∞ e^(−2mrt)(1 + 1/(2t²)) √(t² − 1)/t² dt
  (E. A. Uehling, Phys. Rev. 48 (1935) 55; R. Serber, Phys. Rev. 48 (1935) 49). The prefactor is
  2α/(3π), again the one-loop coefficient in front of an integral over scales.
- **Schwinger term.** a_e = α/(2π) (J. Schwinger, Phys. Rev. 73 (1948) 416). The coefficient is
  1/(2π), so this term has a different number.

**Conclusion.** In QED, 2/(3π) is always the coefficient of a logarithm of a ratio of scales, for
one unit-charge Dirac fermion. It is never an additive constant of α⁻¹ at zero momentum. The
page's 2/(3π) is a constant, and its identification b₁/Area is not in the literature checked.
The shared number is so far a coincidence of two numbers: 8 = b₁, and 8 = Σ Q² over three
generations (see §4b).

## 4. The four candidate rules

### (a) The Form B definition itself

The definition writes b₁(Bring)/Area(Bring), so it states the reading. It does not derive it.
Nothing else in Form B or Form C fixes z:

- `formBC_constant_of_coupling`: in α(T + z + αH(1 − h²α) + cα²) = 1, the coupling fixes z,
  over any commutative ring;
- `formBC_reading_free`: in characteristic 0, two readings give two couplings. This holds for
  every T, H, h and c, so for Form B (c = 0) and for Form C (c = c₂).

**Verdict: the rule is circular.**

### (b) The one-loop β coefficient from the strand content

Write the QED constant as z = bL/(2π) with b = (4/3)S. Clearing the fractions gives z·2p = bL
and 3b = 4S.

- `beta_density_iff`: z is the density of reading r iff 8SL = count r 4.
- `beta_oneForms_iff`: the main reading holds iff 8(SL − 1) = 0.
- `beta_readings_differ`: different readings need different values of L.
- `beta_every_reading`: with S = 8, every reading is reached by the one L with 64L = count r 4.

S = 8 is the charged content of three generations, Dirac fermions with colours counted:
3·1 + 9·(4/9) + 9·(1/9) = 8. It comes from S0–S2 (`2027-01-02-all-strands-one-photon-loop.md`,
Lean `one_generation`). L is the logarithm of the ratio of the bare scale to the readout scale.
The corpus says that scale is missing (`2027-01-02-what-one-over-alpha-consists-of.md` §6).

So the β coefficient does not pick a reading. It turns the choice of reading into the choice of
L. The β rule with L = 1 gives 16/(3π), not 2/(3π). **Verdict: the rule does not pick.**

### (c) a₀ = 1/(4π)

- `a0_density_iff`: if a₀·4p = 1, then z is the density of r iff z(g − 1) = a₀ · count r g.
- `a0_density_four`: at genus 4, 3z = a₀ · count r 4.

a₀ multiplies all six readings alike. It is the 4π of Gauss–Bonnet, and it fixes the
normalisation, not the count. **Verdict: the rule does not pick.**

### (d) The Reeb circle

- `bundle_surface_agree`: a density over a circle bundle with fibre length 2p matches a density
  over the base only if the bundle count is 2p times the base count.
- `reeb_trivial_agree`: for the product, b₁ = 9, and a match needs 16p = 9 (this repeats
  `surface_product_agree`).
- `reeb_nontrivial_agree`: for a bundle with non-zero Euler class, b₁ = 2g = 8, and a match needs
  8(2p − 1) = 0.

`prop:harmonic-forms-weight-zero` makes every q-harmonic form Reeb-invariant. That is a condition
on the weight, not on the degree, so after descent to the base all six readings remain. So the
Reeb circle gives other numbers, 9/(24π²) and 8/(24π²), and otherwise reduces to the surface.
**Verdict: the rule does not pick.**

### Free over any premise

- `reading_model`: each reading has a coupling, together with any true proposition P.
- `reading_free_over`: whatever P holds, two different readings give different couplings.

The axioms S0–S2 (`SMModel`, `sm_model` in `QOU/StandardModel/EWChoicesOverSMModel.lean`) take no
zero-mode count. So the instantiation is `reading_free_over (SMModel s k) (sm_model s hs hf hk) …`.
That instantiation is **not compiled here**. Importing `EWChoicesOverSMModel` needs the QOU
StandardModel build closure, and that closure does not fit this session's disk. It is one line
for the next agent who has the QOU cache.

## 5. Lean

[`TwoOverThreePiRules.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/TwoOverThreePiRules.lean)
is registered in `QOU.lean` and imports `ZeroModeReadingFree`, which uses Mathlib only.

- **Build.** Compiled with `lean` v4.35.0 directly, against the Mathlib oleans of
  `cat/folio-assistant-sci/lake-cache/mathlib-v4-35-0` (import closure only, with `.ir` and
  `.ir.sig`). Both files compile with no errors and no warnings.
- **Axioms.** `#print axioms` gives `propext` and `Quot.sound` on all twelve theorems.
  `beta_readings_differ` and `reading_model` also use `Classical.choice`, which comes from Mathlib
  (`Int.cast_injective`, `IsUnit.unit`).
- **Rules.** The file has no `sorry`, no new axiom, no `classical`, no `Matrix`, no `LinearMap`, no
  fraction and no measured value. π is the ring element `p`.

## 6. Page text that would change (proposal only; nothing is changed here)

1. **`def:em-coupling-bring-zero-mode`, "What is chosen" (i).** After "…so the tree formula does not
   fix the added term;", add: "the constant $2/(3\pi)$ was found first, by its numerical match, and
   the $1$-form reading was chosen afterwards. None of the rules of the model picks it: the Form B
   definition, the one-loop coefficient of the charged strands, $a_0 = 1/(4\pi)$ and the Reeb circle
   each leave the count free or give another number (Lean `TwoOverThreePiRules`)."
2. **`def:em-coupling-bring-zero-mode`, "Comparison with measurement".** Add the six-row table of §2,
   with 1/α and pull for each reading, under the heading "Every reading".
3. **`rem:photon-ir-zero-mode-bring`, "Why it is a choice".** Add: "In QED, $2/(3\pi)$ is the
   coefficient of $\ln(\mu/\mu_0)$ in $1/\alpha$ for one Dirac fermion of unit charge
   \cite{peskin-schroeder}; it becomes a constant only at a chosen ratio of scales."
4. **Accuracy rows "Fine-structure α⁻¹ (Form C)" and "(Schwinger Form B)".** Add to the choices
   list: "the zero-mode reading (harmonic 1-forms), picked by its match from six". The state stays
   Selected; no number changes under options B and C of §7.

## 7. Card options (recommended first)

Carl's ruling is that a less accurate derived route outranks a fitted one.

- **A (recommended). Show the tree readout as the model's value and list every reading.** The
  derived readout of the model's α, the normalised trace with no added term, is 136.8232089 at
  tree level and 136.8237935 with main's Form C loop terms. Both are −1.55 × 10⁻³. It becomes the headline. The 2/(3π) rows stay beside it, labelled "chosen by
  its match, one of six", and all six readings are shown. This is the same shape as the
  charm–bottom card ("Show the P2 arms, list every rung").
- **B. Keep 2/(3π) as the headline and list every reading.** The Form B and Form C rows are
  unchanged. The clause is relabelled "picked by its match", the six-row table is added, and
  text items 1–4 of §6 are added.
- **C. Keep the rows, name the premise.** Add the one-sentence heat-trace premise of the verdict
  as a named choice, so that the reading is the consequence of a stated premise, and state how it
  was found. The numbers are unchanged, and the register count goes up by one.
