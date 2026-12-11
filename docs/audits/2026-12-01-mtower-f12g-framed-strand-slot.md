# M_tower F12g: "the slot is the framed one-strand gas" (a-0, bean qou-uptl) is CHOSEN, but now reduced to one named premise

2026-12-01. Owner, verbatim: *"Keep research all angles"*. Pre-registered in
`computations/probes/mtower/f12g_preregistration.md`.
- Probe: `f12g_framed_slot_probe.py`, 8/8 PASS (exact sympy over ℚ(q); mpmath at the proton
  q₀, 60 dps).
- Lean: `f12g_framed_slot.lean`, lean-direct exit 0, standard axioms only, no sorry.

Object: E(x) = ∏_{m≥0}(1 + x K_m), with K_m = q^{−(2m+1)}, p = q⁻², h = q − q⁻¹.

## Three exact identities

1. **The slots are ribbon steps (angle ii).** K_m = q⁻¹·θ_{m−1}/θ_m with θ_m = q^{m(m+1)}
   (Lean `level_twist_ratio`). The cumulative weight is ∏_{m<j} K_m = q^{−j²}, the abelian
   Gaussian twist (Lean `prod_levels`). Together with F12e's Jacobi identity,
   E(x)E(1/x) = θ(x)/(p;p)_∞, slot level m is exactly the framing change from colour m to
   colour m+1.
2. **The product over levels is a sum over symmetrised cables (angle i).** Euler's identity
   gives E(x) = Σ_j x^j q^{−j²}/(p;p)_j. With (p;p)_j = q^{−j(j+1)/2} h^j [j]! and
   P_{S_j}(q²) = q^{j(j−1)/2}[j]!, this becomes

       E(x) = Σ_{j≥0} (x/h)^j / P_{S_j}(q²),

   checked to 10⁻⁴⁵ at q₀. P_{S_j}(q²) is the Poincaré polynomial of S_j in q², the constant
   that normalises the Hecke symmetriser y_j to an idempotent (y_j² = P_{S_j}(q²)·y_j; Lean
   `symmetriser_two` for j = 2). So "one strand climbing the framing tower" and "a gas of
   j-strand symmetric cables, each weighted by its idempotent normaliser" are the same
   function.
3. **The Doob walk does not supply these weights (angle iii).** The walk's one-row run of
   length j is the j-cable, so the framing index can be read as the walk's time. But its
   weight is τ(P_j) = [j+1]/[2]^j, not 1/P_{S_j}(q²). The successive ratios of
   τ(P_j)·P_{S_j}(q²) grow, 1.0, 1.68, 2.52, 3.55, 4.82, 6.39, 8.32, so no fugacity rescaling
   maps one onto the other. That route is REFUTED.

## Verdict: CHOSEN, reduced to one named premise

No object the def already supplies produces E's weights:
- the trace and the walk give τ(P_j);
- F9 (#10558) showed the def gives every framing of the unknot the same normalised value.

The identities pin down exactly what would derive the slot:

> **Premise C:** the weight of a j-strand symmetric cable in the slot is its idempotent
> normaliser 1/P_{S_j}(q²) (the Jones–Wenzl / symmetriser normalisation), with fugacity
> (x/h)^j. It is not its Markov trace τ(P_j).

Given premise C, E(x) follows exactly. The slot then is the framed one-strand gas, by
identities 1 and 2.
