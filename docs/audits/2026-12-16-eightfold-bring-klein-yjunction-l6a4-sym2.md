# Audit: Wave-9 Eightfold Way Bring–Klein Degeneration Obstruction, Gluon-Retaining Y-Junction, and `L6a4` `Sym²` Gate (`qou-8pl1`, `qou-886m`, `qou-29s2`)

- **Date:** `2026-12-16`
- **Branch:** `claude/eightfold-bring-klein-yjunction-l6a4-sym2-2026-12-16`
- **Tracking Issue:** `#15240`
- **Beans Addressed (Epic `qou-8lxd`):**
  - `qou-8pl1` (*PLAUSIBLE-NOT-PROVED: Bring → Klein quartic genus degeneration*)
  - `qou-886m` (*`G2-opt3` (flux-tube `qou-qpj9`): refined Y-junction keeping the gluon strand*)
  - `qou-29s2` (*`Sym²` gate: does any `L6a4` class-1 representation carry the flavour triple*)
- **Deliverables (4 net-new files only, `0` edits to existing files):**
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringKleinDegenerationYJunctionAndL6a4Sym2.lean` — Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` empirical fitting beyond `CAL-1/2/3`, `selected = "none"`).
  2. `computations/eightfold_way/eightfold_bring_klein_yjunction_l6a4_probe.py` — `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` numerical quadratures or root-finders.
  3. `computations/eightfold_way/eightfold-bring-klein-yjunction-l6a4.witness.json` — generated under `QOU_WITNESS_STRICT_FLOAT64=1` in a 2-commit producer-first sequence (`0` `SELF-stale`).
  4. `docs/audits/2026-12-16-eightfold-bring-klein-yjunction-l6a4-sym2.md` — this report.

---

## 1. Part I (`qou-8pl1`) — Bring (`g = 4`) vs. Klein (`g = 3`) Group-Order, Pencil, & Marked-Pair Obstructions

`BringKleinDegenerationYJunctionAndL6a4Sym2.lean` and `eightfold_bring_klein_yjunction_l6a4_probe.py` prove three escalating structural obstructions explaining why the classical single-cycle $S_4$ pinching argument from Bring's curve ($\Sigma_4$, $g = 4$, $|\mathrm{Aut}| = |S_5| = 120$) to the Klein quartic ($\Sigma_3$, $g = 3$, $|\mathrm{Aut}| = |PSL(2, 7)| = 168$) fails:

1. **`bring_klein_group_order_and_nodal_genus_obstruction`:**
   - Prime non-divisibility $7 \nmid 120$ and $5 \nmid 168$ with $\gcd(120, 168) = 24 = |S_4|$ ($[S_5 : S_4] = 5$, $[PSL(2, 7) : S_4] = 7$) forbids any smooth automorphism-preserving specialization;
   - Pinching $\delta = 1$ non-separating cycle drops geometric genus $4 \to 3$ ($\chi : -6 \to -4$, $\Delta\chi = +2$) while conserving nodal arithmetic genus $p_a = g_{\mathrm{norm}} + \delta = 3 + 1 = 4$;
   - However, $|S_4| = 24$ divides $|\mathrm{Aut}(\text{Fermat quartic})| = |(\mathbb{Z}/4)^2 \rtimes S_3| = 96 = 4 \times 24$ ($96 \neq 168$) and preserves the entire 1-parameter plane-quartic pencil $\lambda(x^4 + y^4 + z^4) + \mu(x^2 y^2 + y^2 z^2 + z^2 x^2) = 0$ (verified symbolically across all $24$ proper octahedral matrices of $S_4 \le GL(3, \mathbb{Z})$), refuting "genus $3$ + $S_4$ symmetry" as a selection principle for Klein.
2. **`a4_no_projective_fixed_point_on_canonical_P2` (Marked-Pair Exclusion):**
   - Pinching a single $S_4$-invariant non-separating cycle produces an $S_4$-stable 2-branch preimage $\{p_+, p_-\}$ on the normalization, whose point stabilizer has index $\le 2$ in $S_4$ and must contain the unique index-2 subgroup $A_4$. Over arbitrary `[IsStrictOrderedRing R]`, any projective fixed point of $A_4$'s faithful 3D octahedral generators $g_1(x,y,z) = (-x,-y,z)$, $g_2(x,y,z) = (x,-y,-z)$, $g_3(x,y,z) = (y,z,x)$ satisfies $2 x^2 = 2 y^2 = 2 z^2 = 0$, hence $(x, y, z) = (0, 0, 0)$ — proving $S_4$ has **no orbit of size $\le 2$** on canonical $\mathbb{P}^2(R)$.
