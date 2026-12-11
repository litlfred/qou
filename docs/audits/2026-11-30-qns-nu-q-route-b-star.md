# ν_q route B*: the Hecke crossing as a stochastic tick (bean `qou-jvlg`)

2026-11-30. Research child of the ν_q lead (`qou-0nqs`, kept **open** by the owner).
Builds on the options memo `docs/audits/2026-11-30-qns-nu-q-derivation-options.md`
(PR #10495), §3 Option B / B* / B′, probe C8. Does not redo it.

Owner, verbatim, 2026-11-30: *"explain... that is what is missing. " quantum-pressure
coefficient." we have no formula/explanation for this.... maybe we do w/ q-PV=nRT?"* and
*"q-PV = NT kinetic route -- lets figure that out. need something more inntrisic"*.

This memo changes no paper content. The ν_q statement is untouched.

- Exact probe: [`computations/qns_nu_q_route_b_star_probe.py`](../../computations/qns_nu_q_route_b_star_probe.py)
  (sympy, symbolic, no float; checks K1–K11, all PASS).
- Lean: [`QOU/FluidDynamics/HeckeStochasticTick.lean`](../../folio/quantum-observable-universe/lean/QOU/FluidDynamics/HeckeStochasticTick.lean)
  (compiles with `lake env lean`, 0 `sorry`, no axioms): braid relation for σ = q·T in
  the 1- and 2-particle sectors of three sites, the quadratic relation of the bond block,
  `det T = −q⁻² < 0`, and the exact gaps below.

## 0. Headline

1. **The ½ is explained; the exact value ℏ_q/2 is not reproduced.** Read the
   corpus's own stochastic crossing (`prop:hecke-markov-transition`: stay with
   p₊ = q²/(q²+1), swap with p₋ = 1/(q²+1)) as a lattice process. Its
   dimensionless transport number g(q) (D = (δx²/δt)·g) equals **½ at q = 1 for every
   clock tried**. That ½ is the **fair coin** p₋(1) = ½. At q ≠ 1 every clock gives a
   **different value** from ½ and from 1/(2q) (K7). Scope (a): these six
   constructions, alone, do not give ℏ_q/2 exactly. This is not a claim that no
   construction does.
2. **τ = δt is not forced.** In the lattice-BGK reading, the relaxation factor is the
   crossing's non-trivial eigenvalue, so τ is **determined**, not chosen:
   τ/δt = q[2]_q/2 for the corpus K (R1) and q/[2]_q for σ/q (R2) (K6). τ = δt holds
   only for R1 and only at q = 1. Scope: this is exact *given* the identification of the
   crossing with a BGK collision. That identification is itself a modelling choice.
3. **q-PV = NT fixes the mass once a chart is fixed, and nothing more.** c_s² = P/ρ = T_q/m
   with c_s = δx/δt gives **m = T_q δt²/δx²** and ν = (T_q δt/m)·g(q) (K11). In the chart
   δx = δt = 1 this gives m = ℏ_q. That is the mass of the corpus q-Schrödinger equation
   (`rem:schrodinger-jet-coaction`; options memo §0.1). The kinetic route therefore sides with
   m = ℏ_q **in that chart**. It does not settle route M, because the chart is not forced.
4. **Two corpus inverse temperatures are reciprocal to leading order.** Local detailed
   balance of the crossing forces βΔE = 2 ln q (K10). `prop:beta-eq-ln-q-dictionary`
   has β = ln q, so ΔE = 2: the channel gap between eigenvalues q and −q⁻¹ in log units.
   `def:quantum-temperature` has β_q = t_P = 1/ℏ_q, so ΔE = 2ℏ_q ln q, and no corpus energy
   matches that. Their product is ln q · t_P = 1 + ℏ_q/2 + O(ℏ_q²). They are **near-reciprocal,
   not equal**. This is flagged for the owner below (§5, O3).

## 1. Corpus-grep for this memo's surfaces (path 2, `folio/`; other paths as in the options memo §1)

