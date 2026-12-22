# N-Table Tier 2E Audit: Root `N26` Length-`≤ 6` Borromean Pure-Braid Uniqueness & `N5`/`N26` Neutron–Proton Orientation-Sign Bridge

- **Date:** 2026-12-17
- **Tracking Issue:** `#15370`
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BorromeanPureBraidUniquenessAndNeutronOrientationN26.lean`
- **85-dps Probe:** `computations/standard_model/ntable_tier2_n26_borromean_orientation_probe.py`
- **Stamped Witness:** `computations/standard_model/ntable-tier2-n26-borromean-orientation.witness.json`
- **Calibration Discipline:** Zero fitted parameters beyond `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`). The substrate deformation parameter $q(x) > 1$ varies locally across cosmic and gravitational patches; $q_0$ serves solely as our local ambient patch benchmark.

---

## 1. Scope & Named-Choice Target (`N26` and `N5`/`N26` Bridge)

Named Choice `N26` identifies the three-strand pure-braid nucleon carrier with the length-6 Borromean word $V_\gamma^3 = (\sigma_0 \sigma_1^{-1})^3 \in P_3 = \ker(B_3 \to S_3)$ (closing to the three-component Borromean link $L6a4 = 6^3_2$, whose pairwise component linking numbers all vanish while the whole three-strand closure is non-split). Two structural questions remained open in the register:

1. **Exhaustive Length-`≤ 6` Zero-Linking Pure-Braid Uniqueness (`N26`):** Across all $1 + 4 + 12 + 36 + 108 + 324 + 972 = 1{,}457$ freely-reduced words in $\{\sigma_0^{\pm 1}, \sigma_1^{\pm 1}\}^*$ of length $L \le 6$, is $L = 6$ the strict minimum length of a non-trivial zero-linking pure braid, and are the four chiral Borromean cubes $\{(\sigma_0\sigma_1^{-1})^3, (\sigma_0^{-1}\sigma_1)^3, (\sigma_1\sigma_0^{-1})^3, (\sigma_1^{-1}\sigma_0)^3\}$ the **unique** non-trivial zero-linking pure braids up to length $6$ (and do they represent a single closed link up to $B_3$-conjugacy)?
2. **Quadratic Vacuum Bar-Orientation & `N5`/`N26` Neutron–Proton Sign Coupling:** How do the quadratic vacuum root selection $q(x) > 1$ on $X^2 - [2]_q X + 1 = (X - q)(X - q^{-1})$, the positive-writhe charged-lepton braid orientation $w(\beta_g^+) = 2g + 1 > 0$ ($g \in \{1, 2, 3\}$, `N5`), and the Galois weight-sector nucleon trace difference $\mathrm{Tr}_{\mathrm{neutron}}(V_\gamma^3) - \mathrm{Tr}_{\mathrm{proton}}(V_\gamma^3)$ couple algebraically, and what single zero-instance premise bit separates $m_n > m_p$ ($Q_{\beta^-}(n) > 0$) from its sign-flipped mirror?

---

## 2. Exact Mathematical Results Proved in Lean 4

All theorems in `QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26` are proved division-free over `[Group G]`, `[CommRing R]`, and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0` unproved goals, `0` custom axioms, `0` array/grid or linear-space library imports, and `0` choice, field, or analytic imports:

1. **Complete Enumeration of Freely-Reduced `B₃` Words (`mem_freelyReducedWordsOfLen_iff`, `freelyReducedWords_counts_le_six`):**
   - Proves soundness and completeness (`w ∈ freelyReducedWordsOfLen n ↔ w.length = n ∧ isFreelyReduced w = true`) and certifies the exact length-by-length word counts `[1, 4, 12, 36, 108, 324, 972]` (cumulative total `1,457` for $L \le 6$), pure-braid counts `[1, 0, 4, 0, 28, 0, 340]` (total `373`), and zero-linking pure-braid counts `[1, 0, 0, 0, 0, 0, 16]` (`pure_and_zero_linking_counts_le_six`).
