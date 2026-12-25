# N-Table Wave-4B Audit (`Salvage 2`: `N64 + N66 + N12`): Finite-$L_s$ Reeb-Slab Overlap, Bring $A_4^*$ `30 → 1` Chiral Species Lift, & $T(3, 5)$ Genus-4 Saturation

- **Date:** 2026-12-17
- **Tracking Issue:** `#15388`
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12.lean`
- **200/85-dps Probe:** `computations/standard_model/ntable_wave4b_a4star_slab_overlap_t35_probe.py`
- **Stamped Witness:** `computations/standard_model/ntable-wave4b-a4star-slab-overlap-t35.witness.json`
- **Calibration Discipline:** Zero fitted parameters beyond `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`). The substrate deformation parameter $q(x) > 1$ varies locally across cosmic and gravitational patches; $q_0$ serves solely as our local ambient patch benchmark.

---

## 1. Scope & Named-Choice Targets (`N64`, `N66`, and `N12`)

Wave-4B (`Salvage 2`) resolves three tightly linked discrete-substrate and topological questions across Named Choices `N64`, `N66`, and `N12`:

1. **Finite-$L_s$ Reeb-Slab Rational Möbius Overlap & Exponential Ginsparg–Wilson Defect (`N64 + N66`):** On a finite 5D Reeb slab of extent $L_s \in \mathbb{N}_{\ge 1}$, the Schur-complement / Möbius transfer reflection takes the rational form $s_{L_s}(q_i) = (1 - q_i^{2 L_s})/(1 + q_i^{2 L_s})$ ($q_i = q^{-1} \in (0, 1)$). How fast does the reflection-square residual $1 - s_{L_s}^2$ decay with $L_s$, and what is the exact non-commutative associative-ring Ginsparg–Wilson defect $D_{L_s}\Gamma + \Gamma D_{L_s} - D_{L_s}\Gamma D_{L_s}$ when $S_{L_s}^2 \neq 1$ and $[\Gamma, S_{L_s}] \neq 0$?
2. **Bring $A_4^*$ 5-Simplex Wilson Laplacian `30 → 1` Chiral Species Lift (`N64 + N66` Watch-Out):** On Bring's 5-direction permutohedral hyperdiamond lattice ($A_4^*$, whose $S_5$-invariant quadratic dispersion isotropy on $W_4$ was proved in `BringS5HyperplaneSchurQuadraticIsotropyN64`), the naive 4-gamma Dirac dispersion $\sum_{j=1}^5 e_j^\mu \sin p_j = 0$ on $\{p \in [0, 2\pi)^5 : \sum_{j=1}^5 p_j \equiv 0 \pmod{2\pi}\}$ possesses `30` zeros (`1` physical origin + `29` species doublers). Does the $S_5$-invariant 5-simplex Wilson Laplacian $W_{A_4^*}(c) = \sum_{j=1}^5 (2 - 2 c_j)$ lift **all `29`** non-origin zeros simultaneously ($W_{A_4^*} \ge 4$) without breaking $S_5$ rotational isotropy?
3. **`N12` $T(3, 5)$ Genus-4 Bring Saturation & Dual Exclusion from the 2-Strand Electroweak Doublet Triplet:** Among coprime torus knots $T(p, r)$ ($2 \le p < r$), which knots saturate Bring's curve genus $g(\Sigma_4) = 4$ ($2g = (p - 1)(r - 1) = 8$), and what structural invariants separate `N12`'s $T(3, 5)$ force-table knot from the sub-saturating 2-strand electroweak doublet link multiplet $\{T(2, 4), T(2, 6), T(2, 8)\}$?

---

## 2. Exact Mathematical Results Proved in Lean 4

All theorems in `QOU.StandardModel.BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12` compile with `-DwarningAsError=true`, `0` unproved goals, `0` custom axioms, `0` `ℝ`/`ℂ` or analytic imports, `0` `[Field]`/`field_simp`, and `0` array/grid or linear-space imports:

1. **Finite-`L_s` Reeb-Slab Rational Möbius Residual & Non-Commutative Ginsparg–Wilson Defect (`finite_slab_mobius_reflection_residual_and_strict_decay`, `finite_slab_ginsparg_wilson_defect_noncommutative`):**
   - Over `[CommRing R]` / `[IsStrictOrderedRing R]` with $q \cdot q_i = 1$, $1 < q$, and $1 \le L_s$, proves $(1 + q_i^{2 L_s})^2 - (1 - q_i^{2 L_s})^2 = 4 q_i^{2 L_s} > 0$, cleared upper bound $(1 + q_i^{2 L_s})^2 - (1 - q_i^{2 L_s})^2 < 4 q_i^{2 L_s}(1 + q_i^{2 L_s})^2$ ($0 < 1 - s_{L_s}^2 < 4 q_i^{2 L_s}$), and cleared strict exponential decay in $L_s$ via the universal factorization
     $$4 q_i^{2 L_s}(1 + q_i^{2(L_s+1)})^2 - 4 q_i^{2(L_s+1)}(1 + q_i^{2 L_s})^2 \;=\; 4 q_i^{2 L_s}(1 - q_i^2)(1 - q_i^{4 L_s + 2}) > 0.$$
   - Over **any** non-commutative associative `[Ring A]` with $\Gamma^2 = 1$ and arbitrary $S \in A$ ($[\Gamma, S]$ unconstrained), proves for both $D_S = 1 + \Gamma S$ and $D_{S,-} = 1 - \Gamma S$:
     $$D_S \Gamma + \Gamma D_S - D_S \Gamma D_S \;=\; \Gamma (1 - S^2),$$
     vanishing identically when $1 - S^2 = 0$.
2. **Bring $A_4^*$ 5-Simplex Wilson Laplacian `30 → 1` Chiral Species Lift (`a4star_wilson_nonneg_and_zero_iff_origin`, `a4star_non_origin_zeros_wilson_ge_four`, `a4star_thirty_to_one_chiral_species_lift`):**
   - On any algebraic 5-torus point $c, s : \mathrm{Fin}\,5 \to R$ ($c_j^2 + s_j^2 = 1$), proves $-1 \le c_j \le 1$, $0 \le 2 - 2 c_j$, $0 \le W_{A_4^*}(c)$, and
     $$W_{A_4^*}(c) = 0 \;\iff\; (\forall j,\; c_j = 1) \;\iff\; (\forall j,\; c_j = 1 \land s_j = 0).$$
   - Proves over `[IsStrictOrderedRing R]` that $4 \le W_{A_4^*}(c)$ holds across every non-origin zero family:
     - Any mode with at least one $\pi$-component ($c_{j_0} = -1$, covering all `15` zero-sum $\pi$-corners) satisfies $4 \le W_{A_4^*}(c)$;
     - Any $C_5$-balanced mode ($\sum_{j=1}^5 c_j = 0$, including $\pm\frac{2\pi}{5}(0, 1, 2, 3, 4)$) satisfies $W_{A_4^*}(c) = 10$;
     - Any $\pi/3$-family mode ($2 c_0 = 2 c_1 = 2 c_2 = 2 c_3 = 1$, $2 c_4 = -1$, covering all `10` $\pi/3$-type zeros up to $S_5$ permutation) satisfies $W_{A_4^*}(c) = 7$;
     - Any fifth-root diagonal mode ($c_0 = \dots = c_4 = c_*$ with cleared minimal polynomial $4 c_*^2 + 2 c_* - 1 = 0$, covering both $\pm 2\pi/5$ and $\pm 4\pi/5$ pairs) satisfies $(W_{A_4^*}(c) - 6)(19 - W_{A_4^*}(c)) = 11$ and hence $6 < W_{A_4^*}(c) < 19$ ($4 \le W_{A_4^*}(c)$ with `0` square-root or field imports!).
   - Consequently, for $0 < r$ and $0 < M_0 < \min(1, 4r)$, $M_{\mathrm{eff}}(\text{origin}) = M_0 \in (0, 1)$ traps **strictly `1`** normalizable chiral zero-mode while $M_{\mathrm{eff}}(c) \le M_0 - 4r < 0$ (`1 - M_{\mathrm{eff}}(c) > 1`) expels **all `29`** non-origin zeros while preserving full $S_5$ symmetry.
3. **`N12` $T(3, 5)$ Genus-4 Bring Saturation & Electroweak Doublet Separation (`torus_knot_genus_four_iff_t29_or_t35`, `torus_knot_genus_le_four_classification`, `sub_saturating_two_strand_electroweak_triplet_and_t35_exclusion`):**
   - For $2 \le p < r$ with $\gcd(p, r) = 1$:
     - $(p - 1)(r - 1) = 8$ ($g(T(p, r)) = 4 = g(\Sigma_4)$) holds **iff** $(p, r) \in \{(2, 9), (3, 5)\}$;
     - $(p - 1)(r - 1) \le 8$ holds **iff** $(p, r) \in \{(2, 3), (2, 5), (2, 7), (3, 4), (2, 9), (3, 5)\}$.
   - Within the 2-strand doublet sector ($p = 2 = \mathrm{rank}\,\tau(V_0)$ from `N46`), sub-saturating even 2-strand torus links ($k \ge 2$, $g_{\mathrm{link}}(T(2, 2k)) = k - 1 < 4$) are uniquely $2k \in \{4, 6, 8\}$ (`{T(2, 4), T(2, 6), T(2, 8)}`), whereas $T(3, 5)$ is excluded by both strand rank $3 > 2$ and Bring genus saturation $g(T(3, 5)) = 4$.

---

## 3. Literature Checked

1. **Creutz, M. (2008), *Four-dimensional graphene and chiral fermions*, Journal of High Energy Physics 2008(04), 017 (arXiv:0712.1201); Boriçi, A. (2008), *Minimally doubled fermion revival*, Physical Review D 78(7), 074504:** Four-dimensional hyperdiamond / $A_4^*$ 5-bond lattice geometry generated by centered regular 4-simplex vectors $\sum_{j=1}^5 e_j = 0$ and $S_5$ point-group isotropy of quadratic lattice operators.
2. **Bedaque, P. F., Buchoff, M. I., Tiburzi, B. C., & Walker-Loud, A. (2008), *Search for fermion actions on hyperdiamond lattices*, Physical Review D 78(1), 017502 (and Phys. Lett. B 662, 449):** Classification of species doublers on 4D $A_4^*$ / hyperdiamond naive fermion actions ($\sin p_1 = \dots = \sin p_5$) and lifting of non-origin zeros by $S_5$-invariant scalar Wilson terms.
3. **Shamir, Y. (1993), *Chiral fermions from lattice boundaries*, Nuclear Physics B 406(1–2), 90–106; Neuberger, H. (1998), *Vector-like gauge theories with almost massless fermions on the lattice*, Physical Review D 57(9), 5417–5433; Brower, R. C., Neff, H., & Orginos, K. (2017), *The Möbius domain wall fermion algorithm*, Computer Physics Communications 220, 1–19:** Finite-$L_s$ 4D boundary Schur-complement effective operator $D_{L_s} = 1 + \gamma_5 S_{L_s}$ with rational sign function $S_{L_s} = (T^{-L_s} - T^{L_s})/(T^{-L_s} + T^{L_s}) = \tanh(L_s \ln T^{-1})$ and exponential Ginsparg–Wilson defect $\propto e^{-2 \alpha L_s}$.
4. **Milnor, J. (1968), *Singular Points of Complex Hypersurfaces*, Annals of Mathematics Studies 61, Princeton University Press (§10):** Milnor fibration and exact Seifert genus formula $g(T(p, r)) = (p - 1)(r - 1)/2$ for coprime algebraic torus knots $z_1^p + z_2^r = 0$, together with $\chi = 2 - 2g - \mu$ for $\mu$-component torus links.

---

## 4. 200/85-dps Symbolic & Numerical Verification

Evaluated at `WORK_DPS = 200`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` at our local ambient patch benchmark (`q0Anchor = "proton"`):
$$q_0 = 1.109978582751380807591669095610768879874499121873578736072814240181798963574483021137\dots$$

