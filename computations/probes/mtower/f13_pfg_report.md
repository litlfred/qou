# F13: polylog, pexp and formal group in one statement

Owner, 2026-11-30: "do we have polylog,pexp and formal group tightened togheter? leveraging where we can?"
Brief: `briefs/f13_polylog_pexp_formal_group.md`. Probe: `f13_pfg_probe.py` (output `f13_pfg_probe.out.txt`, mpmath at COMPUTE_DPS = 70, proton pin q₀, exact sympy over Q(q)). Lean: `f13_pfg.lean` (lean-direct, no sorry, axioms propext / Classical.choice / Quot.sound only).

Notation: h = q − q⁻¹, f(x) = h Σₘ ln(1 + x q^{−(2m+1)}) (the production `tower_term_li2q`), E(x) = ∏ₘ (1 + x q^{−(2m+1)}), so f = h ln E.

## The one statement (all pieces exact)

$$
E(x) \;=\; \prod_{m\ge 0}\bigl(1 + x\,q^{-1-2m}\bigr) \;=\; \sum_{n\ge 0} \frac{(x/h)^n}{[n]_{q^2}!},
\qquad
\frac{E(qx)}{E(x/q)} \;=\; 1 + x,
\qquad
f \;=\; h\ln E \;=\; \int_0^x \log_{\hat G_m}(t)\,\frac{d_q t}{t}.
$$

- The pexp E is the ordered product of the scalar one-strand framing transports (the abelian `hol(w)`).
- E is the corpus divided-power exponential at parameter q² of x/h. That makes it group-like for the braided additive formal group: e(U+V) = e(U)e(V) when VU = q²UV.
- Its symmetric q-log-derivative is the Ĝ_m coordinate 1 + x.
- f is the unique symmetric-Jackson primitive of the Ĝ_m logarithm ln(1+t).

So the bridge from the additive formal group (the pexp side) to the multiplicative one (the polylog side) is the q-shift.

## Table

| # | Hypothesis | Verdict | Key statement | Where |
|---|---|---|---|---|
| H1 | f is the symmetric Jackson primitive of log_Ĝm | **closed-Lean** | `towerSum_eq_symJackson`; `jackson_primitive_unique`: F continuous at 0, F(0)=0, F(qx)−F(x/q)=h ln(1+x) ⇒ F = f on x>0. With corpus `SuqHaar.towerSum_symm_qdiff`, f is THE primitive. `gm_log_hom`: ln(1+t) is the Ĝm logarithm. Coefficients (−1)^{n+1}/(n[n]_sym), exact n ≤ 12. Residual at q₀ ≤ 1e−65. | `f13_pfg.lean` |
| H2 | E is a pexp, the def's `hol(w)` | **exact, closed-Lean (scalar case)** | g_m = (1 + x q^{−1−2m})η, where q^{−1−2m} is the one-strand framing factor q^{−n−2w} at n=1, w=m (F3f R1). `pexp_concat` is hol(w₁++w₂) = hol(w₁)·hol(w₂) (mirror of corpus `qPochProd_add`). `towerSum_tendsto_log_pexp`: h ln E_N → f. Scope: an abelian, scalar instance and a limit of finite words. The non-abelian part of `hol` is not used. | `f13_pfg.lean` |
| H3 | E = exp_q of the divided-power family | **exact (+Lean finite Rothe)** | `rothe`: ∏_{k<N}(1+Q^k z) = Σ Q^{C(n,2)}[N n]_Q zⁿ with the corpus `qBinom`. The N→∞ coefficient at Q=q⁻², z=x/q is 1/(hⁿ[n]_{q²}!), exact n ≤ 12. This equals q^{−C(n,2)}/(hⁿ[n]_sym!), the Lusztig E^{(n)} with the R-matrix twist. Numeric \|E − e_{q²}(x/h)\|/E ≤ 2e−70. Braided law e(U+V) = e(U)e(V) holds exactly to degree 8; e(V)e(U) fails (order matters). This is corpus `q_divided_power_braided_binomial` at q². | probe; `f13_pfg.lean` |
| H3′ | f is the logarithm of a "q-deformed Ĝm" | **refuted-(a) as stated; resolved positively below** | The formal group of f has coefficient of xy equal to q/(q²+1) = 1/[2]_sym (tends to 1/2; Ĝm has 1) and coefficient of x²y equal to −q⁴/((q²+1)²(q⁴+q²+1)) (tends to −1/12). It deforms the group with logarithm −Li₂(−x), not Ĝm. Ĝm enters as the integrand (H1) and as the q-shift ratio E(qx)/E(x/q) = 1+x, not as the group of f. Scope (a): within this f. | probe |
| H4 | Leverage | **map** | Cited, not re-proved: `SuqHaar.towerSum_symm_qdiff`, `verma_qdim_hasSum`, `symm_coeff_forced`; F11 `symJackson_unique`; `QCalculus/MathlibExt/QuantumDilogarithm.qPochProd_add`; `MathlibExt/HasseSchmidtAndQDividedPowerRMatrix.{qBinom, qFact, QDividedPowerFamily, q_divided_power_braided_binomial}`; `QOU/LiftingDescent/MultiplicativeFormalGroup.multiplicative`. `qBinom` is mirrored verbatim because its module has no olean in the shared cache. Once it does, `rothe` can import it and move next to it. | — |

