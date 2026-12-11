# M_tower F12e: is the slot statistic the Stokes / orientation choice, and does anything select it?

2026-12-01. Lead task F12e. Owner, relayed: *"I want you to prioritize chipping away at the the
polylog mass Tower 9 billion Stokes and derivation gaps. Fill in everything that you can"*.
Pre-registered in `computations/probes/mtower/f12e_preregistration.md`.

- Probe: `f12e_stokes_orientation_probe.py`. 9/9 PASS, mpmath at the proton q₀, 60 dps.
- Lean: `f12e_slot_statistics.lean`. lean-direct exit 0, standard axioms only, no sorry.
- Chart fugacities: the committed F11b/F11c outputs (branch claude/mtower-f11-consistency).
  No AME value is used anywhere.

Objects:
- p = q⁻², K_m = q^{−(2m+1)}.
- Exclusion product E(x) = ∏(1 + xK_m); the tower term is f = h·ln E.
- Bosonic product B(x) = ∏(1 − xK_m)⁻¹.
- θ(x) = Σ p^{n²/2}xⁿ.

## Q1: is S2 the same choice as the orientation / Stokes sector? REFUTED. They are two independent choices.

Exact relations, each checked to 10⁻⁵⁰:
- **E(x)·B(−x) = 1.** S2 is the fugacity sign flip x ↦ −x together with f ↦ −f. Lean
  `exclusion_mul_bosonic_neg`, finite form.
- **E(x)·E(1/x) = θ(x)/(p;p)_∞** (Jacobi triple product). The orientation x ↦ 1/x acts as
  f ↦ Θ − f, where Θ = h(ln θ − ln(p;p)_∞) is the Gaussian term F10f found.
- Combining the two: **B(−1/x)·θ(x) = (p;p)_∞·E(x).** Exclusion at x equals bosonic at
  −1/x, up to θ. This is the only exact map from "exclusion at 0" to "bosonic at ∞", and it
  needs the sign flip, which takes a positive fugacity off the positive half-line.

Modulo Θ, with F = ln E, the two maps are O: F(x) ↦ −F(x) and S2: F(x) ↦ −F(−x). They
generate Z₂ × Z₂ = {F(x), −F(x), −F(−x), F(−x)}. So they are independent, and neither is
the other.

A by-product: modulo Θ, the orientation is just the overall sign of f. This is the
particle–hole reading.

## Q2: does a derived principle select either choice?

**S2: DERIVED, conditional on one premise (P+).** The premise: the slot product must be
positive for every positive fugacity a word can produce.
- E is entire, and positive for all x ≥ 0 (Lean `exclusion_pos`).
- B has poles at x = q^{2m+1}. The first is q₀ = 1.10998, and B turns negative just past it
  (Lean `bosonic_factor_neg`), so ln B is not real there.
- So P+ forces exclusion, independent of any chart.

Evidence that the premise bites on the actual data:
- The chart's 24 fugacities run over [0.384, 22.6].
- Orientation r: 21 of 24 are at or above q, so bosonic fails.
- Orientation 1/r: only the 2 G-piece values cross q. On the p, n and bond.p/n pieces
  alone, 1/r̃ stays below q. So the chart data alone exclude bosonic + 1/r only through the
  G pieces, and P+ is what makes the selection chart-independent.

**Orientation: CHOSEN. None of the four candidate principles selects it.**
- (a) Positivity: E(x) and E(1/x) are both positive on x > 0, so it does not decide.
- (b) Markov positivity / the F12c Doob walk: that walk moves on the colour index, not the
  fugacity. No derived link from it to x vs 1/x is known, and none was found.
- (c) Stokes data: E(q²x) = (1 + qx)E(x) is a first-order (rank-1) equation (Lean
  `exclusion_qshift`, finite form). By Ramis–Sauloy–Zhang (library `arxiv-0903.0853v3`,
  theorem "schemadesmodules"), dim 𝓕 = Σ_{i<j} rᵢrⱼ(μⱼ−μᵢ), which is 0 for one slope.
  So there are no analytic Stokes moduli. The 0 and ∞ solutions are related by θ alone.
- (d) q-Borel resummation: at real q > 1 both the 0-solution E and the ∞-solution
  θ/((p;p)E(1/x)) converge, so there is no divergent series to resum and no direction to
  choose. (RSZ's q-Borel theory, and `aif-2009-59-1-347-0` on q-summation, concern q-Gevrey
  divergent series.)

The vacuum x = 1 is self-dual (F10f), so it selects nothing either.

## Q3: what this does to the gap list

- They do **not** merge into one choice (Q1).
- S2 can **close** if the owner adopts P+.
- The orientation stays **one open choice**. Its exact content is "the sign of f modulo Θ".
  The Stokes and q-Borel routes are now shown to be unable to fix it (scope (b): RSZ
  rank-1 dimension zero, plus convergence at |q| > 1).

## Not established

- The Jacobi triple product and the infinite products are not formalised in Lean; they are
  checked numerically and cited.
