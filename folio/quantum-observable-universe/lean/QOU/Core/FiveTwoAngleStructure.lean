import QOU.Core.AngledGluing
import QOU.Core.FlatTrefoilGluing
import QOU.Core.RileyIdealTriangulations

/-!
# QOU.Core.FiveTwoAngleStructure: the angle structures of the `5₂` knot complement

The ideal triangulation `ftGluing` of the complement of `5₂` has three tetrahedra (census name
`m015`). Its angle structures with half turn `π` form a polytope, described here over an ordered
commutative ring; `π` is any element of the ring. Write `aᵢ, bᵢ, cᵢ` for the angles `p (i, 0)`,
`p (i, 1)`, `p (i, 2)` of the tetrahedron `i`.

* `isAngled_ftGluing_iff`: the six edge equations say exactly that `2 a₁ = a₀ + a₂` and
  `b₁ = c₀ + c₂`. With the three tetrahedron sums this leaves four free angles.
* `isTangent_comp_iff`: a permutation of the nine angles preserves the linear equations exactly
  when it is the identity or the exchange `swap` of the tetrahedra `0` and `2`. So the symmetry
  group has order two.
* `swap_fixed_iff`: the fixed angle structures form a family with two parameters. Symmetry does not
  single out one of them, as for the figure-eight knot, where the family is a line.
* `four_mul_le`, `eq_of_four_mul_eq`: if every angle is at least `t`, then `4 t ≤ π`, and for
  `4 t = π` the only angle structure is `(t, 2 t, t)` in each tetrahedron. So the smallest angle has
  exactly one maximum. The figure-eight analogue is in `ToricConicOpt.M004AngleStructure`.
* `not_isAngled_flatGluing`: the control. The gluing `flatGluing` has an edge that meets only two
  angles, so it carries no angle structure.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, §3 (angle structures) and §6 (Casson–Rivin programme).
-- Ref: [rivin1994] Ann. of Math. 139 (1994) 553–580.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoAngleStructure

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.AngledGluing
open QOU.Core.RileyIdealTriangulations

/-! ## The edge equations -/

section Edges

variable {n : ℕ} {G : Gluing n} {M : Type*} [AddCommGroup M]

/-- The sum around an edge from a cycle with known length. -/
theorem edgeSum_eq_of_cycleCond {H : Type*} [Group H] {x : Fin n × Fin 3 → M} {θ : M}
    {g : Fin n × Fin 4 → H} {φ : Flag n} {N : ℕ} (h : CycleCond G x θ g φ N) :
    edgeSum G x φ = θ := by
  obtain ⟨hN, hper, hmin, hsum, -⟩ := h
  have e : Function.minimalPeriod G.next φ = N := by
    refine le_antisymm (Function.IsPeriodicPt.minimalPeriod_le hN hper) (not_lt.1 fun hlt => ?_)
    exact hmin _ (Function.IsPeriodicPt.minimalPeriod_pos hN hper) hlt
      Function.iterate_minimalPeriod
  rw [edgeSum, e, hsum]

