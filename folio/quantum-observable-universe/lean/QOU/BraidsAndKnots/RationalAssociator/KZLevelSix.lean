import QOU.BraidsAndKnots.RationalAssociator.ExplicitLevelSixAlg
import QOU.BraidsAndKnots.RationalAssociator.KZLevelFive

/-!
# The KZ hypothesis at level `6`

The cited result `KZAssociatorExists K` (Drinfeld 1991 §5; Drinfeld 1990 §2) asserts that for
every `N ≥ 2` there is a `K`-associator modulo `N` for `expHalfTrunc N`, group-like modulo
`FF2K K N`. `KZLevelFive.lean` proves the levels `2` to `5`; this file proves level `6`.

* `assocU4_six`: the level-`5` associator
  `Φ₅ = 1 + L/24 + L²/1152 − [X,[X,L]]/1440 − [Y,[X,L]]/5760 − [Y,[Y,L]]/1440`, `L = [X, Y]`,
  is already a rational associator modulo `6` for `expHalfTrunc 6`. Its degree-`5` part may be
  taken to be `0`: `Φ₅` is even (it has only even-degree terms), so in degree `5` inversion and
  the pentagon hold trivially, and the degree-`5` hexagon, which involves the odd terms of
  `exp(x/2)`, holds by `hexagon6`. The degree-`5` linear system for `Φ₅ + x`, `x` homogeneous
  of degree `5` in the `32` words, has rank `31`: its solutions are `x = 0` plus a
  one-dimensional kernel.
* `GL_six`: `Φ₅` is group-like modulo `FF2 6`.
* `kzLevel_six`, `kzAssociatorExists_le_six`: the base change to every commutative `ℚ`-algebra `K`,
and the
  levels `2` to `6` packaged. The levels `N ≥ 7` remain the named hypothesis
  `KZAssociatorExists`.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct Friedrichs

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-! ### In `U4 6` -/

