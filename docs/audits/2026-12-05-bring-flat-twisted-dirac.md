# Dirac operator on Bring's curve twisted by flat bundles from S₅ (2026-12-05)

Companion of `2026-12-05-dirac-induced-characters.md` (PR 12066). Coordinates with the thread "Find generation symmetry acting on SU(2) and Bring jointly" (it asks for a joint SU(2)×Bring invariant; this note covers only the Bring-side Dirac kernel, not the joint one).

## Preregistration (written before the argument below)

Question: for Bring's curve X (genus 4, Aut = S₅) with its unique S₅-invariant even spin structure θ, does the Dirac operator twisted by a flat bundle E built from an S₅-representation have a kernel whose S₅-character could serve as a generation label?
Predictions, stated before computing: P1 kernel = H⁰(X, θ⊗E) is 0 for every flat E pulled back from an S₅-representation. P2 index = 0 for any flat bundle (degree 0), so only kernel jumps can carry data. P3 a nonzero kernel needs a *nontrivial* flat line bundle L with θ⊗L effective, which is not an S₅-representation twist. Failure of P1 would be a positive result.

## Result

* **P1 holds (derived).** X → X/S₅ is Galois, so π₁(X) is the kernel of the orbifold group → S₅. A local system pulled back from an S₅-representation is therefore the trivial representation of π₁(X), and E ≅ O⊗V. The kernel is H⁰(θ)⊗V. By the previous audit (smooth canonical quadric, no vanishing theta-null; source arXiv 2208.13692, summarised not read in full) h⁰(θ) = 0, so the kernel is 0 for every S₅ irrep. No generation label arises this way.
* **P2 holds (standard).** Riemann–Roch for θ⊗L with deg L = 0 gives χ = 0.
* **P3 (consequence).** Only the theta divisor Θ_θ ⊂ Pic⁰ matters. An S₅-invariant L lies in the S₅-fixed subgroup of Pic⁰, which is finite because H⁰(K) is the 4-dim standard representation and has no invariant vector (stated from the standard-representation fact in the corpus Lean file `BringThreeGenerationsAndTauSatellite`, not re-checked here). Which fixed points lie on Θ_θ needs the period matrix.

## What is not done

The period matrix and theta evaluation. The arXiv PDF could not be downloaded in this container (proxy refuses arxiv.org for curl); only the fetch tool reaches it, and it summarises, so the paper was **not read in full**: the Jacobian isogeny section (§4) and the period data were not visible. Needs either the PDF as an upload in `library/` or permission to compute the period matrix directly from the curve (Riemann-surface numerics, a larger probe).
Classification: scope (a) negative for S₅-representation twists; the nontrivial-flat-line-bundle question is open and unprobed.

## Period-matrix attempt (same day): reduction, and why it stops

No Riemann-surface package is installable here (`abelfunctions` not found; no sage/magma/pari), and Bring's curve is a complete intersection in P⁴, not a plane curve, so a from-scratch period computation is a multi-day build, not a probe. What can be derived without data:

* H₁(X,ℚ) is 8-dimensional and, as an S₅-module, 2·W with W a 4-dimensional irreducible rational representation (H^{1,0} is the standard representation, per the corpus Lean file). S₅-invariant complex structures on W_ℝ⊗ℝ² correspond to one τ in the upper half plane (Schur: End = M₂(ℝ)), so J is isogenous to E_τ⁴.
* What is *not* determined without the paper or the lattice: τ itself, and the S₅-invariant integral lattice with a **principal** polarization. The invariant lattice in W is A₄ or its dual (discriminant 5 or 1/5), so the product lattice A₄⊗ℤ² is not principally polarized; the real lattice is a glued one. The fixed-point and theta-divisor test depends on exactly that gluing.

Conclusion: the nontrivial-line-bundle question needs the period data of arXiv 2208.13692 §4 (or Bring-curve period tables elsewhere). The user's card (upload vs compute) is still open; the coordinator chose compute, which this note finds to be a build rather than a probe.
