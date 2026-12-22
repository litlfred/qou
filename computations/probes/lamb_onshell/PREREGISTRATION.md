# Lamb constant from on-shell intermediate states: preregistration

2026-12-22. Written and committed before any computation for this probe. Thread "Derive the
Lamb 11/24 and helium". Owner card 2026-12-22, option *"Yes, try it, report apart"* on "Do
on-shell intermediate states count as real for the Lamb −3/8?" (row in
`docs/coordination/owner-rulings.md`). **Results are reported apart from QOU predictions.**

## Disclosure

- The 2026-11-16 ruling stands: virtual photons do not exist in QOU. No Feynman photon
  propagator is used here. Photons appear only as on-shell transverse modes (energy k = |k|,
  polarisation sum δᵢⱼ − k̂ᵢk̂ⱼ). Energy is not conserved in an intermediate state, and the
  mismatch appears only in the energy denominators.
- Coulomb gauge also has the instantaneous Coulomb interaction. It has no mode and no energy
  denominator. Whether it, and the on-shell transverse modes, count as "real" was put to the
  owner on the 2026-12-22 card, which allowed the route. This probe uses both and reports the
  Coulomb part as its own line.
- The electron intermediate states are Dirac states on their mass shell, with energy ±ε_p,
  ε_p = √(p² + m²). Hole theory fills the negative-energy states, so a negative-energy
  intermediate state is a pair state.

## Question

In old-fashioned (noncovariant) hole-theory perturbation theory, with the Bethe split at a
photon-energy cutoff K, (Zα)²m ≪ K ≪ m, what exact constant does the high-energy part
(k > K) give for the hydrogen nS shift

  ΔE(nS) = (4α(Zα)⁴m / 3πn³) [ ln(1/(Zα)²) − ln k₀ + C ],

and how does that constant split into the anomalous-moment piece and the rest? Vacuum
polarisation (Uehling, −1/5) is owned by another thread and is not computed here.

## Literature (read first)

- J. B. French and V. F. Weisskopf, Phys. Rev. 75, 1240 (1949); N. M. Kroll and W. E. Lamb,
  Phys. Rev. 75, 388 (1949). Both compute the relativistic shift as a second-order sum over
  intermediate states in hole theory, with a mass operator subtracted. Only the abstracts
  were reachable online on 2026-12-22, so no term-by-term constant is copied from them.
- The ε-method (photon-energy cutoff ε shared by a low part and a high part, both expanded
  in Zα first): U. D. Jentschura et al., arXiv:1112.0556, eq. (19)–(27), whose high part has
  the form ln(m/2ε) + constant; M. Eides, H. Grotch, V. Shelyuto, Phys. Rep. 342, 63 (2001),
  arXiv:hep-ph/0002158, §III and eq. (40) (the 11/24 = 3·11/72 term).
- Bethe, Phys. Rev. 72, 339 (1947), for the low part.

## Named inputs

1. **Dirac projectors** Λ±(p) = (ε_p ± H₀(p))/(2ε_p), H₀(p) = α·p + βm, and the free Dirac
   spinors u_p (u†u = 1). Ring-level counterpart: `MathlibExt/DiracPropagator.lean`
   ((D − m)(D² − m²)⁻¹); its odd-mass form is the Λ± split used here.
2. **Transverse photon modes on shell:** energy k, Σ_λ εᵢεⱼ = δᵢⱼ − k̂ᵢk̂ⱼ, coupling
   e α·ε e^{ik·r}, phase space ∫d³k/((2π)³ 2k), e² = 4πα (Heaviside–Lorentz).
3. **Coulomb field to first order:** the external potential V(r) (a 4×4 identity in spinor
   space) enters once. Hydrogen enters only through ⟨∇²V⟩ = 4πZα|ψ(0)|² and the Bethe
   logarithm ln k₀ (`../lamb_bethe_log_exact/`).
4. **Instantaneous Coulomb self-interaction** of hole theory, (e²/2)∫d³k/(2π)³ k⁻² e^{ik·r}
   sgn(H) e^{−ik·r} (the charge-symmetric form; Weisskopf 1939).
5. **Bethe low/high split with cutoff K** on the transverse photon energy.

## Method (fixed in advance)

**Second-order sum.** In the Furry picture with H = H₀ + V, the hole-theory transverse
self-energy is

  Σ_T(E) = Σ_{k,λ} (e²/2k) (α·ε) e^{ik·r} [ Λ₊(H)/(E − k − H) + Λ₋(H)/(E + k − H) ] e^{−ik·r} (α·ε),

each term one on-shell intermediate state (electron, or pair, plus one photon). The shift is
⟨a|Σ_T(E_a) + Σ_C − δm β|a⟩.