/-- For the gluing of `5₂`, one equation per listed flag is enough. -/
theorem forall_edgeSum_iff (x : Fin 3 × Fin 3 → M) (θ : M) :
    (∀ φ : Flag 3, φ.2.1 ≠ φ.2.2 → edgeSum ftGluing x φ = θ) ↔
      ∀ r, cycleSum ftGluing x (ftReps r) (ftPeriod r) = θ := by
  have key : ∀ (θ' : M) (r : Fin 6), cycleSum ftGluing x (ftReps r) (ftPeriod r) = θ' →
      CycleCond ftGluing x θ' (fun _ => (1 : Multiplicative ℤ)) (ftReps r) (ftPeriod r) := by
    intro θ' r hr
    have hle : ∀ r, 0 < ftPeriod r ∧ ftPeriod r ≤ 7 := by decide
    exact ⟨(hle r).1, ftGluing_period r, fun m h0 hm =>
      ftGluing_minimal r ⟨m, hm.trans_le (hle r).2⟩ h0 hm, hr, by simp [cycleHol]⟩
  constructor
  · intro h r
    have hr : ∀ r, (ftReps r).2.1 ≠ (ftReps r).2.2 := by decide
    rw [← h _ (hr r), edgeSum_eq_of_cycleCond (key _ r rfl)]
  · intro h φ hφ
    obtain ⟨N, hN⟩ := cycleCond_of_reps ftGluing_wellFormed ftReps ftPeriod 7 ftGluing_cover
      (fun r => key θ r (h r)) φ hφ
    exact edgeSum_eq_of_cycleCond hN

/-- **The linear equations of `5₂`.** Given the sum `ϖ` in every tetrahedron, the sums around all
edges are `ϖ + ϖ` exactly when `a₁ + a₁ = a₀ + a₂` and `b₁ = c₀ + c₂`. -/
theorem edge_equations_iff {x : Fin 3 × Fin 3 → M} {ϖ : M} (ht : ∀ i, ∑ c, x (i, c) = ϖ) :
    (∀ φ : Flag 3, φ.2.1 ≠ φ.2.2 → edgeSum ftGluing x φ = ϖ + ϖ) ↔
      x (1, 0) + x (1, 0) = x (0, 0) + x (2, 0) ∧ x (1, 1) = x (0, 2) + x (2, 2) := by
  rw [forall_edgeSum_iff]
  have h0 := ht 0
  have h1 := ht 1
  have h2 := ht 2
  rw [Fin.sum_univ_three] at h0 h1 h2
  have e0 := cycleSum_eq (G := ftGluing) x (ftReps 0) 7
  have e1 := cycleSum_eq (G := ftGluing) x (ftReps 1) 6
  have e2 := cycleSum_eq (G := ftGluing) x (ftReps 2) 7
  have e3 := cycleSum_eq (G := ftGluing) x (ftReps 3) 6
  have e4 := cycleSum_eq (G := ftGluing) x (ftReps 4) 5
  have e5 := cycleSum_eq (G := ftGluing) x (ftReps 5) 5
  rw [ftGluing_keys_0] at e0
  rw [ftGluing_keys_1] at e1
  rw [ftGluing_keys_2] at e2
  rw [ftGluing_keys_3] at e3
  rw [ftGluing_keys_4] at e4
  rw [ftGluing_keys_5] at e5
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero] at e0 e1 e2 e3 e4 e5
  constructor
  · intro h
    have k1 := e1.symm.trans (h 1)
    have k4 := e4.symm.trans (h 4)
    constructor
    · rw [← sub_eq_zero] at k1 ⊢
      rw [← k1, ← h0]
      nth_rewrite 2 [h0]
      rw [← h2]
      abel
    · rw [← sub_eq_zero] at k4 ⊢
      rw [← k4, ← h0]
      nth_rewrite 2 [h0]
      rw [← h2]
      abel
  · rintro ⟨h3, h4⟩ r
    have q3 := sub_eq_zero.2 h3
    have q4 := sub_eq_zero.2 h4
    have q0 := sub_eq_zero.2 h0
    have q1 := sub_eq_zero.2 h1
    have q2 := sub_eq_zero.2 h2
    rw [← sub_eq_zero]
    fin_cases r
    · refine (congrArg (· - (ϖ + ϖ)) e0).trans ?_
      calc _ = (x (1, 0) + x (1, 1) + x (1, 2) - ϖ) + (x (1, 0) + x (1, 1) + x (1, 2) - ϖ) -
            (x (1, 0) + x (1, 0) - (x (0, 0) + x (2, 0))) -
            (x (1, 1) - (x (0, 2) + x (2, 2))) := by abel
        _ = 0 := by rw [q1, q3, q4]; simp
    · refine (congrArg (· - (ϖ + ϖ)) e1).trans ?_
      calc _ = (x (0, 0) + x (0, 1) + x (0, 2) - ϖ) + (x (2, 0) + x (2, 1) + x (2, 2) - ϖ) +
            (x (1, 0) + x (1, 0) - (x (0, 0) + x (2, 0))) := by abel
        _ = 0 := by rw [q0, q2, q3]; simp
    · refine (congrArg (· - (ϖ + ϖ)) e2).trans ?_
      calc _ = (x (1, 0) + x (1, 1) + x (1, 2) - ϖ) + (x (1, 0) + x (1, 1) + x (1, 2) - ϖ) -
            (x (1, 0) + x (1, 0) - (x (0, 0) + x (2, 0))) -
            (x (1, 1) - (x (0, 2) + x (2, 2))) := by abel
        _ = 0 := by rw [q1, q3, q4]; simp
    · refine (congrArg (· - (ϖ + ϖ)) e3).trans ?_
      calc _ = (x (0, 0) + x (0, 1) + x (0, 2) - ϖ) + (x (2, 0) + x (2, 1) + x (2, 2) - ϖ) +
            (x (1, 0) + x (1, 0) - (x (0, 0) + x (2, 0))) := by abel
        _ = 0 := by rw [q0, q2, q3]; simp
    · refine (congrArg (· - (ϖ + ϖ)) e4).trans ?_
      calc _ = (x (0, 0) + x (0, 1) + x (0, 2) - ϖ) + (x (2, 0) + x (2, 1) + x (2, 2) - ϖ) +
            (x (1, 1) - (x (0, 2) + x (2, 2))) := by abel
        _ = 0 := by rw [q0, q2, q4]; simp
    · refine (congrArg (· - (ϖ + ϖ)) e5).trans ?_
      calc _ = (x (0, 0) + x (0, 1) + x (0, 2) - ϖ) + (x (2, 0) + x (2, 1) + x (2, 2) - ϖ) +
            (x (1, 1) - (x (0, 2) + x (2, 2))) := by abel
        _ = 0 := by rw [q0, q2, q4]; simp

