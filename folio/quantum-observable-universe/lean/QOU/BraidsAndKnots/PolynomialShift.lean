import QOU.BraidsAndKnots.ShiftOperators
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.Logic.Equiv.Fin.Rotate

/-!
# The pentagon for `q`-shift operators on rational functions

The abstract shift operators of `QOU.BraidsAndKnots.ShiftOperators`, for the rational functions in
`x_0, …, x_r` over a domain `k`: `s_i` exchanges `x_i` and `x_{i+1}`, and `t` maps `x_i` to `x_{i+1}`
for `i < r` and `x_r` to `q x_0`. `pentagon` is the pentagon of the elliptic Hall algebra in the
spherical double affine Hecke algebra of `GL_{r+1}`, for every `r`. Nothing is cited. What is assumed
is that `v`, `q`, all `qⁿ - 1` with `n ≥ 1` and all `1 + v² + ⋯ + v^{2j}` with `j ≤ r` are
invertible in `k`.

-- Ref: [schiffmann-vasserot2011] O. Schiffmann, E. Vasserot, *The elliptic Hall algebra, Cherednik
--      Hecke algebras and Macdonald polynomials*, Compositio Math. 147 (2011), 188-234.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.PolynomialShift

open Finset MvPolynomial ShiftOperators HeckeSymmetriserIdempotent

variable (k : Type*) [CommRing k] [IsDomain k] (r : ℕ)

/-- The polynomials in `x_0, …, x_r`. -/
abbrev Poly : Type _ := MvPolynomial (Fin (r + 1)) k

/-- The rational functions in `x_0, …, x_r`. -/
abbrev Rat' : Type _ := FractionRing (Poly k r)

variable {k r}

/-- The variable `x_i` as a rational function. -/
noncomputable def ξ (i : Fin (r + 1)) : Rat' k r := algebraMap (Poly k r) _ (X i)

/-- `g` multiplies the variables by numbers and permutes them. -/
def Acts (g : Rat' k r ≃ₐ[k] Rat' k r) (σ : Equiv.Perm (Fin (r + 1))) (a : Fin (r + 1) → k) : Prop :=
  ∀ i, g (ξ i) = a i • ξ (σ i)

