# Hard-Root Attack #6 Audit — `N12`: Global `11`-Partition Uniqueness of `{1, 2, 3}`, `Z ↔ H` $\mathbb{Z}_2$-Framing Parity Symmetry Breaking, & Custodial `F4` Quartic Locking

- **Date:** 2026-12-24
- **Branch:** `antigravity/attack-root-n12-partition-uniqueness-and-zh-framing-parity`
- **Status:** Pure Lean + 110/85-dps `python-flint` Witness + Audit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`; does **not** touch `intro-named-choices.md` or `named-choices-baseline.json`)
- **Lean 4.24.0 Module (Stage T2 constructive `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `local-classical`, `0` `by_contra`, `0` boundary tokens, `0/0/0` lint):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/N12PartitionUniquenessAndParityAttack.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N12PartitionUniquenessAndParityAttack.lean) (`8` theorems, including unified master capstone)
- **Certified Producer & Witness (`110`-dps `flint.arb` + `SymPy`, `85`-dps output):**
  - [`computations/standard_model/n12_partition_uniqueness_and_parity_probe.py`](../../computations/standard_model/n12_partition_uniqueness_and_parity_probe.py)
  - [`computations/standard_model/n12-partition-uniqueness-and-parity-attack.witness.json`](../../computations/standard_model/n12-partition-uniqueness-and-parity-attack.witness.json)

---

## 1. Executive Summary & Honest Verdict on `N12`

This attack pushes active N-choice **`N12`** (electroweak torus-link triplet $\{W, Z, H\} \leftrightarrow \{T(2,4), T(2,6), T(2,8)\}$) to its maximal algebraic closure and isolates its exact minimal residual atom:

### What Is Now 100% Algebraically Derived (Zero Free Choice!)
1. **Global `11`-Partition Uniqueness of `{1, 2, 3}` WITHOUT Even Assuming `len = 3` (`n12_exhaustive_eleven_partitions_of_six`):**
   - Across ALL `p(6) = 11` partitions of Bring's Euler capacity $-\chi(\Sigma_4) = 6$, **ONLY ONE** partition — `[3, 2, 1]` — has strictly distinct positive genera strictly below Bring's saturation bound $g(\Sigma_4) = 4$ (the other three strict partitions `[6]`, `[5, 1]`, `[4, 2]` all violate $g < 4$).
   - Thus, once the three distinct electroweak bosons $(W, Z, H)$ carry distinct sub-saturating genera summing to $-\chi(\Sigma_4) = 6$, **both the carrier count `len = 3` and the triple `{1, 2, 3}` are globally forced!**
   - Alternatively, without assuming distinctness, fixing `len = 3` and $g < 4$ leaves ONLY `{3, 2, 1}` and `{2, 2, 2}` among all `11` partitions, and strict Plancherel maximality uniquely selects `{3, 2, 1}`!
2. **Complete 3-Part Plancherel Total Order & Exclusion of `{4, 1, 1}` (`n12_three_part_plancherel_total_order`):**
   Across all three 3-part partitions of `6` (`{2,2,2}`, `{3,2,1}`, `{4,1,1}`), over every strictly ordered commutative ring with $q \cdot q^{-1} = 1$, $q > 1$:
   $$T_{321} - T_{222} = (q^2 - 1)^2(q^4 + q^{-8}) > 0, \qquad T_{411} - T_{321} = (q^2 - 1)^2(q^2 + 1)(q^4 + q^{-10}) > 0,$$
   yielding the strict global order $T_{222} < T_{321} < T_{411}$ and proving why Bring sub-saturation $g < 4$ is the exact wall excising `{4, 1, 1}` (which hits the chiral $g = 4$ weak-vertex saturation scale $T(3,5)$).
