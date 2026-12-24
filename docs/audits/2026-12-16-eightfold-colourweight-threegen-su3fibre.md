# Wave-9 Eightfold Way Audit: Colour-Weight Conjugation & Singular-Gram Obstructions (`qou-17gn`), `T6` Three Generations (`qou-7opd`), and `3D` Colour `SU(3)_c` Fibre Routes (`qou-8p1x`)

**Date:** `2026-12-16`  
**Epic:** `qou-8lxd` (*Eightfold Way*)  
**Beans addressed:**
- `qou-17gn` (*Colour-weight blocker attack: shadow price + Frobenius projection; option 3 KILLED by trace conjugation-invariance; gram-matrix-dual is geometrically ill-posed*)
- `qou-7opd` (*`T6`: three generations*)
- `qou-8p1x` (*Routes to a 3-dimensional fibre / colour $\mathrm{SU}(3)$ — assessed and roasted*)  
**Tracking issue:** `#15249`  
**Deliverables (`4` net-new files only; zero edits to existing files):**
- `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ColourWeightObstructionsThreeGenAndSu3Fibre.lean` (Stage `T2` over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0` array/matrix or module tokens, `0` classical tactics, `0` field/division-ring typeclasses, `0` real/complex imports, `0` half-powers, `0` measured literals)
- `computations/eightfold_way/eightfold_colourweight_threegen_su3fibre_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals)
- `computations/eightfold_way/eightfold-colourweight-threegen-su3fibre.witness.json` (`5/5` assertions passed, `scriptCommitSha = 0fbf84d9a539e3abb2673c3d740b73bc04094e93`, `0` `SELF-stale`)

---

## 1. Executive Summary

1. **`qou-17gn` (Trace Conjugation-Invariance Killing Option-3 Conjugacy Projectors & Singular/Indefinite Gram-Dual Non-Uniqueness):**
   - `trace_invariant_under_unit_conjugation` (zero axioms) and `h3_nonmonotone_conjugate_same_trace_and_two_plane` prove over `[CommRing R]` (`q * qi = 1`) that although the non-monotone `1–3` strand-interface conjugate $\sigma_0 \sigma_1 \sigma_0^{-1}$ is genuinely distinct from $\sigma_1$ as an operator in $V_{(2,1)}$ ($\|\sigma_0 \sigma_1 \sigma_0^{-1} - \sigma_1\|_1 = 4.8455427764\dots$ at our local ambient patch benchmark $q_0 = 1.10997858275\dots$, while $q(x) > 1$ varies locally across patches), both its $(2,1)$ trace and its Convention-D Markov trace coincide identically (`0.0` difference) with those of $\sigma_1$, killing Option-3 non-monotone conjugacy colour separation by derivation; meanwhile $\sigma_1^2 = (q - q^{-1})\sigma_1 + 1$ and $\sigma_1^3 = ((q - q^{-1})^2 + 1)\sigma_1 + (q - q^{-1})$ confine single-generator powers to a `2`-plane inside the `4`-component endomorphism algebra `H3End2 R`.
   - `singular_gram_dual_affine_kernel_nonunique` and `singular_gram_dual_strict_norm_drift` prove over `[CommRing R]` / `[IsStrictOrderedRing R]` that for any symmetric Gram operator carrying a non-zero radical vector $v_{\ker}$ ($G v_{\ker} = 0$), $G w = b$ has zero solutions whenever $\langle v_{\ker}, b\rangle \neq 0$ and otherwise admits an affine line $w(t) = w_0 + t v_{\ker}$ on which $\langle w(t), w(t)\rangle$ drifts quadratically with $t$. At 85 dps on the full $6$-element $H_3(q_0)$ Coxeter basis, the bilinear Gram form $G_{ij}^{\mathrm{bil}} = \mathrm{tr}_M(T_{w_i} T_{w_j})$ is both rank-deficient and **indefinite** (Sylvester minors $m_4 = -0.1054604964\dots < 0$, $m_5 = -0.1622300906\dots < 0$, $m_6 = 0$, signature $(4, 1, 1)$), whereas the involutive star Gram form $S_{ij}^* = \mathrm{tr}_M(T_{w_i} T_{w_j^{-1}})$ has all **five** leading principal minors strictly positive on the $5$-dimensional two-row quotient ($m_1 \dots m_5 > 0$, $m_5 = +0.1622300906\dots > 0$, $m_6 = 0$ along the $1\mathrm{D}$ antisymmetriser radical), isolating `ColourWeightFrobeniusShadowPremise` (`selected = "none"`).
