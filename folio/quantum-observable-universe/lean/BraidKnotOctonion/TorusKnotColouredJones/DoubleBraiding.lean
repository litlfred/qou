import BraidKnotOctonion.WeightModuleChebyshev

/-!
# The double braiding on highest weight vectors of `V_a ⊗ V_b`

Let `V_a` be the module of `U_q(sl₂)` of dimension `a + 1`, `q = s²`, and `C(c) = c (c + 2)`. If `x ∈ V_a ⊗ V_b` has weight `c` and
`E x = 0`, the double braiding acts on it by a scalar:

  `Ř Ř x = s^{C(c) - C(a) - C(b)} x`      (`dbl_hw`).

*Proof.* Let `x_{i,j}` be the coordinate of `x` at `v_i ⊗ v_j`. The equation `E x = 0` relates `x_{i+1,j}` and `x_{i,j+1}`, so it
gives the ratio of the two extreme coordinates `x_{k,0}`, `x_{0,k}`, `2k = a + b - c`, and `x` is zero if all `x_{0,k}` are. In
`Ř x = P Θ Σ c_n E^n ⊗ F^n x` only the term `n = 0` reaches the coordinates at `v_0`, the vector that `F` never hits. So one
extreme coordinate of `Ř x` is a power of `s` times the other extreme coordinate of `x`. Going round twice, the quantum integers
cancel and a power of `s` is left. ∎

The base ring is any commutative ring in which the `q^n - 1`, `n > 0`, are units.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII, VIII, XIV.
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000
set_option maxHeartbeats 800000

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R]

/-! ### Coordinates -/

/-- The coordinate at `v_i`, zero for `i > a`. -/
noncomputable def cf (a i : ℕ) : V R a →ₗ[R] R := if h : i < a + 1 then LinearMap.proj ⟨i, h⟩ else 0

