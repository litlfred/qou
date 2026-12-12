# The wake as the dual of a dispersion relation, and a Conditional QOU reading (2026-12-12)

**Scope:** (a) for the Conditional readings, (b) only for the algebraic identities in Lean. Nothing is wired, no number moves, no measured value enters. Lean: [`QOU/Core/WakeDualConstruction.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/WakeDualConstruction.lean).
**Owner question (2026-12-12):** "what is the shape a boat traces out as it glides through still water? we should have that somewhere in QOU". Owner readings: the boat's shape is a coframe action on the aether; the aether is the surface; the aether is `A ∈ Ob(C)`; quantum pressure is the restoring force and the vacuum ring is the surface.

## Literature first
- Kelvin (1887): ship waves on deep water, ω² = g k; stationary pattern, 19.47° (= arcsin 1/3) half-angle, transverse and divergent waves, cusp lines. Lighthill, *Waves in Fluids* (1978) §3.9 for the stationary-phase derivation; finite depth changes the angle with the Froude number.
- Mach / Cherenkov cone: non-dispersive speed `c`, source speed `U > c`, sin α = c/U.
- Madelung 1927, Bohm 1952: quantum pressure Q = −(ħ²/2m)Δ√ρ/√ρ. Pitaevskii–Stringari, *BEC and Superfluidity* (2016), and Dalfovo et al., RMP 71 (1999): linearising the Madelung fluid gives the Bogoliubov dispersion ω² = c² k² + (ħk²/2m)². Quantum pressure is exactly the k⁴ term. Landau criterion: no stationary wave below `c`.

## Corpus check (what exists, what does not)
- No ship-wake, Mach-cone or Cherenkov treatment. The "Kelvin" blocks in `fluid-dynamics/` (`kelvin-dispersion-derivation`, `kelvin-classical-limit`) are Kelvin waves on a vortex filament, ω_k ∝ [k]_q/L_q: a different object.
- `def:quantum-universe`: `(C, A)` with `A ∈ Ob(C)` a Hopf–Haar object and Haar integral `∫_A : A → 1`, and axiom 2 the frame coaction δ_X : X → A ⊗ X. So the coframe-type structure on every object is the coaction by `A`; the corpus calls `A` the aether (`:refterm[aether]`).
- N28 (`intro-named-choices`): the gravity summand ∫_A tr(q·R_∫) is identified with the Palatini four-form by a Cartan coframe soldering. A named choice, not derived. It is the only coframe object in the action.
- `rem:gr-aether-geometry`; `def:quantum-pressure` (thermodynamic) and `prop:discrete-quantum-pressure` (Madelung/Bohm, discrete); `2026-12-07-vacuum-quantum-pressure-language`: the vacuum is not a particle and carries no pressure (ruled 2026-12-07), and the discrete quantum pressure is undefined at ψ = 0. `AffineCausalityCone.lean` gives the cone `|Z| < c_q`, c_q = 1/(q−1).

## The dual construction (classical, generic)
In the boat frame a wave with wavevector covector `k` is stationary iff ω(k) = U·k. The set of such `k` is a curve in the cotangent space (it lives on the coframe side). The group-velocity map ∇ₖω is the Legendre map cotangent → tangent; the wake is the envelope (the projective dual curve) of the stationary lines. This is the one sense in which the shape is "a coframe pairing": the wake lives in `T` and the dispersion in `T*`.

## Three cases
1. **Gravity, ω² = g k.** With ω ω' ·2 = g, group velocity is half phase velocity (`group_velocity_half_phase`). Parametrising by s = sin²ψ, tan²α = s(1−s)/(1+s)²; `(1+s)² − 8s(1−s) = (3s−1)²` gives tan²α ≤ 1/8 with equality only at s = 1/3 (`tan_sq_le_eighth`, `tan_sq_eq_eighth_iff`), hence sin²α = 1/9 (`sin_sq_of_tan_sq_eighth`). The Lean contains no numeral for the angle. Needs the restoring constant `g`: **QOU supplies none** (`g-q-closed-form` is a different object, and gravity is a fourth calibration by the 2026-07-11 ruling).
2. **Aether Mach cone.** If the aether carries a non-dispersive wave speed `c` (candidate c_q), then sin α = c/U (`mach_sin`). **Conditional on** P1 below.
3. **Quantum-pressure surface (the owner's reading).** If the surface restoring force is the Madelung quantum pressure, the dispersion is Bogoliubov, ω² = c²k² + b k⁴ with b = ħ²/(4m²). Stationarity gives b k² = U²cos²ψ − c² (`stationary_bogoliubov`), so a wake exists only for U ≥ c (`landau_criterion`). **This is not the Kelvin 19.47° pattern**: there is no ω² = g k, so no 1/3 ratio; below c there is no wake and above c the pattern is a Cherenkov cone with dispersive ripples on a k⁴ branch. The 19.47° belongs to gravity as restoring force, the Mach/Bogoliubov pattern to quantum pressure.

## Conditional premises (all named, none derived)
- **P1:** the aether `A` supports a linear wave with speed c = c_q (Lieb–Robinson, c_q = 1/(q−1)) in the surface direction.
- **P2:** the surface restoring force is the Madelung quantum pressure of the vacuum ring. Open: b = ħ²/4m² needs a mass `m`; absolute mass is excised, so `b` has no QOU value yet. Open: the corpus ruling says the vacuum carries no pressure and the discrete Q is undefined at ψ=0, so "vacuum ring with quantum pressure" must mean a nonzero condensate-like density on the ring, which the corpus does not define.
- **P3 (N28-adjacent):** the boat's motion acts on the covector `k` through the coframe coaction δ; read this as the stationarity pairing ω(k) = U·k, which is generic and not specific to N28. N28 itself enters only if the surface metric (hence ω) is read off a Palatini coframe, and that is not attempted.

## Not shown
No claim that the wake shape follows from the action; only that, given P1/P2, the dual construction fixes it. No Lean for the stationary-phase integral or the envelope itself, only its algebraic core. No numeric c_q/U check was done.

## Result of the mass question (options 1 and 2, both Conditional)
The owner asked "mass of what?" for b = ħ²/(4m²); the answer is the mass in the Madelung term, which QOU does not supply. Both routes were run.

**Option 1, healing length with no mass.** Write b = c²ℓ². Then stationarity reads (ℓk)² = (U cosψ / c)² − 1 (`stationary_healing`, sorry-free). So the **shape** of the wake, in units of ℓ, depends only on the Mach ratio U/c; ℓ sets the scale and no mass enters the shape. Positive result for the shape, and nothing for the scale: ℓ is a free length.

**Option 2, the electron's step mass under U-1.** ℓ = ħ_q/(2 κ c_q) with κ the step mass. At the proton pin (q₀ = 1.1099785827513808, ħ_q = 0.0990817, c_q = 9.09268), exact arithmetic gives for κ = 1 (m = m_e as the unit) ℓ = (q−1)²/(2q) = 0.0054484, half the Compton length of the units audit; for κ = E₀/m_e = 1/(q(q−1)) = 8.19, ℓ = 6.651e-4; for κ = c_q², ℓ = 6.590e-5. This is unit bookkeeping: ℓ = ħ/(2mc) is the reduced Compton length of m up to the pure number 1/2, and κ is exactly the open U-1 choice of the units audit (candidates differ by c², ħ_q, 1/f), not derived here.

**Cross-check from the length thread** (reported by that session, not recomputed here): with the Gross–Pitaevskii convention ξ = ħ/(√2 m c), m_e gives 273.06 fm, m_π 0.9997 fm, the CAL-2 proxy Q_β/c² 178.35 fm and the U-1 step mass 33.33 fm; r_e(H₂)·α/ξ = 1.981 for m_e, 0.93 % from 2, not a hit at 0.1 % and expected by chance with four masses and several α powers. Both conventions (1/2 here, 1/√2 there) differ by a pure number, so the conclusion is the same: **the healing length does not remove the free unit; it needs m.** This ties the wake to the length-unit problem (M1 and M3 of the units audit) rather than solving it.

Selection hazard: no ℓ was compared to a measured length to choose κ; the H₂ number above is the other thread's check and is recorded as a non-hit.

## b as a relational integral over a finite causal filtration (owner reading, 2026-12-12)
Owner: "b should be expressed [as a] relational integral of quantum pressure ... using causal filtration, finite."

`prop:discrete-quantum-pressure` already gives the object: Q_A(a) = −(Δa)_A/a_A depends only on edge weights κ and ratios a_B/a_A, no mass, no ħ. Part (c) gives its integral: 2 Σ_A a_A² Q_A = Σ κ_AB (a_A − a_B)², a Dirichlet energy, finite on a finite graph. Take the graph to be the finite level-n piece F_n of the causal filtration. Then:
- On an eigenmode of Δ|F_n with −Δa = λ_j a, Q_A = λ_j at every vertex (part (d)), and Σ a²Q / Σ a² = λ_j is the Rayleigh quotient: the relational integral of Q, normalised, is the eigenvalue. A finite list λ_1 ≤ … ≤ λ_max(F_n).
- Linearising the fluid equations (continuity, plus force = −∇(μ + Q)) about a uniform amplitude gives ρ̈ = c²Δρ − ½Δ²ρ when Q-weight and mobility are the same single edge weight κ. On an eigenmode: **ω_j² = c² λ_j + λ_j²/2** (`relational_dispersion`, sorry-free). So "b k⁴" becomes ½λ_j²: **b is the pure number ½ times the square of the relational Q-integral**, and ħ²/(4m²) is just that number in the continuum units where κ = ħ²/(2m h²)... the mass enters only through the unit of κ.
- Finite consequence: the Landau-type bound becomes a finite statement. A stationary mode needs U²cos²ψ k² = c²λ + λ²/2, and λ ≤ λ_max(F_n) < ∞, so the dispersive ripples have a finite, filtration-level cutoff instead of a continuum k⁴ tail.

**Premise (Conditional) P2′:** the same weight family κ gives both the Q-weight and the mobility, and c² is measured in κ-steps (c² λ with λ in κ units). That single-weight premise is exactly what "relational" means here. Not derived. **What it does not remove:** the unit of κ (the step-to-length map, M1/M3 of the units audit), and the choice of F_n (which causal filtration, which n); neither is fixed by this note, and the Rayleigh values λ_j were not computed here for any QOU graph.

## Lean restatement (strangler ratchets)

`WakeDualConstruction.lean` is restated division-free over `[CommRing R]` (with `[IsDomain R]` only where cancellation is used) and, for the inequalities, `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, per §7c. Statements are cross-multiplied forms of those above (e.g. `2 ω' k = ω`, `8 s (1−s) ≤ (1+s)²`, `3 s = 1`, `9 t = 1 + t`); no field class or `field_simp`. The probes take their working precision from `qou_substrate.precision.set_compute_dps()` (spectra unchanged).
