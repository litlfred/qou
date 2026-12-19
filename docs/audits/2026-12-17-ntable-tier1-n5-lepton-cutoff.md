# N-Table Tier 1C Audit: `N5` Charged-Lepton Ladder $g \in \{1, 2, 3\}$ Cutoff Theorem via Bring Genus-4 Ribbon Sub-Saturation and 3-Strand Chebyshev–Adams Cabling Primitivity

- **Date:** 2026-12-17
- **Tracking Issue:** `#15348`
- **Target:** N-Table Tier 1C — `N5` Lepton Ladder (*Deriving the `2026-12-11` open clause `"that the ladder stops at g = 3"` in `intro-named-choices.md` and explaining the exact $-1$ Seifert-genus shift between `N5`'s 2-component charged-lepton links $\{T(2,2), T(2,4), T(2,6)\}$ with $g_{\mathrm{rib}} \in \{0, 1, 2\}$ and `N12`'s electroweak-Higgs boson triple $\{T(2,4), T(2,6), T(2,8)\}$ with $g_{\mathrm{rib}} \in \{1, 2, 3\}$*)
- **Lean 4 Module (`[CommRing R]` / `[IsStrictOrderedRing R]` / `[Group G]` / `ℕ`):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/LeptonLadderSeifertRibbonGenusCutoffN5.lean` (`0` unproved goals, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/division-ring/analytic imports, `0` empirical literals)
- **95/85-dps Exact Probe & Witness:**
  - `computations/standard_model/ntable_tier1_n5_lepton_cutoff_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
  - `computations/standard_model/ntable-tier1-n5-lepton-cutoff.witness.json`

---

## 1. Executive Summary & Proved Results

Substrate deformation note: $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic and gravitational patches (increasing in gravitational cusps $q(x) > q_0$ and approaching $1^+$ near conformal/horizon boundaries); $q_0 = 1.109978582751380807591669\ldots$ is solely our local solar/galactic ambient patch benchmark (`q0Anchor = "proton"`, calibrated purely from $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ with zero fitted parameters).

### 1.1 Canonical Braid-Projection Seifert Ribbon Surface Invariant on $B_2$ & $B_3$ and the Exact $-1$ Fermion-vs-Boson Genus Shift

For any connected braid-projection Seifert ribbon surface built from $n$ Seifert discs (`n` strands), $L$ half-twisted crossing bands (`L` word length), and $c = \mathrm{cycles}(\pi(\beta))$ boundary components, the ribbon Euler characteristic $\chi_{\mathrm{rib}} = n - L$ and genus $2 g_{\mathrm{rib}} = L - n - c + 2$ give:

1. **Neutrino Rung (`g = 0`, `neutrino_b2_length_le_two_uniqueness_and_genus_zero`):**
   On $B_2$ (`Fin 2`), $\beta_0^+ = [\sigma_0]$ and $\beta_0^- = [\sigma_0^{-1}]$ have $n = 2$ discs, $L = 1$ band, transposition $(0\;1)$ ($c = 1$ boundary component), $\chi_{\mathrm{rib}} = 1$, **$g_{\mathrm{rib}} = 0$**, and self-writhes $+1$ and $-1$. Across all $1 + 2 + 4 = 7$ signed $B_2$ words of length $\le 2$, exhaustive classification proves $\beta_0^+$ and $\beta_0^-$ are the **unique** single-component ($c = 1$) closures with non-zero self-writhe.