**Expansion to first order in V.** Write R(H) = f(H) with f(λ) = 1/(E − k − λ) for λ > 0 and
1/(E + k − λ) for λ < 0. The first-order change of f(H) between free eigenstates is
V·f[λ₂, λ₁], the divided difference; all four sign pairs (++, −−, +−, −+) are kept, so pair
creation by the potential is included. For the Coulomb term, f = sgn.

**Reduction of the high part (taken from the literature, not derived here).** At order
α(Zα)⁴ the high part equals the renormalised on-shell scattering amplitude of a free electron
in the static potential, to first order in V: the one-potential term plus half the
wave-function renormalisation δZ_p = u_p† ∂_E Σ_T u_p on each leg. The mass operator and the
off-diagonal leg terms go with the low part, whose relativistic form is mass-renormalised by
its own free on-shell value and reduces to Bethe's dipole formula. Power-law terms in K
cancel between the parts and are dropped (ε-method); only ln K and constants are kept.

**Frames.** All momenta are scaled by t (t ~ Zαm) and every integrand is expanded to t²
before any k-integral; the expansion holds for k ≫ t, which is the high region.
(i) Breit frame p = −q/2, p' = q/2: δA/V = δG_E(q²); its q² coefficient gives the contact
(∇²V) term. (ii) p ⊥ p', |p| = |p'|: the term in iσ·(p' × p) gives the radiative spin-orbit
coefficient, hence F₂(0); the spin-averaged part, with (i), checks the general form.
(iii) Forward, p = p': the Ward check.

**Exact arithmetic.** sympy only, exact rationals. The 4×4 Dirac algebra is done with exact
matrices. Directions k̂ are averaged with the exact sphere moments
⟨n_x^a n_y^b n_z^c⟩ = (a−1)!!(b−1)!!(c−1)!!/(a+b+c+1)!!. The radial variable is changed by
Euler's substitution s = k + √(m² + k²), so every integrand becomes a rational function of s;
it is integrated in closed form (partial fractions, logs) and expanded as K → 0. No float, no
quadrature, no numerical root. If any numeric step turns out to be needed it gets an entry in
`scripts/nonexact-compute-exclusions.json` first.

**Low part.** Bethe's dipole formula with the mass subtraction, from the same phase space:
(2α/3πm²) Σₙ |pₙₐ|² ∫₀^K dk [k/(E_a − E_n − k) + 1], integrated exactly, with the sum rule
Σₙ |pₙₐ|²(E_n − E_a) = ½⟨∇²V⟩.

## Checks

- **C1 (main): K cancels.** The high part's coefficient of ln K is exactly −1 in units of
  A = (α/3πm²)⟨∇²V⟩, cancelling the low part's +1.
- **C2: λ.** The route has no photon mass; λ must not appear anywhere. (The covariant
  −3/8 is quoted with ln(m/λ); here its role is taken by K, so the λ-cancellation check of
  the covariant route is replaced by C1.)
- **C3: Ward.** At p = p' the radiative amplitude vanishes identically, integrand by
  integrand in k, before integration (charge is not renormalised; G_E(0) = 1).
- **C4: UV.** The integrand of the t² coefficient is integrable at k → ∞ (no UV cutoff needed).
- **C5: Self-mass.** The log-divergent self-mass of an electron at rest has coefficient
  3α/2π (Weisskopf 1939), split α/π Coulomb + α/2π transverse.
- **C6: General form.** The spin-independent radiative amplitude has the form a q² + b(p² + p'²)
  with b = 0.

## Predictions

- **P1.** High part: δG_E(q²) = (α/3π)(q²/m²)[ln(2K/m) − 5/6] + O(K/m), so the high-energy
  contribution to C is the exact rational **5/6** (= 11/24 + 3/8), with ln(m/2K). No ln 2
  (beyond the 2K), π or ζ-value survives in the constant.
- **P2.** The spin-orbit term gives F₂(0) = α/2π exactly, independent of K (no ln K); its share
  of the contact term is F₂(0)/4 → **+3/8** in the bracket.
- **P3.** Hence the non-magnetic (F₁) part of the high constant is 5/6 − 3/8 = **11/24**, and
  the **−3/8** is identified as the exact difference between the F₁ constant and the 5/6 of
  the low/high matching. The class-by-class split (Coulomb, transverse ++, pair terms, legs)
  is reported as exploration, with no prediction.
- **P4.** Total without Uehling: C − (−1/5) = 5/6, so with the −1/5 of the other thread,
  C = 19/30.

## What counts as failure

- C1 fails (ln K coefficient ≠ −1), or the constant is not rational, or it is a rational other
  than 5/6, or F₂(0) ≠ α/2π, or C3 fails.
- The route needs an off-shell photon (a photon line whose energy is not |k|), or any step
  cannot be done exactly. Either is reported as the finding, not patched.
- Nothing is tuned to the known answer: there is no free parameter in the method above.
