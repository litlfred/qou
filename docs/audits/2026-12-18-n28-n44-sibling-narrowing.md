# N28 and N44 narrowed after the sibling follow-ups (2026-12-18)

Owner card tap 2026-12-18 23:22Z, verbatim option: *"Both, in a new PR"* on "Apply the siblings' narrower wording to N28 and N44?". Lean: `QOU/PreTranscription/T2BimoduleMetricRatio.lean`, `T2NoBicovariantQLC.lean`, `T2N44CellGluingLayers.lean`. The symbolic (sympy over Q(q)) and numerical scripts behind the N28 conditions and the N44 class counts are kept in the project files (ntable-pullback-duals-2026-12-18/n28-sibling/scripts and n44-sibling/scripts), not in the repo. What they establish is marked below as computed, not formalised.

## N28

**Scope.** This note works on Woronowicz's 4D bicovariant calculus Γ_1(u) on O(SL_q(2)), with q transcendental. That calculus is the coframe that N28 now derives (PR 15649). The note asks which of the remaining N28 pieces (the metric, the connection, the Ricci lift i: Ω² → Ω¹⊗Ω¹, and the soldering) are forced. It does not change N28 or the repo.

**Sources read (TeX, fetched from arxiv.org/e-print into /tmp/lit/):**
- **[HS96]** Heckenberger, Schmüdgen, *Levi-Civita connections on the quantum groups SL_q(N), O_q(N) and Sp_q(N)*, arXiv q-alg/9512001 (Comm. Math. Phys. 185 (1997) 177–196). Results used:
  - Lemma `l-invmetrika`: the invariant metrics.
  - Corollary `f-symmmetrik`: every invariant metric is σ-symmetric.
  - Lemma `l-zusa`: dim BC(Γ) = 5 for N = 2.
  - Theorem `t-lcza`: a unique Levi-Civita connection exists for every invariant metric.
  - Lemma `l-sigmamatrix`: the formula for σ.
  - The paper covers Γ_{±,z} on SL_q(2) with z² = q² (Section 2). Γ_{+,1} = Γ_+ is our Γ_1(u).
- **[M20]** S. Mukhopadhyay, *Levi-Civita connection for SU_q(2)*, arXiv 2003.14196. Results used:
  - Prop. `26thjan20201`: σ is diagonalisable, with minimal polynomial (σ−1)(σ+q²)(σ+q⁻²) and eigenspace dimensions 10/3/3.
  - Thm. `31stmar20201`: ∇₀ = −(∧|_F)⁻¹∘d is a bicovariant torsion-free connection.
  - Thm. `14thfeb20201`: for the 4D_± calculi, every bi-invariant pseudo-Riemannian metric has a unique bicovariant Levi-Civita connection, for all but finitely many q.
- **[BM19]** Bhowmick, Mukhopadhyay, arXiv 1912.04689. Their compatibility notion (Def. 6.1/6.3) coincides with HS's only for cocycle deformations (Prop. `25thnov20191`), and their Ω² agrees with HS's here: the only σ-eigenvalue tending to 1 is 1 itself (Remark `28thnov20191`).
- **[BM19b]** Bhowmick, Mukhopadhyay, arXiv 1911.06036. HS-type metrics are only one-sided linear. Bilinear (bimodule) metrics are a special case: Prop. `25thjune202`, which uses them as duality morphisms.
- **Not read:** Beggs–Majid, *Quantum Riemannian Geometry* (Springer 2020). Anything below attributed to it is from memory and unverified:
  - QLC := a bimodule connection, torsion-free, with ∇g = 0;
  - the metric is central;
  - Ricci = ((,)⊗id)(id⊗i⊗id)(id⊗R_∇)g.

**Method.** I built the bicovariant bimodule structure of Γ_1(u) from HS's formulas (z = q, R̂ the FRT Hecke matrix) and checked it:
- f(det_q) = 1 and the RTT relation hold;
- the σ computed directly from f equals HS Lemma `l-sigmamatrix`;
- σ satisfies the braid relation and the cubic.

