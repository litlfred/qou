# Pfaff — Analytic torsion versus Reidemeister torsion on hyperbolic 3-manifolds with cusps

Jonathan Pfaff, arXiv:1206.0228 (2012). Source: https://arxiv.org/abs/1206.0228

> Fair-use research summary (2026-12-18). No full text reproduced. **PDF not saved:** downloads from arxiv.org, export.arxiv.org, msp.org and ddd.uab.cat were refused by the session proxy (HTTP 403). This summary was written from a text extraction of the arXiv PDF read through the web-fetch tool (first ~100 kB of text unless noted). Statements are paraphrased with the paper's own equation numbers; check them against the PDF before use in any QOU proof.

## Main statements
- **Thm 1.1:** for m ≥ 2, the normalised analytic torsion equals (c(m)/c(2))^{κ(X)} times the normalised Reidemeister torsion. Here κ(X) is the number of cusps and c(m) is an explicit ratio of square-root products.
- **Thm 1.2 (integer weights, m ≥ 3) — exact cusped identity:**
  T_X(ρ(m)) / T_X(ρ(2)) = (c(m)/c(2))^{κ} · exp(−(1/π)·Vol(X)·(m(m+1) − 6)) · ∏_{k=3}^{m} |R(k, σ_k)|.
  R is the twisted Ruelle zeta function. ρ(m) has weight m, i.e. dimension N = 2m + 1, the same convention as Müller's τ_{2m}.
- **Thm 1.2 (half-integer weights, m ≥ 2):** the exponent is −(1/π)·Vol·(m(m+2) − 3), with the product ∏_{k=2}^m |R(k+½, σ_{k+½})|.
- ⚠ The extracted proof writes the final exponent with 4/π where the theorem states 1/π. Müller's closed identity uses 1/π, and that matches the leading N²/(4π). Check the PDF.

## Rewriting (ours, from the statement)
With N = 2m + 1, m(m+1) − 6 = (N² − 25)/4. So
**−log[T(ρ(m))/T(ρ(2))] = Vol·(N² − 25)/(4π) − κ·log(c(m)/c(2)) − Σ_{k=3}^{m} log|R(k,σ_k)|.**
Each log|R(k,σ_k)| is a sum over closed geodesics of terms of size e^{−k·ℓ_γ}. The tail is therefore exponentially small in N, controlled by ℓ_min. For 4₁, κ = 1.

## Relevance
**This is the exact identity that applies to 4₁ (cusped).** It is the most direct input for N1/A: quadratic × Vol, plus an explicit cusp factor c(m) (a derived power or log correction, to be computed), plus an exp-small Ruelle product.
Watch item, **not evidence**: the identity's constant is "−6" (Vol·(m(m+1) − 6)/π), and the QOU proton relation also carries a "− 6". Under the no-numerology rule, this coincidence may be examined only after preregistration and only with a structural map.
**Feeds:** N1, A. **Not held.**
