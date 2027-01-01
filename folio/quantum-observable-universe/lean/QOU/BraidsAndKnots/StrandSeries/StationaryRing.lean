import QOU.BraidsAndKnots.StrandSeries.FigureEightDegree
import QOU.MassTheory.FigureEightUniversalClass
import QOU.PreTranscription.T2VacuumAetherHypothesisStrata

/-!
# Where the quadratic of the figure-eight knot comes from

`K` is a commutative ring with a loop value `δ`, and `A(δ) = AetherExt K δ = K[x]/(x² − δx + 1)` is the aether ring,
with root `q`. The figure-eight's gluing ring is `ℤ[x]/(x² − x + 1)`, which is `A(1)` over `ℤ`. This file says why.

**The power map.** `q ^ n` satisfies `x² − sₙ x + 1 = 0` with `sₙ = qⁿ + q⁻ⁿ = chebS δ n` in `K`. So there is a ring
map `power n : A(sₙ) → A(δ)`, `q ↦ qⁿ`, over `K`. The variable of Kashaev's sum is this `qⁿ`, the phase of a line.

**The sum lives in the vacuum ring.** The colour factor of the figure-eight for the colour `N` is `s_N − s_j`
(`factor_eq`), an element of `K`. At `q ^ N = 1` it is `2 − s_j = (1 − qʲ)(1 − q⁻ʲ)`, the norm of `1 − qʲ`
(`norm_one_sub`).

**Stationarity.** A factor is `1` exactly when `s_j = 1`, when `1 − qʲ` has norm one, and when `qʲ` is a root of
`x² − x + 1` (`stationary_iff`); for a colour with `s_N = T` it is `s_j = T − 1` (`stationary_colour_iff`). So the
figure-eight's ring is the aether ring at the loop value `s_j = 1`, mapped to `A(δ)` by the power map. It is not the
aether ring at `δ = 1`: in the sum `q` is a root of unity of large order.

* `figure_eight_quadratic_every_item`: the items of `prop:figure-eight-quadratic`, in one statement.
* `gluingEquiv`: the gluing ring of the figure-eight is `A(1)` over `ℤ`.
* `isUnit_one_sub_root_iff`: `1 − q` is a unit of `A(δ)` if and only if `2 − δ` is a unit of `K`. A shape needs this.
* `fiveTwoEquiv`: for `5₂` the stationary points of Kashaev's sum over `R` are the roots of `z³ + z² − 1` in `R`.
* `fiveTwo_colour_iff`: the stationary points of the cyclotomic sum of `5₂` for a colour with `s_N = T`.

-- Ref: [kashaev1997] Kashaev, The hyperbolic volume of knots from the quantum dilogarithm, Lett. Math. Phys. 39 (1997).
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.StationaryRing

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt
open QOU.BraidsAndKnots.StrandSeries QOU.Archimedean.FigureEightUniversalClass
open QOU.Archimedean.UniversalGluingRing QOU.Core.GluingLattice

variable {K : Type*} [CommRing K] (δ : K)

theorem root_mul : qRoot δ * qiRoot δ = 1 := by ext <;> simp [qRoot, qiRoot]

theorem root_add : qRoot δ + qiRoot δ = ofBase K δ δ := by ext <;> simp [qRoot, qiRoot, ofBase]

theorem deck_root : deck K δ (qRoot δ) = qiRoot δ := by ext <;> simp [qRoot, qiRoot, deck]

theorem ofBase_inj {a b : K} (h : ofBase K δ a = ofBase K δ b) : a = b := congrArg AetherExt.fst h

/-- The base map commutes with the power traces. -/
theorem map_chebS {R : Type*} [CommRing R] (f : K →+* R) (n : ℕ) : f (chebS δ n) = chebS (f δ) n := by
  induction n using Nat.strong_induction_on with
  | h k ih =>
    rcases k with _ | _ | m
    · exact map_ofNat f 2
    · simp [chebS]
    · simp only [chebS, map_sub, map_mul, ih (m + 1) (by omega), ih m (by omega)]