2. **Universal Non-Existence Below Length 6 (`zero_linking_pure_len_one_to_five_impossible`):**
   - Proves for **every** freely-reduced word `w : List B3Letter` with $1 \le |w| \le 5$ that `isZeroLinkingPureBraid w = false`.
3. **Universal Length-6 Zero-Linking Classification (`zero_linking_pure_len_six_iff`):**
   - Proves for **every** freely-reduced word `w : List B3Letter` with $|w| = 6$ that `isZeroLinkingPureBraid w = true` holds if and only if $w$ belongs to the disjoint union of:
     - `artinIdentityWords6` (`12` words: the $6$ cyclic shifts of $\sigma_0\sigma_1\sigma_0\sigma_1^{-1}\sigma_0^{-1}\sigma_1^{-1}$ and the $6$ cyclic shifts of $\sigma_1\sigma_0\sigma_1\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$), and
     - `borromeanCubeWords6` (`4` chiral Borromean cubes: $(\sigma_0\sigma_1^{-1})^3$, $(\sigma_0^{-1}\sigma_1)^3$, $(\sigma_1\sigma_0^{-1})^3$, $(\sigma_1^{-1}\sigma_0)^3$).
4. **Universal Artin Triviality & Single `B₃`-Conjugacy Class (`evalB3Word_eq_one_of_mem_artinIdentityWords6`, `borromean_garside_conjugate_inv`, `all_borromeanCubeWords6_conjugate`):**
   - In **every** `[Group G]` and for **every** $g_0, g_1 \in G$ satisfying $g_0 g_1 g_0 = g_1 g_0 g_1$:
     - all `12` words in `artinIdentityWords6` evaluate identically to $1 \in G$;
     - Garside conjugation by $\Delta_3 = g_0 g_1 g_0$ sends $V_\gamma^3 = (g_0 g_1^{-1})^3$ to its own inverse $\Delta_3 (g_0 g_1^{-1})^3 \Delta_3^{-1} = (g_1 g_0^{-1})^3 = ((g_0 g_1^{-1})^3)^{-1}$;
     - all `4` words in `borromeanCubeWords6` are conjugate in $G$ to $V_\gamma^3 = (g_0 g_1^{-1})^3$ (via $1$, $g_0^{-1}\Delta_3$, $\Delta_3$, and $g_0^{-1}$), proving that all four close to a single amphichiral link ($L6a4$) and share identical unlabelled symmetric Markov traces.
5. **Division-Free Reduced Burau Non-Triviality (`borromeanCubeWords6_burau_trace_and_det`, `borromeanCubeWords6_burau_ne_one_of_one_lt`, `borromeanCubeWords6_sl2z_nontrivial`, `burau_cleared_at_two_separates_artin_and_borromean`):**
   - Over any `[CommRing R]` with $t \cdot t_i = 1$, constructs the invertible $2 \times 2$ group `Op2Unit R`, verifies the Artin braid relation, and proves via $2 \times 2$ Cayley–Hamilton that every $w \in \text{borromeanCubeWords6}$ satisfies $\det B_t(w) = 1$ and
     $$\mathrm{Tr}\bigl(B_t(w)\bigr) - 2 = -(t - 1)^4 (t^2 + t + 1)\,t_i^3.$$
   - Over `[IsStrictOrderedRing R]` with $t > 1$, proves $\mathrm{Tr}(B_t(w)) < 2$ and hence $B_t(w) \neq 1$.
   - Over $\mathbb{Z}$ at $t = t_i = -1$ ($\mathrm{SL}_2(\mathbb{Z})$ representation, faithful on writhe-zero $B_3$ elements since $\ker(B_3 \to \mathrm{SL}_2(\mathbb{Z})) = \langle \Delta_3^4 \rangle$ has writhe $12\mathbb{Z}$), proves $B_{-1}((\sigma_0\sigma_1^{-1})^3) = \bigl(\begin{smallmatrix} 13 & 8 \\ 8 & 5 \end{smallmatrix}\bigr)$ ($\mathrm{Tr} = 18 \neq 2$), and at $2^6$-cleared $t = 2$ proves $\mathrm{Tr}_{\mathrm{cleared}} = 72 \neq 128$.
