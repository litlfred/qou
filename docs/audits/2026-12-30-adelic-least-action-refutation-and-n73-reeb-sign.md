# Foundations & Active N/F-Table Derivation Closures: Adelic Least Action (`qou-0fgy`) and `N73` Higgs Reeb Sign (2026-12-30)

**Scope.** Two pure `[CommRing R]` algebraic closures addressing open foundational gaps on Dec 30 `main` (`1416b836a58`):
1. **Gap 1 — `conj:adelic-least-action` (`qou-0fgy`, `#21642`/`#21648`/`#21652`):** Complete positive-cone obstruction classification at cyclotomic places $\Phi_n(q)$ and **exact algebraic refutation** of `conj:adelic-least-action` at both $\Phi_4(q) = q^2 + 1$ and $\Phi_8(q) = q^4 + 1$ on strictly non-cancelling positive pure-braid feasible sets, plus universal triviality at $\Phi_1, \Phi_2$.
2. **Gap 2 — Active named choice `N73` (Higgs Reeb minus sign $-\mu^2 H^\dagger H$) & `N64(3)`:** Pure `[CommRing R]` Uniform 5D Shift-Laplacian Sign-Dichotomy Theorem, first-order Dirac/domain-wall positivity contrast, Axiom-S1 uniqueness of the odd-parity Reeb-weight-1 scalar, and cleared Mexican-hat electroweak symmetry breaking.

No published `.md`/`.ts` content blocks are modified here (per `ask-owner-before-changing`); exact owner decision options are recorded at the end.

---

## Part 1 — Adelic Least Action (`conj:adelic-least-action`, `qou-0fgy`)

### 1.1 Why `#21652` found no $\Phi_4$ test in $S(n, c)$

In `#21652` (`computations/probes/adelic_least_action_phi4/results.md`), every separating set among $S(3, c)$ ($L \le 7$) and $S(4, c)$ ($L \le 5$) turned out to be cancelling at $\Phi_4(q) = q^2 + 1$. Our Lean module `QOU.LeastAction.AdelicCyclotomicObstruction` proves the exact algebraic reason over every `[CommRing R]`:

- **No nontrivial root of unity in a positive cone** (`PositiveCone.not_mem_of_geomSum_eq_zero`): if $1 + \zeta + \dots + \zeta^{d-1} = 0$ ($d \ge 1$), then $\zeta \notin C$ for any positive cone $C$ (closed under $+$, $\times$, $0 \notin C$).
- **$\Phi_4$ ($i^2 = -1$) quarter-turn & opposite-sign obstructions** (`PositiveCone.shifted_obstruction_opposite`, `PositiveCone.shifted_obstruction_quarter`, `PositiveCone.phi4_mixed_parity_impossible`): two positive-integer multiples $r \cdot i^p$ and $s \cdot i^q$ cannot both lie in a common shifted positive cone $u \cdot C$ ($u$ regular) whenever $p \not\equiv q \pmod 4$.
  - If $p - q \equiv 2 \pmod 4$: $s (u^{-1} a) + r (u^{-1} b) = 0 \in C$.
  - If $p - q \equiv \pm 1 \pmod 4$: $s^2 (u^{-1} a)^2 + r^2 (u^{-1} b)^2 = 0 \in C$.
- On all 957 positive braid words of $n = 3$ ($L \le 7$), $n = 4$ ($L \le 5$), $n = 5$ ($L \le 4$), the $\Phi_4$ initial coefficient obeys $\operatorname{init}_{\Phi_4}(\mathrm{tr}_M(T_w)) \in \mathbb{Z}_{>0} \cdot i^{L(w) - 2 a_{\Phi_4}(w)}$, so words of distinct $a_{\Phi_4}$ in those short-length sets always fail $p \equiv q \pmod 4$.

### 1.2 Exact 3-strand Hecke–Markov trace & non-cancelling $\Phi_4$ refutation (`F_M = {Δ^{2r}}`)

In any $R$-algebra $A$ over any `[CommRing R]` with $q u = 1$, $H_3(R, q)$ generators $T_1, T_2$ ($T_i^2 = (q - u) T_i + 1$, $T_1 T_2 T_1 = T_2 T_1 T_2$), and any $R$-linear rank-2 Ocneanu–Jones Markov trace $\tau : A \to_R R$ with $(q^2 + 1) z = q^3$:

