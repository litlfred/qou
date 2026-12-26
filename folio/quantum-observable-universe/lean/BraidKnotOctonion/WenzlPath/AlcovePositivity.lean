import BraidKnotOctonion.WenzlPath.AlcoveTrace
import BraidKnotOctonion.WenzlPath.StarPositivity

/-!
# Positivity of the Markov trace at a root of unity (Wenzl 1988, Theorem 3.6(b))

Let `L` be a commutative star-ordered ring, for example `ℂ`, and let `u` be a unit with
`star u = u⁻¹`. Then `H_n(q)`, `q = u²`, has the conjugate-linear involution `x ↦ x⋆` with
`σ_i⋆ = σ_i⁻¹`; it fixes the projections `e_i` (`ustar_projGen`). With selfadjoint and even couplings the
alcove paths are an orthonormal basis and `π(x⋆)` is the adjoint of `π(x)` (`piRep_ustar`), so
`π^{(k,e)}` is a star representation. The trace of the preceding file satisfies

`tr(x x⋆) = ∑_{w,v} W_w |π(x)_{wv}|²` (`alcTr_mul_ustar`).

If the quantum integers `[d] = (u^d - u^{-d})/(u - u⁻¹)`, `0 < d < e`, are nonnegative, which holds for
`q = e^{±2πi/e}`, the weights are nonnegative units. So the trace is positive (`alcTr_nonneg`), and
`tr(x x⋆) = 0` if and only if `π^{(k,e)}(x) = 0` (`alcTr_null_iff`): the representation that belongs to
the trace is `π^{(k,e)}`.
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeSpecialization

/-! ## The involution -/

section Star

variable {L : Type*} [CommRing L] [StarRing L] {q qi : L} (hqi : q * qi = 1) (hs : star q = qi) (n : ℕ)

/-- `σ_i⁻¹ = σ_i - (q - q⁻¹)`. -/
noncomputable def sinv (i : Fin n) : Hecke L q qi n := Hecke.σ L q qi n i - (q - qi) • 1

omit [StarRing L] in
include hqi in
theorem sinv_mul (i : Fin n) : sinv n i * Hecke.σ L q qi n i = 1 := by
  rw [sinv, sub_mul, smul_mul_assoc, one_mul, Hecke.σ_quadratic, hqi, one_smul, add_sub_cancel_left]

omit [StarRing L] in
include hqi in
theorem mul_sinv (i : Fin n) : Hecke.σ L q qi n i * sinv n i = 1 := by
  rw [sinv, mul_sub, mul_smul_comm, mul_one, Hecke.σ_quadratic, hqi, one_smul, add_sub_cancel_left]

/-- `σ_i` as a unit. -/
noncomputable def sunit (i : Fin n) : (Hecke L q qi n)ˣ :=
  ⟨Hecke.σ L q qi n i, sinv n i, mul_sinv hqi n i, sinv_mul hqi n i⟩

omit [StarRing L] in
include hqi in
theorem sinv_quadratic (i : Fin n) : sinv (q := q) (qi := qi) n i * sinv n i
    = (qi - q) • sinv n i + (qi * q) • 1 := by
  have h := sinv_mul hqi n i
  have h1 : sinv (q := q) (qi := qi) n i * sinv n i
      = sinv n i * Hecke.σ L q qi n i - (q - qi) • sinv n i := by
    nth_rw 2 [sinv]
    rw [mul_sub, mul_smul_comm, mul_one]
  rw [h1, h, mul_comm qi q, hqi, one_smul, ← neg_sub q qi, neg_smul]
  abel

include hs in
theorem star_qi : star qi = q := by rw [← hs, star_star]

