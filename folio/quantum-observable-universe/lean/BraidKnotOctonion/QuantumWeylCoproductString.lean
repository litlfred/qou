import BraidKnotOctonion.QuantumWeylEqRMatrix

/-!
# The coproduct of the quantum Weyl element on highest-weight strings

Let `T` be Lusztig's quantum Weyl element of `U_q(sl₂)` (`weylOp`). On a tensor product of modules
`M ⊗ N`, for vectors `x` of weight `p` and `y` of weight `r`,

  `T(x ⊗ y) = Σ_k c_k T(E^k x) ⊗ T(F^k y)`,

that is, `Δ(T) = (T ⊗ T) · Σ_k c_k E^k ⊗ F^k`. This file proves it for vectors in the strings
`F^b w`, `F^d w'` of highest-weight vectors, over any commutative ring in which `q`, `q − q⁻¹` and all
`[n]`, `n ≥ 1`, are units.

**Proof.** For the functions on two columns this is `weylOp_eq_braid`, read by columns
(`weylOp_cols`). A highest-weight vector `w` of weight `m` gives a map of modules from the functions
on one column to `M`, `x^{m−b} y^b ↦ F^b w / ([m] ⋯ [m−b+1])` (`strMap`). The tensor product of two such
maps carries the formula from the columns to `M ⊗ N`. ∎

-- Ref: [lusztig1993] 5.3.4; [toledano-laredo2000] §6.
-/

namespace QOU.Mass.QuantumSl2

open QOU.SchurWeyl.QSchurWeightIdempotent Finset
open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R}

/-- A linear map that intertwines two operators intertwines their powers. -/
lemma map_pow_apply {M M' : Type*} [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
    {f : M →ₗ[R] M'} {e : Module.End R M} {e' : Module.End R M'} (h : ∀ u, f (e u) = e' (f u))
    (k : ℕ) (u : M) : f ((e ^ k) u) = (e' ^ k) (f u) := by
  induction k generalizing u with
  | zero => rfl
  | succ k ih => rw [pow_succ, Module.End.mul_apply, ih, h, pow_succ]; rfl

lemma columnE_pow (hq : q * qi = 1) (a b k : ℕ) :
    ((column hq).E ^ k) (Y R a b) = qfall q qi b k • Y R (a + k) (b - k) := by
  induction k with
  | zero => simp [qfall]
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply, ih, map_smul, columnE_Y, smul_smul, qfall_succ]; rfl

lemma columnF_pow (hq : q * qi = 1) (a b k : ℕ) :
    ((column hq).F ^ k) (Y R a b) = qfall q qi a k • Y R (a - k) (b + k) := by
  induction k with
  | zero => simp [qfall]
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply, ih, map_smul, columnF_Y, smul_smul, qfall_succ]; rfl