The right comodule (Ad) action comes from the FRT functionals L^±. That action is validated by three checks: HS's 2-parameter family is exactly the Ad-invariant forms, End_Ad(V) is 2-dimensional (1⊕3), and End_Ad(V⊗V) is 14-dimensional. One internal cross-check failed: the product l⁺κ(l⁻) in my L^± conventions does not reproduce HS's f. The L^± are used only to generate the Ad action, so this does not affect the results.

All statements are about left-invariant data. A bicovariant bimodule map is the same thing as a Yetter–Drinfeld (YD) map on the left-invariant parts (Woronowicz). The exact statements are symbolic in q (sympy, over ℚ(q)). Dimension counts were done numerically at q ∈ {0.8, 1.02, 1.1, 1.3, 1.7}. Scripts are in `scripts/`; they write intermediate files to /tmp/n28work/.

## 1. Bicovariant metrics: 2 parameters one-sided, 1 parameter as a bimodule map

**HS family.** [HS96, Lemma `l-invmetrika`] gives the invariant metrics as
g(η_ij⊗η_kl) = q^{2j}α δ_il δ_jk + β δ_ij δ_kl, with s = q⁻²+q⁻⁴, nondegenerate iff α ≠ 0 and α+sβ ≠ 0.
- This is the expected 2-parameter family (Ad: 1⊕3, one scale on each part).
- HS's metrics are only left A-linear.

**Quantum symmetry does not cut the family.** [HS96, Cor. `f-symmmetrik`] says every invariant metric satisfies g∘σ = g. I re-checked this exactly for both basis forms. Both Ad-invariant tensors in Ω¹⊗Ω¹ are also σ-fixed, so ∧(g) = 0 for all of them.

**The bimodule condition does cut it — derived.**
- **The structure.** As a YD module, V = Ω¹_inv is irreducible: End_YD(V) is 1-dimensional, while End_Ad(V) is 2-dimensional. V⊗V splits into four YD blocks of ranks 1, 3, 3, 9, with σ-eigenvalues 1, −q², −q⁻², 1. This is consistent with V ≅ 2⊠2 and V⊗V ≅ (1⊕3)⊠(1⊕3).
- **The count.** Bicovariant *bimodule* metrics are YD maps V⊗V → 1, and they form a 1-dimensional space.
- **The ratio.** On HS's family, right A-linearity gives nine conditions. Each is (q²−1)(αq⁴+β) times a unit, so for q² ≠ 1:

  **β = −q⁴ α**, the unique central bicovariant metric, up to scale.

  Nondegeneracy then holds iff α ≠ 0, because q⁴(α+sβ) = −q⁶α. Lean: `bimodule_forces_ratio`, `bimodule_metric_trace_scale`.

**Signature.**
- The θ-block and the sl₂-block have opposite signs (relative factor −q²).
- At q = 1 the form is tr(XY) − trX·trY = −2·det (polarised). On Hermitian (or anti-Hermitian, u(2)-type) coefficient matrices this is Minkowski, with θ (the trace) as the odd direction. Lean: `classical_form_is_minus_two_det`, `classical_form_minkowski`.
- HS's one-sided family allows either sign. The bimodule condition selects the Lorentzian ratio.
- **Caveats.**
  - I did not check the *-structure of the SU_q(2) real form on Γ_1(u). On the split real form gl(2,ℝ) the same form has signature (2,2).
  - In HS's Maurer–Cartan normalisation (ω⁰, ω¹_ij), the central metric gives
    g(ω⁰,ω⁰)/(sl₂ scale) = −q²(q−1)²(q²+q+1)²/((q+1)²(q²+1)) = −(9/8)(q−1)² + O((q−1)³).
    So θ is timelike, but its scale is suppressed by order ħ² relative to the three sl₂ directions. This matches "θ enters at second order".

**Verdict (1): derived up to an overall scale (a calibration).** The ratio is fixed by centrality, not by quantum symmetry. The signature is Lorentzian, conditional on the u(2)-type real form.