/-- No edge of `5₂` is glued to itself with its direction reversed. -/
theorem noReversedEdge_ftGluing : NoReversedEdge ftGluing := by
  have h7 : ∀ (i : Fin 3) (k l : Fin 4), k ≠ l →
      ∃ j : Fin 7, ftGluing.next^[7] (i, k, l) = ftGluing.next^[j] (i, k, l) := by decide
  have hr : ∀ (i : Fin 3) (k l : Fin 4), k ≠ l →
      ∀ j : Fin 7, ftGluing.next^[j] (i, k, l) ≠ (i, l, k) := by decide
  intro i k l hkl m
  have : ∃ j : Fin 7, ftGluing.next^[m] (i, k, l) = ftGluing.next^[j] (i, k, l) := by
    induction m with
    | zero => exact ⟨0, rfl⟩
    | succ m ih =>
      obtain ⟨j, hj⟩ := ih
      rw [Function.iterate_succ_apply', hj, ← Function.iterate_succ_apply' ftGluing.next]
      rcases Nat.lt_or_ge (j + 1 : ℕ) 7 with h | h
      · exact ⟨⟨j + 1, h⟩, rfl⟩
      · rw [show (j : ℕ).succ = 7 by omega]
        exact h7 i k l hkl
  obtain ⟨j, hj⟩ := this
  rw [hj]
  exact hr i k l hkl j