2. **`qou-7opd` (`T6` Three-Generation Discrete Invariants vs Untruncated Higher Rungs):**
   `t6_three_generation_discrete_invariants` proves the exact `3`-fold counts across Seifert-genus $1 \le g_S \le 3$ two-strand torus knots $\{T(2,3), T(2,5), T(2,7)\}$ (`3`), Seifert-genus $1 \le g_S \le 3$ torus links $\{T(2,4), T(2,6), T(2,8)\}$ (`3`), linking-number $1 \le \mathrm{lk} \le 3$ torus links $\{T(2,2), T(2,4), T(2,6)\}$ (`3`), unique `3`-strand pure-braid pairwise linking rank $\binom{n}{2} = 3 \iff n = 3$, Bring's $(1,2,3)$ complete-intersection curve $\Sigma_4 \subset \mathbb{P}^4$ ($\deg K = 6$, $g(\Sigma_4) = 4$, $\chi(\Sigma_4) = -6 = -2 \times 3$, $S_5 \to S_4$ standard split $4 - 1 = 3$), and $K3$ self-dual $2$-cycle rank $b_2^+ = 3$. Simultaneously, `t28_fourth_rung_markov_mass_positive_at_one` and the 85-dps probe certify that the $g = 4$ rung $T(2, 8)$ carries a well-defined positive Markov mass (`4` at $q = 1$; `1.40269147793311364530...` at $q_0$), honestly isolating physical truncation at $N_{\mathrm{gen}} = 3$ in `ThreeGenerationTruncationPremise` (`selected = "none"`).
3. **`qou-8p1x` (`3D` Colour $\mathrm{SU}(3)_c$ Fibre Route Classification & `T3f` Ocneanu Lock-In):**
   `colour_fibre_route_dimension_classification` proves $\dim \mathfrak{g}_2 - \dim S^6 = 14 - 6 = 8 = \dim \mathfrak{su}(3)$ ($\mathbb{O} = \mathbb{C} \oplus \mathbb{C}^3$), reduced Burau rank $3 - 1 = 2 \neq 3$ on $B_3$ (vs $4 - 1 = 3$ on $B_4$), and the simplicity rank-nullity obstruction killing every Lie homomorphism $\mathfrak{su}(3) \to \mathfrak{su}(2)^k$. `uq_sl3_fusion_and_ocneanu_n2_vs_n3_nonproportional` and `ocneanu_n2_vs_n3_wronskian_pos` prove the exact cleared $U_q(\mathfrak{sl}_3)$ quantum-dimension fusions $\mathbf{3} \otimes \mathbf{3} = \bar{\mathbf{3}} \oplus \mathbf{6}$ and $\mathbf{3} \otimes \bar{\mathbf{3}} = \mathbf{1} \oplus \mathbf{8}$, the dual Cauchy categorical-trace identities on $H_3(R, q)$ at $N = 2$ ($[2]_q^3$) and $N = 3$ ($[3]_q^3$), and the strictly positive two-row Ocneanu Wronskian $s_{(2,1)}^{(3)} s_{(3)}^{(2)} - s_{(2,1)}^{(2)} s_{(3)}^{(3)} = [3]_q [4]_q > 0$ (`12.50866587009051554638...` at $q_0$), proving $N = 3$ cannot be reached by re-tuning the $N = 2$ mass trace and isolating `ColourSu3FibreRealisationPremise` (`selected = "none"`).

---

## 2. Detailed Mathematical & 85-dps Witness Tables

### 2.1 `qou-17gn`: $H_3(q_0)$ Convention-D Bilinear vs Involutive Star Gram Sylvester Minors

On the ordered $6$-element Coxeter basis $[1,\, T_0,\, T_1,\, T_0 T_1,\, T_1 T_0,\, T_0 T_1 T_0]$ at local patch benchmark $q_0 = 1.10997858275138080759\dots$:

| Principal Order $k$ | Bilinear Gram $G_{ij}^{\mathrm{bil}} = \mathrm{tr}_M(T_{w_i} T_{w_j})$ Minor $m_k$ | Star Gram $S_{ij}^* = \mathrm{tr}_M(T_{w_i} T_{w_j^{-1}})$ Minor $m_k$ | Sign / Definiteness Interpretation |
| ---: | ---: | ---: | --- |
| `1` | `+1.00000000000000000000` | `+1.00000000000000000000` | Positive on `span{1}` |
| `2` | `+0.75270211325196540159` | `+0.75270211325196540159` | Positive on `span{1, T_0}` |
| `3` | `+0.56656047129397454943` | `+0.56656047129397454943` | Positive on `span{1, T_0, T_1}` |
| `4` | **`-0.10546049639515356474`** | **`+0.32099076763285055946`** | Bilinear flips **indefinite**; Star stays **SPD** |
| `5` | **`-0.16223009063038382453`** | **`+0.16223009063038382453`** | $5\mathrm{D}$ two-row quotient: Bilinear `(4, 1)`, Star `(5, 0)` SPD |
| `6` | `0` (`8.19e-97`) | `0` (`7.02e-97`) | Exact `1D` antisymmetriser radical ($y_{(1,1,1)} = 0$) |

