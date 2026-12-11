# The n–p splitting sign is one label bit (mass-tower sibling M6; U-ud, `qou-q6pp`, `qou-ha6c`)

Dec 5 2026. Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/NPSplittingSignOrientation.lean`
(commutative ring / ordered ring, no `ℝ`, no measured value, no `sorry`).
Probe: `computations/probes/np_sign_label_bit_probe.py` (exact sympy, its own Jimbo `Ř`).
**Nothing wired, nothing adopted.**

## Result

1. **Convention D fixes the line, not the flavour on it.** With the Jimbo `Ř`, only
   `K = diag(q, q⁻¹)` makes the partial quantum trace scalar (`OverStrandWeight.ptr_markov`,
   `ptr_other_not_scalar`). So the `K = q` line `e₁` is fixed. *Correction (Dec 5):* an earlier
   version of this audit said `K⁻¹` also works. It checked only the full two-strand trace, which
   does agree (probe), not the partial trace, which is not scalar. Which flavour sits on `e₁` is
   the dictionary `K = q^{2T³}` (`u` on `e₁`). The corpus states this in the `OverStrandWeight`
   reading, from an older over/under wording of `def:down-quark`. The current `def:down-quark`
   says only that `d` carries `T³ = −½` and that its crossings are positive. Call the flavour
   on `e₁` the **label bit `o`**. The corpus has `o = true` (`u`/`ν` on `K = q`). Prior work:
   `NeutronHeavierSign.lean` row R5 (`single_flip_swaps`) already shows that one label flip
   swaps p and n.
2. **Two derivations of `m_n − m_p`, one sign factor.** The Cartan-refined labelled trace
   (flavour-C1 note §3) gives `m_n − m_p = c·t·(w_d − w_u)` (`labelled_split_eq`). The
   convention-D pair mass with pivotal strand masses `μ_a = μ·w_a` gives `κ·μ·(w_d − w_u)`
   (`pairSkein_pivotal_split`). Same factor, so same sign for either label.
3. **The bit flips the sign and nothing averaged.** `o ↦ ¬o` negates `w_d − w_u`
   (`splitFactor_flip`). Nucleon and `Δ` sector-weight sums are unchanged
   (`nucleonWeightSum_flip`, `deltaWeightSum_flip`). So in this reading the n–p sign is
   independent of `Δ − N`. The earlier coupling of the two signs (`EnergyScaleOrientation`,
   #9767) belongs to the unrefined chart readings, not to this one.
4. **The bit is the crossing sign of the β⁻ vertex.** Corpus label: β⁻ needs the negative
   crossing (`betaMinusProj_neg_eq`, `betaMinusProj_pos_eq_zero`). Swapped label: β⁻ is the
   positive crossing's exchange `h·(E⊗F)`, and the negative one is killed
   (`betaMinus_swapped_pos`, `betaMinus_swapped_neg`).
5. **Sign on the γγ base.** For `1 < q ≤ 23/20` the `V³` weight-space trace
   `t = −P(q)/q⁶` is positive (`trace_pos_of_polyP`; `P(1) = −3`). Hence
   (`np_sign_gammaGamma`):

   > `m_n > m_p` ⟺ `d`/`e⁻` carry the `K = q` line ⟺ the β⁻ vertex is a positive crossing.

   The corpus label gives `m_n < m_p` (this is `fV3 < 0`, `epsFlavour_V3_neg`), and its β⁻
   vertex is a negative crossing. These are one fact, not two.

6. **The corpus's own β⁻ definition picks the sign.** `def:beta-decay-skein` inserts
   `T_{3,5} = (σ₁σ₂)⁵`, a positive braid, for β⁻. It carries the emitted electron
   `e⁻ = σ₀σ₁σ₀` (positive, `def:electron-knot`) as a factor. β⁺ is the mirror. So every
   crossing of the β⁻ vertex is positive, and by item 4 the label must be `o = false`
   (`positive_betaMinus_forces_swapped`). Then `m_n > m_p` (`np_pos_of_positive_betaMinus`).
   The corpus label `o = true` needs a negative-crossing β⁻ (`C2_neg`), so **it is
   inconsistent with `def:beta-decay-skein`**. The alternative fix, mirroring the β⁻
   definition, would make the emitted lepton the negative word `σ₀⁻¹σ₁⁻¹σ₀⁻¹`, which is the
   positron (`def:positron-knot`). That contradicts the electron definition. So the definitions
   alone, with no measured value, give `m_n > m_p`. One identification is used: the
   lepton–quark exchange crossing of `ChargedCurrentChiralitySelection` is one of the vertex's
   crossings. Changing the label is a core-definition change and needs the owner's tap.

## What this does to the open items

* **`qou-q6pp` (wrong-signed split).** The sign is not a defect of the trace. It is the label
  bit, and it is the same bit as the β⁻ crossing sign. It adds **no new bit**: it is a row of
  the isospin-order / C bit of `qou-pm7s` (S4: hypercharge sign = which isospin member is the
  neutrino; here, which member sits on `K = q`). The relative constant for this row is now
  derived: `sign(m_n − m_p) = −(label bit)` for `q > 1`.
* **U-ud (`μ_u, μ_d`).** In the pivotal strand-mass reading the pair is one scale `μ` and the
  bit: `μ_d = μ_u·w_d²`, so `μ_d/μ_u = q^{∓2}` (`strandMass_down_eq`). At the proton pin that
  is `q₀^{±2}` = 1.232 or 0.812. For comparison only, not used: the literature MS-bar ratio is
  about 2.2. So the ratio does **not** follow from the pivotal weight alone. The reading stays
  unadopted, and the scale `μ` stays open.
* **`qou-ha6c`.** Unchanged in substance: only `μ_d − μ_u` enters `m_n − m_p`. Its sign is
  now the label bit.

## What is not done

* Adopting the bit. Item 6 derives it from `def:beta-decay-skein` and `def:electron-knot`,
  not from data. Switching the corpus label (`ChargedCurrentChiralitySelection`'s
  `0 = u / ν`, `FlavourWeightSplit`'s `K = q` on `W_p`) is the owner's card.
* The size of the split. The scale `E` (or `μ`) is still the open lever (M4, `qou-mbfv`).

## Literature

* Jimbo 1986; Kassel, *Quantum Groups* §VII–VIII: the pivotal element `K` is tied to the
  coproduct (`S²(x) = K x K⁻¹`). The co-opposite Hopf structure has pivotal element `K⁻¹`, and
  it gives the same Markov trace on braid words up to strand reversal (checked above).
* Klein-Kreisler and Ruiz-Altaba (`library/arxiv-hep-ph-9612303v1`): q-isospin quark model. It
  postulates its mass operators, and its `m_u ≠ m_d` are coefficients. It does not fix the
  orientation.
* Library re-scan (`n-p sign`, `isospin orientation`, `pivotal`): no source derives the flavour
  label of the pivotal line.

## Row for the `qou-pm7s` sign-bit ledger (recorded, not adopted)

Applied under the standing rule on Dec 5 2026, matching the owner ruling of Dec 4 16:27Z
("Two bits, record both, adopt none"). No corpus label changes.

| Sign | Bean / PR | Flipped by | Relative constant (derived) | Corpus evidence |
|---|---|---|---|---|
| `m_n − m_p` on the γγ base | qou-q6pp, #11677 | isospin order (label of the `K = q` line); same bit as the β⁻ vertex crossing sign | `sign(m_n − m_p) = −(label)` for `1 < q ≤ 23/20`; `+` ⟺ `d`/`e⁻` on `K = q` ⟺ β⁻ is a positive crossing | `np_sign_gammaGamma`, `splitFactor_flip`, `betaMinus_swapped_pos/neg` |

When #11357 merges, this row goes into `docs/audits/2026-12-04-one-ordering-sign-bits.md`.

## Size of `m_n − m_p`: the two normalisations (Dec 5, comparison only)

The scored functional normalises by the whole space, `[2]³` (the Markov normalisation, which
makes the whole-space trace `z_D`). A particle's mass read as an expectation in its own sector
normalises instead by the sector, `dim W = 3`. On the γγ base the two differ by `[2]³/3`,
which is `8/3` at `q = 1` (front G recorded this ratio and did not use it).

| reading, unit = canonical U-1 `m_e/f/(1 − ħ²)` | `q = 1` (in `m_e`) | `q₀` (MeV) |
|---|---|---|
| whole-space `h·t/[2]³` (D1, PR #11668) | 3/4 | 0.3499 |
| sector expectation `h·t/3` | 2 | 0.9483 |
| production flavour cell `2U ln q` (#11311, #11327) | 2 | 0.9485 |

**Finding.** The production cell is the sector-normalised C1 functional with two substitutions:
`V³ ↦ 1` (because `t/3 = 0.998` at `q₀`) and the log chart `2 ln q` in place of `h`. The two agree
to 0.013 % at `q₀`. So the "count 2" of the cell is the K-jump `q − q⁻¹ ~ 2(q − 1)`, read per
nucleon state. It is not a separate count. The sector-normalised value is algebraic in `q`,
which makes it an exact replacement candidate for the transcendental `ln q` in the cell
(exactness strangler).

**What it does not do.** It does not close the size. In the sector reading, `m_n − m_p = 0.948`
MeV against 1.293 (×1.36 short), and then `Q_β = 0.437` MeV against 0.782. In D1 with the
sector normalisation, `Q_β = 0.948` MeV (+21 %, the known C9-H excess). These are the existing
cell numbers. The size gap is the strong unit, as in #11311. No normalisation is adopted.
Choosing one would change `def:sector-labelled-mass` and needs the owner's card.

## Size, with the model's own EM term (Dec 5, comparison only)

**Correction to the table above.** "×1.36 short" compares the strong cell with the whole measured
`m_n − m_p`. That treats the EM part as zero. The model has its own EM part, and it has the
opposite sign (neutron lighter from EM):

| EM row (recorded, not adopted) | EM(n−p), MeV | model total, MeV | strong part needed, MeV | strong cell short by |
|---|---|---|---|---|
| H-cell, arm A `c = 1` (np_em_shared_cell) | −0.456 | 0.492 | 1.749 | ×1.84 |
| H-cell, arm B `c³ = 3/2` | −0.398 | 0.550 | 1.691 | ×1.78 |
| own cloud, pair only (#11052) | −0.367 | 0.581 | 1.660 | ×1.75 |
| own cloud, total density (#11052) | −0.551 | 0.397 | 1.844 | ×1.94 |

The strong cell is the per-state value 0.948 MeV. The needed values are measured `m_n − m_p` minus
the EM row, so they are comparison numbers only. This matches the earlier strong-unit probe
(`computations/probes/np_strong_unit/`): every strong target needs a unit of at least 15 `m_e`, and
no derived unit is within 10 % of one. So the size gap is about ×1.8–1.9 in the strong part, not
×1.36.

**One consistency fact.** The per-state normalisation the owner tapped for
`def:sector-labelled-mass` (÷ `dim W_s`) is the same rule as criterion N of the EM probe
(`np_em_shared_cell/PREREGISTRATION.md`). Criterion N excluded the `[2]³` row because at `q = 1` it
does not give the classical pair sum. So the strong and EM parts of `m_n − m_p` now use one
normalisation: the expectation in the nucleon's own sector. Before the tap they used two.

**Not used.** The arm-A Coulomb split `ΔE_C(³He − ³H) = 0.9482` MeV is numerically close to the
strong cell (0.9483 to 0.9485 MeV). The EM length uses the measured pion mass (CAL-3), so this is a
coincidence between a measured scale and a model scale, not an identity. It is not used.

## Strong unit from the sector: a no-go (Dec 5, owner card "Strong unit from the sector")

**Question.** Can a reading inside the nucleon's own sector change the strong count, so that the
per-state value moves from 0.95 MeV toward the 1.66–1.84 MeV the strong part needs?

**Answer: no.** On `W_p` (one `d` strand), `V³` has determinant 1, eigenvalue 1 on the q-symmetric
line, and `λ, λ⁻¹` on the `(2,1)` block with `λ + λ⁻¹ = t − 1`. The exact identity

`t = tr_{W_p} V³ = 3 − h⁴ [3]_q`, cleared: `q⁶(3 − t) = (q² − 1)⁴ (q⁴ + q² + 1)`

gives `t ≤ 3`, so `|λ| = 1` and `Re λ = (t − 1)/2 = 1 − h⁴[3]/2`. Every spectral per-state reading
of `V³` (any mixture of the block projections) lies in `[1 − h⁴[3]/2, 1]`. At `q₀` the per-state
`m_n − m_p` with the canonical unit lies in `[0.9474, 0.9502]` MeV. Letting `n` and `p` sit in
different sector states widens this only to `[0.936, 0.962]` MeV. The sector fixes the classical
count at 2 (because `V³ = 1` on the sector at `q = 1`) and moves it only at fourth order in `h`.

So the strong-size gap is in the energy unit `U(q₀)`, as #11311 found. It is not in the sector
reading, and no per-state choice can close it. Lean: `QOU/Nuclear/NucleonSectorCountRigidity.lean`
(`polyP_add_three`, `three_sub_trace`, `trace_le_three`, `block_real_part_le_one`,
`trace_classical`; comm ring and ordered comm ring). Probe:
`computations/probes/np_sector_count_probe.py` (5/5).

## The EM length uses the pion mass: a calibration, not a gap (Dec 5)

The EM rows use `λ̄_π = ħc/m_π`. In the corpus `m_π` is CAL-3, one of the three named calibrations
(`docs/audits/2026-05-31-cal-3-equals-m-pi-empirical-corroboration.md`). That audit tested about 100
candidate formulas for `m_π` from `(m_e, q₀)` and found none. So removing the measured scale from
the EM length means deriving CAL-3, which is a separate open problem. It is not part of the n–p
size.

**Status of the size.** Open. The sign is derived. The strong count is fixed at 2 by the sector
(proved above). The size depends on the unit `U(q₀)` (electron-mass / E₀ thread) and on the EM
length (CAL-3). Nothing is adopted.

## Which normalisation the β reading must use (Dec 5, for the Q_β ladder thread)

**Result: conditionally derived. Per-state (÷ dim W = 3) is forced once a mass is a state on its
sector. The Markov ÷[2]³ is refuted as a sector state.**

1. Read a nucleon mass as a state on its sector algebra `End(W)`, `dim W = 3`: a functional that is
   linear, tracial (conjugation invariant) and unital (`φ(1_W) = 1`). Any such functional is
   `tr(·)/3` (`sector_state_eq`, from `CentreAveragingRing.tracial_state_eq`).
2. The Markov trace `Tr(K^{⊗3}·)/[2]³` restricted to the sector is tracial, because `K^{⊗3}` is the
   scalar `q` on `W`. It is not unital: it gives `1_W` the value `3q/[2]³`, which is `3/8` at `q = 1`
   (`markovRestriction_one_classical`). It is unital only if `5 = 0` in the ring
   (`markovRestriction_not_unital_classical`). So `3/8 = C(3,1)/2³` is the share of `W_p` in the
   maximally mixed 3-strand state, not a property of the nucleon.
3. The Markov normalisation is forced only by stabilisation, meaning invariance under Markov moves
   across strand number (M4 #11692 narrowed "[2]³ forced" to that case). `Q_β = m_n − m_p − m_e`
   compares two states at fixed `n = 3` and uses no stabilisation. So nothing forces `[2]³` here.

**What it rests on.** One premise: a mass is a state on the particle's sector. That is the owner's
per-state ruling for `def:sector-labelled-mass` (card 01:43Z Dec 5, PR #11699). This section does not
prove the premise. With it, the classical value becomes `R(0) = 2` (from 3/4), and the scored `Q_β`
at `q₀` becomes 0.948 MeV (+21 %, the known C9-H excess). This is reported, not chosen: the per-state
value overshoots, so the fit gives it no advantage. Nothing is wired. Lean:
`QOU/Nuclear/BetaReadingNormalisationForced.lean` (`sector_state_eq`, `markovRestriction_one`,
`markovRestriction_one_classical`, `markovRestriction_not_unital_classical`; comm ring).