## 2. Connection and Ricci lift

**Bimodule connections on an inner calculus** (derived here, elementary). Γ_1(u) is inner: da = θa − aθ, and dξ = θ∧ξ + ξ∧θ [HS96 §5]. Every bimodule connection then has the form
∇ξ = θ⊗ξ − σ_∇(ξ⊗θ) + α(ξ), with σ_∇ and α bimodule maps.
This matches what I recall of Beggs–Majid's inner-calculus result (memory).

For a *bicovariant* ∇:
- α ∈ Hom_YD(V, V⊗V), which is 0 (V⊗V has no 2⊠2 block). Compare dim Hom_Ad(V, V⊗V) = 5 = [HS96, Lemma `l-zusa`].
- σ_∇ = x P₁₁ + y P₃₃ + cₐPₐ + c_bP_b, over the four YD blocks.

**Torsion-free** ⇔ cₐ = c_b = −1, because Pₐ and P_b are nonzero on V⊗θ (rank 3 each). This leaves a 2-parameter family (x, y). The choice x = y = 1 is [M20]'s ∇₀.

**Strict QLC (∇g = 0 with σ_∇) — negative result: none exists.**
- On the torsion-free family, ∇g = 0 for the central metric gives 19 polynomial equations. Their Groebner basis over ℚ(q) is {1}.
- Lean `no_bicovariant_qlc` derives the contradiction from three of the equations. It needs only q ≠ 0, q² ≠ ±1, q⁴ ≠ −1 and q⁴+4q²+1 ≠ 0.
- At q = 1, x = y = 1 works (`classical_point_ok`), and numerically the minimal residual grows like ≈0.35(q−1)². So the obstruction is a purely quantum effect of order ħ².
- Two things are not excluded: a non-bicovariant QLC, and a QLC for a non-central metric.

**Weak QLC (torsion-free and cotorsion-free): not unique.** It is a 1-parameter line, x = −2 + (q²+1+q⁻²)y. [M20]'s ∇₀ is not on it.

**HS Levi-Civita: exists, is unique, and is a bimodule connection.**
- HS's compatibility puts Woronowicz's σ, not σ_∇, in the metric condition. Within the torsion-free bimodule family it has exactly one solution: y = (q²+q⁻²)/2, x = (−q⁸+q⁶+2q⁴+q²−1)/(2q⁴) (Lean `hs_lc_point`).
- By [HS96, Thm `t-lcza`], uniqueness among all bicovariant connections, this is HS's Levi-Civita connection of the central metric. So that connection is automatically a bimodule connection.
- It is not cotorsion-free: 2q²·L = −2(q⁴−1)² (Lean `hs_lc_not_cotorsion_free`).
- [M20] proves existence and uniqueness for its own compatibility notion ([BM19]). Whether that connection equals HS's for SU_q(2) is **unverified**: [BM19] proves the two notions agree only for cocycle deformations.

**Ricci lift — derived (within bicovariant bimodule lifts).**
- A lift with ∧∘i = id is (∧|_F)⁻¹ plus h, where h ∈ Hom_YD(Ω², ker∧) = Hom_YD(3-blocks, 1⊕9-blocks) = 0 (computed, multiplicity-free).
- So the unique lift is i = (∧|_F)⁻¹, the −q^{±2}-eigenspace splitting. Its spectral idempotents are in Lean (`e1_sq`, `ea_sq`, `eb_sq`, `e1_ea`, `e1_eb`, `ea_eb`, `spectral_partition`).
- With only Ad-covariant (one-sided) lifts, 2 parameters would remain.

**Curvature check.** With HS's connection, this lift and the Beggs–Majid contraction (convention from memory), I computed Ricci and the scalar curvature:
- Ricci is σ-symmetric and is not proportional to g.
- In the normalisation of g used in `exact3.py`, the scalar curvature is S = −(q²−1)³(q⁴+1)(q⁴−3q²+1)(q⁴+q²+1)/(2q⁶(q²+1)). It is nonzero for transcendental q, and it scales as 1/(metric scale).

