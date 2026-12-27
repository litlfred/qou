# Hard-Root Attack #7 Audit — `N18`, `N26`, `N5`: Multiplicative-Trace Extensivity, Minimal Pure-Braid Ground State, & Exhaustive `S₃` Frohman–Gelca Spectral Ordering

- **Date:** 2026-12-24
- **Branch:** `antigravity/attack-roots-n18-n26-n5-trace-extensivity-and-fg-ordering`
- **Status:** Pure Lean + 110/85-dps `python-flint` Witness + Audit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`; does **not** touch `intro-named-choices.md` or `named-choices-baseline.json`)
- **Lean 4.24.0 Module (Stage T2 constructive `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `local-classical`, `0` `by_contra`, `0` boundary tokens, `0/0/0` lint):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/N18N26N5TraceExtensivityAndFGOrderingAttack.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N18N26N5TraceExtensivityAndFGOrderingAttack.lean) (`8` theorems, including unified master capstone)
- **Certified Producer & Witness (`110`-dps `flint.arb` + `SymPy`, `85`-dps output):**
  - [`computations/standard_model/n18_n26_n5_trace_extensivity_probe.py`](../../computations/standard_model/n18_n26_n5_trace_extensivity_probe.py)
  - [`computations/standard_model/n18-n26-n5-trace-extensivity-and-fg-ordering-attack.witness.json`](../../computations/standard_model/n18-n26-n5-trace-extensivity-and-fg-ordering-attack.witness.json)

---

## 1. Executive Summary & Honest Derived-vs-Minimal-Atom Matrix

Following Wave-8's independence countermodels (`#18998`), this attack confronts active roots **`N18`**, **`N26`**, and **`N5`** directly against QOU's ALREADY-ADOPTED algebraic/categorical axioms (multiplicative Ocneanu–Jones Markov trace, minimal crossing-cost ground-state selection, and Frohman–Gelca spectral ordering), collapsing each choice down to its irreducible minimal atom:

| Active Root | Now 100% Algebraically Derived (Lean 4 Machine-Checked) | Exact Minimal Irreducible Residual Atom | Can Retire Today? |
|---|---|---|---|
| **`N18`** (Extensivity) | Given multiplicative split-union trace $E(L_1 \sqcup L_2) = E(L_1) E(L_2)$, $E(\emptyset) = 1$, AND strictly monotone logarithmic readout $E(L) = \varphi(M(L))$ ($\varphi(x+y)=\varphi(x)\varphi(y)$, $\varphi(0)=1$, including $\varphi(n) = q^n$), **BOTH $M(\emptyset) = 0$ AND split-union extensivity $M(L_1 \sqcup L_2) = M(L_1) + M(L_2)$ are 100% DERIVED**, and BOTH Wave-8 non-extensive countermodels ($M_{\mathrm{quad}}$ and saturating $f$) are strictly eliminated! | (i) Identifying mass with the logarithmic exponent of the multiplicative trace (rather than a nonlinear post-composition $g(\log \tau)$); (ii) additivity across the internal levels of a Verma slot. | **No** (stays active root; split-union half reduced to logarithmic-readout atom) |
| **`N26`** (Pure-Braid Constituent Rule) | On 2 strands (`B_2`), among ALL non-split pure braids $\sigma_0^{2g}$ ($g \ge 1$), **$\sigma_0^2$ ($g = 1$) is the UNIQUE global minimiser of BOTH crossing length $L = 2g$ AND even-twist Plancherel trace $P_{2g} = q^{2g} + q^{-2g}$** ($2 = P_0 < P_2 < P_{2g}$ for all $g \ge 2, q > 1$!), while the Specht $(2,1)$ character ($0$ vs $2 + h^2 > 2$) and determinant ($-1$ vs $+1$) strictly separate the electron $\sigma_0\sigma_1\sigma_0$ from the pure meson + spectator $\sigma_0^2$. | (i) One-strand-per-constituent rule on like-object strands; (ii) the explicit non-pure electron exception $\sigma_0\sigma_1\sigma_0$; (iii) the multi-nucleon mass-direction reading. | **No** (stays active root; 2-strand ground-state selection 100% derived) |
| **`N5`** (Lepton Ladder Reading) | Across ALL $3! = 6$ permutations $\pi \in S_3$ of $\{1, 2, 3\}$, **$\pi = \mathrm{id}$ (`[1, 2, 3]` $\leftrightarrow (e, \mu, \tau)$) is the UNIQUE permutation preserving strict Frohman–Gelca spectral monotonicity** in EITHER parity ($2 < C_{\mathrm{FG}}(1) < C_{\mathrm{FG}}(2) < C_{\mathrm{FG}}(3)$ OR $0 < W_{\mathrm{FG}}(1) < W_{\mathrm{FG}}(2) < W_{\mathrm{FG}}(3)$), eliminating all $5$ non-identity permutations! Furthermore, **every** Koide triplet $0 < a < b < c$ obeys $4 m_\tau > 49 m_\mu$ ($m_\tau > 12.25 m_\mu$), violating any single-volume-rule bound $m_\tau \le 2 m_\mu$ by $> 6.125\times$! | (i) Particle-dictionary assignment of $\{\sigma_0;\, \sigma_0^2, \sigma_0^4, \sigma_0^6\}$ to $(\nu, e, \mu, \tau)$ + monotone mass map; (ii) the two-rule mass reading (volume rule for $\mu$, Koide trace for $\tau$); (iii) neutrino framing-helicity sign dictionary. | **No** (stays active dependent of `N26`; all 5 non-identity $S_3$ relabelings eliminated) |