3. **`BringToKleinNodalDegenerationPremise` (`0` global instances):** Isolates the requirement that any valid Bring–Klein bridge relax at least one of the three classical single-pinch premises (either breaking $S_4$ down to a proper stabilizer such as $\mathbb{Z}/3$ of order $3 \mid 24$, or passing through a multi-node / algebraic correspondence).

---

## 2. Part II (`qou-886m`) — Gluon-Retaining Y-Junction in $H_3(q) \subset H_4(q)$ vs. $3 \to 2$ Commutative Collapse

1. **`hecke2_commutative_collapse`:** Over every `[CommRing R]`, every two elements $a_0 + a_1 T_1$ and $b_0 + b_1 T_1$ in $H_2(R, q)$ ($T_1^2 = (q - 1) T_1 + q$) commute identically ($[X, Y] = 0$), proving that collapsing a 3-arm colour flux tube to 2 strands eliminates all non-abelian Hecke curvature.
2. **`gluon_retaining_yjunction_curvature_and_casimir`:** Retaining the active gluon junction strand in the Hook $(2, 1)$ sector of $H_3(R, q)$ (and its 4-strand Hook $(3, 1)$ extension in $H_4(R, q)$) yields:
   - Strictly non-zero commutator $[T_1, T_2]$ with $\mathrm{Tr}([T_1, T_2]^2) = -2 q (q^2 + q + 1) < 0$ across all locally varying patches $q(x) > 1$ (`-7.419165747739059853656395...` at local ambient patch $q_0$);
   - Strictly positive Jucys–Murphy trace separation $\mathrm{Tr}(q L_2) - 2 q = (q - 1)^2 > 0$ (`0.0120952886640023160864663...` at $q_0$, collapsing to $0$ at $q = 1$);
   - Exact $SU(3)_c$ colour-singlet triality $(+1) + (-1) + 0 = 0$, `6×`-cleared 3-arm self-Casimir $6(C_F + C_F + C_A) = 8 + 8 + 18 = 34$ ($17/3$), and `6×`-cleared pairwise colour-singlet Ward attraction sum $6(T_q \cdot T_{\bar{q}} + T_q \cdot T_g + T_{\bar{q}} \cdot T_g) = (+1) + (-9) + (-9) = -17$ ($-17/6$, $34 + 2(-17) = 0$), with dynamical Steiner string-tension weighting isolated in `GluonRetainingYJunctionPremise` (`0` global instances).

---

## 3. Literature Checked

1. **F. Klein (1879)**, *Über die Transformation siebenter Ordnung der elliptischen Funktionen*, Math. Ann. **14**, 428–471 — genus-$3$ Klein quartic $x^3 y + y^3 z + z^3 x = 0$ with $|\mathrm{Aut}| = |PSL(2, 7)| = 168 = 84(3 - 1)$ and octahedral $S_4$ point stabilizers of index $7$.
2. **A. Kuribayashi and H. Kimura (1990)**, *Automorphism groups of compact Riemann surfaces of genus five* (and Kuribayashi–Komiya 1979 for genus three), J. Algebra **134**, 80–103 — classification of genus-$3$ plane quartics admitting $S_4$ automorphisms, including the Fermat quartic ($|\mathrm{Aut}| = 96$) and the 1-parameter $S_4$-invariant quartic pencil.
3. **G. S. Bali (2001)**, *QCD forces and heavy quark bound states*, Phys. Rept. **343**, 1–136 — lattice-QCD Casimir scaling, 3-arm Y-junction Steiner string geometry, and hybrid quark–antiquark–gluon ($q\bar{q}g$) colour-singlet Casimir decomposition $C_F + C_F + C_A = 17/3$.
4. **S. Garoufalidis, M. Goerner, and C. K. Zickert (2015)**, *Gluing equations for $PGL(n, \mathbb{C})$-representations of 3-manifolds*, Geom. Topol. **19**, 2619–2689 (`arXiv:1207.6711`) — boundary-unipotent $PGL(3, \mathbb{C})$ Ptolemy varieties indexed by $H^2(M; \mathbb{Z}/3)$ obstruction classes on the Borromean link complement `L6a4`.
5. **W. Fulton and J. Harris (1991)**, *Representation Theory: A First Course*, Graduate Texts in Mathematics **129**, Springer, §11 & §23 — Adams symmetric/exterior character decomposition $2\chi_{\mathrm{Sym}^2}(g) = \chi(g)^2 + \chi(g^2)$, Frobenius–Schur trichotomy, and distinction between $\mathbb{C}$-bilinear self-duality ($\rho \cong \rho^*$) and unitary sesquilinear duality ($\overline{\rho} \cong \rho^*$).

---

## 4. Part III (`qou-29s2`) — Borromean `L6a4` Class-1 CM Field $\mathbb{Q}(\sqrt{5}, \sqrt{-3})$ & `Sym²` Flavour Gate

