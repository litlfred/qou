# Preregistration: which isospin block does a nucleus occupy? (gap G5)

Written 2026-12-03, before any number below was computed. Committed on its own.

## Question

A nucleus with Z protons and N neutrons sits in the weight space T_z = (Z − N)/2 of
V^{⊗n}, V = C² (n = 3A quark strands, also reported at the nucleon level n = A). That weight
space is the direct sum of the U_q(sl₂) blocks T ≥ |T_z|, T ≡ T_z (mod 1); block T carries the
Hecke irrep of shape λ = (n/2 + T, n/2 − T), of dimension f^λ. Prior work (#10954, #10965, #10932)
shows the ¹⁴C T(T+1) term exists only if the nucleus sits in the **lowest block T = |T_z|**. G5
asks whether that can be derived. Nothing is fitted; measured values enter only as comparisons.

## Three state principles, each tested on its own terms

**S1. The ruled Markov state, conditioned on T_z.** The convention-D trace is the K-twisted trace,
K = diag(q, q⁻¹) per strand (`QuarkState/OverStrandWeight.markov_z_eq_zD`). K^{⊗n} is the scalar
q^{2T_z} on the weight space, so the conditioned state is the uniform (tracial) state there, and
block T has probability p_T = f^λ / C(n, n/2 − |T_z|).

Prediction S1 (stated before computing): with b = n/2 − T the second row and t = 2T,
f(T+1)/f(T) = b(t+3)/((t+1)(b+t+2)), which is > 1 iff 2b > (t+1)(t+2). So the lowest block is
**not** the most probable block whenever 2b₀ > (t₀+1)(t₀+2). Predict: at n = 3A this holds for
every light and mid nucleus near the valley (¹H…⁵⁶Fe), so S1 does **not** select the lowest
block there; it can select it only for strongly neutron-rich heavy nuclei, roughly (N − Z)² ≳ 3A.
Expected ²⁰⁸Pb: lowest block is the S1 mode. Scope (b) for "S1 occupies the lowest block" at
the nuclei where it fails (invariant: the ratio identity above and K scalar on the sector).

**S2. A ground state: the block of least energy in the weight space.** With the orientation-free
twist Φ + Φ⁻¹ and the ruled log law (mass shift +α·ln of the block scalar), the energy is strictly
increasing in T for q > 1, n ≥ 4 (`twoRow_barSymTwist_strictMono`). Prediction S2: the minimiser is
the lowest block, always. This is conditional on two premises that are not derived: (i) the
nuclear operator contains the twist (G5a), (ii) the nucleus is the least-energy block, not the
trace state. It will be stated as a compiled Lean conjecture class with no instance, and a
theorem conditional on it. Never Derived.

**S3. Thermal interpolation.** p_T(β) ∝ f^λ · s_T^{−b}, s_T = q^{2c} + q^{−2c} the twist block
scalar, b = β·α (dimensionless). b = 0 is S1, b → ∞ is S2. Compute b*(nucleus), the least b at
which the lowest block is the mode. Prediction S3: b* > 1 for ¹⁴N at n = 42 (estimate ≈ 2.4 from
the first step alone), and b* grows slowly with A. b = 1 (the trace of (Φ+Φ⁻¹)⁻¹ in the Markov
state) is the only value with any claim to be natural; predict it does **not** select the lowest
block for ¹⁴N. No b is chosen; b* is reported, not used.

## Comparison (after computing only)

The lowest-block rule gives T = 0 for every odd-odd N = Z nucleus. Literature ground states of
³⁴Cl, ⁴²Sc, ⁴⁶V, ⁵⁰Mn, ⁵⁴Co are 0⁺ T = 1 (superallowed emitters). This is reported as a
comparison of the rule, not fed back.

## Pass / fail

- S1 prediction passes if the ratio identity holds exactly (Lean and exact integers) and the
  mode table matches the (N − Z)² ≳ 3A boundary.
- S2 passes if the conditional theorem compiles sorry-free with only standard axioms.
- S3 passes if b*(¹⁴N) > 1 and b = 1 does not select T = 0 for ¹⁴N.
Any failure is reported as such.
