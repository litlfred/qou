import ToricConicOpt.NuclearChamberGS

/-!
# QOU.Nuclear.NuclearChamberGroebnerBasis

Headline for `prop:nuclear-chamber-groebner-basis`, collecting the parts of the
statement that are proved in `ToricConicOpt/NuclearChamberGS.lean`:

* part 2: the eleven binomials of `G_phys` lie in `ker A₀` and are strictly
  cost-decreasing on the open physical chamber (five facet inequalities), over any
  linearly ordered additive commutative group;
* part 3: the `G_phys` reducer sends `⁵He`, `¹²C`, `¹⁴N`, `⁹Be`, `⁹B` to the stated
  integer cluster monomials, each `G_phys`-irreducible;
* part 4: the `⁸Be`-fission and Hoyle-fusion binomials preserve baryon number and
  are both strictly cost-decreasing under the two stated inequalities; the
  Mayer–Jensen capacities give the cumulative magic numbers; and a capacitated
  shell fiber with `C_s ≥ 1` has `u_s > 0` or `w_s > 0`.

Not proved here: the enumeration counts of part 1 (`28` Graver, `17` circuits,
`27` universal Gröbner, `73` Gröbner-fan chambers), that the eleven binomials form
the *reduced Gröbner basis* of `I_{A₀}` for chamber costs (so normal forms are
reduction-order independent), and global confluence of the shell promotions.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nuclear-chamber-groebner-basis.md
-/

namespace QOU.Nuclear.NuclearChamberGroebnerBasis

open QOU.MathlibInfra

/-- **Parts 2–4 of `prop:nuclear-chamber-groebner-basis`** (the proved content). -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nuclear-chamber-groebner-basis.md
theorem nuclear_chamber_groebner_basis
    {R : Type*} [AddCommGroup R] [LinearOrder R] [IsOrderedAddMonoid R]
    {Bd Bt Bh Ba : R} (hC : inPhysicalChamber Bd Bt Bh Ba)
    (cAlpha cBe8 cC12 : R) (hBe8 : 2 • cAlpha < cBe8) (hC12 : cC12 < 3 • cAlpha) :
    -- part 2: kernel membership and strict cost decrease of all eleven rules
    (∀ r : Fin 11, ∀ row : Fin 2, ∑ j : Fin 6, A0Cluster row j * gPhys r j = 0) ∧
    (∀ r : Fin 11, 0 < ipObj (clusterReducedCost Bd Bt Bh Ba) (gPhys r)) ∧
    -- part 3: drip-line and light-nuclide normal forms
    (reduceGPhysSteps 10 ![2, 3, 0, 0, 0, 0] = ![0, 1, 0, 0, 0, 1] ∧
      isIrreducibleGPhys ![0, 1, 0, 0, 0, 1] = true) ∧
    (reduceGPhysSteps 20 ![6, 6, 0, 0, 0, 0] = ![0, 0, 0, 0, 0, 3] ∧
      reduceGPhysSteps 20 ![7, 7, 0, 0, 0, 0] = ![0, 0, 1, 0, 0, 3] ∧
      reduceGPhysSteps 20 ![4, 5, 0, 0, 0, 0] = ![0, 1, 0, 0, 0, 2] ∧
      reduceGPhysSteps 20 ![5, 4, 0, 0, 0, 0] = ![1, 0, 0, 0, 0, 2] ∧
      isIrreducibleGPhys ![0, 0, 0, 0, 0, 3] = true ∧
      isIrreducibleGPhys ![0, 0, 1, 0, 0, 3] = true ∧
      isIrreducibleGPhys ![0, 1, 0, 0, 0, 2] = true ∧
      isIrreducibleGPhys ![1, 0, 0, 0, 0, 2] = true) ∧
    -- part 4: Hoyle orientation, magic closures, shell fibers
    ((∑ j : Fin 3, AHoyle j * gBe8Fission j = 0) ∧
      (∑ j : Fin 3, AHoyle j * gHoyleFusion j = 0) ∧
      0 < ipObj ![cAlpha, cBe8, cC12] gBe8Fission ∧
      0 < ipObj ![cAlpha, cBe8, cC12] gHoyleFusion) ∧
    mayerJensenCaps.scanl (· + ·) 0 = [0, 2, 8, 20, 28, 50, 82, 126] ∧
    (∀ u w C : ℕ, u + w = C → 1 ≤ C → 0 < u ∨ 0 < w) :=
  ⟨gPhys_in_kernel_A0, gPhys_strict_cost_decrease_of_chamber hC,
    he5_normal_form_eq_alpha_neutron, light_nuclide_normal_forms,
    hoyle_triple_alpha_bottleneck cAlpha cBe8 cC12 hBe8 hC12,
    mayerJensen_cumulative_magic,
    fun _ _ _ hf hC1 => capacitated_shell_occupancy_or_hole_pos hf hC1⟩

end QOU.Nuclear.NuclearChamberGroebnerBasis
