# ν_q route A: what a Jackson q-difference in the advection term induces (bean `qou-u8n4`)

2026-11-30. Research child of the ν_q lead (`session_01EucfRm6SxmV46zcaaJMjVb`),
parent bean `qou-0nqs` (**open**, owner). This memo changes no paper content and
does not touch the paper's ν_q statement. It is §3 A of
`docs/audits/2026-11-30-qns-nu-q-derivation-options.md` (PR #10495), worked out.

Exact checks: `computations/qns_jackson_modified_equation_probe.py` (sympy,
symbolic, no float; E1–E5 all PASS). Lean:
`folio/quantum-observable-universe/lean/QOU/FluidDynamics/JacksonTruncation.lean`
(0 sorry; axioms propext, Classical.choice, Quot.sound only).

No fitting: no chart, state or time step was chosen to produce ℏ_q/2. Notation:
q > 1, ε = q − 1, ℏ_q = 1 − q⁻¹, h = ln q, θ = x∂_x, y = ln x.

## 0. Headline

1. **The induced viscosity is ½ℏ_q · w · (1 − C), and it depends on the state.**
   A backward Jackson difference in the advection term, with forward Euler in
   time, has Warming–Hyett leading viscosity

   `ν_A = ½ ℏ_q · w · (1 − C)`, where `w = v/x` is the log-chart speed and `C = w δt / ℏ_q`

   (probe E3). C is exactly the coefficient in the update
   `f^{n+1}(x) = f^n(x) − C (f^n(x) − f^n(x/q))`. So the answer to the brief's
   question is yes: the total is ½ℏ_q·(Courant-type factor)·(1 − C). The time
   step adds −½w²δt, as in the classical upwind result. In the x-chart the
   same quantity is ½ℏ_q·x v·(1 − C).
2. **The ½ℏ_q prefactor is structural. The value ℏ_q/2 is not.** It equals the
   paper's ν_q only when w(1 − C) = 1. With continuous time (C = 0, the form
   ∂_t v + … the paper writes) that means w = 1: a speed of one e-fold per unit
   time. That is a condition on the solution, not a chart. No corpus block
   fixes it (§2). **Scope (a):** the searched blocks fix no w. The memo does not
   claim that w cannot be fixed.
3. **The corpus does not use a backward Jackson difference.** Two findings:
   - `def:categorical-q-connection` is `∇_q = q⁻¹∇ + (1 − q⁻¹)(ι_ξ∇)Θ_A`. It
     mixes two exact connections with projector weights. It has no difference
     quotient, so it has **no truncation error** and induces no viscosity.
     Scope (a), as written.
   - Every Jackson derivative in the corpus is the **forward** one,
     `D_q f = (f(qx) − f(x))/((q − 1)x)`, with `[n]_q = (q^n − 1)/(q − 1)`
     (`lean-lib-q-calculus`, `calculus-up-to-epsilon`, `q-exponential-taylor-proof`,
     `qns-unit-layers` "wavenumbers are the q-integers", the qns probes). Forward
     Jackson gives ν = **−½(q − 1)·w**. For w > 0 this is anti-diffusion
     (downwind). For w < 0 it is +½(q − 1)|w| = q·(ℏ_q/2)|w|. That is a
     **different value**, larger by a factor q.
4. **Two settings give exactly 0.** (i) The spectral ladder (modes e^{iky},
   symbol ik → i[k]_q with [k]_q real) is purely dispersive, so the induced
   viscosity is 0 to all orders (E4). (ii) At C = 1 the scheme is the exact
   shift f(x) ↦ f(x/q) per tick, so ν = 0 to all orders (E5). This matches
   `ViscosityRegularityRoutes.lean`, where explicit-step stability on the whole
   ladder also selects ν = 0.

## 1. Exact results

**E1, all orders, on polynomials.** These are Taylor's theorem applied to qx = x + εx and x/q = x − ℏ_q x:

| operator | exact expansion | coefficient of x∂² |
|---|---|---|
| D⁺ (forward) | Σ_{k≥1} ε^{k−1}/k! · x^{k−1}∂^k | +ε/2 = +(q−1)/2 |
| D⁻ (backward) | Σ_{k≥1} (−ℏ_q)^{k−1}/k! · x^{k−1}∂^k | −ℏ_q/2 |
| D⁰ (symmetric) | Σ_{k≥1} (ε^k − (−ℏ_q)^k)/(k!(ε+ℏ_q)) · x^{k−1}∂^k | +εℏ_q/2 = ½(q−1)ℏ_q |

