# Pre-Registration: FSC Phase 7 — Single-Row Colour Sorting (`V ⊗ Sym^8 W`), Handle Coend `A^{⊗4}`, and `A_8` vs `E_8` Topology

**Date:** 2027-01-02
**Branch:** `claude/fsc-phase7-aether-handle-row-sorting-2027-01-02`
**Work Item:** `qou-vwl3`
**Parent Audits:** Phases 1–6 (`#22924`, `#22988`, `#22999`, `#23022`, `#23027`, `#23034`, `#23050`); sibling audits `2027-01-02-chain-response.md`, `2027-01-02-what-the-circuit-says.md`, `2027-01-02-linked-loops-general.md`, `2027-01-02-tetrahedral-flip-and-light.md`.
**Status:** PRE-REGISTERED BEFORE RUNNING ANY PHASE-7 COMPUTATION OR EVALUATING ANY NEW CANDIDATE FORMULA AT $q_0$.

---

## 0. Strict Anti-Fit & Computation Discipline

1. **Zero fitting (CAL-1/2/3 only).** Every identity, representation-theoretic dimension, Seifert determinant, and obstruction criterion is locked in this commit before executing `docs/audits/scripts/fsc_phase7_aether_row_sorting_audit.py`.
2. **Pure exact arithmetic.** All symbolic checks run over $\mathbb{Z}[q, q^{-1}]$ / $\mathbb{Q}(q)$ using `sympy` (`Poly`, `DomainMatrix`, `expand`, `Matrix.det` on small $8\times 8$ matrices) and exact `Fraction` / rational evaluations at $q_0$ (zero `float64`, zero `mpmath`, zero `mp.dps`).
3. **No edits to paper pages, Lean, or `ACCURACY.md` in Phase 7.** This is a research audit PR only.
4. **Already known beforehand (transparent disclosure):**
   - From Phases 1–6: $q_0 = 1.11127\ldots$, $q_0 [9]_{q_0}[10]_{q_0} = 136.823209$, $[9]_{q_0} = 10.363506$, $[10]_{q_0} = 11.894289$, $\Delta_{T(2,9)}(-q^2) = [9]_q$, $\Delta_{T(3,5)}(-q^2) = q^8+q^6-q^2-1-q^{-2}+q^{-6}+q^{-8}$ (`2.0994` at $q_0$), and $\dim_q(\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)) = [9]_q[10]_q = \sum_{k=1}^9 [2k]_q$.
   - Corpus files read before locking this pre-registration:
     - `folio/meqou-foundations/measurement-observation/sorting-color-energy*.md`
     - `folio/meqou-foundations/quantum-universes/frobenius-hopf-substrate.md` (`def:frobenius-hopf-aether`)
     - `folio/meqou-foundations/quantum-observable-universes/internal-coend-reflection-equation-algebra.md`
     - `folio/meqou-foundations/quantum-observable-universes/aether-coend-growth-and-tl-trace.md`
     - `folio/meqou-foundations/braids-and-knots/products-of-two-quantum-symmetric-powers.md`
     - `folio/meqou-standard-model/sm-forces-and-charges/standard-model.md` (`def:standard-model`, `S0–S2`)
     - `folio/meqou-standard-model/knots-particles-confinement/higgs-doublet-one-strand.md`, `higgs-bidoublet-vacuum.md`, `higgs-frobenius-nakayama.md`
     - `docs/audits/2027-01-02-tetrahedral-flip-and-light.md`, `2027-01-02-what-the-circuit-says.md`, `2027-01-02-linked-loops-general.md`, `2027-01-02-chain-response.md`.

---

## 1. Test 7A — Single-Row Colour Sorting (`V ⊗ Sym^8 W`) vs Two-Loop $V$ (`Hom(Sym^8 V, Sym^9 V)`)

### 1.1 Pre-Registered Algebraic Hypotheses
For a fundamental $U_q(\mathfrak{sl}_d)$ strand $X$ of degree $d \ge 2$, the $N$-th quantum symmetric power has quantum dimension given by the $q$-binomial coefficient:
$$
\dim_q(\mathrm{Sym}^N X) \;=\; \begin{bmatrix} N + d - 1 \\ d - 1 \end{bmatrix}_q \;=\; \frac{\prod_{j=1}^{d-1} [N + j]_q}{[d - 1]_q!}.
$$
We pre-register four exact checks:

