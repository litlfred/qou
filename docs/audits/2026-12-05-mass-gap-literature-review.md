# Mass-gap literature review (library, references, uploads, qou-private)

Issue #12170. Scope tag: scope (a) throughout; no structural exclusions claimed.

## Literature first / prior art
Prior audits already cover most mass-relevant held papers; this review is gap-keyed and cites them rather than re-deriving:
`2026-08-04-gavrilik-mass-sum-rules-audit.md` (verdict: fitting, not derivation), `2026-12-04-electron-mass-origin.md` (Koide papers koide2005challenge, koide2018flasy, sumino2009family leave the absolute scale free), `2026-12-05-mass-accuracy-gap-status.md`, `2026-12-05-kashaev-value-carrier.md`, `2026-12-05-mass-tower-and-trace-formula-on-the-adeles.md`.
Search surfaces: library/INDEX.md (grep -a; 78 mass-ish hits), `scripts/library-question-scan.py` on 18 mass questions, folio/references, qou-private library (839 dirs) and uploads (135 PDFs, titles scanned).

## Review table
| Paper / cluster | Gap | What it gives | Verdict | Read depth | Already used | Next step |
|---|---|---|---|---|---|---|
| Koide 2005, 2018; Sumino 2009; Foot 1994; Rodejohann 2011 | m_e origin | Q=2/3 shape, family gauge reading | Fixes ratios at best, absolute scale free; delta=2/9 refuted in corpus | Koide/Sumino full; Foot/Rodejohann reference only, not read | Yes (electron-mass audit) | none; neutrino-Koide (T3) flagged only |
| Gavrilik hep-ph/0103325, Gresnigt 1607.01632 | baryon octet masses | q-deformed relation (17), q fitted in source | Fitting; one preregistered test run (below), negative | Relevant sections full | Yes (2026-08-04) | none |
| Chamseddine-Connes-Marcolli hep-th/0610241 | Yukawa / Higgs | Spectral action; Yukawas free, trace relation on sum m_f^2 | No closure: inputs free. T2 (trace relation vs corpus Hecke trace) flagged, no concrete test yet | Abstract + relevant sections | Partly | needs a corpus statement of the Yukawa trace first |
| Neumann-Zagier, Thurston, Kashaev, volume conjecture, Habiro/Bloch cluster (18 papers incl. 0803219, 1003.4808, 1203.2182, math-0603217, 2411.03801) | m_mu (Vol(4_1)), mass tower value carrier | Arithmetic and asymptotics of Vol; complex roots of unity | Zero mass/particle content (keyword counts ~0); cannot carry or close the 211 ppb gap; consistent with Kashaev value-carrier negative | Abstracts + keyword counts only, not full text | Yes | T4 (Habiro) flagged only |
| Gasser-Leutwyler / chiral PT / FLAG / Leutwyler 24.4+-1.5 | m_s/mhat | Comparison targets (FLAG ~27) | Comparison data only, not derivations | Targets only | Yes (qou-mk34) | none |
| Dirac operators on SU_q(2) (hearth upload), Kostant cubic Dirac | Dirac mass terms | Spectrum of q-Dirac | No mass-scale statement found; not read in full | Titles/abstract only | Partly | read fully if owner wants Dirac-mass gap pursued |
| CODATA/PDG/AME/Cottingham cluster | all | Comparison data | Not closure candidates | n/a | Yes | none |
| Xu-Zhao 2606.17728 | m_e/Higgs | not assessed beyond abstract | Unassessed | Abstract only | No | read if wanted |

Could not read: Foot 1994 and Rodejohann 2011 (reference-only, no text), Dirac-on-SU_q(2) and Xu-Zhao in full; the volume cluster was read at abstract+keyword depth only. No paper found that closes a mass gap.

## Preregistered test T1: Gavrilik/Gresnigt octet relation (17) at corpus q
Preregistration and probe: `computations/probes/mass_gap_lit_review/` (PREREGISTRATION.md committed before the run). Masses are comparison data only.
Result (relation residual, MeV): q=1: +26.22; q=q0: -54.04; q=q0^(1/3): -0.236; q=q0^(2/3): -26.95. Source-fit root q=1.03507.
Criterion was a factor 10 gain over q=1 and residual below 0.1 MeV. q0 itself is worse than q=1. q0^(1/3) improves 111x but misses 0.1 MeV, and the cube-root point was chosen post hoc by seeing the source's fitted root, so it fails the prereg and is not evidence. Verdict: scope (a) negative.

## Flagged tests (not run)
T2 CCM trace relation vs corpus Hecke trace; T3 Koide with neutrino masses; T4 Habiro ring structure of Vol(4_1). None has a derived corpus-side input yet.

## Follow-up reading (second pass)
- Dabrowski-Landi et al., Dirac operator on SU_q(2) (math/0411609, hearth upload, text-extracted, 14.5k words): the spectrum is isospectral to the classical SU(2) Dirac operator, i.e. independent of q. It therefore carries no q-dependent mass scale and cannot supply a mass term. Negative for the Dirac-mass gap.
- Kostant cubic Dirac cohomology (math/0208048, hearth upload): zero occurrences of "mass"; representation theory only. No bearing.
- Xu-Zhao 2606.17728 ("Mass probe of tetrahedral symmetry in atomic nuclei"): text withheld (reference only, library dir holds no sections). Topic is nuclear masses, so it concerns binding/shell gaps, not the particle mass gaps here; not readable, say so.
- Volume cluster re-checked at section level (full section text): 0803219 (Neumann-Zagier-type), 1203.2182, math-0604094, 2111.06645 contain no occurrence of mass, energy, particle, physical or scale; 2411.03801 and math-0603217 likewise 0. 1003.4808 (Dimofte-Gukov-Lenells-Zagier, "Exact results for perturbative Chern-Simons") has 11 hits, all generic quantization exposition (harmonic oscillator, brane quantization, "physical volume conjecture" n_hyp != 0), no mass relation. Section-level keyword reading, not line-by-line proof reading; a relation stated without those words would be missed.
- T2 (CCM trace relation, sum m_f^2 proportional to m_W^2): needs a corpus-side Yukawa/Dirac-mass matrix for fermions (a derived y_f set or a derived Higgs/W relation). The corpus has none (y_e is not defined; m_e is CAL-1). Any choice of y_f would be made against the target, so not run.
- T3 (Koide with neutrino masses): needs a corpus-derived neutrino mass triple. The corpus derives none; measured data give only splittings, so a Koide value would be fixed by a chosen absolute scale. Not run.
- T4 (Habiro structure of Vol(4_1)): needs a statement tying a Habiro-ring element to m_mu/m_e beyond Vol(4_1)/hbar_q^2; none exists. Not run.
