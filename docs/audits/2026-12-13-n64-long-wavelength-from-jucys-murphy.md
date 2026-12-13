# N64: the long-wavelength error order, derived from the Jucys–Murphy Laplacian

**Date:** 2026-12-13. **Issue:** #14178. **Register row:** N64 in `introduction/intro-named-choices.md` (not edited here).
**Scope:** the four Lean theorems are exact and Derived as stated (algebra over any commutative ring). The reading of content as lattice momentum is the existing N65 Reading. Nothing is wired, no number in the paper moves, no content block is edited.
**Preregistration:** [`computations/probes/n64_long_wavelength/PREREGISTRATION.md`](../../computations/probes/n64_long_wavelength/PREREGISTRATION.md), committed alone first (`2ead2d680`). Not blind.
**Probe:** `computations/probes/n64_long_wavelength/n64_probe.py`, output `n64_probe.out.txt`, `n64_results.json` (exact sympy in `H_n(q)`, `n ≤ 5`; mpmath only in T6, at the proton pin string).
**Lean:** [`QOU/Units/HeckeLongWavelength.lean`](../../folio/quantum-observable-universe/lean/QOU/Units/HeckeLongWavelength.lean), imports Mathlib only, ring-first, no fractions. `lean -DautoImplicit=false -s 65536` exit 0, no `sorry`; `#print axioms` gives `propext`, `Classical.choice`, `Quot.sound` for every theorem.

## Summary

N64 asserts three things: there is no limit `a → 0` at fixed `q₀`; the four-dimensional actions are read as long-wavelength effective actions; and the error is of order `(a/ξ)²`. The first is a fact (continuum audit, T2). This audit derives the third from the Hecke algebra and says exactly what it rests on.

1. **The lattice Laplacian is an element of the Hecke algebra.** For the multiplicative Jucys–Murphy element `J` and its inverse, `J + J⁻¹ − 2 = (J − 1)(1 − J⁻¹)` (Lean `laplacian_factor`): a forward difference times a backward difference, the shape of `2 − z − z⁻¹` with `z = J`. This element is the summand of the corpus q-heat kernel generator `barSymJMSum` (`QHeatKernelRate.heatRate_block`), so it is not a new choice.
2. **Its leading term is the classical Casimir square, times `h²`.** In `H_n(q)`, `n ≤ 5`, every `m`: all coefficients of `J_m + J_m⁻¹ − 2` in the `T_w` basis are divisible by `h² = (q − q⁻¹)²`, and the quotient at `q = 1` is exactly `L_m²`, with `L_m = Σ_{i<m} (i m)` the additive Jucys–Murphy element (probe T5, 10 of 10 cases). This is an identity in the algebra, not only per block.
3. **There is no first-order artefact.** On a seminormal vector the eigenvalue is `(q^c − q^{−c})² = h² [c]_q²`. Lean `qint_departure_dvd`: `(q − 1)²` divides `P_n − n q^{n−1}`, where `P_n = q^{n−1}[n]_q`; the first-order terms cancel by the reflection `j ↦ n − 1 − j`. Lean `bracket_departure_dvd`: the cleared eigenvalue departs from its leading term `c²(q² − 1)² q^{2(c−1)}` by a multiple of `(q − 1)⁴`, i.e. at relative order two. With the N65 Reading `q₀ = e^{a/ξ}` this is the stated `(a/ξ)²`.
4. **Bar symmetry is what does it.** The un-symmetrised derivative `(J − 1)/(q² − 1)` has eigenvalue `P_c`, and `P_c − c = (q − 1) Q_c` with `Q_c(1) = c(c − 1)`, nonzero for `c ≥ 2` (Lean `unsym_first_order`, `unsymQ_at_one_ne_zero`). So the Hecke relation alone does not give second order; the bar-symmetric form does. This is the Hecke version of Symanzik's statement that a reflection-symmetric lattice action has no `O(a)` term.
5. **Size at the proton pin (T6, comparison layer only).** `λ = ln q₀ = 0.104341`. The relative artefact `(q^c − q^{−c})²/(2cλ)² − 1` is `3.634e-3, 1.460e-2, 3.309e-2, 5.943e-2` for `c = 1..4`, each within 2.4 % of `c²λ²/3`. The un-symmetrised form gives `0, 0.116, 0.250, 0.405`, tracking `(c − 1)λ`. Under momentum `θ = 2c` this is the `(λθ)²/12` of N65.

