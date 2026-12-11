# Dirac operator on Bring's curve twisted by flat bundles from S₅ (2026-12-05)

Companion of `2026-12-05-dirac-induced-characters.md` (PR 12066). Coordinates with the thread "Find generation symmetry acting on SU(2) and Bring jointly" (it asks for a joint SU(2)×Bring invariant; this note covers only the Bring-side Dirac kernel, not the joint one).

## Preregistration (written before the argument below)

Question: for Bring's curve X (genus 4, Aut = S₅) with its unique S₅-invariant even spin structure θ, does the Dirac operator twisted by a flat bundle E built from an S₅-representation have a kernel whose S₅-character could serve as a generation label?
Predictions, stated before computing: P1 kernel = H⁰(X, θ⊗E) is 0 for every flat E pulled back from an S₅-representation. P2 index = 0 for any flat bundle (degree 0), so only kernel jumps can carry data. P3 a nonzero kernel needs a *nontrivial* flat line bundle L with θ⊗L effective, which is not an S₅-representation twist. Failure of P1 would be a positive result.

## Result

* **P1 holds (derived).** X → X/S₅ is Galois, so π₁(X) is the kernel of the orbifold group → S₅. A local system pulled back from an S₅-representation is therefore the trivial representation of π₁(X), and E ≅ O⊗V. The kernel is H⁰(θ)⊗V. By the previous audit (smooth canonical quadric, no vanishing theta-null; source arXiv 2208.13692, summarised not read in full) h⁰(θ) = 0, so the kernel is 0 for every S₅ irrep. No generation label arises this way.
* **P2 holds (standard).** Riemann–Roch for θ⊗L with deg L = 0 gives χ = 0.
* **P3 (consequence).** Only the theta divisor Θ_θ ⊂ Pic⁰ matters. An S₅-invariant L lies in the S₅-fixed subgroup of Pic⁰, which is finite because H⁰(K) is the 4-dim standard representation and has no invariant vector (stated from the standard-representation fact in the corpus Lean file `BringThreeGenerationsAndTauSatellite`, not re-checked here). Which fixed points lie on Θ_θ needs the period matrix.

## Period data read, probe run (follow-up after the paper was uploaded)

Source read in full from the uploaded PDF (not added to the repo, per the light-ingest rule): Braden–Disney-Hogg, *Bring's curve: Old and New*, arXiv 2208.13692v1: Thm 2.12 (Riemann matrix τ_B = τ₀·M, M = [[4,1,−1,1],[1,4,1,−1],[−1,1,4,1],[1,−1,1,4]], j(τ₀) = −29³·5/2⁵, j(5τ₀) = −25/2), Prop 4.4/4.5 (Jacobian isogeny class), §5 (unique invariant even theta characteristic).

Probe: `computations/probes/bring_flat_twisted_dirac/period_check.py` (mpmath + numpy, no sage; outputs `out.txt`, `out_sign1.txt`). Steps and checks:

* τ₀ refined from the j-condition to 15 digits: τ₀ = −0.5 + 0.18667646246281 i; then j(5τ₀) = −12.5 exactly, an independent confirmation of Thm 2.12.
* Lattice Z⁴ + τ₀M Z⁴ with M' = 5M⁻¹ = Gram matrix of A₄ (det 5). The automorphisms R of (Z⁴, M') satisfy R M = M R⁻ᵀ, so they act on the lattice as the symplectic block diag(R, R⁻ᵀ); the reflections in the 20 roots generate W(A₄) ≅ S₅ (order 120 checked).
* Invariant theta characteristics: the action on characteristics is linear (B = C = 0). Fixed vectors in F₂⁴: only 0, for both ε and δ. So the unique invariant characteristic is [0,0] and it is even (θ(0) ≈ 1.296 ≠ 0), matching the paper's Cor. 5.10 and Thm 5.11. The kernel at L = 0 is zero (no vanishing theta-null), matching the smooth quadric.
* **Which S₅.** The reflection group acts on H₀(K)* with a transposition as a reflection (SIGN=0). The geometric action must make odd elements swap the two rulings of the smooth canonical quadric (det −1 on the 4-space); that is the sign-twisted action (SIGN=1), a transposition acting as −reflection. Using the canonical-linearisation ambiguity (O(1) versus K differ by a character) I did not decide this from the paper's text alone; the rulings argument decides it.
* **SIGN=1 (S₅, geometric): J^{S₅} = {0}.** Only L = 0 is invariant, so the S₅-twisted Dirac kernel is 0 for every invariant flat line bundle: no generation label.
* **A₅ (even elements, both conventions): J^{A₅} ≅ ℤ/5**, points k·(1,4,1,4)/5. The Riemann theta function θ(L) is **zero (|θ| ≈ 3e−16) at k = 2, 3** and ≈ 1.711 at k = 1, 4. At the two zeros the gradient vanishes and the Hessian has full rank 4 (singular values 44.97, 8.994 ×3, ratio exactly 5), so the vanishing multiplicity is 2. By the Riemann–Kempf singularity theorem h⁰(θ⊗L) = 2: these are exactly the two g¹₃ (the two rulings of the smooth quadric), which differ from θ by the 5-torsion classes ±L. Odd elements swap L ↔ −L (SIGN=1), as the rulings argument requires: an independent consistency check on the whole computation.

### What this gives

| Object | Result | Status |
|---|---|---|
| Dirac kernel, S₅-representation twist | 0 | derived (previous section) |
| Dirac kernel, S₅-invariant flat line bundle | 0 (only L = 0 is S₅-invariant) | computed, 15-digit τ₀ |
| Dirac kernel, A₅-invariant flat line bundle | 2-dimensional at the two classes k = 2, 3 of ℤ/5, 0 at k = 0, 1, 4 | computed; h⁰ = Hessian rank/multiplicity argument |
| Representation on that kernel | A₅ acts on each pencil through the icosahedral PGL₂ action, i.e. a 2-dimensional representation of the binary icosahedral group; the two pencils give the two Galois-conjugate 2-dimensional representations, swapped by odd elements | **not computed**: stated from the geometry (A₅ ⊂ PGL₂ on each ruling), not verified here |

Reading for the generation question: the corpus-wide target is a **3**-valued label; the computed Dirac kernel on the A₅-invariant flat bundles is a 2 ⊕ 2′ (dimension 4 = dim H⁰(K), through H⁰(L₁)⊗H⁰(L₂) → H⁰(K)), with the ℤ/5 "quadratic-residue" split {k = 1, 4} vs {k = 2, 3}. Neither is a 3-valued label. Negative for a generation label on this route; the 2 ⊕ 2′ structure is a possible lead for something else (doublet-type structure on Bring's surface), not claimed.

### Limits

* τ₀ is the numerical value of Thm 2.12; the Riemann matrix was taken from the paper, not recomputed from the curve. The S₅ action on H₁ was inferred from W(A₄) ≤ Aut(Z⁴, M'), checked only by the lattice-compatibility identity and by the rulings consistency; the paper's own symplectic action matrices were not compared.
* Theta zero tests use truncation |nᵢ| ≤ 7; the zero values 3e−16 against a base 1.3 and the consistency with the g¹₃ pair make a truncation artefact implausible, but no second truncation was run.
* The classification is scope (a): this route yields no 3-valued label. It does not exclude a label from a different operator.