| searched | found |
|---|---|
| `relaxation time`, `over-relax`, `exclusion process`, `ASEP` | `rem:hecke-markov-interpretation` only: "Each Markov step evaluates one Hecke crossing … a single Planck step"; "In the continuous limit, the Markov chain becomes the ASEP … Mallows measure … q raised to its inversion number". No relaxation time and no transport coefficient. |
| stochastic crossing | `prop:hecke-markov-transition` (ii): K_i = p₊ id + p₋ s_i, row- and doubly-stochastic; its proof says K_i targets the **uniform** law, not Mallows. |
| `\ln q` as inverse temperature | `prop:beta-eq-ln-q-dictionary` (β = ln q). `tanh(ln q) = (q²−1)/(q²+1)` as crossing asymmetry in `prop:coulomb-strong-ratio-q-rational` and the Coulomb/strong blocks. |
| `def:qns-unit-layers` | algebraic layer ν_q = (q−1)/(2q); physical layer (X, T) = (c_q x, c_q t), ν_phys = 1/(2q). |

Scope (a): nothing in these surfaces fixes a clock, a relaxation time or a transport
coefficient for the crossing chain.

## 2. Two stochastic readings of one crossing

| | R1: corpus K (`prop:hecke-markov-transition`) | R2: σ/q in the exclusion rep (options memo B*) |
|---|---|---|
| bond update | swap 10↔01 with p₋ = 1/(q²+1), both ways | 10→01 with prob 1; 01→10 with prob q⁻² |
| non-trivial eigenvalue λ | p₊ − p₋ = tanh(ln q) ≥ 0 | −q⁻² < 0 |
| braid relation on 3 sites | **fails**: defect p₊²p₋(s₁ − s₂) ≠ 0 (K2) | **holds** (K1; Lean `sigma1_braid_one/two`) |
| continuous-time embeddable | yes (det > 0 for q > 1) | **no**: det = −q⁻² < 0 (Kingman's 2×2 criterion; Lean `bond_det_neg`) |
| drift | 0 (pure diffusion; no Burgers term) | 1 − q⁻² (ASEP → Burgers) |

R2 is the representation-faithful reading. R1 is the one already in the corpus.
R2 is an intrinsically discrete tick: no continuous time reproduces it.

## 3. Transport numbers (lone particle, D = (δx²/δt)·g; K3–K6)

| reading | clock | g(q) | g(1) | drift |
|---|---|---|---|---|
| R1 | Poisson (random-sequential) | 1/(q²+1) = q⁻¹/[2]_q | ½ | 0 |
| R1 | brickwork (even, then odd bonds) | 1/(2q²) per half-step | ½ | 0 |
| R1 | BGK collision, D1Q2 | q²/2 (τ/δt = q[2]_q/2) | ½ | 0 |
| R2 | Poisson | (1+q⁻²)/2 = [2]_q/(2q) | 1 | 1 − q⁻² |
| R2 | brickwork | **0**: ballistic, since the certain right hop makes the left-of-bond phase absorbing | 0 | 1 |
| R2 | BGK collision, D1Q2 | (q²−1)/(2(q²+1)) = tanh(ln q)/2 (τ/δt = q/[2]_q) | 0 | — |

General brickwork formula, exact (K3): v = (p−r)/(2−p−r), D = 2(1−p)(1−r)(p+r)/(2−p−r)³
per half-step. D1Q2 BGK, exact small-k cumulant (K6): D = (δx²/δt)(1/ω − ½), ω = 1 − λ.
In the discrete-time Green–Kubo sum the −½ is the halved n = 0 term.

**The two closest misses are mirror images** (K8; Lean `gap_bgk_R2`, `gap_poisson_R1`, `gap_ne_zero`):

- tanh(ln q)/2 − ℏ_q/2 = (q−1)²/(2q(q²+1)): R2-BGK agrees with ℏ_q/2 **through first order** in q−1.
- 1/(q²+1) − 1/(2q) = −(q−1)²/(2q(q²+1)): R1-Poisson agrees with ν_phys = 1/(2q) **through first order**.

Each is a **different value** at second order, and the gap is non-zero for every q ≠ 1. Which target
applies depends on the layer the unit lattice sits in (§4). No chart was chosen to shrink a gap.

## 4. Answers to the brief

**Is τ = δt forced (tick-rate definition, d_q² ≠ 0, Reeb step)?** No. The corpus grep
finds no relaxation time (scope (a)). If the crossing is the collision, then τ is fixed by
its eigenvalue, and τ ≠ δt for q ≠ 1 in both readings (K6). This is exact given the
identification. "Temperature is the Reeb tick rate" fixes T_q δt = ℏ_q at δt = 1. It
does not fix τ.

**Which chart is δt = 1 in?** The corpus says one crossing is one Planck step
(`rem:hecke-markov-interpretation`). In the algebraic layer that is δt = t_P = 1/ℏ_q.
With δx = 1 there, K11 gives m = 1/ℏ_q and ν = ℏ_q·g(q), which is ν_q-sized: ℏ_q/2 at
leading order for every R1 clock. With δx = δt = 1 instead, m = ℏ_q and ν = g(q), which is
ν_phys-sized: ½ at leading order. **The corpus does not say which layer the crossing lattice
sits in.** Both are reported. Neither is chosen.

| chart (δx, δt) | m from q-PV = NT | ν | R1 at leading order | matches |
|---|---|---|---|---|
| (1, 1) | ℏ_q | g(q) | ½ | ν_phys = 1/(2q) at q → 1; Nelson ℏ_q/(2m) = ½ |
| (1, t_P) | 1/ℏ_q | ℏ_q g(q) | ℏ_q/2 | ν_q = ℏ_q/2 at leading order |

**Chapman–Enskog on a q-geometric lattice (x → q^{±1}x): does the ½ survive?** Yes. The
generator is cosh(ln q·θ) − 1 = (ln q)²θ²/2 + O((ln q)⁴), with θ = x d/dx (K9). The Taylor ½
survives and no 1/[2]_q appears from the geometry. Where a 1/[2]_q does appear is the coin:
R1-Poisson gives g = q⁻¹/[2]_q against ν_phys = q⁻¹/2. That is the replacement ½ → 1/[2]_q the
brief asked about. Its source is p₋ = q⁻¹/[2]_q, not the lattice geometry.

**d-dependence (B′).** With a Poisson clock of rate 1 per bond, D per axis is g(q) in every
d. With one crossing per particle per tick shared over d axes, D = g(q)/d. That is B′'s 1/(2d)
for R1 at q = 1. This is by inspection of the clock normalisation, not a separate probe check.

**Local detailed balance and q-PV = NT.** The ratio p/r = q² (R2), and the channel ratio
p₊/p₋ = q² (R1), force βΔE = 2 ln q. Which β is meant is the O3 convention question.
c_s² = T_q/m is where q-PV = NT enters: it fixes m in a given chart (K11).

**Item (iv), 1-D density to a vector velocity.** Not done. The natural carrier is the
multi-species (higher-rank Hecke, U_q(gl_N)) stochastic R-matrix models (Kuniba–Maruyama–Okado
and others; records only, not read). Scope (a): open.

## 5. Owner-gated observations (no edits made)

- **O1.** `prop:hecke-markov-transition`'s K_i = p₊ + p₋ s_i is **not a braid-group
  representation**: its three-site braid defect is p₊²p₋(s₁ − s₂) ≠ 0 (K2). Its proof
  says K_i targets the uniform law. `rem:hecke-markov-interpretation` says the continuous
  limit is ASEP with the Mallows measure. Those are R2-type statements, not R1.
- **O2.** q vs q². `rem:hecke-markov-interpretation` weights a permutation by q^{inv}.
  R2 with p/r = q² has stationary weight q^{2·inv}. This belongs to the convention-auditor's
  Markov-parameter C/D register.
- **O3.** Two corpus inverse temperatures: β_q = 1/ℏ_q (`def:quantum-temperature`) and
  β = ln q (`prop:beta-eq-ln-q-dictionary`). Their product is 1 + ℏ_q/2 + O(ℏ_q²).

## 6. Sources (records only; arxiv.org is blocked in this session, nothing ingested)

Alcaraz–Rittenberg, *Phys. Lett. B* 314 (1993) (Hecke ↔ exclusion processes).
Gärtner, *Stoch. Proc. Appl.* 27 (1988), and De Masi–Presutti–Scacciatelli, *Ann. IHP* 25 (1989)
(weakly asymmetric exclusion → viscous Burgers). Kingman, *Z. Wahrsch.* 1 (1962)
(embedding of 2×2 stochastic matrices). Lattice Boltzmann ν = c_s²(τ − ½)δt: see the
options memo, L5. None of these was read in full here. Bean `qou-a9s4` carries the ingestion.

## 7. The (q−1)² hunt: pre-registration (owner "do all", 2026-11-30 12:46Z)

Written **before** any candidate below was evaluated, at 2026-11-30 ~12:55Z.
**Disclosure:** one coincidence was noticed before registration. The R1 brickwork value
1/(2q²) times q equals 1/(2q). P1 is registered so that this is tested in the open, not hidden.

Targets, fixed in advance: the two gaps of §3. (A) R2-BGK tanh(ln q)/2 against ℏ_q/2.
(B) R1-Poisson 1/(q²+1) against 1/(2q). Plus the requirement that every R1 value
equals ½ at q = 1 (algebraic chart (1, t_P)).

Candidates: only corpus-given factors, each with its value set by the corpus and not by the target.

- **P1. Chart conversion factors.** The ratio t_P/c_q = q (`def:quantum-temperature`,
  `def:qns-unit-layers`) and its inverse, applied to all six g. A hit counts only if a
  corpus chart (δx, δt), algebraic or physical, realises the factor.
- **P2. Boundary anomaly of q-PV = NT.** P V = N T(1 + a), a = ℏ_q²⟨𝔖⟩/[2]_q
  (`prop:quantum-ideal-gas-law`, stated as expected, not proved). It enters ν only when m
  and δt are fixed from outside (route M). Report the ⟨𝔖⟩ that each gap would need, and
  whether the corpus supplies that value. A required value is **not** a derivation.
- **P3. Half-step vs full tick.** In the brickwork, one tick is two crossings, so
  g_tick = 2g_half. This is the only structural integer factor.

Success criterion, registered now: an exact identity with no free number. Anything else
is reported as scope (a).

## 8. The (q−1)² hunt: results (probe K12–K14, all PASS)

- **P1 (chart factors): no hit.** The six g were tested in the four corpus charts:
  algebraic (1, 1) and (1, t_P); physical (c_q, c_q) and (c_q, c_q t_P). Each was compared
  with its own layer's target. **No pair is equal.** The coincidence noticed before
  registration, q·1/(2q²) = 1/(2q), would need δx²/δt = q. No corpus chart has that.
  Scope (a).
- **P2 (boundary anomaly): no derivation.** If ν scales by (1 + a), gap A needs
  ⟨𝔖⟩ = −coth(ln q) = −(q²+1)/(q²−1). That is ≈ −1/ℏ_q, which makes the "ℏ_q²
  anomaly" first order: the wrong order. Gap B needs ⟨𝔖⟩ = (q²+1)/2 → 1, which is the right
  order. **The corpus supplies no value of ⟨𝔖⟩**, and the anomaly form itself is stated as
  expected, not proved. So (q²+1)/2 is recorded as a *testable requirement*: if
  ⟨𝔖⟩ is ever derived and equals (q²+1)/2, route B* (R1, Poisson clock) gives ν_phys exactly.
  It is not a result. Scope (a).
- **P3 (half-step vs tick): no free factor.** Variance and time both double, so D per
  unit time is unchanged.

**Hunt outcome:** scope (a) negative for every pre-registered candidate. No content changed. The
one live lead is the ⟨𝔖⟩ = (q²+1)/2 requirement on the unproved anomaly term of
`prop:quantum-ideal-gas-law`.

## 9. The mass, as B* decides it (owner: "Let B* decide"; probe K15)

Route B* gives two independent definitions of the mass. Neither is picked by hand.

1. **From q-PV = NT:** c_s² = T_q/m with c_s = δx/δt, so m_PV = T_q δt²/δx².
2. **From Nelson matching:** set ν = (δx²/δt)·g equal to D = ℏ_q/(2m), so m_N = ℏ_q δt/(2δx² g).

**Requiring m_PV = m_N forces δt = 1/(2g) and m = ℏ_q/(4g²δx²)** (T_q = ℏ_q). With the
lattice spacing δx = 1, the three R1 clocks give:

| R1 clock | m | at q → 1 |
|---|---|---|
| Poisson | ℏ_q(q²+1)²/4 | ℏ_q |
| brickwork | ℏ_q q⁴ | ℏ_q |
| BGK | ℏ_q/q⁴ | ℏ_q |

**B*'s answer is m = ℏ_q at leading order, matching `rem:schrodinger-jet-coaction`**
(ℏ_q[n]_q with n = 1). It is not exact: none of the three equals ℏ_q, 1 or 1/ℏ_q identically.
The self-consistent δt comes out as 1/(2g) → 1 at q = 1. That is the chart (1, 1) of §4, now
derived rather than chosen.

**Warning and anti-fit audit (owner: "it m=1 is result---- warn me").** m = 1 appears in
exactly one branch. Nelson matching *alone*, in the chart (1, t_P), gives m_N = 1/(2g) → 1.
In that same chart the q-PV = NT mass is m_PV = 1/ℏ_q ≠ 1, so this branch is
**internally inconsistent**, and B* does not imply m = 1. The choices that led to each value:

| choice | forced? | could it have been tuned to reach ℏ_q/2 or m = 1? |
|---|---|---|
| T_q = ℏ_q | corpus (`def:quantum-temperature`) | no |
| c_s = δx/δt (D1Q2 or nearest-neighbour lattice) | lattice structure | no |
| δt | forced by consistency, = 1/(2g) | no; m = 1 needs the (1, t_P) chart, which consistency rejects |
| **δx = 1** | **not forced** | **yes in principle**: m ∝ 1/δx², so δx = ℏ_q^{1/2}/(2g) would give m = 1. It was *not* chosen for that; δx = 1 is the unit spacing of the crossing lattice. |
| clock (Poisson / brickwork / BGK) | not forced | changes only the O(q−1) factor, not the leading m |
| reading R1 vs R2 | R2 gives g(1) ∈ {1, 0, 0} | R2 Poisson gives m → ℏ_q/4. R2's other clocks give g(1) = 0 and no finite m. |

**Open:** the lattice spacing δx is the one remaining unforced input. Until the corpus fixes
δx, B* fixes m only up to the factor 1/δx².

## 10. Carrier (2): d-dimensional lattice and electrical carrier (owner: "2 3 --- see recent work on networks and resistance and graphs")

Split: this session does (2). Child `session_01EucfRn1kiBwRDhYd5QQjgD` does (3), the surface-braid / affine-Hecke carrier.

### 10.1 Pre-registration (written before evaluation, 2026-11-30 ~13:40Z)

- **E1, loop-value sign.** Corpus: e_i := q − σ_i with δ = +[2]_q (found by grep; see 10.2). Claim to test:
  the uniform crossing 1 + a·e has a = −q⁻¹ (σ) and a = −q (σ⁻¹). These are the roots of
  1 + δa + a² at δ = +[2]_q.
- **E2, positivity.** In the exclusion representation e = qU (U the bond generator). Claim to test:
  1 + a·e is stochastic iff a ∈ [−q⁻¹, 0]. Then σ is admissible and σ⁻¹ is not, for q > 1.
- **E3, homogeneous ℤ^d carrier.** Crossings act on every axis bond. Claim to test: the
  diffusion matrix is g·(δx²/δt)·I_d, isotropic, with the same g as in 1-D.
- **E4, momentum by label transport.** Give each particle a velocity label, R1 stirring,
  Poisson clock. Claim to test: the one-point function of the momentum density j = Σ_x v(η_x)
  obeys exactly ∂_t j = p₋ Δ_lattice j. That is, ν = D (Schmidt number 1), acting on j = ρu.
- **Success criterion:** exact identities only. No parameter is to be chosen to reach ℏ_q/2.
  The mass rule and the m = 1 warning apply.

### 10.2 Results (probe K16–K19, all PASS)

- **E1, sign settled.** The corpus fixes e_i := q − σ_i, with e_i² = [2]_q e_i, so δ = **+[2]_q**.
  The block is the Jones–Markov/TL factorisation in the braids chapter: "the Temperley–Lieb
  generator is e_i := q − σ_i … δ = [2]_q". Then σ = q(1 − q⁻¹e) and σ⁻¹ = q⁻¹(1 − q e). The uniform-crossing parameters are
  a = −q⁻¹ for σ and a = −q for σ⁻¹, the two roots of 1 + [2]_q a + a² (K16). The ν_q lead's "positive
  conductance {q, q⁻¹} at δ = −[2]_q" is the same statement under e ↦ −e. The negative a in the
  corpus sign is a **positive** rate: e = qU with U the bond generator, so 1 + a e = 1 − (−aq)U.
  *Resolved flag:* `MathlibExt/Electrical/NonabelianKron.lean` cites an "owner's sign convention
  e′ = −e". The owner confirmed it on 2026-11-30 (card answer "Yes, record it"), and it is
  recorded in owner-rulings.md on PR #10506. In that convention, the electrical parameter of σ
  is a′ = +q⁻¹ and of σ⁻¹ is a′ = +q.
- **E2, positivity picks the crossing.** 1 + a e is stochastic iff a ∈ [−q⁻¹, 0] (K17). σ sits on the
  boundary (its hop is certain). σ⁻¹ has stay probability 1 − q² < 0, so it is **not** a Markov tick
  for q > 1. A stochastic carrier uses σ only. The Keller–Dykhne σ_eff = √(q·q⁻¹) = 1 for a
  self-dual σ/σ⁻¹ mixture is therefore an electrical statement with no stochastic reading
  (literature record only; not computed here). Scope (a).
- **E3, ℤ^d carrier.** The diffusion matrix is g·(δx²/δt)·I_d, isotropic, with the 1-D g
  (K18, R1 Poisson, d = 3). There is no new transport number. The 1/(2d) of B′ appears only if
  one crossing per particle per tick is shared over the axes (§4).
- **E4, this does act on u.** Give the particles velocity labels and let the crossing stir
  site contents (R1). Then the momentum density obeys **∂_t⟨j⟩ = p₋ Δ⟨j⟩ exactly** (K19, all
  81 configurations of a 4-ring with labels {0, ±1}). So ν = D, Schmidt number 1. This is the
  gas-kinetic mechanism (molecules carry momentum between layers) in exact form. It acts on
  **j = ρu**, the current, and not only on the osmotic part of w. That differs from the child's
  multispecies result (D on ρ, so w) because here the species label *is* the velocity.
  **Limit, scope (a):** labels do not bias motion (no streaming), so this carrier has no
  advection or pressure term. It supplies the viscous term only.
- **Value and mass.** ν = (δx²/δt)·g with the same g(q) as §3. g(1) = ½ again (fair coin),
  and there is no exact ℏ_q/2. The mass is as in §9 (K15): m → ℏ_q at leading order. **m = 1 is
  not implied**, and no chart or mass of 1 was used.

**Carrier (2) outcome:** a d-dimensional carrier exists, and in its label-transport form its
viscosity acts on u, with ν = D exactly. The number it gives is the 1-D transport number. It
adds no new q-dependence and does not close the (q−1)² gap.

## 11. Carrier S4: braids in a punctured plane (owner: "Test punctured plane", 2026-11-30)

Routed to this session; it overlaps carrier (2). Carrier (3)'s closed-surface result S2
(q forced to 1) is on PR #10501. This section is the punctured case, where q stays free.

### 11.1 Pre-registration (written before evaluation, 2026-11-30 ~13:55Z)

Group: the braid group of the plane with m punctures, B_n(ℂ∖{m points}). Presentation
(record only, used as a hypothesis, not read here: Lambropoulou's "mixed braids";
Bellingeri 2004 for surfaces):
σ_i satisfy the B_n relations; each puncture loop τ_j commutes with σ_i for i ≥ 2;
σ₁τ_jσ₁τ_j = τ_jσ₁τ_jσ₁ (type-B relation); and for j < k,
τ_k(σ₁τ_jσ₁⁻¹) = (σ₁τ_jσ₁⁻¹)τ_k.

Stochastic carrier: exclusion on sites 1…n, σ_i ↦ q·T_i (T = σ/q, as K1). τ_j acts on site 1
as a single-site stochastic matrix plus a scalar: τ_j = c_j(1 − λ_j B_j), with
B_j = [[α_j, −γ_j], [−α_j, γ_j]] (inject α_j, eject γ_j; a reservoir at puncture j).

Pre-registered tests (no parameter is chosen to give ℏ_q/2):
- **F1.** For one puncture, n = 2: the set of (α, γ, λ) for which the type-B relation holds, with q free.
- **F2.** Stochastic positivity on that set: is 1 − λB entrywise ≥ 0?
- **F3.** For two punctures: whether the mixed relation can hold with both τ_j acting on site 1, and on which set.
- **F4.** Bulk transport: on the admissible set, the bulk g(q) is that of the crossings alone (§3),
  so punctures act as sources and sinks and do not change D. To be checked, not assumed.
- **Mass and m = 1:** report as in §9.

### 11.2 Results (probe K20–K22, all PASS; 22/22 overall)

- **F1, one puncture: works, with q free.** The type-B relation σ₁τσ₁τ = τσ₁τσ₁ holds
  for τ = 1 − λB on site 1 **iff λα = 1** (apart from the trivial λ = 0 or B = 0) (K20). So the
  puncture is a reservoir that **injects with certainty** and ejects with a free probability
  ε ∈ [0, 1]. Its eigenvalues are 1 and −ε, which mirrors the crossing (certain right hop,
  reverse q⁻²). Writing ε = Q₀⁻² gives a second, **free** Hecke parameter. Neither q nor the
  corpus fixes it. This is open ASEP with one-sided certain injection (literature record only:
  de Gier–Pyatov boundary Hecke algebras, not read).
- **F2, positivity:** stochastic for every ε ∈ [0, 1] and every q.
- **F3, two or more punctures: forces q = 1 within this ansatz.** With both loops as site-1
  reservoirs, the mixed relation τ₂(σ₁τ₁σ₁^{∓1}) = (σ₁τ₁σ₁^{∓1})τ₂ has the entry ±(1 − q²) in
  both conjugation orders, so it holds only at q = 1 (K21). The ansatz is: single-site stochastic
  puncture operators on site 1. Within it this is an exact exclusion. Scope (a) for the general
  punctured plane: multi-site or internal-state puncture operators are not excluded.
- **A lattice of punctures cannot sit in the bulk.** A puncture seen from strand 2, σ₁τσ₁⁻¹,
  keeps column sums 1 but has entries q² > 1 and ε(1 − q²) < 0 (K22). It is **not stochastic for
  q > 1**. So within the exclusion representation, a 2-D lattice of punctures cannot act as
  local stochastic reservoirs in the interior.
- **F4, bulk transport:** unchanged. The admissible puncture acts at the boundary site only,
  so the bulk g(q) is that of §3. No new transport number, and no exact ℏ_q/2.
- **Mass:** no new constraint (§9). **m = 1 not implied**, and no chart or mass of 1 was used.

**S4 outcome:** the punctured plane does not give a 2-D lattice gas with q free. One puncture
is a boundary reservoir with a free parameter. Two or more force q = 1, the same as the closed
surfaces of carrier (3) S2, within the single-site ansatz. Interior punctures are not
stochastic. It leaves ν_q exactly where §3 put it.

## 12. Vector-velocity carriers: outcome (item (iv))

**Owner verdict:** item (iv) is **closed as a recorded negative**. Card tap *"Close as negative (Recommended)"*, given on the
child's card and on the lead's mirrored cards (`docs/coordination/owner-rulings.md`, 2026-11-30). No carrier tried gives
a viscosity on u in physical space, and none implies m = 1. Full record:
[`2026-11-30-qns-nu-q-b-star-iv-multispecies.md`](2026-11-30-qns-nu-q-b-star-iv-multispecies.md) (bean `qou-ff5v`, child `qou-e81b`).

| carrier | outcome | scope | exact basis |
|---|---|---|---|
| multi-species U_q(gl_N) lift of R1 and R2 | N − 1 exact copies of the 1-D model (per-bond lumpability Π_k T_N = T_2 Π_k). D = g·I is isotropic in species space; the Euler part is N − 1 uncoupled Burgers equations. The vector lives in species space, on one axis. | (b) in the class | probe V1–V10; Lean `HeckeMultispeciesLift` (`tick3_lump1`, `tick3_lump2`, `tick3_symmetrised`, `euler_jacobian_diag`) |
| annulus / affine Hecke | the 1-D ring: q free, no new number | (a) | probe S1 |
| closed surfaces (genus ≥ 1, sphere), n ≥ 2 | a Markov Hecke carrier is forced to q = 1 (the positive character kills the boundary commutator) | (b) | probe S2–S3; Lean `SurfaceBraidMarkovCharacter.torus_forces_one` |
| punctured plane (S4) | §11 above | — | §11 |
| KMO n-TASEP, n-TAZRP | 1-D periodic lattices. The TASEP is the x = 0 case of V10. The TAZRP top classes lump onto the 1-species model. | (b) in the class | probe V10, T1–T1b |
| KMO 3-D R (tetrahedron equation) | stochastic in no gauge for any real q ≠ 0: block (1,1) has diagonal entries (q, −q). A permutation at q = 0. | (b) | probe T2a–T2c; Lean `KMOThreeDRGauge.rblock11_no_stochastic_gauge` |
| KMO 3-D L- and M-operators | stochastic in no gauge for any real q ≠ 0: every block has diagonal entries (d, −d), trace 0, det −1. A permutation at q = 0. | (b) | probe T4; Lean `KMOThreeDRGauge.lblock_no_stochastic_gauge`, `no_stochastic_gauge_of_opposite_diag` |

**Not pursued** (owner closed the item): affine combinations a·1 + b·R and a·1 + b·L (scope (a)).