- P+ is a premise, not a theorem.
- Whether a word in the production set can produce a fugacity ≥ q in the 1/r orientation
  outside the G pieces depends on the presentation, and F10l shows R̂ is
  presentation-dependent.

---

# Part 2 — NON-ABELIAN Stokes (owner clarification: *"Non-abelian Stokes"*)

Pre-registered as H1–H5 in the addendum to `f12e_preregistration.md`, before any reading
or computation. Lean: `computations/probes/mtower/f12e_stokes_hecke_block.lean`
(lean-direct exit 0; `#print axioms` on the four key theorems gives `propext`,
`Classical.choice`, `Quot.sound` only; no sorry).

Ingested under the document-intake route (export.arxiv.org; `pdf-structure.py`,
`extract-candidates.py`, `l1-blocks.ts`, `gen-library-jsonld --entry`; each passes
`check:l1-complete`):
- `arxiv-2202.10298v2`: Toledano Laredo–Xu, *Stokes phenomena, Poisson–Lie groups and
  quantum groups*.
- `arxiv-math-0011062v2`: Boalch, *Stokes matrices and Poisson Lie groups*.
- `arxiv-math-0108152v4`: Boalch, *G-bundles, isomonodromy and quantum Weyl groups*.
- `arxiv-math-0205185v1`: Toledano Laredo, *Flat connections and quantum groups*
  (Kohno–Drinfeld).
- Already held: Ramis–Sauloy–Zhang `arxiv-0903.0853v3`.

## H2 (literature): CONFIRMED, cited and read

Toledano Laredo–Xu §1.2 and §4.2 (Theorem, p. 17).
- The two-point dynamical KZ connection d − (hΩ/z + ad μ⁽¹⁾)dz has an irregular singularity
  at ∞, with canonical solutions Υ± on the half-planes Im z ≷ 0.
- The regularised holonomies J± are twists that kill the KZ associator, and give
  quasitriangular Hopf algebras isomorphic to Drinfeld–Jimbo U_ℏg.
- The quantum Stokes matrices satisfy R± = e^{πιhΩ₀}·S∓⁻¹: **the R-matrix is the inverse
  quantum Stokes matrix of the opposite half-plane.**
- By (3.5), R₋ = R⁰_KZ·R₊²¹·(R⁰_KZ)⁻¹, and R₋ quantises r²¹.

Boalch (math/0108152, Introduction): the classical actions of quantum Weyl groups arise from
isomonodromy, via G-valued Stokes multipliers. Boalch (math/0011062): the Stokes-data Poisson
structure on G* carries a braid-group action. Toledano Laredo (math/0205185): Kohno–Drinfeld
says KZ monodromy = the quantum-group braiding.

## H1 (Stokes factorisation of our braid generator): the pre-registered rule PASSES, but its intended reading is REFUTED

On the weight-zero block of V⊗V the Hecke generator is Ř = [[0,1],[1,h]], h = q − q⁻¹. It
satisfies Ř² = hŘ + 1 (`hecke_rel`).
- It has the upper-first Stokes form Ř = U(1/h)·diag(−1/h, h)·L(1/h): Stokes multipliers
  1/h (`rhat_udl`).
- It has no lower-first form at all (`rhat_no_ldu`).
- Ř⁻¹ has only the lower-first form (`rinv_ldu`, `rinv_no_udl`).

So the pre-registered rule is met. **But the rule was too weak.** Flipping the sector
reverses the weight order, which is conjugation by the leg swap J. JŘJ also has the
lower-first form (`swapped_ldu`), and JŘJ ≠ Ř⁻¹ whenever 2h ≠ 0
(`sector_flip_ne_inverse`: their (0,0) entries are h and −h). This matches TL–Xu (3.5): the
two sectors give R₊ and R₋ ≅ R₊²¹, which have the same braiding spectrum {q, −q⁻¹}. The
inverse braiding has {q⁻¹, −q}.

**Verdict: "sector = R vs R⁻¹" is REFUTED.** The sector flip gives the leg-swapped
(opposite) R-matrix, not its inverse. What is true is `bar_eq_conj_inv`:
Ř(q⁻¹) = J·Ř⁻¹·J. So inversion = (bar involution q ↦ q⁻¹) ∘ (sector flip). The sector
choice is one datum and the bar involution is the other.

## H3 (does the tower's own system carry non-abelian Stokes data?): NONE for the objects checked; OPEN for two

Rule (RSZ, dim 𝓕 = Σ_{i<j} rᵢrⱼ(μⱼ−μᵢ)): a system with a single slope has no analytic
Stokes moduli.
- **E(x):** E(q²x) = (1+qx)E(x), rank 1, so none (Part 1; Lean `exclusion_qshift`).
- **The F12c Doob ladder / q-Chebyshev recursion [k+2] = [2][k+1] − [k]:** in z = q^k it is
  the constant-coefficient system Y(qz) = [[δ, −1],[1, 0]]·Y(z). That is Fuchsian (slope 0),
  with exponents q^{±1}. Single slope, so none. Its 0-to-∞ data is a connection matrix in
  Sauloy's regular-singular sense (library `aif-2000-50-4-1021-0`), not a Stokes matrix.
