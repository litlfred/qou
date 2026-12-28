import BraidKnotOctonion.QuantumWeylProduct

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Monomials of a quantum matrix with two rows, column by column

One column of degree `m` of a quantum matrix is the simple module `V_{m+1}` of `U_q(sl₂)`, with the
monomials `x^a y^b`, `a + b = m`, as a basis (`colVec`). For columns of degrees `d₀, …, d_n` the
monomials with exponents `a` in the first row and `b` in the second row form a basis of
`V_{d₀+1} ⊗ ⋯ ⊗ V_{d_n+1}` (`mon`). This file computes, on these monomials,

* the operators `E`, `F`, `K^{±1}` of the tensor product (`colE_mon`, `colF_mon`, `Kp_mon`, `Km_mon`);
* the operators `X_{ij}` of `QuantumWeylProduct` (`rootOp_mon`);
* the tensor product of the quantum Weyl elements of the columns (`weylDiag_mon`),

and gives the coordinate functionals (`monCoord`).

-- Ref: [toledano-laredo2000] §5–6.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}

/-! ### One column -/

section Column

variable (s si) in
/-- The monomial `x^a y^b` in the column of degree `m`; it is `0` unless `a + b = m`. -/
noncomputable def colVec (hsi : s * si = 1) (m a b : ℕ) : V R m :=
  strMap (irrepWt hsi m).toRepIn m (vb m 0) (Y R a b)

lemma isHighest_vb (hsi : s * si = 1) (m : ℕ) :
    IsHighest (irrepWt hsi m).toRepIn m (vb m 0 : V R m) where
  E := irrepE_vb_zero m 0 rfl
  Kp := by
    refine (irrepKp_vb m 0).trans ?_
    simp
  F := by
    have := (irrepWt_nil (R := R) hsi m).2
    exact LinearMap.congr_fun this _

lemma colVec_eq_zero {m a b : ℕ} (h : a + b ≠ m) : colVec s si hsi m a b = 0 := by
  rw [colVec, strMap_Y, if_neg h]

variable (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)))
include hu' hu

