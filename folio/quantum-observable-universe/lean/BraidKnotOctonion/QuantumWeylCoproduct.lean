import BraidKnotOctonion.QuantumWeylCoproductString
import BraidKnotOctonion.QuantumSl2WeightBraidAction

/-!
# The coproduct of the quantum Weyl element

**Theorem** (`weyl_coproduct`; Kirillov–Reshetikhin, Levendorskii–Soibelman; Lusztig 1993, 5.3.4).
Let `R` be a commutative ring with a unit `s`, `q = s²`, such that `q − q⁻¹` and all `[n]`, `n ≥ 1`, are
units. For weight modules `M`, `N` of `U_q(sl₂)` over `R` with finitely many weights, Lusztig's quantum
Weyl element `T` satisfies

  `T_{M ⊗ N} = (T_M ⊗ T_N) · Σ_k c_k E^k ⊗ F^k`.

Over a field in which `s` is not a root of unity and `2 ≠ 0`, every finite-dimensional module of type 1
is a weight module (`exists_wtRep`).

**Proof.** The strings `F^b w` of the highest-weight vectors `w` span a weight module
(`strings_eq_top`). For a vector `x` of weight `p ≥ 0` with `E^{r+1} x = 0`, the vector `w = E^r x` is a
highest-weight vector, and `E^r F^r w` is a unit times `w`; subtracting a multiple of `F^r w` from `x`
lowers `r`. For `p < 0` exchange `E` and `F`. On two strings the formula is `weylOp_strings`. ∎

-- Ref: [lusztig1993] 5.3.4; [toledano-laredo2000] §6.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

section Total

variable {R : Type*} [CommRing R] {s si : R} {hsi : s * si = 1} {A : Type*} [Ring A] [Algebra R A]

/-- The quantum Weyl element on a weight module: Lusztig's sum on each weight space. -/
noncomputable def WtRep.weyl (ρ : WtRep hsi A) (K : ℕ) : A :=
  ∑ a ∈ ρ.S, weylOp ρ.toRepIn K a * ρ.P a