- **7A-i (Exact Standard-Model Cancellation Identity):** Over $\mathbb{Z}[q, q^{-1}]$ (in cleared polynomial form, and as quotients over $\mathbb{Q}(q)$) for all $N = 1, \dots, 12$:
  $$
  [2]_q \cdot \dim_q(\mathrm{Sym}^N W) \;=\; [2]_q \cdot \frac{[N+1]_q [N+2]_q}{[2]_q} \;=\; [N+1]_q [N+2]_q \qquad (d_V = 2, \; d_W = 3).
  $$
  At $N = 8$: $\dim_q(V \otimes \mathrm{Sym}^8 W) = [9]_q [10]_q = \dim_q(\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V))$.

- **7A-ii (Uniqueness of $(d_V, d_W) = (2, 3)$):** Over all degree pairs $(d_V, d_W) \in \{2, 3, 4, 5, 6\}^2$:
  1. Test whether $\dim_q(V) \cdot \dim_q(\mathrm{Sym}^N W) = [N+1]_q [N+2]_q$ holds **for all $N \ge 1$** — predict **IF AND ONLY IF $(d_V, d_W) = (2, 3)$**.
  2. Test whether $\dim_q(V) \cdot \dim_q(\mathrm{Sym}^8 W) = [9]_q [10]_q$ holds **even at the single value $N = 8$** — predict **IF AND ONLY IF $(d_V, d_W) = (2, 3)$** across $\{2,\dots,6\}^2$.
  3. Test more generally whether $\dim_q(V) \cdot \dim_q(\mathrm{Sym}^N W)$ simplifies to **any** pure two-factor product $[a]_q [b]_q$ (with $a, b \ge 2$) identically in $N$ — predict **ONLY $d_W = 2$ (gives $[d_V]_q [N+1]_q$) and $(d_V, d_W) = (2, 3)$ (gives $[N+1]_q [N+2]_q$)**; for $d_W \ge 4$, the degree in $N$ at $q = 1$ is $d_W - 1 \ge 3$, so it can NEVER equal a degree-2 product $[N+1]_q[N+2]_q$ (nor cancel $[d_W-1]_q!$ in $\mathbb{Q}(q)$).

- **7A-iii (Exact Weight, Triality, and Neutral-Higgs Letter Share Audit inside $V \otimes \mathrm{Sym}^8 W$):**
  1. Using pivotal matrix $K_V = \mathrm{diag}(q, q^{-1})$ on $V$ and $K_W = \mathrm{diag}(q^2, 1, q^{-2})$ on $W$:
     - Compute the exact weight multiplicity table of $\mathrm{Sym}^8 W$ ($45$ monomials $x_1^{a_1} x_2^{a_2} x_3^{a_3}$, $a_1 + a_2 + a_3 = 8$, pivotal weight $q^{2(a_1 - a_3)}$) and verify $\sum_{a_1+a_2+a_3=8} q^{2(a_1 - a_3)} = \frac{[9]_q[10]_q}{[2]_q}$ identically in $\mathbb{Z}[q, q^{-1}]$.
     - Count exact pivotal-weight-$1$ states ($a_1 = a_3$) in $\mathrm{Sym}^8 W$ (predict: $5$ states, for $a_1 = a_3 \in \{0, 1, 2, 3, 4\}$).
     - Check $SU(3)_W$ colour neutrality (triality $N \bmod 3$): predict $8 \equiv 2 \pmod 3 \neq 0$, so $\mathrm{Sym}^8 W$ has **ZERO** $SU(3)_W$-singlet states and is **NOT** colour-neutral (irreducible representation $(8, 0)$ of $SU_q(3)$).
  2. Compare the three possible "neutral-Higgs letter share" formulas inside $V \otimes \mathrm{Sym}^8 W$:
     - **(Share 1 — Whole $v_-$ subspace):** $\frac{q^{-1} \dim_q(\mathrm{Sym}^8 W)}{\dim_q(V \otimes \mathrm{Sym}^8 W)} = \frac{q^{-1}}{[2]_q}$ (independent of $W$ and $N$).
     - **(Share 2 — Single basis state $v_- \otimes w_0$ of pivotal weight $q^{-1}$):** $\frac{q^{-1}}{\dim_q(V \otimes \mathrm{Sym}^8 W)} = \frac{1}{q [9]_q [10]_q}$ (hits the bare formula, **ONLY** by choosing $1$ of $5$ weight-$1$ states in $\mathrm{Sym}^8 W$ AND choosing $v_-$ over $v_+$ in $V$).
     - **(Share 3 — All pivotal-weight-$q^{-1}$ states in $v_- \otimes \mathrm{Sym}^8 W$):** $\frac{5 q^{-1}}{\dim_q(V \otimes \mathrm{Sym}^8 W)} = \frac{5}{q [9]_q [10]_q}$ (misses by factor $5$).
     - **(Share 4 — Wrong division: normalized Higgs letter $\frac{q^{-1}}{[2]_q}$ divided by $\dim_q(\mathrm{Sym}^8 W)$ alone):** $\frac{q^{-1}/[2]_q}{[9]_q[10]_q/[2]_q} = \frac{1}{q[9]_q[10]_q}$ — verify this is algebraically identical to Share 2 because dividing by $[2]_q \cdot \dim_q(\mathrm{Sym}^8 W)$ IS dividing by $\dim_q(V \otimes \mathrm{Sym}^8 W)$!