/-- **The coproduct formula for the functions on two columns.** -/
theorem weylOp_cols {s si : R} (hsi : s ^ 2 * si ^ 2 = 1)
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (a b c d N : ℕ) (hN : a + b + c + d < N) :
    weylOp (cols hsi) N ((a : ℤ) - b + c - d) (Y R a b ⊗ₜ Y R c d) =
      ∑ k ∈ range (N + 1), rcoefOf s si k •
        (weylOp (column hsi) N ((a : ℤ) - b + 2 * k) (((column hsi).E ^ k) (Y R a b)) ⊗ₜ[R]
          weylOp (column hsi) N ((c : ℤ) - d - 2 * k) (((column hsi).F ^ k) (Y R c d))) := by
  have h := weylOp_eq_braid hsi hu N _ a b c d rfl hN
  rw [braid_X a b c d (N + 1) (by omega), smul_sum] at h
  refine h.trans (sum_congr rfl fun k _ => ?_)
  rw [columnE_pow, columnF_pow]
  rcases lt_or_ge b k with hb | hb
  · rw [braidCoeff_eq_zero (Or.inl hb), qfall_eq_zero hb]; simp
  rcases lt_or_ge c k with hc | hc
  · rw [braidCoeff_eq_zero (Or.inr hc), qfall_eq_zero hc]; simp
  have e1 : (a : ℤ) - b + 2 * k = ((a + k : ℕ) : ℤ) - (b - k : ℕ) := by omega
  have e2 : (c : ℤ) - d - 2 * k = ((c - k : ℕ) : ℤ) - (d + k : ℕ) := by omega
  rw [e1, e2, map_smul, map_smul, weylOp_Y hsi hu _ _ N (by omega),
    weylOp_Y hsi hu _ _ N (by omega)]
  simp only [smul_smul, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']
  change _ • (Y R (b - k) (a + k) ⊗ₜ[R] Y R (d + k) (c - k)) = _
  congr 1
  rw [braidCoeff, ← rcoefOf_mul_qfall hu, pow_add (s ^ 2) ((a + k) * (b - k))]
  have : (-s ^ 2) ^ (a + c) = (-s ^ 2) ^ (a + k) * (-s ^ 2) ^ (c - k) := by
    rw [← pow_add]; congr 1; omega
  rw [this]
  ring

/-! ### The string of a highest-weight vector -/

section String

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- `w` is a highest-weight vector of weight `m`, with `F^{m+1} w = 0`. -/
structure IsHighest (ρ : Alg.RepIn q qi (Module.End R M)) (m : ℕ) (w : M) : Prop where
  E : ρ.E w = 0
  Kp : ρ.Kp w = q ^ m • w
  F : (ρ.F ^ (m + 1)) w = 0

variable {ρ : Alg.RepIn q qi (Module.End R M)} {m : ℕ} {w : M}

lemma IsHighest.Km (hw : IsHighest ρ m w) (hq : q * qi = 1) : ρ.Km w = qi ^ m • w := by
  have h : ρ.Km (ρ.Kp w) = w := LinearMap.congr_fun ρ.Km_Kp w
  rw [hw.Kp, map_smul] at h
  have hm : qi ^ m * q ^ m = 1 := by rw [← mul_pow, mul_comm, hq, one_pow]
  calc ρ.Km w = (qi ^ m * q ^ m) • ρ.Km w := by rw [hm, one_smul]
    _ = _ := by rw [mul_smul, h]

/-- `E F^{b+1} w = [b+1] [m−b] F^b w`. -/
lemma IsHighest.E_F_pow (hw : IsHighest ρ m w) (hq : q * qi = 1) (hu : IsUnit (q - qi)) {b : ℕ}
    (hb : b ≤ m) :
    ρ.E ((ρ.F ^ (b + 1)) w) = (qintOf q qi (b + 1) * qintOf q qi (m - b)) • (ρ.F ^ b) w := by
  have h := LinearMap.congr_fun (Alg.RepIn.E_F_pow hq hu ρ b) w
  rw [LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, hw.E, map_zero, sub_zero,
    LinearMap.smul_apply, Module.End.mul_apply] at h
  suffices hD : ρ.Dk b w = qintOf q qi (m - b) • w by
    rw [h, hD, map_smul, mul_smul]
  rw [Alg.RepIn.Dk, LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.smul_apply,
    LinearMap.smul_apply, hw.Kp, hw.Km hq, smul_smul, smul_smul, ← sub_smul, smul_smul]
  congr 1
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hb
  have hb' : q ^ b * qi ^ b = 1 := by rw [← mul_pow, hq, one_pow]
  rw [Nat.add_sub_cancel_left, show qi ^ b * q ^ (b + k) - q ^ b * qi ^ (b + k) =
    (q - qi) * qintOf q qi k by
      rw [pow_add, pow_add]
      linear_combination (q ^ k - qi ^ k) * hb' - qintOf_mul_sub q qi k, ← mul_assoc,
    Ring.inverse_mul_cancel _ hu, one_mul]

lemma F_pow_Kp (hq : q * qi = 1) (hw : IsHighest ρ m w) {a b : ℕ} (hab : a + b = m) :
    ρ.Kp ((ρ.F ^ b) w) = (q ^ a * qi ^ b) • (ρ.F ^ b) w ∧
      ρ.Km ((ρ.F ^ b) w) = (qi ^ a * q ^ b) • (ρ.F ^ b) w := by
  have hb' : q ^ b * qi ^ b = 1 := by rw [← mul_pow, hq, one_pow]
  have h1 := LinearMap.congr_fun (Alg.RepIn.Kp_F_pow ρ b) w
  have h2 := LinearMap.congr_fun (Alg.RepIn.Km_F_pow hq ρ b) w
  rw [Module.End.mul_apply, LinearMap.smul_apply, Module.End.mul_apply] at h1 h2
  constructor
  · rw [h1, hw.Kp, map_smul, smul_smul, ← hab, pow_add]
    congr 1
    linear_combination qi ^ b * q ^ a * hb'
  · rw [h2, hw.Km hq, map_smul, smul_smul, ← hab, pow_add]
    congr 1
    linear_combination q ^ b * qi ^ a * hb'

/-- The monomials of one column form a basis. -/
noncomputable def columnBasis (R : Type*) [CommRing R] : Module.Basis (ℕ × ℕ) R (Col R) :=
  Finsupp.basisSingleOne.tensorProduct Finsupp.basisSingleOne

lemma columnBasis_apply (a b : ℕ) : columnBasis R (a, b) = Y R a b := by simp [columnBasis, Y]

/-- **The string of a highest-weight vector**: `x^a y^b ↦ F^b w / ([m] ⋯ [m−b+1])` for `a + b = m`, and
`0` in the other degrees. -/
noncomputable def strMap (ρ : Alg.RepIn q qi (Module.End R M)) (m : ℕ) (w : M) : Col R →ₗ[R] M :=
  (columnBasis R).constr R fun p =>
    if p.1 + p.2 = m then Ring.inverse (qfall q qi m p.2) • (ρ.F ^ p.2) w else 0

lemma strMap_Y (a b : ℕ) : strMap ρ m w (Y R a b) =
    if a + b = m then Ring.inverse (qfall q qi m b) • (ρ.F ^ b) w else 0 := by
  rw [← columnBasis_apply, strMap, Module.Basis.constr_basis]

lemma isUnit_qfall (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) {b : ℕ} (hb : b ≤ m) :
    IsUnit (qfall q qi m b) :=
  IsUnit.prod_iff.2 fun i hi => by
    have := mem_range.1 hi
    rw [show m - i = m - i - 1 + 1 by omega]; exact hu _

lemma inverse_qfall_succ (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) {b : ℕ} (hb : b < m) :
    qintOf q qi (m - b) * Ring.inverse (qfall q qi m (b + 1)) = Ring.inverse (qfall q qi m b) := by
  have h1 := Ring.mul_inverse_cancel _ (isUnit_qfall (m := m) hu hb.le)
  have h2 := Ring.mul_inverse_cancel _ (isUnit_qfall (m := m) hu (Nat.succ_le_of_lt hb))
  rw [Nat.succ_eq_add_one, qfall_succ] at h2
  have h3 := Ring.inverse_mul_cancel _ (isUnit_qfall (m := m) hu hb.le)
  rw [qfall_succ]
  linear_combination Ring.inverse (qfall q qi m b) * h2 -
    qintOf q qi (m - b) * Ring.inverse (qfall q qi m b * qintOf q qi (m - b)) * h3

lemma ext_Y {f g : Col R →ₗ[R] M} (h : ∀ a b, f (Y R a b) = g (Y R a b)) : f = g :=
  (columnBasis R).ext fun p => by rw [columnBasis_apply]; exact h _ _

/-- The string map is a map of modules. -/
theorem strMap_hom (hq : q * qi = 1) (hu' : IsUnit (q - qi))
    (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (hw : IsHighest ρ m w) :
    (∀ u, strMap ρ m w ((column hq).E u) = ρ.E (strMap ρ m w u)) ∧
    (∀ u, strMap ρ m w ((column hq).F u) = ρ.F (strMap ρ m w u)) ∧
    (∀ u, strMap ρ m w ((column hq).Kp u) = ρ.Kp (strMap ρ m w u)) ∧
    (∀ u, strMap ρ m w ((column hq).Km u) = ρ.Km (strMap ρ m w u)) := by
  refine ⟨fun u => LinearMap.congr_fun (f := strMap ρ m w ∘ₗ (column hq).E)
      (g := ρ.E ∘ₗ strMap ρ m w) (ext_Y fun a b => ?_) u,
    fun u => LinearMap.congr_fun (f := strMap ρ m w ∘ₗ (column hq).F)
      (g := ρ.F ∘ₗ strMap ρ m w) (ext_Y fun a b => ?_) u,
    fun u => LinearMap.congr_fun (f := strMap ρ m w ∘ₗ (column hq).Kp)
      (g := ρ.Kp ∘ₗ strMap ρ m w) (ext_Y fun a b => ?_) u,
    fun u => LinearMap.congr_fun (f := strMap ρ m w ∘ₗ (column hq).Km)
      (g := ρ.Km ∘ₗ strMap ρ m w) (ext_Y fun a b => ?_) u⟩ <;>
  rw [LinearMap.comp_apply, LinearMap.comp_apply]
  · rw [columnE_Y, map_smul, strMap_Y, strMap_Y]
    rcases b with _ | b
    · split_ifs <;> simp [hw.E]
    by_cases h : a + (b + 1) = m
    · rw [if_pos h, if_pos (by omega), Nat.add_sub_cancel, map_smul, hw.E_F_pow hq hu' (by omega),
        smul_smul, smul_smul, ← inverse_qfall_succ hu (show b < m by omega)]
      congr 1; ring
    · rw [if_neg h, if_neg (by omega), smul_zero, map_zero]
  · rw [columnF_Y, map_smul, strMap_Y, strMap_Y]
    by_cases h : a + b = m
    · rw [if_pos h, map_smul, show ρ.F ((ρ.F ^ b) w) = (ρ.F ^ (b + 1)) w by rw [pow_succ']; rfl]
      rcases a with _ | a
      · rw [show b = m by omega, hw.F]; simp
      · rw [if_pos (by omega), smul_smul, ← inverse_qfall_succ hu (show b < m by omega),
          show m - b = a + 1 by omega]
    · rw [if_neg h, map_zero]
      rcases a with _ | a
      · simp
      · rw [if_neg (by omega), smul_zero]
  · rw [columnKp_Y, map_smul, strMap_Y]
    split_ifs with h
    · rw [map_smul, (F_pow_Kp hq hw h).1, smul_comm]
    · simp
  · rw [columnKm_Y, map_smul, strMap_Y]
    split_ifs with h
    · rw [map_smul, (F_pow_Kp hq hw h).2, smul_comm]
    · simp

end String

/-! ### Two strings -/

section Tensor

variable {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- The tensor product of two modules, with `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`. -/
noncomputable def tensorMod (hq : q * qi = 1) (ρ : Alg.RepIn q qi (Module.End R M))
    (σ : Alg.RepIn q qi (Module.End R N)) : Alg.RepIn q qi (Module.End R (M ⊗[R] N)) :=
  (ρ.tensor hq σ).map (Module.endTensorEndAlgHom (R := R) (S := R) (A := R))

lemma tensorMod_tmul (hq : q * qi = 1) (ρ : Alg.RepIn q qi (Module.End R M))
    (σ : Alg.RepIn q qi (Module.End R N)) (x : M) (y : N) :
    (tensorMod hq ρ σ).E (x ⊗ₜ y) = ρ.E x ⊗ₜ σ.Kp y + x ⊗ₜ σ.E y ∧
    (tensorMod hq ρ σ).F (x ⊗ₜ y) = ρ.F x ⊗ₜ y + ρ.Km x ⊗ₜ σ.F y := by
  constructor
  · change Module.endTensorEndAlgHom (R := R) (S := R) (A := R)
      (ρ.E ⊗ₜ[R] σ.Kp + 1 ⊗ₜ[R] σ.E) (x ⊗ₜ y) = _
    rw [map_add]; rfl
  · change Module.endTensorEndAlgHom (R := R) (S := R) (A := R)
      (ρ.F ⊗ₜ[R] 1 + ρ.Km ⊗ₜ[R] σ.F) (x ⊗ₜ y) = _
    rw [map_add]; rfl

/-- **The coproduct formula on two strings**:
`T(x ⊗ y) = Σ_k c_k T(E^k x) ⊗ T(F^k y)`, for `x` in the string of `w`, of weight `a − b`, and `y` in
the string of `w'`, of weight `c − d`. -/
theorem weylOp_strings {s si : R} (hsi : s ^ 2 * si ^ 2 = 1) (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)))
    {ρ : Alg.RepIn (s ^ 2) (si ^ 2) (Module.End R M)} {σ : Alg.RepIn (s ^ 2) (si ^ 2) (Module.End R N)}
    {m m' : ℕ} {w : M} {w' : N} (hw : IsHighest ρ m w) (hw' : IsHighest σ m' w') (a b c d K : ℕ)
    (hK : a + b + c + d < K) :
    weylOp (tensorMod hsi ρ σ) K ((a : ℤ) - b + c - d)
        (strMap ρ m w (Y R a b) ⊗ₜ strMap σ m' w' (Y R c d)) =
      ∑ k ∈ range (K + 1), rcoefOf s si k •
        (weylOp ρ K ((a : ℤ) - b + 2 * k) ((ρ.E ^ k) (strMap ρ m w (Y R a b))) ⊗ₜ[R]
          weylOp σ K ((c : ℤ) - d - 2 * k) ((σ.F ^ k) (strMap σ m' w' (Y R c d)))) := by
  obtain ⟨hE, hF, hKp, hKm⟩ := strMap_hom hsi hu' hu hw
  obtain ⟨hE', hF', hKp', hKm'⟩ := strMap_hom hsi hu' hu hw'
  set φ := strMap ρ m w
  set ψ := strMap σ m' w'
  have h1 := map_weylOp (cols hsi) (tensorMod hsi ρ σ) (TensorProduct.map φ ψ)
    (fun x => LinearMap.congr_fun (f := TensorProduct.map φ ψ ∘ₗ (cols hsi).E)
      (g := (tensorMod hsi ρ σ).E ∘ₗ TensorProduct.map φ ψ) (TensorProduct.ext' fun u v => by
        rw [LinearMap.comp_apply, LinearMap.comp_apply, (cols_tmul hsi u v).1, map_add,
          TensorProduct.map_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul,
          (tensorMod_tmul hsi ρ σ _ _).1, hE, hKp', hE']) x)
    (fun x => LinearMap.congr_fun (f := TensorProduct.map φ ψ ∘ₗ (cols hsi).F)
      (g := (tensorMod hsi ρ σ).F ∘ₗ TensorProduct.map φ ψ) (TensorProduct.ext' fun u v => by
        rw [LinearMap.comp_apply, LinearMap.comp_apply, (cols_tmul hsi u v).2, map_add,
          TensorProduct.map_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul,
          (tensorMod_tmul hsi ρ σ _ _).2, hF, hKm, hF']) x)
    K ((a : ℤ) - b + c - d) (Y R a b ⊗ₜ Y R c d)
  rw [weylOp_cols hsi hu a b c d K hK, map_sum, TensorProduct.map_tmul] at h1
  rw [← h1]
  refine sum_congr rfl fun k _ => ?_
  rw [map_smul, TensorProduct.map_tmul, map_weylOp (column hsi) ρ φ hE hF,
    map_weylOp (column hsi) σ ψ hE' hF', map_pow_apply hE, map_pow_apply hF']

end Tensor

end QOU.Mass.QuantumSl2