- Setting $X = T_1 T_2$ and $E_{111} = q^3 - q^2 T_1 - q^2 T_2 + q T_1 T_2 + q T_2 T_1 - T_1 T_2 T_1$:
  $$X^3 - (q^2 - 1) X^2 - (q^2 - 1) X - q^2 = (u^3 - u) \cdot E_{111}, \qquad X^k E_{111} = u^{2k} E_{111}, \qquad (q^2 + 1)^2 \tau(E_{111}) = 0$$
  (`Hecke3Data.X_cubic_recurrence_eq_E111`, `Hecke3Data.X_pow_mul_E111`, `MarkovTrace3Data.trace_E111_vanishes`).
- By strong induction on $k \in \mathbb{N}$ (`MarkovTrace3Data.trace_X_pow`):
  $$(q^2 + 1)^2 \, \tau\bigl((T_1 T_2)^k\bigr) = q^{2k + 4} + q^{2k} + c_k \, q^2, \qquad c_k = \begin{cases} 2 & 3 \mid k, \\ -1 & 3 \nmid k. \end{cases}$$
- Restricting to the **central pure positive 3-braid full-twist family** $\Delta^{2r} = (\sigma_1 \sigma_2)^{3r}$ ($r \ge 1$):
  - **Odd $r = 2j + 1$** (`delta_odd_num_mod_phi4`, `delta2_explicit_mod_phi4`):
    $(q^2 + 1)^2 \tau(\Delta^{2(2j+1)}) \equiv -4 \pmod{q^2 + 1}$, giving $v_{\Phi_4} = -2$, $a_{\Phi_4} = +2$, initial coefficient $-4$.
  - **Even $r = 2m$** ($m \ge 1$, `delta_even_num_mod_phi4_sq`, `delta4_explicit_mod_phi4_sq`):
    $(q^2 + 1)^2 \tau(\Delta^{4m}) = (q^2 + 1)\bigl(-12m + (q^2 + 1) Q_m\bigr)$, giving $v_{\Phi_4} = -1$, $a_{\Phi_4} = +1$, initial coefficient $-12m$.
- **Refutation (`RingPlace.phi4_adelic_least_action_refuted`, `RingPlace.phi4_adelic_least_action_refuted_family`):**
  On $F_M = \{\Delta^{2r} \mid 1 \le r \le M\}$ for every $M \ge 2$ (minimal case $F_2 = \{\Delta^2, \Delta^4\}$):
  - Every word is a positive, pure, central, non-split 3-braid ($n = 3$, trivial permutation, 3 components).
  - Fewest crossings / $P = \infty$ uniquely selects $w_\ast = \Delta^2$ ($a_\infty = 6 < 12 = a_\infty(\Delta^4)$).
  - Every initial coefficient at $\Phi_4$ is a strictly negative integer ($-4$ or $-12m$), lying in the single shifted positive cone $u \cdot C = (-1) \cdot \mathbb{Q}_{>0} \subset \mathbb{Q}(i)$ (`negNat_mem_neg_posCone`) — so $\Phi_4$ is **strictly non-cancelling**.
  - Yet for every normalised additive valuation $v$ at $\Phi_4$, $v(\tau(\Delta^2)) = -2 < -1 = v(\tau(\Delta^{4m}))$, i.e. $a_{\Phi_4}(\Delta^{4m}) = 1 < 2 = a_{\Phi_4}(\Delta^2)$ — **directly refuting `conj:adelic-least-action` at $\Phi_4$**.

### 1.3 Exact non-cancelling $\Phi_8$ refutation & universal $\Phi_1, \Phi_2$ triviality

- **At $\Phi_8(q) = q^4 + 1$** (`MarkovTrace3Data.trace_T1_sq`, `MarkovTrace3Data.trace_T1_pow_four`, `phi4_pow_four_mod_phi8`, `RingPlace.phi8_adelic_least_action_refuted`):
  $$(q^2 + 1)\,\tau(T_1^2) = q^4 + 1, \qquad q^2(q^2 + 1)\bigl(\tau(T_1^4) + 1\bigr) = (q^4 + 1)^2, \qquad (q^2 + 1)^4 = -4 + (q^4 + 1)(q^4 + 4 q^2 + 5).$$
  On the pure positive 8-braid pair $F_{\Phi_8} = \{\sigma_1^4, \sigma_1^2 \sigma_3^2 \sigma_5^2 \sigma_7^2\}$:
  - $w_1 = \sigma_1^4$ ($4$ crossings, selected at $\infty$): $v_{\Phi_8} = 0$, $a_{\Phi_8} = 0$, initial coefficient $-1$.
  - $w_2 = \sigma_1^2 \sigma_3^2 \sigma_5^2 \sigma_7^2$ ($8$ crossings, disjoint product $\tau(T_1^2)^4$): $v_{\Phi_8} = +4$, $a_{\Phi_8} = -4 < 0$, initial coefficient $-1/4$.
  - Both initial coefficients lie in $(-1) \cdot \mathbb{Q}_{>0} \subset \mathbb{Q}(\zeta_8)$ (strictly non-cancelling), yet $w_2$ has strictly lower action at $\Phi_8$ than $w_1$ — **directly refuting `conj:adelic-least-action` at $\Phi_8$**.
