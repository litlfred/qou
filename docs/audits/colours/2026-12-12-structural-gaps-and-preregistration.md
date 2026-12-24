# Structural gaps between the corpus and a molecular colour (preregistration)

Status: preregistered 2026-12-12 before any run. Scope-(a) throughout. No value here is wired to a scorecard.

## Ranked structural gaps (my reading of main at e59b02596; sibling branches not re-read)

| # | Missing object | Blocks | Nearest corpus piece | To close | Cost | Owner thread |
|---|---|---|---|---|---|---|
| 1 | Electronic-state ladder with term symbols (Lambda, S, g/u) and a many-electron level structure beyond one bond | ALL colours except the single carbonyl row | Jucys-Murphy gaps (carbonyl row); Rydberg Form C (atomic only) | a Conditional class assigning symmetry labels to JM levels | high | electronic-transitions |
| 2 | Transition operator and selection rules (allowed vs forbidden, g<->u, Delta Lambda) | all intensity and "which band is visible" claims | none found | preregistered search for a label object (Attack B below) | medium | this thread, then electronic-transitions |
| 3 | Stiffness or force-constant rule k with a unit | absolute vibrational structure; vibronic band shapes | kappa readings (Coulomb, Kron) fail 50-98% | not mine | high | diatomic |
| 4 | Line-intensity and band-shape rule (Franck-Condon, oscillator strength) | colour saturation and hue shift, not band position | none found | needs 1 and 3 first | high | later |
| 5 | Excitation-to-colour map via the spectrum (absorbed band to perceived colour) | ALL colours, as a reading step | none in the corpus | Attack A below; pure colour science, no QOU content | low | this thread |
| 6 | Unit chain to nm with one entry of Reading R-C | ALL numeric rows | carbonyl 297.1 nm chain; hydrogen probe | check that E -> lambda = hc/E uses only calibrated inputs | low | shared |

Gaps 1, 2, 5 block all molecular colours. 3, 4 block only some (vibronic detail, saturation).

## Attack A: excitation-to-colour map (gap 5, 6)
Prediction, written first: for a visible absorption band centre lambda_abs, the perceived colour is the complement on the standard colour wheel. Held-out test set, band centres typed from memory and NOT yet sourced: I2 vapour (about 520 nm, violet), Br2 (about 415 nm, red-brown), Cl2 (about 330 nm, pale yellow-green), NO2 (about 400 nm, brown). Pass: all four colour classes correct. Falsifier: any wrong class. This tests the map only; band positions come from the colours thread, never fitted here. Sourcing against NIST/Herzberg is a precondition to counting the result.

## Attack B: symmetry labels on the JM ladder (gap 2)
Preregistered corpus search (docs, content, computations, library, beans) for any object assigning g/u, sigma/pi or term-symbol labels to Jucys-Murphy levels or Reeb-lattice states. Prediction: none exists. Falsifier: one exists. A confirmed absence is recorded as a gap, scope-(a) (absence of search hits, not a proved impossibility), and the missing object is named for the electronic-transitions thread.

## Coordination
Electronic-transitions thread owns gap 1 and band positions; diatomic owns gap 3. Reading R-C must enter once.

## Results (2026-12-12, first run; band centres unsourced)
**Attack B (symmetry labels): prediction held, scope-(a).** Searched folio, docs and computations for term symbols, g/u or gerade/ungerade, Sigma_g, Franck-Condon, oscillator strength, and complementary or perceived colour. Hits for g/u and Sigma_g are genus (Sigma_g surface) and unrelated; there is no gerade or ungerade, no Franck-Condon, no oscillator strength, and only one file with "term symbol" (computations/per_irrep_pole_atom.py, not molecular, not checked in depth). No object labels Jucys-Murphy levels by molecular symmetry. Absence of search hits, not a proof.
**Naming collision found.** "Colour" in predicted-spectra/q-chromaticity.md and color-confinement-observation.md is the QCD colour space (three S3 subgroups, skein negativity), not the visible colour of a molecule. Nothing in the corpus maps an absorbed band to a perceived colour, so gap 5 is genuinely open and any "colour" grep returns QCD hits.
**Attack A (colour map): falsifier fired, 2 of 4.** The script output (not my first reading) gives I2 520 nm -> magenta-violet (observed violet, pass); Cl2 330 nm is UV so only the violet tail applies (pale yellow-green, pass, weak); Br2 415 nm -> yellow-green (observed red-brown, FAIL); NO2 400 nm -> yellow-green (observed brown, FAIL). An earlier version of this paragraph said 4 of 4 and wrote yellow-orange for the 380-450 nm bin; that was wrong, the table I wrote first says yellow-green. The misses are the coarse bin: Br2 and NO2 absorb broadly across 400-500 nm, so a single band centre is too crude. This is colour science, not QOU, and the band centres are unsourced memory. Lesson recorded: a band-centre-only map is insufficient; the map needs the band width, which is gap 4.
