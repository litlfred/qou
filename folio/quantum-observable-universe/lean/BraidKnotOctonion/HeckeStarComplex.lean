import BraidKnotOctonion.HeckeStarStructure
import BraidKnotOctonion.TensorTowerGeneral
import Mathlib.Data.Complex.BigOperators

/-!
# The Markov trace of the Hecke tower over `ℂ` is positive for the star, for real `q`

* `charLim`: the algebra homomorphism `H_∞(q) → R` with `σᵢ ↦ t`, for a root `t` of `t² = (q - q⁻¹) t + 1`; the roots are `q`, `-q⁻¹`.
* `anti`: the element `∑_w (-q)^{-ℓ(w)} T_w` of `H_3(q)`. It goes to `0` in the Temperley–Lieb algebra (`toTL_anti`) and is not zero.
* `star_mul_self`: for `q` real, `tr(x* x) = ∑ₐ κₐ ∑_c |(x eₐ)_c|²` with `κₐ > 0`; so it vanishes exactly if `x` acts as zero.
* `null_iff_toTL`: that is, exactly if the image of `x` in the Temperley–Lieb algebra is zero.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeStar

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.HeckeColimit
open QOU.SchurWeyl.HeckeMarkovGns QOU.SchurWeyl.HeckeColimitFamilyTrace QOU.SchurWeyl.HeckeLimitTraceUnique
open QOU.SchurWeyl.QuantumGLRing (Tensor kSl2)
open QOU.SchurWeyl.SeparatedRing (act)
open QOU.SchurWeyl.TwoRow QOU.SchurWeyl.SemisimpleCriterion
open QOU.Mathlib QOU.SchurWeyl.UniformSplitting QOU.BraidKnot.SeminormalGeneral
open QOU.PhotonInaudibleTL (toTL toTL_σ antisym_sub e_sq_smul' antisym)
open QOU.MathlibExt.TemperleyLieb

universe u

section Characters

variable {R : Type u} [CommRing R] (c : R →+* R) (q : Rˣ) (hq : c q = q) (t : R) (ht : t * t = ((q : R) - ((q⁻¹ : Rˣ) : R)) * t + 1)

/-- The homomorphism `H_n(q) → R` with `σᵢ ↦ t`. -/
noncomputable def charN (n : ℕ) : Hn q n →ₐ[R] R :=
  Hecke.lift R _ _ n (fun _ => t) (fun _ => by rw [ht, Units.mul_inv, smul_eq_mul, one_smul]) (fun _ _ => rfl) (fun _ _ _ => rfl)

theorem charN_σ (n : ℕ) (i : Fin n) : charN q t ht n (Hecke.σ R _ _ n i) = t := Hecke.lift_σ R _ _ n _ _ _ _ i

theorem charN_incl (n : ℕ) (x : Hn q n) : charN q t ht (n + 1) (heckeIncl R _ _ n x) = charN q t ht n x := by
  refine RingHom.congr_fun (f := ((charN q t ht (n + 1)).comp (heckeIncl R _ _ n)).toRingHom) (g := (charN q t ht n).toRingHom)
    (ringHom_ext (fun r => ?_) fun i => ?_) x
  · exact (AlgHom.commutes _ r).trans (AlgHom.commutes _ r).symm
  · change charN q t ht (n + 1) (heckeIncl R _ _ n (Hecke.σ R _ _ n i)) = charN q t ht n (Hecke.σ R _ _ n i)
    rw [heckeIncl_σ, charN_σ, charN_σ]

theorem charN_inclLE (i j : ℕ) (hij : i ≤ j) (x : Hn q i) : charN q t ht j (heckeInclLE R _ _ i j hij x) = charN q t ht i x := by
  induction j, hij using Nat.le_induction with
  | base => rw [heckeInclLE_self]; rfl
  | succ n hn ih => rw [heckeInclLE_succ _ _ _ _ _ hn, AlgHom.comp_apply, charN_incl, ih]

/-- The homomorphism `H_∞(q) → R` with `σᵢ ↦ t`, on the ring. -/
noncomputable def charRing : Hlim q →+* R :=
  DirectLimit.Ring.lift (Hn q) (heckeF R (q : R) ((q⁻¹ : Rˣ) : R)) R (fun n => (charN q t ht n).toRingHom)
    (fun i j hij x => charN_inclLE q t ht i j hij x)

theorem charRing_ofLim (n : ℕ) (x : Hn q n) : charRing q t ht (ofLimₐ R _ _ n x) = charN q t ht n x :=
  rfl

/-- **The homomorphism `H_∞(q) → R` with `σᵢ ↦ t`.** -/
noncomputable def charLim : Hlim q →ₐ[R] R :=
  { charRing q t ht with
    commutes' := fun r => by
      change charRing q t ht (algebraMap R _ r) = r
      rw [← (ofLimₐ R (q : R) ((q⁻¹ : Rˣ) : R) 0).commutes r, charRing_ofLim, AlgHom.commutes]; rfl }

theorem charLim_ofLim (n : ℕ) (x : Hn q n) : charLim q t ht (ofLimₐ R _ _ n x) = charN q t ht n x := charRing_ofLim q t ht n x

theorem charLim_gLim (n : ℕ) : charLim q t ht (gLim R _ _ n) = t := by rw [gLim, charLim_ofLim, charN_σ]

theorem charLim_star (hct : c t = t) (x : Hlim q) : charLim q t ht (starLim c q hq x).unop = c (charLim q t ht x) := by
  have e := RingHom.congr_fun (f := (RingHom.op (charLim q t ht).toRingHom).comp (starLim c q hq))
    (g := (RingHom.toOpposite c fun _ _ => Commute.all _ _).comp (charLim q t ht).toRingHom) (ringHom_ext_lim q (fun r => ?_) fun i => ?_) x
  · exact congrArg MulOpposite.unop e
  · change MulOpposite.op (charLim q t ht (starLim c q hq (algebraMap R _ r)).unop) = MulOpposite.op (c (charLim q t ht (algebraMap R _ r)))
    rw [starLim_scalar, MulOpposite.unop_op, AlgHom.commutes, AlgHom.commutes]; rfl
  · change MulOpposite.op (charLim q t ht (starLim c q hq (gLim R _ _ i)).unop) = MulOpposite.op (c (charLim q t ht (gLim R _ _ i)))
    rw [starLim_gLim, MulOpposite.unop_op, charLim_gLim, hct]

/-- The element `∑_w (-q)^{-ℓ(w)} T_w` of `H_3(q)`. -/
noncomputable def anti : Hn q 2 := antisym ((q⁻¹ : Rˣ) : R) (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) 2 0) (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) 2 1)