**Verdict (2).**
- Lift: **derived** (bicovariant + bimodule).
- Connection: **reduced to one convention**, metric compatibility in HS's form (Woronowicz σ) rather than Beggs–Majid's (σ_∇). Beggs–Majid's strict version has no bicovariant solution, and the weak version leaves a line. HS's form gives exactly one connection, and that connection is a bimodule connection.

## 3. Soldering

Given (1) and (2), the curvature R_∇ of HS's Levi-Civita connection for the central metric on Γ_1(u), contracted by the unique bicovariant lift, is fixed up to the metric scale. That scale is a calibration.

What remains chosen:
- **(a)** that tr(q·R_∫) *is* this curvature. This is the physical identification; nothing here derives it.
- **(b)** the compatibility convention (HS vs strict Beggs–Majid), now a binary choice in which only HS's option is non-empty.
- **(c)** the real form (*-structure) that makes the signature Lorentzian.

**Verdict (3):** still chosen, but now a pure identification. There is no continuous freedom beyond scale.

## Lean files (ring-first, no sorry; axioms ⊆ {propext, Classical.choice, Quot.sound})

Each file compiles with `LEAN_PATH=$(cat /tmp/ntpb/lp.txt) /tmp/lean/lean-4.24.0-linux/bin/lean <file>`, run from this folder.

- `T2BimoduleMetricRatio.lean` — namespace `QOU.PreTranscription.T2BimoduleMetricRatio`: `bimodule_condition_factor`, `bimodule_forces_ratio`, `bimodule_metric_trace_scale`, `classical_form_is_minus_two_det`, `classical_form_minkowski`, `e1_sq`, `ea_sq`, `eb_sq`, `e1_ea`, `e1_eb`, `ea_eb`, `spectral_partition`.
- `T2NoBicovariantQLC.lean` — namespace `QOU.PreTranscription.T2NoBicovariantQLC`: `no_bicovariant_qlc`, `hs_lc_point`, `hs_lc_not_cotorsion_free`, `classical_point_ok`.

**What is not formalised:** that these polynomials *are* the metric, torsion and compatibility conditions. That link is the sympy computation in `scripts/`:
- `exact.py`: σ, Ad and module structure.
- `exact2.py`: HS family and bimodule conditions.
- `exact3.py`: YD projectors, θ and g.
- `exact4.py`: Groebner {1}.
- `exact5.py`: cotorsion.
- `exact6.py`: HS-LC point.
- `exact7.py`: Ricci.
- `yd.py`, `qlc*.py`: numerics.

The YD dimension counts are numerical.

## Proposed narrower N28 wording (for the owner; not applied)

> What N28 chooses is only the identification of the curvature in R_∫ with the Riemannian curvature of Γ_1(u). Everything else is now derived or calibration:
> - **Metric:** the metric is the unique central bicovariant metric, β = −q⁴α, up to scale. It is Lorentzian with θ timelike on the u(2)-type real form.
> - **Lift:** the Ricci lift is the unique bicovariant bimodule lift, i = (∧|)⁻¹ on the −q^{±2} eigenspaces of σ.
> - **Connection:** the connection is the Heckenberger–Schmüdgen Levi-Civita connection, the unique one for that metric, and it is a bimodule connection. Beggs–Majid's strict condition ∇g = 0 has no bicovariant solution on Γ_1(u) at transcendental q, so the HS compatibility convention is the only one available, not a free choice.
>
> N28 therefore reduces to this one identification, plus a stated real form.

## Notes for the main session
- **Corrections to the task framing:**
  - "Quantum symmetric cuts to 1 parameter" is false: all invariant metrics are σ-symmetric [HS96]. Centrality (the bimodule property) is what cuts it.
  - "Does a QLC exist and is it unique" has a negative answer for the strict Beggs–Majid notion in the bicovariant class.
- **Memory:** nothing in memory was used.

