# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 5 Pre-Registration: Nonlinear Normalization, Hopf-Link / Wenzl–Jones / Cassini Unity, and the `+0.2128` Residual

Date: 2027-01-02. Branch: `claude/fsc-phase5-nonlinear-norm-hopf-wenzl-2027-01-02`. Work item: `qou-vwl3`.
Status: **Pre-registration committed BEFORE any Phase-5 symbolic or numerical evaluation.** Zero edits to `folio/`, `ACCURACY.md`, or Lean files; zero Lean builds.

---

## 0. Context & Strict Anti-Fit Protocol

Phases 1–4c (`#22924`, `#22988`, `#22999`, `#23022`, `#23027`) together with `QOU/Observations/CoulombVacuumRing.lean` narrow the fine-structure constant problem to a single vacuum-ring equation:
$$
  \alpha_{\mathrm{EM}} \;=\;
  \underbrace{q^{-1}}_{\in K_q\setminus K\text{ (PROVED: }\hbar_q c_q = q^{-1}\text{)}}
  \;\times\;
  \underbrace{\frac{e_0^2}{\hbar c}}_{\in K\text{ (OPEN: }[9]_q[10]_q\, e_0^2 = \hbar c\text{)}}.
$$
Every linear action route ($S = f_0 \langle F, F\rangle$) fails because a linear quadratic form always admits a free scalar rescaling $f_0 \mapsto c f_0$ ($c \in K^\times$). Phase 5 systematically tests the **only mechanisms capable of breaking linear scale freedom**: nonlinear algebraic normalization ($p_n^2 = p_n$, Q-system $m m^* = g\,\mathrm{id}_A$, nonlinear shunt/bootstrap), the exact 4-way Wenzl–Jones / Cassini / Hopf-link / Bring-chain equivalence, and the `+0.2128` (`+0.1553%`) residual above $q_0[9]_{q_0}[10]_{q_0} = 136.823209$.

**Strict Rules (P5-G1 to P5-G4):**
- **P5-G1 (Pre-registration & zero fitting).** Every candidate formula in Tests 5A–5C is fixed in this commit before evaluating a single number at $q_0$. No coefficient, integer, or sign may be adjusted after evaluation.
- **P5-G2 (Pure exact arithmetic).** All computations use pure exact `sympy` / `DomainMatrix` / `fractions.Fraction` over $\mathbb{Q}(q)$ (zero `float64`, zero `mpmath`, zero `mp.dps`).
- **P5-G3 (No duplication of `#23030`).** Build directly on `#23030` (`2027-01-02-does-the-vacuum-have-a-number-of-ways.md` and `2027-01-02-the-massless-state-on-the-strands.md`), `aether-shunt-forced.md`, `haploid-aether-q-system-uqrep.md`, and `em-coupling-chern-simons.md`.
- **P5-G4 (Three-tier verdict).** Each test is classified strictly as **DERIVED**, **REDUCED TO 1 EXACT GAP**, or **NO-GO PROVED**.

---

## Test 5A — Unified 4-Way Algebraic Unity (Hopf-Link / Wenzl–Jones / Cassini / Bring-Chain) & Non-Verlinde Cutoff $k_{\max} = 9$