theorem toTL_anti : toTL 2 q.mul_inv (anti q) = 0 := by
  have h : toTL 2 q.mul_inv (anti q) = antisym ((q⁻¹ : Rˣ) : R) (toTL 2 q.mul_inv (Hecke.σ R _ _ 2 0)) (toTL 2 q.mul_inv (Hecke.σ R _ _ 2 1)) := by
    simp only [anti, antisym, map_add, map_sub, map_mul, map_smul, map_one]
  rw [h, toTL_σ, toTL_σ, antisym_sub q.mul_inv (e_sq_smul' _),
    e_adjacent (R := R) (δ := (q : R) + ((q⁻¹ : Rˣ) : R)) (Adj := adjFin (n := 2)) (i := 0) (j := 1) (Or.inl rfl), sub_self, smul_zero]

theorem charN_anti (h : t = -((q⁻¹ : Rˣ) : R)) :
    charN q t ht 2 (anti q) = 1 + 2 * ((q⁻¹ : Rˣ) : R) ^ 2 + 2 * ((q⁻¹ : Rˣ) : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 6 := by
  simp only [anti, antisym, map_add, map_sub, map_mul, map_smul, charN_σ, map_one, smul_eq_mul, h]
  ring

end Characters

section Complex

variable (Q U : ℂˣ) (q u : ℝˣ) (h1 : (Q : ℂ) = (q : ℝ)) (h2 : (U : ℂ) = (u : ℝ))

include h1 in
theorem inv_ofReal : ((Q⁻¹ : ℂˣ) : ℂ) = (((q⁻¹ : ℝˣ) : ℝ) : ℂ) := by
  rw [Units.val_inv_eq_inv_val, Units.val_inv_eq_inv_val, h1, Complex.ofReal_inv]

include h1 h2 in
theorem kappa_ofReal {n : ℕ} (a : Fin n → Fin 2) : kappa Q U a = ((kappa q u a : ℝ) : ℂ) := by
  rw [kappa, kappa, Complex.ofReal_prod]
  refine Finset.prod_congr rfl fun k _ => ?_
  rw [Complex.ofReal_mul, inv_ofReal U u h2, kSl2, kSl2]
  split_ifs
  · rw [inv_ofReal Q q h1]
  · rw [h1]

variable (hQ : starRingEnd ℂ Q = Q) (hU : (U : ℂ) = (Q : ℂ) + ((Q⁻¹ : ℂˣ) : ℂ)) (hu : (u : ℝ) = (q : ℝ) + ((q⁻¹ : ℝˣ) : ℝ))

include h1 h2 in
/-- **`tr (x* x)` is a sum of squares with positive weights.** -/
theorem star_mul_self (n : ℕ) (x : Hn Q n) :
    markovLim Q U hU ((starLim (starRingEnd ℂ) Q hQ (ofLimₐ ℂ _ _ n x)).unop * ofLimₐ ℂ _ _ n x) =
      ((∑ a, kappa q u a * ∑ b, Complex.normSq (act 2 n Q x (Pi.single a 1) b) : ℝ) : ℂ) := by
  rw [markovLim_star_mul, Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Complex.ofReal_mul, kappa_ofReal Q U q u h1 h2, Complex.ofReal_sum]
  congr 1
  exact Finset.sum_congr rfl fun b _ => (Complex.normSq_eq_conj_mul_self).symm

include h1 h2 hu in
theorem exists_nonneg (x : Hlim Q) : ∃ r : ℝ, 0 ≤ r ∧ markovLim Q U hU ((starLim (starRingEnd ℂ) Q hQ x).unop * x) = r := by
  induction x using DirectLimit.induction with
  | _ n x =>
    exact ⟨_, Finset.sum_nonneg fun a _ => mul_nonneg (kappa_pos q u hu a).le (Finset.sum_nonneg fun b _ => Complex.normSq_nonneg _),
      star_mul_self Q U q u h1 h2 hQ hU n x⟩

include h1 h2 hu in
theorem null_iff_act (n : ℕ) (x : Hn Q n) :
    markovLim Q U hU ((starLim (starRingEnd ℂ) Q hQ (ofLimₐ ℂ _ _ n x)).unop * ofLimₐ ℂ _ _ n x) = 0 ↔ act 2 n Q x = 0 := by
  rw [star_mul_self Q U q u h1 h2, Complex.ofReal_eq_zero]
  constructor
  · intro h
    refine LinearMap.pi_ext' fun a => LinearMap.ext_ring (funext fun b => ?_)
    have hb : ∀ a, 0 ≤ ∑ b, Complex.normSq (act 2 n Q x (Pi.single a 1) b) := fun a => Finset.sum_nonneg fun b _ => Complex.normSq_nonneg _
    have k := (Finset.sum_eq_zero_iff_of_nonneg fun a _ => mul_nonneg (kappa_pos q u hu a).le (hb a)).1 h a (Finset.mem_univ _)
    have k' := (Finset.sum_eq_zero_iff_of_nonneg fun b _ => Complex.normSq_nonneg _).1
      ((mul_eq_zero.1 k).resolve_left (kappa_pos q u hu a).ne') b (Finset.mem_univ _)
    exact Complex.normSq_eq_zero.1 k'
  · intro h
    simp [h]

include h1 h2 hu in
/-- **The null elements are the kernel of the map to the Temperley–Lieb algebra.** -/
theorem null_iff_toTL (n : ℕ) (x : Hn Q n) :
    markovLim Q U hU ((starLim (starRingEnd ℂ) Q hQ (ofLimₐ ℂ _ _ n x)).unop * ofLimₐ ℂ _ _ n x) = 0 ↔ toTL n Q.mul_inv x = 0 := by
  have hz : ((U⁻¹ : ℂˣ) : ℂ) * (Q : ℂ) ^ 2 * ((Q : ℂ) + ((Q⁻¹ : ℂˣ) : ℂ)) = (Q : ℂ) ^ 2 := by
    rw [← hU]; linear_combination (Q : ℂ) ^ 2 * U.inv_mul
  rw [← MarkovRadical.rad_iff_toTL (fun k hk _ => mem_nonZeroDivisors_of_ne_zero (by
    rw [h1]
    exact_mod_cast (Finset.sum_pos (fun j _ => pow_pos (pow_two_pos_of_ne_zero q.ne_zero) j)
      ⟨0, Finset.mem_range.mpr (by omega)⟩ : 0 < ∑ i ∈ Finset.range k, ((q : ℝ) ^ 2) ^ i).ne')) hz (markovFamily Q U hU) x]
  constructor
  · intro h b
    rw [null_iff_act Q U q u h1 h2 hQ hU hu] at h
    rw [markovFamily_apply, map_mul, h, zero_mul]
    simp
  · intro h
    rw [starLim_ofLim, MulOpposite.unop_op, ← map_mul, markovLim_ofLim, HeckeCoset.MarkovTraceFamily.tr_cyclic]
    exact h _

include h1 in
theorem separated (hq : (q : ℝ) ^ 2 ≠ 1) (n : ℕ) : SeparatedUpTo Q n := fun x hx _ => by
  have p : 0 < (q : ℝ) ^ 2 := pow_two_pos_of_ne_zero q.ne_zero
  have k : ((q : ℝ) ^ 2) ^ x ≠ 1 := fun h => hx ((zpow_eq_one_iff_right₀ p.le hq).1 h)
  refine isUnit_iff_ne_zero.2 (sub_ne_zero.2 fun h => k ?_)
  rw [qpow2, Units.val_zpow_eq_zpow_val, h1, zpow_mul] at h
  exact_mod_cast h

include h1 h2 hu in
/-- **The weight of a shape with at most two rows is positive.** -/
theorem weight_pos {m : ℕ} (lam : Nat.Partition (m + 1)) (hl : (partitionShape lam).colLen 0 ≤ 2) :
    ∃ r : ℝ, 0 < r ∧ ((U⁻¹ : ℂˣ) : ℂ) ^ (m + 1) * weight Q lam = r := by
  have hc := (twoRows hl).card
  have hqu : 0 < (q : ℝ) * u := by
    rw [hu, mul_add, Units.mul_inv]; exact add_pos_of_nonneg_of_pos (mul_self_nonneg _) one_pos
  refine ⟨∑ k : Fin (rowD lam + 1), ((u⁻¹ : ℝˣ) : ℝ) ^ (m + 1) * ((q ^ ((rowD lam : ℤ) - 2 * (k : ℕ)) : ℝˣ) : ℝ), ?_, ?_⟩
  · refine Finset.sum_pos (fun k _ => ?_) ⟨0, Finset.mem_univ _⟩
    have e : ((u⁻¹ : ℝˣ) : ℝ) ^ (m + 1) * ((q ^ ((rowD lam : ℤ) - 2 * (k : ℕ)) : ℝˣ) : ℝ) =
        ((q : ℝ) * u) ^ rowD lam * (((u⁻¹ : ℝˣ) : ℝ) ^ (rowB lam + rowD lam) * ((q⁻¹ : ℝˣ) : ℝ) ^ (k : ℕ)) ^ 2 := by
      rw [Units.val_inv_eq_inv_val, Units.val_inv_eq_inv_val, Units.val_zpow_eq_zpow_val, zpow_sub₀ q.ne_zero, zpow_natCast, zpow_mul,
        ← hc]
      have hu0 := u.ne_zero
      have hq0 := q.ne_zero
      rw [zpow_natCast, mul_pow, mul_pow, inv_pow, inv_pow, inv_pow, inv_pow, inv_pow, ← pow_mul, ← pow_mul, div_eq_mul_inv]
      rw [show ((q : ℝ) ^ (2 : ℤ)) ^ (k : ℕ) = (q : ℝ) ^ ((k : ℕ) * 2) by rw [mul_comm, pow_mul]; rfl,
        show (rowB lam + rowD lam) * 2 = (2 * rowB lam + rowD lam) + rowD lam by ring, pow_add (u : ℝ) _ (rowD lam), mul_inv]
      have k1 : (u : ℝ) ^ rowD lam * ((u : ℝ) ^ rowD lam)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ hu0)
      linear_combination (-((u : ℝ) ^ (2 * rowB lam + rowD lam))⁻¹ * (q : ℝ) ^ rowD lam * ((q : ℝ) ^ ((k : ℕ) * 2))⁻¹) * k1
    rw [e]
    have hu0 := (u⁻¹).ne_zero
    have hq0 := (q⁻¹).ne_zero
    positivity
  · rw [weight, if_pos hl, Finset.mul_sum, Complex.ofReal_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Complex.ofReal_mul, Complex.ofReal_pow, inv_ofReal U u h2, Units.val_zpow_eq_zpow_val, Units.val_zpow_eq_zpow_val,
      Complex.ofReal_zpow, h1]

end Complex

end QOU.SchurWeyl.HeckeStar