## N44

Scope: research only. The repo was not edited and no PR was opened. Sources were read on main at 888219e3d (the commit for PR 15649). No measured value or fitting is used anywhere.

## Verdict

- **N44 does not close.** It **reduces to one number**, and only once two corrections below are made.
- Cell-level N18 is "one factor per incident cell". The corpus already has it, as `CellGluing` in `QOU/Nuclear/EdgeShareGluing.lean`. It fixes everything on the closed layers L_n except the **tetrahedron/octahedron split**.
- That split is exactly the corpus's open step. The corpus names it `EdgeLinkLocal` (`QOU/Nuclear/EdgeLinkArcFactor.lean`), a class with no instance. The audit `docs/audits/2026-12-07-tf-arc-factor.md` says neither the honeycomb symmetry nor Turaev–Viro supplies it.
- The surface (n²) coefficient of the layer energy is **derived** from gluing plus the two corpus endpoints. The split moves only the n¹ and n⁰ coefficients.
- Reading the K₄ unit share s = 1 as the value of the (1,0) cell class is **incompatible** with a glued rule that lowers the share cell by cell. The unit share has to stay what the probe makes it: an override by vertex degree (port cap), not a cell-class value.

## What the corpus actually does

1. **The shares are geometric in k, not affine.**
   - The theorem `thm:fcc-simplicial-dihedral-closure-and-geometric-ratios` (Lean `tfcgShare`, `HalfTwistDihedralFramingAndPionSphereLadder.lean`) defines s_k = z₂·q_{1/2}^{−k}.
   - So s₀ = z₂ is the **open, lone-edge** share and s₄ = z₂/q² = 1/[2]_q = g_mirror is the **closed bulk** share, with [2]_q s_k = q_{1/2}^{4−k}.
   - The N44 row says "bulk share s = z₂", which conflicts with this. In the theorem z₂ sits at k = 0 and the bulk is τ(e) = 1/[2]_q. The row's own "z₂/τ(e) = q²" is the open/closed ratio.
   - **Flag:** the row wording swaps the endpoints.
2. **K₄ share 1.** The probe `computations/nuclear/ntable_tier2_n44_fcc_cluster_n47_f4_probe.py` (lines 913–920) gives share 1 to an edge when **both endpoints have degree ≤ CAP_PORTS**, and s_{t+o} otherwise. The unit share is a vertex-degree rule laid over the cell rule, not s₁.
3. **α_dih is a separate, affine-in-k weight.**
   - It is defined as Σ_e (k_e − 1) / (3E) (probe line 905; Lean `fccLayerDihedralExcessSum`), so each edge gets α_k = (k−1)/3.
   - It feeds the c_surf³ = 16/3 asymptotics. It is not the share used in the benchmark energy, which uses s_k.
   - Angles appear only in a diagnostic (`mean_dihedral_angle_over_2pi`, via `mp.acos`). The formal statements use counts.
   - The corpus proves that the angle fraction is irrational on t ≠ o classes and cannot be a trace value (`tf_angle_not_rational`, audit `2026-12-07-tf-edge-share-gluing.md`).
4. **Cell-level additivity is already formalised.**
   - `CellGluing` (log share = a + t·x + o·y, derived from multiplicative Turaev–Viro-type gluing): closing the link fixes only 2x + 2y (`closed_value`). Equal factors are equivalent to the count fraction k/4 (`countForm_iff`).
   - `EdgeLinkLocal` would force x = y, i.e. q^{−1/2} per cell (`arcs_equal`, `arc_factor_eq`).
   - The chain recorded in the corpus is gluing + link-locality + mirror endpoint ⇒ s_k = q^{2−k/2}/[2]_q, with each step Conditional.

## New findings