---

## 2. Exhaustive `3! = 6` `S₃` Elimination Table (`N5`)

For every $q > 1$ ($q \cdot q^{-1} = 1$), both $C_{\mathrm{FG}}(g) = q^g + q^{-g}$ and $W_{\mathrm{FG}}(g) = q^g - q^{-g}$ are strictly increasing on $\{1, 2, 3\}$:

| # | Permutation `[g₁, g₂, g₃]` | Cycle Type | Preserves $C_{\mathrm{FG}}(g_1) < C_{\mathrm{FG}}(g_2) < C_{\mathrm{FG}}(g_3)$? | Preserves $W_{\mathrm{FG}}(g_1) < W_{\mathrm{FG}}(g_2) < W_{\mathrm{FG}}(g_3)$? | Verdict |
|---:|---|---|---:|---:|---|
| **1** | **`[1, 2, 3]`** | **Identity `id`** | **Yes** | **Yes** | **UNIQUE survivor (`e < μ < τ`)** |
| 2 | `[1, 3, 2]` | Transposition $\pi_{\mu\tau}$ | No ($g_2 = 3 > 2 = g_3$) | No | Eliminated |
| 3 | `[2, 1, 3]` | Transposition $\pi_{e\mu}$ | No ($g_1 = 2 > 1 = g_2$) | No | Eliminated |
| 4 | `[2, 3, 1]` | 3-cycle $(1\,2\,3)$ | No ($g_2 = 3 > 1 = g_3$) | No | Eliminated |
| 5 | `[3, 1, 2]` | 3-cycle $(1\,3\,2)$ | No ($g_1 = 3 > 1 = g_2$) | No | Eliminated |
| 6 | `[3, 2, 1]` | Transposition $\pi_{e\tau}$ | No (strictly reversed) | No | Eliminated |

---

## 3. Exact Universal Koide Separation (`N5`)

For ANY strictly ordered square-root masses $0 < a < b < c$ obeying $3(a^2 + b^2 + c^2) = 2(a + b + c)^2$, our constructive convexity identity
$$10\,b\,\bigl(c^2 - 4(a + b)c + (a^2 + b^2 - 4ab)\bigr) = (c - b)(4a^2 - 72ab - 3b^2) + (7b - 2c)(2a^2 - 16ab - 4b^2) - 5b(c - b)(7b - 2c)$$
forces $7 b < 2 c$ and hence **$49\,m_\mu < 4\,m_\tau$ ($m_\tau > 12.25\,m_\mu$)** over EVERY strictly ordered commutative ring! Since a single volume rule for $\mu$ and $\tau$ forces $m_\tau \le 2\,m_\mu$, the two-rule reading in `N5` is algebraically separated from a single-volume rule by at least a factor of **$6.125\times$** (and at physical $(e, \mu)$, $m_\tau^{\mathrm{Koide}} / m_\mu = 16.817 > 12.25 > 2$).

