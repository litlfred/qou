# Spin-orbit source hunt, round 2: the u_q(3) oscillator at q₀ leaves no room for any C (2026-12-20)

This is the round-2 report for the spin-orbit-scale work item, which was reclaimed with the
owner's approval on 2026-12-20. Probe: `computations/probes/so_source_hunt_r2/`,
preregistered before the first run. The method is the exact gap test of
[`2026-12-20-magic-numbers-exact-region.md`](2026-12-20-magic-numbers-exact-region.md).

## Question

Take the orbit-orbit part entirely from the u_q(3) ⊃ so_q(3) oscillator of Raychev, Roussev,
Lo Iudice and Terziev (J. Phys. G 24 (1998) 1931) at q = q₀, and add a free spin-orbit term
C·(l·s). Is there any C that gives 2, 8, 20, 28, 50, 82, 126?

- exact: e = [N] q₀^(N+1) − q₀(q₀ − q₀⁻¹)/[2]·[l][l+1] + C·ls
- first order: e = N + τ(N(N+1) − l(l+1)) + C·ls, with τ = ln q₀

The levels are linear in C, so the scan over C ∈ [−1, 0) is exact. The exact form has 37,984
rational breakpoints and the first-order form 22,188. Every interval and every breakpoint
was tested, at cut-offs 140, 168 and 184. Levels run up to N ≤ 8, and q₀ is fixed as a
55-digit rational.

## Result

| form | cut-off | C giving 7 of 7 | best hits (at C) |
|---|---|---|---|
| exact | 140 | none | 3 (−0.2463) |
| exact | 168 | none | 3 (−0.2422) |
| exact | 184 | none | 3 (−0.2422) |
| first order | 140 | none | 3 (−1/3) |
| first order | 168 | none | 3 (−0.2981) |
| first order | 184 | none | 3 (−0.2956) |

P13 holds: no C works. P14 holds: the best in the exact form is 3 of 7.

## Reading

At q₀ the q-oscillator's orbit-orbit term is so strong that even the oscillator closures 20,
40 and 70 are lost. The best closure sets are 2, 8, 14, 28, 70, 76, 106. No spin-orbit
strength repairs this. This makes the 2026-12-04 numeric observation exact (D from τ = ln q₀ is
about 4.35 times too large). Identifying the u_q(3) oscillator's deformation parameter with
the aether q₀ is incompatible with the magic ladder, whatever the spin-orbit term.

So a derived route has to take its orbit-orbit strength from somewhere other than the
oscillator deformation at q₀, for example a surface or radial term. The 2026-12-06 audits
found none of those l-resolved in the corpus. Or the oscillator's deformation must be a
different function of q₀ (Raychev's fitted τ is 0.022, about ln(q₀)/4.75). The second is a
named choice unless it is derived.

## The open gap, stated as a target

The corpus already proves the exact target region, under its own criterion (a
zero-false-positive seven-gap chamber with cumulative count ≤ 184): the item-3 hexagon of
`prop:framing-spin-orbit-belt-scale`, `nuclear-interactions/framing-spin-orbit-belt-scale-proof.md`.
It gives 41/676 < C/ω < 4/53 and 1/53 < D/ω < 11/430, that is,
C/ω ∈ (0.0607, 0.0755) and D/ω ∈ (0.0189, 0.0256).

What the corpus supplies against that target:

- Spin-orbit C: the shape 2l+1 is derived from the ribbon twist. The strength is the class
  hypothesis C = −(q − 1) (`RadialSpinOrbitReductionHypothesis.h_so_dirac`), which has no
  instance.
- Orbit-orbit D: the class hypothesis 4D = −(q − 1) (`h_woods_saxon_ratio`), which also has
  no instance. The only derived candidate, the u_q(3) deformation at q₀, gives τ = ln q₀ ≈ 0.104.
  That is about four times the upper end of the D window, and this round shows that it admits
  no C at all.
- No l-resolved surface or radial term is derived (2026-12-06 audits: the Weyl law is
  l-blind and the Neumann ball scores 0).

So the gap is: **derive from the axioms an orbit-orbit strength with D/ω in (1/53, 11/430)**,
or equivalently an oscillator deformation τ(q₀) between ln(q₀)/5.53 and ln(q₀)/4.08 (ln(q₀)/4 = 0.0261 is just outside). Until then the magic ladder rests
on the two class hypotheses. No search over q-functions is proposed, because the window is
narrow and any search would be fishing; a candidate needs a derivation first.
