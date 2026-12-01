# F6 / F6b: a Markov-invariant M_tower slot sum (epic qou-mtwr, PR #10489)

Date 2026-11-30. Branch `claude/mtower-f6_markov_invariant_rk`. Owner rulings are quoted verbatim
in `docs/coordination/owner-rulings.md` (recorded by the swarm lead).

## Result

The M_tower slot sum the owner adopted is the **colour tower on the ribbon chart, 1/r orientation**:

$$
M(x) = \sum_{k \ge 1} f\!\left(\frac{1}{r_k}\right), \qquad r_k = \frac{J^{fr}_k(x)}{J^{fr}_{k-1}(x)}, \qquad f = -\mathrm{Li}_2^q(-\,\cdot),
$$

where $J^{fr}_k = [2]^{kn} W_k$ is the blackboard-framed spin-$k/2$ quantum trace of the closure at
convention D, applied to the sign-weighted lift of the nucleon word. It is invariant under
conjugation and under framed Markov moves ($x\sigma_n^{\pm1}$ together with the twist
$\theta_k^{\mp1}$, $\theta_k = q^{k(k+1)}$). It sees the bond type, and the sum converges, so no
stopping rule is needed.

| B/A at K = 6 (dimensionless, ribbon raw, 1/r, f) | ²H | ⁴He | ¹²C |
|---|---|---|---|
| this form | 0.4826 | 0.5600 | 0.5669 |
| experiment (MeV) | 1.112 | 7.074 | 7.680 |

The form binds for every nucleus, with no tuning, and gets the ordering right. At the Q_β(n) scale (0.78233 MeV, the CAL-2 proxy; label corrected 2026-11-30) it is
5–15 times too small for ⁴He and ¹²C. Diagnostic only.

## Steps and verdicts

| item | verdict | statement | where |
|---|---|---|---|
| Markov move on the R-list | exact | Under $x \mapsto x\,l_n$, $R_1..R_n$ are unchanged and one universal $R_{n+1}$ is appended. For $\sigma^{\pm1}$ this is $[4]q^{\mp3}$, and $R_+ = m_e$. | `f6_markov_invariant_rk_probe.out.txt`; Lean `QOU/MassTheory/MTower/MarkovRatio.lean` |
| F6 (c) $\sum_k[D(R_k/[4]) - D(q^3)]$ | exact under S±; adopted as an alternative | Exact under S±, but **not** under conjugation (the proton's value spreads by 0.104 across its 11 cut points). | same |
| spectral class functions $\tau(F(x))$ | refuted-(a) | Exact under conjugation, but they fail S±, because $\tau((x\sigma)^2)/\tau(x^2)$ is not universal. On $H_n$ only the linear $\tau$ is both Markov- and conjugation-invariant. | `f6b_spectral_slot_probe.out.txt` |
| Casimir / regular trace | refuted (recomputed, not cited) | $\mathrm{Tr}_{reg}(x\sigma)/\mathrm{Tr}_{reg}(x)$ is not constant. | same |
| coloured traces $\hat J_k$ | exact | Exact under conjugation and S±. Colour (1,1) is trivial at convention D, which is therefore the SU(2)$_q$ point. Framing is $[2]^k$, $q^{-k(k+1)}$. The engine matches the Hecke trace (k = 1) and the cabled Hecke trace (k = 2). | `f6b_colored_trace_probe`, `f6b_colour_tower_probe` |
| single-crossing bonds, link chart | refuted-(b) | A bond is a connected sum, and a flype turns σ into σ⁻¹. **No link invariant sees the bond sign.** | `f6b_colour_tower_probe.out.txt` |
| ribbon chart bond lemma | exact; Lean at k = 1 | $J^{fr}(X\,l\,Y) = J^{fr}(X)J^{fr}(Y)\,\beta_k/[k+1]$ with $\beta_k = a\theta_k + b/\theta_k$. Checked to 1e-69 for k ≤ 2. Lean: `ribbon_bond_colour_one`. | `f6b_framed_mass_probe.out.txt`; `QOU/MassTheory/MTower/RibbonBond.lean` |
| growth | exact | The maximum q-degree is $\delta_p = 4k(k+1)$ and $\delta_n = 6k(k+1)$: framing-type growth. | `f6b_growth_probe.out.txt` |
| orientation | exact (numerical) | The r orientation diverges in every chart. 1/r with f converges in every chart, already stable at K = 6. | `f6b_tower_variants_probe_K6.out.txt` |
| ladder reading | closed-Lean | A three-term recurrence gives a continued-fraction ratio, which is one Kron (star–mesh) rung. The Jones–Wenzl recurrence is a passive ladder with fixed point q. | `MathlibExt/Electrical/LadderContinuedFraction.lean`; `rem:colour-tower-ladder` |

## What changed in the conventions

* Ruling (ii), plain S± invariance, is amended **for the ribbon chart** to framed Markov moves. The
  writhe is physical, as it already is in the corpus reading of the electron's "3".
* The nucleon letters are lifted to the braid group algebra by their sign weights
  (`mass_at_3A_proper.py:605-608`, re-derived here).

## Open

* The recurrence in the colour $k$ for the nucleon towers, and whether it is of $q$-Askey type
  (little $q$-Jacobi, $q$-Bessel). This needs symbolic $J_k(q)$. The nucleon lift terms are 2-component,
  ~11-crossing 3-braid closures with the Borromean core, not torus or twist links
  (`f6b_link_id_probe.out.txt`).
* The ribbon bond lemma for k ≥ 2 in Lean (it needs the coloured, cabled trace).
* The scale gap for ⁴He and ¹²C.
