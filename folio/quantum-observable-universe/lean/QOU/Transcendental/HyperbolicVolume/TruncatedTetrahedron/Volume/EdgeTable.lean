import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.CoshLSqMul
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.EdgeCorePrime
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.SplitSinA
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.SplitSinAb
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.SplitSinB

/-!
# The six edge lengths at a critical point

`a i` stands for `π (x - T i)` and `b j` for `π (Q j - x)`, with `b 3 = π (2 - x)`, where `T` and
`Q` are the sums over the triples and the quadruples. These eight angles determine the six dihedral
angles, and at a critical point also the six edge lengths, as logarithms of sines.

The other steps are in the modules of `EdgeTable/`, one theorem in each.

Archimedean step: T3 edge_table
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real TruncatedChain

/-- **The six edge lengths at a critical point.** -/
theorem edge_table {a b : Fin 4 → ℝ} (h : Split a b) (hcrit : Crit a b) {v : Fin 6 → ℝ}
    (hv : ∀ e, |v e| < 1 / 2) (hd : ∀ e, dbl a b e = π + 2 * π * v e) {X : Fin 6 → ℝ}
    (hX : Signs X) (hXd : ∀ e, X e = -cos (dbl a b e)) :
    (2 * |v 0| * log (expNeg X 0 1) =
      v 0 * (ls (a 2 + b 1) + ls (a 3 + b 0) + ls (a 2 + b 0) + ls (a 3 + b 1) +
        2 * (ls (a 0) + ls (a 1)) -
        (ls (a 0 + b 2) + ls (a 1 + b 3) + ls (a 0 + b 3) + ls (a 1 + b 2)) -
        2 * (ls (b 1) + ls (b 0)))) ∧
    (2 * |v 1| * log (expNeg X 0 2) =
      v 1 * (ls (a 1 + b 2) + ls (a 3 + b 0) + ls (a 1 + b 0) + ls (a 3 + b 2) +
        2 * (ls (a 0) + ls (a 2)) -
        (ls (a 0 + b 1) + ls (a 2 + b 3) + ls (a 0 + b 3) + ls (a 2 + b 1)) -
        2 * (ls (b 2) + ls (b 0)))) ∧
    (2 * |v 2| * log (expNeg X 0 3) =
      v 2 * (ls (a 1 + b 2) + ls (a 2 + b 1) + ls (a 1 + b 1) + ls (a 2 + b 2) +
        2 * (ls (a 0) + ls (a 3)) -
        (ls (a 0 + b 0) + ls (a 3 + b 3) + ls (a 0 + b 3) + ls (a 3 + b 0)) -
        2 * (ls (b 2) + ls (b 1)))) ∧
    (2 * |v 5| * log (expNeg X 1 2) =
      v 5 * (ls (a 0 + b 2) + ls (a 3 + b 1) + ls (a 0 + b 1) + ls (a 3 + b 2) +
        2 * (ls (a 1) + ls (a 2)) -
        (ls (a 1 + b 0) + ls (a 2 + b 3) + ls (a 1 + b 3) + ls (a 2 + b 0)) -
        2 * (ls (b 2) + ls (b 1)))) ∧
    (2 * |v 4| * log (expNeg X 1 3) =
      v 4 * (ls (a 0 + b 2) + ls (a 2 + b 0) + ls (a 0 + b 0) + ls (a 2 + b 2) +
        2 * (ls (a 1) + ls (a 3)) -
        (ls (a 1 + b 1) + ls (a 3 + b 3) + ls (a 1 + b 3) + ls (a 3 + b 1)) -
        2 * (ls (b 2) + ls (b 0)))) ∧
    (2 * |v 3| * log (expNeg X 2 3) =
      v 3 * (ls (a 0 + b 1) + ls (a 1 + b 0) + ls (a 0 + b 0) + ls (a 1 + b 1) +
        2 * (ls (a 2) + ls (a 3)) -
        (ls (a 2 + b 2) + ls (a 3 + b 3) + ls (a 2 + b 3) + ls (a 3 + b 2)) -
        2 * (ls (b 1) + ls (b 0)))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have k0 : -cos (a 2 + a 3 + (b 1 + b 0)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 2 + a 3 + (b 1 + b 0) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k1 : -cos (a 1 + a 3 + (b 2 + b 0)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 1 + a 3 + (b 2 + b 0) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k2 : -cos (a 1 + a 2 + (b 2 + b 1)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 1 + a 2 + (b 2 + b 1) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k4 : -cos (a 0 + a 2 + (b 2 + b 0)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 0 + a 2 + (b 2 + b 0) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k5 : -cos (a 0 + a 3 + (b 2 + b 1)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 0 + a 3 + (b 2 + b 1) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k3 : -cos (a 0 + a 1 + (b 1 + b 0)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 0 + a 1 + (b 1 + b 0) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    refine edge_core' h hcrit hX 0 1 2 3 1 0 2 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 0) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 0, show dbl a b 0 = a 2 + a 3 + (b 0 + b 1) from rfl]; ring
    · rw [k0, k1, k2,
      show gcof X 0 0 = 1 - X 2 ^ 2 - X 1 ^ 2 - X 0 ^ 2 - 2 * X 2 * X 1 * X 0 from rfl]; ring
    · rw [k0, k4, k5,
      show gcof X 1 1 = 1 - X 4 ^ 2 - X 5 ^ 2 - X 0 ^ 2 - 2 * X 4 * X 5 * X 0 from rfl]; ring
    · rw [k0, k4, k5, k1, k2, k3,
      show gcof X 0 1 = (X 4 + X 0 * X 5) * (X 2 + X 0 * X 1) + (1 - X 0 ^ 2) * (X 5 * X 1 + X 3)
        from rfl]
  · have k1 : -cos (a 1 + a 3 + (b 2 + b 0)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 1 + a 3 + (b 2 + b 0) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k0 : -cos (a 2 + a 3 + (b 1 + b 0)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 2 + a 3 + (b 1 + b 0) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k2 : -cos (a 2 + a 1 + (b 1 + b 2)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 2 + a 1 + (b 1 + b 2) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k3 : -cos (a 0 + a 1 + (b 1 + b 0)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 0 + a 1 + (b 1 + b 0) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k5 : -cos (a 0 + a 3 + (b 1 + b 2)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 0 + a 3 + (b 1 + b 2) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k4 : -cos (a 0 + a 2 + (b 2 + b 0)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 0 + a 2 + (b 2 + b 0) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    refine edge_core' h hcrit hX 0 2 1 3 2 0 1 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 1) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 1, show dbl a b 1 = a 1 + a 3 + (b 0 + b 2) from rfl]; ring
    · rw [k1, k0, k2,
      show gcof X 0 0 = 1 - X 2 ^ 2 - X 1 ^ 2 - X 0 ^ 2 - 2 * X 2 * X 1 * X 0 from rfl]; ring
    · rw [k1, k3, k5,
      show gcof X 2 2 = 1 - X 3 ^ 2 - X 5 ^ 2 - X 1 ^ 2 - 2 * X 3 * X 5 * X 1 from rfl]; ring
    · rw [k1, k3, k5, k0, k2, k4,
      show gcof X 0 2 = (X 3 + X 1 * X 5) * (X 2 + X 1 * X 0) + (1 - X 1 ^ 2) * (X 5 * X 0 + X 4)
        from rfl]
  · have k2 : -cos (a 1 + a 2 + (b 2 + b 1)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 1 + a 2 + (b 2 + b 1) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k0 : -cos (a 3 + a 2 + (b 0 + b 1)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 3 + a 2 + (b 0 + b 1) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k1 : -cos (a 3 + a 1 + (b 0 + b 2)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 3 + a 1 + (b 0 + b 2) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k3 : -cos (a 0 + a 1 + (b 0 + b 1)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 0 + a 1 + (b 0 + b 1) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k4 : -cos (a 0 + a 2 + (b 0 + b 2)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 0 + a 2 + (b 0 + b 2) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k5 : -cos (a 0 + a 3 + (b 2 + b 1)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 0 + a 3 + (b 2 + b 1) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    refine edge_core' h hcrit hX 0 3 1 2 2 1 0 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 2) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 2, show dbl a b 2 = a 1 + a 2 + (b 1 + b 2) from rfl]; ring
    · rw [k2, k0, k1,
      show gcof X 0 0 = 1 - X 2 ^ 2 - X 1 ^ 2 - X 0 ^ 2 - 2 * X 2 * X 1 * X 0 from rfl]; ring
    · rw [k2, k3, k4,
      show gcof X 3 3 = 1 - X 3 ^ 2 - X 4 ^ 2 - X 2 ^ 2 - 2 * X 3 * X 4 * X 2 from rfl]; ring
    · rw [k2, k3, k4, k0, k1, k5,
      show gcof X 0 3 = (X 3 + X 2 * X 4) * (X 1 + X 2 * X 0) + (1 - X 2 ^ 2) * (X 4 * X 0 + X 5)
        from rfl]
  · have k5 : -cos (a 0 + a 3 + (b 2 + b 1)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 0 + a 3 + (b 2 + b 1) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k0 : -cos (a 2 + a 3 + (b 0 + b 1)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 2 + a 3 + (b 0 + b 1) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k4 : -cos (a 2 + a 0 + (b 0 + b 2)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 2 + a 0 + (b 0 + b 2) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k3 : -cos (a 1 + a 0 + (b 0 + b 1)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 1 + a 0 + (b 0 + b 1) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k1 : -cos (a 1 + a 3 + (b 0 + b 2)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 1 + a 3 + (b 0 + b 2) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k2 : -cos (a 1 + a 2 + (b 2 + b 1)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 1 + a 2 + (b 2 + b 1) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    refine edge_core' h hcrit hX 1 2 0 3 2 1 0 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 5) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 5, show dbl a b 5 = a 0 + a 3 + (b 1 + b 2) from rfl]; ring
    · rw [k5, k0, k4,
      show gcof X 1 1 = 1 - X 4 ^ 2 - X 5 ^ 2 - X 0 ^ 2 - 2 * X 4 * X 5 * X 0 from rfl]; ring
    · rw [k5, k3, k1,
      show gcof X 2 2 = 1 - X 3 ^ 2 - X 5 ^ 2 - X 1 ^ 2 - 2 * X 3 * X 5 * X 1 from rfl]; ring
    · rw [k5, k3, k1, k0, k4, k2,
      show gcof X 1 2 = (X 3 + X 5 * X 1) * (X 4 + X 5 * X 0) + (1 - X 5 ^ 2) * (X 1 * X 0 + X 2)
        from rfl]
  · have k4 : -cos (a 0 + a 2 + (b 2 + b 0)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 0 + a 2 + (b 2 + b 0) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k0 : -cos (a 3 + a 2 + (b 1 + b 0)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 3 + a 2 + (b 1 + b 0) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    have k5 : -cos (a 3 + a 0 + (b 1 + b 2)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 3 + a 0 + (b 1 + b 2) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k3 : -cos (a 1 + a 0 + (b 1 + b 0)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 1 + a 0 + (b 1 + b 0) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k2 : -cos (a 1 + a 2 + (b 1 + b 2)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 1 + a 2 + (b 1 + b 2) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k1 : -cos (a 1 + a 3 + (b 2 + b 0)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 1 + a 3 + (b 2 + b 0) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    refine edge_core' h hcrit hX 1 3 0 2 2 0 1 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 4) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 4, show dbl a b 4 = a 0 + a 2 + (b 0 + b 2) from rfl]; ring
    · rw [k4, k0, k5,
      show gcof X 1 1 = 1 - X 4 ^ 2 - X 5 ^ 2 - X 0 ^ 2 - 2 * X 4 * X 5 * X 0 from rfl]; ring
    · rw [k4, k3, k2,
      show gcof X 3 3 = 1 - X 3 ^ 2 - X 4 ^ 2 - X 2 ^ 2 - 2 * X 3 * X 4 * X 2 from rfl]; ring
    · rw [k4, k3, k2, k0, k5, k1,
      show gcof X 1 3 = (X 3 + X 4 * X 2) * (X 5 + X 4 * X 0) + (1 - X 4 ^ 2) * (X 2 * X 0 + X 1)
        from rfl]
  · have k3 : -cos (a 0 + a 1 + (b 1 + b 0)) = X 3 := by
      rw [hXd, show dbl a b 3 = a 0 + a 1 + (b 1 + b 0) from
        (show a 0 + a 1 + (b 0 + b 1) = _ by ring)]
    have k1 : -cos (a 3 + a 1 + (b 2 + b 0)) = X 1 := by
      rw [hXd, show dbl a b 1 = a 3 + a 1 + (b 2 + b 0) from
        (show a 1 + a 3 + (b 0 + b 2) = _ by ring)]
    have k5 : -cos (a 3 + a 0 + (b 2 + b 1)) = X 5 := by
      rw [hXd, show dbl a b 5 = a 3 + a 0 + (b 2 + b 1) from
        (show a 0 + a 3 + (b 1 + b 2) = _ by ring)]
    have k4 : -cos (a 2 + a 0 + (b 2 + b 0)) = X 4 := by
      rw [hXd, show dbl a b 4 = a 2 + a 0 + (b 2 + b 0) from
        (show a 0 + a 2 + (b 0 + b 2) = _ by ring)]
    have k2 : -cos (a 2 + a 1 + (b 2 + b 1)) = X 2 := by
      rw [hXd, show dbl a b 2 = a 2 + a 1 + (b 2 + b 1) from
        (show a 1 + a 2 + (b 1 + b 2) = _ by ring)]
    have k0 : -cos (a 2 + a 3 + (b 1 + b 0)) = X 0 := by
      rw [hXd, show dbl a b 0 = a 2 + a 3 + (b 1 + b 0) from
        (show a 2 + a 3 + (b 0 + b 1) = _ by ring)]
    refine edge_core' h hcrit hX 2 3 0 1 1 0 2 (by decide) ?_ ?_ ?_ ?_ ?_ (hv 3) ?_ ?_ ?_
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.sum_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [Fin.prod_univ_four]; ring
    · rw [← hd 3, show dbl a b 3 = a 0 + a 1 + (b 0 + b 1) from rfl]; ring
    · rw [k3, k1, k5,
      show gcof X 2 2 = 1 - X 3 ^ 2 - X 5 ^ 2 - X 1 ^ 2 - 2 * X 3 * X 5 * X 1 from rfl]; ring
    · rw [k3, k4, k2,
      show gcof X 3 3 = 1 - X 3 ^ 2 - X 4 ^ 2 - X 2 ^ 2 - 2 * X 3 * X 4 * X 2 from rfl]
    · rw [k3, k4, k2, k1, k5, k0,
      show gcof X 2 3 = (X 4 + X 3 * X 2) * (X 5 + X 3 * X 1) + (1 - X 3 ^ 2) * (X 2 * X 1 + X 0)
        from rfl]

end QOU.HyperbolicVolume.TruncatedTetrahedron