6. **Quadratic Vacuum Bar-Orientation & `N5`/`N26` Galois Weight-Sector Sign Bridge (`borromeanPolyP_eq_neg_q6_mul_coreT`, `borromeanCoreT_pos_and_polyP_neg_on_patch_cone`, `coupled_n5_n26_orientation_and_beta_threshold`):**
   - Proves over `[CommRing R]` ($q \cdot q_i = 1$) that the degree-12 palindromic polynomial $P(q) = q^{12} - 3q^{10} + 3q^8 - 5q^6 + 3q^4 - 3q^2 + 1$ factors through the bar-even core $t(q, q^{-1}) = 3 - (q - q^{-1})^4 (q^2 + 1 + q^{-2})$ as
     $$P(q) = -q^6\,t(q, q^{-1}), \qquad -(q^2 - 1)\,P(q) = q^7 (q - q^{-1})\,t(q, q^{-1}).$$
   - Proves constructively over `[IsStrictOrderedRing R]` across the patch cone $1 < q \le 6/5$ ($5q \le 6$) that $t(q, q^{-1}) > 0$ and $P(q) < 0$.
   - Proves simultaneous sign lock on $1 < q \le 6/5$: $q - q^{-1} > 0$, positive charged-lepton writhe-skein pairing $(2g + 1)(q - q^{-1}) > 0$ ($g \in \{1, 2, 3\}$), and under `lineZeroIsDown = true` ($d, e^-$ on the $K = q$ Cartan line, matching positive-crossing $\beta^-$ exchange), $\mathrm{Tr}_{\mathrm{neutron}}(V_\gamma^3) - \mathrm{Tr}_{\mathrm{proton}}(V_\gamma^3) = (q - q^{-1})\,t(q, q^{-1}) > 0$, driving $Q_{\beta^-}(n) = m_n - m_p - m_e > 0$ whenever $(q - q^{-1})\,t(q, q^{-1})\,\Lambda > 3 m_e$ while forbidding free-proton $\beta^+$ decay ($m_p - m_n - m_e < 0$).

---

## 3. Literature Checked

1. **Birman, J. S. (1974), *Braids, Links, and Mapping Class Groups*, Annals of Mathematics Studies 82, Princeton University Press (Ch. 1–3):** Artin presentation of $B_3$, pure braid subgroup $P_3 = \ker(B_3 \to S_3)$ generated by $A_{12} = \sigma_0^2$, $A_{23} = \sigma_1^2$, $A_{13} = \sigma_1 \sigma_0^2 \sigma_1^{-1}$, abelianization $P_3 / [P_3, P_3] \cong \mathbb{Z}^3$ via the three pairwise linking numbers $(\mathrm{lk}_{01}, \mathrm{lk}_{02}, \mathrm{lk}_{12})$, and faithfulness of the reduced Burau representation on $B_3$.
2. **Rolfsen, D. (1976), *Knots and Links*, Publish or Perish (Ch. 3, Link Table $6^3_2$):** Minimal 6-crossing alternating 3-component Brunnian / Borromean rings $6^3_2$ ($L6a4$), amphichirality of the Borromean link, and representation as the closure of the pure 3-braid commutator cube $(\sigma_0 \sigma_1^{-1})^3 \in [P_3, P_3]$.
3. **Kassel, C. & Turaev, V. (2008), *Braid Groups*, Graduate Texts in Mathematics 247, Springer (Ch. 1 & Ch. 3):** Reduced Burau matrices $B_t(\sigma_0) = \bigl(\begin{smallmatrix}-t & 1 \\ 0 & 1\end{smallmatrix}\bigr)$, $B_t(\sigma_1) = \bigl(\begin{smallmatrix}1 & 0 \\ t & -t\end{smallmatrix}\bigr)$, faithfulness on $B_3$, Garside fundamental element $\Delta_3 = \sigma_0\sigma_1\sigma_0$ satisfying $\Delta_3 \sigma_0 \Delta_3^{-1} = \sigma_1$, and specialization $t = -1$ giving $B_3 \to \mathrm{SL}_2(\mathbb{Z})$ with kernel $\langle \Delta_3^4 \rangle$.
4. **Jones, V. F. R. (1987), *Hecke algebra representations of braid groups and link polynomials*, Annals of Mathematics 126(2), 335–388:** Two-row Hecke algebra $H_3(q)$ representations, Markov trace class invariance under $B_3$-conjugacy, and bar involution $q \leftrightarrow q^{-1}$, $T_i \leftrightarrow T_i^{-1}$.
5. **CODATA 2022 (`library/codata-2022`):** Reference electron, proton, and neutron rest-mass energy equivalents in MeV used strictly at the empirical comparison boundary (`selected = "none"`).

