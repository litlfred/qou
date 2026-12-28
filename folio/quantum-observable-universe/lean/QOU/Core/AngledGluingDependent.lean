import QOU.Core.AngledGluingAlternating
import QOU.Core.SurfaceComponents

/-!
# The Dehn invariant of a tangent direction with dependent periods

Let `x` be a tangent direction of a gluing of ideal tetrahedra, with values in a torsion-free abelian group `V`. Suppose that the periods of `x` along any
two curves on the same vertex link are integral multiples of one element of `V`. Then `Σᵢ B(x(i,0), x(i,1)) = 0` for every alternating biadditive form `B`
(`sum_alternating_eq_zero_of_dep`). The vertex links can be any closed surfaces, and no basis of their homology has to be chosen.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, Lemma 3.2.
-/

set_option autoImplicit false

namespace QOU.Core.NeumannGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Finset

variable {n : ℕ} {G : Gluing n}

/-- **Two tangent directions with proportional periods on every vertex link are orthogonal.** -/
theorem omega_eq_zero_of_dep {R : Type*} [CommRing R] [IsDomain R] [CharZero R] (h : G.WellFormed) {y z : Fin n × Fin 3 → R} (hy : IsTangent G y)
    (hz : IsTangent G z) (H : ∀ C C' : (linkSides h).Curve, (linkSides h).Joined C.start C'.start →
      C.eval (linkCochain y) * C'.eval (linkCochain z) = C'.eval (linkCochain y) * C.eval (linkCochain z)) : omega y z = 0 := by
  obtain ⟨u, hu⟩ := (linkSides h).exists_isPotential (hy.isClosed h).vertex
  have h1 := Sides.IsClosed.pairing_eq_zero two_ne_zero hu (hy.isClosed h) (hz.isClosed h) H
  have h2 := hz.two_mul_vertexArea h hu
  rw [Sides.pairing, hy.area_eq h hz] at h1
  have h3 : (24 : R) * omega y z = 0 := by linear_combination 2 * h1 - 3 * h2
  exact (mul_eq_zero.1 h3).resolve_left (by norm_num)

/-- **The alternating sum vanishes if the periods on every vertex link are dependent.** -/
theorem sum_alternating_eq_zero_of_dep {V A : Type*} [AddCommGroup V] [AddCommGroup A] [IsAddTorsionFree V] {x : Fin n × Fin 3 → V} (h : G.WellFormed)
    (B : V →+ V →+ A) (hB0 : ∀ v, B v v = 0) (hx : IsTangent G x)
    (H : ∀ C C' : (linkSides h).Curve, (linkSides h).Joined C.start C'.start →
      ∃ (ω : V) (a b : ℤ), C.eval (linkCochain x) = a • ω ∧ C'.eval (linkCochain x) = b • ω) : ∑ i, B (x (i, 0)) (x (i, 1)) = 0 := by
  obtain ⟨r, e, c, hc, ht, hev, h0⟩ := exists_tangent_coordinates h hx
  -- the periods of two coordinates are proportional
  have key : ∀ a b, omega (c a) (c b) = 0 := fun a b => omega_eq_zero_of_dep h (ht a) (ht b) fun C C' hj => by
    obtain ⟨ω, s, t, hs, ht'⟩ := H C C' hj
    have h1 : ∀ k, t * C.eval (linkCochain (c k)) = s * C'.eval (linkCochain (c k)) := fun k => by
      refine sub_eq_zero.1 (congrFun (h0 (fun k => t * C.eval (linkCochain (c k)) - s * C'.eval (linkCochain (c k))) ?_) k)
      simp only [sub_smul, mul_smul, sum_sub_distrib, ← smul_sum]
      rw [← hev, ← hev, hs, ht', smul_comm, sub_self]
    by_cases h2 : t = 0
    · by_cases h3 : s = 0
      · have h4 : ∀ C'' : (linkSides h).Curve, C''.eval (linkCochain x) = 0 → ∀ k, C''.eval (linkCochain (c k)) = 0 := fun C'' h5 =>
          congrFun (h0 _ ((hev C'').symm.trans h5))
        simp only [h4 C (by rw [hs, h3, zero_smul]), zero_mul, mul_zero]
      · have h4 : ∀ k, C'.eval (linkCochain (c k)) = 0 := fun k =>
          (mul_eq_zero.1 ((h1 k).symm.trans (by rw [h2, zero_mul]))).resolve_left h3
        rw [h4, h4, zero_mul, mul_zero]
    · refine mul_left_cancel₀ h2 ?_
      linear_combination C'.eval (linkCochain (c b)) * h1 a - C'.eval (linkCochain (c a)) * h1 b
  have hsym := sum_symmetric_alternating B hB0 e (fun a b => ∑ i, c a (i, 0) * c b (i, 1)) fun a b => by
    have := key a b
    rw [omega, sum_sub_distrib] at this
    refine (sub_eq_zero.1 this).symm.trans (sum_congr rfl fun i _ => mul_comm _ _)
  rw [← hsym]
  simp only [hc, map_sum, map_zsmul, AddMonoidHom.finset_sum_apply, AddMonoidHom.zsmul_apply, sum_smul, smul_sum, mul_smul]
  rw [sum_comm]
  refine (sum_congr rfl fun b _ => sum_comm).trans (sum_comm.trans (sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun i _ => ?_))
  first | rfl | exact smul_comm _ _ _

end QOU.Core.NeumannGluing