**A. On L_n only four classes occur, and neither k = 0 nor k = 3 is among them.**
- Brute force (`scripts/`) on the probe's own layer definition, taxicab |2x−1|+|2y−1|+|2z−1| ≤ 2n+1 on {x+y+z even}, gives (1,0) = 6, (0,1) = 12(n−1), (1,1) = 12n(n−1) and (2,2) = E_{n−1}. This matches the corpus Lean formulas for n = 1..6.
- **s₃ never enters the layer energy.** The PR 15649 wording "N44 chooses s₂ and s₃ (the n² and n coefficients)" is off:
  - With k-only labelling the layer energy involves s₁, s₂ and s₄ only, so given s₁ and s₄ **one** number is left (s₂).
  - With (t,o) labelling the free numbers are s₀₁ and s₁₁.
- The energy is 4s₂₂n³ + (12s₁₁ − 6s₂₂)n² + (12s₀₁ − 12s₁₁ − 4s₂₂)n + (6s₁₀ − 12s₀₁ + 6s₂₂). This is triangular, so the class shares and the cubic coefficients determine each other.
- Off-layer (the radial clusters used in the benchmark) the classes (2,0) and (2,1) also occur. There the split matters as well (`scripts/radial.py`).

**B. "Simplex dilates" is not accurate for the corpus L_n.**
- For n ≥ 2, L_n is a **truncated tetrahedron**. The four face planes sit at 2n+1 and the opposite four at 2n−1, alternating with the parity of n (checked for n ≤ 5).
- The point counts 4, 16, 40, … are not an Ehrhart polynomial of integer dilates of a lattice polytope: A(n) never equals 1.
- So `T0SimplexDilateTranslates` is correct but does not apply to L_n as defined. The cubic-in-n conclusion still holds, from the corpus's explicit class counts, but its stated reason in the PR 15649 row should be replaced. **Flag for the N44 row.**

**C. Gluing fixes the balanced classes, whatever the split.**
- Additive form: s₁₁ = (s₀₀ + s₂₂)/2. Multiplicative form: s₁₁² = s₀₀·s₂₂.
- On L_n the four shares obey one relation: s₁₀ + s₀₁ + s₂₂ = 3s₁₁ (additive) or s₁₀·s₀₁·s₂₂ = s₁₁³ (multiplicative).
- With the corpus endpoints s₀₀ = z₂ ([2]_q z₂ = q²) and s₂₂ = g ([2]_q g = 1) we have z₂ = q²g. Then:
  - Multiplicative: s₁₁ = q·g = q/[2]_q, which equals TF-CG's s₂.
  - Additive: s₁₁ = q/2.
  - The n² coefficient is 6g(2q−1) (multiplicative) or 6z₂ (additive).
- What is left is one number: the split, or equivalently s₁₀ with s₁₀·s₀₁ = s₀₀·s₁₁. It touches only the 6 + 12(n−1) k = 1 boundary edges.

**D. The K₄ anchor as a cell value contradicts monotonicity.**
- With open value 0 < z₂ < 1 (that is, q³ < q² + 1), setting s₁₀ = 1 forces the tetrahedral factor above 1 (additive: x > 0). So adding a tetrahedron would *raise* the share, against the theorem's s_{k+1} < s_k.
- **Conclusion:** the two anchors in the N44 row, "s₁ = 1" and the bulk value, cannot both be cell-class values of a glued, monotone rule with the corpus's open value. The K₄ unit share must stay a degree override.

**E. The count-only affine rule is the dihedral weighting.**
- If s_k = c + wk with s₁ = 1 and s₄ = z, then 3s_k = 3 + (k−1)(z−1), i.e. s_k = (1−α_k) + α_k z.
- This gives 3s₀ = 4−z, 3s₂ = 2+z and 3s₃ = 1+2z, and the layer energy is E_n(1 − α_dih + α_dih z).
- So "dihedral-incidence weighting" = additive gluing + link-locality + the anchors (s₁ = 1, s₄ = z).
- It differs from the corpus's actual multiplicative TF-CG rule, which is anchored at (s₀ = z₂, s₄ = 1/[2]_q). The multiplicative k-only rule anchored at (s₁ = 1, s₄) needs a cube root of s₄, which is not a rational function of q^{1/N}. This follows from the same branch-point argument as `tf_count_half_not_rational`; it is argued here, not formalised.

