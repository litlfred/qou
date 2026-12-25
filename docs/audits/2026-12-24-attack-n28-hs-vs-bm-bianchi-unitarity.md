# Audit: Hard-Root Attack #4 (`N28`) — Heckenberger–Schmüdgen ($\nabla_{\mathrm{HS}}$) vs Bhowmick–Mukhopadhyay ($\nabla_{\mathrm{BM}}$) Levi-Civita Uniqueness, `*-Compatibility`, Bianchi & Sharp $O(h^2)$ Selection

- **Date:** 2026-12-24
- **Branch:** `antigravity/attack-root-n28-hs-vs-bm-bianchi-unitarity`
- **Lean Module (Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/N28SelectionEliminationBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N28SelectionEliminationBridge.lean) (registered in `QOU.lean`; `18/18` theorems, `0 sorry`, `0` warnings, standard axioms `[propext, Classical.choice, Quot.sound]` only)
- **Certified Producer & Witness (`105`-dps `flint.arb`, `85`-dps output + exact 16×16/64×64/256×256 SymPy calculus verification, `20/20` passed):**
  - [`computations/standard_model/n28_selection_elimination_bridge_probe.py`](../../computations/standard_model/n28_selection_elimination_bridge_probe.py)
  - [`computations/standard_model/n28-selection-elimination-bridge.witness.json`](../../computations/standard_model/n28-selection-elimination-bridge.witness.json)