2. **Markov-Stabilised Charged-Lepton Ladder (`stabilised_charged_lepton_b3_seifert_invariants`):**
   For **every** $g \ge 1$, the 3-strand Markov-stabilised charged-lepton words $\beta_g^{\pm} = \sigma_0^{2g}\sigma_1^{\pm 1} \in B_3$ have:
   - $n = 3$ discs and crossing-band count $L(g) = 2g + 1$ (`L(1) = 3, L(2) = 5, L(3) = 7, L(4) = 9, ...`);
   - Induced permutation $(1\;2)$ fixing strand `0` for every $g \in \mathbb{N}$ ($\sigma_0^{2g} \mapsto \mathrm{id}$ by induction), hence **$c = 2$ boundary components**;
   - Ribbon Euler characteristic $\chi_{\mathrm{rib}} = 2 - 2g$, first Betti number $b_1 = 2g - 1$, and **exact ribbon genus $g_{\mathrm{rib}}(\beta_g^{\pm}) = g - 1$**, matching the 2-strand closure $\sigma_0^{2g} \in B_2$ ($2 g_{\mathrm{rib}} = 2g - 2 - 2 + 2 = 2(g - 1)$) and the symmetric $g = 1$ electron word $\beta_e = \sigma_0\sigma_1\sigma_0$ ($L = 3$, transposition $(0\;2)$ fixing `1`, $c = 2$, $\chi_{\mathrm{rib}} = 0$, $g_{\mathrm{rib}} = 0$).
3. **Unbounded Bring Genus-4 Sub-Saturation Window & Exact $-1$ Genus Shift (`unbounded_bring_subsaturation_and_fermion_boson_genus_shift`):**
   - Over all $g \ge 1$ (unbounded), strict sub-saturation $0 \le g_{\mathrm{rib}}(\beta_g^{\pm}) < g(\Sigma_4) = 4$ holds **if and only if $g \in \{1, 2, 3, 4\}$** (`g_rib ∈ {0, 1, 2, 3}`), mapping $L(g) = 2g + 1$ bijectively onto $\{3, 5, 7, 9\}$.
   - Electroweak gauge/scalar carriers (`N12`: $\{T(2,4), T(2,6), T(2,8)\}$) require **positive** non-trivial Seifert genus $0 < g_{\mathrm{rib}} < 4$, selecting $g_{\mathrm{rib}} \in \{1, 2, 3\}$ ($\sum g_{\mathrm{rib}} = 6 = -\chi(\Sigma_4)$). By contrast, pure two-strand matter links (`N26` / `N5`) start at the minimal non-split genus-0 Hopf link ($g = 1, g_{\mathrm{rib}} = 0, \mathrm{lk} = 1$) while dropping the composite/scalar $g = 4$ slot, shifting every rung's Seifert genus by **exactly $-1$** (`{0, 1, 2}` vs `{1, 2, 3}`) while conserving linking-number capacity $\sum_{g=1}^3 g = 1 + 2 + 3 = 6 = -\chi(\Sigma_4)$.

### 1.2 3-Strand Crossing-Length Chebyshev–Adams Cabling Indecomposability & $S_3$ Order-3 Photon Connector Orbit

1. **Computable `[CommRing R]` Chebyshev–Adams Cabling Semigroup & Cutoff Theorem (`adamsChebyshevV_comp`, `adamsCablingComposite_iff_factorizable`, `n5_charged_lepton_cutoff_at_g_eq_3_iff`):**
   For $V_0(x) = 2, V_1(x) = x, V_{n+2}(x) = x V_{n+1}(x) - V_n(x)$:
   - Over any `[CommRing R]`, $V_n(q + q^{-1}) = q^n + q^{-n}$ (`q * qi = 1`) and $V_a(V_b(x)) = V_{a \cdot b}(x)$ for all $a, b \in \mathbb{N}$.
   - Over any `[IsStrictOrderedRing R]`, $0 < V_k(3) < V_{k+1}(3)$ for all $k \in \mathbb{N}$, making $k \mapsto V_k(3)$ strictly injective and proving $(\exists a, b \ge 2,\; \forall x : R,\; V_n(x) = V_a(V_b(x))) \iff (\exists a, b \ge 2,\; n = a \cdot b)$.
   - Across the Bring sub-saturating window $g \in \{1, 2, 3, 4\} \leftrightarrow L(g) = 2g + 1 \in \{3, 5, 7, 9\}$:
     * $g = 1 \implies L(1) = 3$: $V_3(x) = x^3 - 3x$ (**Adams-indecomposable**);
     * $g = 2 \implies L(2) = 5$: $V_5(x) = x^5 - 5x^3 + 5x$ (**Adams-indecomposable**);
     * $g = 3 \implies L(3) = 7$: $V_7(x) = x^7 - 7x^5 + 14x^3 - 7x$ (**Adams-indecomposable**);
     * $g = 4 \implies L(4) = 9 = 3 \times 3$: $V_9(x) = V_3(V_3(x)) = (x^3 - 3x)^3 - 3(x^3 - 3x)$ (**Adams-composite** 3-fold self-cabling, while $T(2,8)$ is occupied in `N12` by the bar-even spin-0 Higgs scalar slot $V_8(q + q^{-1}) = q^8 + q^{-8}$).
   - **Master equivalence:** Over **all** $g \in \mathbb{N}$ ($g \ge 1$), $(g_{\mathrm{rib}}(\beta_g^{\pm}) < 4 \;\wedge\; \neg\,\mathrm{IsAdamsCablingComposite}\;R\;(2g + 1)) \iff g \in \{1, 2, 3\}$.