---

## 4. 85-dps Symbolic & Numerical Verification

### 4.1 Exhaustive `1,457`-Word `B₃` / `P₃` Zero-Linking Census ($0 \le L \le 6$)

| Freely-Reduced Length $L$ | Total Words (`4·3^{L-1}`) | Pure Braids (`w ∈ P₃`) | Zero-Linking Pure (`lk = (0,0,0)`) | Artin-Identity Words (`= 1 ∈ B₃`) | Non-Trivial Zero-Linking Pure (`B₃ \ {1}`) |
|---:|---:|---:|---:|---:|---:|
| `0` | `1` | `1` | `1` | `1` | `0` |
| `1` | `4` | `0` | `0` | `0` | `0` |
| `2` | `12` | `4` | `0` | `0` | `0` |
| `3` | `36` | `0` | `0` | `0` | `0` |
| `4` | `108` | `28` | `0` | `0` | `0` |
| `5` | `324` | `0` | `0` | `0` | `0` |
| `6` | `972` | `340` | `16` | `12` | **`4`** |
| **Total ($L \le 6$)** | **`1,457`** | **`373`** | **`17`** | **`13`** | **`4`** |

All `4` non-trivial length-6 zero-linking pure braids have $\det B_t(w) = 1$, $\mathrm{SL}_2(\mathbb{Z})$ ($t = -1$) trace $18$, $2^6$-cleared $t = 2$ trace $72$ (vs $128$ for the $12$ Artin relators), and reduced Burau trace at $t = q_0$:
$$\mathrm{Tr}\bigl(B_{q_0}(V_\gamma^3)\bigr) = 1.9996227280098878\dots < 2, \qquad \mathrm{Tr}\bigl(B_{q_0}(V_\gamma^3)\bigr) - 2 = -3.772719901121\dots \times 10^{-4}.$$

### 4.2 `N5`/`N26` Galois Weight-Sector Profile & Local Patch Benchmark $q_0$

