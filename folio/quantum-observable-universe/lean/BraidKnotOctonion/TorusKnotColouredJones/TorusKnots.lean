import BraidKnotOctonion.TorusKnotColouredJones.TwoStrands

/-!
# The coloured Jones polynomials of the torus knots

The statement of the paper in one theorem, `coloured_jones_torus_knots`: the formula of Rosso and Jones for every coprime pair, the form of
Morton with the symmetry `T(s,t) = T(t,s)`, and the values for the trefoil.

-- Ref: [rosso-jones1993]; [morton1995].
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Finset LaurentPolynomial QOU.MathlibExt.Braid MathlibExt.KashaevJones MathlibExt.TorusJones

/-- **The coloured Jones polynomials of the torus knots.** `N = d + 1` is the colour, `q = T^4`, and `torusBraid n t` is the braid
`(σ_0 ⋯ σ_{n-1})^t` on `n + 1` strands, whose closure is the torus knot `T(n+1, t)`.
1. The formula of Rosso and Jones, with `p = n + 1`: a sum over the weights `y = d - 2x` of the colour.
2. The formula of Morton for `1 < s < t`: `(q^N - 1) J_N = ∑_{j<N} (q^{e₁(j)} - q^{e₂(j)})`, for the braid on `s` strands and for the braid
   on `t` strands.
3. The trefoil: at a unit `u` of a commutative ring the value is Habiro's sum at `q = u^4`, and `[N]` times it is the sum of Rosso and
   Jones over `j ≤ d`. -/
theorem coloured_jones_torus_knots (d : ℕ) :
    (∀ n t : ℕ, 1 ≤ n → t.Coprime (n + 1) →
      jonesPoly (d + 1) ⟨n, torusBraid n t⟩ * (T (2 * ((d + 1 : ℕ) : ℤ)) - T (-(2 * ((d + 1 : ℕ) : ℤ)))) =
        ∑ x : Fin (d + 1), T (t * (((d : ℤ) - 2 * x) * ((n + 1) * (d - 2 * x) - 2)) - (n + 1) * t * (((d + 1 : ℕ) : ℤ) ^ 2 - 1)) *
          (T (2 - 2 * (n + 1) * (d - 2 * x)) - T (2 * (n + 1) * (d - 2 * x) - 2))) ∧
    (∀ s t : ℕ, 1 < s → s < t → s.Coprime t → ∀ n m : ℕ, (n + 1 = s ∧ m = t ∨ n + 1 = t ∧ m = s) →
      (T (4 * ((d + 1 : ℕ) : ℤ)) - 1) * jonesPoly (d + 1) ⟨n, torusBraid n m⟩ =
        ∑ j ∈ range (d + 1), (T (4 * exp₁ s t (d + 1 : ℕ) j) - T (4 * exp₂ s t (d + 1 : ℕ) j))) ∧
    ∀ (A : Type) [CommRing A] (u : Aˣ),
      colouredJones (d + 1) u ⟨1, torusBraid 1 3⟩ = QCalculus.HabiroTrefoilUniversal.habiroSum u (d + 1) ∧
      QCalculus.HabiroTrefoilUniversal.qIntU (u ^ 2) (d + 1) * colouredJones (d + 1) u ⟨1, torusBraid 1 3⟩ =
        QCalculus.HabiroTrefoilUniversal.rjNumer u (d + 1) := by
  refine ⟨fun n t hn hc => ?_, fun s t h1 h2 h3 n m hs => ?_, fun A _ u => colouredJones_trefoil d u⟩
  · rw [jonesPoly_torus hn hc, mul_sum]
    refine sum_congr rfl fun x _ => ?_
    rw [rj, ← mul_assoc, ← T_add, lw, ex, cas]
    congr 2
    push_cast; ring
  · have h4 := congrArg qT4 ((⟨h1, h2, h3⟩ : Good s t).sub_one_mul_torusJones d.succ_pos)
    simp only [map_mul, map_sub, map_one, map_sum, qT4_T] at h4
    rw [jonesPoly_eq_torusJones ⟨h1, h2, h3⟩ d n m hs]
    exact h4

end QOU.Mass.QuantumSl2.Alg
