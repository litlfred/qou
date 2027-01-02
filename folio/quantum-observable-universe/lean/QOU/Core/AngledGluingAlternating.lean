import MathlibExt.TorsionFreeCoordinates
import QOU.Core.NeumannGluingEquations

/-!
# The symplectic relation for an alternating form

Let `x` be a tangent direction of a gluing of ideal tetrahedra, with values in a torsion-free abelian
group `V`, and let `B` be an alternating biadditive form on `V` with values in any abelian group `A`.

* `two_nsmul_sum_alternating`: `2 Σᵢ B(x(i,0), x(i,1)) = Σⱼ B(x(l j), x(m j))` for a symplectic basis
  `l j`, `m j` of the homology of the vertex links.
* `sum_alternating_eq_zero`: if `x` has no periods, then `Σᵢ B(x(i,0), x(i,1)) = 0`.

With `V` the additive group of the complex numbers and `B(u, v) = u ∧ v` this is the statement that
the complex Dehn invariant of an ideal triangulation vanishes when the cusps are complete.

The proof takes integral coordinates of `x`. Each coordinate is a tangent direction with integral
values, so the relation of Neumann and Zagier applies to every pair of coordinates.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, Lemma 3.2.
-/

set_option autoImplicit false

namespace QOU.Core.NeumannGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.AngledGluing Finset

variable {n : ℕ} {G : Gluing n} {V A : Type*} [AddCommGroup V] [AddCommGroup A]