## 1. Literature first

- Jucys (1974) and Murphy (1981, 1992) introduced the additive elements; Dipper and James (1987) the Hecke analogues. Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group* (1999, held as `library/hecke-alg`), ch. 3 and its notes (p. 35): the multiplicative `L_k = T_{k−1}…T_1T_1…T_{k−1}`.
- Ram (1997), Thm 4.1: seminormal eigenvalue `q^{2c}`; proved in the corpus (`QJucysMurphyEigen`).
- Okounkov and Vershik (1996): the classical `Σ L_k²` is central with block eigenvalue `Σ_{cells} c²`.
- Symanzik (1983), Lüscher and Weisz (1985): improvement programme; reflection-symmetric (`z ↔ z⁻¹`) lattice actions start at `O(a²)`. Named from memory: arxiv.org is blocked in this container, so these were not re-read. Symanzik is cited in held lattice-EFT documents (for example `library/klein-few-body-systems-in-lattice-effective-field-theory-the`).
- Corpus: `QJucysMurphy` (`qJM`, `qJMInv`, `barSymJMSum`, `cosh_eq_sq_bracket_add_two`), `QHeatKernelRate` (block eigenvalue `Σ (q^c − q^{−c})²`, bar parity, vacuum uniqueness), continuum audit `2026-12-13-continuum-limits-and-scale-origins.md` (T2, T7), `LatticeIsotropy.lean`, PR 14068 and 14168 (Jucys–Murphy as the derivative, departure at `h¹`).

## 2. Results by test (predictions in brackets)

| Test | Prediction | Result |
|---|---|---|
| T1 Laplacian factor | holds | held (Lean, any ring) |
| T2 `(q−1)² ∣ P_n − n q^{n−1}` | holds | held (Lean, all `n`; probe `c ≤ 8`) |
| T3 `(q−1)⁴` departure | holds | held (Lean, all `c`) |
| T4 un-symmetrised first order | holds | held (Lean; `Q_c(1) = 0, 2, 6, …, 56` for `c = 1..8`) |
| T5 algebra identity `h² L_m²` | holds | held, 10 of 10 (`n ≤ 5`) |
| T6 size at the pin | `c = 1` about 3.6e-3 | `3.634e-3` |

## 3. What this does to N64 (proposal; the register is not edited here)