theorem cf_vb {a i : ℕ} (j : Fin (a + 1)) : cf (R := R) a i (vb a j) = if i = j then 1 else 0 := by
  rw [cf]
  split_ifs with h h' h'
  · rw [LinearMap.proj_apply]; subst h'; exact Pi.single_eq_same _ _
  · rw [LinearMap.proj_apply]; exact Pi.single_eq_of_ne (fun e => h' (congrArg Fin.val e)) _
  · exact absurd (h' ▸ j.isLt) h
  · rfl

theorem lin_ext_vb {a : ℕ} {f g : V R a →ₗ[R] R} (h : ∀ j, f (vb a j) = g (vb a j)) : f = g :=
  (Pi.basisFun R (Fin (a + 1))).ext fun j => by rw [Pi.basisFun_apply]; exact h j

variable {s si : R} {hsi : s * si = 1}

local notation "z" => zpowOf s si hsi

theorem cf_E (q qi : R) (a i : ℕ) : cf a i ∘ₗ irrepE q qi a = qintOf q qi (a - i) • cf a (i + 1) :=
  lin_ext_vb fun j => by
    obtain ⟨j, hj⟩ := j
    rw [LinearMap.comp_apply, LinearMap.smul_apply, cf_vb]
    cases j with
    | zero => rw [irrepE_vb_zero a _ rfl, map_zero, if_neg (Nat.succ_ne_zero i), smul_zero]
    | succ j =>
      rw [irrepE_vb_succ, map_smul, cf_vb]
      by_cases h : i = j
      · subst h; rw [if_pos rfl, if_pos rfl]
      · rw [if_neg h, if_neg fun e => h (Nat.succ_injective e), smul_zero, smul_zero]

theorem cf_zero_F (q qi : R) (a : ℕ) : cf a 0 ∘ₗ irrepF q qi a = 0 :=
  lin_ext_vb fun j => by
    rw [LinearMap.comp_apply, LinearMap.zero_apply, irrepF_vb]
    split_ifs with h
    · rw [map_smul, cf_vb, if_neg (Nat.succ_ne_zero _).symm, smul_zero]
    · exact map_zero _

theorem cf_Kp (a i : ℕ) : cf a i ∘ₗ irrepKp (s ^ 2) (si ^ 2) a = z (2 * wt a i) • cf a i :=
  lin_ext_vb fun j => by
    rw [LinearMap.comp_apply, LinearMap.smul_apply, irrepKp_vb, map_smul, cf_vb,
      irrepKpOf_diag_eq s si hsi (Nat.le_of_lt_succ j.isLt)]
    split_ifs with h
    · rw [h]
    · rw [smul_zero, smul_zero]

theorem cf_P (a i : ℕ) (c : ℤ) : cf a i ∘ₗ (irrepWt (R := R) hsi a).P c = if wt a i = c then cf a i else 0 :=
  lin_ext_vb fun j => by
    rw [LinearMap.comp_apply]
    change cf a i (opOn a (fun j => if wt a j = c then vb a j else 0) (vb a j)) = _
    rw [opOn_vb]
    by_cases h : i = j
    · subst h
      split_ifs <;> simp
    · have h0 : cf (R := R) a i (vb a j) = 0 := by rw [cf_vb, if_neg h]
      split_ifs <;> simp [h0]

/-- The coordinate at `v_i ⊗ v_j`. -/
noncomputable def co (a b i j : ℕ) : V R a ⊗[R] V R b →ₗ[R] R := LinearMap.mul' R R ∘ₗ TensorProduct.map (cf a i) (cf b j)

theorem co_tmul (a b i j : ℕ) (x : V R a) (y : V R b) : co a b i j (x ⊗ₜ y) = cf a i x * cf b j y := rfl

theorem co_comm (a b i j : ℕ) (x : V R a ⊗[R] V R b) : co b a j i (TensorProduct.comm R _ _ x) = co a b i j x :=
  LinearMap.congr_fun (f := co b a j i ∘ₗ (TensorProduct.comm R _ _).toLinearMap)
    (TensorProduct.ext' fun _ _ => mul_comm _ _) x

theorem co_ten {a b i j i' j' : ℕ} {X : Module.End R (V R a)} {Y : Module.End R (V R b)} {c d : R}
    (hX : cf a i ∘ₗ X = c • cf a i') (hY : cf b j ∘ₗ Y = d • cf b j') (x : V R a ⊗[R] V R b) :
    co a b i j (endTensor _ _ (X ⊗ₜ Y) x) = c * d * co a b i' j' x := by
  have h : co a b i j ∘ₗ endTensor (V R a) (V R b) (X ⊗ₜ[R] Y) = (c * d) • co a b i' j' :=
    TensorProduct.ext' fun x y => by
      change cf a i (X x) * cf b j (Y y) = c * d * (cf a i' x * cf b j' y)
      have h1 : cf a i (X x) = c * cf a i' x := LinearMap.congr_fun hX x
      have h2 : cf b j (Y y) = d * cf b j' y := LinearMap.congr_fun hY y
      rw [h1, h2]; ring
  have h' := LinearMap.congr_fun h x
  rw [LinearMap.comp_apply, LinearMap.smul_apply, smul_eq_mul] at h'
  exact h'

theorem co_ten_zero (a b i j : ℕ) (X : Module.End R (V R a)) {Y : Module.End R (V R b)} (hY : cf b j ∘ₗ Y = 0)
    (x : V R a ⊗[R] V R b) : co a b i j (endTensor _ _ (X ⊗ₜ Y) x) = 0 := by
  have h : co a b i j ∘ₗ endTensor (V R a) (V R b) (X ⊗ₜ[R] Y) = 0 :=
    TensorProduct.ext' fun x y => by
      change cf a i (X x) * cf b j (Y y) = 0
      have h2 : cf b j (Y y) = 0 := LinearMap.congr_fun hY y
      rw [h2, mul_zero]
  have h' := LinearMap.congr_fun h x
  rw [LinearMap.comp_apply] at h'
  exact h'

/-- A vector is determined by its coordinates. -/
theorem ext_co {a b : ℕ} {x y : V R a ⊗[R] V R b} (h : ∀ i j, co a b i j x = co a b i j y) : x = y := by
  refine ((Pi.basisFun R (Fin (a + 1))).tensorProduct (Pi.basisFun R (Fin (b + 1)))).ext_elem fun ⟨i, j⟩ => ?_
  have e : ∀ t, ((Pi.basisFun R (Fin (a + 1))).tensorProduct (Pi.basisFun R (Fin (b + 1)))).repr t (i, j) = co a b i j t := by
    intro t
    refine LinearMap.congr_fun (f := (Finsupp.lapply (i, j)) ∘ₗ
      ((Pi.basisFun R (Fin (a + 1))).tensorProduct (Pi.basisFun R (Fin (b + 1)))).repr.toLinearMap) (g := co a b i j)
      (TensorProduct.ext' fun u v => ?_) t
    rw [co_tmul, cf, cf, dif_pos i.isLt, dif_pos j.isLt]
    change ((Pi.basisFun R (Fin (a + 1))).tensorProduct (Pi.basisFun R (Fin (b + 1)))).repr (u ⊗ₜ v) (i, j) = _
    rw [Module.Basis.tensorProduct_repr_tmul_apply, Pi.basisFun_repr, Pi.basisFun_repr, smul_eq_mul, mul_comm]; rfl
  rw [e, e]; exact h _ _

/-! ### Highest weight vectors -/

section HW

variable (hsi) (a b : ℕ)

/-- `V_a ⊗ V_b`. -/
noncomputable abbrev otW : WtRep hsi (Module.End R (V R a ⊗[R] V R b)) := (irrepWt hsi a).ot (irrepWt hsi b)

variable {a b} {x : V R a ⊗[R] V R b}

theorem co_E (hx : (otW hsi a b).E x = 0) (i j : ℕ) :
    qintOf (s ^ 2) (si ^ 2) (a - i) * z (2 * wt b j) * co a b (i + 1) j x + qintOf (s ^ 2) (si ^ 2) (b - j) * co a b i (j + 1) x = 0 := by
  have h1 : (otW hsi a b).E x = endTensor _ _ (irrepE (s ^ 2) (si ^ 2) a ⊗ₜ irrepKp (s ^ 2) (si ^ 2) b) x +
      endTensor _ _ (1 ⊗ₜ irrepE (s ^ 2) (si ^ 2) b) x := by
    rw [← LinearMap.add_apply, ← map_add]; rfl
  have h2 := congrArg (co a b i j) (h1.symm.trans hx)
  rw [map_add, map_zero, co_ten (cf_E _ _ a i) (cf_Kp (hsi := hsi) b j),
    co_ten (c := 1) (i' := i) (by rw [one_smul]; rfl) (cf_E _ _ b j), one_mul] at h2
  exact h2

theorem isUnit_qint (hs : UnitGeneric s) (hsi : s * si = 1) {n : ℕ} (hn : 0 < n) : IsUnit (qintOf (s ^ 2) (si ^ 2) n) := by
  refine isUnit_of_mul_isUnit_left (y := s ^ 2 - si ^ 2) ?_
  rw [qintOf_mul_sub]; exact hs.pow_sub hsi hn

/-- A highest weight vector with zero coordinates at all `v_0 ⊗ v_k` is zero. -/
theorem hw_eq_zero (hs : UnitGeneric s) (hx : (otW hsi a b).E x = 0) (h0 : ∀ k, co a b 0 k x = 0) : x = 0 := by
  refine ext_co fun i j => ?_
  rw [map_zero]
  induction i generalizing j with
  | zero => exact h0 j
  | succ i ih =>
    have h := co_E hsi hx i j
    rw [ih, mul_zero, add_zero] at h
    by_cases hi : i < a
    · have hu : IsUnit (qintOf (s ^ 2) (si ^ 2) (a - i) * z (2 * wt b j)) := (isUnit_qint hs hsi (by omega)).mul (Units.isUnit _)
      exact hu.mul_right_eq_zero.1 h
    · have hz : cf (R := R) a (i + 1) = 0 := dif_neg (by omega)
      rw [co, hz, TensorProduct.map_zero_left, LinearMap.comp_zero, LinearMap.zero_apply]

/-- The two extreme coordinates of a highest weight vector. -/
theorem co_extreme (hx : (otW hsi a b).E x = 0) (k : ℕ) : ∀ i ≤ k,
    (∏ t ∈ range i, qintOf (s ^ 2) (si ^ 2) (a - t)) * z (∑ t ∈ range i, 2 * wt b (k - 1 - t)) * co a b i (k - i) x =
      (-1) ^ i * (∏ t ∈ range i, qintOf (s ^ 2) (si ^ 2) (b - (k - 1 - t))) * co a b 0 k x := by
  intro i
  induction i with
  | zero => intro _; simp [zpowOf]
  | succ i ih =>
    intro hi
    have h1 := ih (by omega)
    have h2 := co_E hsi hx i (k - 1 - i)
    rw [show k - 1 - i + 1 = k - i by omega] at h2
    rw [prod_range_succ, prod_range_succ, sum_range_succ, zpowOf_add, pow_succ (-1 : R), show k - (i + 1) = k - 1 - i by omega]
    linear_combination (∏ t ∈ range i, qintOf (s ^ 2) (si ^ 2) (a - t)) * z (∑ t ∈ range i, 2 * wt b (k - 1 - t)) * h2
      - qintOf (s ^ 2) (si ^ 2) (b - (k - 1 - i)) * h1

theorem sum_wt (b k : ℕ) : ∑ t ∈ range k, 2 * wt b (k - 1 - t) = 2 * k * b - 2 * k * (k - 1) := by
  rw [← mul_sum, sum_range_reflect (fun t => wt b t) k]
  induction k with
  | zero => simp
  | succ k ih => rw [sum_range_succ, mul_add, ih, wt]; push_cast; ring

/-- **The extreme coordinates**, `x_{k,0}` in terms of `x_{0,k}`. -/
theorem co_extreme' (hx : (otW hsi a b).E x = 0) (k : ℕ) :
    (∏ t ∈ range k, qintOf (s ^ 2) (si ^ 2) (a - t)) * z (2 * k * b - 2 * k * (k - 1)) * co a b k 0 x =
      (-1) ^ k * (∏ t ∈ range k, qintOf (s ^ 2) (si ^ 2) (b - t)) * co a b 0 k x := by
  have h := co_extreme hsi hx k k le_rfl
  rw [Nat.sub_self, sum_wt, prod_range_reflect (fun t => qintOf (s ^ 2) (si ^ 2) (b - t)) k] at h
  exact h

/-- If `k > a`, the coordinate at `v_0 ⊗ v_k` vanishes. -/
theorem co_zero_of_gt (hs : UnitGeneric s) (hx : (otW hsi a b).E x = 0) {k : ℕ} (hk : a < k) : co a b 0 k x = 0 := by
  by_cases hb : k ≤ b
  · have h := co_extreme' hsi hx k
    have hz : cf (R := R) a k = 0 := dif_neg (by omega)
    rw [show co (R := R) a b k 0 = 0 by rw [co, hz, TensorProduct.map_zero_left, LinearMap.comp_zero], LinearMap.zero_apply,
      mul_zero] at h
    have hu : IsUnit ((-1 : R) ^ k * ∏ t ∈ range k, qintOf (s ^ 2) (si ^ 2) (b - t)) := by
      refine (isUnit_neg_one.pow k).mul (IsUnit.prod_iff.2 fun t ht => isUnit_qint hs hsi ?_)
      have := mem_range.1 ht; omega
    exact hu.mul_right_eq_zero.1 h.symm
  · have hz : cf (R := R) b k = 0 := dif_neg (by omega)
    rw [co, hz, TensorProduct.map_zero_right, LinearMap.comp_zero, LinearMap.zero_apply]

end HW

/-! ### The braiding on the coordinates at `v_0` -/

theorem co_theta (a b i j : ℕ) (x : V R a ⊗[R] V R b) :
    co a b i j (endTensor _ _ (theta (irrepWt hsi a) (irrepWt hsi b)) x) = z (wt a i * wt b j) * co a b i j x := by
  have h0 : ∀ c d : ℤ, co a b i j (endTensor _ _ ((irrepWt hsi a).P c ⊗ₜ[R] (irrepWt hsi b).P d) x) =
      if wt a i = c ∧ wt b j = d then co a b i j x else 0 := fun c d => by
    rw [co_ten (c := if wt a i = c then 1 else 0) (d := if wt b j = d then 1 else 0) (i' := i) (j' := j)
      (by rw [cf_P]; split_ifs <;> simp) (by rw [cf_P]; split_ifs <;> simp)]
    by_cases h1 : wt a i = c <;> by_cases h2 : wt b j = d <;> simp [h1, h2]
  have h2 : ∀ {a i : ℕ}, wt a i ∉ (irrepWt (R := R) hsi a).S → cf (R := R) a i = 0 := fun {a i} h => by
    refine dif_neg fun hi => h (mem_image.2 ⟨⟨i, hi⟩, mem_univ _, rfl⟩)
  rw [theta]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, h0, smul_eq_mul]
  by_cases hi : wt a i ∈ (irrepWt (R := R) hsi a).S
  · by_cases hj : wt b j ∈ (irrepWt (R := R) hsi b).S
    · rw [sum_eq_single_of_mem _ hi fun c _ hc => sum_eq_zero fun d _ => by rw [if_neg fun e => hc e.1.symm, mul_zero],
        sum_eq_single_of_mem _ hj fun d _ hd => by rw [if_neg fun e => hd e.2.symm, mul_zero], if_pos ⟨rfl, rfl⟩]
    · have hz : co (R := R) a b i j = 0 := by rw [co, h2 hj, TensorProduct.map_zero_right, LinearMap.comp_zero]
      simp [hz]
  · have hz : co (R := R) a b i j = 0 := by rw [co, h2 hi, TensorProduct.map_zero_left, LinearMap.comp_zero]
    simp [hz]

/-- The weight projections in coordinates. -/
theorem co_P (a b i j : ℕ) (c : ℤ) (h : wt a i + wt b j ≠ c) (x : V R a ⊗[R] V R b) : co a b i j ((otW hsi a b).P c x) = 0 := by
  change co a b i j (endTensor _ _ (∑ e ∈ (irrepWt hsi a).S, (irrepWt hsi a).P e ⊗ₜ[R] (irrepWt hsi b).P (c - e)) x) = 0
  rw [map_sum, LinearMap.sum_apply, map_sum]
  refine sum_eq_zero fun e _ => ?_
  rw [co_ten (c := if wt a i = e then 1 else 0) (d := if wt b j = c - e then 1 else 0) (i' := i) (j' := j)
    (by rw [cf_P]; split_ifs <;> simp) (by rw [cf_P]; split_ifs <;> simp)]
  by_cases h1 : wt a i = e
  · rw [if_neg (show ¬ wt b j = c - e by omega), mul_zero, zero_mul]
  · rw [if_neg h1, zero_mul, zero_mul]

theorem co_rSum (a b i k : ℕ) (x : V R a ⊗[R] V R b) :
    co a b i 0 (endTensor _ _ (rSum s si (irrepE (s ^ 2) (si ^ 2) a) (irrepF (s ^ 2) (si ^ 2) b) k) x) = co a b i 0 x := by
  rw [rSum]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply]
  rw [sum_eq_single_of_mem 0 (mem_range.2 k.succ_pos)]
  · rw [pow_zero, pow_zero, co_ten (c := 1) (d := 1) (i' := i) (j' := 0) (by rw [one_smul]; rfl) (by rw [one_smul]; rfl)]
    simp [rcoefOf, qfactOf]
  · intro n _ hn
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    have hF : cf (R := R) b 0 ∘ₗ (irrepF (s ^ 2) (si ^ 2) b ^ (n + 1) : Module.End R (V R b)) = 0 := by
      rw [pow_succ', Module.End.mul_eq_comp, ← LinearMap.comp_assoc, cf_zero_F, LinearMap.zero_comp]
    rw [co_ten_zero a b i 0 _ hF, smul_zero]

/-- **The braiding on the coordinates at `v_0`.** -/
theorem co_Rc (a b k : ℕ) (x : V R a ⊗[R] V R b) :
    co b a 0 k (Rc (irrepWt hsi a) (irrepWt hsi b) x) = z (wt a k * b) * co a b k 0 x := by
  have h1 := LinearMap.congr_fun (Rc_eq (irrepWt hsi a) (irrepWt hsi b) (irrepWt hsi a).nk_nil.1) x
  rw [show Rc (irrepWt hsi a) (irrepWt hsi b) x = (Rc (irrepWt hsi a) (irrepWt hsi b)).toLinearMap x from rfl, h1]
  change co b a 0 k (TensorProduct.comm R _ _ (endTensor _ _ (theta _ _ * rSum s si _ _ _) x)) = _
  rw [co_comm, map_mul, Module.End.mul_apply, co_theta]
  have h2 := co_rSum (s := s) (si := si) a b k (irrepWt hsi a).nk x
  rw [show wt b 0 = b by simp [wt]]
  exact congrArg _ h2

/-! ### The double braiding -/

theorem Rc_E (hs : UnitGeneric s) {M N : Type u} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) : IsWtHom (ρ.ot σ) (σ.ot ρ) (Rc ρ σ).toLinearMap := by
  have h1 := (ρ.nk_nil.mono (le_max_left ρ.nk σ.nk))
  have h2 := (σ.nk_nil.mono (le_max_right ρ.nk σ.nk))
  have h := rCheckWt_intertwines ρ σ (by simpa using hs.pow_sub hsi one_pos) h1.1 h2.2 fun j _ => hs.qfactOf hsi _
  rw [← Rc_eq ρ σ h1.1] at h
  exact isWtHom_of_Kp hs h.1 h.2.1 h.2.2

/-- `C(c) = c (c + 2)`. -/
def cas (c : ℤ) : ℤ := c * (c + 2)

/-- **The double braiding on a highest weight vector of weight `c`** is `s^{C(c) - C(a) - C(b)}`. -/
theorem dbl_hw (hs : UnitGeneric s) {a b : ℕ} {c : ℤ} {x : V R a ⊗[R] V R b} (hx : (otW hsi a b).E x = 0)
    (hc : (otW hsi a b).P c x = x) :
    Rc (irrepWt hsi b) (irrepWt hsi a) (Rc (irrepWt hsi a) (irrepWt hsi b) x) = z (cas c - cas a - cas b) • x := by
  set y := Rc (irrepWt hsi a) (irrepWt hsi b) x with hy
  set w := Rc (irrepWt hsi b) (irrepWt hsi a) y with hw
  have hyE : (otW hsi b a).E y = 0 := by
    have := LinearMap.congr_fun (Rc_E hs (irrepWt hsi a) (irrepWt hsi b)).E x
    exact this.symm.trans (by rw [LinearMap.comp_apply, hx, map_zero])
  have hwE : (otW hsi a b).E w = 0 := by
    have := LinearMap.congr_fun (Rc_E hs (irrepWt hsi b) (irrepWt hsi a)).E y
    exact this.symm.trans (by rw [LinearMap.comp_apply, hyE, map_zero])
  rw [← sub_eq_zero]
  refine hw_eq_zero hsi hs (by rw [map_sub, map_smul, hx, hwE, smul_zero, sub_zero]) fun k => ?_
  rw [map_sub, map_smul, smul_eq_mul, sub_eq_zero]
  by_cases hka : a < k
  · rw [co_zero_of_gt hsi hs hx hka, co_zero_of_gt hsi hs hwE hka, mul_zero]
  by_cases hkb : b < k
  · have hz : cf (R := R) b k = 0 := dif_neg (by omega)
    rw [show co (R := R) a b 0 k = 0 by rw [co, hz, TensorProduct.map_zero_right, LinearMap.comp_zero], LinearMap.zero_apply,
      LinearMap.zero_apply, mul_zero]
  have hA : IsUnit (∏ t ∈ range k, qintOf (s ^ 2) (si ^ 2) (a - t)) :=
    IsUnit.prod_iff.2 fun t ht => isUnit_qint hs hsi (by have := mem_range.1 ht; omega)
  have hB : IsUnit (∏ t ∈ range k, qintOf (s ^ 2) (si ^ 2) (b - t)) :=
    IsUnit.prod_iff.2 fun t ht => isUnit_qint hs hsi (by have := mem_range.1 ht; omega)
  have e1 := co_extreme' hsi hx k
  have e2 := co_extreme' hsi hyE k
  have e3 : co b a 0 k y = z (wt a k * b) * co a b k 0 x := co_Rc a b k x
  have e4 : co a b 0 k w = z (wt b k * a) * co b a k 0 y := co_Rc b a k y
  set A := ∏ t ∈ range k, qintOf (s ^ 2) (si ^ 2) (a - t)
  set B := ∏ t ∈ range k, qintOf (s ^ 2) (si ^ 2) (b - t)
  have hsq : ((-1 : R) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
  -- the weight condition
  by_cases hk : (a : ℤ) + b - 2 * k = c
  · have hz : IsUnit (z (2 * k * a - 2 * k * (k - 1)) * z (2 * k * b - 2 * k * (k - 1))) := (Units.isUnit _).mul (Units.isUnit _)
    refine ((hA.mul hB).mul hz).mul_left_cancel ?_
    have hE : z (cas c - cas a - cas b) * (z (2 * k * a - 2 * k * (k - 1)) * z (2 * k * b - 2 * k * (k - 1))) =
        z (wt b k * a) * z (wt a k * b) := by
      rw [← zpowOf_add, ← zpowOf_add, ← zpowOf_add]
      congr 1; rw [← hk, wt, wt, cas, cas, cas]; ring
    rw [e4]
    rw [e3] at e2
    linear_combination (A * z (2 * k * b - 2 * k * (k - 1)) * z (wt b k * a)) * e2 +
      ((-1) ^ k * A * z (wt b k * a) * z (wt a k * b)) * e1 +
      (A * B * z (wt b k * a) * z (wt a k * b) * co a b 0 k x) * hsq - A * B * co a b 0 k x * hE
  · have hP : (otW hsi a b).P c w = w := by
      have h1 := LinearMap.congr_fun ((Rc_E hs (irrepWt hsi a) (irrepWt hsi b)).P c) x
      have h2 := LinearMap.congr_fun ((Rc_E hs (irrepWt hsi b) (irrepWt hsi a)).P c) y
      rw [LinearMap.comp_apply, LinearMap.comp_apply, hc] at h1
      rw [LinearMap.comp_apply, LinearMap.comp_apply] at h2
      refine h2.symm.trans (congrArg _ ?_)
      exact h1.symm
    have h0 : wt a 0 + wt b k ≠ c := fun e => hk (by rw [← e, wt, wt]; push_cast; ring)
    rw [← hP, ← hc, co_P a b 0 k c h0, co_P a b 0 k c h0, mul_zero]

end QOU.Mass.QuantumSl2.Alg