/-- A symmetric combination of the values of an alternating form is `0`. -/
theorem sum_symmetric_alternating {r : ℕ} (B : V →+ V →+ A) (hB : ∀ v, B v v = 0) (e : Fin r → V)
    (d : Fin r → Fin r → ℤ) (hd : ∀ a b, d a b = d b a) :
    ∑ a, ∑ b, d a b • B (e a) (e b) = 0 := by
  have ha : ∀ u v, B u v + B v u = 0 := fun u v => by
    have := hB (u + v)
    simpa only [map_add, AddMonoidHom.add_apply, hB, zero_add, add_zero, add_comm] using this
  refine (Fintype.sum_prod_type' fun a b => d a b • B (e a) (e b)).symm.trans ?_
  refine sum_involution (fun p _ => p.swap) (fun p _ => ?_) (fun p _ hp e' => hp ?_)
    (fun _ _ => mem_univ _) fun _ _ => rfl
  · show d p.1 p.2 • B (e p.1) (e p.2) + d p.2 p.1 • B (e p.2) (e p.1) = 0
    rw [hd p.2, ← smul_add, ha, smul_zero]
  · have : p.2 = p.1 := congrArg Prod.fst e'
    rw [this, hB, smul_zero]

private theorem apply_sum_sum {r : ℕ} (B : V →+ V →+ A) (e : Fin r → V) (s t : Fin r → ℤ) :
    B (∑ a, s a • e a) (∑ b, t b • e b) = ∑ a, ∑ b, (s a * t b) • B (e a) (e b) := by
  simp only [map_sum, map_zsmul, AddMonoidHom.finset_sum_apply, AddMonoidHom.zsmul_apply, smul_sum,
    mul_smul]
  rw [sum_comm]
  exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => smul_comm _ _ _

variable [IsAddTorsionFree V] {x : Fin n × Fin 3 → V}

/-- The coordinates of a tangent direction are tangent directions. -/
theorem exists_tangent_coordinates (h : G.WellFormed) (hx : IsTangent G x) :
    ∃ (r : ℕ) (e : Fin r → V) (c : Fin r → Fin n × Fin 3 → ℤ), (∀ k, x k = ∑ a, c a k • e a) ∧
      (∀ a, IsTangent G (c a)) ∧ (∀ C : (linkSides h).Curve,
        C.eval (linkCochain x) = ∑ a, C.eval (linkCochain (c a)) • e a) ∧
      ∀ m : Fin r → ℤ, ∑ a, m a • e a = 0 → m = 0 := by
  obtain ⟨r, e, c, hc, h0⟩ := AddCommGroup.exists_int_coordinates x
  have hE : ∀ φ, edgeSum G x φ = ∑ a, edgeSum G (fun k => c k a) φ • e a := fun φ => by
    simp only [edgeSum, cycleSum_eq_sum_range, sum_smul, hc]
    exact sum_comm
  refine ⟨r, e, fun a k => c k a, hc, fun a => ⟨fun i => ?_, fun φ hφ => ?_⟩, fun C => ?_, h0⟩
  · refine congrFun (h0 (fun a => ∑ j, c (i, j) a) ?_) a
    rw [← hx.tet i]
    simp only [hc, sum_smul]
    exact sum_comm
  · exact congrFun (h0 (fun a => edgeSum G (fun k => c k a) φ) ((hE φ).symm.trans (hx.edge φ hφ))) a
  · simp only [Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, sum_smul, hc, smul_sum,
      smul_assoc]
    exact sum_comm

variable {ι : Type*} [Fintype ι]

private theorem omega_int (h : G.WellFormed) {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℤ l m) {y z : Fin n × Fin 3 → ℤ} (hy : IsTangent G y)
    (hz : IsTangent G z) : 2 * ∑ i, (y (i, 0) * z (i, 1) - z (i, 0) * y (i, 1)) =
      ∑ j, ((l j).eval (linkCochain y) * (m j).eval (linkCochain z) -
        (l j).eval (linkCochain z) * (m j).eval (linkCochain y)) := by
  have h48 : IsLeftRegular (48 : ℤ) := fun a b e => mul_left_cancel₀ (by decide) e
  have key := hz.symplectic h48 h hB hy
  rw [omega] at key
  refine Eq.trans ?_ (key.trans ?_)
  · exact congrArg _ (sum_congr rfl fun i _ => by ring)
  · exact sum_congr rfl fun j _ => by ring

/-- **The symplectic relation for an alternating form.** -/
theorem two_nsmul_sum_alternating (h : G.WellFormed) {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℤ l m) (B : V →+ V →+ A) (hB0 : ∀ v, B v v = 0)
    (hx : IsTangent G x) : 2 • ∑ i, B (x (i, 0)) (x (i, 1)) =
      ∑ j, B ((l j).eval (linkCochain x)) ((m j).eval (linkCochain x)) := by
  obtain ⟨r, e, c, hc, ht, hev, -⟩ := exists_tangent_coordinates h hx
  have key := sum_symmetric_alternating B hB0 e (fun a b => 2 * ∑ i, c a (i, 0) * c b (i, 1) -
    ∑ j, (l j).eval (linkCochain (c a)) * (m j).eval (linkCochain (c b))) fun a b => by
      have := omega_int h hB (ht a) (ht b)
      simp only [sum_sub_distrib, mul_sub] at this
      linear_combination this
  rw [← sub_eq_zero, ← key]
  simp only [hev, hc, apply_sum_sum, sub_smul, mul_smul, sum_smul, sum_sub_distrib, smul_sum]
  congr 1
  · rw [sum_comm]
    refine sum_congr rfl fun a _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun b _ => sum_congr rfl fun i _ => ?_
    rw [← natCast_zsmul]
    rfl
  · rw [sum_comm]
    exact sum_congr rfl fun a _ => sum_comm

/-- **Without periods the sum of the alternating form is `0`.** -/
theorem sum_alternating_eq_zero (h : G.WellFormed) {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℤ l m) (B : V →+ V →+ A) (hB0 : ∀ v, B v v = 0)
    (hx : IsTangent G x) (hl : ∀ j, (l j).eval (linkCochain x) = 0)
    (hm : ∀ j, (m j).eval (linkCochain x) = 0) : ∑ i, B (x (i, 0)) (x (i, 1)) = 0 := by
  obtain ⟨r, e, c, hc, ht, hev, h0⟩ := exists_tangent_coordinates h hx
  have hl' : ∀ a j, (l j).eval (linkCochain (c a)) = 0 := fun a j =>
    congrFun (h0 (fun a => (l j).eval (linkCochain (c a))) ((hev _).symm.trans (hl j))) a
  have hm' : ∀ a j, (m j).eval (linkCochain (c a)) = 0 := fun a j =>
    congrFun (h0 (fun a => (m j).eval (linkCochain (c a))) ((hev _).symm.trans (hm j))) a
  have key := sum_symmetric_alternating B hB0 e (fun a b => ∑ i, c a (i, 0) * c b (i, 1))
    fun a b => by
      have := omega_int h hB (ht a) (ht b)
      simp only [hl', hm', mul_zero, sub_zero, sum_const_zero] at this
      have := (mul_eq_zero.1 this).resolve_left (by decide)
      rw [sum_sub_distrib] at this
      linear_combination this
  rw [← key]
  simp only [hc, apply_sum_sum, sum_smul]
  rw [sum_comm]
  exact sum_congr rfl fun a _ => sum_comm

end QOU.Core.NeumannGluing