- **Register Edit Policy:** Per swarm coordination, `folio/quantum-observable-universe/introduction/intro-named-choices.md` is **not** modified in this PR; register updates are batched cleanly after all hard-root attacks complete.
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`.

---

## 1. Honest Mathematical Verdict on Hard Root `N28`

We constructed the full 16×16, 64×64, and 256×256 tensor operators of Woronowicz's 4D bicovariant differential calculus $\Gamma_+(SU_q(2))$ (`V = E_+ ⊗ E_-`, central Lorentzian metric `g = capcap`, unique Ricci lift `i ∘ π`, exact $SU_q(2)$ `*-involution` $J$ with $\theta^* = -\theta$) matching `CompactQuantumMetrics.FourDCalculus.LeviCivitaTheorems`, and pitted $\nabla_{\mathrm{HS}}$, $\nabla_{\mathrm{BM}}$, and their 1-parameter interpolation $\nabla_\lambda = (1 - \lambda)\nabla_{\mathrm{HS}} + \lambda\nabla_{\mathrm{BM}}$ against all four intrinsic consistency tests in terms of $H \equiv h^2 = (q - q^{-1})^2$:

| Intrinsic Consistency Test | $\nabla_{\mathrm{HS}}$ | $\nabla_{\mathrm{BM}}$ | Verdict / Exact Separation |
| :--- | :--- | :--- | :--- |
| **(a) Torsion-freeness ($T_\nabla = 0$) & Metric Compatibility** | PASS (`HS` compat) | PASS (`BM` compat) | Both PASS; neither satisfies strict $\nabla g = 0$ (`no_strict_leviCivita`). |
| **(b) Beggs–Majid `*-Compatibility`** ($\nabla(v^*) = S((\nabla v)^*) \iff (S \circ \mathrm{star}_2)^2 = I$) | **FAIL** for all $H > 0$ ($\mu_{00} = 1 + \frac{1}{2}H > 1$) | **FAIL** for all $H > 0$ ($\mu_{00} = \frac{H^2+4H+2}{H+2} > 1$) | **NEW NO-GO THEOREM:** Disjoint from the 4-point `*-compatible` locus for all $H > 0$; universal BM/HS defect ratio $\frac{2(H+3)}{H+2}$ is **identical on BOTH `3⊗3` and `1⊗1`** (`2.979×` at $q_0$, `3×` as $H \to 0$). |
| **(c1) Operator Second Quantum Bianchi** ($[d^\nabla, R_\nabla] = 0$ in $\Omega^3 \otimes V$) | **PASS** (raw & lifted) | **PASS** (raw & lifted) | Both PASS identically (universal DGA consequence of $d^2 = 0$; `Theorem 9`). |
| **(c2) Covariant Metric Divergence $\mathrm{div}_1(g^{-1})_\theta = (g \otimes \mathrm{id})\nabla_{V\otimes V}(g^{-1})$** | $\mathbf{\frac{H^2(H+3)^2}{4}} = \mathbf{0\cdot H + \frac{9}{4} H^2 + O(H^3)}$ (**ZERO at $O(h^2)$!**) | $\mathbf{\frac{H(H+3)(H^3+6H^2+9H+1)}{H+2}} = \mathbf{\frac{3}{2} H + \frac{53}{4} H^2 + O(H^3)}$ (**NON-ZERO at $O(h^2)$!**) | **SHARP SEPARATING AXIOM (`Div_2`):** Along $\nabla_\lambda$, leading $O(H)$ divergence is $\frac{3}{2}\lambda H \implies$ **`Div_2` uniquely selects $\lambda = 0$ ($\nabla_{\mathrm{HS}}$)!** At $q_0$, BM is **`20.67×` larger** than HS. |
| **(d1) Physical Scalar Curvature $R_{\mathrm{phys}} = q^2[2]_q R_{\mathrm{sc}}/h^2$** | $-3 + \frac{3}{2}H + H^2$ (flips sign at $H = \frac{\sqrt{57}-3}{4} = 1.1375$, $q = 1.6666$) | $\frac{2(2H^3+9H^2+9H-3)}{H+2} = -3 + \frac{21}{2}H + O(H^2)$ (flips sign at $H = 0.2612$, $q = 1.2877$) | Both preserve round-$S^3$ sign ($< 0$) at $q_0$, but BM has **`7×` larger $O(H)$ shift** (`6.908×` at $q_0$) and flips sign **`4.355×` earlier** in $H$. |
| **(d2) Timelike Ricci Contamination $q^2\mathrm{Ric}_{\theta\theta}/(q^2-1)^2$** | $\frac{3 H}{2(H + 4)}$ | $\frac{6 H}{H + 4}$ | **EXACT `4 : 1` ratio** ($\mathrm{Ric}_{\theta\theta}^{\mathrm{BM}} = 4\,\mathrm{Ric}_{\theta\theta}^{\mathrm{HS}}$) for ALL $H > 0$! |
| **(d3) Braiding Invertibility ($\det S = 0 \iff \mu_{11} = 0$)** | $H_{\mathrm{sing}}^{\mathrm{HS}} = \frac{\sqrt{17}-3}{2} = 0.5616$ ($q = 1.4426$) | $H_{\mathrm{sing}}^{\mathrm{BM}} = 0.2143$ ($q = 1.2587$) | Both invertible at $q_0$ ($H_0 = 0.04371$), but BM turns singular **`2.620×` earlier** in $H$. |

### Bottom-Line Disposition for `N28`
- **Under the four existing axioms alone:** `N28` **cannot be eliminated by a binary contradiction** at QOU's proton-pinned $q_0 = 1.10997858\dots$ (`H_0 = 0.0437062...`): both $\nabla_{\mathrm{HS}}$ and $\nabla_{\mathrm{BM}}$ are torsion-free, satisfy exact Operator Second Quantum Bianchi, are invertible with physical $R_{\mathrm{phys}} < 0$ at $q_0$, and both fail strict Beggs–Majid `*-compatibility` for every $H > 0$. Therefore `N28` **honestly remains an active $O(h^2)$ structural choice** (no silent retirement!).
- **Exact Sharp Separating Axiom (`Div_2`):** We isolate the **exact single minimal physical axiom** that separates them at leading quantum-gravity order $O(h^2)$:
  > **Axiom $\mathrm{Div}_2$ (First-Order Metric Conservation):** The covariant divergence of the inverse metric vanishes through $O(h^2)$, i.e., $\mathrm{div}_1(g^{-1}) = (g \otimes \mathrm{id})\nabla_{V\otimes V}(g^{-1}) = O(h^4)$.
  Along the entire 1-parameter HS–BM affine family $\nabla_\lambda = (1 - \lambda)\nabla_{\mathrm{HS}} + \lambda\nabla_{\mathrm{BM}}$, $\mathrm{div}_1(g^{-1})_\theta = \frac{3}{2}\lambda H + O(H^2)$, so **$\mathrm{Div}_2$ uniquely pins $\lambda = 0$ ($\nabla_{\mathrm{HS}}$) and eliminates $\nabla_{\mathrm{BM}}$** (`Theorems 4–6, 14–15`). Every other quantitative $O(h^2)$ diagnostic (`2.98×` smaller `*-defect`, `4×` smaller timelike Ricci contamination, `6.91×` smaller curvature shift, `4.36×` wider curvature sign-stability, `2.62×` wider braiding invertibility) independently points in the exact same direction favoring $\nabla_{\mathrm{HS}}$.

---

## 2. Certified 85-dps Values at Proton-Pinned $q_0$

Evaluated at $q_0 = 1.1099785827513808\dots$ ($h_0 = 0.2090602988\dots$, $H_0 = h_0^2 = 0.0437062085\dots$):

| Observable | $\nabla_{\mathrm{HS}}$ | $\nabla_{\mathrm{BM}}$ | Ratio (`BM / HS`) |
| :--- | :--- | :--- | :--- |
| $\mu_{00}$ (`3⊗3` braiding eigenvalue) | `1.021853104` (`defect = 0.02185`) | `1.065091964` (`defect = 0.06509`) | **`2.979×`** (exact $\frac{2(H+3)}{H+2}$) |
| $\mu_{11}$ (`1⊗1` braiding eigenvalue) | `0.933485571` (`defect = 0.06651`) | `0.801878152` (`defect = 0.19812`) | **`2.979×`** (exact $\frac{2(H+3)}{H+2}$) |
| $\mathrm{div}_1(g^{-1})_\theta$ | `0.004424169` (`O(h^4)`) | `0.091447755` (`O(h^2)`) | **`20.670×`** |
| $R_{\mathrm{phys}}$ (`GR limit = -3`) | `-2.9325305` (`shift = +0.06747`) | `-2.5339113` (`shift = +0.46609`) | **`6.908×`** shift |
| $q^2\mathrm{Ric}_{\theta\theta}/(q^2-1)^2$ | `0.016212604` | `0.064850415` | **`4.000×` (exact)** |
| Singularity $\det S = 0$ ($H_{\mathrm{sing}}, q_{\mathrm{sing}}$) | `H = 0.561553`, `q = 1.44257` | `H = 0.214320`, `q = 1.25874` | `2.620×` wider for HS |
| Curvature flip $R_{\mathrm{phys}} = 0$ ($H_{\mathrm{crit}}, q_{\mathrm{crit}}$) | `H = 1.137459`, `q = 1.66656` | `H = 0.261167`, `q = 1.28765` | `4.355×` wider for HS |

---

## 3. Literature References

1. S. L. Woronowicz, *Differential calculus on compact matrix pseudogroups (quantum groups)*, Comm. Math. Phys. **122**, 125–170 (1989).
2. I. Heckenberger and K. Schmüdgen, *Levi-Civita connections on the quantum groups $\mathrm{SL}_q(N)$, $\mathrm{O}_q(N)$ and $\mathrm{Sp}_q(N)$*, Comm. Math. Phys. **185**, 177–196 (1997) [q-alg/9512001].
3. J. Bhowmick and S. Mukhopadhyay, *Covariant connections on bicovariant differential calculus*, J. Algebra **563**, 198–250 (2020) [arXiv:1912.04689].
4. S. Mukhopadhyay, *Levi-Civita connection for $\mathrm{SU}_q(2)$*, arXiv:2003.14196 (2020).
5. E. J. Beggs and S. Majid, *\*-Compatible connections in noncommutative Riemannian geometry*, J. Geom. Phys. **61**, 95–124 (2011) [arXiv:0904.0539].
6. E. J. Beggs and S. Majid, *Quantum Riemannian Geometry*, Grundlehren der mathematischen Wissenschaften **355**, Springer (2020).
7. Companion QOU audits: [`2026-12-23-n28-levi-civita-formalised.md`](2026-12-23-n28-levi-civita-formalised.md), [`2026-12-24-ntable-wave6-wave-b-n20-n12-n28-n34.md`](2026-12-24-ntable-wave6-wave-b-n20-n12-n28-n34.md).