### 4.1 Exact Identification of the `L6a4` Class-1 Ptolemy Field & CM Involution $\sigma_b$

The `L6a4` obstruction-class-1 Ptolemy variety (`computations/ptolemy/L6a4-c1-duality-generic.json`) is defined over $K = \mathbb{Q}[t]/(f(t))$ with
$$f(t) = 64 t^4 - 95000 t^3 + 101015625 t^2 - 59375000000 t + 25000000000000.$$
Completing the biquadratic radicals reveals the exact identity $-28290 \pm 5130\sqrt{5} = -3(95 \mp 9\sqrt{5})^2$, identifying $K$ in closed radical form (`0` numerical root-finding!) as the **icosahedral–Eisenstein CM biquadratic field** $K = \mathbb{Q}(\sqrt{5}, \sqrt{-3})$ with four complex roots:
$$t_{\varepsilon_1, \varepsilon_2} = \frac{11875 + 3375 \varepsilon_1 \sqrt{5} + 125 \varepsilon_2 i \sqrt{3}\,(95 - 9 \varepsilon_1 \sqrt{5})}{32} \qquad (\varepsilon_1, \varepsilon_2 \in \{\pm 1\}).$$

Across all four embeddings $\iota : K \hookrightarrow \mathbb{C}$ at 95-dps precision:
- Relative polynomial residual $|f(t_{\varepsilon_1, \varepsilon_2})| / 2.5 \times 10^{13}$: `3.727229827134588473084094148898842865817078429615459823396158144623731942546943766511e-96`;
- Difference $|\overline{t_{\varepsilon_1, \varepsilon_2}} - \sigma_b(t_{\varepsilon_1, \varepsilon_2})|$ between archimedean complex conjugation and the unique duality-winning Galois involution $\sigma_b(t) = -\frac{t^3}{625000} + \frac{19 t^2}{8000} - \frac{1293 t}{512} + \frac{11875}{8}$: **`2.886392248950868544021833471406036572256247881064721018562749260292960196942675827633e-93`**!

### 4.2 Stage-`T2` Proofs & Honest Scope-(a)/(b) Gate Verdict (`selected = "none"`)

1. **`adams_sym2_ext2_cleared_and_rank_gate` & `pgl3_projective_selfduality_invariant_and_z3_class1`:**
   - Proves cleared Adams identities $2\chi_{\mathrm{Sym}^2} = \chi_1^2 + \chi_2$ and $2\chi_{\Lambda^2} = \chi_1^2 - \chi_2$, separating rank-1 $\mathrm{Sym}^2(2) = 3$ (self-dual orthogonal adjoint, failing the $\mathrm{Sym}^2$ singlet gate) from rank-2 $(\dim\mathrm{Sym}^2(3), \dim\Lambda^2(3)) = (6, 3)$;
   - Proves projective scale-covariance of $\mathcal{I}_{\mathrm{PGL}}(g) = \chi(g)^3 \det(g^{-1}) - \chi(g^{-1})^3 \det(g)$ and its vanishing under untwisted $\mathbb{C}$-bilinear self-duality $\rho \cong \rho^*$, together with $(2 c) \bmod 3 \neq 0$ for $c \in \{1, 2\}$.
2. **Resolution of the `L6a4` Class-1 Type Question & Remaining Lift Barrier (`L6a4Class1ComplexFlavourGatePremise`):**
   - Because untwisted $K$-linear self-duality fails ($\mathcal{I}_{\mathrm{PGL}}(a c) \neq 0$, `untwisted_dim = 0` for `t -> t`) while $\sigma_b$ is canonical CM complex conjugation at **every** embedding $\iota : K \hookrightarrow \mathbb{C}$, all four `L6a4` class-1 representations satisfy $\rho \not\cong \rho^*$ (**genuinely complex Frobenius–Schur type**, unlike `Sym²`-induced representations!) together with $\overline{\rho} \cong \rho^*$ (projective unitary preservation in $PU(3)$ or $PU(2, 1)$).
   - What prevents wiring an `L6a4` class-1 representation directly as a linear $SU(3)$ flavour fundamental $W$ is recorded honestly in `L6a4Class1ComplexFlavourGatePremise` (`0` global instances): (i) non-trivial $H^2(\pi_1(S^3 \setminus L6a4); \mathbb{Z}/3)$ obstruction class means $\rho$ is a **projective** $PGL(3, \mathbb{C})$ representation rather than a linear $SL(3, \mathbb{C})$ representation on $\pi_1$ itself (requiring a central $\mathbb{Z}/3$-extension lift), and (ii) definite compact $PU(3)$ vs. indefinite $PU(2, 1)$ signature of the $\sigma_b$-Hermitian form must be selected.