- **At $\Phi_1(q) = q - 1$ and $\Phi_2(q) = q + 1$** (`phi1_hecke_specialization`, `phi2_hecke_specialization`):
  $h = q - u = 0$, $T_i^2 = 1$ (symmetric-group degeneration), and $2 z = \pm 1$, so every braid word has $\tau(T_w) \equiv (\pm 1/2)^{n - c(\pi(w))} \ne 0$, giving $v_{\Phi_1} = v_{\Phi_2} = 0$ universally (always uninformative).
- **Exact-arithmetic probe:** `computations/probes/adelic_least_action_phi4/adelic_full_twist_refutation_probe.py` confirms all identities over $\mathbb{Z}$ / $\mathbb{Q}$ (`closed_form_3strand_k_1_to_18 = true`, `refutes_adelic_least_action = true` at both $\Phi_4$ and $\Phi_8$).

---

## Part 2 — Active Named Choice `N73` (Higgs Reeb Minus Sign) & `N64(3)`

### 2.1 Uniform 5D Shift-Laplacian Sign-Dichotomy Theorem

In `intro-named-choices.md`, `N64(3)` assumes the Reeb second difference $\varphi_q + \varphi_{q^{-1}} - 2 = +|Q|$ enters the lattice action with the *plus* sign (opposite to the positive spatial kinetic Laplacian $2 - (T_x + T_x^{-1}) = 4 \sin^2(k_x a / 2) \ge 0$), and `N73` then adds a second active choice stating that the Higgs strand $V_L$ is the lone exception taking the *minus* sign ($-\mu^2 H^\dagger H$).

`QOU.StandardModel.N73HiggsReebSignDichotomy` proves over pure `[CommRing R]` and strictly ordered `[CommRing K]` that when **every** direction (all 4 spatial directions of $W_4$ and the 1 Reeb direction) enters with the **same universal symmetric shift Laplacian** $L(t, u) := 2 - (t + u)$ ($t u = 1$):

1. **Unitary / oscillatory spacetime shifts** ($t + u = 2 c$, $c^2 + s^2 = 1$, `unitary_shiftLaplacian_eq_sos`, `unitary_shiftLaplacian_nonneg`):
   $$L(t, u) = (1 - c)^2 + s^2 \ge 0$$
   (positive spatial kinetic energy $+|\nabla \phi|^2$, vanishing iff $c = 1, s = 0$).
2. **Gauge-neutral (Reeb weight $0$) fields** (`neutral_shiftLaplacian_zero`):
   $$L(1, 1) = 0$$
   (exact tree-level masslessness for all gauge bosons in $\mathrm{End}(L), \mathrm{End}(V), \mathrm{End}(W)$).
3. **Hyperbolic / real-dilation Reeb shifts** ($t = q^n, u = q^{-n}$, $q > 1$, $n \ge 1$, `reeb_shiftLaplacian_eq_neg_gap`, `reeb_shiftLaplacian_strict_neg`):
   $$L(q^n, q^{-n}) = -(q^n - 1)^2 q^{-n} < 0, \qquad L(q, q^{-1}) = -|Q| < 0, \qquad L(q^n, q^{-n}) < L(q, q^{-1}) < 0 \;\; (n \ge 2)$$
   (automatically **tachyonic** $-\mu^2 H^\dagger H$ with $\mu^2 = |Q| > 0$ at unit Reeb weight $n = \pm 1$, with zero sign exception!).
4. **First-order Dirac / domain-wall fermions NEVER become tachyonic** (`dirac_hopping_dispersion_eq`, `dirac_hopping_dispersion_pos`):
   For the `DomainWallZeroMode` hopping symbol $S(q, z) = q z - q^{-1} \bar{z}$ ($z = c + i s, c^2 + s^2 = 1, i^2 = -1$):
   $$S(q, z) \, S(q, \bar{z}) = (q - q^{-1})^2 + 4 s^2 = |Q|(|Q| + 4) + 4 s^2 > 0.$$
   Both spatial momentum ($+4 s^2$) and Reeb mass-squared ($+h^2 > 0$) carry the *plus* sign.