The error-order clause of N64 is Derived, given two things already in the corpus: the bar-symmetric generator (the q-heat kernel's own) and the N65 Reading. What remains chosen in N64 narrows to two premises:

- **(P-bar) reflection symmetry of the kinetic term:** the four-dimensional kinetic terms are the bar-symmetric Jucys–Murphy Laplacian, not a one-sided difference. For the gauge and Hodge rows this is the corpus generator; for the fermion rows (5–10) a first-derivative term is bar-odd (`J − J⁻¹`), and its relative departure `[2c]_q/2c − 1` is also second order (T2 at `n = 2c`), but which fermion operator is used is N66's choice.
- **(P-iso) isotropy of the `k²` term in four dimensions:** the momentum directions carry a point group acting irreducibly (hypercubic or `D₄`), so the leading quadratic form is `|k|²` by Schur's lemma. The anisotropy then starts at `a²k⁴` (`LatticeIsotropy.lean`), inside the derived error, so it adds no new order. Which lattice the strands live on is not fixed by the braid relations.

The register therefore keeps N64 as one row, with a narrower text, unless the register owner folds P-bar into the existing heat-kernel convention.

## 4. Not done

- ~~T5 covers `n ≤ 5` by computation; the all-`n` algebra identity is not in Lean.~~ Closed in §6: proved for every `m`.
- ~~The general closed form `(c/k)·C(c+k−1, 2k−1)` is probe-only.~~ Closed in §7.
- No four-dimensional action was built, and the reading of content as momentum (N65) was not derived.
- A side observation for N66, not a claim: the bar-odd symbol `q^{2c} − q^{−2c}` vanishes only at `c = 0` for real `q > 1`, because content is an unbounded integer rather than a periodic momentum. Whether that bypasses the Nielsen–Ninomiya counting is untested and is passed to the N-table thread.

## 5. Addendum: exact error term (T7) and doublers (T8)

Owner, 2026-12-13: "try. and also try exact form for error term?" Preregistered in [`PREREGISTRATION-2.md`](../../computations/probes/n64_long_wavelength/PREREGISTRATION-2.md), committed alone first (`f83d8b54b`). Probe `exact_error_probe.py` (+ `.out.txt`); Lean additions in the same file, lean-direct exit 0, no `sorry`.

**T7, exact error term: held.** With `u = h² = (q − q⁻¹)²`, the Laplacian eigenvalue is a finite integer polynomial in `u` (Lean `lap_eq`, from the recursion `e_{c+2} = (u + 2) e_{c+1} − e_c + 2u`):

    (q^c − q^{−c})² = Σ_{k=1}^{c} (c/k) binom(c+k−1, 2k−1) u^k = c² u + c²(c²−1)/12 · u² + O(u³).

So the error term is exactly the tail `Σ_{k≥2}`, not a series. Lean `eigen_expand` gives `c² u + B_c u² + u³ r` with `12 B_c = c²(c² − 1)` (`B_closed`); the probe checks the closed form and integrality for `c ≤ 20` (rows `1`; `4, 1`; `9, 6, 1`; `16, 20, 8, 1`; …). The relative error is exactly `(c² − 1) u/12 + O(u²)`. In lattice terms, with `u ≈ (2a/ξ)²`, this is the `(a/ξ)²` of N64 with its coefficient fixed, and every higher coefficient is a fixed integer.

**T8, doublers: held (negative for the side note).** The bar-odd symbol `q^{2c} − q^{−2c}` vanishes only at `c = 0` on the real line `0 < q ≠ 1` (Lean `odd_symbol_eq_zero_iff`). It vanishes again wherever `q^{4c} = 1` (Lean `odd_symbol_zero_of_root`). At `q = e^{iπ/N}` the zeros are the multiples of `N/2` (probe, `N = 2, 3, 4, 6, 12`). Under N65, real `q > 1` is imaginary (Euclidean) momentum; propagating momentum puts `q` on the unit circle, where the zeros recur. So this construction alone does not bypass Nielsen–Ninomiya (scope (a)), and N66 stays as it is.

## 6. Addendum: the T5 identity for every strand count (Lean)

`folio/quantum-observable-universe/lean/QOU/Units/JucysMurphyLaplacianAllN.lean`, sorry-free, lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms laplacian_eq` gives `propext, Classical.choice, Quot.sound`.

Setting: any ring `A`, a central `h`, generators with `s k · s k = 1 + h · s k` (the Hecke relation) and `s' k = s k − h` (the inverse). With `J 0 = 1`, `J (m+1) = s m · J m · s m`:

- `J_sub_one`: `J m − 1 = h · D m`, where `D (m+1) = s m · D m · s m + s m` is the deformed additive Jucys–Murphy element (at `h = 0` it is `Σ_{i≤m} (i, m+1)`).
- `J_mul_J'`: `J m · J' m = 1`.
- `D_add_D'`: `D + D' = h · E`, with `E` explicit.
- `laplacian_eq`: **`J m + J m⁻¹ − 2 = h² · D m² − h³ · D m · E m`** for every `m`.

So the T5 statement (divisible by `h²`, leading term the square of the additive Jucys–Murphy element) holds for every strand count, not only `n ≤ 5`. No measured value enters.

## 7. Addendum: every error coefficient, for every content (Lean)

`HeckeLongWavelength.lean`, section `ErrorClosedForm`, sorry-free (lean-direct exit 0; axioms `propext, Classical.choice, Quot.sound`).

- `coeff_cheb`: the polynomials `cheb 0 = 1`, `cheb 1 = 1 + X`, `cheb (c+2) = (X + 2)·cheb (c+1) − cheb c` have coefficients `C(c+j, 2j)`.
- `eigen_closed_form`: for `a·b = 1` and `u = (a − b)²`, `(a^{c+1} − b^{c+1})² = Σ_{j≤c+1} C(c+1+j, 2j) uʲ + Σ_{j≤c} C(c+j, 2j) uʲ − 2`.
- `coeff_form`: `(k+1)·[C(c+k+2, 2k+2) + C(c+k+1, 2k+2)] = (c+1)·C(c+k+1, 2k+1)`, so the coefficient of `u^{k}` at content `c` is `(c/k)·C(c+k−1, 2k−1)`, the T7b form, now for every `c` and `k`.

The T7 exact error term is therefore proved in full; nothing in it is probe-only.

## 8. Addendum: is P-bar forced? (T9–T11, preregistered in `PREREGISTRATION-3.md`)

Lean: `folio/quantum-observable-universe/lean/QOU/Transcendental/Units/HeckeKineticPositivity.lean`, sorry-free (lean-direct exit 0; axioms `propext, Classical.choice, Quot.sound`). Archimedean by necessity, since positivity is an order statement.

| Test | Prediction | Result |
|---|---|---|
| T9 positivity forces second order (`sq_dvd_of_nonneg`) | holds | holds: a polynomial rate `g ≥ 0` on `z > 0` with `g(1) = 0` has `(X − 1)² ∣ g` |
| T10 bar symmetry not forced (`unsym_example`) | holds | holds: `(J − 1)²` is positive, vanishes at the vacuum, is not bar-symmetric |
| T11 reflection gives bar symmetry's conclusion (`deriv_eq_zero_of_bar_invariant`) | holds | holds: a `z ↦ z⁻¹`-invariant rate has zero derivative at 1 |

**What this changes.** The `(a/ξ)²` error clause of N64 does not need P-bar. It needs only that the kinetic rate be nonnegative for every content and every `q > 0` (a contractive heat semigroup, which the corpus generator satisfies, `bracket_sq_nonneg`), with rate zero at the vacuum. So the error clause is derived from positivity; P-bar is one sufficient route, not a premise of it.

**What stays open.** P-bar itself is not forced by positivity (T10). It follows from invariance under an involution acting as `J ↦ J⁻¹`; the corpus candidate for that involution is the Reeb/chart-swap reflection of `conj:os-reflection-positivity-from-reeb`, still a conjecture. So P-bar reduces to that conjecture, or stays a stated choice.

**Scope caution.** T9 quantifies over all `q > 0`, i.e. over lattice spacings, with `f` independent of `q`. At one fixed `q₀` the contents give a discrete set of `z`, and positivity there does not force anything. The error clause is a statement about the family in `a`, which is where T9 applies.

## 9. Addendum: is P-iso forced? (T12–T14, preregistered in `PREREGISTRATION-4.md`)

Lean: `folio/quantum-observable-universe/lean/QOU/Units/IsotropyFromPointGroup.lean`, sorry-free (lean-direct exit 0; axioms `propext, Classical.choice, Quot.sound`). Generic field, characteristic zero where a sign flip is used.

| Test | Prediction | Result |
|---|---|---|
| T12 permutations alone (`perm_inv_eq`, `allOnes_perm_inv`, `allOnes_not_scalar`) | do not force isotropy | confirmed: invariant forms are `a·I + b·(J − I)`, and `J` is invariant and not scalar |
| T13 signed permutations (`signed_perm_inv_scalar`) | force `g = a·I` | confirmed |
| T14 `S₅` on the sum-zero hyperplane (`perm_inv_on_sum_zero`) | force a multiple of the dot product | confirmed, for every `n ≥ 2` |

**What this does to N64.** The braid group's natural action on four directions is by permutations, and that alone leaves an anisotropic `b·(Σ k)²` term free. P-iso holds once the lattice point group acts irreducibly on vectors: the hypercubic group (permutations plus one reflection per axis) or `S₅` on the `A₄` hyperplane. So P-iso reduces to the choice of 4D point group, which the corpus does not yet fix. The per-axis reflection in the hypercubic case is the per-direction form of the bar reflection, so if the bar reflection is adopted per direction (§8), permutation symmetry plus that reflection gives P-iso.

**Literature.** This is Schur's lemma applied to the vector representation, and the standard lattice-gauge statement that hypercubic symmetry restores rotation invariance at order `k²` (first broken at `k⁴` by `Σ k_μ⁴`). New here is only the check that permutations alone are not enough.

## 10. Owner ruling and backups (T15, preregistered in `PREREGISTRATION-5.md`)

**Ruling (2026-12-13, card tap "A: hypercubic"):** the 4D lattice point group is the hypercubic group. It is recorded in `docs/coordination/owner-rulings.md`.

**Backups (T15, exact Reynolds averaging, `point_group_backup_probe.py`).** All three candidates behave the same at the orders N64 uses:

| Group | order | invariant quadratics | invariant quartics |
|---|---|---|---|
| A hypercubic | 384 | 1 | 2 |
| B `S₅` on the A₄ hyperplane | 120 | 1 | 2 |
| B′ `S₅ × {±1}` (full A₄ lattice group) | 240 | 1 | 2 |

So each gives an isotropic `k²` term and breaks rotation symmetry first at `k⁴`, by one extra quartic. The choice does not change the N64 error order. It decides only which reflection the corpus must supply: A needs the per-axis reflection, B needs none.

**N64 after this thread:**
- Error order and the whole error polynomial: derived (§1–7), using positivity only (§8).
- Isotropy: follows from the ruled hypercubic group (§9).
- The one conditional input: the per-axis reflection, that is, `conj:os-reflection-positivity-from-reeb`.

## 11. Addendum: every rank-4 Weyl group (T16, preregistered in `PREREGISTRATION-6.md`)

Probe `rank4_weyl_probe.py` (exact Reynolds averaging). Lean additions in `IsotropyFromPointGroup.lean`: `even_signed_perm_inv_scalar` and `prod_quartic_flip`, sorry-free.

| Weyl group | order | quadratic invariants | quartic invariants | predicted (Chevalley degrees) |
|---|---|---|---|---|
| A₄ (`S₅`) | 120 | 1 | 2 | 2 |
| B₄ (hypercubic, ruled) | 384 | 1 | 2 | 2 |
| D₄ (even sign changes) | 192 | 1 | **3** | 3 |
| F₄ (24-cell group) | 1152 | 1 | **1** | 1 |

All four give an isotropic `k²` term. They differ at `k⁴`:
- D₄ has one extra quartic, `k₀k₁k₂k₃` (Lean `prod_quartic_flip`), so it is more anisotropic than the hypercubic group.
- **F₄ has only `(k²)²`, so it is rotation-invariant through `k⁴`, first broken at `k⁶`.**

F₄ contains the ruled hypercubic group, adding the reflection in `(1,1,1,1)/2`. This is the body-centred hypercubic lattice that Celmaster (1982) proposed for exactly this reason. Choosing F₄ would extend the ruling rather than replace it. It would push the first rotation-breaking artefact from `a²k⁴` to `a⁴k⁶`.

**Ruling (2026-12-13, card tap "Keep hypercubic"):** the point group stays hypercubic, and F₄ is recorded as the upgrade path.
