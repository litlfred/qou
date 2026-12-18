# Kaneko, Kurokawa, Wakayama — A variation of Euler's approach to values of the Riemann zeta function

M. Kaneko, N. Kurokawa, M. Wakayama, arXiv:math/0206171; Kyushu J. Math. 57 (2003) (journal reference from literature.md). Source: https://arxiv.org/abs/math/0206171

> Fair-use research summary (2026-12-18). No full text reproduced. **PDF not saved:** downloads from arxiv.org, export.arxiv.org, msp.org and ddd.uab.cat were refused by the session proxy (HTTP 403). This summary was written from a text extraction of the arXiv PDF read through the web-fetch tool (first ~100 kB of text unless noted). Statements are paraphrased with the paper's own equation numbers; check them against the PDF before use in any QOU proof.

## Main statements
- **Definition:** for 0 < q < 1, ζ_q(s) = Σ_{n≥1} q^{n(s−1)}/[n]_q^s, with [n]_q = (1−qⁿ)/(1−q). Eq. (5) writes it as (1−q)^s Σ_r C(s+r−1,r)·q^{s+r−1}/(1−q^{s+r−1}).
- **Prop 2:**
  - simple poles at 1 + 2πiℤ/log q and at a + 2πib/log q (a ≤ 0, b ≠ 0);
  - residue (q−1)/log q at s = 1;
  - ζ_q(0) = 1/(q−1) − 1/log q → −1/2.
- **Thm 1:** lim_{q↑1} ζ_q(−m) = −B_{m+1}/(m+1).
- **Thm 2:** lim_{q↑1} ζ_q(s) = ζ(s) for s ≠ 1.
- **Positive integers:** ζ_q(k) = (1−q)^k Σ_n C(n,k−1)qⁿ/(1−qⁿ). For k = 2: ζ_q(2) = (1−q)² Σ n qⁿ/(1−qⁿ), i.e. **(1−q)² times the Lambert/Eisenstein series of weight 2**.
- **No general (1−q)-expansion** is stated beyond ζ_q(0).

## Relevance
The k = 2 form puts (1−q)² = ħ-squared in front of a q-series whose q → 1 limit is ζ(2). Compare QOU's Vol/ħ_q², with Vol(4₁) = 9√3·ζ_{ℚ(√−3)}(2)/π² (Humbert).
- **Our reading, a hypothesis to preregister and not a result:** a ζ_K-analogue Σ over ideals of ℤ[ω] of a q-weighted norm series, times ħ², could make "Vol/ħ²" an exact identity *by construction*. The risk is that the q-deformation is chosen, not forced; it must be derived.
- It also supplies a derived (1−q)-expansion mechanism, which N3 needs.

**Feeds:** N3, E. **Not held.**
