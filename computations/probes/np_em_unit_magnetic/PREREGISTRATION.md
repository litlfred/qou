# Preregistration: the EM energy unit of m_n − m_p, and the sign of the magnetic term

Date 2026-12-03. Issue #11053. Beans `qou-tcl1`, `qou-tcl3`, `qou-mbfv`.
Committed before the probe exists.

## Question

Two EM energy units are on record: `α·m_π` (nucleus Coulomb, length `λ̄_π`, CAL-3, `coulomb_energy.py`)
and `α·m_N` (n − p, Compton criterion, PR #10923 §7). PR #10962 found the Coulomb pair term on the
shared cell gives `|EM(n−p)| ≈ 0.37 MeV`, short of the literature band 0.58–1.30 MeV, and named two
missing terms: strand self-energy (worked in #10974: `r = 1/2` gives −0.5505, outside the band) and
the **magnetic term**, whose charge-spin factor is also −1/3 (audit 2026-11-27-nucleon-split-scale-ratio).

## Fixed before computing

* **U (unit reduction).** A Coulomb energy is `α·ħc·κ·⟨1/r⟩`. Writing it as `α·m_X·κ·⟨λ̄_X/r⟩`
  for any mass `m_X` gives the same number. So `α·m_π` and `α·m_N` are one unit; the open quantity
  is the nucleon's `⟨λ̄_π/r⟩`, i.e. its length. Check: #10923's `U_C·⟨λ̄_N/r⟩` with the H-cell
  form factor equals the H-cell value to working precision.
* **Magnetic operator (standard QED contact term, a premise, not derived in the corpus):**
  `H_M = −(2πα/3) Σ_{a<b} Q_aQ_b (σ_a·σ_b) δ³(r_ab)/(m_a m_b)`, sign fixed by hydrogen
  (opposite charges, triplet above singlet). Coulomb: `H_C = +α Σ_{a<b} Q_aQ_b/r_ab`.

## Predictions

* **M1.** Charge-spin factors on the S = ½ nucleon (equal-mass strands, symmetric spatial state):
  Coulomb p 0, n −1/3; magnetic p 4/3, n 1; both n − p = −1/3 (reproduces the 2026-11-27 table).
* **M2 (sign, the headline).** `ΔE_C(n−p) < 0` and `ΔE_M(n−p) = +(2πα/9m²)⟨δ⟩ > 0` for every strand
  mass `m > 0` and every contact density `⟨δ⟩ > 0`. So the magnetic term **reduces** `|EM(n−p)|`
  and cannot supply the missing part. Expected to hold; will be stated as a Lean lemma.
* **M3.** H-cell at `c = q₀²` (owner ruling, unsigned holonomy; Conditional on `CellFibreSteps`):
  `ΔE_C(n−p) = −0.4558/q₀² ≈ −0.3700 MeV`.
* **M4 (magnitude arm, labelled reading).** Gaussian 0s density (single-particle rms radius = the
  H-cell `r_rms = √(3/5)·c·λ̄_π`), strand mass `m_N/3`: `ΔE_M/ΔE_C = −(λ̄_q/b)²/12` with
  `b = r_rms·√(2/3)`. Predicted ≈ −0.027, so `ΔE_M ≈ +0.010 MeV` and total ≈ −0.360 MeV.
  The Gaussian shape and `m_N/3` are readings; only the sign (M2) is claimed as structural.
* **M5.** No choice inside this class reaches the band: total stays above −0.37 MeV.

## Not done here

No unit, shape, or mass is chosen against data. No row is wired: the result does not land.