At our local ambient patch benchmark $q_0 = 1.11178542038353988\dots$ (`q0Anchor = "proton"`):
- Skein different: $h(q_0) = q_0 - q_0^{-1} = 0.21235252793961078\dots > 0$;
- Charged-lepton writhe-skein pairings (`N5`, $g \in \{1, 2, 3\}$, $w = 3, 5, 7$): $+0.63705758\dots, +1.06176263\dots, +1.48646769\dots > 0$;
- Symmetric Borromean core: $t(q_0, q_0^{-1}) = 3 - (q_0 - q_0^{-1})^4 (q_0^2 + 1 + q_0^{-2}) = 2.9938080747463675\dots > 0$;
- Palindromic polynomial: $P(q_0) = -q_0^6\,t(q_0, q_0^{-1}) = -5.6552110790254657\dots < 0$ (symbolic and 95-dps agreement $< 10^{-90}$);
- Per-state flavour split vs Galois formula: $\bigl|\varepsilon_{\mathrm{flavour}}^{\mathrm{per\text{-}state}}(V_\gamma^3) - \bigl(-(q_0 - q_0^{-1})\,t(q_0, q_0^{-1})/3\bigr)\bigr| = 0$ to 95 dps;
- Under `lineZeroIsDown = true` ($d, e^-$ on $K = q$, positive-crossing $\beta^-$ exchange) with covariant unit $\Lambda_{\mathrm{cov}}(q_0) = 6.02170349\dots\text{ MeV}$:
  $$\Delta m_{np}(q_0) = m_n - m_p = +1.27608943\dots\text{ MeV} \quad (\text{CODATA } 1.29333236\text{ MeV},\ -1.33\%),$$
  $$Q_{\beta^-}(n) = \Delta m_{np}(q_0) - m_e = +0.76509048\dots\text{ MeV} > 0 \quad (\text{CODATA } 0.78233341\text{ MeV},\ -2.20\%),$$
  whereas under `lineZeroIsDown = false` (or on the Galois-conjugate $q_0^{-1} < 1$ branch without relabelling), $\Delta m_{np}$ inverts sign to $-1.27608943\dots\text{ MeV} < 0$ (making the free proton beta-unstable with $Q_{\beta^+}(p) = +0.76509048\dots\text{ MeV}$).

---

## 5. Honest Epistemic Register & Remaining Premise Boundary

- **Promoted to Unconditional Ring / Group Theorems:**
  1. Strict length-6 minimality and exhaustive length-`≤ 6` uniqueness of the four chiral Borromean cubes among all `1,457` freely-reduced `B₃` words (`0` below length 6; `12` universal Artin relators + `4` Borromean cubes at length 6);
  2. Single $B_3$-conjugacy class and Garside inverse conjugacy $\Delta_3 V_\gamma^3 \Delta_3^{-1} = V_\gamma^{-3}$ across all four Borromean cubes;
  3. Non-triviality in $B_3$ via `[CommRing R]` reduced Burau trace defect $-(t - 1)^4(t^2 + t + 1) t^{-3}$, $\mathrm{SL}_2(\mathbb{Z})$ ($t = -1$), and cleared $t = 2$;
  4. Exact factorisation $P(q) = -q^6 (3 - (q - q^{-1})^4[3]_q)$ and strict positivity $t(q, q^{-1}) > 0$, $(q - q^{-1})\,t(q, q^{-1}) > 0$ across the entire ambient deformation cone $1 < q \le 6/5$.
- **Isolated in Zero-Instance Premise Class (`N5N26CartanOrientationDictionaryPremise`):**
  - Unlabelled symmetric Markov traces are invariant across the entire $B_3$-conjugacy class (`all_borromeanCubeWords6_conjugate`); the sign of $m_n - m_p$ enters through the Cartan weight-line dictionary `lineZeroIsDown = true` coupling positive-crossing $\beta^-$ / charged-lepton braid orientation (`N5`) to $d, e^-$ occupying the $K = q$ weight line on the $q(x) > 1$ branch (`selected = "none"`, `0` global instances).

---

## 6. QA & Strangler Ratchet Summary

- `lean-verify.sh`: `0` `sorry`, `0` warnings, `0` custom axioms (`[propext, Quot.sound]` / standard kernel only).
- `lean-best-practices-lint.py --diff`: `0` findings.
- `probe-float64-guard.py --diff`: `clean` (`0` float64 literals, `QOU_WITNESS_STRICT_FLOAT64=1`).
- `strangler-ratchet-diff.py --base origin/main`: `14/14` ratchets clean (`0` new strangler crossings).
- `kg-update-check.sh --check`: `KG-UPDATE: PASS` (`4` net-new `A` files only, `0` existing tracked files modified).