3. **Complete Breaking of `Z ↔ H` Swap Symmetry via Three Independent Intrinsic Invariants:**
   - **$\mathbb{Z}_2$ full-twist parity (`n12_z2_twist_parity_and_f15_yukawa_separation`):** Writing $T(2, 2m) = \sigma^{2m}$ ($m = g + 1$), $W$ has $m = 2$ (even), $Z$ has $m = 3$ (**ODD**, `3 % 2 = 1`), and $H$ has $m = 4$ (**EVEN**, `4 % 2 = 0`), uniquely distinguishing $H = T(2,8)$ from $Z = T(2,6)$ inside $\{3, 4\}$!
   - **`F15` Yukawa chirality separation & bar-involution disjointness (`n12_z2_twist_parity_and_f15_yukawa_separation`, `n12_bar_involution_splitting_uniqueness`):** $Y_8(q) - Y_6(q) = [3]_q h\bigl((q^2 - 1)(q^4 + 1 + q^{-4}) + q^{-6}\bigr) > 0$ unconditionally for $q > 1$, $[2]_q[3]_q Y_8 = [3]_q^2(q^8 - q^{-8})$ (`F11`), and whenever `2` is regular, $A_+ \cap A_- = \{0\}$ cleanly separates bar-even scalar/mass ($+1$) from bar-odd hypercharge ($-1$).
   - **Strict Plancherel monotonicity & unconditional custodial `F4` mass-hierarchy lock (`n12_strict_plancherel_monotonicity_and_convexity`, `n12_f4_custodial_quartic_locks_mH_gt_mZ`):** $2 < P_2 < P_4 < P_6 < P_8$ strictly (with strict convexity $(P_8 - P_6) - (P_6 - P_4) > 0$), while `F4`'s Goldstone-triplet Plancherel quartic $\lambda_{\mathrm{Pl}} = [3]_q^2 / 72$ obeys
     $$36(m_H^2 - m_Z^2) = v^2\bigl([3]_q^2 - 9(g^2 + g'^2)\bigr) > 0$$
     **unconditionally** for EVERY $q > 1$, $v \ne 0$, and $G = g^2 + g'^2 \le 1$ (at QOU's `#18946`/`#18954` point, $G \approx 0.5486$, giving $[3]_q^2 / (9 G) \approx 1.876\times$ margin!), eliminating the $\lambda = 0$ countermodel and locking $m_W^2 < m_Z^2 < m_H^2 \Longleftrightarrow P_4 < P_6 < P_8$!

### Exact Minimal Irreducible Residual Atom of `N12` (Honest Verdict)
With `{1, 2, 3}`, `Z ↔ H` parity breaking, and $m_W < m_Z < m_H$ ordering all algebraically derived, **only a single minimal two-part modelling atom remains in `N12`** (`n12_minimal_residual_atom_separation`):
1. **Carrier-class reading:** Assigning the massive electroweak bosons $(W, Z, H)$ to the two-component torus-link family $T(2, 2g+2)$ with distinct sub-saturating genera (or equivalently with `len = 3` and Plancherel action maximisation over `{2, 2, 2}`).
2. **Dependence on open free factor `F4`:** The quartic identification $\lambda_{\mathrm{Pl}} = [3]_q^2 / 72$ (which already has its own open F-table row `F4`; without it, $\lambda = 0$ flips $4(m_H^2 - m_Z^2) = -v^2 G < 0$).

Hence **`N12` cannot be silently retired as Derived today**, because the carrier-class reading and `F4` premise remain genuine modelling inputs — **but `N12` is now collapsed to its smallest possible irreducible atom**, and every combinatorial, parity, bar-involution, and mass-ordering clause inside `N12` is machine-checked!

---

## 2. Exhaustive Census of All `p(6) = 11` Partitions of `-\chi(\Sigma_4) = 6`

| # | Partition of `6` | `len` | $\max g_i$ | Sub-sat (`≤ 3`)? | Strictly decreasing? | Verdict |
|---:|---|---:|---:|:---:|:---:|---|
| 1 | `[6]` | 1 | 6 | No | Yes | Excluded (`g = 6 ≥ 4`) |
| 2 | `[5, 1]` | 2 | 5 | No | Yes | Excluded (`g = 5 ≥ 4`) |
| 3 | `[4, 2]` | 2 | 4 | No | Yes | Excluded (`g = 4 = g(Σ₄)`) |
| 4 | `[4, 1, 1]` | 3 | 4 | No | No | Excluded (`g = 4 = g(Σ₄)`, `T411 > T321`) |
| 5 | `[3, 3]` | 2 | 3 | Yes | No | Excluded (`len = 2 ≠ 3`, non-distinct) |
| **6** | **`[3, 2, 1]`** | **3** | **3** | **Yes** | **Yes** | **UNIQUE survivor (`{W, Z, H}`, `T321 > T222`)** |
| 7 | `[3, 1, 1, 1]` | 4 | 3 | Yes | No | Excluded (`len = 4 ≠ 3`, non-distinct) |
| 8 | `[2, 2, 2]` | 3 | 2 | Yes | No | Non-distinct minimiser (`T222 < T321`) |
| 9 | `[2, 2, 1, 1]` | 4 | 2 | Yes | No | Excluded (`len = 4`, non-distinct) |
| 10 | `[2, 1, 1, 1, 1]` | 5 | 2 | Yes | No | Excluded (`len = 5`, non-distinct) |
| 11 | `[1, 1, 1, 1, 1, 1]` | 6 | 1 | Yes | No | Excluded (`len = 6`, non-distinct) |

---

## 3. Formalized Lean 4 Theorems (`N12PartitionUniquenessAndParityAttack.lean`, `8` Theorems)

All `8` theorems compile constructively over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Classical`, `0` `local-classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms):

