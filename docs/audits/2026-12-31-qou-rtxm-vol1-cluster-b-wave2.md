# Milestone `qou-rtxm` / `b9cj`: Volume 1 Cluster B Wave 2 Algebraic Derivations

**Date:** 2026-12-31  
**Branch:** `antigravity/w12-rtxm-vol1-cluster-b-wave2`  
**Scope:** Strictly internal Volume 1 (`folio/meqou-geometry-and-mass/`) algebraic, group-theoretic, and representation-theoretic derivations for four blocks; zero external classical conjectures touched; `fake_retirements = 0` (all four blocks honestly remain `conjecture` because each carries a documented non-algebraic/spectral/infinite-dimensional open gap).

---

## Lean `v4.35.0` Module: `QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge`

Registered additively at EOF of `folio/quantum-observable-universe/lean/QOU.lean`. Compiled with Lean `v4.35.0` (`-j 1 -DautoImplicit=false -DwarningAsError=true`, `EXIT 0`), `lean-best-practices-lint --fail-on minor` (`0/0/0`), `lean-self-assuming-audit` (`0` candidates), zero `sorry`, zero custom axioms (7 of 8 theorems depend only on `[propext, Quot.sound]` without `Classical.choice`; `klein_bring_S5_parity_and_A5_closure` uses Mathlib's `Equiv.Perm.sign`, pulling standard `[propext, Classical.choice, Quot.sound]`), zero half-powers of `q`, zero `Matrix`/`[Field]`/`Module`/`→ₗ[`/`saddle` tokens.

### 1. `conj:klein-bring-icosahedral-bridge`
- **`klein_bring_S5_parity_and_A5_closure`:** Proves over `Equiv.Perm (Fin 5)` that the pentad 5-cycle `s = (0 1 2 3 4)` (`order = 5`) and colour trefoil 3-cycle `t = (0 1 2)` (`order = 3`) are even (`sign = 1`), the EM transposition `e = (0 1)` (`order = 2`) is odd (`sign = -1`), NO even permutation `g ∈ A_5` can equal `e`, and `|A_5| = 60 = 1 + 15 + 20 + 12 + 12`, `|S_5| = 120 = 2 * 60`.
- **`klein_icosahedral_syzygy_and_pentad_invariance`:** Proves over ANY `[CommRing R]` the exact degree-60 Klein icosahedral syzygy `T_30(x, y)^2 + H_20(x, y)^3 = 1728 * f_12(x, y)^5`, exact `ζ_5` pentad invariance (`f_12(ζ x, y) = ζ * f_12(x, y)`, `f_12(ζ x, y)^5 = f_12(x, y)^5`, `H_20(ζ x, y) = H_20(x, y)`, `T_30(ζ x, y) = T_30(x, y)` whenever `ζ^5 = 1`), and exact 5-fold branch-point values at `(0, 1)`.
- **Honest open remainder:** Spectral identification associating the `ζ_5` coordinate ratio `w` to the spectral ratio `η`.

### 2. `conj:tetraplectic-sw-localisation-bridge`
- **`s5_burnside_irrep_dimensions`:** Proves the exact 7-partition `S_5` Burnside identity `1^2 + 4^2 + 5^2 + 6^2 + 5^2 + 4^2 + 1^2 = 120 = 5!` and Frobenius–Schur involution count `1 + 4 + 5 + 6 + 5 + 4 + 1 = 26`.
- **`schur_isotypic_selection_and_multiplicity_obstruction`:** Proves off-diagonal isotypic vanishing `P_λ H P_μ = 0` (`λ ≠ μ`), multiplicity-1 block-scalar reduction, AND constructs an explicit multiplicity-2 commuting operator `M = diag(c_1, c_2)` (`c_1 ≠ c_2`) that commutes with every `a • id_2` yet is NEVER scalar (`∀ c, M ≠ c • id_2`), formalising the exact algebraic obstruction on infinite-multiplicity `L^2(M, Ω)`.
- **Honest open remainder:** Nekrasov instanton-tuple to `S_5`-partition index identification.

### 3. `conj:vertex-algebra-presentation`
- **`vertex_algebra_QU1_relations_on_tensor_powers`:** Realises the explicit Jimbo–Hecke `R`-matrix on `V_0^{⊗ 2} = R^4` and `V_0^{⊗ 3} = R^8` over ANY `[CommRing R]` (`q * qInv = 1`), proving ALL FOUR core `QU-1` relations unconditionally: `(QU-1a)` Hecke quadratic and two-sided inverse, `(QU-1b)` `8 × 8` Yang–Baxter braid relation `σ_1 σ_2 σ_1 = σ_2 σ_1 σ_2`, `(QU-1c)` far-commutativity, and `(QU-1d)` both quantum snake rigidity identities with `cap_q ∘ cup_q = -(q + q^{-1})`.
- **`vertex_algebra_rank2_antisymmetrizer_kernel`:** Proves that the cleared 3-strand `q`-antisymmetrizer vanishes identically on `(R^2)^{⊗ 3}` while acting on `V_{(1,1,1)}` as `(q + q^{-1})(q^2 + 1 + q^{-2})` (`= 6 ≠ 0` at `q = 1`), proving algebraically why faithfulness fails on a fixed rank-2 tensor power (`H_3(q) → End((R^2)^{⊗ 3})` factors through `TL_3(q)`).
- **Honest open remainder:** Remaining 19 catalogue relations on tensor powers and global faithfulness across all tensor powers.

### 4. `conj:whipple-rotation-intertwining`
- **`whipple_hyperbolic_involution_and_order4_descent`:** Proves over ANY `[CommRing R]` the cleared Whipple hyperbolic identity `(c/s)^2 - (1/s)^2 = 1` and exact involutivity, together with the exact order-4 vs order-2 separation for `R_4(x, q, q^{-1}) = (i x, q^{-1}, q)` (`R_4^2 = (-x, q, q^{-1})`, `R_4^4 = id`, while `R_4^2` fixes `x^2`).
- **`whipple_shift_compatibility_and_hoefsmit_mixing`:** Proves bar-evenness `[d]_{q^{-1}} = [d]_q` for all `d : ℕ`, cleared Whipple `Γ`-shift compatibility (`(2ν + 2μ + 1)(C(ν+1,μ) + C(ν,μ+1)) = 0` and exact diagonal `C(ν+1,μ+1)` factor `-4`), and the Hoefsmit toroidal mixing numerator `(d + 1)(d - 1) = d^2 - 1` (`3, 8, 15` at `d = 2, 3, 4`).
- **Honest open remainder:** Identifying the Ismail–Masson recurrence rotation with the toroidal Whipple degree–order exchange.

---

## Literature

- **F. Klein (1888):** *Lectures on the Icosahedron and the Solution of Equations of the Fifth Degree* (`klein1888`).
- **N. Seiberg and E. Witten (1994):** *Monopoles, duality and chiral symmetry breaking in N=2 supersymmetric QCD*, Nucl. Phys. B **431** (1994), 484–550 (`seiberg-witten1994b`).
- **N. A. Nekrasov (2002):** *Seiberg–Witten prepotential from instanton counting*, Adv. Theor. Math. Phys. **7** (2003), 831–864 (`nekrasov2002`).
- **C. Kassel (1995):** *Quantum Groups*, Graduate Texts in Mathematics **155**, Springer (`kassel1995`).
- **V. F. R. Jones (1987):** *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126** (1987), 335–388 (`jones1987`).
- **F. J. W. Whipple (1917):** *New transformations of the hypergeometric function*, Proc. London Math. Soc. **s2-16** (1917), 301–314 (`whipple1917`).
- **M. E. H. Ismail and D. R. Masson (1994):** *q-Hermite polynomials, biorthogonal rational functions, and q-beta integrals*, Trans. AMS **346** (1994), 63–116 (`ismail-masson1994`).