- **7A-iv (Structural Comparison with Two-Loop $V$):** Compare `V ⊗ Sym^8 W` side-by-side against `Hom(Sym^8 V, Sym^9 V) ≅ (Sym^8 V)^* ⊗ Sym^9 V`: single row of $8$ $W$-strands + $1$ $V$-strand (9 strands total, non-self-dual $W$, triality $2 \bmod 3$) vs two rows of $8$ and $9$ $V$-strands (self-dual $V$, Pieri/Clebsch–Gordan $\bigoplus_{k=1}^9 \mathrm{Sym}^{2k-1} V$).

### 1.2 Pass / Fail Criteria for Test 7A
- **DERIVED** only if $(d_V, d_W) = (2, 3)$, $N = 8$, the single state $v_- \otimes w_0$, and the identification of its share with $\alpha_{\mathrm{EM}}$ all follow from `S0–S2` without extra selection.
- **PARTIAL STRUCTURAL LOCK / REDUCED TO NAMED GAPS** if $(d_V, d_W) = (2, 3)$ is uniquely locked by the $[2]_q$ cancellation while $N = 8$, colour non-neutrality, single-state selection ($1$ of $5$), $v_-$ chirality, and the bridge to $\alpha_{\mathrm{EM}}$ remain unforced.

---

## 2. Test 7B — Corpus Audit of `sorting-color-energy` and the Handle Coend `A^{⊗4}` (`V` vs `W`)

### 2.1 Pre-Registered Checks
- **7B-i (`sorting-color-energy` on $V$ vs $W$ via Explicit Jimbo $R$-Matrix):**
  - Construct the explicit $U_q(\mathfrak{sl}_2)$ ($4 \times 4$) and $U_q(\mathfrak{sl}_3)$ ($9 \times 9$) Hecke braid matrices $\check{R}_V, \check{R}_W$ obeying $(\check{R} - q)(\check{R} + q^{-1}) = 0$.
  - Verify exact spectral projectors $e_+ = \frac{\check{R} + q^{-1}}{[2]_q}$ (eigenvalue $q$, image $\mathrm{Sym}^2$) and $e_- = \frac{q - \check{R}}{[2]_q}$ (eigenvalue $-q^{-1}$, image $\Lambda^2$):
    - On $V \otimes V$: $\mathrm{rank}(e_+) = 3$, $\mathrm{rank}(e_-) = 1$, $\mathrm{Tr}_q(e_+) = [3]_q$, $\mathrm{Tr}_q(e_-) = 1$ ($\Lambda^2 V \cong \emptystrand$, Temperley–Lieb cup-cap $e_i = [2]_q e_-$).
    - On $W \otimes W$: $\mathrm{rank}(e_+) = 6$, $\mathrm{rank}(e_-) = 3$, $\mathrm{Tr}_q(e_+) = \frac{[3]_q[4]_q}{[2]_q} = [3]_q \cdot \frac{[4]_q}{[2]_q} = q^4 + q^2 + 2 + q^{-2} + q^{-4}$, $\mathrm{Tr}_q(e_-) = [3]_q$ ($\Lambda^2 W \cong W^* \not\cong \emptystrand$, NOT Temperley–Lieb!).
  - Construct the $27 \times 27$ sorting-energy Hamiltonian $H_{\mathrm{sort}}^{(3)} = [2]_q (e_-^{(1)} + e_-^{(2)})$ on $W^{\otimes 3}$ explicitly over $\mathbb{Q}(q)$ and verify its zero-energy kernel $\ker H_{\mathrm{sort}}^{(3)} = \mathrm{Sym}^3(W)$ has exact classical rank $\binom{5}{2} = 10$ and exact quantum trace $\mathrm{Tr}(K_W^{\otimes 3} P_{\mathrm{Sym}^3 W}) = \frac{[4]_q[5]_q}{[2]_q}$!
  - Audit whether `folio/meqou-foundations/measurement-observation/sorting-color-energy*.md` selects $W$ over $V$ (audit finding already visible from text: prose says "colour fibre", math uses a generic fundamental Hecke strand $V$ with $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, valid for both $V$ and $W$).