### 4.1 Finite-$L_s$ Reeb-Slab Rational Möbius Ginsparg–Wilson Defect

| Slab Extent $L_s$ | Exact Reflection Residual $1 - s_{L_s}(q_0)^2$ | Upper Bound $4 q_0^{-2 L_s}$ | `4 × 4` Non-Commuting Defect Identity Residual |
|---:|---:|---:|---:|
| `8` | `5.33503674073854544243e-1` | `7.53401370987166533143e-1` | `1.63e-201` |
| `16` | `1.32346624993535509142e-1` | `1.41903406451335534488e-1` | `3.27e-201` |
| `32` | `5.02149676761883741374e-3` | `5.03414419062323384724e-3` | `8.17e-202` |
| `64` | `6.33563186280138968636e-6` | `6.33565193299641355066e-6` | `0.0` |
| `410` | `2.78028138413058964475e-37` | `2.78028138413058964475e-37` | `1.63e-201` |
| `470` | `1.01469813723429038032e-42` | `1.01469813723429038032e-42` | `1.63e-201` |
| `945` | `9.06708619178335558676e-86` | `9.06708619178335558676e-86` | `0.0` |

### 4.2 Complete `30`-Zero Analytic Census of Naive 4-Gamma $A_4^*$ Dispersion (`30 → 1` Lift)