theorem trunc6_fil {S : Set (U4 6)} (hS : ∀ w ∈ S, w ∈ Fil 6 1) : Trunc6 S :=
  fun hx hy hz hw hv hu => eq_zero_of_mem_Fil (mul_mem_Fil' (a := 1) (b := 5) (c := 6) rfl
    (hS _ hx) (mul_mem_Fil' (a := 1) (b := 4) (c := 5) rfl (hS _ hy)
      (mul_mem_Fil' (a := 1) (b := 3) (c := 4) rfl (hS _ hz)
        (mul_mem_Fil' (a := 1) (b := 2) (c := 3) rfl (hS _ hw)
          (mul_mem_Fil' (a := 1) (b := 1) (c := 2) rfl (hS _ hv) (hS _ hu))))))

theorem eval_expHalfTrunc_six {R : Type*} [Ring R] [Algebra ℚ R] (x : R) :
    eval x 0 (expHalfTrunc 6) = expHalf6 x := by
  simp only [expHalfTrunc, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, map_add,
    map_smul, map_pow, eval_X, expHalf6]
  norm_num [Nat.factorial, pow_succ, mul_assoc]

theorem inv512_six : Inv512 (Fil 6 1) phi5Poly := fun a b ha hb => by
  rw [eval_phi5Poly, eval_phi5Poly]
  refine inversion6 (trunc6_fil ?_)
  intro w hw; rcases hw with rfl | rfl <;> assumption

theorem hexagon_six : Hexagon phi5Poly (expHalfTrunc 6) (t 6 0) (t 6 1) (t 6 3) := by
  have dk := dk4 6
  have c1 : Commute (t 6 0) (t 6 3 + t 6 1) := by rw [add_comm]; exact dk.n12_3
  have c2 : Commute (t 6 1) (t 6 3 + t 6 0) := by rw [add_comm]; exact dk.n13_2
  unfold Hexagon
  simp only [eval_phi5Poly, eval_expHalfTrunc_six]
  refine hexagon6 (trunc6_fil ?_) (rule_of_commute_w c1) (rule_of_commute_w c2)
    (rule_of_commute c1) (rule_of_commute c2)
  intro w hw; rcases hw with rfl | rfl | rfl <;> exact t_mem_Fil_one _

theorem u2_mem_Fil6 {a b : U4 6} (ha : a ∈ Fil 6 1) (hb : b ∈ Fil 6 1) :
    u2 a b ∈ Fil 6 2 := by
  have h : a * b - b * a ∈ Fil 6 2 :=
    sub_mem (mul_mem_Fil' (a := 1) (b := 1) (c := 2) rfl ha hb)
      (mul_mem_Fil' (a := 1) (b := 1) (c := 2) rfl hb ha)
  exact Submodule.smul_mem (Fil 6 2) (1 / 24 : ℚ) h

theorem q4_mem_Fil6 {a b : U4 6} (ha : a ∈ Fil 6 1) (hb : b ∈ Fil 6 1) :
    q4 a b ∈ Fil 6 4 := by
  have := eval_mem_Fil ha hb phi5Deg4_mem_FF
  rwa [eval_phi5Deg4] at this

theorem mul_eq_zero_Fil6 {i j : ℕ} (hij : 6 ≤ i + j) {x y : U4 6}
    (hx : x ∈ Fil 6 i) (hy : y ∈ Fil 6 j) : x * y = 0 := by
  have h : x * y ∈ Fil 6 (i + j) := mul_mem_Fil' (a := i) (b := j) (c := i + j) rfl hx hy
  exact eq_zero_of_mem_Fil (N := 6) (SetLike.le_def.mp (Fil_anti (N := 6) hij) h)

/-- The pentagon modulo `6`: since `Φ₅` is even, the products that vanish are the same as
modulo `5` (all of degree `≥ 6`), and the remaining identity is `pentagon5_lin`. -/
theorem pentagon_six : Pentagon phi5Poly (t 6 0) (t 6 1) (t 6 3) (t 6 4) (t 6 5) := by
  have dk := dk4 6
  have c1 : Commute (t 6 0) (t 6 3 + t 6 1) := by rw [add_comm]; exact dk.n12_3
  have c2 : Commute (t 6 1) (t 6 3 + t 6 0) := by rw [add_comm]; exact dk.n13_2
  have a1 : t 6 0 ∈ Fil 6 1 := t_mem_Fil_one _
  have b1 : t 6 3 + t 6 4 ∈ Fil 6 1 := add_mem (t_mem_Fil_one _) (t_mem_Fil_one _)
  have a2 : t 6 1 + t 6 3 ∈ Fil 6 1 := add_mem (t_mem_Fil_one _) (t_mem_Fil_one _)
  have b2 : t 6 5 ∈ Fil 6 1 := t_mem_Fil_one _
  have a3 : t 6 3 ∈ Fil 6 1 := t_mem_Fil_one _
  have a4 : t 6 0 + t 6 1 ∈ Fil 6 1 := add_mem (t_mem_Fil_one _) (t_mem_Fil_one _)
  have b4 : t 6 4 + t 6 5 ∈ Fil 6 1 := add_mem (t_mem_Fil_one _) (t_mem_Fil_one _)
  unfold Pentagon
  simp only [eval_phi5Poly, phi5]
  rw [mul_two_of
    (mul_eq_zero_Fil6 (i := 2) (j := 4) (by norm_num) (u2_mem_Fil6 a1 b1) (q4_mem_Fil6 a2 b2))
    (mul_eq_zero_Fil6 (i := 4) (j := 2) (by norm_num) (q4_mem_Fil6 a1 b1) (u2_mem_Fil6 a2 b2))
    (mul_eq_zero_Fil6 (i := 4) (j := 4) (by norm_num) (q4_mem_Fil6 a1 b1) (q4_mem_Fil6 a2 b2))]
  rw [mul_two_of
    (mul_eq_zero_Fil6 (i := 2) (j := 4) (by norm_num) (u2_mem_Fil6 a3 b2) (q4_mem_Fil6 a4 b4))
    (mul_eq_zero_Fil6 (i := 4) (j := 2) (by norm_num) (q4_mem_Fil6 a3 b2) (u2_mem_Fil6 a4 b4))
    (mul_eq_zero_Fil6 (i := 4) (j := 4) (by norm_num) (q4_mem_Fil6 a3 b2) (q4_mem_Fil6 a4 b4))]
  have hPP : u2 (t 6 3) (t 6 5) * u2 (t 6 0 + t 6 1) (t 6 4 + t 6 5) ∈ Fil 6 4 :=
    mul_mem_Fil' (a := 2) (b := 2) (c := 4) rfl (u2_mem_Fil6 a3 b2) (u2_mem_Fil6 a4 b4)
  rw [mul_three_of
    (mul_eq_zero_Fil6 (i := 2) (j := 4) (by norm_num) (u2_mem_Fil6 a3 b2) (q4_mem_Fil6 a1 a3))
    (mul_eq_zero_Fil6 (i := 4) (j := 2) (by norm_num) (q4_mem_Fil6 a3 b2) (u2_mem_Fil6 a1 a3))
    (mul_eq_zero_Fil6 (i := 4) (j := 4) (by norm_num) (q4_mem_Fil6 a3 b2) (q4_mem_Fil6 a1 a3))
    (mul_eq_zero_Fil6 (i := 2) (j := 4) (by norm_num) (u2_mem_Fil6 a4 b4) (q4_mem_Fil6 a1 a3))
    (mul_eq_zero_Fil6 (i := 4) (j := 2) (by norm_num) (q4_mem_Fil6 a4 b4) (u2_mem_Fil6 a1 a3))
    (mul_eq_zero_Fil6 (i := 4) (j := 4) (by norm_num) (q4_mem_Fil6 a4 b4) (q4_mem_Fil6 a1 a3))
    (mul_eq_zero_Fil6 (i := 4) (j := 2) (by norm_num) hPP (u2_mem_Fil6 a1 a3))
    (mul_eq_zero_Fil6 (i := 4) (j := 4) (by norm_num) hPP (q4_mem_Fil6 a1 a3))]
  have key := pentagon5_lin (t14 := t 6 2)
    (rule_of_commute_w dk.n14_2) (rule_of_commute dk.n14_2)
    (rule_of_commute_w dk.n24_1) (rule_of_commute dk.n24_1)
    (rule_of_commute' dk.f12_34.symm) dk.f12_34.eq
    (rule_of_commute_w dk.n14_3) (rule_of_commute dk.n14_3)
    (rule_of_commute_w dk.n34_1) (rule_of_commute dk.n34_1)
    (rule_of_commute' dk.f13_24.symm) dk.f13_24.eq
    (rule_of_commute' dk.f14_23) dk.f14_23.symm.eq
    (rule_of_commute_w dk.n24_3) (rule_of_commute dk.n24_3)
    (rule_of_commute_w dk.n34_2) (rule_of_commute dk.n34_2)
    (rule_of_commute_w c1) (rule_of_commute c1)
    (rule_of_commute_w c2) (rule_of_commute c2)
  exact glue5 key

/-- **A rational associator modulo `6`** for the level-`6` exponential: `Φ₅` itself. -/
theorem assocU4_six : AssocU4 6 (expHalfTrunc 6) phi5Poly where
  const := assocU4_five.const
  inv := inv512_six
  hex := hexagon_six
  pent := pentagon_six

/-! ### Group-likeness -/

/-- The group-likeness defect of `Φ₅` in degrees `≤ 5` cancels exactly: the defect of
`1 + L/24` is cancelled by the primitive defect of the degree-`4` part. -/
theorem glDefect_phiPoly_add_primDef_phi5Deg4 :
    glDefect (phiPoly (1 / 24)) + primDef phi5Deg4 = 0 := by
  have hp : cop LXY = LXY ⊗ₜ 1 + 1 ⊗ₜ LXY := isPrimitive_commXY
  have hX := isPrimitive_ι 0
  have hY := isPrimitive_ι 1
  have hLp : IsPrimitive LXY := isPrimitive_commXY
  have p1 := (isPrimitive_iff _).1 (brF_isPrimitive hX (brF_isPrimitive hX hLp))
  have p2 := (isPrimitive_iff _).1 (brF_isPrimitive hY (brF_isPrimitive hX hLp))
  have p3 := (isPrimitive_iff _).1 (brF_isPrimitive hY (brF_isPrimitive hY hLp))
  rw [phi5Deg4, map_sub, map_sub, map_sub, map_smul, map_smul, map_smul, map_smul, p1, p2, p3,
    primDef_apply, glDefect, show phiPoly (1 / 24) = 1 + (1 / 24 : ℚ) • LXY from rfl]
  rw [map_add, map_one, map_smul, map_mul, hp]
  simp only [add_tmul, tmul_add, ← smul_tmul', tmul_smul, smul_add, smul_smul, mul_add, add_mul,
    Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, Algebra.TensorProduct.one_def,
    smul_zero, sub_zero]
  module

/-- **`Φ₅` is group-like modulo `FF2 6`.** -/
theorem GL_six : GL 6 phi5Poly := by
  set P : F2 := phiPoly (1 / 24)
  set x : F2 := phi5Deg4
  have hP : P - 1 ∈ FF 2 := by
    rw [show P - 1 = (1 / 24 : ℚ) • LXY by simp [P, phiPoly]]
    exact Submodule.smul_mem _ _ commutator_mem_FF2
  have hx : x ∈ FF 4 := phi5Deg4_mem_FF
  have e : glDefect (P + x) =
      (glDefect P + primDef x) - ((P - 1) ⊗ₜ x + x ⊗ₜ (P - 1) + x ⊗ₜ x) := by
    simp only [glDefect, primDef_apply, map_add, add_tmul, tmul_add, sub_tmul, tmul_sub]
    abel
  rw [gl_iff_glDefect, phi5Poly, e, glDefect_phiPoly_add_primDef_phi5Deg4, zero_sub]
  refine neg_mem (add_mem (add_mem ?_ ?_) ?_)
  · exact tmul_mem_FF2 (i := 2) (j := 4) hP hx
  · exact tmul_mem_FF2 (i := 4) (j := 2) hx hP
  · exact FF2_anti (by norm_num : 6 ≤ 4 + 4) (tmul_mem_FF2 hx hx)

/-- **Level `6`, unconditionally**: a rational associator modulo `6` for `expHalfTrunc 6`,
group-like modulo `FF2 6`. -/
theorem exists_assoc_GL_six : ∃ Φ : F2, AssocU4 6 (expHalfTrunc 6) Φ ∧ GL 6 Φ :=
  ⟨phi5Poly, assocU4_six, GL_six⟩

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- **The KZ hypothesis at level `6`.** Over every commutative `ℚ`-algebra `K` there is a group-like
`K`-associator modulo `6` for `expHalfTrunc 6`: the base change of `Φ₅`. -/
theorem kzLevel_six :
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K 6 (expHalfTrunc 6) Ψ ∧ GLK K 6 Ψ :=
  ⟨(1 : K) ⊗ₜ phi5Poly, assocK_of_assocU4 assocU4_six, GLK_of_GL GL_six⟩

variable (K) in
/-- **The KZ hypothesis at levels `2` to `6`.** For every commutative `ℚ`-algebra `K` and every
`N` with `2 ≤ N ≤ 6` there is a `K`-associator modulo `N` for `expHalfTrunc N`, group-like
modulo `FF2K K N`. -/
theorem kzAssociatorExists_le_six : ∀ N : ℕ, 2 ≤ N → N ≤ 6 →
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ := by
  intro N h2 h6
  rcases Nat.lt_or_ge N 6 with h | h
  · exact kzAssociatorExists_le_five K N h2 (by omega)
  · obtain rfl : N = 6 := by omega
    exact kzLevel_six

end QOU.BraidsAndKnots.RationalAssociator
