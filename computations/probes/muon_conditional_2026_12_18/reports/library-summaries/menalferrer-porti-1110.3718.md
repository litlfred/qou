# Menal-Ferrer, Porti — Higher-dimensional Reidemeister torsion invariants for cusped hyperbolic 3-manifolds

P. Menal-Ferrer, J. Porti, arXiv:1110.3718; J. Topology 7 (2014) (the journal reference is from literature.md; the extracted text did not show it). Source: https://arxiv.org/abs/1110.3718

> Fair-use research summary (2026-12-18). No full text reproduced. **PDF not saved:** downloads from arxiv.org, export.arxiv.org, msp.org and ddd.uab.cat were refused by the session proxy (HTTP 403). This summary was written from a text extraction of the arXiv PDF read through the web-fetch tool (first ~100 kB of text unless noted). Statements are paraphrased with the paper's own equation numbers; check them against the PDF before use in any QOU proof. (Read up to §7; no 4₁ formula was found in the extracted text.)

## Main statements
- **Definition (§4, Prop 4.1–4.2):** ρ_n = holonomy composed with V_n = Sym^{n−1}V₂.
  - Odd n = 2k+1: T_{2k+1}(M) = τ(M;ρ_{2k+1};{θ_i}) / τ(M;ρ_3;{θ_i}) ∈ ℂ*/±1.
  - Even n: the ratio is taken with ρ_2.
  - θ_i is a nontrivial cycle on each cusp torus. The ratio does not depend on these choices. Defined for n ≥ 4.
  - Cusped manifolds need not be ρ_n-acyclic; the homology bases fix this.
- **Main theorem:** lim_{k→∞} log|T_{2k+1}(M)|/(2k+1)² = −Vol(M)/(4π). The even case holds for suitable spin structures: log|T_n(M;η)| ~ −n²·Vol/(4π). **No error term is stated.**
- **Spectrum theorem:** for any N ≥ 4, {|T_{2k+1}(M)|}_{k≥N} determines the prime complex-length spectrum up to conjugation. It determines it fully when M has an orientation-reversing isometry, which 4₁ has.

## Relevance
This is the cusped asymptotic that covers 4₁ directly, with the same normalisation (divide by ρ_3 or ρ_2) as Goda and BDHP. The spectrum theorem means the exp-small tail carries exactly the 4₁ length spectrum. Any QOU correction built from ℓ_min is therefore torsion data, not a free parameter.
**Feeds:** A, N1. **Not held.** The QOU library holds Porti's survey arxiv-1511.00400v2, which discusses this result; cite the original.