/-- The involution as a map to the opposite algebra. -/
noncomputable def ustarOp :
    Hecke L (starRingEnd L q) (starRingEnd L qi) n →ₐ[L] (Hecke L q qi n)ᵐᵒᵖ :=
  Hecke.lift L _ _ n (fun i => MulOpposite.op (sinv n i))
    (fun i => by
      have h := congrArg MulOpposite.op (sinv_quadratic hqi n i)
      rw [show starRingEnd L q = qi from hs, show starRingEnd L qi = q from star_qi hs]
      simpa using h)
    (fun i hi => by
      have h := congrArg (fun x : (Hecke L q qi n)ˣ => MulOpposite.op ((x⁻¹ : (Hecke L q qi n)ˣ) : Hecke L q qi n))
        (Units.ext (Hecke.σ_braid L q qi n i hi) :
          sunit hqi n i * sunit hqi n ⟨(i : ℕ) + 1, hi⟩ * sunit hqi n i
            = sunit hqi n ⟨(i : ℕ) + 1, hi⟩ * sunit hqi n i * sunit hqi n ⟨(i : ℕ) + 1, hi⟩)
      simp only [mul_inv_rev, Units.val_mul, MulOpposite.op_mul] at h
      exact h)
    (fun i j hij => by
      have h := congrArg (fun x : (Hecke L q qi n)ˣ => MulOpposite.op ((x⁻¹ : (Hecke L q qi n)ˣ) : Hecke L q qi n))
        (Units.ext (Hecke.σ_commute L q qi n i j hij) :
          sunit hqi n i * sunit hqi n j = sunit hqi n j * sunit hqi n i)
      simp only [mul_inv_rev, Units.val_mul, MulOpposite.op_mul] at h
      exact h)

/-- **The conjugate-linear involution `x ↦ x⋆`** with `σ_i⋆ = σ_i⁻¹`. -/
noncomputable def ustar (x : Hecke L q qi n) : Hecke L q qi n :=
  (ustarOp hqi hs n (heckeMap (starRingEnd L) q qi n x)).unop

theorem ustar_add (x y : Hecke L q qi n) :
    ustar hqi hs n (x + y) = ustar hqi hs n x + ustar hqi hs n y := by
  simp only [ustar, map_add, MulOpposite.unop_add]

theorem ustar_mul (x y : Hecke L q qi n) :
    ustar hqi hs n (x * y) = ustar hqi hs n y * ustar hqi hs n x := by
  simp only [ustar, map_mul, MulOpposite.unop_mul]

theorem ustar_one : ustar hqi hs n (1 : Hecke L q qi n) = 1 := by
  simp only [ustar, map_one, MulOpposite.unop_one]

theorem ustar_smul (r : L) (x : Hecke L q qi n) :
    ustar hqi hs n (r • x) = star r • ustar hqi hs n x := by
  simp only [ustar, heckeMap_smul, map_smul, MulOpposite.unop_smul]
  rfl

theorem ustar_σ (i : Fin n) : ustar hqi hs n (Hecke.σ L q qi n i) = sinv n i := by
  rw [ustar, heckeMap_σ, ustarOp]; erw [Hecke.lift_σ]; rw [MulOpposite.unop_op]