| Zero Family on $\{p \in [0, 2\pi)^5 : \sum p_j \equiv 0 \pmod{2\pi}\}$ | Count (`∑ = 30`) | Exact $W_{A_4^*}(p)$ | $1 - M_{\mathrm{eff}}(p)$ at $M_0 = 1 - q_0^{-1}, r = 1$ | Reeb Boundary Fate |
|---|---:|---|---:|---|
| Physical Origin $(0,0,0,0,0)$ | **`1`** | `0` | `0.90091828395574149216... < 1` | **Trapped chiral zero-mode** |
| Diagonal Fifth-Root $\pm(2\pi/5)^5$ | `2` | $\frac{25 - 5\sqrt{5}}{2} = 6.90983005625052575897\dots$ | `7.81074834020626725113... > 1` | Expelled |
| $\pi/3$-Family $\pm S_5(\pi/3, \pi/3, \pi/3, \pi/3, 2\pi/3)$ | `10` | `7` | `7.90091828395574149216... > 1` | Expelled |
| Two-$\pi$ Corners $S_5(0, 0, 0, \pi, \pi)$ | `10` | `8` | `8.90091828395574149216... > 1` | Expelled |
| Four-$\pi$ Corners $S_5(0, \pi, \pi, \pi, \pi)$ | `5` | `16` | `16.90091828395574149216... > 1` | Expelled |
| Diagonal Fifth-Root $\pm(4\pi/5)^5$ | `2` | $\frac{25 + 5\sqrt{5}}{2} = 18.09016994374947424102\dots$ | `18.99108822770521573318... > 1` | Expelled |
| *(Contrast)* $C_5$-Balanced Orbits $\pm\frac{2\pi}{5}(0,1,2,3,4)$ | *(2)* | `10` | `10.90091828395574149216... > 1` | Expelled |