omit [IsDomain k] in
lemma Acts.mul {g g' : Rat' k r ≃ₐ[k] Rat' k r} {σ σ' : Equiv.Perm (Fin (r + 1))}
    {a a' : Fin (r + 1) → k} (h : Acts g σ a) (h' : Acts g' σ' a') :
    Acts (g * g') (σ * σ') fun i => a' i * a (σ' i) := fun i => by
  rw [AlgEquiv.mul_apply, h' i, map_smul, h, smul_smul, Equiv.Perm.mul_apply]

omit [IsDomain k] in
lemma Acts.one : Acts (1 : Rat' k r ≃ₐ[k] Rat' k r) 1 fun _ => 1 := fun i => by
  rw [AlgEquiv.one_apply, one_smul, Equiv.Perm.one_apply]

omit [IsDomain k] in
/-- An automorphism is determined by its values on the variables. -/
lemma Acts.ext {g g' : Rat' k r ≃ₐ[k] Rat' k r} {σ σ' : Equiv.Perm (Fin (r + 1))}
    {a a' : Fin (r + 1) → k} (h : Acts g σ a) (h' : Acts g' σ' a') (h1 : ∀ i, σ i = σ' i)
    (h2 : ∀ i, a i = a' i) : g = g' := by
  have e : (g.toAlgHom.comp (IsScalarTower.toAlgHom k (Poly k r) (Rat' k r))) =
      g'.toAlgHom.comp (IsScalarTower.toAlgHom k (Poly k r) (Rat' k r)) :=
    MvPolynomial.algHom_ext fun i => by
      change g (ξ i) = g' (ξ i)
      rw [h i, h' i, h1, h2]
  refine AlgEquiv.ext fun z => ?_
  have e2 : (g.toRingEquiv.toRingHom) = g'.toRingEquiv.toRingHom :=
    IsLocalization.ringHom_ext (nonZeroDivisors (Poly k r)) <|
      RingHom.ext fun p => DFunLike.congr_fun e p
  exact DFunLike.congr_fun e2 z

/-- The automorphism with given values on the variables. -/
noncomputable def auto (σ : Equiv.Perm (Fin (r + 1))) (a : Fin (r + 1) → kˣ) :
    Rat' k r ≃ₐ[k] Rat' k r :=
  IsFractionRing.algEquivOfAlgEquiv (R := k) <| AlgEquiv.ofAlgHom
    (aeval fun i => C (a i : k) * X (σ i) : Poly k r →ₐ[k] Poly k r)
    (aeval fun j => C ((a (σ.symm j))⁻¹ : kˣ).val * X (σ.symm j))
    (MvPolynomial.algHom_ext fun i => by simp [← mul_assoc, ← C_mul])
    (MvPolynomial.algHom_ext fun i => by simp [← mul_assoc, ← C_mul])

omit [IsDomain k] in
lemma auto_acts (σ : Equiv.Perm (Fin (r + 1))) (a : Fin (r + 1) → kˣ) :
    Acts (auto σ a) σ fun i => a i := fun i => by
  rw [auto, ξ, IsFractionRing.algEquivOfAlgEquiv_algebraMap, ξ, Algebra.smul_def,
    IsScalarTower.algebraMap_apply k (Poly k r) (Rat' k r), ← map_mul]
  congr 1
  simp [MvPolynomial.algebraMap_eq]

/-! ### The exchanges and the shift -/

/-- The index `i ≤ r`. -/
def ix (r i : ℕ) : Fin (r + 1) := Fin.ofNat (r + 1) i

lemma ix_val {i : ℕ} (hi : i ≤ r) : (ix r i : ℕ) = i := Nat.mod_eq_of_lt (by omega)

lemma ix_inj {i j : ℕ} (hi : i ≤ r) (hj : j ≤ r) (h : i ≠ j) : ix r i ≠ ix r j := fun e =>
  h (by rw [← ix_val hi, ← ix_val hj, e])

/-- The variables, with indices in the natural numbers. -/
noncomputable def xx (i : ℕ) : Rat' k r := ξ (ix r i)

/-- The exchange of `x_i` and `x_{i+1}`. -/
noncomputable def ex (i : ℕ) : Rat' k r ≃ₐ[k] Rat' k r :=
  auto (Equiv.swap (ix r i) (ix r (i + 1))) 1

/-- The shift. -/
noncomputable def sh (q : kˣ) : Rat' k r ≃ₐ[k] Rat' k r :=
  auto (finRotate (r + 1)) fun i => if i = Fin.last r then q else 1

omit [IsDomain k] in
lemma ex_acts (i : ℕ) :
    Acts (ex i : Rat' k r ≃ₐ[k] Rat' k r) (Equiv.swap (ix r i) (ix r (i + 1))) fun _ => 1 :=
  auto_acts (k := k) (Equiv.swap (ix r i) (ix r (i + 1))) 1

omit [IsDomain k] in
lemma sh_acts (q : kˣ) : Acts (sh q : Rat' k r ≃ₐ[k] Rat' k r) (finRotate (r + 1))
    fun i => if i = Fin.last r then (q : k) else 1 := fun j => by
  rw [sh, auto_acts]
  by_cases h : j = Fin.last r <;> simp [h]

lemma rot_ix {i : ℕ} (hi : i < r) : finRotate (r + 1) (ix r i) = ix r (i + 1) := by
  refine Fin.ext ?_
  rw [coe_finRotate_of_ne_last, ix_val hi.le, ix_val hi]
  intro e
  have := congrArg Fin.val e
  rw [ix_val hi.le, Fin.val_last] at this
  omega

lemma ix_last : ix r r = Fin.last r := Fin.ext (ix_val le_rfl)

lemma rot_last : finRotate (r + 1) (ix r r) = ix r 0 := by
  rw [ix_last, finRotate_last]; exact Fin.ext (by simp [ix])

theorem shift (q : kˣ) : Shift r (q : k) (xx : ℕ → Rat' k r) (fun i => (xx i - xx (i + 1))⁻¹) ex
    (sh q) where
  inv i hi := by
    refine mul_inv_cancel₀ (sub_ne_zero.2 fun e => ix_inj hi.le hi (by omega) ?_)
    exact X_injective (IsFractionRing.injective (Poly k r) (Rat' k r) e)
  s_left i hi := by rw [xx, ex_acts, one_smul, Equiv.swap_apply_left, xx]
  s_right i hi := by rw [xx, ex_acts, one_smul, Equiv.swap_apply_right, xx]
  s_ne i hi j hj h1 h2 := by
    rw [xx, ex_acts, one_smul, Equiv.swap_apply_of_ne_of_ne (ix_inj hj hi.le h1) (ix_inj hj hi h2)]
  ss i hi := ((ex_acts i).mul (ex_acts i)).ext Acts.one (fun j => by simp) fun j => one_mul _
  braid i hi := by
    refine (((ex_acts i).mul (ex_acts (i + 1))).mul (ex_acts i)).ext
      (((ex_acts (i + 1)).mul (ex_acts i)).mul (ex_acts (i + 1))) (fun j => ?_) fun j => rfl
    congr 1
    have n1 := ix_inj (r := r) (i := i) (j := i + 1) (by omega) (by omega) (by omega)
    have n2 := ix_inj (r := r) (i := i) (j := i + 1 + 1) (by omega) (by omega) (by omega)
    have n3 := ix_inj (r := r) (i := i + 1) (j := i + 1 + 1) (by omega) (by omega) (by omega)
    rw [Equiv.swap_mul_swap_mul_swap n1 n2, Equiv.swap_comm (ix r (i + 1)),
      Equiv.swap_comm (ix r i) (ix r (i + 1)), Equiv.swap_mul_swap_mul_swap n3.symm n2.symm,
      Equiv.swap_comm]
  far i j h1 h2 := by
    refine ((ex_acts i).mul (ex_acts j)).ext ((ex_acts j).mul (ex_acts i)) (fun l => ?_) fun l => rfl
    congr 1
    exact (Equiv.Perm.disjoint_swap_swap (by
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or,
        List.nodup_nil, not_false_eq_true, and_true]
      exact ⟨⟨ix_inj (by omega) (by omega) (by omega), ix_inj (by omega) (by omega) (by omega),
        ix_inj (by omega) (by omega) (by omega)⟩, ⟨ix_inj (by omega) (by omega) (by omega),
        ix_inj (by omega) (by omega) (by omega)⟩, ix_inj (by omega) (by omega) (by omega)⟩)).commute
  t_x i hi := by
    have n1 : ix r i ≠ Fin.last r := by rw [← ix_last]; exact ix_inj hi.le le_rfl hi.ne
    rw [xx, sh_acts, rot_ix hi]
    simp [n1, xx]
  t_last := by rw [xx, sh_acts, rot_last]; simp [ix_last, xx]
  ts i hi := by
    refine ((sh_acts q).mul (ex_acts i)).ext ((ex_acts (i + 1)).mul (sh_acts q)) (fun l => ?_)
      fun l => ?_
    · congr 1
      rw [Equiv.mul_swap_eq_swap_mul, rot_ix (by omega), rot_ix hi]
    · have n1 := ix_inj (r := r) (i := i) (j := r) (by omega) (by omega) (by omega)
      have n2 := ix_inj (r := r) (i := i + 1) (j := r) (by omega) (by omega) (by omega)
      rw [ix_last] at n1 n2
      simp only [one_mul, mul_one, Equiv.swap_apply_eq_iff,
        Equiv.swap_apply_of_ne_of_ne n1.symm n2.symm]
  tts m hm := by
    have hm' : ix r (m + 1) = Fin.last r := by rw [← hm, ix_last]
    have e1 : finRotate (r + 1) (ix r m) = Fin.last r := by rw [rot_ix (by omega), hm']
    have n1 := ix_inj (r := r) (i := m) (j := r) (by omega) (by omega) (by omega)
    rw [ix_last] at n1
    have e2 : finRotate (r + 1) (Fin.last r) ≠ Fin.last r := by
      rw [← ix_last, rot_last]; exact ix_inj (by omega) (by omega) (by omega)
    refine (((sh_acts q).mul (sh_acts q)).mul (ex_acts m)).ext
      ((ex_acts 0).mul ((sh_acts q).mul (sh_acts q))) (fun l => ?_) fun l => ?_
    · congr 1
      rw [Equiv.mul_swap_eq_swap_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, rot_ix (by omega),
        ← hm, rot_last, rot_ix (by omega), Equiv.swap_comm]
    · rw [hm', one_mul, mul_one]
      have r0 : r ≠ 0 := by omega
      rcases eq_or_ne l (ix r m) with rfl | h1
      · simp [Equiv.swap_apply_left, e1, n1, r0]
      · rcases eq_or_ne l (Fin.last r) with rfl | h2
        · simp [Equiv.swap_apply_right, e1, n1, r0]
        · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]

/-- `g` has degree `b` if it permutes the variables and multiplies them by powers of `q` with
exponents of sum `b`. -/
def Deg (q : k) (b : ℕ) (g : Rat' k r ≃ₐ[k] Rat' k r) : Prop :=
  ∃ (σ : Equiv.Perm (Fin (r + 1))) (α : Fin (r + 1) → ℕ), Acts g σ (fun i => q ^ α i) ∧
    ∑ i, α i = b

theorem degree (q : kˣ) (hq : ∀ n : ℕ, (q : k) ^ (n + 1) ≠ 1) :
    Degree r (xx : ℕ → Rat' k r) ex (sh q) (Deg (q : k)) where
  one := ⟨1, 0, fun i => by simp [Acts.one i], by simp⟩
  mul := by
    rintro a b g g' ⟨σ, α, h1, rfl⟩ ⟨σ', α', h2, rfl⟩
    refine ⟨σ * σ', fun i => α' i + α (σ' i), fun i => ?_, ?_⟩
    · rw [h1.mul h2 i]; simp only [pow_add]
    · rw [sum_add_distrib, Equiv.sum_comp σ' α, add_comm]
  s i hi := ⟨Equiv.swap (ix r i) (ix r (i + 1)), 0, fun j => by simp [ex_acts i j], by simp⟩
  t := ⟨finRotate (r + 1), fun i => if i = Fin.last r then 1 else 0, fun j => by
    rw [sh_acts]; by_cases h : j = Fin.last r <;> simp [h], by simp⟩
  move := by
    rintro b g ⟨σ, α, h, hb⟩ a ha
    refine (mul_eq_zero.1 ha).resolve_right fun e => ?_
    obtain ⟨j, -, hj⟩ : ∃ j ∈ univ, α j ≠ 0 := exists_ne_zero_of_sum_ne_zero (by rw [hb]; omega)
    have e1 : ∑ i ∈ range (r + 1), (xx i : Rat' k r) = ∑ i, ξ i := by
      rw [← Fin.sum_univ_eq_sum_range (fun i => (xx i : Rat' k r))]
      exact sum_congr rfl fun i _ => by rw [xx]; congr 1; exact Fin.ext (ix_val (by omega))
    have e2 : g (∑ i, ξ i) - ∑ i, ξ i =
        algebraMap (Poly k r) _ (∑ i, C ((q : k) ^ α i - 1) * X (σ i)) := by
      rw [map_sum, map_sum, ← Equiv.sum_comp σ (fun i => (ξ i : Rat' k r)), ← sum_sub_distrib]
      refine sum_congr rfl fun i _ => ?_
      rw [h i, map_mul, ← MvPolynomial.algebraMap_eq, ← IsScalarTower.algebraMap_apply, map_sub,
        map_one, sub_mul, one_mul, ← Algebra.smul_def]; rfl
    rw [e1, e2] at e
    have e3 := (map_eq_zero_iff _ (IsFractionRing.injective (Poly k r) (Rat' k r))).1 e
    have e4 := congrArg (fun p : Poly k r => p.coeff (Finsupp.single (σ j) 1)) e3
    simp only [MvPolynomial.coeff_sum, coeff_C_mul, coeff_X, AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply] at e4
    rw [sum_eq_single j, ite_eq_left rfl, mul_one] at e4
    · obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hj
      rw [hn] at e4
      exact hq n (sub_eq_zero.1 e4)
    · intro i _ hi
      rw [ite_eq_right, mul_zero]
      intro h'
      exact hi (σ.injective ((Finsupp.single_left_inj one_ne_zero).1 h'))
    · exact fun h' => absurd (mem_univ j) h'

/-- The generators `e_{(a,b)}` of the spherical double affine Hecke algebra of `GL_{r+1}`, realised by
`q`-shift operators. -/
noncomputable abbrev gens (q : kˣ) (v vi : k) (c : ℕ → k) {S : Op k (Rat' k r)}
    (hS : IsIdempotentElem S) : ℕ → ℕ → hS.Corner :=
  DoubleAffinePentagon.e hS r v vi c (opT v vi xx (fun i => (xx i - xx (i + 1))⁻¹) ex)
    (fun i => opT v vi xx (fun i => (xx i - xx (i + 1))⁻¹) ex i - algebraMap k _ (v - vi))
    (fun i => opX (xx i)) (opG (sh q))

/-- **The pentagon for `q`-shift operators in any number of variables.** -/
theorem pentagon [Algebra ℚ k] (q : kˣ) {v vi μ : k} (hv : v * vi = 1) (hμ : μ * factor v r = 1)
    {c : ℕ → k} (hc : ∀ n, c n * ((q : k) ^ (n + 1) - 1) = 1) :
    ∃ hS : IsIdempotentElem
        (μ • sym v (opT v vi (xx : ℕ → Rat' k r) (fun i => (xx i - xx (i + 1))⁻¹) ex) 0 r),
      let e := gens q v vi c hS
      EllipticHallPentagon.expV (fun n => e 0 (n + 1)) *
          EllipticHallPentagon.expU (fun n => e (n + 1) 0) =
        EllipticHallPentagon.expU (fun n => e (n + 1) 0) *
          EllipticHallPentagon.expUV (fun n => e (n + 1) (n + 1)) *
          EllipticHallPentagon.expV (fun n => e 0 (n + 1)) :=
  ShiftOperators.pentagon (degree q fun n h => by
    have := hc n; rw [h, sub_self, mul_zero] at this; exact zero_ne_one this) (shift q) hv hμ hc

end QOU.BraidsAndKnots.PolynomialShift
