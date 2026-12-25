import QOU.Transcendental.FluidDynamics.FiniteRankFlow.Bkm
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.GlobalWellposed
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesContDiffOn

/-!
# Flows on a finite-dimensional inner product space: continuation and global existence

For a `C¹` field `F` on a finite-dimensional real inner product space, this file proves

* `extends_of_bounded`: a solution of `v' = F(v)` on `[0, T)` that stays bounded extends
  past `T`;
* `bkm`: if the energy production is controlled by a linear quantity `D v`,
  `⟪F x, x⟫ ≤ C |D x| |x|²`, then a solution on `[0, T)` extends past `T` if and only if
  `∫₀ᵀ |D v| dt < ∞` (the Beale–Kato–Majda criterion at finite rank);
* `global_wellposed`: if `⟪F x, x⟫ ≤ 0`, every start has exactly one solution on
  `[0, ∞)`, and its norm never exceeds the initial one;
* `Solves.contDiffOn`: solutions of a smooth field are smooth.

The method is one cut-off: outside a large ball `F` is multiplied by a bump function, which
makes it bounded and Lipschitz, so Picard–Lindelöf gives a solution on any interval at once.
The energy estimate then keeps the solution inside the ball, where nothing was changed.

References: J. T. Beale, T. Kato, A. Majda, *Remarks on the breakdown of smooth solutions
for the 3-D Euler equations*, Comm. Math. Phys. 94 (1984), for the criterion on `ℝ³`.
-/
