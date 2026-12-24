# Preregistration: nuclear operator dictionary and transfer-matrix signatures

Date: 2026-12-03. Written and committed before the probe
`nuclear_operator_dictionary_probe.py` is written or run.

## Question

The owner asked for a dictionary from every standard nuclear operator to its QOU
counterpart, expected to be a folding or an edge change on the electrical graph, and
asked whether the effect of a folding and of its cousins (the other edge changes) on a
set of Tower observables can be read off the transfer matrices.

Reading used here (the wording was loose; stated so it can be overruled):

* **Edge changes** on one crossing of a word `w = a σ_i b` (the crossing is one edge of
  the checkerboard network): C1 relabel `σ → σ⁻¹` (pp edge to nn edge); C2 half relabel
  `σ → (σ + σ⁻¹)/2` (one β step, mix edge); C3 delete `σ → 1` (smoothing); C4 parallel
  edge `σ → σ²`; C5 cup–cap `σ → e = q − σ` (candidate counterpart of a fold; an
  identification to be tested, not assumed); C6 star–triangle `σ₀σ₁σ₀ → σ₁σ₀σ₁`;
  C7 Kron reduction (eliminate the last strand) = conditional expectation `E : H₃ → H₂`.
* **Tower observables** at level `n = 3`: the three Wedderburn block characters
  `χ_[3], χ_[2,1], χ_[1³]` of the word, and the convention-D Markov trace
  `tr_M = Σ_λ y_λ χ_λ` (`z = q³/(q²+1)`).
* **Transfer matrices**: (i) the 2×2 per-generator matrices `T(c,d)` of the appendix
  (`T_pp, T_mix, T_nn`); (ii) the block matrices of left multiplication on `H₃(q)`.

All arithmetic exact in `ℚ(q)` (sympy). No measured value enters. No number is fitted.

## Expectations (written before computing)

* **E1.** `T_pp, T_mix, T_nn` all equal `T_pp + d·I` (`d = 0, −h/2, −h`, `h = q − q⁻¹`).
  So they commute, share the eigenvectors `(q,1)` and `(1,−q)`, and have eigenvalues
  `(q + d, −q⁻¹ + d)`: pp `(q, −q⁻¹)`, mix `(±[2]_q/2)`, nn `(q⁻¹, −q)`. `T_nn = T_pp⁻¹`.
* **E2.** Hence every change of nuclear crossing type has a purely spectral 2×2
  signature: both eigenvalues move by the same `δd`, no eigenvector moves. The two
  eigenvalues are the local `H₂` characters `χ_[2], χ_[1,1]` of the crossing element.
* **E3.** The 2×2 matrices cannot represent changes that involve two adjacent
  generators: the photon vertex `σ₀σ₁⁻¹`, the three-strand coproduct flip `Δ²(E)` of
  PR #10944, and C6. Their signatures need the `H₃` blocks.
* **E4.** `H₃` block signatures: C1 gives `Δχ_λ(w) = −h·χ_λ(ab)` on every block (skein);
  C6 gives `0` on every block; the full twist `Δ² = (σ₀σ₁)³` acts by `q⁶, 1, q⁻⁶` on
  `[3], [2,1], [1³]`.
* **E5.** C5 (`e = q − σ`) is `0` on `[3]` and `[2]_q` on `[1³]` in a one-crossing word,
  and `tr_M(e) = 1/[2]_q` under convention D. Under D, `y_[1³] = 0`, so a signature that
  lives only in `[1³]` is invisible to `tr_M`.
* **E6.** C7 preserves `tr_M` exactly (Markov property `tr₃(x) = tr₂(E(x))`).

A failure of any expectation is reported as such; no expectation is adjusted after the run.

## Addendum 2026-12-03 14:00Z: both flavour models (owner chose "keep both, compute both")

Models on V = span(p, n) (same algebra at quark level with u, d):
- (a) Jimbo R-check A = [[q,0,0,0],[0,0,1,0],[0,1,h,0],[0,0,0,q]].
- (b) Label-dependent alphabet: A + D, D = diag(d_pp, d_pn, d_np, d_nn) = diag(0, -h/2, -h/2, -h),
  i.e. T(c,d) = c T_pp + d I with d chosen by the pair labels of the crossing.

Expectations, written before computing:
- E7. (b) satisfies the Hecke relation on pp (eigenvalue q) but not on nn (eigenvalue 1/q,
  so sigma acts as T_pp^{-1}) and not on the mixed sector (eigenvalues +-[2]/2).
- E8. (b) fails the braid relation on V^(x)3, so it does not define a representation of B_3
  and has no Schur-Weyl block decomposition.
- E9. (b) does not commute with the isospin raising operator; (a) does.
- E10. Charge-symmetry breaking (p <-> n mirror of a fixed word, per T_z sector) is zero
  under (a) up to the K-weighting of the quantum trace and of order h under (b).

## Addendum 2026-12-03 14:10Z: spelling invariance (owner: "Try for invariance of the spelling")

Disclosure: one exploratory sympy solve of the braid relation was run before this addendum
was written. It used the ansatz R = [[a,0,0,0],[0,e,b,0],[0,c,f,0],[0,0,0,d]] (basis pp, pn, np, nn).
It showed that the braid relation forces e*f = 0, and that with e = 0 it forces
either f = 0 (a, b, c, d free), or a = d, or a = f - d, with bc = d(d - f) in the last two.

Expectations for the probe, written before it runs:
- E11. Model (b) has e = -h/2 and f = h/2, both nonzero, so no gauge g(x)g of the label
  basis repairs it within this ansatz.
- E12. There are braid-compatible, label-dependent crossings that keep pp -> q and nn -> 1/q:
  (i) f = 0, mixed block [[0, b], [c, 0]]: with bc = [2]^2/4 it has exactly model (b)'s
      mixed spectrum +-[2]/2;
  (ii) f = [2], bc = -1, which satisfies (sigma - q)(sigma - 1/q) = 0.
- E13. In (i) and (ii), p <-> n acts as q <-> 1/q on pp/nn, so a mirror difference is a
  bar-odd quantity; one crossing gives chi_pp - chi_nn = h, as in (b), but now
  independent of spelling.
- E14. Sector traces of R1 R2 R1 and R2 R1 R2 agree in (i) and (ii) and disagree in (b).