2. **Exact $B_3 / P_3 \cong S_3$ Order-3 Photon Connector Orbit & Artin Braid Steps (`photon_connector_s3_order_three_and_generation_steps`):**
   - The chiral photon vertex $V_\gamma = \sigma_0 \sigma_1^{-1} \in B_3$ maps to the 3-cycle $(0\;2\;1) \in S_3$ ($c = 1, w = 0$), its figure-eight square $V_\gamma^2$ maps to $(0\;1\;2) \in S_3$ ($c = 1, w = 0$), and its 6-crossing Borromean baryon cube $V_\gamma^3 = (\sigma_0\sigma_1^{-1})^3$ returns to $\mathrm{id} \in P_3$ ($c = 3, w = 0$), so $\{1, V_\gamma, V_\gamma^2\}$ consists of **3 pairwise-distinct cosets** in $B_3 / P_3$.
   - In any `[Group G]` with $s_0 s_1 s_0 = s_1 s_0 s_1$: $s_0^{-1}(s_0^2 s_1)s_0 = s_0 s_1 s_0$ ($\beta_e$ conjugate to $\sigma_0^2\sigma_1$), $(s_0^4 s_1)(s_0 s_1 s_0)^{-1} = s_0^2 (s_0 s_1^{-1}) = s_0^2 V_\gamma$, and $(s_0^6 s_1)(s_0^3 s_1 s_0)^{-1} = s_0^2 \bigl(s_0^2 (s_0 s_1^{-1}) s_0^{-2}\bigr)$ (corroborating why two photon-connector steps advance $g = 1 \to 2 \to 3$ before $V_\gamma^3$ closes into the pure Borromean baryon core).

| Rung $g$ | 2-Strand Closure | 3-Strand Stabilised $\beta_g^{\pm}$ | Word Length $L(g)$ | $g_{\mathrm{rib}}$ | Bring $g_{\mathrm{rib}} < 4$ | $V_{L(g)}$ Adams-Indecomposable | Sector Status |
|---:|---|---|---:|---:|---|---|---|
| $0$ | $\sigma_0^{\pm 1} \in B_2$ (unknot, $c=1$) | — | $1$ | $0$ | Yes | — | Neutrino / antineutrino (`N5` $g=0$ unique $L \le 2$ $B_2$ rung) |
| $1$ | $T(2,2)$ (Hopf, $c=2$) | $\sigma_0^2\sigma_1^{\pm 1} \sim \sigma_0\sigma_1\sigma_0$ | $3$ | $0$ | Yes | **Yes** ($V_3$) | **Charged lepton $g=1$ ($e$: $0.51100\text{ MeV}$)** |
| $2$ | $T(2,4)$ ($c=2$) | $\sigma_0^4\sigma_1^{\pm 1}$ | $5$ | $1$ | Yes | **Yes** ($V_5$) | **Charged lepton $g=2$ ($\mu(q_0)$: $105.658\text{ MeV}$)** / Boson $g_{\mathrm{rib}}=1$ (`N12` $W$) |
| $3$ | $T(2,6)$ ($c=2$) | $\sigma_0^6\sigma_1^{\pm 1}$ | $7$ | $2$ | Yes | **Yes** ($V_7$) | **Charged lepton $g=3$ ($\tau(q_0)$: $1776.97\text{ MeV}$)** / Boson $g_{\mathrm{rib}}=2$ (`N12` $Z$) |
| $4$ | $T(2,8)$ ($c=2$) | $\sigma_0^8\sigma_1^{\pm 1}$ | $9 = 3 \times 3$ | $3$ | Yes | **No** ($V_9 = V_3 \circ V_3$) | Excluded from `N5` leptons; Boson $g_{\mathrm{rib}}=3$ (`N12` bar-even Higgs $H$) |
| $\ge 5$ | $T(2,2g)$ ($c=2$) | $\sigma_0^{2g}\sigma_1^{\pm 1}$ | $\ge 11$ | $\ge 4$ | **No** ($g_{\mathrm{rib}} \ge g(\Sigma_4)$) | — | Excluded by Bring genus-4 sub-saturation ceiling |

