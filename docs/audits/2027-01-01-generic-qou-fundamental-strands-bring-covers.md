# Generic `QOU` Fundamental Strands over `[CommRing R]`, Rank-2 Collapse to the Killing Conic, and Bring's Dual Covers

Companion audit to `folio/meqou-geometry-and-mass/brings-surface/bring-and-exceptional-divisor.md` (Option 1 + Option 2 + Generic Fundamental-Strands Upgrade, 2027-01-01).
Zero N-table entries added, zero $A_5$ symmetry broken, no empirical values entered, and no space-time reading adopted.

## Epistemic Status Legend

Every statement below is tagged strictly into one of four classes:
- **Lean (`[CommRing R]`):** machine-checked over arbitrary commutative rings in `QOU/Core/GenericQOUFundamentalStrandsAndCovers.lean` (0 `sorry`, 0 custom axioms, 0 division-ring assumptions, 0 `Matrix`/`!![` tokens), or in named existing Lean modules on `origin/main`.
- **Corpus (`origin/main`):** established in existing paper blocks / audits cited by path.
- **Classical:** standard algebraic geometry / Seifert-manifold facts cited from the literature (Edge 1978, Orlik–Wagreich, Braden–Disney-Hogg 2022, Conway–Smith, Kim).
- **By hand / Reading (unadopted):** interpretive bridge or Archimedean/analytic specialisation explicitly marked as not adopted as a derivation.

---

## Layer 1 — Generic Non-Trivial `QOU` (Any Fundamental Strand $Y = R^k$, $k \ge 2$, over Any `[CommRing R]`)

Everything in the fundamental-strand geometry holds **before** specialising to $k = 2$, $\mathbb{C}$, or Bring's surface:

1. **Projective space $\mathbb{P}(Y) \cong \mathbb{P}^{k-1}_R$ and Euler / tautological sequence (Classical / Algebraic):**
   For a free fundamental strand module $Y = R^k$ ($k \ge 2$) over an arbitrary commutative ring $R$, $\mathbb{P}(Y) = \operatorname{Proj}\mathrm{Sym}_R(Y^\vee) \cong \mathbb{P}^{k-1}_R$ carries the tautological exact sequence
   $$0 \longrightarrow \mathcal{O}(-1) \longrightarrow \mathbb{P}(Y) \times_R Y \longrightarrow Q \longrightarrow 0, \qquad \operatorname{rank} Q = k - 1.$$
   Blowing up a regular codimension-$k$ ideal $I \subset A$ produces exceptional divisor $\operatorname{Proj}\!\bigl(\bigoplus_{d \ge 0} I^d / I^{d+1}\bigr) \cong \mathbb{P}^{k-1}_R$.

2. **Rank-1 incidence flag $\mathbb{F}(1, k-1; Y)$ and minimal-nilpotent cone inside $\mathrm{Ad}(Y) = \ker(\mathrm{tr})$ (Lean `[CommRing R]`):**
   For any finite index type $\iota$ (representing a fundamental strand $Y = (\iota \to R)$ of rank $k = |\iota|$), define the canonical dual pairing $\langle \alpha, v \rangle = \sum_{i \in \iota} \alpha_i v_i$ (`dualPair`) and the rank-1 endomorphism
   $$T_{v,\alpha}(w) := \langle \alpha, w \rangle \, v \qquad (\texttt{rankOneOp}), \qquad (T_{v,\alpha})_{ij} = v_i \alpha_j \qquad (\texttt{rankOneKernel}).$$
   In `GenericQOUFundamentalStrandsAndCovers.lean` (**Lean `[CommRing R]`**):
   - `rankOneKernel_trace`: $\operatorname{tr}(T_{v,\alpha}) = \langle \alpha, v \rangle$. Hence $T_{v,\alpha} \in \mathrm{Ad}(Y) = \ker(\operatorname{tr})$ **if and only if** the incidence relation $\langle \alpha, v \rangle = 0$ holds, cutting out the incidence flag manifold $\mathbb{F}(1, k-1; Y) \subset \mathbb{P}(Y) \times_R \mathbb{P}(Y^\vee)$.
   - `rankOneOp_comp_self` & `rankOneOp_sq_zero_of_incident`: $T_{v,\alpha} \circ T_{v,\alpha} = \langle \alpha, v \rangle \, T_{v,\alpha}$. On the incidence locus $\langle \alpha, v \rangle = 0$, every rank-1 endomorphism is **square-zero nilpotent** ($T_{v,\alpha}^2 = 0$), forming the minimal nilpotent orbit closure inside $\mathrm{Ad}(Y)$.
   - `rankOneKernel_minor_zero`: every $2 \times 2$ minor $(v_{i_1}\alpha_{j_1})(v_{i_2}\alpha_{j_2}) - (v_{i_1}\alpha_{j_2})(v_{i_2}\alpha_{j_1}) = 0$.