1. `n12_exhaustive_eleven_partitions_of_six` — exhaustive `p(6) = 11` filter + unbounded `∀ a b c : ℕ` classification.
2. `n12_three_part_plancherel_total_order` — exact factored `T_{222} < T_{321} < T_{411}`.
3. `n12_strict_plancherel_monotonicity_and_convexity` — exact factored `2 < P₂ < P₄ < P₆ < P₈` + strict convexity.
4. `n12_z2_twist_parity_and_f15_yukawa_separation` — `m = 2, 3, 4` (`3 % 2 ≠ 4 % 2`) + `Y₆ < Y₈` + `F11` lock.
5. `n12_bar_involution_splitting_uniqueness` — `A₊ ∩ A₋ = {0}` whenever `2` is regular.
6. `n12_f4_custodial_quartic_locks_mH_gt_mZ` — unconditional `m_W² < m_Z² < m_H²` for `q > 1, G ≤ 1`.
7. `n12_minimal_residual_atom_separation` — honest boundary witnesses (`[2, 2, 2]` and `λ = 0`).
8. `n12_hard_root_attack_master_certificate` — unified capstone combining all `7` theorems.

---

## 4. Literature References

1. **Bring, E. S. (1786); Klein, F. (1884).** *Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade.* Teubner, Leipzig. (Bring's genus-$4$ $S_5$ curve $\Sigma_4$, $-\chi(\Sigma_4) = 6$.)
2. **Frohman, C., & Gelca, R. (2000).** *Skein modules and the noncommutative torus.* Trans. Amer. Math. Soc. 352(10), 4877–4888. (Torus-link winding $W_{\mathrm{FG}}(n)$ and `F15` chirality sandwich.)
3. **Sikivie, P., Susskind, L., Voloshin, M., & Zakharov, V. (1980).** *Isospin breaking in technicolor models.* Nucl. Phys. B 173(2), 189–207. (Custodial $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \to \mathrm{SU}(2)_V$ symmetry fixing $\rho = M_W^2 / (M_Z^2 c_W^2) = 1$ at tree level.)
4. **Cornwall, J. M., Levin, D. N., & Tiktopoulos, G. (1974).** *Derivation of gauge invariance from high-energy unitarity bounds on the S matrix.* Phys. Rev. D 10(4), 1145–1167. (Goldstone equivalence theorem linking the custodial triplet $V_1$ to the Higgs quartic `F4`.)
5. **Jones, V. F. R. (1987).** *Hecke algebra representations of braid groups and link polynomials.* Ann. of Math. 126(2), 335–388. (Two-row Plancherel & Ocneanu–Jones Markov traces on $T(2, 2m)$.)
6. **Reshetikhin, N. Y., & Turaev, V. G. (1990).** *Ribbon graphs and their invariants derived from quantum groups.* Comm. Math. Phys. 127(1), 1–26. (Bar involution and framing factors on torus-link carriers.)
7. **Andrews, G. E. (1976).** *The Theory of Partitions.* Encyclopedia of Mathematics and Its Applications, Vol. 2, Addison-Wesley. (Classical integer partition enumeration $p(6) = 11$ and strict partition bounds.)
8. **Navas, S., et al. [Particle Data Group] (2024).** *Review of Particle Physics.* Phys. Rev. D 110, 030001. (Comparison-boundary electroweak boson masses $M_W, M_Z, m_H$ and $v_{\mathrm{weak}}$.)