---

## 4. Formalized Lean 4 Theorems (`N18N26N5TraceExtensivityAndFGOrderingAttack.lean`, `8` Theorems)

All `8` theorems compile constructively over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Classical`, `0` `local-classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms):

1. `n18_multiplicative_trace_derives_extensivity` — derives `M(∅) = 0` & `M(L₁ ⊔ L₂) = M(L₁) + M(L₂)` from multiplicative trace + strictly monotone exponential/homomorphic readout (`q^n` and general `φ`).
2. `n18_multiplicativity_eliminates_nonextensive_countermodels` — eliminates both quadratic and cleared saturating countermodels strictly.
3. `n26_minimal_nontrivial_pure_braid_unique` — proves `σ₀²` uniquely minimises BOTH crossing length `2g` AND Plancherel trace `P_{2g}` over all `g ≥ 1`, while separating from split unlink `P₀ = 2 < P₂`.
4. `n26_specht_21_meson_vs_electron_separation` — simultaneous Specht `(2,1)` trace (`0 < 2 < q² + q⁻²`) and determinant (`-1 ≠ 1`) separation.
5. `n5_fg_strict_monotonicity_both_parities` — strict chains `2 < C_FG(1) < C_FG(2) < C_FG(3)` and `0 < W_FG(1) < W_FG(2) < W_FG(3)`.
6. `n5_s3_exhaustive_monotone_fg_ordering_unique` — exhaustive `3! = 6` `S₃` elimination in both `C_FG` and `W_FG`.
7. `n5_koide_forces_tau_over_mu_gt_49_over_4` — universal `49 m_μ < 4 m_τ` Koide bound vs `m_τ ≤ 2 m_μ`.
8. `n18_n26_n5_hard_root_attack_master_certificate` — unified capstone across all three roots.

---

## 5. Literature References

1. **Jones, V. F. R. (1987).** *Hecke algebra representations of braid groups and link polynomials.* Ann. of Math. 126(2), 335–388. (Multiplicative Ocneanu–Jones Markov trace $\tau(L_1 \sqcup L_2) = \tau(L_1)\tau(L_2)$ governing `N18` and `N26`.)
2. **Aczél, J. (1966).** *Lectures on Functional Equations and Their Applications.* Academic Press, New York. (Cauchy exponential-logarithmic functional equations deriving additivity from multiplicativity under monotonicity.)
3. **Frohman, C., & Gelca, R. (2000).** *Skein modules and the noncommutative torus.* Trans. Amer. Math. Soc. 352(10), 4877–4888. (Torus-knot winding $W_{\mathrm{FG}}(g)$ and companion $C_{\mathrm{FG}}(g)$ ordering `N5`.)
4. **Koide, Y. (1983).** *New view of quark and lepton mass hierarchy.* Phys. Rev. D 28(1), 252–254. (Charged-lepton mass relation $Q = 2/3$ on `N5`.)
5. **Reshetikhin, N. Y., & Turaev, V. G. (1990).** *Ribbon graphs and their invariants derived from quantum groups.* Comm. Math. Phys. 127(1), 1–26. (Functorial multiplicativity of ribbon link invariants under disjoint union.)
6. **Birman, J. S. (1974).** *Braids, Links, and Mapping Class Groups.* Annals of Mathematics Studies 82, Princeton University Press. (Pure braid subgroups $P_n \subset B_n$, Artin generators, and minimal link closures for `N26`.)
7. **Wenzl, H. (1988).** *Hecke algebras of type $A_n$ and subfactors.* Invent. Math. 92, 349–383. (Specht $(2,1)$ irreducible representation of $H_3(q)$ separating electron and meson in `N26`.)
8. **Navas, S., et al. [Particle Data Group] (2024).** *Review of Particle Physics.* Phys. Rev. D 110, 030001. (Comparison-boundary charged-lepton masses $m_e, m_\mu, m_\tau$.)