3. **Generic multiplicative Segre $Y \otimes Y'$ and additive split-strand bundle $Y = Y_p \oplus Y_r$ (Lean `[CommRing R]` + Classical):**
   - **Multiplicative Segre (arbitrary ranks $k, k'$):** `segreGen (x : ι → R) (y : κ → R) i j := x i * y j` satisfies `segreGen_minor_zero` (all $2 \times 2$ minors vanish, cutting out $\mathbb{P}(Y) \times_R \mathbb{P}(Y') \hookrightarrow \mathbb{P}(Y \otimes Y')$) and `lrActGen_segreGen` (equivariant under arbitrary coordinate-kernel endomorphisms $(f, g)$ acting on $Y$ and $Y'$).
   - **Additive split-strand bundle ($p + r = k$, `ι₁ ⊕ ι₂`):** Splitting $Y = Y_p \oplus Y_r$ splits the dual pairing and quadratic norm additively (`dualPair_sum`, `quadNorm_sum`). Geometrically, the linear projection $\mathbb{P}(Y) \dashrightarrow \mathbb{P}(Y_p)$ has blow-up centre $\mathbb{P}(Y_r)$ and resolves to the projective bundle $\mathbb{P}\!\bigl(\mathcal{O}_{\mathbb{P}(Y_p)}(-1) \oplus Y_r\bigr)$, while the exterior algebra factors $\Lambda^\bullet Y \cong \Lambda^\bullet Y_p \otimes_R \Lambda^\bullet Y_r$ (**Classical**, matching `qou-axp1`).

4. **Generalized rank-$(k-1)$ algebraic Cayley sphere $S^{k-1}$ and hyperboloid $H^{k-1}$ on any affine chart of $\mathbb{P}(Y) \cong \mathbb{P}^{k-1}_R$ (Lean `[CommRing R]`):**
   For any finite index type $\iota$ ($|\iota| = k - 1$) and affine coordinates $z \colon \iota \to R$ with quadratic norm $s = \sum_{i \in \iota} z_i^2$ (`quadNorm z`), over **any** `[CommRing R]`:
   - **Compact sphere $S^{k-1}$ (`cayley_sphere_gen_cleared`, `cayley_sphere_gen_unit`):**
     $$(1 - s)^2 + \sum_{i \in \iota} (2 z_i)^2 = (1 + s)^2; \qquad (1 + s) \in R^\times \implies \left(\frac{1-s}{1+s}\right)^2 + \sum_{i \in \iota} \left(\frac{2 z_i}{1+s}\right)^2 = 1.$$
   - **Split hyperboloid $H^{k-1}$ (`cayley_hyperboloid_gen_cleared`, `cayley_hyperboloid_gen_unit`):**
     $$(1 + s)^2 - \sum_{i \in \iota} (2 z_i)^2 = (1 - s)^2; \qquad (1 - s) \in R^\times \implies \left(\frac{1+s}{1-s}\right)^2 - \sum_{i \in \iota} \left(\frac{2 z_i}{1-s}\right)^2 = 1.$$

5. **Quantum gauge group $\mathcal{O}_q(\mathrm{SL}_{k,R})$ coaction and quantum projective/flag quotient (Corpus + Classical scope note):**
   For $q \in R^\times$, the FRT coordinate Hopf algebra $\mathcal{O}_q(\mathrm{SL}_{k,R})$ coacts algebraically on the fundamental strand $Y$, its dual $Y^\vee$, and $\mathrm{Ad}(Y) \subset Y \otimes Y^\vee$. Invariant subalgebras under Levi/torus coactions define the quantum projective space $\mathcal{O}_q(\mathbb{P}^{k-1}_R)$ and quantum flag quotients (**Classical**; on `origin/main` the explicit `[CommRing R]` character classification is proved at $k = 2$ in `prop:quantum-gauge-group-maximal-torus`).

---

## Layer 2 — Rank-2 `QOU` Specialization ($k = 2$, $V = R^2$)

Rank $k = 2$ is distinguished among all $k \ge 2$ by a single exact algebraic fact: the canonical symplectic skew form $\omega(u, v) = u_1 v_2 - u_2 v_1$ identifies $V \xrightarrow{\sim} V^\vee$ via $v \mapsto \omega(\cdot, v)$ (`sympDual (u, v) = (v, -u)`) with **automatic self-incidence** $\omega(v, v) = 0$ (`symp_self_zero` in **Lean `[CommRing R]`**).

