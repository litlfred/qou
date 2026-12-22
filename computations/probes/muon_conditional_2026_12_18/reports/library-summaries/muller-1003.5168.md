# Müller — The asymptotics of the Ray–Singer analytic torsion of hyperbolic 3-manifolds

Werner Müller, arXiv:1003.5168. In *Metric and Differential Geometry* (Cheeger Festschrift), Progr. Math. 297, Birkhäuser 2012, DOI 10.1007/978-3-0348-0257-4_11 (the DOI comes from a search hit, which agrees with literature.md). Source: https://arxiv.org/abs/1003.5168

> Fair-use research summary (2026-12-18). No full text reproduced. **PDF not saved:** downloads from arxiv.org, export.arxiv.org, msp.org and ddd.uab.cat were refused by the session proxy (HTTP 403). This summary was written from a text extraction of the arXiv PDF read through the web-fetch tool (first ~100 kB of text unless noted). Statements are paraphrased with the paper's own equation numbers; check them against the PDF before use in any QOU proof.

## Main statements
- **Thm 1.1** (X closed, oriented, hyperbolic; τ_m = m-th symmetric power of the standard representation of SL(2,ℂ), acyclic):
  −log T_X(τ_m) = (Vol(X)/(4π))·m² + O(m), as m → ∞.
- **Cor 1.2:** the same holds for the Reidemeister torsion, since T_X = τ_X by Müller's earlier theorem.
- **Factorisation (3.14)/(8.36):** R_{τ_m}(s) = ∏_{k=0}^m R(s − (m/2 − k), σ_{m−2k}).
- **Functional equation (3.11):** R(s,σ) = e^{iπθ_X(σ)}·exp(4π⁻¹·Vol·s)·R(−s, wσ).
- **Thm 1.5(1):** |R_τ(0)| = T_X(τ)² when τ_θ ≇ τ.
- **Exact finite-m identity (in the proof):** log T_X(τ_{2m}) = log T_X(τ_4) + Σ_{k=3}^{m} log|R(k,σ_{2k})| − (1/π)·Vol·(m(m+1) − 6). The O(m) of Thm 1.1 comes from Lemma 8.1, which bounds Σ|log|R(k,σ_{2k})||.

## Relevance
This is the source theorem for option A: the unique family whose leading term is a *square* of the large parameter times Vol. The exact identity shows that the remainder past the constant term is a convergent exp-small Ruelle sum. This is the closed case; for 4₁ use Pfaff 1206.0228 / Menal-Ferrer–Porti.
**Feeds:** A, N1. **Not held.**