/-- `qⁿ + q⁻ⁿ` is the element `sₙ` of the vacuum ring. -/
theorem pow_add (n : ℕ) : qRoot δ ^ n + qiRoot δ ^ n = ofBase K δ (chebS δ n) := by
  rw [map_chebS, ← root_add]
  exact (cheb_pullback_specialization (root_mul δ) n).1.symm

theorem pow_mul_pow (n : ℕ) : qRoot δ ^ n * qiRoot δ ^ n = 1 := by rw [← mul_pow, root_mul, one_pow]

/-- **The power map** `A(sₙ) → A(δ)`, `q ↦ qⁿ`, over the vacuum ring. -/
def power (n : ℕ) : AetherExt K (chebS δ n) →+* AetherExt K δ :=
  liftAetherExt (ofBase K δ) (pow_mul_pow δ n) (pow_add δ n)

theorem power_root (n : ℕ) : power δ n (qRoot _) = qRoot δ ^ n := by
  change ofBase K δ 0 + ofBase K δ 1 * _ = _
  rw [map_zero, map_one, zero_add, one_mul]

theorem power_base (n : ℕ) (c : K) : power δ n (ofBase K _ c) = ofBase K δ c := by
  change ofBase K δ c + ofBase K δ 0 * _ = _
  rw [map_zero, zero_mul, add_zero]

/-- The factor at a root of unity is a norm: `(1 − qⁿ)(1 − q⁻ⁿ) = 2 − sₙ`. -/
theorem norm_one_sub (n : ℕ) :
    (1 - qRoot δ ^ n) * deck K δ (1 - qRoot δ ^ n) = ofBase K δ (2 - chebS δ n) := by
  rw [map_sub, map_one, map_pow, deck_root, map_sub, ← pow_add, map_ofNat]
  linear_combination pow_mul_pow δ n

/-- **Stationarity for a colour with trace `T`.** The factor `T − sₙ` is `1` if and only if `qⁿ` is a root of
`x² − (T − 1) x + 1`. -/
theorem stationary_colour_iff (T : K) (n : ℕ) :
    T - chebS δ n = 1 ↔ (qRoot δ ^ n) ^ 2 - ofBase K δ (T - 1) * qRoot δ ^ n + 1 = 0 := by
  have h1 := pow_add δ n
  have h2 := pow_mul_pow δ n
  have key : (qRoot δ ^ n) ^ 2 - ofBase K δ (T - 1) * qRoot δ ^ n + 1 =
      ofBase K δ (chebS δ n - (T - 1)) * qRoot δ ^ n := by
    rw [map_sub (ofBase K δ) (chebS δ n), ← h1]; linear_combination -h2
  rw [key]
  constructor
  · intro h
    rw [show chebS δ n - (T - 1) = 0 by linear_combination -h, map_zero, zero_mul]
  · intro h
    have h3 : ofBase K δ (chebS δ n - (T - 1)) = ofBase K δ 0 := by
      rw [map_zero]
      linear_combination qiRoot δ ^ n * h - ofBase K δ (chebS δ n - (T - 1)) * h2
    linear_combination -(ofBase_inj δ h3)

/-- **Stationarity of Kashaev's sum for the figure-eight.** The factor is `1`, `1 − qⁿ` has norm one, and `qⁿ` is a
root of `x² − x + 1`: these are the same condition, and it is the equation `sₙ = 1` in the vacuum ring. -/
theorem stationary_iff (n : ℕ) :
    (chebS δ n = 1 ↔ (1 - qRoot δ ^ n) * deck K δ (1 - qRoot δ ^ n) = 1) ∧
      (chebS δ n = 1 ↔ (qRoot δ ^ n) ^ 2 - qRoot δ ^ n + 1 = 0) := by
  refine ⟨?_, ?_⟩
  · rw [norm_one_sub]
    refine ⟨fun h => by rw [h, ← map_one (ofBase K δ)]; norm_num, fun h => ?_⟩
    have := ofBase_inj δ (h.trans (map_one (ofBase K δ)).symm)
    linear_combination -this
  · have h := stationary_colour_iff δ 2 n
    rw [show (2 : K) - 1 = 1 by norm_num, map_one, one_mul] at h
    rw [← h]
    exact ⟨fun h => by rw [h]; norm_num, fun h => by linear_combination -h⟩