1. **Collapse of the incidence flag $\mathbb{F}(1, k-1; Y)$ onto the Veronese / Killing null conic $\mathbb{P}^1_R \hookrightarrow \mathbb{P}(\mathfrak{sl}_{2,R})$ (Lean `[CommRing R]` + Corpus):**
   Because $\omega(v, v) = 0$ identically, the diagonal $v \mapsto (v, \mathrm{sympDual}(v))$ maps $\mathbb{P}(V)$ directly into $\mathbb{F}(1, 1; V)$ and into the minimal nilpotent cone of $W_{\mathrm{adj}} = \mathrm{Ad}(V) = \xi \oplus E_+ \oplus E_-$ (`adElem h e f`, `adElem_trace`, `adElem_det : det = -(h² + ef)`). In `GenericQOUFundamentalStrandsAndCovers.lean` (**Lean `[CommRing R]`**, zero `Matrix`):
   - `rankOne2_sympDual_eq_segre_mul_sympJ`: composing the rank-2 diagonal Segre endomorphism with $J = \mathrm{sympJ}$ lands identically on the Veronese image $\mathrm{adElem}(-uv,\, u^2,\, -v^2)$ inside the Killing null conic (`veronese_on_killing_null_conic`), matching `folio/meqou-foundations/lifting-and-descent/brane-boundary-exceptional-object.md` (smooth conic for $2 \in R^\times$).

2. **Quantum gauge group $\mathcal{O}_q(\mathrm{SL}_{2,R})$ and quantum projective line $\mathcal{O}_q(\mathbb{P}^1_R)$ (Corpus + Lean `[CommRing R]`):**
   By `prop:quantum-gauge-group-maximal-torus` (`quantum-gauge-group-maximal-torus.md`), when $q^2 - 1 \in R^\times$, $\mathrm{Hom}_{R\text{-}\mathbf{Alg}}(\mathcal{O}_q(\mathrm{SU}(2)), R) \cong R^\times$ (maximal torus only). The torus-invariant subalgebra $\mathcal{O}_q(\mathbb{P}^1_R) = \mathcal{O}_q(\mathrm{SL}_{2,R})^{R^\times}$ is the standard Podleś sphere $(r,s)=(1,0)$ inside the `[CommRing R]` family of `QOU/QuantumGroup/PodlesFamilyBring.lean`.

3. **Specialization of the generalized Cayley sphere/hyperboloid to 1D $\arctan$ / $\operatorname{arctanh}$ and Kim's $\mathbb{P}^1_R \setminus \{\pm 1, \infty\}$ (Lean `[CommRing R]` + Corpus):**
   Setting $\iota = \mathrm{Unit}$ (`quadNorm_unit : quadNorm (fun _ => z) = z^2`) collapses Layer 1's $S^{k-1}$ / $H^{k-1}$ directly to the affine contact chart $z = v_1/v_2$ on $\mathbb{P}(V)$:
   - **Compact circle (`cayley_circle_cleared`, `cayley_circle_homog`, `cayley_circle_unit`, `arctan_norm_mul`):** $(1-z^2)^2 + (2z)^2 = (1+z^2)^2$; for $1+z^2 \in R^\times$, $c^2 + s^2 = 1$ with projective composition $\star_-$ (`FormalProjectiveCayleyTower.lean`, lifting to $\mathcal{O}_q(\mathrm{SU}(2))$ modulo $\langle\beta,\gamma\rangle^2$). Over $\mathbb{R}$ / formal power series, $d\theta = dz/(1+z^2)$ integrates to $\arctan z$ (`arctanSeries` in `CategoricalPolyjetsAndQPerturbations.lean`, `quadDecimate arctanSeries = 0`).
   - **Split hyperbola (`cayley_hyperbola_cleared`, `cayley_hyperbola_homog`, `cayley_hyperbola_unit`, `arctanh_norm_mul`, `arctanh_partial_fraction_cleared`):** $(1+z^2)^2 - (2z)^2 = (1-z^2)^2$; for $1-z^2 \in R^\times$ — precisely Kim's thrice-punctured line $\mathbb{P}^1_R \setminus \{\pm 1, \infty\}$ — $c_h^2 - s_h^2 = 1$ with composition $\star_+$ (`TanhChartGroupLaw.lean`) and $d\eta = \frac{dz}{1-z^2} = \frac{1}{2}\bigl(\frac{dz}{1-z} + \frac{dz}{1+z}\bigr)$ integrating to $\operatorname{arctanh} z$ (split $\mathrm{SL}_2(\mathbb{R})$ boost / unipotent KZ–Coleman pole locus, `2026-12-31-mass-tower-sources-intake.md`).

---

## Layer 3 — Bring's Surface Specialization ($g = 4$, $\chi = -6$)

Over $R$ with $30 = 2 \cdot 3 \cdot 5 \in R^\times$, Bring's curve $\mathcal{B}_R = \operatorname{Proj}(R[x_0,\dots,x_4]/(p_1, p_2, p_3))$ (`brings-surface-def.lean`) realizes **both** Layer-1 constructions simultaneously on the same 4-dimensional canonical space $W_4 = H^0(\mathcal{B}, K)$:

### Cover A: Degree-3 Segre Ruling $\pi_3 \colon \mathcal{B}_R \to \mathbb{P}(V)$ — the $(k, k') = (2, 2)$ Multiplicative Segre Specialization
- **Segre realization & $2I$ action (Lean `[CommRing R]` + Corpus):** Blowing up the vertex of the quadric cone $\{p_1 = p_2 = 0\}$ embeds $\mathcal{B}_R$ of bidegree $(3,3)$ in $\mathbb{P}(V) \times_R \mathbb{P}(V') \hookrightarrow \mathbb{P}(W_4)$ (`bring-and-exceptional-divisor.md`, `DegreeThreeFromQuadric.lean`). In `GenericQOUFundamentalStrandsAndCovers.lean` (`End2 R`, zero `Matrix`):
  - `segre2_det`: $\det(\mathrm{segre2}(x, y)) = 0$; `lrAct_segre2`, `lrAct_mul`, `det_lrAct_sl2`: $\mathrm{SL}_2(R) \times \mathrm{SL}_2(R)$ acts via $M \mapsto A M B^{\mathsf{T}}$ preserving $\det$; `lrAct_neg_one`: $(-I, -I)$ acts trivially.
  - `lrAct_mul_sympJ` & `mul_sl2Inv`: $(A M B^{\mathsf{T}}) J = A(M J)\,\mathrm{sl2Inv}(B)$. Over $R[\tfrac{1}{2}, \varphi]$ ($\varphi^2 = \varphi + 1$, $\sigma(\varphi) = 1 - \varphi$), setting $B = \sigma(A)$ for $A \in 2I \cong \mathrm{SL}_2(\mathbb{F}_5) \subset \mathbb{H}_R^\times$ recovers literally `BringConeTwoIAction.lean` / `bring-cone-2i-action.md` ($g \cdot p = g\,p\,\sigma(g)^{-1}$ on $W_4 \cong \mathrm{std} \otimes \mathrm{sgn}$): $2I$ acts on base $\mathbb{P}(V)$ via $V$ and on the 3-point fibre via $V' = \sigma(V)$.
- **Hopf pullback & integer arithmetic at $d = -3$ (Lean `ℤ` arithmetic + Classical):** Pulling back the Hopf $S^1$-bundle ($e_{\mathrm{Hopf}} = -1$) along degree-3 $\pi_3$ (branched over the 12 icosahedral vertices; 12 grey + 12 white pentagons) gives the circle bundle $S(\pi_3^*\mathcal{O}(-1))$ of Euler number $e = 3(-1) = -3$ (`euler_pi3_eq`). Because Bring's curve has bidegree $(3,3)$ in $\mathbb{P}^1 \times \mathbb{P}^1$, its two Segre rulings define two *distinct* $g^1_3$ pencils $L, L'$ satisfying $L \otimes L' \cong K_{\mathcal{B}}$ ($g^1_3 + (g^1_3)' = K_{\mathcal{B}}$, not $2 g^1_3 = K_{\mathcal{B}}$); hence $e = -3 = -\deg(\pi_3)$ is minus the degree of a $g^1_3$ line bundle, **not** $K_{\mathcal{B}}^{-1/2}$, and $S(\pi_3^*\mathcal{O}(-1))$ is not a $2{:}1$ spin double cover of $UT(\Sigma_4)$. The integer-arithmetic identity `jetExtClass_deg_neg3_g4_zero_iff` shows that $n(d + (n-1)(g-1)) = 0$ at $g = 4, d = -3$ vanishes uniquely for $n > 0$ at $n = 2$ (which applies numerically to any degree-$(-3)$ bundle).

### Cover B: Degree-6 Pair Projection $z_\sigma \colon \mathcal{B}_R \to \mathbb{P}(R^2_\sigma)$ — the $(p, r) = (2, 3)$ Additive Split-Strand Specialization
- **Additive split $W_4 = V_{\mathrm{pair}} \oplus W_{\mathrm{col}}$ & colour cubic (Lean `[CommRing R]` + Corpus):** Splitting the five homogeneous coordinates into two pair coordinates $(x_0, x_1)$ and three colour coordinates $(x_2, x_3, x_4)$ gives $\binom{5}{2} = 10$ splits (`pair_split_count`, one transitive $A_5$-orbit, stabiliser $S_3 \subset A_5$). By `ColourCubicPairCoordinates.lean` (over any `[CommRing R]`, 6 cleared), $6 \prod (X - x_j) = \mathrm{colourCubic}(x_0, x_1, X)$ and $(x_0, x_1) = (0, 0) \implies 6 x_j^3 = 0$, so $z_\sigma = x_0/x_1$ has no base points on $\mathcal{B}_R$ when $6$ is not a zero divisor in reduced $R$.
- **Hopf pullback = $UT(\Sigma_4)$ & $n = 3$ jet splitting (Lean `ℤ` arithmetic + Classical + Corpus):** $z_\sigma$ is a regular $S_3$-Galois cover of degree 6 (6 branch points, 18 ramification points, 6 blow-up spheres $\mathcal{S}_c$, pure braid monodromy $P_3 \subset B_3$ with Hopf fibre loops acting as central full twists $\Delta^{\pm 2}$; `2026-12-31-bring-pair-coordinate-colour-projection.md`). Pulling back the Hopf bundle gives Euler number $e = 6(-1) = -6 = 2(-3) = \chi(\Sigma_4)$ (`euler_z_eq`, `euler_pi3_two_mul_eq_z`, `euler_z_eq_bring_chi`), recovering $UT(\Sigma_4)$ itself ($T\mathcal{B} = K_{\mathcal{B}}^{-1}$), whose holomorphic jet tower splits uniquely for $n > 0$ at **$n = 3$** (`jetExtClass_tangent_bring_zero_iff`).