/-- `e_i⋆ = e_i`. -/
theorem ustar_projGen (h2 : IsUnit (1 + q ^ 2)) (i : Fin n) :
    ustar hqi hs n (projGen q qi i) = projGen q qi i := by
  have hq2 : star (1 + q ^ 2) = 1 + qi ^ 2 := by rw [star_add, star_one, star_pow, hs]
  have h3 : star (Ring.inverse (1 + q ^ 2)) * (1 + qi ^ 2) = 1 := by
    rw [← hq2, ← star_mul', Ring.inverse_mul_cancel _ h2, star_one]
  have h4 := Ring.inverse_mul_cancel _ h2
  have h5 : star (Ring.inverse (1 + q ^ 2)) * qi ^ 2 = Ring.inverse (1 + q ^ 2) := by
    linear_combination (Ring.inverse (1 + q ^ 2)) * h3 + (-(star (Ring.inverse (1 + q ^ 2)) * qi ^ 2)) * h4
      + (star (Ring.inverse (1 + q ^ 2)) * Ring.inverse (1 + q ^ 2)) * (1 + q * qi) * hqi
  have e : projGen q qi i = Ring.inverse (1 + q ^ 2) • (q ^ 2 • (1 : Hecke L q qi n)
      + (-q) • Hecke.σ L q qi n i) := by rw [projGen, neg_smul, sub_eq_add_neg]
  rw [e, ustar_smul, ustar_add, ustar_smul, ustar_smul, ustar_one, ustar_σ, star_neg, star_pow, hs,
    sinv, smul_add, smul_add, smul_sub, smul_sub]
  simp only [smul_smul]
  match_scalars
  · linear_combination (-(star (Ring.inverse (1 + q ^ 2)) * q * qi)) * hqi + q ^ 2 * h5
  · linear_combination (star (Ring.inverse (1 + q ^ 2)) * qi) * hqi - q * h5

omit [StarRing L] in
/-- `σ_i = q - (q + q⁻¹) e_i`. -/
theorem σ_eq_projGen (hqi : q * qi = 1) (h2 : IsUnit (1 + q ^ 2)) (i : Fin n) :
    Hecke.σ L q qi n i = q • 1 + (-(q + qi)) • projGen q qi i := by
  have h4 := Ring.inverse_mul_cancel _ h2
  rw [projGen]
  match_scalars
  · linear_combination (-1 : L) * h4 - Ring.inverse (1 + q ^ 2) * hqi
  · linear_combination q * h4 + Ring.inverse (1 + q ^ 2) * q * hqi

end Star

/-! ## The star representation -/

section Form

variable {L : Type*} [CommRing L] [StarRing L] {u : Lˣ} {e k : ℕ}
  (hu : star (u : L) = ((u⁻¹ : Lˣ) : L)) (h : Root u e) {s : ℤ → L} (hs : AlcCouplings u e s)
  (hs1 : ∀ d, star (s d) = s d) (hs2 : ∀ d, s (-d) = s d) (m : ℕ)

omit [StarRing L] in
include h in
theorem isUnit_one_add_sq : IsUnit (1 + (u : L) ^ 2) := by
  have h3 := h.three_le
  simpa [Finset.sum_range_succ] using SeparatedUpTo.regular h.sep 2 (by omega) (by omega)

include hu in
theorem star_br (d : ℤ) : star (br u d) = -br u d := by
  have h1 : ∀ d : ℤ, star ((u ^ d : Lˣ) : L) = ((u ^ (-d) : Lˣ) : L) := fun d => by
    have h2 : star u = u⁻¹ := Units.ext hu
    rw [← Units.coe_star, star_zpow, h2, inv_zpow, zpow_neg]
  rw [br, star_sub, h1, h1, neg_neg]; ring

include hu h in
/-- The coefficients `a_d` are selfadjoint. -/
theorem star_coeff {d : ℤ} (hd : d ≠ 0) (hb : d.natAbs ≤ e - 1) :
    star (coeff (u : L) ((u⁻¹ : Lˣ) : L) d) = coeff (u : L) ((u⁻¹ : Lˣ) : L) d := by
  have h1 := coeff_mul_br h hd hb
  have h2 := congrArg star h1
  simp only [star_mul', star_add, star_one, star_pow, star_br hu, hu] at h2
  have hq := u.mul_inv
  apply ((isUnit_one_add_sq h).mul (isUnit_br h.sep hd hb)).mul_left_cancel
  rw [h1]
  set c := star (coeff (u : L) ((u⁻¹ : Lˣ) : L) d)
  linear_combination (-(u : L) ^ 2) * h2
    + (-(c * br u d * (u * ((u⁻¹ : Lˣ) : L) + 1)) + u * br u (d + 1)) * hq

include hu hs1 hs2 in
/-- The projections are symmetric. -/
theorem form_projGen (i : Fin m) (v w : Path e k (m + 1) → L) :
    form (piRep k h hs m (projGen (u : L) ((u⁻¹ : Lˣ) : L) i) v) w
      = form v (piRep k h hs m (projGen (u : L) ((u⁻¹ : Lˣ) : L) i) w) := by
  have hij : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
  have hss : ∀ p : Fin (m + 1) → Fin k, (p ∘ Equiv.swap i.castSucc i.succ)
      ∘ Equiv.swap i.castSucc i.succ = p := fun p => by funext l; simp
  simp only [form, piRep_projGen]
  simp only [add_mul, star_add, mul_add, sum_add_distrib]
  congr 1
  · refine sum_congr rfl fun T _ => ?_
    have hd := dst_ne T.2 hij h.three_le
    rw [star_mul', star_coeff hu h (by omega) (by omega)]; ring
  · rw [← sum_filter_add_sum_filter_not univ (fun T : Path e k (m + 1) =>
      IsPath e (T.1 ∘ Equiv.swap i.castSucc i.succ)),
      ← sum_filter_add_sum_filter_not (univ : Finset (Path e k (m + 1)))
        (fun T => IsPath e (T.1 ∘ Equiv.swap i.castSucc i.succ)) (fun T => v T * _)]
    congr 1
    · refine sum_bij' (fun T hT => ⟨_, (mem_filter.1 hT).2⟩) (fun T hT => ⟨_, (mem_filter.1 hT).2⟩)
        (fun T hT => mem_filter.2 ⟨mem_univ _, by
          change IsPath e ((T.1 ∘ _) ∘ _); rw [hss]; exact T.2⟩)
        (fun T hT => mem_filter.2 ⟨mem_univ _, by
          change IsPath e ((T.1 ∘ _) ∘ _); rw [hss]; exact T.2⟩)
        (fun T hT => Subtype.ext (hss _)) (fun T hT => Subtype.ext (hss _)) fun T hT => ?_
      have h1 := (mem_filter.1 hT).2
      have h2 : IsPath e ((T.1 ∘ Equiv.swap i.castSucc i.succ)
          ∘ Equiv.swap i.castSucc i.succ) := by rw [hss]; exact T.2
      rw [dif_pos h1, dif_pos h2]
      have e1 : (⟨_, h2⟩ : Path e k (m + 1)) = T := Subtype.ext (hss _)
      have e2 : s (dst (T.1 ∘ Equiv.swap i.castSucc i.succ) i.castSucc i.succ)
          = s (dst T.1 i.castSucc i.succ) := by
        by_cases hT : T.1 i.castSucc = T.1 i.succ
        · have e3 : T.1 ∘ Equiv.swap i.castSucc i.succ = T.1 := by
            funext l
            rcases eq_or_ne l i.castSucc with rfl | h1
            · rw [Function.comp_apply, Equiv.swap_apply_left, hT]
            rcases eq_or_ne l i.succ with rfl | h2
            · rw [Function.comp_apply, Equiv.swap_apply_right, hT]
            · rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne h1 h2]
          rw [e3]
        · have e3 := cells_swap T.1 hij hT
          have e4 := congrArg Prod.snd (congrFun e3 i.castSucc)
          have e5 := congrArg Prod.snd (congrFun e3 i.succ)
          simp only [cells, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]
            at e4 e5
          rw [dst, e4, e5, ← hs2, dst]
          congr 1; ring
      simp only [e1, e2, star_mul', hs1]
      ring
    · rw [sum_eq_zero, sum_eq_zero]
      · intro T hT
        rw [dif_neg (mem_filter.1 hT).2, star_zero, mul_zero]
      · intro T hT
        rw [dif_neg (mem_filter.1 hT).2, zero_mul]

theorem form_add_left {ι : Type*} [Fintype ι] (a b c : ι → L) : form (a + b) c = form a c + form b c := by
  simp only [form, Pi.add_apply, add_mul, sum_add_distrib]

theorem form_add_right {ι : Type*} [Fintype ι] (a b c : ι → L) : form c (a + b) = form c a + form c b := by
  simp only [form, Pi.add_apply, star_add, mul_add, sum_add_distrib]

theorem form_smul_left {ι : Type*} [Fintype ι] (r : L) (v w : ι → L) :
    form (r • v) w = form v (star r • w) := by
  simp only [form, Pi.smul_apply, smul_eq_mul, star_mul', star_star]
  exact sum_congr rfl fun T _ => by ring

include hs1 hs2 in
/-- **`π(x⋆)` is the adjoint of `π(x)`.** -/
theorem piRep_ustar (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) : ∀ v w : Path e k (m + 1) → L,
    form (piRep k h hs m x v) w = form v (piRep k h hs m (ustar u.mul_inv hu m x) w) := by
  have h2 := isUnit_one_add_sq h
  induction x using hecke_induction with
  | h1 => intro v w; rw [ustar_one, map_one]; rfl
  | hσ i =>
    intro v w
    rw [σ_eq_projGen m u.mul_inv h2, ustar_add, ustar_smul, ustar_smul, ustar_one,
      ustar_projGen u.mul_inv hu m h2, map_add, map_add, map_smul, map_smul, map_smul, map_smul,
      LinearMap.add_apply, LinearMap.add_apply, form_add_left, form_add_right, map_one,
      LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply,
      form_smul_left, form_smul_left, form_projGen hu h hs hs1 hs2, map_smul]
    rfl
  | hm a b ha hb =>
    intro v w
    rw [map_mul, ustar_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, ha, hb]
  | ha a b ha hb =>
    intro v w
    rw [map_add, ustar_add, map_add, LinearMap.add_apply, LinearMap.add_apply, form_add_left,
      form_add_right, ha, hb]
  | hs r a ha =>
    intro v w
    rw [map_smul, ustar_smul, map_smul, LinearMap.smul_apply, LinearMap.smul_apply, form_smul_left,
      ha, map_smul]

include hs1 hs2 in
/-- **`tr(x x⋆) = ∑_{w,v} W_w |π(x)_{wv}|²`.** -/
theorem alcTr_mul_ustar (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :
    alcTr k h hs m (x * ustar u.mul_inv hu m x) = ∑ w, ∑ v, wt e k u w *
      (piRep k h hs m x (Pi.single v 1) w * star (piRep k h hs m x (Pi.single v 1) w)) := by
  have h2 : ∀ (v : Path e k (m + 1) → L) (U : Path e k (m + 1)),
      form (Pi.single U 1) v = star (v U) := fun v U => by
    rw [form, sum_eq_single U]
    · rw [Pi.single_eq_same, one_mul]
    · intro U' _ hU
      rw [Pi.single_eq_of_ne hU, zero_mul]
    · exact fun h => absurd (mem_univ U) h
  have hex : ∀ v : Path e k (m + 1) → L, v = ∑ V, v V • Pi.single V (1 : L) := by
    intro v
    funext W
    rw [Finset.sum_apply, sum_eq_single W]
    · rw [Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]
    · intro V _ hV
      rw [Pi.smul_apply, Pi.single_eq_of_ne hV.symm, smul_zero]
    · exact fun h => absurd (mem_univ W) h
  rw [alcTr_apply]
  refine sum_congr rfl fun w _ => ?_
  rw [← mul_sum]
  congr 1
  rw [map_mul, Module.End.mul_apply]
  conv_lhs => rw [hex (piRep k h hs m (ustar u.mul_inv hu m x) (Pi.single w 1)), map_sum]
  rw [Finset.sum_apply]
  refine sum_congr rfl fun v _ => ?_
  have h3 := piRep_ustar hu h hs hs1 hs2 m x (Pi.single v 1) (Pi.single w 1)
  rw [form_single, h2] at h3
  rw [map_smul, Pi.smul_apply, smul_eq_mul, h3, star_star, mul_comm]

/-! ## Positivity -/

variable [PartialOrder L] [StarOrderedRing L]

theorem mul_nonneg_of_star {a b : L} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a * b := by
  rw [StarOrderedRing.nonneg_iff] at ha
  induction ha using AddSubmonoid.closure_induction with
  | mem x hx =>
    obtain ⟨y, rfl⟩ := hx
    have := star_left_conjugate_nonneg hb y
    rwa [mul_right_comm] at this
  | zero => rw [zero_mul]
  | add x y _ _ hx hy => rw [add_mul]; exact add_nonneg hx hy

theorem inverse_nonneg_of_star {a : L} (ha : 0 ≤ a) : 0 ≤ Ring.inverse a := by
  by_cases hu : IsUnit a
  · have h1 := Ring.mul_inverse_cancel _ hu
    have h2 := star_left_conjugate_nonneg ha (Ring.inverse a)
    have h3 : star (Ring.inverse a) = Ring.inverse a := by
      have h4 := congrArg star h1
      rw [star_mul', (IsSelfAdjoint.of_nonneg ha).star_eq, star_one, ← h1] at h4
      exact hu.mul_left_cancel h4
    rwa [h3, mul_assoc, h1, mul_one] at h2
  · rw [Ring.inverse_non_unit _ hu]

/-- The quantum integers `[d]`, `0 < d < e`, are nonnegative. -/
def PosRoot (u : Lˣ) (e : ℕ) : Prop :=
  ∀ d : ℕ, 0 < d → d < e → 0 ≤ br u d * Ring.inverse (br u 1)

variable (hp : PosRoot u e) (hk : 1 ≤ k) (hke : k < e)

include h hp hk hke in
/-- The weights are nonnegative. -/
theorem wt_nonneg {n : ℕ} (w : Path e k n) : 0 ≤ wt e k u w := by
  have h1 : IsUnit (br u 1) := isUnit_br h.sep one_ne_zero (by have := h.three_le; simp; omega)
  have e1 := Ring.mul_inverse_cancel _ h1
  have hb := isUnit_br_k h hk hke
  have hdim : ∀ {x : Fin k → ℤ}, Inside e x → ∃ a : L, 0 ≤ a ∧
      dim u x = a * ∏ r : Fin k, ∏ s : Fin k, if r < s then br u 1 else 1 := fun {x} hx => by
    refine ⟨∏ r : Fin k, ∏ s : Fin k, if r < s then br u (x r - x s) * Ring.inverse (br u 1) else 1,
      ?_, ?_⟩
    · refine prod_induction _ (0 ≤ ·) (fun _ _ => mul_nonneg_of_star) zero_le_one fun r _ =>
        prod_induction _ (0 ≤ ·) (fun _ _ => mul_nonneg_of_star) zero_le_one fun s _ => ?_
      split_ifs with hrs
      · have h2 := hx r s hrs
        obtain ⟨d, hd⟩ := Int.eq_ofNat_of_zero_le h2.1.le
        rw [hd]
        exact hp d (by omega) (by omega)
      · exact zero_le_one
    · rw [dim, ← prod_mul_distrib]
      refine prod_congr rfl fun r _ => ?_
      rw [← prod_mul_distrib]
      refine prod_congr rfl fun s _ => ?_
      split_ifs
      · linear_combination (-br u (x r - x s)) * e1
      · rw [mul_one]
  have hin := (isPath_iff_inside _).1 w.2
  have h0 : Inside e (fun r : Fin k => -((r : ℕ) : ℤ)) := by
    have := hin 0 (Nat.zero_le _)
    have e2 : pos w.1 0 = fun r : Fin k => -((r : ℕ) : ℤ) := funext fun r => pos_zero w.1 r
    rwa [e2] at this
  obtain ⟨a, ha, ea⟩ := hdim (hin n le_rfl)
  obtain ⟨b, hb', eb⟩ := hdim h0
  have hud := isUnit_dim h.sep h0
  have hB : IsUnit (∏ r : Fin k, ∏ s : Fin k, if r < s then br u 1 else 1) := by
    rw [eb] at hud; exact isUnit_of_mul_isUnit_right hud
  have hbu : IsUnit b := by rw [eb] at hud; exact isUnit_of_mul_isUnit_left hud
  have e3 : wt e k u w = (Ring.inverse (br u k * Ring.inverse (br u 1))) ^ n * (Ring.inverse b * a) := by
    have hku := hb.mul (h1.ringInverse)
    have i1 := Ring.mul_inverse_cancel _ hku
    have i2 := Ring.mul_inverse_cancel _ hb
    have i3 := Ring.mul_inverse_cancel _ hud
    have i4 := Ring.mul_inverse_cancel _ hbu
    have j1 : Ring.inverse (br u k * Ring.inverse (br u 1)) = br u 1 * Ring.inverse (br u k) := by
      apply hku.mul_left_cancel
      rw [i1]
      linear_combination (-(br u k * Ring.inverse (br u k))) * e1 - i2
    have j2 : Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ)) * dim u (pos w.1 n)
        = Ring.inverse b * a := by
      apply hud.mul_left_cancel
      rw [← mul_assoc, i3, one_mul, ea, eb]
      linear_combination (-(a * ∏ r : Fin k, ∏ s : Fin k, if r < s then br u 1 else 1)) * i4
    rw [wt, j1, mul_assoc, j2]
  rw [e3]
  have hkn := inverse_nonneg_of_star (hp k hk hke)
  refine mul_nonneg_of_star ?_ (mul_nonneg_of_star (inverse_nonneg_of_star hb') ha)
  clear e3
  induction n with
  | zero => rw [pow_zero]; exact zero_le_one
  | succ n _ => 
    have : ∀ n : ℕ, 0 ≤ (Ring.inverse (br u k * Ring.inverse (br u 1))) ^ n := fun n => by
      induction n with
      | zero => rw [pow_zero]; exact zero_le_one
      | succ n ih => rw [pow_succ]; exact mul_nonneg_of_star ih hkn
    exact this _

omit [StarRing L] [PartialOrder L] [StarOrderedRing L] in
include h hk hke in
theorem isUnit_wt {n : ℕ} (w : Path e k n) : IsUnit (wt e k u w) := by
  have h1 : IsUnit (br u 1) := isUnit_br h.sep one_ne_zero (by have := h.three_le; simp; omega)
  have hin := (isPath_iff_inside _).1 w.2
  have h0 : Inside e (fun r : Fin k => -((r : ℕ) : ℤ)) := by
    have := hin 0 (Nat.zero_le _)
    have e2 : pos w.1 0 = fun r : Fin k => -((r : ℕ) : ℤ) := funext fun r => pos_zero w.1 r
    rwa [e2] at this
  exact (((h1.mul (isUnit_br_k h hk hke).ringInverse).pow n).mul (isUnit_dim h.sep h0).ringInverse).mul
    (isUnit_dim h.sep (hin n le_rfl))

include hs1 hs2 hp hk hke in
/-- **The trace is positive.** -/
theorem alcTr_nonneg (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :
    0 ≤ alcTr k h hs m (x * ustar u.mul_inv hu m x) := by
  rw [alcTr_mul_ustar hu h hs hs1 hs2]
  refine sum_nonneg fun w _ => sum_nonneg fun v _ => ?_
  rw [← mul_assoc, mul_comm (wt e k u w)]
  exact star_right_conjugate_nonneg (wt_nonneg h hp hk hke w) _

include hs1 hs2 hp hk hke in
/-- **The null space of the trace is the kernel of `π^{(k,e)}`.** -/
theorem alcTr_null_iff [NoZeroDivisors L] (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :
    alcTr k h hs m (x * ustar u.mul_inv hu m x) = 0 ↔ piRep k h hs m x = 0 := by
  have hnn : ∀ (w : Path e k (m + 1)) (z : L), 0 ≤ wt e k u w * (z * star z) := fun w z => by
    rw [← mul_assoc, mul_comm (wt e k u w)]
    exact star_right_conjugate_nonneg (wt_nonneg h hp hk hke w) _
  rw [alcTr_mul_ustar hu h hs hs1 hs2,
    sum_eq_zero_iff_of_nonneg fun w _ => sum_nonneg fun v _ => hnn _ _]
  constructor
  · intro h1
    refine LinearMap.pi_ext' fun v => LinearMap.ext_ring (funext fun w => ?_)
    have h3 := (sum_eq_zero_iff_of_nonneg fun v _ => hnn _ _).1 (h1 w (mem_univ _)) v (mem_univ _)
    have h4 := ((isUnit_wt h hk hke w).mul_right_eq_zero).1 h3
    rcases mul_eq_zero.1 h4 with h5 | h5
    · exact h5
    · exact star_eq_zero.1 h5
  · intro h1 w _
    refine sum_eq_zero fun v _ => ?_
    rw [h1, LinearMap.zero_apply, Pi.zero_apply, zero_mul, mul_zero]

end Form

end QOU.WenzlPath.Alcove