lemma E_colVec (m a b : ℕ) : (irrepWt hsi m).E (colVec s si hsi m a b) =
    qintOf (s ^ 2) (si ^ 2) b • colVec s si hsi m (a + 1) (b - 1) := by
  rw [colVec, ← (strMap_hom (sq_mul_sq hsi) hu' hu (isHighest_vb hsi m)).1, columnE_Y, map_smul]; rfl

lemma F_colVec (m a b : ℕ) : (irrepWt hsi m).F (colVec s si hsi m a b) =
    qintOf (s ^ 2) (si ^ 2) a • colVec s si hsi m (a - 1) (b + 1) := by
  rw [colVec, ← (strMap_hom (sq_mul_sq hsi) hu' hu (isHighest_vb hsi m)).2.1, columnF_Y, map_smul]; rfl

lemma Kp_colVec (m a b : ℕ) : (irrepWt hsi m).Kp (colVec s si hsi m a b) =
    ((s ^ 2) ^ a * (si ^ 2) ^ b) • colVec s si hsi m a b := by
  rw [colVec, ← (strMap_hom (sq_mul_sq hsi) hu' hu (isHighest_vb hsi m)).2.2.1, columnKp_Y, map_smul]

lemma Km_colVec (m a b : ℕ) : (irrepWt hsi m).Km (colVec s si hsi m a b) =
    ((si ^ 2) ^ a * (s ^ 2) ^ b) • colVec s si hsi m a b := by
  rw [colVec, ← (strMap_hom (sq_mul_sq hsi) hu' hu (isHighest_vb hsi m)).2.2.2, columnKm_Y, map_smul]

omit hu' in
/-- `x^a y^b` is a unit times the basis vector `v_b`. -/
lemma colVec_eq (m a b : ℕ) (h : a + b = m) : ∃ c : R, IsUnit c ∧
    colVec s si hsi m a b = c • vb m ⟨b, by omega⟩ := by
  have hF : ∀ k (hk : k < m + 1), ((irrepWt hsi m).F ^ k) (vb m 0 : V R m) =
      qfactOf (s ^ 2) (si ^ 2) k • vb m ⟨k, hk⟩ := by
    intro k
    induction k with
    | zero => intro _; simp [qfactOf]
    | succ k ih =>
      intro hk
      rw [pow_succ', Module.End.mul_apply, ih (by omega), map_smul]
      have : (irrepWt hsi m).F (vb m ⟨k, by omega⟩ : V R m) =
          qintOf (s ^ 2) (si ^ 2) (k + 1) • vb m ⟨k + 1, hk⟩ := by
        refine (irrepF_vb m ⟨k, by omega⟩).trans ?_
        rw [dif_pos (show k < m by omega)]
      rw [this, smul_smul, qfactOf_succ]
  refine ⟨_, ((isUnit_qfall hu (show b ≤ m by omega)).ringInverse).mul (isUnit_qfactOf hu b), ?_⟩
  rw [colVec, strMap_Y, if_pos h, hF b (by omega), smul_smul]

omit hu' hu in
private lemma vb_apply (m : ℕ) (j l : Fin (m + 1)) : (vb m j : V R m) l = if j = l then 1 else 0 := by
  rw [vb, Pi.single_apply]; exact if_congr eq_comm rfl rfl

omit hu' in
/-- The coordinate of `x^a y^b`. -/
lemma exists_colCoord (m a b : ℕ) (h : a + b = m) : ∃ f : V R m →ₗ[R] R,
    ∀ a' b', a' + b' = m → f (colVec s si hsi m a' b') = if b' = b then 1 else 0 := by
  obtain ⟨c, hc, hv⟩ := colVec_eq (hsi := hsi) hu m a b h
  refine ⟨Ring.inverse c • LinearMap.proj ⟨b, by omega⟩, fun a' b' h' => ?_⟩
  by_cases hb : b' = b
  · subst hb
    obtain rfl : a' = a := by omega
    rw [hv, if_pos rfl, LinearMap.smul_apply, map_smul, LinearMap.proj_apply, vb_apply, if_pos rfl,
      smul_eq_mul, smul_eq_mul, mul_one, Ring.inverse_mul_cancel _ hc]
  · obtain ⟨c', -, hv'⟩ := colVec_eq (hsi := hsi) hu m a' b' h'
    rw [hv', if_neg hb, LinearMap.smul_apply, map_smul, LinearMap.proj_apply, vb_apply,
      if_neg (fun h => hb (congrArg Fin.val h)), smul_zero, smul_zero]

omit hu' in
/-- `x^a y^b` has weight `a − b`. -/
lemma P_colVec (m a b : ℕ) :
    (irrepWt hsi m).P ((a : ℤ) - b) (colVec s si hsi m a b) = colVec s si hsi m a b := by
  by_cases h : a + b = m
  · obtain ⟨c, -, hv⟩ := colVec_eq (hsi := hsi) hu m a b h
    rw [hv, map_smul]
    congr 1
    refine (opOn_vb m _ _).trans (if_pos ?_)
    simp only [wt]; omega
  · rw [colVec_eq_zero h, map_zero]

lemma weyl_colVec {m a b K : ℕ} (hK : a + b < K) :
    (irrepWt hsi m).weyl K (colVec s si hsi m a b) =
      ((-s ^ 2) ^ a * (s ^ 2) ^ (a * b)) • colVec s si hsi m b a := by
  have hh := strMap_hom (sq_mul_sq hsi) hu' hu (isHighest_vb hsi m)
  rw [weyl_apply_id _ K (P_colVec hu m a b), colVec, ← map_weylOp (column (sq_mul_sq hsi)) _ _ hh.1 hh.2.1,
    weylOp_Y (sq_mul_sq hsi) hu a b K (by omega), map_smul]; rfl

end Column

/-! ### Exponents -/

section Exponents

variable {n : ℕ}

/-- Add one to the exponent with index `i`. -/
def up (i : ℕ) (a : Fin n → ℕ) : Fin n → ℕ := fun l => if (l : ℕ) = i then a l + 1 else a l

/-- Subtract one from the exponent with index `i`. -/
def dn (i : ℕ) (a : Fin n → ℕ) : Fin n → ℕ := fun l => if (l : ℕ) = i then a l - 1 else a l

/-- The exponent with index `i`, and `0` when there is none. -/
def ev (i : ℕ) (a : Fin n → ℕ) : ℕ := ∑ l : Fin n, if (l : ℕ) = i then a l else 0

/-- The sum of the exponents with index above `i`. -/
def above (i : ℕ) (a : Fin n → ℕ) : ℕ := ∑ l : Fin n, if i < (l : ℕ) then a l else 0

/-- The sum of the exponents with index below `i`. -/
def below (i : ℕ) (a : Fin n → ℕ) : ℕ := ∑ l : Fin n, if (l : ℕ) < i then a l else 0

/-- The sum of the exponents with index strictly between `i` and `j`. -/
def between (i j : ℕ) (a : Fin n → ℕ) : ℕ :=
  ∑ l : Fin n, if (i < (l : ℕ) ∧ (l : ℕ) < j) ∨ (j < (l : ℕ) ∧ (l : ℕ) < i) then a l else 0

variable (a : Fin (n + 1) → ℕ)

lemma up_init (i : ℕ) : (fun l : Fin n => up i a l.castSucc) = up i fun l => a l.castSucc := rfl
lemma dn_init (i : ℕ) : (fun l : Fin n => dn i a l.castSucc) = dn i fun l => a l.castSucc := rfl
lemma up_last_self : up n a (Fin.last n) = a (Fin.last n) + 1 := if_pos rfl
lemma dn_last_self : dn n a (Fin.last n) = a (Fin.last n) - 1 := if_pos rfl
lemma up_last {i : ℕ} (h : i < n) : up i a (Fin.last n) = a (Fin.last n) :=
  if_neg (by rw [Fin.val_last]; omega)
lemma dn_last {i : ℕ} (h : i < n) : dn i a (Fin.last n) = a (Fin.last n) :=
  if_neg (by rw [Fin.val_last]; omega)
lemma up_init_self (a : Fin n → ℕ) : up n a = a := funext fun l => if_neg l.isLt.ne
lemma dn_init_self (a : Fin n → ℕ) : dn n a = a := funext fun l => if_neg l.isLt.ne

lemma ev_last : ev n a = a (Fin.last n) := by
  rw [ev, Fin.sum_univ_castSucc, if_pos (Fin.val_last n), sum_eq_zero, zero_add]
  exact fun l _ => if_neg l.isLt.ne

lemma ev_init {i : ℕ} (h : i < n) : ev i a = ev i fun l => a l.castSucc := by
  rw [ev, Fin.sum_univ_castSucc, if_neg (by rw [Fin.val_last]; omega), add_zero]; rfl

lemma above_last : above n a = 0 :=
  sum_eq_zero fun l _ => if_neg (by have := l.isLt; omega)

lemma above_init {i : ℕ} (h : i < n) :
    above i a = (above i fun l => a l.castSucc) + a (Fin.last n) := by
  rw [above, Fin.sum_univ_castSucc, if_pos (by rwa [Fin.val_last])]; rfl

lemma below_last : below n a = ∑ l : Fin n, a l.castSucc := by
  rw [below, Fin.sum_univ_castSucc, if_neg (by rw [Fin.val_last]; omega), add_zero]
  exact sum_congr rfl fun l _ => if_pos l.isLt

lemma below_init {i : ℕ} (h : i < n) : below i a = below i fun l => a l.castSucc := by
  rw [below, Fin.sum_univ_castSucc, if_neg (by rw [Fin.val_last]; omega), add_zero]; rfl

lemma between_last (i : ℕ) : between i n a = above i fun l => a l.castSucc := by
  rw [between, Fin.sum_univ_castSucc, if_neg (by rw [Fin.val_last]; omega), add_zero]
  refine sum_congr rfl fun l _ => ?_
  have := l.isLt
  exact if_congr (by rw [Fin.coe_castSucc]; omega) rfl rfl

lemma between_init {i j : ℕ} (hi : i < n) (hj : j < n) :
    between i j a = between i j fun l => a l.castSucc := by
  rw [between, Fin.sum_univ_castSucc, if_neg (by rw [Fin.val_last]; omega), add_zero]; rfl

lemma between_comm (i j : ℕ) (a : Fin n → ℕ) : between i j a = between j i a :=
  sum_congr rfl fun _ _ => if_congr or_comm rfl rfl

end Exponents

/-! ### Several columns -/

section Columns

variable (s si) in
/-- The columns of degrees `d₀, d₁, …`. -/
noncomputable def colMod (hsi : s * si = 1) (d : ℕ → ℕ) (j : ℕ) : WMod.{u, u} hsi :=
  ⟨V R (d j), irrepWt hsi (d j)⟩

variable (s si) in
/-- The monomial with exponents `a` in the first row and `b` in the second row. -/
noncomputable def mon (hsi : s * si = 1) (d : ℕ → ℕ) :
    (n : ℕ) → (a b : Fin (n + 1) → ℕ) → (WMod.cols (colMod s si hsi d) n).M
  | 0, a, b => colVec s si hsi (d 0) (a 0) (b 0)
  | n + 1, a, b => mon hsi d n (fun l => a l.castSucc) (fun l => b l.castSucc) ⊗ₜ[R]
      colVec s si hsi (d (n + 1)) (a (Fin.last _)) (b (Fin.last _))

variable (d : ℕ → ℕ)

lemma mon_succ (n : ℕ) (a b : Fin (n + 2) → ℕ) : mon s si hsi d (n + 1) a b =
    mon s si hsi d n (fun l => a l.castSucc) (fun l => b l.castSucc) ⊗ₜ[R]
      colVec s si hsi (d (n + 1)) (a (Fin.last _)) (b (Fin.last _)) := rfl

/-- A monomial of other column degrees is `0`. -/
lemma mon_eq_zero : ∀ (n : ℕ) (a b : Fin (n + 1) → ℕ), (∃ l, a l + b l ≠ d l) →
    mon s si hsi d n a b = 0 := by
  intro n
  induction n with
  | zero =>
    rintro a b ⟨l, hl⟩
    obtain rfl : l = 0 := Fin.fin_one_eq_zero l
    exact colVec_eq_zero hl
  | succ n ih =>
    rintro a b ⟨l, hl⟩
    rw [mon_succ]
    refine Fin.lastCases (fun hl => ?_) (fun l hl => ?_) l hl
    · rw [colVec_eq_zero (show _ ≠ d (n + 1) from hl), TensorProduct.tmul_zero]
    · rw [ih _ _ ⟨l, hl⟩, TensorProduct.zero_tmul]

/-- `F` on `M_j` and `K⁻¹` on the earlier modules. -/
noncomputable def colF {hsi : s * si = 1} (X : ℕ → WMod.{u, u} hsi) :
    (n j : ℕ) → Module.End R (WMod.cols X n).M
  | 0, _ => (X 0).ρ.F
  | n + 1, j => if j = n + 1 then opT _ _ ((WMod.cols X n).ρ.Km ⊗ₜ[R] (X (n + 1)).ρ.F)
      else opT _ _ (colF X n j ⊗ₜ[R] 1)

/-- `E` on the tensor product is the sum of the `colE`. -/
lemma sum_colE (X : ℕ → WMod.{u, u} hsi) (n : ℕ) :
    (WMod.cols X n).ρ.E = ∑ i ∈ range (n + 1), colE X n i := by
  induction n with
  | zero => rw [sum_range_one]; rfl
  | succ n ih =>
    rw [sum_range_succ, colE_last, cols_E_succ, ih, map_add, TensorProduct.sum_tmul, map_sum]
    congr 1
    exact sum_congr rfl fun i hi => (colE_of_le X (by have := mem_range.1 hi; omega)).symm

/-- `F` on the tensor product is the sum of the `colF`. -/
lemma sum_colF (X : ℕ → WMod.{u, u} hsi) (n : ℕ) :
    (WMod.cols X n).ρ.F = ∑ j ∈ range (n + 1), colF X n j := by
  induction n with
  | zero => rw [sum_range_one]; rfl
  | succ n ih =>
    have h1 : (WMod.cols X (n + 1)).ρ.F = opT (WMod.cols X n).M (X (n + 1)).M
        ((WMod.cols X n).ρ.F ⊗ₜ[R] 1 + (WMod.cols X n).ρ.Km ⊗ₜ[R] (X (n + 1)).ρ.F) := rfl
    have h2 : colF X (n + 1) (n + 1) = opT (WMod.cols X n).M (X (n + 1)).M
        ((WMod.cols X n).ρ.Km ⊗ₜ[R] (X (n + 1)).ρ.F) := if_pos rfl
    rw [sum_range_succ, h1, h2, ih, map_add, TensorProduct.sum_tmul, map_sum]
    congr 1
    exact sum_congr rfl fun i hi => (if_neg (by have := mem_range.1 hi; omega)).symm

variable (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)))
include hu' hu

lemma Kp_mon (n : ℕ) (a b : Fin (n + 1) → ℕ) :
    (WMod.cols (colMod s si hsi d) n).ρ.Kp (mon s si hsi d n a b) =
      ((s ^ 2) ^ (∑ l, a l) * (si ^ 2) ^ (∑ l, b l)) • mon s si hsi d n a b := by
  induction n with
  | zero => rw [Fin.sum_univ_one, Fin.sum_univ_one]; exact Kp_colVec hu' hu _ _ _
  | succ n ih =>
    change (WMod.cols (colMod s si hsi d) n).ρ.Kp (mon s si hsi d n _ _) ⊗ₜ[R]
      (irrepWt hsi (d (n + 1))).Kp (colVec s si hsi _ _ _) = _
    rw [ih, Kp_colVec hu' hu, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul,
      Fin.sum_univ_castSucc (f := a), Fin.sum_univ_castSucc (f := b), pow_add, pow_add, mon_succ]
    congr 1; ring

lemma Km_mon (n : ℕ) (a b : Fin (n + 1) → ℕ) :
    (WMod.cols (colMod s si hsi d) n).ρ.Km (mon s si hsi d n a b) =
      ((si ^ 2) ^ (∑ l, a l) * (s ^ 2) ^ (∑ l, b l)) • mon s si hsi d n a b := by
  induction n with
  | zero => rw [Fin.sum_univ_one, Fin.sum_univ_one]; exact Km_colVec hu' hu _ _ _
  | succ n ih =>
    change (WMod.cols (colMod s si hsi d) n).ρ.Km (mon s si hsi d n _ _) ⊗ₜ[R]
      (irrepWt hsi (d (n + 1))).Km (colVec s si hsi _ _ _) = _
    rw [ih, Km_colVec hu' hu, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul,
      Fin.sum_univ_castSucc (f := a), Fin.sum_univ_castSucc (f := b), pow_add, pow_add, mon_succ]
    congr 1; ring

omit hu' in
/-- The weight of a monomial is the degree of its first row minus the degree of its second row. -/
lemma P_mon (n : ℕ) (a b : Fin (n + 1) → ℕ) :
    (WMod.cols (colMod s si hsi d) n).ρ.P (((∑ l, a l : ℕ) : ℤ) - (∑ l, b l : ℕ))
      (mon s si hsi d n a b) = mon s si hsi d n a b := by
  induction n with
  | zero => rw [Fin.sum_univ_one, Fin.sum_univ_one]; exact P_colVec hu _ _ _
  | succ n ih =>
    have h := tensor_weight (WMod.cols (colMod s si hsi d) n).ρ (irrepWt hsi (d (n + 1)))
      (ih (fun l => a l.castSucc) (fun l => b l.castSucc))
      (P_colVec (hsi := hsi) hu (d (n + 1)) (a (Fin.last _)) (b (Fin.last _)))
    rw [show (((∑ l, a l : ℕ) : ℤ) - (∑ l, b l : ℕ)) =
      ((∑ l : Fin (n + 1), a l.castSucc : ℕ) : ℤ) - (∑ l : Fin (n + 1), b l.castSucc : ℕ) +
        ((a (Fin.last _) : ℤ) - b (Fin.last _)) by
      rw [Fin.sum_univ_castSucc (f := a), Fin.sum_univ_castSucc (f := b)]; push_cast; ring]
    exact h

/-- `E` on column `i`, `K` on the later columns. -/
lemma colE_mon (n i : ℕ) (hi : i < n + 1) (a b : Fin (n + 1) → ℕ) :
    colE (colMod s si hsi d) n i (mon s si hsi d n a b) =
      (qintOf (s ^ 2) (si ^ 2) (ev i b) * ((s ^ 2) ^ above i a * (si ^ 2) ^ above i b)) •
        mon s si hsi d n (up i a) (dn i b) := by
  induction n with
  | zero =>
    obtain rfl : i = 0 := by omega
    rw [ev_last, above_last, above_last, pow_zero, pow_zero, mul_one, mul_one]
    exact E_colVec hu' hu _ _ _
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h | rfl
    · rw [colE_of_le _ (by omega : i ≤ n)]
      change colE (colMod s si hsi d) n i (mon s si hsi d n _ _) ⊗ₜ[R]
        (irrepWt hsi (d (n + 1))).Kp (colVec s si hsi _ _ _) = _
      rw [ih h, Kp_colVec hu' hu, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul,
        ev_init b h, above_init a h, above_init b h, pow_add, pow_add, mon_succ, up_last a h,
        dn_last b h, up_init, dn_init]
      congr 1; ring
    · rw [colE_last]
      change mon s si hsi d n _ _ ⊗ₜ[R] (irrepWt hsi (d (n + 1))).E (colVec s si hsi _ _ _) = _
      rw [E_colVec hu' hu, TensorProduct.tmul_smul, ev_last, above_last, above_last, pow_zero,
        pow_zero, mul_one, mul_one, mon_succ, up_last_self, dn_last_self, up_init, dn_init,
        up_init_self, dn_init_self]

/-- `F` on column `j`, `K⁻¹` on the earlier columns. -/
lemma colF_mon (n j : ℕ) (hj : j < n + 1) (a b : Fin (n + 1) → ℕ) :
    colF (colMod s si hsi d) n j (mon s si hsi d n a b) =
      (qintOf (s ^ 2) (si ^ 2) (ev j a) * ((si ^ 2) ^ below j a * (s ^ 2) ^ below j b)) •
        mon s si hsi d n (dn j a) (up j b) := by
  induction n with
  | zero =>
    obtain rfl : j = 0 := by omega
    rw [ev_last, below_last, below_last, Fin.sum_univ_zero, Fin.sum_univ_zero, pow_zero, pow_zero,
      mul_one, mul_one]
    exact F_colVec hu' hu _ _ _
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.1 hj with h | rfl
    · rw [show colF (colMod s si hsi d) (n + 1) j = opT _ _ (colF (colMod s si hsi d) n j ⊗ₜ[R] 1)
        from if_neg (by omega)]
      change colF (colMod s si hsi d) n j (mon s si hsi d n _ _) ⊗ₜ[R] colVec s si hsi _ _ _ = _
      rw [ih h, ← TensorProduct.smul_tmul', ev_init a h, below_init a h, below_init b h, mon_succ,
        up_last b h, dn_last a h, up_init, dn_init]
    · rw [show colF (colMod s si hsi d) (n + 1) (n + 1) = opT _ _
        ((WMod.cols (colMod s si hsi d) n).ρ.Km ⊗ₜ[R] (irrepWt hsi (d (n + 1))).F) from if_pos rfl]
      change (WMod.cols (colMod s si hsi d) n).ρ.Km (mon s si hsi d n _ _) ⊗ₜ[R]
        (irrepWt hsi (d (n + 1))).F (colVec s si hsi _ _ _) = _
      rw [F_colVec hu' hu, Km_mon d hu' hu, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul',
        smul_smul, ev_last, below_last, below_last, mon_succ, up_last_self, dn_last_self, up_init,
        dn_init, up_init_self, dn_init_self]

/-- **`X_{ij}` on monomials**: it moves one unit of exponent from column `j` to column `i` in the first
row, and from column `i` to column `j` in the second row. -/
lemma rootOp_mon (n i j : ℕ) (hij : i < j) (hj : j < n + 1) (a b : Fin (n + 1) → ℕ) :
    rootOp (colMod s si hsi d) n i j (mon s si hsi d n a b) =
      ((qintOf (s ^ 2) (si ^ 2) (ev j a) * (s ^ 2) ^ between i j a) *
        (qintOf (s ^ 2) (si ^ 2) (ev i b) * (si ^ 2) ^ between i j b)) •
        mon s si hsi d n (up i (dn j a)) (up j (dn i b)) := by
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.1 hj with h | rfl
    · rw [show rootOp (colMod s si hsi d) (n + 1) i j =
        opT _ _ (rootOp (colMod s si hsi d) n i j ⊗ₜ[R] 1) from if_neg (by omega)]
      change rootOp (colMod s si hsi d) n i j (mon s si hsi d n _ _) ⊗ₜ[R] colVec s si hsi _ _ _ = _
      have hi : i < n + 1 := by omega
      rw [ih h, ← TensorProduct.smul_tmul', ev_init a h, ev_init b hi, between_init a hi h,
        between_init b hi h, mon_succ, up_last _ hi, up_last _ h, dn_last _ h, dn_last _ hi]
      rfl
    · rw [show rootOp (colMod s si hsi d) (n + 1) i (n + 1) = opT _ _
        (colE (colMod s si hsi d) n i ⊗ₜ[R] (irrepWt hsi (d (n + 1))).F) from if_pos rfl]
      change colE (colMod s si hsi d) n i (mon s si hsi d n _ _) ⊗ₜ[R]
        (irrepWt hsi (d (n + 1))).F (colVec s si hsi _ _ _) = _
      rw [F_colVec hu' hu, colE_mon d hu' hu n i hij, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul',
        smul_smul, ev_last, ev_init b hij, between_last a i, between_last b i, mon_succ,
        up_last _ hij, dn_last_self, up_last_self, dn_last _ hij, up_init, dn_init, up_init, dn_init,
        dn_init_self, up_init_self]
      congr 1; ring

/-- The tensor product of the quantum Weyl elements of the columns exchanges the rows. -/
lemma weylDiag_mon (n K : ℕ) (a b : Fin (n + 1) → ℕ) (hK : ∑ l, a l + ∑ l, b l < K) :
    weylDiag (colMod s si hsi d) K n (mon s si hsi d n a b) =
      ((-s ^ 2) ^ (∑ l, a l) * (s ^ 2) ^ (∑ l, a l * b l)) • mon s si hsi d n b a := by
  induction n with
  | zero =>
    rw [Fin.sum_univ_one, Fin.sum_univ_one] at hK
    rw [Fin.sum_univ_one, Fin.sum_univ_one]
    exact weyl_colVec hu' hu hK
  | succ n ih =>
    rw [Fin.sum_univ_castSucc, Fin.sum_univ_castSucc (f := b)] at hK
    change weylDiag (colMod s si hsi d) K n (mon s si hsi d n _ _) ⊗ₜ[R]
      (irrepWt hsi (d (n + 1))).weyl K (colVec s si hsi _ _ _) = _
    rw [ih _ _ (by omega), weyl_colVec hu' hu (by omega), TensorProduct.tmul_smul,
      ← TensorProduct.smul_tmul', smul_smul, Fin.sum_univ_castSucc (f := a),
      Fin.sum_univ_castSucc (f := fun l => a l * b l), pow_add, pow_add, mon_succ]
    congr 1; ring

omit hu' in
/-- The coordinate functional of a monomial. -/
lemma exists_monCoord (n : ℕ) (a b : Fin (n + 1) → ℕ) (h : ∀ l, a l + b l = d l) :
    ∃ f : (WMod.cols (colMod s si hsi d) n).M →ₗ[R] R, ∀ a' b' : Fin (n + 1) → ℕ, (∀ l, a' l + b' l = d l) →
      f (mon s si hsi d n a' b') = if a' = a ∧ b' = b then 1 else 0 := by
  induction n with
  | zero =>
    obtain ⟨f, hf⟩ := exists_colCoord (hsi := hsi) hu (d 0) (a 0) (b 0) (h 0)
    refine ⟨f, fun a' b' h' => (hf _ _ (h' 0)).trans (if_congr ?_ rfl rfl)⟩
    have h1 := h 0
    have h2 := h' 0
    constructor
    · intro hb
      constructor <;> funext l <;> obtain rfl : l = 0 := Fin.fin_one_eq_zero l <;> omega
    · rintro ⟨-, rfl⟩; rfl
  | succ n ih =>
    obtain ⟨g, hg⟩ := ih (fun l => a l.castSucc) (fun l => b l.castSucc) (fun l => h l.castSucc)
    obtain ⟨f, hf⟩ := exists_colCoord (hsi := hsi) hu (d (n + 1)) _ _ (h (Fin.last _))
    refine ⟨LinearMap.mul' R R ∘ₗ TensorProduct.map g f, fun a' b' h' => ?_⟩
    have hl := h (Fin.last _)
    have hl' := h' (Fin.last _)
    rw [mon_succ]
    change g _ * f _ = _
    rw [hg _ _ (fun l => h' l.castSucc), hf _ _ hl', ite_zero_mul_ite_zero, mul_one]
    refine if_congr ⟨?_, ?_⟩ rfl rfl
    · rintro ⟨⟨h1, h2⟩, h3⟩
      constructor <;> funext l <;> refine Fin.lastCases ?_ (fun l => ?_) l
      · omega
      · exact congrFun h1 l
      · exact h3
      · exact congrFun h2 l
    · rintro ⟨rfl, rfl⟩; exact ⟨⟨rfl, rfl⟩, rfl⟩

end Columns

end QOU.Mass.QuantumSl2.Alg
