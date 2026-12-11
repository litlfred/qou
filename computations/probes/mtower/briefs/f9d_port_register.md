# F9d pre-registration: per-port conditional-expectation fidelity

Committed before any F9d computation. Lead relay 2026-12-01 (redirect of F9c).

## Why

F3d (#10573) showed that the whole-word single-ratio M is intensive and capped, for every coupler.
The production bond-by-bond sum is extensive but pairwise.

Wanted: a functional that is
* **extensive**,
* obeys **cluster decomposition** (owner, 2026-12-01),
* is **non-pairwise**.

## Candidate A (fixed here)

Take an A-nucleon word W on n = 3A strands. Slot i is strands {3i, 3i+1, 3i+2}. Let A_i ≅ TL_3 be the slot
subalgebra, with basis {1, e_a, e_{a+1}, e_a e_{a+1}, e_{a+1} e_a}, a = 3i. Here e = q − s, and τ factors through TL
in convention D (f10j_cable_probe).

1. Apply the def's per-letter unframing to W, giving W'. This is the same as f10m `Rdef`.
2. **Conditional expectation.** E_i(W') ∈ A_i is the τ-preserving conditional expectation:
   τ(E_i(W') a) = τ(W' a) for every a ∈ A_i, solved on the 5×5 Gram matrix of A_i.
3. **Port fidelity.** Let X = E_i(W') ∈ A_i, and set R̂_i(W) = τ_3(X†X)/τ_3(X)², with † the word reversal used by
   the def. The port coordinate is x_i = 1/R̂_i. Colour k = 1 only, by the TL route.
4. **Mass.** M_port(W) = Σ_i w_1 F(R̂_i(W)).

### Not used

* τ(E_i(W†W))/τ(E_i W)²: τ∘E_i = τ, so this collapses to the whole-word R̂.
* Kadison–Schwarz ratios: they depend on the other slots, so they fail cluster decomposition.

## Sign (owner stretch ruling, 2026-12-01)

Binding increases with excess resistance. Both orientations are reported:

* **S:** B_S = Σ_i [f(1/R̂_i(piece)) − f(1/R̂_i(bound))]. This is capped per port, so it is extensive with cap
  A·f(1).
* **R:** B_R = Σ_i [f(R̂_i(bound)) − f(R̂_i(piece))]. This is unbounded.

**Chart-free:** L = Σ_i ln(R̂_i(bound)/R̂_i(piece)). L > 0 means binding under the stretch ruling.

## Checks

* (a) **Cluster decomposition:** on W = ⊗W_j, E_i(W) = (∏_{j≠i} τ(W_j)) W_i, so R̂_i = R̂(W_i) exactly. Lean proves
  this abstractly: uniqueness of E, the tensor formula, and scale invariance of R̂. It is also checked numerically.
* (b) **Extensivity:** each port lies in a fixed range, so the total range is A times the per-port range.
* (c) **Conjugation:** by a letter inside slot i, by a letter inside slot j ≠ i, and by a crossing letter between
  slots. Commutant-invariance is expected for slot j ≠ i.
* (d) **Base ring:** E_i is the composition of left and right Pimsner–Popa partial traces, so only [2]⁻¹ appears.
  This is checked numerically against the Gram solve.
* (e) **Non-pairwise:** the Brunnian couplers B3-Bor (= B3-Com), B4-Com and B4-sub (F9c register). Every pair
  restriction is the juxtaposition, so L_pair = 0 exactly, and any L ≠ 0 is genuinely three-body or more.

## Couplers and ratios

* **Couplers:** T1 (full twist + local inverse, f10m), T2 (R33 chain), Brunnian alone, and T2 + Brunnian.
* **Ratios:** ³H/²H, ³He/²H and ⁴He/²H against 3.81, 3.47 and 12.72, chart-free first, then S and R.
  AME is a diagnostic only. Nothing is chosen by binding.
* **Not done:** the bar chart R* per port. Bar acts on q-coefficients, and the Gram-solved E_i has numeric
  coefficients.