## Answer to the three questions

1. **Definition.** The corpus edge weight depends only on k and is geometric (log-affine) in k: s_k = z₂q_{1/2}^{−k}. The dihedral fraction α_dih is affine in k, and it is a diagnostic weight, not the share. Cell-additivity in (t,o) is the corpus's `CellGluing` (log form).
2. **Do the boundary conditions determine everything?**
   - Bulk + K₄ + a third condition determines everything **only if** the third condition is the split (x = y, i.e. link-locality).
   - With the open value z₂ as the third condition, gluing fixes s₁₁ and hence the n² coefficient. But together with s₁₀ = 1 it breaks monotonicity (D).
   - Angles: weighting by angle is excluded because the angle fraction is irrational (the corpus result). Weighting by cosine is degenerate: cos θ_T + cos θ_O = 0, so w_T = −w_O and the closed value equals the open value. No algebraic angle datum gives the split.
3. **Status.** N44 stays at one number: the T/O split, which is the corpus's `EdgeLinkLocal`. It does not close from N18 at cell level.

## Proposed narrower N44 wording (only if Carl wants it; no named choice was changed)

> N44: the tetrahedral and octahedral cells around an edge contribute equal factors to its share (link-locality, `EdgeLinkLocal`). Given cell gluing (N18 per cell: one factor per incident cell), the open lone-edge share z₂ = q²/[2]_q and the closed mirror share 1/[2]_q, this fixes s_k = q^{2−k/2}/[2]_q. Without it, gluing alone already fixes the balanced classes (s₁₁² = s₀₀s₂₂) and so the surface coefficient on the closed layers. The unit K₄ share is the port-cap override on degree-3 vertices, not a cell-class value.

Also fix in the row:
- "bulk s = z₂" should read "open s₀ = z₂, bulk s₄ = 1/[2]_q".
- Drop "s₂ and s₃" and "dilates of one simplex".

## Lean

File: `T2N44CellGluingLayers.lean`, namespace `QOU.PreTranscription.T2N44CellGluingLayers`.
- Checked with Lean 4.24.0 and the given LEAN_PATH: it compiles with no errors or warnings and no `sorry`.
- `#print axioms` lists only propext, Classical.choice and Quot.sound (`mult_layer_relation` uses only propext).
- It is ring-first. An ordered ring is used only for the sign results, and nothing uses Field, Matrix or ℝ.

Theorems:
- `layerEdgeEnergy_coeffs`, `layerEdgeEnergy_one`: the cubic in n and its triangular coefficients.
- `add_balanced_midpoint`, `mult_balanced_midpoint`: the (1,1) class is the mean of the open and closed classes.
- `add_layer_relation`, `mult_layer_relation`, `mult_k1_product`: the single relation among the L_n class shares.
- `open_eq_sq_mul_mirror`: z₂ = q²g.
- `add_terrace_two_mul` (2s₁₁ = q), `mult_terrace_eq_q_mul_g` (s₁₁ = qg, ordered ring).
- `add_surface_coeff` (n² coefficient 6s₀₀), `mult_surface_coeff` (6g(2q−1)).
- `mult_k4_anchor_raises`, `add_k4_anchor_raises`: the conflict in D.
- `kOnly_affine_shares`, `kOnly_affine_s0_s2_s3`, `kOnly_affine_layer_energy`: E, linked to α_dih through the corpus's Σ(k−1) = 6(n−1)²(2n+3).

Scripts (exact integer brute force, Python standard library only):
- `scripts/cells.py`: computes the edge classes (t,o).
- `scripts/layer2.py`: L_n for n = 1..6.
- `scripts/radial.py`: radial shells.

## Not done

- The cubic-in-n class counts for general n are taken from the corpus Lean formulas and checked by brute force for n ≤ 6. They are not proved here for all n.
- The no-cube-root claim in E is argued but not formalised.