/-- **The tangent directions** of the polytope. -/
theorem isTangent_ftGluing_iff {w : Fin 3 × Fin 3 → M} : IsTangent ftGluing w ↔
    (∀ i, ∑ c, w (i, c) = 0) ∧ w (1, 0) + w (1, 0) = w (0, 0) + w (2, 0) ∧
      w (1, 1) = w (0, 2) + w (2, 2) := by
  constructor
  · intro h
    exact ⟨h.tet, (edge_equations_iff h.tet).1 fun φ hφ => (h.edge φ hφ).trans (add_zero 0).symm⟩
  · rintro ⟨h, h'⟩
    exact ⟨h, fun φ hφ => ((edge_equations_iff h).2 h' φ hφ).trans (add_zero 0)⟩

end Edges

/-! ## The polytope -/

section Polytope

variable {R : Type*} [CommRing R] [LinearOrder R] {π : R} {p : Fin 3 × Fin 3 → R}

/-- **The polytope of angle structures of `5₂`.** -/
theorem isAngled_ftGluing_iff : IsAngled ftGluing π p ↔
    (∀ i c, 0 < p (i, c)) ∧ (∀ i, ∑ c, p (i, c) = π) ∧ 2 * p (1, 0) = p (0, 0) + p (2, 0) ∧
      p (1, 1) = p (0, 2) + p (2, 2) := by
  simp only [two_mul]
  constructor
  · intro h
    exact ⟨h.pos, h.tet, (edge_equations_iff h.tet).1 fun φ hφ =>
      (h.edge φ hφ).trans (two_mul π)⟩
  · rintro ⟨h, ht, h'⟩
    exact ⟨h, ht, fun φ hφ => ((edge_equations_iff ht).2 h' φ hφ).trans (two_mul π).symm⟩

/-- **The smallest angle is at most a quarter of the half turn.** -/
theorem four_mul_le [IsStrictOrderedRing R] (hp : IsAngled ftGluing π p) {t : R}
    (ht : ∀ x, t ≤ p x) : 4 * t ≤ π := by
  obtain ⟨-, h, -, h1⟩ := isAngled_ftGluing_iff.1 hp
  have := h 1
  rw [Fin.sum_univ_three] at this
  linarith [ht (1, 0), ht (1, 2), ht (0, 2), ht (2, 2)]

/-- **The bound is attained only once**: if all angles are at least `t` and `4 t = π`, every
tetrahedron has the angles `(t, 2 t, t)`. -/
theorem eq_of_four_mul_eq [IsStrictOrderedRing R] (hp : IsAngled ftGluing π p) {t : R}
    (ht : ∀ x, t ≤ p x) (h4 : 4 * t = π) : p = fun x => ![t, 2 * t, t] x.2 := by
  obtain ⟨-, h, h0, h1⟩ := isAngled_ftGluing_iff.1 hp
  have s0 := h 0
  have s1 := h 1
  have s2 := h 2
  rw [Fin.sum_univ_three] at s0 s1 s2
  have a00 := ht (0, 0)
  have a02 := ht (0, 2)
  have a10 := ht (1, 0)
  have a12 := ht (1, 2)
  have a20 := ht (2, 0)
  have a22 := ht (2, 2)
  funext ⟨i, c⟩
  fin_cases i <;> fin_cases c <;> simp <;> linarith

/-- The bound is attained: `(t, 2 t, t)` in every tetrahedron is an angle structure. -/
theorem isAngled_optimum [IsStrictOrderedRing R] {t : R} (ht : 0 < t) :
    IsAngled ftGluing (4 * t) fun x => ![t, 2 * t, t] x.2 := by
  refine isAngled_ftGluing_iff.2 ⟨fun i c => ?_, fun i => ?_, ?_, ?_⟩
  · fin_cases c <;> simp [ht]
  · rw [Fin.sum_univ_three]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    ring
  · simp [two_mul]
  · simp [two_mul]

/-! ## The symmetries -/

/-- The exchange of the tetrahedra `0` and `2`. -/
def swap : Equiv.Perm (Fin 3 × Fin 3) := (Equiv.swap 0 2).prodCongr (Equiv.refl _)

theorem isAngled_swap (hp : IsAngled ftGluing π p) : IsAngled ftGluing π (p ∘ swap) := by
  obtain ⟨h, ht, h0, h1⟩ := isAngled_ftGluing_iff.1 hp
  exact isAngled_ftGluing_iff.2 ⟨fun i c => h _ c, fun i => ht _,
    h0.trans (add_comm _ _), h1.trans (add_comm _ _)⟩

/-- **The fixed angle structures form a family with the two parameters `a, c > 0`,
`a + 2 c < π`.** -/
theorem swap_fixed_iff [IsStrictOrderedRing R] : IsAngled ftGluing π p ∧ p ∘ swap = p ↔
    ∃ a c : R, 0 < a ∧ 0 < c ∧ a + 2 * c < π ∧
      p = fun x => ![![a, π - a - c, c], ![a, 2 * c, π - a - 2 * c], ![a, π - a - c, c]] x.1 x.2 := by
  constructor
  · rintro ⟨hp, hs⟩
    obtain ⟨h, ht, h0, h1⟩ := isAngled_ftGluing_iff.1 hp
    have f : ∀ c, p (2, c) = p (0, c) := fun c => congrFun hs (0, c)
    have s0 := ht 0
    have s1 := ht 1
    rw [Fin.sum_univ_three] at s0 s1
    have f0 := f 0
    have f1 := f 1
    have f2 := f 2
    refine ⟨p (0, 0), p (0, 2), h _ _, h _ _, by linarith [h 1 2], ?_⟩
    funext ⟨i, c⟩
    fin_cases i <;> fin_cases c <;> simp <;> linarith
  · rintro ⟨a, c, ha, hc, h, rfl⟩
    refine ⟨isAngled_ftGluing_iff.2 ⟨fun i j => ?_, fun i => ?_, ?_, ?_⟩, ?_⟩
    · fin_cases i <;> fin_cases j <;> simp <;> linarith
    · rw [Fin.sum_univ_three]
      fin_cases i <;> simp <;> ring
    · simp [two_mul]
    · simp [two_mul]
    · funext ⟨i, j⟩
      fin_cases i <;> rfl

/-- **The control.** The gluing `flatGluing`, whose edges have the exponent rows of the
triangulated trefoil complement, carries no angle structure: one of its edges meets only two
angles, and each angle is smaller than the half turn. -/
theorem not_isAngled_flatGluing [IsStrictOrderedRing R] (q : Fin 2 × Fin 3 → R) :
    ¬ IsAngled flatGluing π q := by
  intro h
  have hc : CycleCond flatGluing q (q (0, 0) + q (1, 1)) (fun _ => (1 : Multiplicative ℤ))
      (0, 0, 1) 2 := by
    refine ⟨two_pos, by decide, fun m h0 h2 => ?_, ?_, by simp [cycleHol]⟩
    · obtain rfl : m = 1 := by omega
      decide
    · have k : (List.range 2).map (fun m => edgeKey (flatGluing.next^[m] (0, 0, 1))) =
          [(0, 0), (1, 1)] := by decide
      rw [cycleSum_eq, k]
      simp
  have e := h.edge (0, 0, 1) (by decide)
  rw [edgeSum_eq_of_cycleCond hc] at e
  have s0 := h.tet 0
  have s1 := h.tet 1
  rw [Fin.sum_univ_three] at s0 s1
  linarith [h.pos 0 1, h.pos 0 2, h.pos 1 0, h.pos 1 2]

end Polytope

section Symmetry

/-- Four tangent directions, as the columns of a table with one row for each angle. -/
def table (x : Fin 3 × Fin 3) : Fin 4 → ℤ :=
  ![![![1, 1, 0, 0], ![-1, -1, -1, -1], ![0, 0, 1, 1]],
    ![![1, 0, 0, 0], ![0, 0, 2, 0], ![-1, 0, -2, 0]],
    ![![1, -1, 0, 0], ![-1, 1, -1, 1], ![0, 0, 1, -1]]] x.1 x.2

private theorem table_tangent {R : Type*} [CommRing R] (j : Fin 4) :
    IsTangent ftGluing fun x => (table x j : R) := by
  have h1 : ∀ j i, ∑ c, table (i, c) j = 0 := by decide
  have h2 : ∀ j, table (1, 0) j + table (1, 0) j = table (0, 0) j + table (2, 0) j := by decide
  have h3 : ∀ j, table (1, 1) j = table (0, 2) j + table (2, 2) j := by decide
  refine isTangent_ftGluing_iff.2 ⟨fun i => ?_, ?_, ?_⟩
  · simpa using congrArg (Int.cast : ℤ → R) (h1 j i)
  · simpa using congrArg (Int.cast : ℤ → R) (h2 j)
  · simpa using congrArg (Int.cast : ℤ → R) (h3 j)

/-- **The symmetry group has order two.** A permutation of the nine angles carries tangent
directions to tangent directions exactly when it is the identity or `swap`. -/
theorem isTangent_comp_iff {R : Type*} [CommRing R] [CharZero R]
    (σ : Equiv.Perm (Fin 3 × Fin 3)) :
    (∀ w : Fin 3 × Fin 3 → R, IsTangent ftGluing w → IsTangent ftGluing (w ∘ σ)) ↔
      σ = 1 ∨ σ = swap := by
  constructor
  · intro h
    have k := fun j => isTangent_ftGluing_iff.1 (h _ (table_tangent j))
    have k1 : ∀ i j, table (σ (i, 0)) j + table (σ (i, 1)) j + table (σ (i, 2)) j = 0 := by
      intro i j
      have := (k j).1 i
      rw [Fin.sum_univ_three] at this
      refine Int.cast_injective (α := R) ?_
      simpa using this
    have k2 : ∀ j, table (σ (1, 0)) j + table (σ (1, 0)) j =
        table (σ (0, 0)) j + table (σ (2, 0)) j := fun j =>
      Int.cast_injective (α := R) (by simpa using (k j).2.1)
    have k3 : ∀ j, table (σ (1, 1)) j = table (σ (0, 2)) j + table (σ (2, 2)) j :=
      fun j => Int.cast_injective (α := R) (by simpa using (k j).2.2)
    have inj : ∀ {x y}, x ≠ y → σ x ≠ σ y := fun hxy he => hxy (σ.injective he)
    -- the only relations of these two shapes between rows of the table
    have r2 : ∀ x y z, y ≠ z → (∀ j, table x j + table x j = table y j + table z j) →
        x = (1, 0) ∧ (y = (0, 0) ∧ z = (2, 0) ∨ y = (2, 0) ∧ z = (0, 0)) := by decide
    have r3 : ∀ x y z, y ≠ z → (∀ j, table x j = table y j + table z j) →
        x = (1, 1) ∧ (y = (0, 2) ∧ z = (2, 2) ∨ y = (2, 2) ∧ z = (0, 2)) := by decide
    have r1 : ∀ x y z, (∀ j, table x j + table y j + table z j = 0) → x ≠ y → y ≠ z → x ≠ z →
        x.1 = y.1 ∧ y.1 = z.1 := by decide
    obtain ⟨a1, a⟩ := r2 _ _ _ (inj (by decide)) k2
    obtain ⟨b1, b⟩ := r3 _ _ _ (inj (by decide)) k3
    have t := fun i => r1 _ _ _ (k1 i) (inj (by simp)) (inj (by simp)) (inj (by simp))
    -- the middle angle of each tetrahedron is the one that is left
    have mid : ∀ i i', σ (i, 0) = (i', 0) → σ (i, 2) = (i', 2) → σ (i, 1) = (i', 1) := by
      intro i i' h0 h2
      have t1 := (t i).1
      have n0 : σ (i, 0) ≠ σ (i, 1) := inj (by simp)
      have n2 : σ (i, 1) ≠ σ (i, 2) := inj (by simp)
      rw [h0] at t1 n0
      rw [h2] at n2
      generalize σ (i, 1) = y at t1 n0 n2 ⊢
      clear h0 h2
      revert i' y
      decide
    have c1 : σ (1, 2) = (1, 2) := by
      have t1 := (t 1).2
      have n0 : σ (1, 0) ≠ σ (1, 2) := inj (by decide)
      have n1 : σ (1, 1) ≠ σ (1, 2) := inj (by decide)
      rw [b1] at t1 n1
      rw [a1] at n0
      generalize σ (1, 2) = y at t1 n0 n1 ⊢
      revert y
      decide
    have q : ∀ i, (σ (i, 0)).1 = (σ (i, 2)).1 := fun i => (t i).1.trans (t i).2
    rcases a with ⟨a0, a2⟩ | ⟨a0, a2⟩ <;> rcases b with ⟨b0, b2⟩ | ⟨b0, b2⟩
    · left
      ext1 ⟨i, c⟩
      fin_cases i <;> fin_cases c
      exacts [a0, mid 0 0 a0 b0, b0, a1, b1, c1, a2, mid 2 2 a2 b2, b2]
    · exact absurd (q 0) (by rw [a0, b0]; decide)
    · exact absurd (q 0) (by rw [a0, b0]; decide)
    · right
      ext1 ⟨i, c⟩
      fin_cases i <;> fin_cases c
      exacts [a0, mid 0 2 a0 b0, b0, a1, b1, c1, a2, mid 2 0 a2 b2, b2]
  · rintro (rfl | rfl) w hw
    · exact hw
    · obtain ⟨ht, h0, h1⟩ := isTangent_ftGluing_iff.1 hw
      exact isTangent_ftGluing_iff.2 ⟨fun i => ht _, h0.trans (add_comm _ _),
        h1.trans (add_comm _ _)⟩

end Symmetry

end QOU.Core.FiveTwoAngleStructure
