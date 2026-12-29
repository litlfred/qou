# Wave-10A Eightfold Way Derivation-Gap Drain: Division-Free $\mathfrak{sp}_2(R) = \mathfrak{sl}_2(R)$ & Tannakian Premise Triage (`qou-atsd-t6-premise-triage`, `qou-atsd-t4`), $A_5$ Chirality-Unit Obstruction (`qou-b5ic`), and Constructive Braid Unknotting Descent (`qou-fk8s`)

- **Date:** 2026-12-16
- **Epic:** `qou-8lxd` (*Eightfold Way / Standard Model derived from QOU*)
- **Beans Drained:** `qou-atsd-t6-premise-triage` (with `qou-atsd-t4`), `qou-b5ic`, `qou-fk8s`
- **Tracking Issue:** `#15253`
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.lean`
- **85-dps Exact Probe & Stamped Witness:**
  - `computations/eightfold_way/eightfold_sp2sl2_a5chirality_unknotting_probe.py`
  - `computations/eightfold_way/eightfold-sp2sl2-a5chirality-unknotting.witness.json`
- **Anti-Fit & Patch-Locality Discipline:** `NO FITTING, EXCEPT CAL-1/2/3`, `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`. Across the framework, the substrate deformation parameter $q(x) > 1$ varies locally across cosmic patches; $q_0 = 1.109978582751380807591669\ldots$ enters only in the companion 85-dps witness as our local proton-pinned patch benchmark.

---

## 1. Executive Summary & Algebraic Scope Triage

### 1.1 `qou-atsd-t6-premise-triage` & `qou-atsd-t4` — Stage-`T2` Division-Free $\mathfrak{sp}_2(R) = \mathfrak{sl}_2(R)$, Cartan Grading, and Non-Laundered Tannakian Premise Isolation

1. **Closeable algebraic core proved unconditionally at Stage `T2` (`[CommRing R]`, `End2 R`, `0 Matrix`, `0 Module`):**
   - For the standard symplectic form $\omega((u_1, u_2), (v_1, v_2)) = u_1 v_2 - u_2 v_1$ on $R \times R$, every $A \in \mathrm{End}_2(R)$ satisfies the exact Lie-derivative trace identity
     $$\omega(A u, v) + \omega(u, A v) = \mathrm{tr}(A)\,\omega(u, v)$$
     (`omega2_lie_deriv_eq_tr_mul`), yielding the unconditional equivalence $A \in \mathfrak{sp}_2(R) \iff \mathrm{tr}(A) = 0 \iff A \in \mathfrak{sl}_2(R)$ (`inSp2_iff_inSl2`) together with the group-level determinant identity $\omega(A u, A v) = \det(A)\,\omega(u, v)$ and $A \in \mathrm{Sp}_2(R) \iff \det(A) = 1$ (`inSp2Group_iff_det_eq_one`).
   - **De-axiomatised Cartan torus grading (`sp2_chevalley_cartan_grading`, `sp2_cartanH_centralizer_one_param`):** Constructs $H = \mathrm{diag}(1, -1)$, $E$, and $F$ directly inside $\mathfrak{sp}_2(R) = \mathfrak{sl}_2(R)$, proving $[H, E] = 2E$, $[H, F] = -2F$, $[E, F] = H$, and proving constructively (without any `rank := 1` structure-field axiom) that whenever $2 \in R$ is regular, an element $A \in \mathfrak{sp}_2(R)$ commutes with $H$ if and only if $A = a_{11} H$ (strictly 1-parameter Cartan centralizer).
2. **Irreducible Tannakian & algebraic-group premises isolated without laundering (`TannakianConnectedReductiveRankOnePremise`):**
   - As required by `qou-atsd-t6-premise-triage`, the categorical Tannakian symplectic embedding $G \hookrightarrow \mathrm{Sp}(V)$, the algebraic-group identity $\mathrm{rank}\,G = \mathrm{rank}\,\mathrm{Lie}(G)$, and connected reductive positive dimensionality ($\mathrm{rank}\,G \ge 1$, ruling out finite subgroups such as $2A_5 \subset \mathrm{SL}_2$) are isolated in the zero-instance class `TannakianConnectedReductiveRankOnePremise` (`selected = "none"`), with conditional theorem `tannakianPremise_forces_groupRank_eq_one` and refutation theorem `not_tannakianPremise_of_finite_or_rank_two`.

### 1.2 `qou-b5ic` — Abelian Chirality-Unit Obstruction for $A_5$ vs $S_5 / A_5$ & $2A_5$ Antipodal Cancellation

- **Abelian chirality-unit collapse (`hom_to_ringUnits_commutator_eq_one`, `threeCycle5_eq_even_commutator`, `s5_hom_to_units_even_odd_dichotomy`):**
  Over any `[CommRing R]`, every group commutator $[g, h] = g h g^{-1} h^{-1}$ maps to $1 \in R^{\times}$ under any homomorphism $f : G \to R^{\times}$. For every triple of distinct indices $(i, j, k)$ in `Fin 5` with complementary pair $(l, m)$, the two even double transpositions $g = (i\;k)(l\;m) \in A_5$ and $h = (k\;j)(l\;m) \in A_5$ satisfy $[g, h] = (i\;j\;k)$. Consequently, $f((i\;j\;k)) = 1$ for every 3-cycle, every transposition maps to $\varepsilon = f((0\;1))$ with $\varepsilon^2 = 1$, every even permutation ($\sigma \in A_5$) acts identically as $1 \in R^{\times}$, and $S_5$ acts on commutative chirality units $u \in R^{\times}$ solely via the sign quotient $S_5 / A_5 \to \{\varepsilon \in R^{\times} \mid \varepsilon^2 = 1\}$.
- **Non-abelian $2A_5$ lift & antipodal $L \leftrightarrow R$ cancellation (`icosahedral_antipodal_chirality_cancellation_and_euler`, `NonAbelianIcosahedralChiralityPremise`):**
  Even under the projective binary-icosahedral conjugation action on $S^2$, every $A_5$-orbit ($12 = 2 \times 6$ vertices, $20 = 2 \times 10$ face centres, $30 = 2 \times 15$ edge midpoints, $60 = 2 \times 30$ generic points; Klein Euler deficit $48 + 40 + 30 = 118 = 2(|A_5| - 1)$) decomposes into antipodal pairs $\{u, -u\}$ on which any odd chirality readout $\Gamma(-u) = -\Gamma(u)$ sums to $\Gamma(u) + \Gamma(-u) = 0$. Breaking $L \leftrightarrow R$ requires an external orientation/basepoint premise isolated in `NonAbelianIcosahedralChiralityPremise` (`0` instances, `selected = "none"`).

### 1.3 `qou-fk8s` — Constructive Braid-Family Unknotting Descent Without `unknotting_realised` Axiom

- **Axiom-free $g$-step crossing-change descent (`torusLinkBraid_unknots_in_g_steps`, `torusKnotBraid_unknots_in_g_steps`, `torusLinkBraid_exact_minimum_steps`):**
  On concrete 3-strand braid words `List BraidLetter3`, defines the symmetric Skein crossing-sign flip modulo free braid cancellation `BraidCrossingChangeModFree` and constructs the infinite generation ladders $\beta_g = \sigma_0^{2g}\sigma_1^{-1}$ and $\kappa_g = \sigma_0^{2g+1}\sigma_1^{-1}$ ($g \in \mathbb{N}$). Flipping the second $\sigma_0$ in $\sigma_0^2 \mapsto \sigma_0 \sigma_0^{-1} \sim 1$ gives an unconditional inductive proof (`0` axioms!) that $\beta_g$ reaches the 2-component unlink $\beta_0 = [\sigma_1^{-1}]$ in **exactly $g$ steps** (matching the signed $(1, 2)$-linking lower bound $\mathrm{lk}(\beta_g) = g$, $u(\beta_g) = g$) and $\kappa_g$ reaches $\kappa_0 = [\sigma_0, \sigma_1^{-1}]$ in $g$ steps through Bring-embeddable ($g \le 4$: $T(2,1), T(2,3), T(2,5), T(2,7), T(2,9)$) intermediates (`constructive_torusKnotBraid_generation_completeness`).
- **Conway–Hecke skein invariance & jump (`freeBraidEquiv_hecke_invariant_and_conway_skein_jump`):**
  Proves free braid reductions preserve `evalWordH3` in $H_3(R, q)$ identically while each $\sigma_0 \leftrightarrow \sigma_0^{-1}$ crossing flip jumps by $(q - q^{-1}) \cdot \mathrm{evalWordH3}(u \mathbin{+\!\!+} v)$, telescoping across the ladder as $\mathrm{eval}(\beta_g) - \mathrm{eval}(\beta_0) = (q - q^{-1}) \sum_{m=0}^{g-1} \mathrm{eval}(\kappa_m)$. Updated 2026-12-26: the premise class for general words had one fixed target and could not be satisfied (`no_single_target_for_free_crossing_changes`). It is replaced by the theorem `crossingChanges_reach_unlinkWord`: with the braid relation added, every 3-strand word $w$ reaches the standard word of its strand permutation in at most $|w| + 1$ crossing changes. More than three strands are not treated.

---

## 2. 85-dps Witness Verification Summary (`q0Anchor = "proton"`)

All 8 assertions in `computations/eightfold_way/eightfold-sp2sl2-a5chirality-unknotting.witness.json` pass at `WORK_DPS = 95`, `OUT_DPS = 85` under `QOU_WITNESS_STRICT_FLOAT64=1`:

| Quantity / Check | Value / Result at Proton Benchmark $q_0$ | Lean Theorem Anchor |
|---|---|---|
| Local patch benchmark $q_0$ / skein $h_0 = q_0 - q_0^{-1}$ | `1.109978582751380807591669...` / `0.209060303063814802798842...` | `q0Anchor = "proton"` |
| $\mathfrak{sp}_2(R) = \mathfrak{sl}_2(R)$ Lie-trace & $\mathrm{Sp}_2 = \mathrm{SL}_2$ det max residual | `< 10^{-88}` | `omega2_lie_deriv_eq_tr_mul`, `inSp2_iff_inSl2` |
| Chevalley $[H, E] = 2E$, $[H, F] = -2F$, $[E, F] = H$ & centralizer residual | `< 10^{-88}` | `sp2_chevalley_cartan_grading`, `sp2_cartanH_centralizer_one_param` |
| $A_5 = [A_5, A_5]$ commutator cardinality & $60$ ordered 3-cycle witnesses | `|[A_5, A_5]| = 60`, `60/60` verified | `threeCycle5_eq_even_commutator`, `s5_hom_to_units_even_odd_dichotomy` |
| Icosahedral $S^2$ orbits (`12`, `20`, `30`) odd chirality sum max residual | `< 10^{-88}` (`Euler deficit = 118`) | `icosahedral_antipodal_chirality_cancellation_and_euler` |
| Constructive $g$-step braid unknotting ($\beta_g, \kappa_g$, $g = 0..8$) | `0` failures (`5` Bring-embeddable $T(2, 2g+1)$) | `torusLinkBraid_unknots_in_g_steps`, `torusKnotBraid_unknots_in_g_steps` |
| $H_3(R, q_0)$ free-reduction invariance & Conway–Hecke skein telescope ($g = 0..6$) | `< 10^{-88}` | `freeBraidEquiv_hecke_invariant_and_conway_skein_jump` |

---

## 3. Literature Checked

1. **N. Bourbaki (1975),** *Lie Groups and Lie Algebras*, Chapters 7–9 (Ch. VIII §13, $\mathrm{C}_1 = \mathrm{A}_1$ isomorphism $\mathfrak{sp}_2 \cong \mathfrak{sl}_2$ and Chevalley Cartan root-space decomposition).
2. **P. Deligne & J. S. Milne (1982),** *"Tannakian Categories,"* in *Hodge Cycles, Motives, and Shimura Varieties*, Lecture Notes in Mathematics **900**, Springer (1982), 101–228 — Tannakian reconstruction of $G = \underline{\mathrm{Aut}}^{\otimes}(\omega)$ and self-dual symplectic bilinear forms (motivating the non-laundered zero-instance isolation of `TannakianConnectedReductiveRankOnePremise`).
3. **F. Klein (1884),** *Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade*, Teubner, Leipzig (1884) — Icosahedral group $A_5$ ($|A_5| = 60$, perfectness $A_5 = [A_5, A_5]$), binary icosahedral double cover $2A_5 \subset \mathrm{SU}(2)$, and exceptional $S^2$ orbit cardinalities $(12, 20, 30)$ satisfying $(60 - 12) + (60 - 20) + (60 - 30) = 2(60 - 1) = 118$.
4. **O. Ore (1951),** *"Some remarks on commutators,"* *Proceedings of the American Mathematical Society* **2** (1951), 307–314 — Every element of the alternating group $A_n$ ($n \ge 5$) is a single commutator $[g, h]$ with $g, h \in A_n$.
5. **L. H. Kauffman (1991),** *Knots and Physics*, World Scientific (1991) — Skein crossing-change relation $L_+ - L_- = (q - q^{-1}) L_0$ and unknotting-number crossing descent.
6. **H. R. Morton (1986) & J. Franks, R. F. Williams (1987),** H. R. Morton, *"Seifert circles and knot polynomials,"* *Math. Proc. Camb. Phil. Soc.* **99** (1986), 107–109; J. Franks & R. F. Williams, *"Braids and the Jones polynomial,"* *Trans. Amer. Math. Soc.* **303** (1987), 97–108 — Braid index, writhe, and Seifert–Bennequin genus/unknotting bounds on two-strand torus closures.
