# Bost–Connes 1995 and the RH-route literature: intake and gap map (2026-12-04)

Owner request (Carl, 2026-12-04 12:37 PM ET, project thread "Ingest M_95_38 and apply to open gaps"):
ingest as useful, check all open derivation gaps and sibling threads. Sources: the Bost–Connes
preprint IHES/M/95/38 and the published Selecta scan (uploaded in the thread), and the 32 PDFs of
`litlfred/qou-private@80a37ade34bf` (`uploads/`).

Every new source is recorded as a **referenced** library entry (`library/<id>/`: `referenced.json`,
`licence.json`, `manifest.jsonld`, `candidates.json`). No source text is committed; `candidates.json`
holds short statements only for results QOU formalises or cites, each with its Lean link
(owner fair-use rule, 2026-12-04). PDFs stay in qou-private.

## Lean produced from this intake

All sorry-free, checked with `scripts/lean-verify.sh`.

- `MathlibExt/BostConnesHecke.lean` (this PR), namespace `QOU.MathlibExt.BostConnes`:
  `avgProj_mul_self` (μ_nμ_n* is an idempotent), `rho_mul` (relation (f) of Prop. 18 is
  multiplicative: ρ_n(γ)ρ_n(γ') = ρ_n(γ+γ')), `mapDomain_avgProj` and `mapDomain_rho`
  (Galois equivariance), `gibbsMoment_mul` (one prime's KMS moments are (1 − v)/(1 − v^{m+1}),
  the same rational function as the O_q(SU(2)) Haar moment at v = q²).
- PR #11417 (stacked on #11397): `QOU.Infra.NegativePolylog.distributionRelation`, the
  distribution relation Σ_{a=1}^{N−1} Li_{−k}(ζ^a) = (N^{k+1} − 1)(−1)^k B_{k+1}/(k+1) for every
  k, proved by the orthogonality behind relation (f). It discharges the named Prop that #11397
  left open, and adds `riemannZeta_neg_nat_from_roots_of_unity`.

## Sources and where each one lands

The left column is the reference id (`folio/references/<id>.json`). "Already in" means the
work was in the library or bibliography before this intake and is not duplicated.

**Bost–Connes and the algebraic RH map (thread "Restate RH inside QOU in Lean").**
`bost-connes1995` gives map step 7. Its relation (f) gave the general-k distribution relation
(#11417). Its partition function ζ(β) = Tr(e^{−βH}) enters only as a normaliser, so it says
nothing about the zeros; the RH thread was asked to state this in the speculations remark it owns
(`rem:rh-quantum-modular-continuation`, #11394). `kaneko-kurokawa-wakayama2002` is the q-analogue
of Euler's route to ζ(−k) through q-Bernoulli numbers: map step 5 (Carlitz q-Bernoulli), next
Lean target. `cherednik1998-qzeta` and `wakayama-yamasaki2005` construct q-zeta functions with
analytic continuation; they belong behind the transcendental boundary and are recorded only.

**Cocycles and period functions (map steps 2, 6; #11394 `QuantumModularCocycle`).**
`lewis-zagier2001`, `bruggeman-lewis-zagier2015`, `bruggeman-choie-diamantis2018`,
`bettin-conrey2013`, `zagier1991-utrecht-modular-forms`, `manin1973-periods` (reference list
only uploaded). The algebraic core usable in Lean: the period-polynomial relations
r|(1+S) = r|(1+U+U²) = 0 for integer weight (Eichler–Shimura–Manin), and the Lewis–Zagier
three-term equation ψ(z) = ψ(z+1) + (z+1)^{−2s} ψ(z/(z+1)) at integer s. Already in:
`zagier2010` (quantum modular forms), `zagier2001strange` (strange identity, map step 4),
`lawrence-zagier-1999`, `garoufalidis-zagier2023`, `garoufalidis-zagier-2024`.

**Habiro ring and F₁ (map step 6, I_n = ((q;q)_n)).** Already in: `habiro2004cyclotomic`
(and library `arxiv-math-0209324v1`), `garoufalidis-scholze-wheeler-zagier2024`
(`arxiv-2412.04241v2`), `wagner2025` (`arxiv-2510.04782v2`). New: `manin2009-cyclotomy-f1`,
which reads Habiro's ring as analytic functions over F₁; it matches
`QOU.FieldWithOneElement.ProjectiveCount` (#11284).

**Nahm sums and torus knots (Vol(4₁) thread, 5₂ sum rule, NahmBlochBridge, lepton words).**
`garoufalidis-zagier2018-nahm`: radial asymptotics of Nahm sums at roots of unity, the source for
the Nahm-sum side of `NahmBlochBridge.lean`. `bijaoui-et-al2020-fishburn`: Kontsevich–Zagier type
series for the torus knots T(2, 2t+1) and their congruences; relevant to the torus-knot lepton
words only as q-series facts, with no physics claim.

**The positivity wall and the scattering picture (map step 8; out of reach).**
`connes1999-trace-formula`, `connes-consani2020-weil-archimedean`,
`connes-consani-moscovici2023`, `suzuki2026-screw` (Weil quadratic form and positivity),
`lax-phillips1974-scattering`, `pavlov-faddeev1972`, `mayer1991-selberg`. These make precise the
gap recorded in the RH map: ζ is Eisenstein, so its zeros enter the PSL(2,Z) scattering matrix
ξ(2s−1)/ξ(2s) as resonances, not as eigenvalues; Mayer's transfer operator gives the Selberg
zeta function as a Fredholm determinant. None of this is formalised; no formal proof may use it
as an empirical or analytic input.

**Other open threads.** Nuclear binding, Coulomb c(A), the N-table, the mass tower, Racah,
q-ILP and 3D R, and the degree-five work have no direct input from these papers. The q-NS
positivity thread and the τ/Haar lead get one structural link: Bost–Connes Prop. 8 (a) shows that
each prime is a Gibbs factor whose moments are the O_q(SU(2)) Haar moments at v = p^{−β}
(`gibbsMoment_mul`), which is the KMS reading of the Haar modular property
`h(ab) = h(b ν(a))` already in `OqSU2HaarState.lean`.

## Duplicates in the upload

`znsl2505.pdf` and its two copies are byte-identical. `fulltext (5).pdf` is the JSTOR copy of
`0101270v1.pdf` (Lewis–Zagier). `caf-with-corr.pdf` is `1404.6718v1.pdf` with corrections.
`10.2977-prims-1145475444.pdf` is the published form of `0209324v1.pdf` (Habiro).
`Download (2).pdf` was modified, not added, in the upload commit.
