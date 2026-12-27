# `qou-qk25` Reconciliation Audit: Resolving the `k_R = 14` & `F19` Contradiction (2026-12-25)

**Bean:** `qou-qk25` (*"Fit audit: k_R = 14 and the F19 retirement are not derived; F2/F19 register contradicts ledger row 26"*, PRs `#19238` and `#19250`).  
**Discipline:** `fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`.  
**Scope:** This note, together with its companion pure Stage-`T2` Lean 4 module `QOU.StandardModel.QouQk25KR14F19ReconciliationBridge` and 115/85-dps dual FLINT+`mpmath`+`SymPy` witness `qou-qk25-kr14-f19-reconciliation.witness.json`, independently verifies every algebraic and numerical claim in `docs/audits/2026-12-25-kr14-and-f19-fit-audit.md` (`#19238`), concedes all overstated/fitted claims transparently, proves the exact mathematical resolution of the `F2`/`F19` contradiction, and preserves only what genuinely stands from first principles.  
**Protected-file boundary:** This PR intentionally leaves `ACCURACY.md`, `folio/quantum-observable-universe/introduction/intro-named-choices.md`, `scripts/named-choices-baseline.json`, and `docs/audits/external-formula-baseline.json` **untouched**; register label changes require the owner's own tap.

---

## 1. Executive Verdict — Full Acceptance of `qou-qk25` / `#19238`

Every core technical finding of `docs/audits/2026-12-25-kr14-and-f19-fit-audit.md` (`#19238`) is **independently verified and conceded 100%**:

1. **Structural Conflict `X` (Gauge $SU(4)_C$ vs `F19` Geometric Mean) is mathematically airtight.**
   - Proved in `qou_qk25_gauge_patisalam_geometric_mean_contradiction` and `qou_qk25_sweedler_rung_parity_vs_gauge_order_contradiction`: for any $0 < M_Z < M_R$ and $0 < M_{4C}$, the Pati–Salam geometric-mean lock $M_{4C}^2 = M_Z M_R$ forces $M_{4C} < M_R$ strictly, directly contradicting the Cartan-subgroup hierarchy $M_{4C} \ge M_{B-L} = M_R$ required by $U(1)_{B-L} \subset SU(4)_C$. On any Sweedler ladder $M(k)\,w^k = M_Z$ ($0 < w < 1$), $M(k_{4C})^2 = M_Z M(k_R) \iff 2 k_{4C} = k_R$ holds identically for *every* $(k, 2k)$ (selecting nothing), and $(2 k_{4C} = k_R \wedge k_R \le k_{4C}) \iff (k_R = 0 \wedge k_{4C} = 0)$ — **no positive rung pair satisfies both**.