---

## §4. Exact Comparison Table, Publication-Grade Commutative Diagrams, and Scope Boundaries

### 4A. Comparison Across the 3-Layer Cascade

| Feature | Layer 1: Generic Rank-$k$ `QOU` | Layer 2: Rank-2 `QOU` ($k=2$) | Layer 3A: Bring $\pi_3$ | Layer 3B: Bring $z_\sigma$ |
|---|---|---|---|---|
| **Fundamental strand** | $Y = R^k$ ($k \ge 2$, any `[CommRing R]`) | $V = R^2$ | $W_4 \cong V \otimes V'$ ($(2,2)$-Segre) | $W_4 = V_{\mathrm{pair}} \oplus W_{\mathrm{col}}$ ($(2,3)$-split) |
| **Projective base** | $\mathbb{P}(Y) \cong \mathbb{P}^{k-1}_R$ | $\mathbb{P}(V) \cong \mathbb{P}^1_R$ | $\mathbb{P}(V) \cong \mathbb{P}^1_R$ (deg 3) | $\mathbb{P}(R^2_\sigma) \cong \mathbb{P}^1_R$ (deg 6) |
| **Minimal-nilpotent / incidence locus in $\mathrm{Ad}$** | Flag $\mathbb{F}(1, k-1; Y)$ via $\langle\alpha, v\rangle = 0$ ($T^2 = 0$) | Collapses via $\omega(v,v)=0$ to Veronese null conic $\mathbb{P}^1_R \subset \mathbb{P}(\mathfrak{sl}_{2,R})$ | Quadric cone $\det = 0$ in $\mathbb{P}(M_2(R))$ | Colour cubic over $\mathbb{P}(R^2_\sigma)$ |
| **Cayley chart ($[ \mathrm{CommRing}\, R]$)** | $S^{k-1}$ ($1+s \in R^\times$) vs $H^{k-1}$ ($1-s \in R^\times$) | Circle ($\arctan$, $\mathrm{SU}(2)$) vs hyperbola ($\operatorname{arctanh}$, $\mathbb{P}^1\setminus\{\pm 1,\infty\}$) | Pulls back to 12 icosahedral branch pts | Pulls back to 6 branch pts (6 spheres $\mathcal{S}_c$) |
| **Symmetry / Hopf pullback** | $\mathrm{SL}_k(R)$ / $\mathcal{O}_q(\mathrm{SL}_{k,R})$ | $\mathrm{SL}_2(R)$ / $\mathcal{O}_q(\mathrm{SL}_{2,R})$; Hopf $e=-1$ | $2I \twoheadrightarrow A_5$; $S(\pi_3^*\mathcal{O}(-1))$ ($e=-3$, $g^1_3$ bundle, not $K_{\mathcal{B}}^{-1/2}$) | $S_3 \subset A_5$ ($10$ splits), $P_3/\Delta^{\pm 2}$; $UT(\Sigma_4)$ ($e=-6$, $n=3$ jet split) |

---

### 4B. Commutative Diagrams (LaTeX `tikzcd` + GitHub Mermaid + Unicode Box)

#### Diagram 1: The Unified Dual-Cover Pullback Square over $\mathbb{P}^1_R = \mathbb{P}(V)$

**LaTeX (`tikzcd`, Vol 0/1 ready):**
```latex
\begin{tikzcd}[column sep=3.4em, row sep=2.8em]
  S(\pi_3^*\mathcal{O}(-1))\; (e = -3,\; g^1_3)
    \arrow[dd, "S^1"']
    \arrow[dr, "\text{deg } 3\; (2I)"']
  & & UT(\Sigma_4)\; (e = -6,\; K_{\mathcal{B}}^{-1})
    \arrow[dd, "S^1"]
    \arrow[dl, "\text{deg } 6\; (S_3\text{-Galois})"] \\
  & S^3 = \mathrm{SU}(2)\; (e = -1)
    \arrow[dd, "\text{Hopf } S^1" near start]
  & \\
  \mathcal{B}_R\; (g=4,\, \chi=-6)
    \arrow[rr, equal]
    \arrow[dr, "\pi_3\; (\text{deg } 3,\, 12\text{ icos.})"']
  & & \mathcal{B}_R\; (g=4,\, \chi=-6)
    \arrow[dl, "z_\sigma\; (\text{deg } 6,\, 6\text{ branch pts})"] \\
  & \mathbb{P}^1_R = \mathbb{P}(V) &
\end{tikzcd}
```

