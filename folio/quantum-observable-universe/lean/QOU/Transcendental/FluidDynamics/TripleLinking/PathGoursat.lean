import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.EqZeroOfLocal

/-!
# Goursat's argument for additive functions of paths

Let `U` be an open subset of a real normed space `V`, such that the points `m` that see a given finite subset of `U` along segments in `U` are dense.
This holds for the complement of a curve in a space of dimension three or more. If an additive function of paths in `U` vanishes on all loops in
small balls of `V`, then it vanishes on all loops (`PathHom.eq_zero_of_local`). The proof halves a triangle, as in Goursat's proof of Cauchy's
theorem.

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/
