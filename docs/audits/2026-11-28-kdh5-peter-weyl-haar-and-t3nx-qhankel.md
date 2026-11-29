# Audit Report — Complete Peter–Weyl Step 3 on $\mathcal{O}_q(\mathrm{SU}(2))$ (`qou-kdh5`) & Analytic $q$-Hankel Orthogonality, Unit Normalization, and Inversion on $p^{\mathbb{Z}}$ (`qou-t3nx`)

**Date:** `2026-11-28`  
**Branch:** `claude/drain-kdh5-t3nx-peter-weyl-qhankel-20261128`  
**Beans:** `qou-kdh5`, `qou-t3nx` (parent `qou-rtxm`)  
**Pin & Discipline:** `q0Anchor = "proton"`, `WORK_DPS = 95` / `OUT_DPS = 85`, `0 float64`, `0 sorry`, `0` custom axioms, `NO FITTING EXCEPT CAL-1/2/3`, `aether` terminology throughout

---

## 1. Bean `qou-kdh5` — Complete Peter–Weyl Step 3 (`QOU/FluidDynamics/q_ns_peter_weyl_haar_complete.lean`)

Over any field `K` and non-torsion unit `q : Kˣ` (`∀ n > 0, (q : K)^n ≠ 1`), with `0 sorry` and `0 Real.*`:

1. **Cartan Reduction & Two-Sided Non-Degeneracy:**
   - `alpha_pow_mul_delta_pow_ev`: proves $\alpha^a \delta^a = \mathrm{ev}_q\bigl(\prod_{j < a} (1 + q^{2j+1} X)\bigr)$ with non-zero polynomial weight in $K[X]$.
   - `dualProduct_AB_DG_eq_ev` & `dualProduct_AG_DB_eq_ev`: reduces both $(\alpha^a \beta^m P(\zeta))(\delta^a \gamma^m Q(\zeta))$ and $(\alpha^a \gamma^m P(\zeta))(\delta^a \beta^m Q(\zeta))$ to $q^{am}\,\mathrm{ev}_q\bigl(W_{AD}(X) X^m P(q^{2a} X) Q(X)\bigr)$, proving left/right non-degeneracy from `cartan_pairing_nondegenerate'` and modular symmetry `haarState_AB_DG_comm` / `haarState_AG_DB_comm`.
2. **Unconditional Non-Zero Diagonal Haar Pairings (`∀ a m n : ℕ`, Both Orders):**
   - `haarState_compPoly_compPolyDG_diag_ne_zero`, `haarState_compPolyDG_compPoly_diag_ne_zero`, `haarState_compPolyAG_compPolyDB_diag_ne_zero`, and `haarState_compPolyDB_compPolyAG_diag_ne_zero` (plus reverse-order biorthogonality for $n \ne n'$).
3. **Full 4-Quadrant Peter–Weyl Basis & Haar Coordinate Formula:**
   - Proves boundary coincidences at $a = 0$ and $m = 0$, defines `peterWeylVec : (ℤ × ℤ × ℕ) → OqSU2 K q`, proves full Schur biorthogonality (`haarState_peterWeylVec_eq_zero_of_ne_dual`, `haarState_peterWeylVec_dual_ne_zero`), constructs `peterWeylBasis : Module.Basis (ℤ × ℤ × ℕ) K (OqSU2 K q)`, and proves the exact Haar Fourier–Peter–Weyl coordinate projection formula `peterWeylBasis_repr_apply`.

---

## 2. Bean `qou-t3nx` — Analytic $q$-Hankel Orthogonality, Unit Normalization, & Inversion (`QOU/Transcendental/Nuclear/QHankelOrthogonalityAndInversionReal.lean`)

Over $\mathbb{R}$ for $0 < p < 1$, $Q = p^2 = q_0^{-2}$ (`radial_base_inv_sphere_base`, inverse to the $\mathcal{O}_q(\mathrm{SU}(2))$ sphere Haar base $q_0^2$), and $0 < t \le 1$, with `0 sorry`:

1. **Analytic Hahn–Exton Series & Symmetric Two-Variable Kernel:**
   - `hahnExtonSeries_qdifference` & `hahnExtonSeries_satisfies_jacobi_form`: proves ratio-test convergence on all of $\mathbb{R}$ and discharges the lattice hypothesis of `QOU.Nuclear.QHankel.jacobi_form`.
   - `hahnExtonPhi_symm` & `qBesselLattice_uniform_bounds`: proves $\Phi(b, z; Q) = \Phi(z, b; Q)$ via Fubini and Euler's $q$-exponential zeroes $E_Q(Q^{-s}) = 0$, establishing uniform two-sided bounds including Gaussian $O(p^{(r+1)^2} \tau^{r+1})$ decay on the negative Jackson lattice $k = -(r + 1)$.
2. **Vanishing Boundary Casoratians & Full-$\mathbb{Z}$ Orthogonality:**
   - `casoratian_top_tendsto_zero`, `casoratian_bottom_tendsto_zero`, & `qhankel_orthogonality_int`: proves $\sum'_{k \in \mathbb{Z}} (p^2)^k J_\nu(p^{k+m}; p^2) J_\nu(p^{k+n}; p^2) = 0$ for all $m \ne n \in \mathbb{Z}$.
3. **Darboux Contiguity Shift, Tannery Collapse, Unit Normalization, & Inversion:**
   - `qBesselLattice_darboux_lower`, `qBesselLattice_darboux_raise`, `qhankel_normSq_darboux_step`, & `qhankel_unit_normalization`: proves $\sum'_{k \in \mathbb{Z}} (p^2)^k F_t(k)^2 = \sum'_{k \in \mathbb{Z}} (p^2)^k F_{p^m t}(k)^2$ and passes $m \to \infty$ by Tannery's theorem to prove $\sum'_{k \in \mathbb{Z}} (p^2)^k J_\nu(p^k; p^2)^2 = 1$.
   - `qhankel_kernel_orthonormal` & `qhankel_inversion_and_plancherel`: proves Kronecker orthonormality, Plancherel isometry, and exact $q$-Hankel transform inversion on $\mathbb{Z} \to_0 \mathbb{R}$.