**Mermaid (GitHub Markdown):**
```mermaid
flowchart TD
    G13["S(pi_3^* O(-1))<br/>e = -3, g^1_3 bundle (not K^(-1/2))"]
    UT["UT(Sigma_4)<br/>e = -6, K^(-1), n=3 jet split"]
    Hopf["S^3 = SU(2)<br/>e = -1 (Hopf)"]
    B1["Bring's Curve B_R<br/>g = 4, chi = -6"]
    B2["Bring's Curve B_R<br/>g = 4, chi = -6"]
    P1["P^1_R = P(V)"]

    G13 -->|"deg 3 (2I)"| Hopf
    UT -->|"deg 6 (S_3 Galois, Delta^2 fibre)"| Hopf
    G13 -->|"S^1"| B1
    UT -->|"S^1"| B2
    Hopf -->|"Hopf S^1"| P1
    B1 -->|"pi_3 (deg 3, 12 icosahedral pts)"| P1
    B2 -->|"z_sigma (deg 6, 6 branch pts)"| P1
    B1 ---|"id"| B2
```

**Unicode-Box Diagram:**
```text
   S(π₃*O(-1)) (e = -3, g¹₃)                          UT(Σ₄) (e = -6, K^{-1})
       │         ╲                                       ╱         │
       │ S¹       ╲ deg 3 (2I)         deg 6 (S₃, Δ±²) ╱           │ S¹
       │           ▼                                 ▼             │
       │                  S³ = SU(2)  (e = -1)                     │
       │                           │                               │
       ▼                           │ Hopf S¹                       ▼
    ℬ_R (g=4) ═════════════════════╪═══════════════════════════ ℬ_R (g=4)
         ╲                         ▼                         ╱
          ╲ π₃ (deg 3, 12 icos.)   │   z_σ (deg 6, 6 pts)   ╱
           └──────────────────▶ ℙ¹_R = ℙ(V) ◀──────────────┘
```

#### Diagram 2 (Upgraded): The Full 3-Layer Cascade — Generic Rank-$k$ `QOU` $\longrightarrow$ Rank-2 `QOU` $\longrightarrow$ Bring's Dual Covers

**LaTeX (`tikzcd`, Vol 0/1 ready):**
```latex
\begin{tikzcd}[column sep=2.2em, row sep=2.5em]
  \substack{\textbf{Layer 1: Generic Rank-}k\textbf{ QOU}\\
    0 \to \mathcal{O}(-1) \to \mathbb{P}(Y)\times_R Y \to Q \to 0}
    \arrow[r, "\langle\alpha,v\rangle=0"]
    \arrow[d, "k=2"']
  & \substack{\mathbb{F}(1,k-1;Y) \hookrightarrow \mathbb{P}(\mathrm{Ad}(Y))\\
    T_{v,\alpha}^2 = 0,\; 2\times 2\text{ minors}=0}
    \arrow[d, "\omega(v,v)=0\;\text{(collapse)}"]
  & \substack{\textbf{Generic decompositions}\\
    Y\otimes Y'\text{ (Segre)} \quad\big|\quad Y_p \oplus Y_r\text{ (split)}}
    \arrow[d, "(k,k')=(2,2)\;\big|\;(p,r)=(2,3)"] \\
  \substack{\textbf{Layer 2: Rank-2 QOU}\\
    \mathbb{P}(V) = \mathbb{P}^1_R,\; \mathcal{O}_q(\mathrm{SL}_{2,R})^{R^\times}}
    \arrow[r, hook, "\text{Veronese } (\cdot)J"]
  & \substack{\text{Killing null conic } h^2+ef=0\\
    \subset \mathbb{P}(\mathrm{Ad}(V)) = \mathbb{P}(\xi\oplus E_+\oplus E_-)}
  & \substack{\textbf{Layer 3: Bring } \mathcal{B}_R\; (30\in R^\times)\\
    W_4 \cong V\otimes V' \;\xleftrightarrow{\;\cdot J\;}\; V_{\mathrm{pair}}\oplus W_{\mathrm{col}}}
    \arrow[ll, bend left=16, "\pi_3\text{ (deg 3, }2I\text{) and } z_\sigma\text{ (deg 6, }10\text{ splits, }S_3\text{)}"]
\end{tikzcd}
```