### 2.2 `qou-7opd`: Stabilised $T(2, 2g)$ $H_3(q_0)$ Markov Masses Across $g = 1 \dots 4$

- $g = 1$ ($T(2, 2)$, electron rung $\sigma_0^2 \sigma_1^{-1} \sim \sigma_0 \sigma_1 \sigma_0$): `3.00513830639827906989`
- $g = 2$ ($T(2, 4)$, muon rung $\sigma_0^4 \sigma_1^{-1}$): `2.29104532127517075178`
- $g = 3$ ($T(2, 6)$, tau rung $\sigma_0^6 \sigma_1^{-1}$): `1.78035329723727167567`
- $g = 4$ ($T(2, 8)$, untruncated fourth rung $\sigma_0^8 \sigma_1^{-1}$): `1.40269147793311364530` (`> 0`, showing algebra alone does not terminate the ladder at $g = 3$ without `ThreeGenerationTruncationPremise`).

### 2.3 `qou-8p1x`: $H_3(q_0)$ Dual Cauchy & `T3f` $N = 2$ vs $N = 3$ Ocneanu Comparison

- **$N = 2$ Schur–Weyl weights:** $(s_{(3)}^{(2)}, s_{(2,1)}^{(2)}, s_{(1,1,1)}^{(2)}) = (4.10968241120794116176,\, 2.01089686670712229975,\, 0)$, sum $s_{(3)}^{(2)} + 2 s_{(2,1)}^{(2)} = [2]_{q_0}^3 = 8.13147614462218576127\dots$ (`residual = 1.50e-95`).
- **$N = 3$ Schur–Weyl weights:** $(s_{(3)}^{(3)}, s_{(2,1)}^{(3)}, s_{(1,1,1)}^{(3)}) = (10.66904824566501894610,\, 8.26414748385942023436,\, 1)$, sum $s_{(3)}^{(3)} + 2 s_{(2,1)}^{(3)} + 1 = [3]_{q_0}^3 = 28.19734321338385941483\dots$ (`residual = 3.00e-95`).
- **Two-row non-proportionality Wronskian:** $s_{(2,1)}^{(3)} s_{(3)}^{(2)} - s_{(2,1)}^{(2)} s_{(3)}^{(3)} = [3]_{q_0}[4]_{q_0} = 12.50866587009051554638\dots > 0$ (`0.0` residual).

---

## 3. Literature Checked

1. **Jones, V. F. R. (1987).** *Hecke algebra representations of braid groups and link polynomials*, Annals of Mathematics **126** (1987) 335–388 — Ocneanu–Markov trace weights on $H_n(q)$, unitary/involutive star structure $T_w^* = T_{w^{-1}}$, and positive-semidefinite GNS quotient modulo the Wenzl two-row ideal.
2. **Wenzl, H. (1988).** *Hecke algebras of type $A_n$ and subfactors*, Inventiones Mathematicae **92** (1988) 349–383 — positivity of the Markov trace inner product on $H_n(q)$ quotients and Schur–Weyl quantum-dimension specialisations $[N]_q$.
3. **Burau, W. (1935)**, *Über Zopfgruppen und gleichsinnig verdrillte Verkettungen*, Abh. Math. Sem. Univ. Hamburg **11** (1935) 179–186; **Bigelow, S. (1999)**, *The Burau representation is not faithful for $n = 5$*, Geom. Topol. **3** (1999) 397–404 — reduced $(n - 1)$-dimensional Burau representation of $B_n$ (`rank 2` on $B_3$, `rank 3` on $B_4$).
4. **Borel, A. & Siebenthal, J. de (1949)** / **Baez, J. C. (2002)**, *The Octonions*, Bull. Amer. Math. Soc. **39** (2002) 145–205 — transitive action of $G_2 = \mathrm{Aut}(\mathbb{O})$ on unit imaginary octonions $S^6$ with stabilizer $\mathrm{SU}(3)$ of dimension $14 - 6 = 8$.
5. **Bring, E. S. (1786)** / **Edge, W. L. (1981)**, *Bring's curve*, J. London Math. Soc. (2) **23** (1981) 215–222 — the smooth $(1, 2, 3)$ complete intersection $\Sigma_4 \subset \mathbb{P}^4$ of genus $g = 4$, Euler characteristic $\chi = -6$, and automorphism group $S_5$.

