# Every version of the quark-mixing framing, the seesaw exponent and the kaon–pion pair (2027-01-02)

Thread "Derive the selected choices"; rows 24, 28 and 30 of the list of choices. Same treatment as
[the neutrino framing](2027-01-02-neutrino-framing-choice.md): no rule inside the model picks a version, so every version is shown.
Table: `computations/standard_model/every_version_quark_seesaw_kaon.py` and its witness. It is checked against the seven witnesses
that held single versions.

## Literature

- Quark mixing as the exponential of a generator: G. Dattoli and E. Di Palma, *The exponential parameterization of the quark mixing
  matrix*, arXiv:1301.5111. The Cabibbo structure is natural there, the sizes of the generator are parameters (read: abstract).
- Scanning every assignment instead of keeping a few: C. Cornella, D. Curtin, E. T. Neil and J. O. Thompson, *Mapping and Probing
  Froggatt-Nielsen Solutions to the Quark Flavor Puzzle*, arXiv:2306.08026. They list the whole space of charges up to 4, since only
  a handful is usually considered (read: abstract).
- q-integers in meson masses: A. M. Gavrilik, *Quantum algebras in phenomenological description of particle properties*,
  arXiv:hep-ph/0103325. Mass sum rules from quantum flavour algebras, with the value of q linked to the Cabibbo angle by argument
  (read: abstract).
- Corpus: `2026-12-25-f9-f10-discrete-bits-miss-audit.md`, `2026-12-26-neutrino-running-and-exponent.md`,
  `2027-01-01-selected-f2-f3-f10-attack.md`, `2026-12-12-n40-kaon-selection-backups.md`.

No source found derives any of the three.

## Quark mixing (row 28)

Each of the four steps can carry a power v^k, v = q^(1/2). Unitarity and determinant one hold for every choice of steps
(`F9F10SkewCayleyCKMAndBringA4PMNSAttack.f9_complex_tridiagonal_cayley_unitarity_and_su3`), so they remove nothing. With |k| ≤ 1
there are 31 versions, and 32 with the asymmetric Hecke step.

Nothing derives the factor on the 2-3 down step of the matrix built from quark masses either. It has three versions.

Where one version was kept because it matched:

- **"Bring-curve CKM closure"** showed two versions with a framed first down step, brought in after the unframed matrix had missed
  |V_us| by 13.6 standard deviations.
- **"q0-framed 4-loop QCD + two-stage CKM"** used the factor q0, which gives |V_ub| at +0.05σ. It was marked *Conditional* and said
  that the framing "discharges" the gap. The Lean theorem it names (`ribbon_framing_vub_strict_imag_and_leading_lift`) says only that
  the factor raises |V_ub|.
- The same row said that it uses no external quark masses. Its calculation uses the measured m_u, m_d and m_s. The version without
  them was in the witness and not on the page: with the factor q0 it gives |V_ub| = 0.00427, which is +6.0σ.
- **"Bring-curve CKM CP & Unitarity Triangle"** took |V_td/V_ts| from one version and |V_td|, |V_cb| from another.
- Six further rows (B-meson asymmetries, B mixing, rare B, rare kaon twice, hyperon decays) use one or two versions. They said
  `selected = none`; they now name the choice. Their label *External formula* is left as it is.

The version with c_u and a_d framed lies within 1.4σ of all six compared numbers and had never been listed. So the search for the
best match was not complete. This is not a reason to adopt it.

## Seesaw exponent (row 30)

`F2SeesawRungIndependence.rung_free_without_maximality` allows every even exponent from 0 to 14. The exponent 14 comes closest, and
with the running it gives m_3 = 0.0406 eV where 0.0501 is needed. The exponent 12 gives 0.776 eV. So all eight versions miss,
and the exclusion of the scale does not depend on the choice.

## Kaon–pion pair (row 24)

The pair (3, 4) was kept because it came closest among the fifteen pairs with 1 ≤ a < b ≤ 6. The rules "lowest channel [2]" and "highest
channel [6]" came after the scan and isolate it, and nothing requires them. The fifteen cores run from 1.418 to 5.775. The row
"Charged-meson strong core" has no other ingredient than the pair, so it is *Selected*, not *Conditional*.

## Tests worded too strongly

The rare-decay table on the falsifier page gave, as the threshold for excluding the model, a departure from the values of two versions.
Over the 32 versions the rate of B_s → μμ runs from 2.99 to 3.68 (10⁻⁹) against the 3.31 that was the threshold, and the ratio B_d/B_s
runs from 0.0220 to 0.0282 while the page called a value below 0.025 an exclusion. The page now says what excludes a version and what
would exclude the matrix. It also gave a K⁺ rate from the fourth of four other matrices, the one closest to the NA62 value; it now gives
the range of the four.

## What changes on the accuracy page

Two rows move from *Conditional* to *Selected* in the status file (the four-loop quark mixing row, the strong core of the kaon–pion
ratio) and one in the table (Bring-curve CKM closure). No predicted number moves. The number of choices stays the same, since both
choices were counted already.