lemma map_weylOp_alg {q qi : R} {B : Type*} [Ring B] [Algebra R B] (f : A →ₐ[R] B)
    (ρ : RepIn q qi A) (K : ℕ) (n : ℤ) : f (weylOp ρ K n) = weylOp (ρ.map f) K n := by
  rw [weylOp, weylOp, map_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [map_sum]
  refine sum_congr rfl fun k _ => ?_
  split_ifs
  · simp only [map_smul, map_mul, divPow, map_pow]; rfl
  · exact map_zero f

/-- On a vector of weight `d` only one term of `weyl` acts. -/
lemma weyl_apply {W : Type*} [AddCommGroup W] [Module R W] (ρ : WtRep hsi A)
    (f : A →ₐ[R] Module.End R W) (K : ℕ) {d : ℤ} {z : W} (hz : f (ρ.P d) z = z) :
    f (ρ.weyl K) z = weylOp (ρ.toRepIn.map f) K d z := by
  have h0 : ∀ a, a ≠ d → f (ρ.P a) z = 0 := fun a ha => by
    rw [← hz, ← Module.End.mul_apply, ← map_mul, ρ.P_mul, if_neg ha, map_zero]; rfl
  rw [WtRep.weyl, map_sum, LinearMap.sum_apply, ← map_weylOp_alg]
  by_cases hd : d ∈ ρ.S
  · rw [sum_eq_single_of_mem d hd fun a _ ha => by
      rw [map_mul, Module.End.mul_apply, h0 a ha, map_zero], map_mul, Module.End.mul_apply, hz]
  · have : z = 0 := by rw [← hz, ρ.P_eq_zero hd, map_zero]; rfl
    rw [this]; simp

end Total

variable {R : Type*} [CommRing R] {s si : R} {hsi : s * si = 1}

/-! ### Strings of highest-weight vectors -/

section Strings

/-- `q^j − q^{−j}` is a unit for `j ≠ 0`, when `q − q⁻¹` and all `[n]`, `n ≥ 1`, are. -/
lemma isUnit_zpow_sub (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) {j : ℤ} (hj : j ≠ 0) :
    IsUnit (zpowOf s si hsi (2 * j) - zpowOf s si hsi (-(2 * j))) := by
  have h : ∀ n : ℕ, IsUnit (zpowOf s si hsi (2 * (n + 1 : ℕ)) - zpowOf s si hsi (-(2 * (n + 1 : ℕ)))) := by
    intro n
    rw [show 2 * ((n + 1 : ℕ) : ℤ) = ((2 * (n + 1) : ℕ) : ℤ) by push_cast; ring, zpowOf_natCast,
      zpowOf_neg_natCast, pow_mul, pow_mul, ← qintOf_mul_sub]
    exact (hu n).mul hu'
  rcases lt_or_gt_of_ne hj with h0 | h0
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, j = -((n + 1 : ℕ) : ℤ) := ⟨(-j - 1).toNat, by omega⟩
    have := (h n).neg
    rw [neg_sub] at this
    rwa [hn, mul_neg, neg_neg]
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, j = ((n + 1 : ℕ) : ℤ) := ⟨(j - 1).toNat, by omega⟩
    rw [hn]; exact h n

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- Exchange of `E` and `F`: a weight module with the opposite weights. -/
def WtRep.symm (ρ : WtRep hsi (Module.End R M)) : WtRep hsi (Module.End R M) where
  E := ρ.F
  F := ρ.E
  Kp := ρ.Km
  Km := ρ.Kp
  Kp_Km := ρ.Km_Kp
  Km_Kp := ρ.Kp_Km
  KE := by
    rw [RepIn.Km_F (sq_mul_sq hsi) ρ.toRepIn, smul_mul_assoc, mul_assoc, ρ.Km_Kp, mul_one]
  KF := by
    rw [RepIn.Km_E (sq_mul_sq hsi) ρ.toRepIn, smul_mul_assoc, mul_assoc, ρ.Km_Kp, mul_one]
  EF := by
    rw [← neg_sub (ρ.E * ρ.F), smul_neg, ρ.EF, neg_sub]
  S := ρ.S.image fun a => -a
  P a := ρ.P (-a)
  P_mul a b := by
    rw [ρ.P_mul]
    by_cases h : a = b
    · rw [if_pos (by rw [h]), if_pos h]
    · rw [if_neg (by omega), if_neg h]
  P_sum := by
    rw [sum_image fun a _ b _ h => neg_injective h]
    simp only [neg_neg]
    exact ρ.P_sum
  Kp_P a := by rw [WtRep.Km_P]; congr 2; ring
  E_P a := by rw [ρ.F_P]; congr 2; ring
  F_P a := by rw [ρ.E_P]; congr 2; ring

variable (ρ : WtRep hsi (Module.End R M))

/-- `E F^{b+1} w = [b+1] (q^{m−b} − q^{b−m})/(q − q⁻¹) F^b w`, for `w` of weight `m` with `E w = 0`. -/
lemma E_F_pow_weight (hu' : IsUnit (s ^ 2 - si ^ 2)) {m : ℤ} {w : M} (hE : ρ.E w = 0)
    (hP : ρ.P m w = w) (b : ℕ) :
    ρ.E ((ρ.F ^ (b + 1)) w) = (qintOf (s ^ 2) (si ^ 2) (b + 1) * (Ring.inverse (s ^ 2 - si ^ 2) *
      (zpowOf s si hsi (2 * (m - b)) - zpowOf s si hsi (-(2 * (m - b)))))) • (ρ.F ^ b) w := by
  have h := LinearMap.congr_fun (RepIn.E_F_pow (sq_mul_sq hsi) hu' ρ.toRepIn b) w
  rw [LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, hE, map_zero, sub_zero,
    LinearMap.smul_apply, Module.End.mul_apply] at h
  have hKp : ρ.Kp w = zpowOf s si hsi (2 * m) • w := by
    have := LinearMap.congr_fun (ρ.Kp_P m) w
    rwa [Module.End.mul_apply, LinearMap.smul_apply, hP] at this
  have hKm : ρ.Km w = zpowOf s si hsi (-(2 * m)) • w := by
    have := LinearMap.congr_fun (WtRep.Km_P ρ m) w
    rwa [Module.End.mul_apply, LinearMap.smul_apply, hP] at this
  have e1 : (si ^ 2) ^ b * zpowOf s si hsi (2 * m) = zpowOf s si hsi (2 * (m - b)) := by
    rw [← pow_mul, ← zpowOf_neg_natCast s si hsi, zpowOf_mul]; congr 1; push_cast; ring
  have e2 : (s ^ 2) ^ b * zpowOf s si hsi (-(2 * m)) = zpowOf s si hsi (-(2 * (m - b))) := by
    rw [← pow_mul, ← zpowOf_natCast s si hsi, zpowOf_mul]; congr 1; push_cast; ring
  have hD : ρ.Dk b w = (Ring.inverse (s ^ 2 - si ^ 2) *
      (zpowOf s si hsi (2 * (m - b)) - zpowOf s si hsi (-(2 * (m - b))))) • w := by
    rw [RepIn.Dk, LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      LinearMap.smul_apply, hKp, hKm, smul_smul, smul_smul, e1, e2, ← sub_smul, smul_smul]
  rw [h, hD, map_smul, smul_smul]

lemma F_pow_weight {m : ℤ} {w : M} (hP : ρ.P m w = w) (b : ℕ) :
    ρ.P (m - 2 * b) ((ρ.F ^ b) w) = (ρ.F ^ b) w := by
  have := LinearMap.congr_fun (WtRep.F_pow_P ρ b m) w
  rw [Module.End.mul_apply, Module.End.mul_apply, hP] at this
  exact this.symm

lemma E_pow_weight {m : ℤ} {w : M} (hP : ρ.P m w = w) (b : ℕ) :
    ρ.P (m + 2 * b) ((ρ.E ^ b) w) = (ρ.E ^ b) w := by
  have := LinearMap.congr_fun (WtRep.E_pow_P ρ b m) w
  rw [Module.End.mul_apply, Module.End.mul_apply, hP] at this
  exact this.symm

variable (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)))
include hu' hu

lemma isUnit_coeff {j : ℤ} (hj : j ≠ 0) (b : ℕ) :
    IsUnit (qintOf (s ^ 2) (si ^ 2) (b + 1) * (Ring.inverse (s ^ 2 - si ^ 2) *
      (zpowOf s si hsi (2 * j) - zpowOf s si hsi (-(2 * j))))) :=
  (hu b).mul ((hu'.ringInverse).mul (isUnit_zpow_sub hu' hu hj))

/-- A vector of negative weight killed by `E` is zero. -/
lemma eq_zero_of_neg {m : ℤ} (hm : m < 0) {w : M} (hE : ρ.E w = 0) (hP : ρ.P m w = w) : w = 0 := by
  obtain ⟨L, hL⟩ := ρ.exists_nil
  have h : ∀ b, (ρ.F ^ b) w = 0 → w = 0 := by
    intro b
    induction b with
    | zero => exact fun h => h
    | succ b ih =>
      intro h
      have h1 := E_F_pow_weight ρ hu' hE hP b
      rw [h, map_zero] at h1
      exact ih ((isUnit_coeff (hsi := hsi) hu' hu (show m - b ≠ 0 by omega) b).smul_eq_zero.1 h1.symm)
  exact h (L + 1) (by rw [hL.2]; rfl)

/-- A vector of weight `m ≥ 0` killed by `E` is a highest-weight vector with `F^{m+1} w = 0`. -/
lemma isHighest_of_weight {m : ℕ} {w : M} (hE : ρ.E w = 0) (hP : ρ.P m w = w) :
    IsHighest ρ.toRepIn m w := by
  refine ⟨hE, ?_, ?_⟩
  · have := LinearMap.congr_fun (ρ.Kp_P m) w
    rw [Module.End.mul_apply, LinearMap.smul_apply, hP] at this
    rw [this, show 2 * (m : ℤ) = ((2 * m : ℕ) : ℤ) by push_cast; ring, zpowOf_natCast, pow_mul]
  · refine eq_zero_of_neg ρ hu' hu (m := m - 2 * (m + 1 : ℕ)) (by push_cast; omega) ?_
      (F_pow_weight ρ hP _)
    rw [E_F_pow_weight ρ hu' hE hP m, sub_self, mul_zero, neg_zero, sub_self, mul_zero, mul_zero,
      zero_smul]

/-- `E^r F^r w` is a unit times `w`, for `r ≤ m`. -/
lemma E_pow_F_pow {m : ℤ} {w : M} (hE : ρ.E w = 0) (hP : ρ.P m w = w) (r : ℕ) (hr : (r : ℤ) ≤ m) :
    ∃ c : R, IsUnit c ∧ (ρ.E ^ r) ((ρ.F ^ r) w) = c • w := by
  induction r with
  | zero => exact ⟨1, isUnit_one, by simp⟩
  | succ r ih =>
    obtain ⟨c, hc, h⟩ := ih (by omega)
    refine ⟨_, (isUnit_coeff (hsi := hsi) hu' hu (show m - r ≠ 0 by omega) r).mul hc, ?_⟩
    rw [pow_succ, Module.End.mul_apply, E_F_pow_weight ρ hu' hE hP r, map_smul, h, smul_smul]

omit hu' hu in
/-- The span of the strings `F^b w` of the highest-weight vectors `w` of weights `m ≥ 0`. -/
def WtRep.strings : Submodule R M :=
  Submodule.span R {x | ∃ (m b : ℕ) (w : M), ρ.E w = 0 ∧ ρ.P m w = w ∧ b ≤ m ∧ x = (ρ.F ^ b) w}

/-- Vectors of weight `p ≥ 0` lie in the span of the strings. -/
lemma mem_strings_of_nonneg {p : ℤ} (hp : 0 ≤ p) {x : M} (hP : ρ.P p x = x) : x ∈ ρ.strings := by
  have key : ∀ r x, ρ.P p x = x → (ρ.E ^ r) x = 0 → x ∈ ρ.strings := by
    intro r
    induction r with
    | zero => intro x _ h; rw [show x = 0 from h]; exact Submodule.zero_mem _
    | succ r ih =>
      intro x hx h
      have hE : ρ.E ((ρ.E ^ r) x) = 0 := by rw [← Module.End.mul_apply, ← pow_succ']; exact h
      have hw := E_pow_weight ρ hx r
      obtain ⟨c, hc, hcw⟩ := E_pow_F_pow ρ hu' hu hE hw r (by omega)
      have hF := F_pow_weight ρ hw r
      rw [show p + 2 * r - 2 * r = p by ring] at hF
      have h1 : x - Ring.inverse c • (ρ.F ^ r) ((ρ.E ^ r) x) ∈ ρ.strings := ih _
        (by rw [map_sub, map_smul, hx, hF])
        (by rw [map_sub, map_smul, hcw, smul_smul, Ring.inverse_mul_cancel _ hc, one_smul, sub_self])
      have h2 : (ρ.F ^ r) ((ρ.E ^ r) x) ∈ ρ.strings := by
        obtain ⟨m, hm⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ p + 2 * r by omega)
        rw [hm] at hw
        exact Submodule.subset_span ⟨m, r, _, hE, hw, by omega, rfl⟩
      have := Submodule.add_mem _ h1 (Submodule.smul_mem _ (Ring.inverse c) h2)
      rwa [sub_add_cancel] at this
  obtain ⟨L, hL⟩ := ρ.exists_nil
  exact key (L + 1) x hP (by rw [hL.1]; rfl)

omit hu in
/-- `E` preserves the span of the strings. -/
lemma E_mem_strings {x : M} (hx : x ∈ ρ.strings) : ρ.E x ∈ ρ.strings := by
  refine Submodule.span_le (p := ρ.strings.comap ρ.E).2 ?_ hx
  rintro _ ⟨m, b, w, hE, hP, hb, rfl⟩
  change ρ.E _ ∈ ρ.strings
  rcases b with _ | b
  · rw [pow_zero, Module.End.one_apply, hE]; exact Submodule.zero_mem _
  · rw [E_F_pow_weight ρ hu' hE hP b]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨m, b, w, hE, hP, by omega, rfl⟩)

/-- **The strings of the highest-weight vectors span a weight module.** -/
theorem strings_eq_top : ρ.strings = ⊤ := by
  refine eq_top_iff.2 fun x _ => ?_
  have hsum := LinearMap.congr_fun ρ.P_sum x
  rw [LinearMap.sum_apply] at hsum
  rw [show x = ∑ a ∈ ρ.S, ρ.P a x from hsum.symm]
  refine Submodule.sum_mem _ fun p _ => ?_
  have hP : ρ.P p (ρ.P p x) = ρ.P p x := by rw [← Module.End.mul_apply, ρ.P_self]
  rcases le_or_gt 0 p with hp | hp
  · exact mem_strings_of_nonneg ρ hu' hu hp hP
  -- weight `p < 0`: use the strings of the lowest-weight vectors
  have h1 : ρ.P p x ∈ ρ.symm.strings := mem_strings_of_nonneg ρ.symm hu' hu (p := -p) (by omega)
    (by change ρ.P (- -p) _ = _; rw [neg_neg]; exact hP)
  refine Submodule.span_le (p := ρ.strings).2 ?_ h1
  rintro _ ⟨m, b, u, hF, hPu, hb, rfl⟩
  change (ρ.E ^ b) u ∈ ρ.strings
  obtain ⟨c, hc, h2⟩ := E_pow_F_pow ρ.symm hu' hu hF hPu m le_rfl
  have hH := (isHighest_of_weight ρ.symm hu' hu hF hPu).F
  have hw : ρ.P m ((ρ.E ^ m) u) = (ρ.E ^ m) u := by
    have := E_pow_weight ρ (m := -(m : ℤ)) hPu m
    rwa [show -(m : ℤ) + 2 * m = m by ring] at this
  have hE : ρ.E ((ρ.E ^ m) u) = 0 := by rw [← Module.End.mul_apply, ← pow_succ']; exact hH
  have hu3 : u ∈ ρ.strings := by
    have h3 : (ρ.F ^ m) ((ρ.E ^ m) u) ∈ ρ.strings :=
      Submodule.subset_span ⟨m, m, _, hE, hw, le_rfl, rfl⟩
    have h4 := Submodule.smul_mem _ (Ring.inverse c) h3
    rwa [show (ρ.F ^ m) ((ρ.E ^ m) u) = c • u from h2, smul_smul, Ring.inverse_mul_cancel _ hc,
      one_smul] at h4
  clear hb
  induction b with
  | zero => exact hu3
  | succ b ih => rw [pow_succ', Module.End.mul_apply]; exact E_mem_strings ρ hu' ih

/-- To check a linear identity on a weight module it is enough to check it on the string vectors
`F^b w`, `b ≤ m`, written with `strMap`. -/
lemma ext_strings {W : Type*} [AddCommGroup W] [Module R W] {f g : M →ₗ[R] W}
    (h : ∀ (m a b : ℕ) (w : M), IsHighest ρ.toRepIn m w → a + b = m → (m : ℤ) ∈ ρ.S →
      ρ.P ((a : ℤ) - b) (strMap ρ.toRepIn m w (Y R a b)) = strMap ρ.toRepIn m w (Y R a b) →
        f (strMap ρ.toRepIn m w (Y R a b)) = g (strMap ρ.toRepIn m w (Y R a b))) : f = g := by
  refine LinearMap.ext_on (strings_eq_top ρ hu' hu) ?_
  rintro _ ⟨n, l, w, hE, hP, hln, rfl⟩
  by_cases hS : (n : ℤ) ∈ ρ.S
  swap
  · have : w = 0 := by rw [← hP, ρ.P_eq_zero hS]; rfl
    rw [this, map_zero, map_zero, map_zero]
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le hln
  have hY : strMap ρ.toRepIn (l + a) w (Y R a l) =
      Ring.inverse (qfall (s ^ 2) (si ^ 2) (l + a) l) • (ρ.F ^ l) w := by
    rw [strMap_Y, if_pos (add_comm a l)]
  have hPF : ρ.P ((a : ℤ) - l) ((ρ.F ^ l) w) = (ρ.F ^ l) w := by
    have := F_pow_weight ρ hP l
    rwa [show ((l + a : ℕ) : ℤ) - 2 * l = a - l by push_cast; ring] at this
  have key := h (l + a) a l w (isHighest_of_weight ρ hu' hu hE hP) (add_comm a l) hS
    (by rw [hY, map_smul, hPF])
  have hq := isUnit_qfall (m := l + a) hu (Nat.le_add_right l a)
  rw [hY, map_smul, map_smul] at key
  have h6 := congrArg (qfall (s ^ 2) (si ^ 2) (l + a) l • ·) key
  simp only [smul_smul, Ring.mul_inverse_cancel _ hq, one_smul] at h6
  exact h6

end Strings

section Coproduct

variable {M N : Type*} [AddCommGroup M] [Module R M]
  [AddCommGroup N] [Module R N]

/-- Weights add in a tensor product. -/
lemma tensor_weight (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) {p r : ℤ}
    {x : M} {y : N} (hx : ρ.P p x = x) (hy : σ.P r y = y) :
    Module.endTensorEndAlgHom (R := R) (S := R) (A := R) (tensorP ρ σ (p + r)) (x ⊗ₜ y) =
      x ⊗ₜ y := by
  have h1 : (x ⊗ₜ[R] y) = Module.endTensorEndAlgHom (R := R) (S := R) (A := R)
      (ρ.P p ⊗ₜ[R] σ.P r) (x ⊗ₜ y) := by
    change _ = ρ.P p x ⊗ₜ[R] σ.P r y
    rw [hx, hy]
  conv_lhs => rw [h1]
  rw [← Module.End.mul_apply, ← map_mul, tensorP_mul, if_pos rfl, ← h1]

lemma weyl_apply_id (ρ : WtRep hsi (Module.End R M)) (K : ℕ) {d : ℤ} {z : M} (hz : ρ.P d z = z) :
    ρ.weyl K z = weylOp ρ.toRepIn K d z :=
  weyl_apply ρ (AlgHom.id R _) K hz

/-- The right side of the coproduct formula on weight vectors. -/
lemma weyl_rSum_apply (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) (K : ℕ)
    {p r : ℤ} {x : M} {y : N} (hx : ρ.P p x = x) (hy : σ.P r y = y) :
    Module.endTensorEndAlgHom (R := R) (S := R) (A := R)
        ((ρ.weyl K ⊗ₜ[R] σ.weyl K) * rSum s si ρ.E σ.F K) (x ⊗ₜ y) =
      ∑ k ∈ range (K + 1), rcoefOf s si k •
        (weylOp ρ.toRepIn K (p + 2 * k) ((ρ.E ^ k) x) ⊗ₜ[R]
          weylOp σ.toRepIn K (r - 2 * k) ((σ.F ^ k) y)) := by
  rw [map_mul, Module.End.mul_apply, rSum, map_sum, LinearMap.sum_apply, map_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [map_smul, LinearMap.smul_apply, map_smul]
  congr 1
  change ρ.weyl K ((ρ.E ^ k) x) ⊗ₜ[R] σ.weyl K ((σ.F ^ k) y) = _
  have hEx : ρ.P (p + 2 * k) ((ρ.E ^ k) x) = (ρ.E ^ k) x := by
    have := LinearMap.congr_fun (WtRep.E_pow_P ρ k p) x
    rw [Module.End.mul_apply, Module.End.mul_apply, hx] at this
    exact this.symm
  have hFy : σ.P (r - 2 * k) ((σ.F ^ k) y) = (σ.F ^ k) y := by
    have := LinearMap.congr_fun (WtRep.F_pow_P σ k r) y
    rw [Module.End.mul_apply, Module.End.mul_apply, hy] at this
    exact this.symm
  rw [weyl_apply_id ρ K hEx, weyl_apply_id σ K hFy]

/-- The coproduct formula on two strings, for the total operators. -/
lemma weyl_coproduct_strings (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (ρ : WtRep hsi (Module.End R M))
    (σ : WtRep hsi (Module.End R N)) {m m' a b c d K : ℕ} {w : M} {w' : N}
    (hw : IsHighest ρ.toRepIn m w) (hw' : IsHighest σ.toRepIn m' w') (hK : a + b + c + d < K)
    (hP : ρ.P ((a : ℤ) - b) (strMap ρ.toRepIn m w (Y R a b)) = strMap ρ.toRepIn m w (Y R a b))
    (hP' : σ.P ((c : ℤ) - d) (strMap σ.toRepIn m' w' (Y R c d)) =
      strMap σ.toRepIn m' w' (Y R c d)) :
    Module.endTensorEndAlgHom (R := R) (S := R) (A := R) ((ρ.tensor σ).weyl K)
        (strMap ρ.toRepIn m w (Y R a b) ⊗ₜ strMap σ.toRepIn m' w' (Y R c d)) =
      Module.endTensorEndAlgHom (R := R) (S := R) (A := R)
        ((ρ.weyl K ⊗ₜ[R] σ.weyl K) * rSum s si ρ.E σ.F K)
        (strMap ρ.toRepIn m w (Y R a b) ⊗ₜ strMap σ.toRepIn m' w' (Y R c d)) := by
  rw [weyl_rSum_apply ρ σ K hP hP',
    ← weylOp_strings (sq_mul_sq hsi) hu' hu hw hw' a b c d K hK,
    weyl_apply (ρ.tensor σ) _ K (tensor_weight ρ σ hP hP'),
    show (a : ℤ) - b + (c - d) = a - b + c - d by ring]
  rfl

/-- **The coproduct of the quantum Weyl element**: `T_{M ⊗ N} = (T_M ⊗ T_N) · Σ_k c_k E^k ⊗ F^k`. -/
theorem weyl_coproduct (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (ρ : WtRep hsi (Module.End R M))
    (σ : WtRep hsi (Module.End R N)) {K : ℕ} (hK : ∀ a ∈ ρ.S, ∀ b ∈ σ.S, a + b < K) :
    Module.endTensorEndAlgHom (R := R) (S := R) (A := R) ((ρ.tensor σ).weyl K) =
      Module.endTensorEndAlgHom (R := R) (S := R) (A := R)
        ((ρ.weyl K ⊗ₜ[R] σ.weyl K) * rSum s si ρ.E σ.F K) := by
  refine TensorProduct.curry_injective (ext_strings ρ hu' hu fun m a b w hw hab hm hP =>
    ext_strings σ hu' hu fun m' c d w' hw' hcd hm' hP' => ?_)
  rw [TensorProduct.curry_apply, TensorProduct.curry_apply]
  exact weyl_coproduct_strings hu' hu ρ σ hw hw' (by have := hK _ hm _ hm'; omega) hP hP'

end Coproduct

end QOU.Mass.QuantumSl2.Alg