Maximum naive 4-gamma dispersion residual across all `30` exact points: `1.58688e-201`; minimum non-origin $W_{A_4^*}$: `6.909830056250525758977065828171809411398454100971185689322756886473697685905487751464 > 4`.

---

## 5. Honest Epistemic Register & Remaining Premise Boundary

- **Promoted to Unconditional Ring / Arithmetic Theorems:**
  1. Division-free cleared Möbius reflection residual $(1 + q_i^{2 L_s})^2 - (1 - q_i^{2 L_s})^2 = 4 q_i^{2 L_s}$, strict exponential $L_s$-decay, and non-commutative `[Ring A]` Ginsparg–Wilson defect identity $D_S\Gamma + \Gamma D_S - D_S\Gamma D_S = \Gamma(1 - S^2)$;
  2. Unique physical-origin vanishing of $W_{A_4^*}$ on the algebraic 5-torus, universal lower bound $W_{A_4^*} \ge 4$ across all `29` non-origin naive hyperdiamond zeros and $C_5$-balanced orbits, and `30 → 1` chiral boundary localization without breaking $S_5$ isotropy;
  3. Exact genus-4 Bring saturation classification $g(T(p, r)) = 4 \iff (p, r) \in \{(2, 9), (3, 5)\}$ and dual exclusion ($p = 3 > 2$, $g = 4 \not< 4$) of $T(3, 5)$ from the sub-saturating 2-strand electroweak triplet $\{T(2, 4), T(2, 6), T(2, 8)\}$.
- **Isolated in Zero-Instance Premise Class (`Wave4BA4StarSlabAndForceKnotPremise`):**
  - Interacting non-abelian chiral gauge anomaly cancellation on the finite-slab Bring $A_4^*$ overlap lattice (`N64 + N66`) and the dynamical force-carrier assignment of $T(3, 5)$ (`N12`) remain explicitly isolated (`selected = "none"`, `0` global instances).

---

## 6. QA & Strangler Ratchet Summary

- Single-file Lean 4 verification (`-DwarningAsError=true` + `#print axioms`): `0` `sorry`, `0` warnings, `0` custom axioms.
- `lean-best-practices-lint.py --diff`: `critical=0, major=0, minor=0`.
- `probe-float64-guard.py --strict --diff` & `nonexact-compute-audit.py --check`: `clean` (`0` float64 entry points, `QOU_WITNESS_STRICT_FLOAT64=1`).
- `strangler-ratchet-diff.py --base origin/main`: `14/14` ratchets clean (`0` new strangler crossings).
- `kg-update-check.sh --check`: `KG-UPDATE: PASS` (`4` net-new `A` files only).