- **7B-ii (Handle Coend $\mathfrak{F}_{\mathcal{A}}^{\otimes 4}$ Fundamental Sector — $V$ vs $W$ & Self-Duality Obstruction):**
  - Compute exact quantum dimensions of the fundamental-sector truncations of the Lyubashenko–Majid coend $\mathfrak{F}_{\mathcal{A}} = \int^{X} X^\vee \otimes X$:
    - $A_V := V^* \otimes V$: $\dim_q = [2]_q^2 = 1 + [3]_q$.
    - $A_W := W^* \otimes W$: $\dim_q = [3]_q^2 = 1 + [2]_q[4]_q$ (adjoint of $SU_q(3)$ has $\dim_q = [3]_q^2 - 1 = [2]_q[4]_q$, `8` at $q=1$).
    - $A_{V \oplus W \oplus L} := (V^* \otimes V) \oplus (W^* \otimes W) \oplus (L^* \otimes L)$: $\dim_q = [2]_q^2 + [3]_q^2 + 1$.
  - **Self-duality / handle-leg parity test on genus $g = 4$:**
    - For $V$ ($V^* \cong V$): $A_V^{\otimes 4} = (V^* \otimes V)^{\otimes 4} \cong V^{\otimes 8}$, whose zero-sorting-energy symmetric kernel IS $\mathrm{Sym}^8(V)$ ($\dim_q = [9]_q$).
    - For $W$ ($W^* \not\cong W$): $A_W^{\otimes 4} = (W^* \otimes W)^{\otimes 4} \cong (W^*)^{\otimes 4} \otimes W^{\otimes 4}$ has **4 copies of $W^*$ and 4 copies of $W$**, total triality $0 \bmod 3$. Its per-sector sorted symmetric subspace is $\mathrm{Sym}^4(W^*) \otimes \mathrm{Sym}^4(W)$, with
      $$
      \dim_q\!\bigl(\mathrm{Sym}^4(W^*) \otimes \mathrm{Sym}^4(W)\bigr) = \left(\frac{[5]_q[6]_q}{[2]_q}\right)^2 \qquad (\text{classical } 15^2 = 225 \neq 45).
      $$
      Verify exact symbolic difference and values at $q_0$ against $\dim_q(\mathrm{Sym}^8 W) = \frac{[9]_q[10]_q}{[2]_q}$ and $[9]_q[10]_q$.
  - Audit whether `def:frobenius-hopf-aether`, `internal-coend-reflection-equation-algebra.md`, `aether-coend-growth-and-tl-trace.md`, or `S0–S2` forces restricting $\mathfrak{F}_{\mathcal{A}}$ to $W^* \otimes W$ or converting $W^*$ legs into $W$ legs.

---

## 3. Test 7C — Exact $A_8$ Row vs $E_8$ Tree Seifert Form on $\Sigma_4$, $D_8$ Exclusion, Maximal-Chain Topology, & Electrical-Divider vs Higgs-Doublet Loose End

