# Lean 4 Formalization of Knutson–Tao (1999) $n = 3$ Hive / Honeycomb Polytope, Saturation Theorem, Complete Weyl–Horn Inequalities, & $\mathrm{SU}(3)$ Tensor Decompositions (`knutson-tao1999`)

**Date:** 2026-12-31
**Branch:** `antigravity/w12-knutson-tao-1999-hive-saturation-lean`
**Lean File:** `QOU.Eightfold.KnutsonTaoHiveSaturationBridge` (`folio/quantum-observable-universe/lean/QOU/Eightfold/KnutsonTaoHiveSaturationBridge.lean`, Stage-`T2` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ`, registered additively in `QOU.lean`)
**Primary Bibliography Target:** `knutson-tao1999` (A. Knutson & T. Tao, *J. Amer. Math. Soc.* **12** (1999), 1055–1090, `arXiv:math/9807160`, `doi:10.1090/S0894-0347-99-00299-4`)

---

## Executive Summary

Provides a self-contained, unconditional, zero-placeholder Lean `v4.35.0` formalization of the **Knutson–Tao (1999) $n = 3$ hive / honeycomb model** unifying QOU's $\mathrm{SU}(3)$ colour and flavour Eightfold Way tensor decompositions and linking directly to the bibliography entry `knutson-tao1999` via `Ref: [knutson-tao1999]` and `Cited result: knutson-tao1999#theorem:1` / `knutson-tao1999#theorem:4`:

1. **10-Vertex $n = 3$ Hive Polytope (`Hive3`):** Triangular lattice array $h_{r,c}$ ($0 \le c \le r \le 3$, 10 vertices, 9 boundary partial sums of $(\lambda, \mu, \nu)$, 1 interior vertex $x = h_{2,1}$) subject to all **9 unit rhombus concavity inequalities** (3 horizontal-diagonal `A1..A3`, 3 down-left-diagonal `B1..B3`, 3 down-right-diagonal `C1..C3`).
2. **Exact Trace Conservation & Single-Interior-Variable Reduction (`hive3_trace_conservation`, `hive3_interior_interval_iff`, `hive3_ext_of_h21`, `hive3Mult_eq_and_pos_iff`):**
   - Proves $\sum \nu_i = \sum \lambda_i + \sum \mu_i$ and shows that a hive exists iff the single interior entry $x = h_{2,1}$ lies in the closed interval $[L(\lambda, \mu, \nu), U(\lambda, \mu, \nu)]$, where $L = \max(L_1, \dots, L_6)$ and $U = \min(U_1, U_2, U_3)$ are explicit linear forms in $(\lambda, \mu, \nu)$.
   - Yields the exact closed-form Littlewood–Richardson multiplicity $c^\nu_{\lambda\mu} = |\mathrm{Icc}(L, U)| = \max(0, U - L + 1)$ over $\mathbb{Z}$ with `0 < hive3Mult lam mu nu ↔ Nonempty (Hive3 ℤ lam mu nu)`.
3. **Exact Bijection with Dominance + Complete $n = 3$ Weyl–Horn Eigenvalue Inequalities (`hive3_iff_dominant_and_weyl_horn`, `weyl_horn_inequalities_of_hive3`):**
   - Proves that the $6 \times 3 = 18$ compatibility inequalities $L_i \le U_j$ split bijectively into the **6 dominance inequalities** ($\lambda_1 \ge \lambda_2 \ge \lambda_3$, $\mu_1 \ge \mu_2 \ge \mu_3$, $\nu_1 \ge \nu_2 \ge \nu_3$) and **all 12 $n = 3$ Weyl–Horn inequalities** (6 single-index $|K| = 1$ Weyl bounds + 6 two-index $|K| = 2$ Horn inequalities).
4. **Knutson–Tao Saturation Theorem for $n = 3$ (`knutson_tao_saturation_n3_ring`, `knutson_tao_saturation_n3`):**
   - Proves unconditionally over any strictly ordered commutative ring $R$ (and specialized to $\mathbb{Z}$ for any $N \ge 1$) that positive scaling homogeneity $L(N \cdot \lambda, N \cdot \mu, N \cdot \nu) = N L(\lambda, \mu, \nu)$ and $U(N \cdot \lambda, N \cdot \mu, N \cdot \nu) = N U(\lambda, \mu, \nu)$ implies:
     $$\mathrm{Nonempty}(\mathrm{Hive}_3(\mathbb{Z}, N\lambda, N\mu, N\nu)) \iff \mathrm{Nonempty}(\mathrm{Hive}_3(\mathbb{Z}, \lambda, \mu, \nu)).$$
5. **Unification of Standard Model $\mathrm{SU}(3)$ Colour & Flavour Tensor Decompositions:**
   - **`su3_triplet_tensor_triplet_hive`:** $3 \otimes 3 = 6 \oplus \bar{3}$ (each multiplicity $1$, unique interior entry $x = 2$).
   - **`su3_triplet_tensor_antitriplet_hive`:** $3 \otimes \bar{3} = 8 \oplus 1$ (each multiplicity $1$; $10$ excluded with multiplicity $0$).
   - **`su3_baryon_singlet_and_decuplet_hives`:** $3 \otimes 3 \otimes 3 = 10 \oplus 8 \oplus 8 \oplus 1$ (decuplet $1$, two mixed-symmetry baryon octets $1 + 1 = 2$, unique antisymmetric colour singlet $1$; $10 + 16 + 1 = 27 = 3^3$).
   - **`su3_adjoint_tensor_adjoint_mult2_octet`:** $8 \otimes 8 = 27 \oplus 10 \oplus \overline{10} \oplus 8_S \oplus 8_A \oplus 1$ with **two explicitly distinct integer hives** ($h_{2,1} = 4$ and $h_{2,1} = 5$) realizing the symmetric ($d_{abc}$) and antisymmetric ($f_{abc}$) octet couplings ($27 + 10 + 10 + 16 + 1 = 64 = 8^2$).

---

## Theorem & Verification Ledger

| Theorem | Mathematical Content | Scope |
|---|---|---|
| `hive3_trace_conservation` | $\sum \nu_i = \sum \lambda_i + \sum \mu_i$ | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` |
| `hive3_interior_interval_iff` | `Nonempty (Hive3 R lam mu nu) ↔ (nu.sum = lam.sum + mu.sum ∧ L ≤ U)` | Generic ordered ring `R` |
| `hive3_iff_dominant_and_weyl_horn` | Bijection with trace + dominance (6) + all 12 Weyl–Horn inequalities | Generic ordered ring `R` |
| `weyl_horn_inequalities_of_hive3` | All 12 Weyl–Horn inequalities implied by any `Hive3` | Generic ordered ring `R` |
| `knutson_tao_saturation_n3_ring` / `knutson_tao_saturation_n3` | Saturation: `Nonempty (Hive3 (N•λ) (N•μ) (N•ν)) ↔ Nonempty (Hive3 λ μ ν)` for $N \ge 1$ | Generic ordered ring `R` & `ℤ` |
| `hive3Mult_eq_and_pos_iff` | Closed-form multiplicity `c^ν_{λμ} = (U + 1 - L).toNat` & positivity iff `Nonempty` | `ℤ` |
| `su3_triplet_tensor_triplet_hive` | $3 \otimes 3 = 6 \oplus \bar{3}$ (mult $1, 1$) | `ℤ` |
| `su3_triplet_tensor_antitriplet_hive` | $3 \otimes \bar{3} = 8 \oplus 1$ (mult $1, 1$; $10$ excluded) | `ℤ` |
| `su3_baryon_singlet_and_decuplet_hives` | $3^{\otimes 3} = 10 \oplus 8 \oplus 8 \oplus 1$ ($10 + 2\cdot 8 + 1 = 27$) | `ℤ` |
| `su3_adjoint_tensor_adjoint_mult2_octet` | $8 \otimes 8 = 27 \oplus 10 \oplus \overline{10} \oplus 8_S \oplus 8_A \oplus 1$ (two hives $x \in \{4, 5\}$) | `ℤ` |

**Verification Gates:**
- Lean `v4.35.0` (`-j 1 -DautoImplicit=false -DwarningAsError=true`): **EXIT 0**
- Standard-kernel dependency check: standard Lean kernel only (`propext`, `Quot.sound` / `Classical.choice`; zero custom postulates)
- `lean-best-practices-lint --fail-on minor`: **0 critical / 0 major / 0 minor**
- `nonexact-compute-audit` (Lean): **`{}`** | Lean exactness scanner: **`[]`** | `no-orphan-lean-audit.py --check`: **EXIT 0** | `literature-first-check.py --base origin/main`: **EXIT 0**

---

## Literature

1. A. Knutson and T. Tao, "The honeycomb model of $\mathrm{GL}_n(\mathbb{C})$ tensor products I: Proof of the saturation conjecture," *J. Amer. Math. Soc.* **12**, 1055–1090 (1999), `arXiv:math/9807160`, `doi:10.1090/S0894-0347-99-00299-4` (`knutson-tao1999`).
2. A. Knutson, T. Tao, and C. Woodward, "The honeycomb model of $\mathrm{GL}_n(\mathbb{C})$ tensor products II: Puzzles determine facets of the Littlewood–Richardson cone," *J. Amer. Math. Soc.* **17**, 19–48 (2004), `arXiv:math/0107011`, `doi:10.1090/S0894-0347-03-00441-7`.
3. W. Fulton, "Eigenvalues, invariant factors, highest weights, and Schubert calculus," *Bull. Amer. Math. Soc.* **37**, 209–249 (2000), `arXiv:math/9908012`, `doi:10.1090/S0273-0979-00-00865-X`.
4. A. Horn, "Eigenvalues of sums of Hermitian matrices," *Pacific J. Math.* **12**, 225–241 (1962), `doi:10.2140/pjm.1962.12.225`.
5. H. Weyl, "Das asymptotische Verteilungsgesetz der Eigenwerte linearer partieller Differentialgleichungen (mit einer Anwendung auf die Theorie der Hohlraumstrahlung)," *Math. Ann.* **71**, 441–479 (1912), `doi:10.1007/BF01456804`.
6. A. S. Buch, "The saturation conjecture (after A. Knutson and T. Tao)," *Enseign. Math.* **46**, 43–60 (2000), `arXiv:math/9810180`.
