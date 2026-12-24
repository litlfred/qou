# Hahn-Exton / Morita connection formula: does it add structure beyond ratios? (bean qou-dhdn)

Preregistered before probe.py first ran (2026-12-12). Scope (a). Nothing wired.

Literature (read first): Morita 2011, arXiv 1105.1998v3, Thm 1 (library/arxiv-1105.1998v3), proved for 0<|p|<1,
base p, index nu; corpus block mass-theory/hahn-exton-connection-prior-art.md; PR 11065 (single heat mode is
Hahn-Exton iff a=-q); PR 13887 (HE zero ratios non-geometric, no length).

Notation: b = base (Morita's p), mu = 2*nu, so the two solutions at the origin are
u1(x)=1phi1(0;b^{1+mu};b,x) and u2(x)=1phi1(0;b^{1-mu};b,b^{-mu}x); connection coefficients are theta_b quotients.

Questions and decision rules (fixed in advance):
- Q1 (consistency): u1 and u2 satisfy the same second-order b-difference equation (derived from the c_k recursion),
  and the coefficients A(x)=theta_b(-b^{mu+1}/x)/theta_b(-b^{nu+2}/x)/(b^{-mu},b;b)_inf etc. are invariant under the
  equation's shift. PASS if residuals < 1e-40 at 60 dps for >=3 (b,mu,x) triples. FAIL otherwise (then the block
  transcription of Thm 1 is suspect).
- Q2 (single-mode point, a=-q i.e. b^mu=-1): the ratio of the two connection coefficients. PREDICTION: it is a pure
  function of x, independent of nu (prefactors (b^{+-mu},b;b)_inf coincide). PASS if equal to theta(b^2/x)/theta(-b^2/x)
  to 1e-40 for two different nu with b^mu=-1.
- Q3 (structure beyond ratios): is there any dimensionful datum in the connection data? Singular set is the
  b-spiral {b^{nu+2+k}}, a lattice in the DIMENSIONLESS x; the equation fixes the x scale (unlike the Jackson
  derivative, which is dilation invariant), so a dimensionless ratio of spiral points is the only content.
  PREDICTION: only ratios (b, b^nu) enter; no length. A length would need an independent (m, eps) datum, as in PR 13879.
- Q4 (corpus regime q>1): for base >1 the series 1phi1 converges for all x (terms ~ q^{-k^2/2}); Thm 1 is not
  valid there as stated. Record whether replacing b by 1/b maps u1 to a solution of the transformed equation
  (numerical check of the c_k recursion only; no new theorem claimed).

Nothing here is a derivation of any observable; all results are Conditional/scope (a) records.
