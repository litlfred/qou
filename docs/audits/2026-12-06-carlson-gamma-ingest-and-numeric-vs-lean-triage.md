# 2026-12-06 Carlson/Hasse/Sondow/Artin gamma ingest, and numeric-vs-Lean triage

Issue: litlfred/qou#12493. Branch: `claude/project-thread-tr4z56`.

## Part (a): source ingest (light ingest, owner 2026-12-04)

Fifteen uploaded PDFs were given a `folio/references/<id>.json` entry (note carries an
`ACCESS` line, venue and page fields not verified offline are marked `UNVERIFIED`) and an
`ORDER` line in `folio/schema/references.ts`. No PDF or scan was copied into `library/`
(none is open-licence and none is the owner's own paper). arxiv.org and Crossref are
blocked, so DOIs were not resolved online.

| Upload | Reference id | Serves wanted item |
|---|---|---|
| Pólya, Gött. Nachr. 1920 (scan, pp. 1-10 read as images) | polya1920-ganze-ganzwertige-funktionen | Carlson-Pólya integer-valued entire functions; fn. 3 cites Carlson 1914 thesis and Arkiv Mat. 11 (1916) |
| Pólya-Szegő Band II | polya-szego1925-aufgaben-lehrsaetze-band2 | Carlson theorem, problems (OCR text) |
| De Micheli-Viano 1409.1145 | de-micheli-viano2014-pole-recovery | Carlson Theorem A, modern statement |
| Sorce 2309.16766 | sorce2023-intuitive-modular-flow | Carlson, Appendix A |
| Beauduin 2605.25400 | beauduin2026-indicator-diagram-maximal-type | Carlson-Dufresnoy-Pisot |
| Pérez-Marco 2001.04445 | perez-marco2020-definition-euler-gamma | Carlson Thm 3.10 applied to Gamma |
| Marichal-Zenaïdi 2022 | marichal-zenaidi2022-bohr-mollerup-generalization | Bohr-Mollerup generalisation |
| Artin, Gamma Function | artin1964-gamma-function | Artin/Bohr-Mollerup characterisation |
| Sondow 1994 Proc AMS | sondow1994-zeta-euler-transformation | Hasse-Sondow series |
| Jerby 1910.05754 | jerby2020-approximate-functional-equation-hasse-sondow | Hasse-Sondow, quotes Hasse 1930 |
| Sondow math/0401406 | sondow2005-faster-product-pi | Sondow products |
| Guillera-Sondow math/0506319 | guillera-sondow2008-double-integrals-lerch | Sondow / Lerch |
| Kanungo-Schettler 2410.07534 | kanungo-schettler2024-guillera-sondow-products | Sondow products |
| Waldschmidt 0908.4024 | waldschmidt2009-auxiliary-functions-transcendence | auxiliary-function context |
| David 2303.09318 | david2023-conservative-matrix-field | peripheral (not Carlson-specific) |

Still missing (not in the uploads): Carlson's 1914 Uppsala thesis and Arkiv Mat. 11 (1916) no. 21
(primary source for the theorem); Boas, *Entire Functions*, ch. 9; Titchmarsh, *Theory of Functions*,
sec. 5.81; Hasse 1930 (Math. Z. 32, the original global series for zeta, only seen quoted in Jerby).

Registry validation: `scripts/check-references-bib.ts` could not run (needs the platform clone from
`scripts/setup-folio-assistant.sh`). All 15 JSON files parse. The registry is **not machine-validated**.

## Part (b): numeric-vs-Lean disagreements

Literature first: these are internal-consistency questions, no external literature bears on them;
the corpus paths checked were `computations/`, the witnesses, the Lean files named below, and
`docs/audits/` (convention-D cascade).

### 1. all-nuclides-wedderburn-spectral-v2 (2.1e-3 vs 1e-28): the numeric side was wrong, in the producer

The producer's validation paths treated the intra-nucleon u-d mixed crossings with the p-n interface
offset `D_PN` (the colour-weighted convention, owner R3). Per `atom.py`, only inter-nucleon p-n
crossings use `D_PN`; intra-nucleon mixed crossings stay colour-blind (`-h/2`). The fast block product
and the brute/f64-NF product disagreed because they used different offsets for the intra crossings.
Fix (`computations/all_nuclides_wedderburn_spectral_v2.py`): a separate `qmix` code with `-h/2` for
intra-nucleon crossings. After the fix brute-vs-fast agree to 1e-50, blocks-vs-f64-NF to ~1e-15,
6/6 assertions pass, and the sweep counts (F=77, P=753, std=1337, parity 3558) equal the committed
witness. The witness was **not** regenerated: a container without `pyhecke_native` writes a weaker
environment block, so a refresh waits for the native build.

### 2. two-term-qed-isotope: the assertion is the defect, the numeric side is right

`two_term_neutron_mass_reduces_codata_residual` cites a Lean theorem that does not exist. The nearby
`NeutronHeavierSign.lean` (`twoTerm_neutron_lighter`, `twoTerm_flip_iff`) proves a sector-value sign
statement, not a CODATA-residual statement. Scope (a): the numeric result stands; the assertion's
source citation is phantom. Not changed here (ask-owner rule); proposed fix is to relabel it as a
documented numeric-only check or cite the real theorem.

### 3. per-irrep-pole helium-4 / tritium (18Z+21N+1 vs 16Z+20N+2, bean qou-g94g): not a Lean-vs-numeric sign error

`PerNucleonShiftContext` (`per_nucleon_shift_additive_linearity.lean`) is a conditional class whose
inputs (shift(1,1)=40, steps 18 and 21) are the C-era `markov_peel` empirical shifts
(`per_nucleon_shift_derivation.py`). The current witnesses (deuteron 46 vs 40, He-4 78 vs 79,
tritium 66 vs 61, neutron 18 vs 22, proton 18 vs 19) are convention-D and word-dependent, so the
linear law does not carry over. The Lean implication is correct but its premises are stale numerics,
so "sorry-free" does not make the 18/21/1 law derived. The 12Z+20N+14 form is a fit and is not used.
Open: re-derive the shift law on the convention-D word set (qou-g94g stays open).

### Not examined

chi-convention-audit, alpha_em, deltalambda extensivity, em-linking-upper-bound (remaining category 6).

## Hygiene

Nothing deleted. Nothing stored in `library/`. No fsh-guts moves were needed.