2. **`#18966`'s retirement of `F19` is mathematically unsupported and contradicts ledger row 26.**
   - Proved in `qou_qk25_f19_gauge_vs_clebsch_dichotomy`:
     - Under a **gauge $SU(4)_C$** reading ($M_{4C} \ge M_R$), $2 k_{4C} = k_R$ (`(7, 14)`) is excluded.
     - Under a **non-gauge / Clebsch-only** reading, there is no gauge vector leptoquark $X_\mu$ below $M_U$, so BNL E871 ($K_L \to \mu e$) says nothing about $k_{4C} = 6$.
   - The current `intro-named-choices.md` `F19` row simultaneously asserts both *"the bottom–tau equality remains imposed at $M_U = \Lambda_{\mathrm{EWB}}$"* (matching ledger row 26's *"no separate Pati–Salam stage below $M_R$"*) **and** *"the Pati–Salam geometric mean $M_{4C}^2 = M_Z M_R$ uniquely locks $2 k_{4C} = k_R = 14$"* with E871 excluding $k_{4C} = 6$. That self-contradiction must be removed.
3. **Without the withdrawn `F19` evenness lock, the `N70` Bring ceiling is `15` (NOT `14`), and sits on a `0.88 ppm` 6th-decimal knife edge.**
   - Proved in `qou_qk25_n70_ceiling_is_15_and_knife_edge_sign_flip` and certified to 115 dps (FLINT vs `mpmath` agreement $\sim 10^{-110}$):
     - On `1109978 ≤ 10^6 q ≤ 1109979`, $0 < D_k(q, q^{-1}) \iff k \le 15$ (`n_max(q_0) = 15`, NOT `14`).
     - $D_{15}(q_0) = +2.1753 \times 10^{-5} > 0$, with exact root $q_{15}^* = 1.1099795635\dots$ lying just **`+9.81 × 10^{-7}` (`+0.884 ppm`)** above proton-pinned $q_0 = 1.10997858275\dots$.
     - Exact ring-level sign flip: $D_{15}(1109979/10^6) = +1.250 \times 10^{-5} > 0$, whereas $D_{15}(1109980/10^6) = -9.681 \times 10^{-6} < 0$ (a $+1.42\;\mathrm{ppm}$ shift above $q_0$ flips the ceiling from `15` to `14`!).
     - By contrast, $D_{14}$ stays strictly positive across `[1106/1000, 1114/1000]` (root $q_{14}^* = 1.1149357\dots$, `+4466 ppm`), and $D_{16}$ stays strictly negative across `[1106/1000, ∞)` (root $q_{16}^* = 1.1055011\dots$, `-4034 ppm`).
4. **Bar-involution parity ($q \leftrightarrow q^{-1}$) fixes at most `k mod 2` — and only if the threshold operator's bar-character is declared.**
   - Proved in `qou_qk25_bar_involution_fixes_at_most_parity`: $w(q^{-1}) = -q^{-2} w(q)$, so $w(q^{-1})^{2m} = q^{-4m} w(q)^{2m}$ for **every** even integer $2m$ (`0, 2, 4, 6, 8, 10, 12, 14, ...`) and $w(q^{-1})^{2m+1} = -q^{-(4m+2)} w(q)^{2m+1}$ for **every** odd integer $2m+1$. Bar parity can never separate `k_R = 14` from `2, 4, 6, 8, 10, 12`.
5. **No audited PR derives `k_R = 14` from structure alone; `F2` honestly belongs at status `Fit` (`selected = "none"`).**

---

## 2. Transparent Per-PR Concession & Preservation Matrix

| PR | `#19238` Class | What We Concede Unconditionally | What Genuinely Stands (Pure Algebra / Negative Result) |
|---|---|---|---|
| `#18945` | `H + T + S + X` | Thm 2.3 assumes `(7, 14)` and proves a universal `(k, 2k)` identity; E871 exclusion is `S` and gauge-inconsistent (`X`). | `k`-free bound `256 (q² - 1)⁴ < 1` on `1 < q ≤ 1112/1000`. |
| `#18966` | Retirement unsupported | Overwrote PR `#15476` restatement; created register-vs-ledger-row-26 contradiction. | Nothing; must be reverted or cleanly re-settled under Option A. |
| `#19015` | `S + E + T` | Corridor $M_R^{(1110)}$ is solved from PDG $\alpha_{\mathrm{em}}, \sin^2\theta_W, \alpha_s$; nearest rung selected by miss (`S + E`); Lean bracket is `T`. | Pure 1-loop `(1,1,1,0)` vs `(1,1,0,1)` algebraic RG shift formulas. |
| `#19173` | `H + X` (+ `S` in register) | `(7, 14)` follows only from premise fields `even_lock` (withdrawn `F19` lock!) + `maximal_even`; upgrading `F2` from `Fit` to `Open` was unsupported; docstrings overstated *"zero phenomenological fit"*. | `f2_n70_even_rung_ceiling_k4c_le_7` (`0 < D_{2k} ↔ k ≤ 7` on `[1.106, 1.11]`) is a valid pure-ring theorem about `bringDenom`; `F6` rep-minimality & `N_g`-invariant RG shifts stand. |
| `#19222` *(merged)* | `S + H + T` | **Explicit self-audit concession:** Title *"Rung Uniqueness (`k_R = 14, k_4C = 7`)"* overstated the result. `hEven` and `hAbove12` carry the selection (`H`), where `k > 12` comes from measured Davidson–Ibarra + Planck (`S`), `k = 15` is cut by Super-K (`S`), $\alpha_s$/Landau/desert cuts use measured PDG couplings (`S + E`), and `(13 < k < 15) ↔ k = 14` is a tautology (`T`). | **5 pure results stand intact:** (1) exact 1-loop `(1,1,1,0)` per-rung shift laws (`88 Δu_3 = +571 ΔL_S`, `44 ΔL_UV = -109 ΔL_S`, `44 ΔL_tot = -65 ΔL_S`); (2) quartic proton-decay cliff (`4096 τ_p(k+1) < τ_p(k)` for $r_{\mathrm{step}} \ge 8$); (3) exact `N70` ceiling `0 < D_k ↔ k ≤ 15` on `[1.109978, 1.109979]`; (4) **Part B pure-substrate negative result** (`∀ k_U : ℕ, (65·14 + 44 k_U) ΔL_S ≠ 109 t_F`, zero measured inputs!); (5) reciprocal monotonicity lemma `f2_twoloop_reciprocal_bracketing_law`. |
| `#19194`, `#19042`, `#19006` | `N` | None needed (`#19194` consumes `k_R = 14` as input; `#19042` & `#19006` already kept `F2` honestly labeled `Fit`). | All proved theorems intact. |

---

## 3. Exact Gauge-Consistent Resolution — PR `#15476` Option A ($M_{4C} := M_U$)

Under the gauge-consistent two-stage breaking chain
$$SU(4)_C \times SU(2)_L \times SU(2)_R \xrightarrow{M_{4C} = M_U} SU(3)_C \times SU(2)_L \times SU(2)_R \times U(1)_{B-L} \xrightarrow{M_R} G_{\mathrm{SM}} \xrightarrow{M_Z} SU(3)_C \times U(1)_{\mathrm{EM}},$$
the threshold ordering is $0 < M_Z < M_R < M_{4C} = M_U$:

- **Zero gauge contradiction:** $M_{4C} = M_U \approx 10^{16.03}\;\mathrm{GeV} > M_R \approx 10^{11.01}\;\mathrm{GeV}$ satisfies $M_{4C} \ge M_{B-L} = M_R$ strictly (Theorem 3, `qou_qk25_f19_gauge_vs_clebsch_dichotomy`).
- **Exact ledger consistency:** Bottom–tau unification $y_b(M_U) = y_\tau(M_U)$ sits at $M_U = \Lambda_{\mathrm{EWB}}$ with **no separate Pati–Salam stage below $M_R$**, matching ledger row 26 verbatim.
- **Exact E871 decoupling:** Since $M_U / M(7) \approx 4.2 \times 10^9 > 10^9$, Theorem 4 (`qou_qk25_optionA_e871_decoupling_bound`) proves $M_U^4 \ge 10^{36} M(7)^4$ (actual 115-dps ratio $\approx 3.1 \times 10^{38}$), pushing $X_\mu$-mediated $K_L \to \mu e$ more than $38$ orders of magnitude below E871 and confirming E871 imposes **zero** lower bound on $k_R$.

---

## 4. Exact Remaining Open Derivation Targets (`QouQk25OpenDerivationTargets`, `selected = "none"`)

Theorem 8 (`qou_qk25_reconciliation_capstone`) isolates the exact three unproved structural links required before `F2` could ever leave status `Fit` (matching `#19238` §4.7 verbatim):

1. **Operator bar-character:** a derived (not assumed) bar-parity for the $M_R$ threshold operator fixing $k_R \equiv 0 \pmod 2$ *without* invoking the gauge-excluded `F19` geometric mean.
2. **Sweedler-to-`N70` bridge map:** a proved structural identification equating the Sweedler $w^{-1}$-ladder exponent $k_R$ in $M_R = M_Z (q^2 - 1)^{-k_R}$ with the `N70` Bring torus-knot resolvent index $n$ in $D_n(q) = 1 - (q - q^{-1}) q^n$.
3. **Non-empirical termination principle:** a first-principles selection forcing termination at the maximal pole-safe rung rather than an interior rung $k \in \{2, 4, 6, 8, 10, 12\}$, without appealing to E871, Planck/DESI, Davidson–Ibarra, Super-K, or PDG $\alpha_s / \sin^2\theta_W$.

---

## 5. Proposed Owner-Tap Actions (Not Applied in This PR)

Because changing named-choice labels requires the owner's own tap, this PR leaves `intro-named-choices.md`, `ACCURACY.md`, `scripts/named-choices-baseline.json`, and `docs/audits/external-formula-baseline.json` untouched and recommends the following clean owner-tap reconciliation:

1. **Restore `F2` status to `Fit`** in `intro-named-choices.md` and `ACCURACY.md` l.427 (aligning with l.553–554), keeping `#19173` & `#19222` accurately framed as conditional/diagnostic theorems + Part B negative result, with all experimental bounds (E871, Planck/DESI, Super-K, Davidson–Ibarra, PDG $\alpha_s/\sin^2\theta_W$) strictly inside a comparison clause.
2. **Resolve `F19` cleanly:** Either (a) reinstate `F19` as `Fit` with the PR `#15476` text, or (b) adopt Option A ($M_{4C} := M_U$) consistently — deleting the geometric-mean lock and E871 $k_{4C} = 6$ exclusion from `F19`, and updating ledger row 26 (`(window fitted; see F2)`).
3. **Docstring/label cleanup follow-up:** Update overclaiming comments in `F2F6BringCeilingAndDoubletSeesaw.lean` and `F2LRRungUniquenessAndScaleIdBridge.lean` so they explicitly cite `QouQk25OpenDerivationTargets` / `F2BringEvenCeilingMaximalPremise` and drop the parity-free tautology claim.
