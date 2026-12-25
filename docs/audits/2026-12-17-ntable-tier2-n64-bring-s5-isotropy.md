# N-Table Tier 2A Derivation Audit — Root `N64` Bring `S_5` Irreducible 4D `W_4` Schur Quadratic Isotropy and Parity `O(a^2 k^4)` Dispersion Theorem

**Tracking Issue:** `#15357`  
**Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BringS5HyperplaneSchurQuadraticIsotropyN64.lean`  
**85-dps Probe & Witness:** `computations/standard_model/ntable_tier2_n64_bring_s5_isotropy_probe.py` -> `computations/standard_model/ntable-tier2-n64-bring-s5-isotropy.witness.json`  
**Calibration & Anti-Fit Scope:** $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ only (`fitted_parameters = 0`, `selected = "none"`).

---

## 1. Executive Summary & Exact Ring-First Theorems

Root Named Choice `N64` (*Long-wavelength effective action*) previously required a conditional point-group reflection input — adopting the 4D hypercubic group $B_4 = (\mathbb{Z}/2)^4 \rtimes S_4$ whose per-axis coordinate reflections $k_\mu \mapsto -k_\mu$ rested on the open Osterwalder–Schrader / Reeb reflection conjecture — in order to kill the anisotropic off-diagonal quadratic drift $b(\sum_{\mu=1}^4 k_\mu)^2$ left free by bare $S_4$ coordinate permutations on $R^4$.

In `BringS5HyperplaneSchurQuadraticIsotropyN64.lean`, we prove over arbitrary commutative rings `[CommRing R]` and strict ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (zero unproved goals, zero custom axioms, zero division rings, zero continuum analytic imports, `lean-best-practices-lint`: `0` critical, `0` major, `0` minor) that **Bring's native automorphism group $\mathrm{Aut}(\Sigma_4) = S_5$ acting on the 4D $A_4$ zero-sum hyperplane $W_4 = \{x \in R^5 : \sum_{i=1}^5 x_i = 0\}$, paired with global `N32` parity inversion $k \mapsto -k$, forces exact quadratic spatial isotropy and pushes all rotational anisotropy to $O(a^2 k^4)$ with ZERO per-axis Osterwalder–Schrader reflection premise**:

1. **2-Transitivity Classification of $S_5$-Invariant Quadratic Coefficients (`s5_swap_invariant_coeffs_classify`):**
   - For any coefficient family `c : Fin 5 → Fin 5 → R` invariant under coordinate transpositions (`Equiv.swap i j`), every diagonal entry satisfies $c_{ii} = c_{00}$ and every off-diagonal entry satisfies $c_{ij} = c_{01}$ ($i \neq j$), reducing the 25-term bilinear form $Q_c(x) = \sum_{i,j} c_{ij} x_i x_j$ on $R^5$ to $c_{00} \sum_{i=1}^5 x_i^2 + 2 c_{01} \sum_{1 \le i < j \le 5} x_i x_j$.

2. **Coordinate-Permutation Schur Uniqueness on $W_4$ (`five_coord_newton_polarization_identity`, `s5_invariant_quadratic_unique_on_w4`):**
   - By Newton's 5-coordinate polarization identity $(\sum_{i=1}^5 x_i)^2 = \sum_{i=1}^5 x_i^2 + 2 \sum_{1 \le i < j \le 5} x_i x_j$, restricting to $W_4$ ($\sum_{i=1}^5 x_i = 0$) forces $2 \sum_{1 \le i < j \le 5} x_i x_j = -\sum_{i=1}^5 x_i^2$.
   - Consequently, for every $a, b \in R$ and $x \in W_4$, $2(a \sum x_i^2 + b \sum_{i<j} x_i x_j) = (2a - b)\sum_{i=1}^5 x_i^2$, and for every transposition-invariant $c : \mathrm{Fin}\,5 \to \mathrm{Fin}\,5 \to R$,
     $$Q_c(x) = (c_{00} - c_{01}) \sum_{i=1}^5 x_i^2 \quad \text{on } W_4$$
     **without dividing by $2$** (valid even in characteristic $2$). Thus $\dim \mathrm{Hom}_{S_5}(\mathrm{Sym}^2 W_4, \mathbf{1}) = 1$: every $S_5$-invariant quadratic dispersion symbol on $W_4$ is uniquely proportional to the isotropic Euclidean norm $\sum_{i=1}^5 k_i^2|_{W_4}$, contrasting bare $S_4$ permutations on $R^4$ where $(\sum_{\mu=1}^4 u_\mu)^2$ and $\sum_{\mu=1}^4 u_\mu^2$ have non-zero Wronskian determinant $16 \cdot 2 - 4 \cdot 0 = 32$.

3. **Global Parity (`N32`: $k \mapsto -k$) Elimination of Cubic Anisotropy & $A_4$ Quartic Dispersion (`parity_eliminates_cubic_s5_invariant`, `parity_on_w4_forces_cubic_coeff_zero`, `a4_root_lattice_quadratic_and_quartic_moments_on_w4`):**
   - While $S_5$ on $W_4$ admits a single cubic invariant $P_3(k) = \sum_{i=1}^5 k_i^3$, global parity inversion $k \mapsto -k$ (`N32`) preserves $W_4$, leaves $S_2(k)$ and $S_4(k)$ invariant, and negates $P_3(-k) = -P_3(k)$, forcing $2 c_3 P_3(k) = 0$ (and $c_3 = 0$ over any strict ordered ring via $k_{\mathrm{test}} = (2, -1, -1, 0, 0) \in W_4$ with $P_3(k_{\mathrm{test}}) = 6 > 0$). Moreover, across all $20$ directed roots $\Phi(A_4) = \{\pm(e_i - e_j)\}$, antipodal pairs cancel $\sum_{\alpha \in \Phi(A_4)} (k \cdot \alpha)^3 = 0$ identically.
   - Across the $10$ positive root axes $\Phi^+(A_4) = \{e_i - e_j : 1 \le i < j \le 5\}$ on $W_4$:
     $$\sum_{1 \le i < j \le 5} (k_i - k_j)^2 = 5 \sum_{i=1}^5 k_i^2, \qquad \sum_{1 \le i < j \le 5} (k_i - k_j)^4 = 5 \sum_{i=1}^5 k_i^4 + 3 \Bigl(\sum_{i=1}^5 k_i^2\Bigr)^2,$$
     giving the exact cosine dispersion $\sum_{\alpha \in \Phi^+(A_4)} (1 - \cos(a k \cdot \alpha)) = \frac{5}{2} a^2 |k|^2 - \frac{a^4}{24}(5 S_4(k) + 3 |k|^4) + O(a^6 |k|^6)$ (`85`-dps residual $9.14 \times 10^{-100}$ across 8 distinct directions in $W_4$).
   - Furthermore, the normalized fourth-moment directional variation across $W_4$ — bounded between the $A_4$ simplex vertex $w_{\max} = (4,-1,-1,-1,-1)$ ($25/4$, normalized $5/4$) and balanced face $w_{\min} = (3,3,-2,-2,-2)$ ($25/6$, normalized $5/6$), spread $5/12$ — is **$3.6\times$ tighter** than on the 4D hypercubic lattice $\mathbb{Z}^4$ (normalized range $[1/2, 2]$, spread $3/2$).

4. **Chaining with Tier-1A `N65` (`joint_n64_n65_w4_isotropic_dispersion_and_pole`):**
   - Combining `N64` on $W_4$ with Tier-1A `N65` ($m_{\mathrm{lat}}^2 = (q - 1)^2 q^{-1} > 0$, $(z - q)(z - q^{-1}) = z^2 - (2 + m_{\mathrm{lat}}^2)z + 1$, $a/\xi = \ln q$) across locally varying patches $q(x) > 1$ (where $q_0 \approx 1.10997858275$ is solely our local ambient solar/galactic patch benchmark) suppresses relative rotational kinetic anisotropy at $|k| = 1/\xi$ to $\frac{5}{144}(\ln q)^2$ (`3.7773e-4`, i.e. `0.038%`, at $q_0$, versus `6.8044e-4` on $\mathbb{Z}^4$).

---

## 2. Five-Patch Varying-$q(x)$ Rotational Anisotropy Profile at $|k| = 1/\xi$ (85-dps Witness Summary)

| Patch Label | $q(x)$ | $(a/\xi)^2 = (\ln q)^2$ | Exact $A_4$ Rel. Anisotropy | Leading $\frac{5}{144}(\ln q)^2$ | Hypercubic $\frac{1}{16}(\ln q)^2$ |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `near_horizon_21_20` | `1.05000000` | `0.00238048` | `0.00008264` | `0.00008266` | `0.00014878` |
| `sub_local_27_25` | `1.08000000` | `0.00592300` | `0.00020558` | `0.00020566` | `0.00037019` |
| `local_ambient_benchmark_q0` | `1.10997858` | `0.01088699` | `0.00037773` | `0.00037802` | `0.00068044` |
| `moderate_cusp_8_7` | `1.14285714` | `0.01783063` | `0.00061835` | `0.00061912` | `0.00111441` |
| `deep_cusp_6_5` | `1.20000000` | `0.03324115` | `0.00115154` | `0.00115421` | `0.00207757` |

---

## 3. Literature Checked

1. **J. E. Humphreys**, *"Reflection Groups and Coxeter Groups"*, Cambridge University Press (1990), Ch. 2 — construction of the $A_4$ root system $\Phi(A_4) = \{e_i - e_j : 1 \le i \neq j \le 5\}$ in the 4D zero-sum hyperplane $W_4 \subset \mathbb{R}^5$ with Weyl group $W(A_4) \cong S_5$.
2. **W. Fulton and J. Harris**, *"Representation Theory: A First Course"*, Springer (1991), Lecture 4 — irreducibility of the 4-dimensional standard representation $W_4$ of $S_5$ and plethysm decomposition $\mathrm{Sym}^2(W_4) \cong \mathbf{1} \oplus W_4 \oplus V_{(3,2)}$ ($\dim \mathrm{Hom}_{S_5}(\mathrm{Sym}^2 W_4, \mathbf{1}) = 1$).
3. **J. H. Conway and N. J. A. Sloane**, *"Sphere Packings, Lattices and Groups"*, 3rd ed., Springer (1999), Ch. 4 §6 — $A_4$ root lattice shell moments, dual weight lattice $A_4^*$ extrema, and higher isotropy relative to $\mathbb{Z}^4$.
4. **K. Symanzik**, *"Continuum limit and improved action in lattice theories (I)"*, Nuclear Physics B **226** (1983) 187–204 — $O(a^2 k^4)$ rotational symmetry breaking in parity-even lattice actions.

---

## 4. Six-Part Decision Summary (Owner-Approved N-Table Tier 2A Narrowing of Root `N64`)

### Resolved Scope Update on Root Named Choice `N64` (Eliminating the Per-Axis Osterwalder–Schrader Reflection Conditional)

This record documents the owner-approved Tier-2A narrowing of root Named Choice `N64` (*Long-wavelength effective action*) under Milestone `qou-nt00`.

- **Option 1 (Approved by Owner Tap `2026-12-17` — Adopt Bring's $S_5$ Action on $W_4$ + `N32` Global Parity to Discharge `N64`'s Quadratic-Isotropy Conditional):**
  - *What it means:* Prove quadratic spatial isotropy and $O(a^2 k^4)$ rotational anisotropy bounds directly from $\mathrm{Aut}(\Sigma_4) = S_5$ coordinate permutations on $W_4$ plus global parity $k \mapsto -k$ (`N32`), removing `N64`'s reliance on an unproved per-axis Osterwalder–Schrader reflection premise while retaining `N64` itself solely as the honest finite-$q(x)$ long-wavelength effective-action regime premise ($\lambda_{\mathrm{wave}} \gg \xi$).
  - *What it costs:* Four net-new verification files on this Ready PR (`BringS5HyperplaneSchurQuadraticIsotropyN64.lean`, `ntable_tier2_n64_bring_s5_isotropy_probe.py`, `.witness.json`, and this audit report; `0` edits to existing tracked prose files on this branch so sibling prose updates merge cleanly).
  - *What it risks:* Zero changes to any calibrated anchor $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ or `ACCURACY.md` scorecard prediction; improves rotational quartic anisotropy at $|k| = 1/\xi$ from $6.80 \times 10^{-4}$ ($\mathbb{Z}^4$) to $3.78 \times 10^{-4}$ ($A_4$).
  - *What it commits to:* Commits the 4D spatial point-group symmetry of the long-wavelength effective action to Bring's native $S_5 \times \{\pm 1\}$ action on $W_4$ rather than an external hypercubic per-axis reflection postulate.
- **Option 2 (Not Chosen — Keep Hypercubic $B_4$ Per-Axis Reflections as an Open Conditional Inside `N64`):**
  - *What it means:* Leave quadratic spatial isotropy in `N64` conditional on the unproved Osterwalder–Schrader / Reeb per-axis reflection conjecture.
  - *What it costs:* Zero new files, but leaves an unnecessary open conditional attached to `N64` when $\mathrm{Aut}(\Sigma_4) = S_5$ already forces $\dim \mathrm{Hom}_{S_5}(\mathrm{Sym}^2 W_4, \mathbf{1}) = 1$.
  - *What it risks:* Overstates the unproven assumptions needed for isotropic $k^2$ kinetic propagation in Standard-Model Rows 2, 3, and 33.
  - *What it commits to:* Nothing; leaves `N64` carrying a redundant reflection premise.

**Default prior to owner tap:** Option 2.  
**Blast radius:** Zero existing Lean modules, witnesses, or `ACCURACY.md` scorecard rows are modified on this branch; downstream consumers are `intro-named-choices.md` row `N64` and long-wavelength kinetic blocks in `QOU/Units/HeckeLongWavelength.lean` and Standard-Model Rows 2, 3, and 33.  
**Judgement & Status:** **Option 1** is proved over `[CommRing R]` in `BringS5HyperplaneSchurQuadraticIsotropyN64.lean` and approved by owner tap (`2026-12-17`).