---

## 2. Verification Summary

- **Lean 4 Check:** `python3 scripts/lean-library-sweep.py --package QOU --only-exact QOU.StandardModel.LeptonLadderSeifertRibbonGenusCutoffN5 --jobs 1` passed (`VERDICT: GREEN`, `0` unproved goals, `0` custom axioms).
- **85-dps Stamped Witness & Guards:** `ntable_tier1_n5_lepton_cutoff_probe.py` verified all $B_2/B_3$ ribbon invariants, symbolic Adams cabling compositions, 2-row Hecke braid-connector identities, and 85-dps multi-patch evaluations (`0` float64 literals, `0` numerical solver/quadrature calls, `0` `SELF-stale`).

---

## 3. Literature Checked

1. **H. Seifert (1935)**, *Über das Geschlecht von Knoten*, Math. Ann. **110**, 571–592; and **H. Seifert (1950)**, *On the homology invariants of knots*, Quart. J. Math. Oxford (2) **1**, 23–32 — canonical projection Seifert surface Euler characteristic $\chi = n - L$ and satellite cabling factorization.
2. **J. Stallings (1978)**, *Constructions of fibred knots and links*, Proc. Symp. Pure Math. **32**(2), 55–60 — minimal-genus fibered Seifert ribbon surfaces of homogeneous / positive $B_3$ braid closures ($\sigma_0^{2g}\sigma_1^{\pm 1}$).
3. **E. S. Bring (1786)**, *Meletemata quaedam mathematica circa transformationem aequationum algebraicarum*, Lund — genus-4 $S_5$ curve $\Sigma_4 = \{\sum x_i = \sum x_i^2 = \sum x_i^3 = 0\} \subset \mathbb{P}^4$ ($\chi(\Sigma_4) = 2 - 2(4) = -6$).
4. **J. F. Ritt (1922)**, *Prime and composite polynomials*, Trans. Amer. Math. Soc. **23**, 51–66; and **J. F. Adams (1962)**, *Vector fields on spheres*, Ann. of Math. (2) **75**, 603–632 — Chebyshev polynomial composition semigroup $V_a \circ V_b = V_{ab}$ and $\psi^k$ Adams power operations on rank-2 characters.
5. **M. Goldhaber, L. Grodzins, and A. W. Sunyar (1958)**, *Helicity of neutrinos*, Phys. Rev. **109**, 1015–1017 — empirical binary helicity anchor noted in `N5` for the remaining $\sigma_0$ vs $\sigma_0^{-1}$ sign reading.

---

## 4. Follow-Up Content Ledger Scope (`intro-named-choices.md` Row `N5`)

Per the net-new-files scope of this PR (`4` net-new files only, `0` edits to `folio/quantum-observable-universe/introduction/intro-named-choices.md` so `0` `content` label is triggered here), `LeptonLadderSeifertRibbonGenusCutoffN5.lean` lands the complete formal theorem (`n5_charged_lepton_cutoff_at_g_eq_3_iff`) ready for the dedicated `intro-named-choices.md` prose pass to move *"and that the ladder stops at $g = 3$"* out of the chosen clause of `N5` into `N5`'s proved clause alongside `EvenLeptonLadderS5Equivariance`, leaving `N5` solely as the carrier `Reading` (`N5LeptonCarrierReadingPremise`: identifying the derived three-rung $T(2,2g)$ family and $\sigma_0^{\pm 1}$ with physical leptons plus the $q$-vs-$q^{-1}$ helicity bit).