**Mermaid (GitHub Markdown):**
```mermaid
flowchart TD
    subgraph L1["Layer 1: Generic Rank-k QOU over CommRing R (any k >= 2)"]
        Eul["0 -> O(-1) -> P(Y)xY -> Q -> 0<br/>P(Y) = P^(k-1)_R"]
        Flag["Incidence Flag F(1, k-1; Y) in P(Ad(Y))<br/>trace = <alpha,v> = 0  =>  T^2 = 0"]
        GenSeg["Generic Segre Y (x) Y'<br/>all 2x2 minors = 0, lrAct equivariant"]
        GenSplit["Generic Split Y = Y_p (+) Y_r<br/>P(Y) --> P(Y_p), blow-up P(Y_r)"]
        Eul --> Flag
    end

    subgraph L2["Layer 2: Rank-2 QOU Specialization (k = 2, V = R^2)"]
        P1["P(V) = P^1_R,  O_q(P^1_R) = O_q(SL_2,R)^(R^x)"]
        Conic["Killing Null Conic h^2 + ef = 0 in P(Ad(V))<br/>Veronese: segre2(v,v) * J"]
        P1 -->|"sympForm(v,v) = 0"| Conic
    end

    subgraph L3["Layer 3: Bring's Surface B_R (g = 4, 30 in R^x)"]
        CovA["Cover A: pi_3 (deg 3, 2I)<br/>W_4 = V (x) V',  (A M B^T) J = A (M J) B^(-1)<br/>e = -3, g^1_3 bundle (g^1_3 + (g^1_3)' = K_B)"]
        CovB["Cover B: z_sigma (deg 6, 10 splits, S_3)<br/>W_4 = V_pair (+) W_col, ColourCubic<br/>e = -6, UT(Sigma_4), n = 3 jet split"]
        CovA <-->|"same W_4 = H^0(B, K)"| CovB
    end

    Eul -->|"k = 2"| P1
    Flag -->|"omega(v,v) = 0 collapses flag"| Conic
    GenSeg -->|"(k, k') = (2, 2)"| CovA
    GenSplit -->|"(p, r) = (2, 3)"| CovB
    CovA -->|"base P(V)"| P1
    CovB -->|"base P(R^2_sigma)"| P1
```

**Unicode-Box Diagram:**
```text
┌──────────────────────────────────────────────────────────────────────────────┐
│ LAYER 1: Generic Rank-k QOU (Y = R^k, k ≥ 2, ANY [CommRing R])               │
│   0 → O(-1) → ℙ(Y)×Y → Q → 0     |  F(1,k-1;Y) ⊂ ℙ(Ad(Y)): ⟨α,v⟩=0 ⇒ T²=0    │
│   Segre Y⊗Y' (all 2×2 minors=0)  |  Split Y = Y_p ⊕ Y_r (blow-up ℙ(Y_r))     │
└───────────────┬───────────────────────────────────┬──────────────────────────┘
                │ k = 2  (ω(v,v) = 0 collapses flag)│ (2,2)-Segre │ (2,3)-Split
                ▼                                   ▼             ▼
┌────────────────────────────────────────┐  ┌──────────────────────────────────┐
│ LAYER 2: Rank-2 QOU (V = R²)           │  │ LAYER 3: Bring's Curve ℬ_R       │
│  ℙ(V) = ℙ¹_R  ──(·J)──▶ Null conic     │◀─┤  Cover A (π₃, deg 3, 2I):        │
│    ⊂ ℙ(Ad(V)) = ℙ(ξ ⊕ E₊ ⊕ E₋)         │  │    W₄ ≅ V⊗V', e=-3 (g¹₃ bundle)  │
│  O_q(ℙ¹_R) = O_q(SL₂,R)^{R×}           │◀─┤  Cover B (z_σ, deg 6, S₃, ×10):  │
└────────────────────────────────────────┘  │    W₄ = V_pair⊕W_col, e=-6, n=3  │
                                            └──────────────────────────────────┘
```

#### Diagram 3: Generalized Rank-$(k-1)$ Algebraic Cayley Sphere / Hyperboloid & $k = 2$ $\arctan$ / $\operatorname{arctanh}$ Diamond

**LaTeX (`tikzcd`, Vol 0/1 ready):**
```latex
\begin{tikzcd}[column sep=2.0em, row sep=2.6em]
  & \substack{\textbf{Generic chart } z \colon \iota \to R\text{ on } \mathbb{P}^{k-1}_R\\
    s = \sum_{i\in\iota} z_i^2}
    \arrow[dl, "1 + s \in R^\times"']
    \arrow[dr, "1 - s \in R^\times"]
  & \\
  \substack{\textbf{Algebraic sphere } S^{k-1}\\
    \bigl(\frac{1-s}{1+s}\bigr)^2 + \sum_i \bigl(\frac{2z_i}{1+s}\bigr)^2 = 1}
    \arrow[d, "k = 2\; (\iota = \mathrm{Unit})"']
  & & \substack{\textbf{Algebraic hyperboloid } H^{k-1}\\
    \bigl(\frac{1+s}{1-s}\bigr)^2 - \sum_i \bigl(\frac{2z_i}{1-s}\bigr)^2 = 1}
    \arrow[d, "k = 2\; (\iota = \mathrm{Unit})"] \\
  \substack{\textbf{Circle } c^2+s^2=1,\; d\theta = \frac{dz}{1+z^2}\\
    \theta = \arctan z\; (\texttt{arctanSeries})\\
    \mathrm{SU}(2)\text{ Hopf},\; \star_- \text{ lifts mod }\langle\beta,\gamma\rangle^2}
  & & \substack{\textbf{Hyperbola } c_h^2-s_h^2=1,\; d\eta = \frac{dz}{1-z^2}\\
    \eta = \operatorname{arctanh} z\; (\texttt{TanhChartGroupLaw})\\
    \mathrm{SL}_2(\mathbb{R})\text{ boost},\; \text{Kim's }\mathbb{P}^1\setminus\{\pm 1,\infty\}}
\end{tikzcd}
```

