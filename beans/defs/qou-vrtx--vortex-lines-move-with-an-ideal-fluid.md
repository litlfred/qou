---
# qou-vrtx
$schema: bean/1.0.0
title: "Vortex lines move with an ideal barotropic fluid: Cauchy, Helmholtz and Kelvin, from the Euler equation"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T12:40:00Z
updated_at: 2026-12-29T23:26:04Z
parent: qou-5vkl
targets:
    - 'conj:helicity-conservation'
---

Item 3 of the helicity page cites that a smooth ideal flow carries vortex lines with it. Prove it from the Euler equation: the vorticity form is carried by the flow in every dimension, and in three dimensions omega/rho is carried as a vector field, so vortex lines go to vortex lines and different points stay different.

## Done when

- Lean without `sorry`, the citation on the helicity page replaced.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at e73d016bcd: the page, its proof page, all nine Lean files, and the changed sentences in `helicity-conservation` and `aether-qns-intro`. **Signed on one condition.** The proof was checked by hand line by line. The Lean files compiled again from the sources of the project files at that commit: no errors, no `sorry`, only the three standard axioms for the six main theorems.

1. **Hypotheses.** Complete. The page and the Lean statements agree: v, h and the flow twice continuously differentiable on I × ℝ³, ρ differentiable and without zeros, I open and connected with 0 in it, the flow defined for all points and all of I.
2. **Closed vortex lines.** The conclusion is true, but the proof page says nothing about it, and "isotopy of smooth links" says more than the hypotheses give: the curves and the flow are only twice continuously differentiable. **Condition: put an argument on the proof page and state the smoothness.** The isotopy extension theorem is not needed, because the flow supplies the ambient isotopy. Let L be the link at time 0 and let t > 0 be in I (t < 0 is the same). The set of all φ_s(x) with 0 ≤ s ≤ t and x in L is compact. Let χ be a smooth function with compact support that is 1 near this set. The field χv is twice continuously differentiable and has compact support, so its flow ψ_s exists on all of ℝ³ for 0 ≤ s ≤ t. Each ψ_s is a bijection, twice continuously differentiable with its inverse, and ψ_0 is the identity. For x in L the path φ_s(x) also solves the equation of χv, so ψ_s(x) = φ_s(x) by uniqueness. Hence ψ_t carries L to its image at time t, and the ψ_s are an ambient isotopy.
3. **Helicity page.** Right: the transport is proved for the classical Euler equation, and the page says so. "Of a barotropic fluid" could be added.

Advice, not conditions:

- The flow is twice continuously differentiable whenever v is (smooth dependence on the starting point). So the only real assumption on the flow is that it exists for all of I. The page can say this.
- In the last statement say that v, h and the flow are now on I × E with the same smoothness and with E in place of ℝ³.
- The sentence in `aether-qns-intro` says "a classical ideal fluid". The theorem needs the density to be constant or the pressure to depend on the density alone.

**Condition settled, read at d50c4ab1c0.** The page now states the ambient isotopy as item 3, for every compact set of particles, with a complete proof: outside a large cube the velocity is replaced by its value at the nearest point of the cube. Lean proves it in every dimension (`link_isotopy`), and injectivity of the flow follows from it. The page text and the Lean statements agree. All thirteen Lean files compiled again: no errors, no `sorry`, only the three standard axioms. Two of the three pieces of advice are taken in. The page still assumes that the flow is twice continuously differentiable; this is correct, and a remark that it follows from the smoothness of v stays optional.

## 2026-12-29 status-lag close (qou-y48h)
Closed on verified merge of [PR #20749](https://github.com/litlfred/qou/pull/20749) (merge commit `2be00df6fc5`, issue `#20717`, commits `8e8c37c1543`, `e73d016bcdd`, `43162dac2e2`). Verified live on `origin/main` @ `34ebbd0a6ca1`: `QOU/Transcendental/FluidDynamics/FrozenVortex/*.lean` and `QOU/FluidDynamics/FrozenVorticityAlgebra*.lean` have 0 `sorry`, `prop:vortex-lines-move-with-the-fluid` is wired into `conj:helicity-conservation` (which carries its own external `cites[]`), and independent second-reader signoff was settled at `d50c4ab1c0`.