5. **Axiom-S1 uniqueness of the Higgs scalar** (`s1_matter_positions_and_hypercharges`, `s1_yukawa_mass_pairs_unique_scalar`):
   On the Axiom-S1 grid $\Lambda^i W \otimes \Lambda^j V$ with $3x + 2y = 0$, the 6 even-parity matter positions have 16 states and pairwise distinct hypercharges $Y_6 = -2i + 3j \in \{0, 6, 1, -4, 2, -3\}$, and all 4 Yukawa mass pairs couple through the unique colourless weak-doublet scalar at $(0, 1)$ (odd S1-parity $i + j = 1$, unit Reeb weight $\pm 1$, $Y = \pm 1/2$). In the Standard Model there is **no other elementary scalar** besides the Higgs doublet.
6. **Cleared Mexican-hat electroweak symmetry breaking** (`mexican_hat_cleared_identity`, `mexican_hat_strict_min_at_vev`, `uniform_reeb_laplacian_drives_ewsb`):
   $$4\lambda(-\mu^2 x + \lambda x^2) = (2\lambda x - \mu^2)^2 - \mu^4 \ge -\mu^4,$$
   forcing a unique broken vacuum $2\lambda x = \mu^2 = |Q| > 0$ whenever $\lambda > 0$, whereas $+\mu^2 x + \lambda x^2 > 0$ for all $x > 0$ (unbroken vacuum $x = 0$).

### 2.2 Honest status boundary for `N73`

This does **not** eliminate the sign choice inside `N64(3)` altogether (choosing the uniform 5D Laplacian $-\Delta_{W_4} - \Delta_{\mathrm{Reeb}}$ vs. the Euclidean Wick-rotated operator $-\Delta_{W_4} + \Delta_{\mathrm{Reeb}}$ needed for the decaying massive propagator $G_n = G_0 q^{-n}$ of former `N65` remains a choice of lattice action). What it **does** close is the *independence* of `N73` from `N64(3)`: under the uniform 5D discrete Laplacian, the Higgs tachyonic sign is no longer an ad-hoc exception to `N64(3)` — it is the mandatory algebraic sign difference between unitary spacetime shifts ($c^2 + s^2 = 1$) and hyperbolic Reeb shifts ($q > 1$), while gauge bosons ($n = 0$) stay massless and first-order Dirac fermions stay positive-mass-squared!

---

## Literature

- V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126** (1987), 335–388 (`jones1987`): rank-2 Ocneanu–Jones Markov trace on $H_n(q)$ factoring through $\mathrm{TL}_n([2]_q)$.
- M. Einsiedler, M. Kapranov, D. Lind, *Non-archimedean amoebas and tropical varieties*, J. Reine Angew. Math. **601** (2006), 139–157 (`einsiedlerkapranovlind2006`): valuation tropicalisation across places of a function field.
- G. L. Litvinov, *Maslov dequantization, idempotent and tropical mathematics: a brief introduction*, J. Math. Sci. **140** (2007), 426–444 (`litvinov2007`): positive-cone Maslov dequantisation hypothesis used in `conj:adelic-least-action`.
- D. B. Kaplan, *A method for simulating chiral fermions on the lattice*, Phys. Lett. B **288** (1992), 342–347: domain-wall fermion operator with bulk mass-squared $+h^2$ and positive dispersion.
- Th. Kaluza (1921) & O. Klein (1926): compact-circle vs. hyperbolic-scaling fifth-direction Laplacian comparison (cited in `T2ReebMassGap.lean`).
- A. H. Chamseddine, A. Connes, *The Spectral Action Principle*, Comm. Math. Phys. **186** (1997), 731–750: natural emergence of $-\mu^2 H^\dagger H$ with positive fermion/gauge terms from a unified operator.

---

## Proposed Owner Decision Options (no content blocks edited here)

1. **`conj:adelic-least-action` (`qou-0fgy`):** Retire or narrow the finite-cyclotomic-place clause of `conj:adelic-least-action` to the proved bar-paired $\{\infty, 0\}$ theorem (recording the exact non-cancelling $\Phi_4$ and $\Phi_8$ counterexamples in a proposition/remark linked to `QOU.LeastAction.AdelicCyclotomicObstruction`).
2. **Active choice `N73` (Higgs Reeb minus sign):** Merge `N73` into `N64(3)` (reducing active counted choices **12 → 11**) by adopting the uniform 5D discrete Laplacian $-\Delta_{W_4} - \Delta_{\mathrm{Reeb}}$ on scalar/gauge strands (giving $+|\nabla\phi|^2$, massless gauge bosons, and automatic Higgs $-\mu^2 = -|Q| < 0$ while first-order fermions remain positive-mass-squared via `DomainWallZeroMode`), with Euclidean massive propagators arising after symmetry breaking / Wick rotation.