## H3′ resolved (owner "resolve", 2026-11-30)

The formal group of f, F_f(x,y) = f⁻¹(f(x) + f(y)), is **Ĝ_m in the pexp coordinate**:

$$ E(F_f(x,y)) = E(x)\,E(y), \qquad F_f = \varphi^{*}\hat G_m,\quad \varphi = E - 1 = e_{q^2}(x/h) - 1 = x/h + \dots, \qquad f = h\,\log_{\hat G_m}(\varphi). $$

- **Lean** (`f13_pfg.lean`):
  - `fgl_iff_pexp_mul`: f z = f x + f y ⇔ E∞ z = E∞ x · E∞ y.
  - `pexp_mul_iff_gm`: that is the Ĝ_m law in φ = E∞ − 1.
  - `pexp_tendsto_pexpInf`: E∞ is the limit of the finite pexps.
  - `towerSum_strictMonoOn`: F_f(x,y) is unique on [0, ∞).
- **Exact coefficients to total degree 6** (`f13b_fgl_probe.out.txt`; method controlled by recovering x + y + xy from ln(1+t)):
  - every c_ij is bar-invariant (q ↔ 1/q);
  - c11 = 1/[2], c21 = −1/([2]²[3]), c31 = 2/([2]²[3][4]) (symmetric quantum integers);
  - every q → 1 limit equals the formal group with logarithm −Li₂(−x) (1/2, −1/12, 1/24, 1/48, −19/720, …).
- **Numeric check at q₀:** E(F₆(x,y))/(E(x)E(y)) − 1 = 5.7e−14 at (0.01, 0.02) and 5.4e−20 at (0.001, 0.003), consistent with the degree-7 truncation.
- **Braided reading:** E sends the braided sum U + V (VU = q²UV) to E(U)E(V), and it sends F_f to the product in commuting variables. F_f is not the braided sum itself (c11 ≠ 0). Both are pullbacks of Ĝ_m along the same E. So "not Ĝ_m" is only a statement about the coordinate: over Q(q) the pexp is the isomorphism F_f ≅ Ĝ_m.

## Proposed (to the lead, for a card): one remark

"Polylog as Jackson primitive of the Ĝ_m logarithm along the pexp tower" stating the display above. It would link to:

- `def:mass-identity` (`hol`), the divided-power exp-log theorem and the divided-power / q-exponential tangent dictionary;
- `lean.ref`: `towerSum_symm_qdiff`, `qPochProd_add` and `q_divided_power_braided_binomial`, plus the new `jackson_primitive_unique`, `rothe` and `towerSum_tendsto_log_pexp` once they are moved into `QOU/MassTheory/MTower/`.

Derived only; no fitting.
