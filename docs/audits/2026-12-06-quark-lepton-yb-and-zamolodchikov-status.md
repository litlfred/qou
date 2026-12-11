# Yang–Baxter on the remaining quark and lepton words; Zamolodchikov (tetrahedron) status (2026-12-06)

Follow-up to `2026-12-06-yang-baxter-on-the-corpus-words.md` and the S5 audit. Scope (a); nothing wired; no probe run (a reading and status result, said plainly).

## Literature and corpus first
Corpus words read: `2026-12-05-borromean-vs-positive-quark-crossings.md` (positron = σ₀σ₁σ₀ with dual weights; Route A makes the antiparticle a weight dual, word unchanged; pion σ₀² with weights (u,d̄); proton Borromean B₃ = (σ₀σ₁⁻¹)³), `2026-11-20-up-quark-electron-knot-clash.md` (ruling: a quark is an unknot strand of a pure B₃ braid), `2026-11-27-nucleon-down-quark-strand.md` (a lone quark letter σᵢ^{±1} is not γγ-produced; γγ core V³), and the `qbeta_delta_candidate_census_probe.py` definition of `nuc11_interleaved`. Library, 3D consistency: arXiv 0801.0129 (Bazhanov–Mangazeev–Sergeev, "Quantum geometry of 3-dimensional lattices", solutions of the tetrahedron equation) and 0706.3077 (Faddeev–Volkov model, star–triangle). Only the abstracts/first pages were read.

## Quark and lepton words: nothing new for Yang–Baxter
- **Positron / antiproton / antineutral antiparticles:** by Route A the word is unchanged and only the weights flip, so the Yang–Baxter row is the same as the electron's (pure σ₀σ₁σ₀ = half-twist Δ, 2-block trace 0) and the Borromean's. If instead the crossings are reversed (`def:antiparticle` as written), the word σ₀⁻¹σ₁⁻¹σ₀⁻¹ is Δ⁻¹, still a pure braid-relation word. Either way no new row.
- **Pion σ₀² and any quark pair:** B₂, YB vacuous (as Hopf).
- **A lone quark letter σᵢ^{±1} and the unknot strand:** one generator, YB vacuous.
- **Nucleon `nuc11_interleaved`:** a Hecke-algebra element (9-crossing core + two σ₀ gluon crossings with typed shifts uu→0, ud→−h/2, dd→−h), written in normal-form coefficients. It is not a braid word, so the braid relation constrains it only through the normal-form reduction; there is no σᵢσᵢ₊₁σᵢ factor to read off. The generator assignment of the typed crossings is itself not fixed by the corpus (`nuc11_constructed` enumerates 8 assignments), so a YB table row would be choosing one.
- Other lepton words (muon, tau, neutrinos): no single list of corpus braid words was found; none tabulated.
**Reading:** the YB content of the particle spectrum is carried by exactly two word types, Δ (electron/positron) and the mixed-sign cube (σ₀σ₁⁻¹)³ (Borromean), plus the vacuous B₂ words.

## Zamolodchikov / tetrahedron equation: not run, and why
The tetrahedron equation is the 3D analogue of Yang–Baxter and needs a braided monoidal 2-category (or a 3D-consistent lattice model), not a braided monoidal category. The corpus has no 2-category structure on the braid side, so there is no relation on any corpus word to test. The library holds two relevant sources (0801.0129 constructs solutions from 3D circular lattices; 0706.3077 is a 2D star–triangle model) but a link to the corpus Hecke/braid data would be a new construction, not a check. **Not derived, not tested.**

## Multi-strand binding engine test: not run
The binding engine acts on typed Hecke elements (see the nucleon note); a preregistered test needs a definite quantity. The closest preregistered one (Part O of the S5 audit) used the closed-form Markov value and was negative. A multi-strand run would first need an owner or coordinator call on which of the 8 generator assignments (and which engine entry point, `pyhecke.atom.build_atom_nf_exact`) to use. Not started.