**Mermaid (GitHub Markdown):**
```mermaid
flowchart TD
    Top["Generic Affine Chart z : iota -> R on P^(k-1)_R<br/>s = sum_i z_i^2  (any CommRing R)"]
    Sph["Algebraic Sphere S^(k-1)<br/>(1-s)^2 + sum_i (2 z_i)^2 = (1+s)^2"]
    Hyp["Algebraic Hyperboloid H^(k-1)<br/>(1+s)^2 - sum_i (2 z_i)^2 = (1-s)^2"]
    SU2["k = 2: Circle c^2 + s^2 = 1<br/>d(theta) = dz/(1+z^2), arctanSeries<br/>SU(2) Hopf / O_q(SU(2)) mod (beta,gamma)^2"]
    SL2["k = 2: Hyperbola c_h^2 - s_h^2 = 1<br/>d(eta) = dz/(1-z^2) = 1/2(dz/(1-z)+dz/(1+z))<br/>SL_2(R) boost / Kim's P^1 \\ {+1, -1, infty}"]

    Top -->|"1 + s in R^x"| Sph
    Top -->|"1 - s in R^x"| Hyp
    Sph -->|"k = 2 (iota = Unit)"| SU2
    Hyp -->|"k = 2 (iota = Unit)"| SL2
```

**Unicode-Box Diagram:**
```text
           Generic affine chart z : ι → R on ℙ^{k-1}_R  (s = ∑ zᵢ²)
                            ╱                       ╲
           1 + s ∈ R×     ╱                           ╲     1 - s ∈ R×
                         ▼                             ▼
           Sphere S^{k-1} over R              Hyperboloid H^{k-1} over R
      (1-s)² + ∑(2zᵢ)² = (1+s)²           (1+s)² - ∑(2zᵢ)² = (1-s)²
                         │                             │
                k = 2 (ι = Unit)              k = 2 (ι = Unit)
                         ▼                             ▼
        Circle c²+s²=1, arctan z            Hyperbola c_h²-s_h²=1, arctanh z
        dθ = dz/(1+z²) (arctanSeries)       dη = dz/(1-z²) = ½(dz/(1-z)+dz/(1+z))
        SU(2) Hopf / O_q mod ⟨β,γ⟩²         SL₂(ℝ) boost / Kim's ℙ¹ \ {±1, ∞}
```

### 4C. Explicit Scope Boundaries (What Is NOT Claimed)

1. **No physical space-time reading adopted:** Identifying $\mathbb{P}(V)$ under $\pi_3$ or $z_\sigma$ with the state-bundle sphere of directions $\mathcal{S}_p$ in physical 3-space remains an **unadopted reading** (`bring-and-exceptional-divisor.md`, `2026-12-27-bring-base-divisor-directions.md` §2).
2. **Podleś quantum sphere $S^2_q$ ruled out for $\pi_3$ at $q \neq 1$:** By `QOU/QuantumGroup/PodlesFamilyBring.lean` (`poisson_vanish_at_ramified`, `height_zero_of_bracket_zero`, `icosahedron_not_coplanar`; `2026-12-27-podles-family-bring-cayley-closed-traces.md` §1), **no** flat quantization of Bring's surface maps onto any Podleś sphere with classical limit $\pi_3$, and $A_5$ does not survive on $S^2_q$ for $q \neq 1$ (`2026-12-27-bring-cover-meets-sphere.md` §5).
3. **No global compact $\mathfrak{su}(2)$ action on $UT(\Sigma_4)$:** By `bring-cone-link-unit-tangent-bundle.md` and `2026-12-27-bring-cover-meets-sphere.md` §1, the compact $\mathfrak{su}(2)$ triad is local on $\mathbb{H} = \mathbb{C}^2$, and every $S_5$-equivariant continuous map $UT(\Sigma_4) \to \mathrm{SU}(2)$ has degree $0$.
4. **No colour divisors $D_r, D_g, D_b$ constructed:** The six blow-up spheres $\mathcal{S}_c$ over the 6 branch points of $z_\sigma$ are distinct from the legacy triple $(D_r, D_g, D_b)$ cleaned up in `#22347`.
5. **No mass modification:** Nothing here modifies `def:mass-identity` (27–28 Dec ruling: mass is the closed braid trace with no geometric factor).