The symmetric coefficient is exactly ½(q − 1)ℏ_q, because ε − ℏ_q = εℏ_q. This
is the parent's value, now exact. On x^n the backward factor is
Σ_{k<n}(1 − ℏ_q)^k = n − C(n,2)ℏ_q + O(ℏ_q²). Lean:
`backward_jackson_monomial_truncation`, and its forward mirror
`forward_jackson_monomial_truncation`, over any `CommRing`.

**E2, log chart** (uniform q-lattice with step h):
`xD⁻ = θ − ½ℏ_q θ(θ−1) + O(ℏ_q²)`, `xD⁺ = θ + ½ε θ(θ−1) + O(ε²)`, `xD⁰ = θ + O(ℏ_q²)`.
θ(θ − 1) = ∂_y² − ∂_y, so a one-sided q-difference induces a diffusion
(±½·step·w) **and** a drift of the same size.

**E3, fully discrete (Warming–Hyett),** frozen coefficient: f_t + wθf = 0.
The scheme uses backward Jackson in space and forward Euler in time. Its
amplification factor is G = 1 − C(1 − e^{−ihk}). Expanding ln G/δt in h, with C
and k fixed, gives viscosity ½h·w(1 − C) and drift w(1 + h/2). Here h = ℏ_q + O(ℏ_q²).
The semi-discrete limit C = 0 gives ½ℏ_q·w.

**E4.** The symbol i[k]_q has zero real part, so the induced viscosity is 0.
**E5.** At C = 1, G = e^{−ihk} exactly.

## 2. The brief's questions

| question | answer | basis |
|---|---|---|
| Is there a corpus chart where x·v (equivalently w) is canonically 1? | **No such chart in the searched corpus (scope a).** `def:qns-unit-layers` rescales (X, T) = c_q(x, t) with v unchanged. That multiplies ν by c_q, giving ½ℏ_q·X v, which is still state-dependent. ℓ_P = ℏ_q t_P = 1 fixes units, not the flow speed. A "unit speed" reading (w = 1, or v = c) would be a choice made because it gives ℏ_q/2, which is fitting. | E3; qns-unit-layers.md |
| Which q-difference does `def:categorical-q-connection` use? | **Neither.** It is a projector-weighted mix of exact connections with no difference quotient. The corpus's Jackson derivative elsewhere is the **forward** one. | categorical-q-connection.md; categorical-q-ext-deriv.md (`d_q = q⁻¹d + (1−q⁻¹)π_V d`, same shape) |
| Time-step contribution? | −½w²δt, which gives the total ½ℏ_q w(1 − C). The corpus's own clock is the Thomae–Jackson lattice τ_j = τ_0 q^{2j}, which is multiplicative (`spacetime-length-distance-layers`). Uniform forward Euler is not that clock, so its δt is not canonical (scope a). | E3 |
| Total ½ℏ_q·(…)·(1 − C)? | **Yes**, with (…) = w and C = wδt/ℏ_q. | E3 |

## 3. What this does and does not establish

- **It establishes** an exact, scheme-level statement. If the advection
  derivative is read as a backward Jackson difference, the leading induced
  viscosity has prefactor exactly ½ℏ_q, from the Taylor ½ times the relative
  q-step ℏ_q. This is the same mechanism as the lattice-Boltzmann −½.
- **It does not establish** ν_q = ℏ_q/2. That needs (a) a one-sided backward
  difference, which the corpus does not use (§0.3), and (b) w(1 − C) = 1,
  which no corpus block fixes. With the corpus's forward convention the value
  is −½(q − 1)w. Scope: both (a) and (b) are statements about the searched blocks.
- The paper's q-NS keeps an explicit ½(1 − q⁻¹)Δ_q v **and** an exact
  connection. Under the corpus definitions as written, route A therefore adds
  nothing to that term. It would only matter if ∇_q were replaced by a
  difference quotient, and that is a content change for the owner
  (`ask-owner-before-changing`).

## 4. Corpus-grep for this memo's surfaces

Searched: `folio/**/*.md` for "Jackson", `[n]_q`, `categorical-q-connection`,
`categorical-q-ext-deriv`; `lean/` QCalculus notes (`lean-lib-q-calculus.md`);
`computations/qns_*` for the derivative symbol. Found: the forward convention
everywhere, and no backward Jackson in the fluid chapter. No modified-equation or
numerical-viscosity analysis of a Jackson advection term was found.
Not searched: the external literature (paper-search MCP not started).
"Scope (a)" above refers to this search.