1. **5A-i (Exact 4-way algebraic unity over $\mathbb{Q}(q)$ for all $N \ge 1$):**
   Prove/verify symbolically:
   - **Hopf-link Stokes sum:** $\sum_{k=1}^{N} [2k]_q = [N]_q[N+1]_q$ via exact telescoping $[2k]_q = [k]_q[k+1]_q - [k-1]_q[k]_q$; test uniqueness of outer colour $d_1 = 2$ by computing exact closed forms of $\sum_{k=1}^N [d_1 k]_q$ for $d_1 \in \{1, 2, 3, 4, 5\}$!
   - **Wenzl–Jones / Cassini recursion defect:** $\mu_{N+1} - \mu_N = \frac{[N]_q}{[N+1]_q} - \frac{[N-1]_q}{[N]_q} = \frac{1}{[N]_q[N+1]_q}$ (from Cassini $[N]_q^2 - [N-1]_q[N+1]_q = 1$, `q-integers-over-vacuum-ring.md` item 3).
   - **Bring-chain Schur share factorization:** $\Delta_N(A^{-1}aV)_{11} = q^{-1}(\mu_{N+1} - \mu_N) = \frac{1}{q[N]_q[N+1]_q}$ (exact product of `CoulombVacuumRing.lean`'s Hilbert-90 quotient $\hbar_q c_q = q^{-1} \in K_q\setminus K$ times the vacuum-ring Wenzl–Jones defect $\mu_{N+1} - \mu_N \in K$!).
2. **5A-ii (Attack non-Verlinde cutoff $k_{\max} = 9$ & unit weight $1$ at real $q_0 > 1$):**
   - Compute exact Kirby-weighted Hopf-link sum $S_{\mathrm{Kirby}}(N) = \sum_{k=1}^N [k]_q [2k]_q$ and framed alternating sum $S_{\mathrm{framed}}(N) = \sum_{k=1}^N (-1)^{k-1} q^{(k^2-1)/2} [2k]_q$ for $N = 9$ (symbolically and at $q_0$), testing whether either telescopes to $[9]_q[10]_q$ or lies near $137.036$.
   - Audit `torus-link-jones-polynomial.md`, `figure-eight-quadratic.md`, and `#23030` (`2027-01-02-does-the-vacuum-have-a-number-of-ways.md` §4–5) for whether ANY page connects $\mu_{10} - \mu_9$ or the unit-weight sum $\sum_{k=1}^9 [2k]_q$ to an electromagnetic observable.

---

## Test 5B — Nonlinear Scale-Fixing Mechanisms (Breaking Linear Scale Freedom $f_0 \mapsto c f_0$)

1. **5B-i (Wenzl–Jones idempotent $p_n^2 = p_n$):**
   The nonlinear equation $p_n^2 = p_n$ fixes $\mu_n = [n-1]_q/[n]_q$ and $\mathrm{tr}_q(p_n) = [n+1]_q$ with zero free prefactor $f_0$. Evaluate $1/(q(\mu_{n+1} - \mu_n)) = q[n]_q[n+1]_q$ across all canonical QOU strand numbers $n \in \{2\text{ (}\deg V),\, 3\text{ (}\deg W),\, 5\text{ (}V\oplus W),\, 8\text{ (Bring curves)},\, 9\text{ (Bring strands)}\}$, audit `folio/` for occurrences of $p_8, p_9$, and determine whether any QOU axiom assigns electromagnetic vacuum polarization or photon emission to $V^{\otimes 9} \to V^{\otimes 10}$.
2. **5B-ii (Standard Q-System / Frobenius–Hopf Aether $m m^* = g\,\mathrm{id}_A$, $\eta^*\eta = 1$ — `haploid-aether-q-system-uqrep.md`):**
   Nonlinearity of $m m^* = g\,\mathrm{id}_A$ fixes the minimal intrinsic dimension $g = \dim_q(A)$ with zero free $f_0$. Evaluate exact $g = \dim_q(A)$ (in $K$) and $q\cdot g$ (in $K_q$) at $q_0$ for **all 11 natural categorical algebras** in the QOU model:
   - `Q1`: $\mathrm{End}(V)$ ($\dim_q = [2]_q^2$);
   - `Q2`: $\mathrm{End}(W)$ ($\dim_q = [3]_q^2$);
   - `Q3`: $\mathrm{End}(V \oplus W)$ ($\dim_q = ([2]_q + [3]_q)^2$);
   - `Q4`: $\mathcal{G} = \Lambda^{\mathrm{even}}(W\oplus V)$ ($\dim_q = (q+1)^2(q^2+1)^2/q^3$);
   - `Q5`: $\mathcal{G}\oplus\mathcal{G}^*$ ($2\dim_q\mathcal{G}$);
   - `Q6`: $\mathcal{M} = \mathcal{G}^{\oplus 3}$ ($3\dim_q\mathcal{G}$);
   - `Q7`: $\mathcal{M}\oplus\mathcal{M}^*$ ($6\dim_q\mathcal{G}$);
   - `Q8`: $\mathrm{End}(\mathcal{G})$ ($(\dim_q\mathcal{G})^2$);
   - `Q9`: Bring-surface symmetry algebra $\mathbb{C}[S_5]$ ($\dim = 120$);
   - `Q10`: $\mathrm{End}(\mathrm{Sym}^8 V)$ ($\dim_q = [9]_q^2$);
   - `Q11`: $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$ ($\dim_q = [9]_q[10]_q$, non-algebra bimodule benchmark).
   **Pass criterion:** Does ANY haploid Q-system built from `S0–S2` (without inputting $n = 9$ by hand) yield $g$ or $q\cdot g$ within $1\%$ of $137.036$?
3. **5B-iii (Forced Shunt & Network Equations — `aether-shunt-forced.md`):**
   Audit `aether-shunt-forced.md` to determine whether the forced fusion-graph shunt $m^2 = \dim_q X - \dim X$ ($t(q-1)^2$ for $V$, $h^2$ for $W$) yields a **nonlinear** self-consistency equation fixing $\alpha_{\mathrm{EM}}$, or remains linear in the source $J$ (`(L + m^2)P = J`) with a free overall scalar $c_0$ (line 35) and no spatial scale (line 37).

---

## Test 5C — Exact Audit of the `+0.2128` Residual (`136.823209 → 137.035999`, `+0.1553%`)

1. **Corpus inventory:** Record exact provenance, values, residuals, and epistemic status (*Selected* vs *Derived*) of every existing subleading correction in `em-coupling-chern-simons.md` and `ACCURACY.md` (CS tower $\kappa_{\mathrm{Witten}}$, $\kappa_{\mathrm{Seifert}}$, Form B/C additive $2/(3\pi) + \alpha H(1 - h^2\alpha)$).
2. **Pre-registered non-fitted canonical candidates in $K_q$ (evaluated at $q_0$ with ZERO tuning):**
   Let $X_0 = q_0[9]_{q_0}[10]_{q_0} = 136.8232089$ and $\Delta = 1/X_0$:
   - `R1`: Positive self-feedback shunt $\alpha_{\mathrm{eff}} = \frac{\Delta}{1 + \Delta} \implies 1/\alpha_{\mathrm{eff}} = X_0 + 1$;
   - `R2`: Negative self-feedback shunt $\alpha_{\mathrm{eff}} = \frac{\Delta}{1 - \Delta} \implies 1/\alpha_{\mathrm{eff}} = X_0 - 1$;
   - `R3`: Forced $W$-shunt / $K_q/K$ discriminant shift $X_0 + h_0^2$ ($h_0^2 = \delta_0^2 - 4$);
   - `R4`: Forced $V$-shunt / bulk quantum pressure shift $X_0 + (\delta_0 - 2)$ ($\delta_0 - 2 = (q_0 - 1)^2 / q_0$);
   - `R5`: Next Wenzl–Jones / Cassini step additive $X_0 + \frac{1}{q_0[10]_{q_0}[11]_{q_0}}$ and multiplicative $X_0 \bigl(1 + \frac{1}{[10]_{q_0}[11]_{q_0}}\bigr)$;
   - `R6`: QED 1-loop Schwinger / vacuum-polarization benchmark $X_0 + \frac{2}{3\pi}$ (noting $\pi \notin K_q$ is transcendental);
   - `R7`: Single-step $V$-shunt per curve $X_0 + 9(\delta_0 - 2)$ and $X_0 + 8(\delta_0 - 2)$ (sum of forced $V$-shunts across the 8 or 9 curves of the Bring chain!).
   **Pass criterion:** Report exact values and relative errors vs CODATA `137.035999177` honestly for EVERY candidate — no post-hoc selection!

---

## Test 5D — Lean 4 Formalization Blueprint

Catalogue the crispest 0-sorry pure-algebraic `[CommRing R]` theorems from Phases 4, 4b, 4c, and 5 ready for a clean Lean 4 PR once a host Lean build slot frees.