### 3.1 Pre-Registered Checks
- **7C-i (Tree Seifert Determinant & Orientation Independence):**
  - For any tree $T$ on $n$ vertices with adjacency matrix $A_T$ and any edge-oriented Seifert matrix $V_T$ ($1$ on diagonal, $-1$ on oriented edges, $0$ elsewhere so $V_T + V_T^\top = 2I - A_T$), prove and verify symbolically over $\mathbb{Z}[q, q^{-1}]$ that:
    $$
    \det\bigl(q^{-1} V_T + q V_T^\top\bigr) \;=\; \det\bigl([2]_q I - A_T\bigr),
    $$
    independent of edge orientation!
  - Compute exact determinants, $q = 1$ values, and exact rational values at $q_0$ for all three 8-vertex Dynkin trees:
    - **$A_8$ row (`T(2,9)`):** $\det(q^{-1} V_{A_8} + q V_{A_8}^\top) = [9]_q$ (`9` at $q=1$).
    - **$E_8$ tree (`T(3,5)`):** $\det(q^{-1} V_{E_8} + q V_{E_8}^\top) = q^8 + q^6 - q^2 - 1 - q^{-2} + q^{-6} + q^{-8}$ (`1` at $q=1$).
    - **$D_8$ tree:** compute $\det(q^{-1} V_{D_8} + q V_{D_8}^\top)$ (`4` at $q=1$? verify exact polynomial!).
  - Compute exact nullity of the skew intersection matrix $\Omega_T = V_T - V_T^\top$ (over $\mathbb{Q}$) for $A_8$, $E_8$, and $D_8$, deriving boundary count $b = \mathrm{nullity}(\Omega_T) + 1$, genus $g = \mathrm{rank}(\Omega_T)/2$, and Euler characteristic $\chi = 2 - 2g - b = 1 - n$:
    - Predict: $A_8$ has $(b, g, \chi) = (1, 4, -7)$; $E_8$ has $(b, g, \chi) = (1, 4, -7)$; $D_8$ has $(b, g, \chi) = (3, 3, -7)$ (excluded from genus $4$!).

- **7C-ii (Maximal-Chain Euler Theorem on $\Sigma_g$):**
  - Verify symbolically for $k = 1, \dots, 12$ that plumbing a row $A_k$ of $k$ bands yields $\chi(A_k) = 1 - k$ and:
    - $k = 2g$ (even): $\mathrm{nullity}(\Omega_{A_{2g}}) = 0 \implies b = 1$, genus $g$ (1 cap disc; at $g = 4$: $k = 8$).
    - $k = 2g + 1$ (odd): $\mathrm{nullity}(\Omega_{A_{2g+1}}) = 1 \implies b = 2$, genus $g$ (cap + cup; at $g = 4$: $k = 9$).
    - $k = 2g + 2$ (even): $\mathrm{nullity}(\Omega_{A_{2g+2}}) = 0 \implies b = 1$, genus $g + 1$ (cannot embed in $\Sigma_g$; at $g = 4$: $k = 10$ requires genus $5$).

- **7C-iii (Electrical-Divider vs Higgs-Doublet Loose End Audit):**
  - Perform an exact structural comparison across the corpus of the **three distinct origins** of the same Laurent factor $q^{-1} / ([9]_q [10]_q)$:
    1. Electrical cable / parallel-wire divider (`CircuitShares.lean`, `what-the-circuit-says.md` §11(2)): $q^{-1} = \sqrt{a/b}$ (forward-vs-backward directed link ratio).
    2. Higgs / $V$-doublet basis-letter share (`tetrahedral-flip-and-light.md` §10, `higgs-frobenius-nakayama.md`, `V ⊗ Sym^8 W`): $q^{-1} = K_{V, 22}$ (pivotal weight of one basis letter $v_- \in V$, which is not a morphism $\emptystrand \to V$ by Schur's lemma in `higgs-bidoublet-vacuum.md`).
    3. Aether-ring Coulomb factor (`CoulombVacuumRing.lean`): $q^{-1} = \hbar_q c_q \in K_q \setminus K$.
  - Check whether any page or Lean theorem in the corpus equates these three objects.

---

## 4. Test 7D — Synthesis & Honest Verdict Protocol

Classify every sub-test cleanly as **DERIVED**, **PARTIAL STRUCTURAL LOCK / REDUCED TO NAMED GAPS**, or **NO-GO PROVED**, explicitly naming:
1. What `V ⊗ Sym^8 W` + `sorting-color-energy` + maximal-chain topology genuinely unify;
2. Every exact algebraic, representation-theoretic, and physical wall that remains open (including why $n = 8$ colour strands on $W$ vs $4$ handle pairs $W^* \otimes W$, colour non-neutrality of $\mathrm{Sym}^8 W$, single-state & $v_-$ selection, electrical-divider vs Higgs-doublet separation, why $1/\alpha_{\mathrm{EM}}$ equals this share, and the transcendental $+\frac{2}{3\pi} \notin K_q$).