---

## 4. Framed Owner Decision (Bean Disposition Across `qou-17gn`, `qou-7opd`, and `qou-8p1x`)

**Decision:** Choose whether to merge these four net-new Wave-9 Stage-`T2` Lean, 85-dps witness, and audit files as formal algebraic reductions while keeping `qou-17gn` (LP shadow price and star-quotient Frobenius projection onto `span{1, σ}` + `gram-matrix-dual.py` print-label decision), `qou-7opd` (`T6` physical cutoff mechanism discharging `ThreeGenerationTruncationPremise`), and `qou-8p1x` (`ColourSu3FibreRealisationPremise` native vs imported colour $\mathrm{SU}(3)_c$ fibre) **open**, or to also schedule a dedicated precision-cleanup PR repairing `computations/gram-matrix-dual.py` to use the positive-semidefinite star Gram quotient $S_{ij}^* = \mathrm{tr}_M(T_{w_i} T_{w_j^{-1}})$ at 85 dps.

### Option 1 (Recommended — Judgement): Merge the 4 net-new Wave-9 files and keep `qou-17gn`, `qou-7opd`, and `qou-8p1x` open with their narrowed premise boundaries
- **What it means:** Lands `ColourWeightObstructionsThreeGenAndSu3Fibre.lean` and its 85-dps witness proving Option-3 conjugacy collapse and bilinear-vs-star Gram signatures (`qou-17gn`), discrete `3`-fold Seifert/Bring counts vs the untruncated $g = 4$ rung (`qou-7opd`), and $G_2/S^6$, Burau, simplicity, and `T3f` $N = 2$ vs $N = 3$ Wronskian $[3]_q [4]_q > 0$ results (`qou-8p1x`), while leaving all three beans open with explicit zero-instance premises (`selected = "none"`).
- **What it costs:** Zero edits to `computations/gram-matrix-dual.py`, existing chapters, `ACCURACY.md`, or existing Lean files (`0` lines changed outside these 4 net-new files).
- **What it risks:** None; avoids touching `computations/gram-matrix-dual.py` (which `qou-17gn` line 156 explicitly marked *"Not fixed here ... Owner call"*) and introduces zero sibling merge conflicts.
- **What it commits to:** Keeps `ColourWeightFrobeniusShadowPremise`, `ThreeGenerationTruncationPremise`, and `ColourSu3FibreRealisationPremise` uninstantiated (`selected = "none"`).

### Option 2: Merge the 4 net-new Wave-9 files AND authorise a follow-up PR migrating `computations/gram-matrix-dual.py` to the 85-dps Convention-D star Gram $5\mathrm{D}$ quotient
- **What it means:** In addition to landing these 4 net-new files, dispatches a follow-up compute PR editing `computations/gram-matrix-dual.py` to replace its float64 bilinear Gram inverse and stale Convention-C print string (`line 45`) with the 85-dps Convention-D involutive star Gram $S_{ij}^* = \mathrm{tr}_M(T_{w_i} T_{w_j^{-1}})$ projected onto its strictly positive-definite $5\mathrm{D}$ two-row quotient.
- **What it costs:** Roughly 25 minutes and ~90 lines in `computations/gram-matrix-dual.py` plus its witness regeneration on a dedicated compute branch.
- **What it risks:** Alters the diagnostic dual numbers printed by `computations/gram-matrix-dual.py` (reversible via git history; `gram-matrix-dual.py` is not an upstream input to `ACCURACY.md`).
- **What it commits to:** Adopts the $5\mathrm{D}$ star-Gram quotient as the canonical Frobenius dual inner product on $H_3(q_0)$.

- **Default (no action beyond merging or holding this Draft PR):** `computations/gram-matrix-dual.py`, all existing paper chapters, and `ACCURACY.md` remain untouched; holding in draft leaves `main` unchanged.
- **Blast radius:** Zero consumers in `ACCURACY.md`, `accuracy-dashboard.md`, or paper prose blocks read these 4 net-new files until explicitly imported into `QOU.lean` or `UPSTREAM_SPECS`.
- **Recommendation (Judgement):** **Option 1** — promote and merge the 4 net-new Wave-9 files now, keeping `qou-17gn`, `qou-7opd`, and `qou-8p1x` open with their narrowed premise boundaries (and tap Option 2 as well if you want `gram-matrix-dual.py` migrated to the 85-dps star-Gram quotient next).