/-- `1 − q` is a unit of the aether ring if and only if `2 − δ` is a unit of the vacuum ring. -/
theorem isUnit_one_sub_root_iff : IsUnit (1 - qRoot δ) ↔ IsUnit (2 - δ) := by
  have h := norm_one_sub δ 1
  rw [pow_one] at h
  change _ = ofBase K δ (2 - δ) at h
  constructor
  · intro hu
    obtain ⟨w, hw⟩ := (h ▸ hu.mul (hu.map (deck K δ))).exists_right_inv
    have h2 := congrArg AetherExt.fst hw
    have h3 : (2 - δ) * w.fst = 1 := by simpa [ofBase] using h2
    exact IsUnit.of_mul_eq_one _ h3
  · intro hu
    exact isUnit_of_mul_isUnit_left (h ▸ hu.map (ofBase K δ))

/-! ### The colour factor -/

/-- The colour factor of the figure-eight is a difference of two traces, in the vacuum ring of `δ = v² + v⁻²`. -/
theorem factor_eq {R : Type*} [CommRing R] (v : Rˣ) (N j : ℕ) :
    br v ((N : ℤ) - j) * br v ((N : ℤ) + j) =
      chebS (((v ^ 2 : Rˣ) : R) + ((v⁻¹ ^ 2 : Rˣ) : R)) N - chebS (((v ^ 2 : Rˣ) : R) + ((v⁻¹ ^ 2 : Rˣ) : R)) j := by
  have hq : ((v ^ 2 : Rˣ) : R) * ((v⁻¹ ^ 2 : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, ← mul_pow, mul_inv_cancel, one_pow, Units.val_one]
  rw [(cheb_pullback_specialization hq N).1, (cheb_pullback_specialization hq j).1, br_mul]
  have e : ∀ m : ℕ, ((v ^ (2 * (m : ℤ)) : Rˣ) : R) = ((v ^ 2 : Rˣ) : R) ^ m := fun m => by
    rw [← Units.val_pow_eq_pow_val, ← pow_mul]; norm_cast
  have e' : ∀ m : ℕ, ((v ^ (-(2 * (m : ℤ))) : Rˣ) : R) = ((v⁻¹ ^ 2 : Rˣ) : R) ^ m := fun m => by
    rw [← Units.val_pow_eq_pow_val, ← pow_mul, zpow_neg, ← inv_zpow]; norm_cast
  rw [← e, ← e, ← e', ← e', show (N : ℤ) - j + (N + j) = 2 * N by ring,
    show (N : ℤ) - j - (N + j) = -(2 * j) by ring, show (N : ℤ) + j - (N - j) = 2 * j by ring]
  ring

/-- The factor is, up to the phase, one alternating series of `V` linked twice with the colour. -/
theorem linkedEuler_double {R : Type*} [CommRing R] (v : Rˣ) (N j : ℤ) :
    linkedEuler v (2 * N) (v ^ (2 * j) : Rˣ) =
      -((v ^ (2 * j) : Rˣ) : R) * (br v (N - j) * br v (N + j)) := by
  have hj : ((v ^ (2 * j) : Rˣ) : R) * (v ^ (-(2 * j)) : Rˣ) = 1 := by
    rw [← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]
  rw [br_mul, linkedEuler, show N - j + (N + j) = 2 * N by ring,
    show N - j - (N + j) = -(2 * j) by ring, show N + j - (N - j) = 2 * j by ring]
  linear_combination -hj

/-! ### The gluing ring -/

theorem root_one : (qRoot (1 : K)) ^ 2 - qRoot 1 + 1 = 0 := by
  rw [sq]; ext <;> simp [qRoot]

/-- **The gluing ring of the figure-eight is the aether ring over `ℤ` at loop value `1`.** -/
noncomputable def gluingEquiv : GluingRing fig8 ≃+* AetherExt ℤ 1 :=
  RingEquiv.ofRingHom (lift (rootSol root_one))
    (liftAetherExt (Int.castRingHom _) (q := ((univ fig8).w 0 : GluingRing fig8)) (qi := 1 - (univ fig8).w 0)
      (by linear_combination -(sol_root (univ fig8))) (by simp))
    (by
      refine RingHom.ext fun u => ?_
      change lift (rootSol root_one) (Int.castRingHom _ u.fst + Int.castRingHom _ u.snd *
        ((univ fig8).w 0 : GluingRing fig8)) = u
      rw [map_add, map_mul, lift_univ_w]
      change _ + _ * qRoot (1 : ℤ) = u
      simp only [eq_intCast, map_intCast]
      have e : ∀ c : ℤ, ((c : ℤ) : AetherExt ℤ 1) = ofBase ℤ 1 c := fun c => (map_intCast (ofBase ℤ 1) c).symm
      rw [e, e]
      ext <;> simp [ofBase, qRoot])
    (by
      refine hom_ext fun i => ?_
      rw [RingHom.comp_apply, lift_univ_w]
      change Int.castRingHom (GluingRing fig8) 0 + Int.castRingHom (GluingRing fig8) 1 * _ = _
      rw [map_zero, map_one, zero_add, one_mul]
      fin_cases i
      · rfl
      · exact (sol_eq (univ fig8)).symm)

/-! ### The knot `5₂` -/

section FiveTwo

variable {R : Type*} [CommRing R]

/-- A term of Kashaev's sum for `5₂`: `(q;q)ₙ² · J m · q^(−m(n+1))`, where `J m` is the inverse of `(q⁻¹;q⁻¹)ₘ`. -/
def term (q qi : R) (J : ℕ → R) (n m : ℕ) : R :=
  (∏ j ∈ Finset.range n, (1 - q ^ (j + 1))) ^ 2 * J m * qi ^ (m * (n + 1))

/-- **The two term ratios**, at `x = q^(n+1)`, `y = q^m`: `(1 − x)² y⁻¹`, and the inverse of `x (1 − y⁻¹)` for the next `y`. -/
theorem term_ratio {q qi : R} (hq : q * qi = 1) {J : ℕ → R} (hJ : ∀ m, J (m + 1) * (1 - qi ^ (m + 1)) = J m)
    (n m : ℕ) :
    term q qi J (n + 1) m = term q qi J n m * ((1 - q ^ (n + 1)) ^ 2 * qi ^ m) ∧
      term q qi J n (m + 1) * (q ^ (n + 1) * (1 - qi ^ (m + 1))) = term q qi J n m := by
  refine ⟨?_, ?_⟩
  · rw [term, term, Finset.prod_range_succ, show m * (n + 1 + 1) = m * (n + 1) + m by ring, _root_.pow_add]
    ring
  · have h : q ^ (n + 1) * qi ^ (n + 1) = 1 := by rw [← mul_pow, hq, one_pow]
    rw [term, term, show (m + 1) * (n + 1) = m * (n + 1) + (n + 1) by ring, _root_.pow_add, ← hJ m]
    linear_combination (∏ j ∈ Finset.range n, (1 - q ^ (j + 1))) ^ 2 * (J (m + 1) * (1 - qi ^ (m + 1))) *
      qi ^ (m * (n + 1)) * h

/-- **The stationary points of Kashaev's sum for `5₂` over `R` are the roots of `z³ + z² − 1` in `R`.** With
`z⁻¹ = z² + z`, the phases are `x = z⁻³ = 1 + z⁻¹` and `y = z⁻²`. -/
def fiveTwoEquiv : {p : R × R // (1 - p.1) ^ 2 = p.2 ∧ p.1 * (p.2 - 1) = p.2} ≃ {z : R // z ^ 3 + z ^ 2 - 1 = 0} where
  toFun p := ⟨(p.1.1 - 1) ^ 2 - 1, by
    obtain ⟨⟨x, y⟩, h1, h2⟩ := p
    dsimp only at h1 h2 ⊢
    have h : (x - 1) ^ 3 = (x - 1) + 1 := by rw [← h1] at h2; linear_combination h2
    linear_combination ((x - 1) ^ 3 - (x - 1) + 1) * h⟩
  invFun z := ⟨(1 + (z.1 ^ 2 + z.1), (z.1 ^ 2 + z.1) ^ 2), by ring, by
    obtain ⟨z, h⟩ := z
    dsimp only
    linear_combination (z ^ 3 + 2 * z ^ 2 + z + 1) * h⟩
  left_inv p := by
    obtain ⟨⟨x, y⟩, h1, h2⟩ := p
    dsimp only at h1 h2
    have h : (x - 1) ^ 3 = (x - 1) + 1 := by rw [← h1] at h2; linear_combination h2
    have hx : 1 + (((x - 1) ^ 2 - 1) ^ 2 + ((x - 1) ^ 2 - 1)) = x := by linear_combination (x - 1) * h
    refine Subtype.ext (Prod.ext hx ?_)
    change (((x - 1) ^ 2 - 1) ^ 2 + ((x - 1) ^ 2 - 1)) ^ 2 = y
    rw [show ((x - 1) ^ 2 - 1) ^ 2 + ((x - 1) ^ 2 - 1) = x - 1 by linear_combination hx, ← h1]; ring
  right_inv z := by
    obtain ⟨z, h⟩ := z
    refine Subtype.ext ?_
    change (1 + (z ^ 2 + z) - 1) ^ 2 - 1 = z
    linear_combination (z + 1) * h

/-- **The cyclotomic sum of `5₂`, for a colour with trace `T`.** Its stationarity equations in the phases `x`, `y` are
`(1 − x)(1 − T x + x²) = 1 − x y⁻¹` and `y² (1 − x y⁻¹) = 1 − y`, written here without the inverse. If `x` and `1 − y` are not
zero divisors, they say that `x y = y² + y − 1` and that `y` is a root of a cubic over the ring of `T`. -/
theorem fiveTwo_colour_iff (T x y : R) (hx : ∀ r, x * r = 0 → r = 0) (hy : ∀ r, (1 - y) * r = 0 → r = 0) :
    ((1 - x) * (1 - T * x + x ^ 2) * y = y - x ∧ y ^ 2 - x * y = 1 - y) ↔
      (x * y = y ^ 2 + y - 1 ∧ y ^ 3 + (2 - T) * y ^ 2 + (1 - T) * y - 1 = 0) := by
  have hyu : ∀ h : x * y = y ^ 2 + y - 1, ∀ r, y * r = 0 → r = 0 := fun h r hr => by
    linear_combination (y + 1 - x) * hr + r * h
  have key : x * y = y ^ 2 + y - 1 → y ^ 2 * ((1 - x) * (1 - T * x + x ^ 2) * y - (y - x)) =
      (1 - y) * (x * y) * (y ^ 3 + (2 - T) * y ^ 2 + (1 - T) * y - 1) := fun h => by
    linear_combination (T * x * y ^ 2 - x ^ 2 * y ^ 2 - x * y ^ 3 + x * y) * h
  constructor
  · rintro ⟨h1, h2⟩
    have h : x * y = y ^ 2 + y - 1 := by linear_combination -h2
    refine ⟨h, ?_⟩
    have h3 := key h
    rw [h1, sub_self, mul_zero] at h3
    refine hyu h _ (hx _ (hy _ ?_))
    linear_combination -h3
  · rintro ⟨h, h1⟩
    refine ⟨?_, by linear_combination -h⟩
    have h3 := key h
    rw [h1, mul_zero, sq, mul_assoc] at h3
    linear_combination hyu h _ (hyu h _ h3)

end FiveTwo

/-! ### One statement -/

/-- **Where the quadratic of the figure-eight knot comes from.** Every item of `prop:figure-eight-quadratic`. -/
theorem figure_eight_quadratic_every_item :
    -- 1. the power map
    (∀ n : ℕ, qRoot δ ^ n + qiRoot δ ^ n = ofBase K δ (chebS δ n) ∧
      ∃ f : AetherExt K (chebS δ n) →+* AetherExt K δ,
        f (qRoot _) = qRoot δ ^ n ∧ ∀ c, f (ofBase K _ c) = ofBase K δ c) ∧
    -- 2. the factors of the figure-eight sum are in the vacuum ring
    ((∀ (v : Kˣ) (N j : ℕ), br v ((N : ℤ) - j) * br v ((N : ℤ) + j) =
        chebS (((v ^ 2 : Kˣ) : K) + ((v⁻¹ ^ 2 : Kˣ) : K)) N -
          chebS (((v ^ 2 : Kˣ) : K) + ((v⁻¹ ^ 2 : Kˣ) : K)) j) ∧
      ∀ n : ℕ, (1 - qRoot δ ^ n) * deck K δ (1 - qRoot δ ^ n) = ofBase K δ (2 - chebS δ n)) ∧
    -- 3. the peak
    ((∀ n : ℕ, (chebS δ n = 1 ↔ (1 - qRoot δ ^ n) * deck K δ (1 - qRoot δ ^ n) = 1) ∧
        (chebS δ n = 1 ↔ (qRoot δ ^ n) ^ 2 - qRoot δ ^ n + 1 = 0)) ∧
      ∀ (T : K) (n : ℕ), T - chebS δ n = 1 ↔
        (qRoot δ ^ n) ^ 2 - ofBase K δ (T - 1) * qRoot δ ^ n + 1 = 0) ∧
    -- 4. the gluing ring
    (Nonempty (GluingRing fig8 ≃+* AetherExt ℤ 1) ∧ (IsUnit (1 - qRoot δ) ↔ IsUnit (2 - δ))) ∧
    -- 5. the knot 5₂
    ((∀ (q qi : K) (J : ℕ → K), q * qi = 1 → (∀ m, J (m + 1) * (1 - qi ^ (m + 1)) = J m) → ∀ n m : ℕ,
        term q qi J (n + 1) m = term q qi J n m * ((1 - q ^ (n + 1)) ^ 2 * qi ^ m) ∧
          term q qi J n (m + 1) * (q ^ (n + 1) * (1 - qi ^ (m + 1))) = term q qi J n m) ∧
      ∀ x y : K, ((1 - x) ^ 2 = y ∧ x * (y - 1) = y) ↔
        ∃! z : K, z ^ 3 + z ^ 2 - 1 = 0 ∧ x * z ^ 3 = 1 ∧ y * z ^ 2 = 1) := by
  refine ⟨fun n => ⟨pow_add δ n, power δ n, power_root δ n, power_base δ n⟩, ⟨factor_eq, norm_one_sub δ⟩,
    ⟨stationary_iff δ, stationary_colour_iff δ⟩, ⟨⟨gluingEquiv⟩, isUnit_one_sub_root_iff δ⟩,
    fun q qi J hq hJ n m => term_ratio hq hJ n m, fun x y => ⟨?_, ?_⟩⟩
  · rintro ⟨h1, h2⟩
    have h : (x - 1) ^ 3 = (x - 1) + 1 := by rw [← h1] at h2; linear_combination h2
    refine ⟨(x - 1) ^ 2 - 1, ⟨?_, ?_, ?_⟩, ?_⟩
    · linear_combination ((x - 1) ^ 3 - (x - 1) + 1) * h
    · linear_combination ((x - 1) ^ 4 + (x - 1) ^ 3 - 2 * (x - 1) ^ 2 - (x - 1) + 2) * h
    · rw [← h1]; linear_combination ((x - 1) ^ 3 - (x - 1) + 1) * h
    · rintro z ⟨hz, hx, -⟩
      have hx' : x = 1 + (z ^ 2 + z) := by
        linear_combination (z ^ 2 + z) ^ 3 * hx - x * (z ^ 2 * (z ^ 2 + z) ^ 2 + z * (z ^ 2 + z) + 1) * hz +
          (z ^ 3 + 2 * z ^ 2 + z + 1) * hz
      rw [hx']; linear_combination -(z + 1) * hz
  · rintro ⟨z, ⟨hz, hx, hy⟩, -⟩
    have hx' : x = 1 + (z ^ 2 + z) := by
      linear_combination (z ^ 2 + z) ^ 3 * hx - x * (z ^ 2 * (z ^ 2 + z) ^ 2 + z * (z ^ 2 + z) + 1) * hz +
        (z ^ 3 + 2 * z ^ 2 + z + 1) * hz
    have hy' : y = (z ^ 2 + z) ^ 2 := by
      linear_combination (z ^ 2 + z) ^ 2 * hy - y * (z * (z ^ 2 + z) + 1) * hz
    exact ⟨by rw [hx', hy']; ring, by rw [hx', hy']; linear_combination (z ^ 3 + 2 * z ^ 2 + z + 1) * hz⟩

end QOU.BraidsAndKnots.StationaryRing