- **OPEN-with-route:**
  - The coloured J_k ladder of the pieces: needs each piece's q-holonomic recursion in q^k,
    to count its slopes.
  - F3c's colour-ladder transfer matrix (#10536): not read here.
  A Stokes structure needs ≥ 2 distinct slopes. The test is to compute the Newton polygon of
  each recursion.

## H4 (does the sector datum equal the scalar orientation f(r̃) ↔ f(1/r̃), or S2?): OPEN-with-route, with one constraint proved

- Part 1 showed that, modulo Θ, the scalar orientation acts as f ↦ −f.
- The sector flip preserves the braiding spectrum (it is J-conjugation).
- So any route from the sector flip to f ↦ −f has to go through a functional that is odd
  under J-conjugation. Traces and spectral functionals of Ř are J-invariant, so they cannot
  do it.
- Route: the TL–Xu μ-dependence (Prop 4.1(3), the Casimir-connection flow of S±) applied to
  a matrix system whose scalar reduction is E. No such system is in hand.
- S2 (x ↦ −x) has no counterpart in H1.

## H5 (non-commutative Stokes data as the missing NON-PAIRWISE binding): REFUTED as a new invariant mechanism, scope (a)

- The genuinely three-point object in this theory is the KZ associator Φ_KZ (from
  Ω₁₂/z + Ω₂₃/(z−1)). TL–Xu §1.2: the Stokes twist J± kills it.
- Drinfeld's theory says the same in general: the associator is twist-equivalent to the
  trivial one, giving a quasitriangular structure with Yang–Baxter.
- So the three-point Stokes content is a gauge (twist) artefact. What survives is the
  pairwise R-matrix, composed by Yang–Baxter. Non-commutativity of products of R's is
  already in the braid closure and the trace.
- Scope (a): this refutes the Stokes route as a *new* source of non-pairwise terms. It does
  not exclude non-pairwise terms in the mass functional itself. For example, ln of a trace
  of a product of three non-commuting factors has a nonzero connected three-body cumulant.
  That is the existing Ursell/Mayer object, not a Stokes one.

## Card

The orientation and S2 cards from Part 1 still stand. Part 2 needs no owner decision; it
removes one hypothesis ("sector = R vs R⁻¹") and records the exact relation:
inversion = bar ∘ sector flip.

---

# Part 3: the SIGN of the tower functional (S ≤ 0 vs D = −S ≥ 0)

Lead item (2026-12-01). F10k (#10550) defines S = Σ w_k (f(x_k) − f(1)) ≤ 0 with
x_k = 1/R̂_k ≤ 1, and D = −S. With bond-by-bond binding, D unbinds every nucleus and S binds
them. Question: is this sign the same datum as the orientation, S2, the Stokes sector, or
R vs R⁻¹? Probe: `f12e_sign_probe.py`, 5/5 PASS. Lean: `theta_diff_nonneg` and `rinv_hecke`,
sorry-free.

| datum | relation to the sign S ↔ D | verdict |
|---|---|---|
| **orientation** f(r̃) vs f(1/r̃) | Exact: g(1/x) = −g(x) + [Θ(x) − Θ(1)], with g = f − f(1). So S evaluated in the other orientation = **D + ΔΘ**, where ΔΘ = Σ w_k[Θ(x_k) − Θ(1)] ≥ 0 and is zero only when all x_k = 1 (Lean `theta_diff_nonneg`, truncated). | **SAME datum, modulo the Gaussian ΔΘ.** ΔΘ is not a sign; on the F11 chart its bond part is −0.85 (p) and −1.30 (n), so the r orientation unbinds more than D. |
| **S2** exclusion vs bosonic | Both are ≤ 0 on x ∈ (0,1]: bosonic g_B(x) = −f(−x) + f(−1), e.g. −1.2504 at x = 0.3 against exclusion −0.5429. | **NOT the sign.** S2 changes magnitude, not sign. |
| **Stokes sector** | Part 2: the sector flip is J-conjugation, and it keeps the braiding spectrum and h. | **NOT the sign.** |
| **R vs R⁻¹** | Ř⁻¹ satisfies X² = −hX + 1 (Lean `rinv_hecke`). So choosing R⁻¹ flips the sign of h, and h is the tower prefactor (f = h·ln E). | **Same sign at the prefactor only, OPEN-with-route.** The mirror (q ↦ q⁻¹) also changes E's levels K_m and the R̂_k, so it is not just the sign. Route: evaluate the tower on the mirror words with the q⁻¹ trace and compare with D. |

**Does any principle fix it?**
- **Markov / mass positivity** (masses ≥ 0) selects **D**, which then unbinds every nucleus.
  That is a conflict, not a resolution.
- **The Doob walk** has no link to the fugacity (Part 1).
- **The Stokes convention** cannot fix it, because the sector flip does not change h.

So the sign is ONE choice together with the orientation (modulo the Gaussian), and S2 and the
Stokes sector are separate. The only candidate selectors are the R vs R⁻¹ convention (open)
and mass positivity, and mass positivity picks the unbinding sign.
