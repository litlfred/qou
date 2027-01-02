import MathlibExt.PBWCrystal.LusztigAction

/-!
# The negative half inside the quantum group, and Kashiwara's `e'_i`

Let the Cartan matrix `C` have only simple and double bonds (`Laced`), and `U = U_q^-(C)` over a commutative ring `K`.

* `der`: a linear map `d` on `U` with `d(1) = 0` and `d(F_j x) = χ_j F_j d(x) + δ_{ij} D(x)` exists when `D` satisfies
  three identities (`Der`) that say that the quantum Serre relations are respected. The proof is the usual one:
  `F_j ↦ (χ_j F_j, δ_{ij}D; 0, F_j)` is an algebra map from `U` to the operators on `U × U`.
* With `D = 1` this is Kashiwara's `e'_i` (`eK`).
* With `D = r_i(K_i − K_i⁻¹)` this is the action of `E_i` on the Verma module, realised on `U` (`verma`). The highest weight
  `K_i ↦ c_i` is arbitrary. Every `F_j` acts by left multiplication, so `U → U_q(C)`, `F_j ↦ F_j` is injective (`ι_injective`).
* For the injectivity and for `sep` the highest weight is `−ρ` (`rho`), because `E_i F_i^{n+1} · 1 = −[n+1]² F_i^n · 1`, a unit multiple of `F_i^n · 1`.
  So `U_q^-` is independent over the powers of `T_i(F_i) = −K_i⁻¹E_i` (`sep`).

-- Ref: Kashiwara 1991, §3.4; Lusztig, *Introduction to quantum groups*, 3.4.5; Jantzen, *Lectures on quantum groups*, 5.5, 8.14
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open UqMinus UqSl2Mod

variable {I : Type*} [DecidableEq I] (C : SymmCartan I) {K : Type*} [CommRing K] (q : Kˣ) (r : I → K)

/-! ### Characters -/

/-- `q^{−(α_i, α_j)}`, as a unit. -/
def chiU (i j : I) : Kˣ := q ^ (-((C.d i : ℤ) * C.A i j))

variable {C q}

omit [DecidableEq I] in
theorem chiU_self (i : I) : (chiU C q i i : K) = pp C q i ^ 2 := by
  have : -((C.d i : ℤ) * C.A i i) = -((C.d i * 2 : ℕ) : ℤ) := by rw [C.diag]; push_cast; ring
  rw [chiU, this, zpow_neg, zpow_natCast, pow_mul, ← inv_pow, Units.val_pow_eq_pow_val]
omit [DecidableEq I] in
theorem chiU_zero {i j : I} (h : C.A i j = 0) : (chiU C q i j : K) = 1 := by rw [chiU, h]; simp
omit [DecidableEq I] in
theorem chiU_one {i j : I} (h : C.A i j = -1) : (chiU C q i j : K) = ((q ^ C.d i : Kˣ) : K) := by
  rw [chiU, h, mul_neg, mul_one, neg_neg, zpow_natCast]
omit [DecidableEq I] in
theorem chiU_two {i j : I} (h : C.A i j = -2) : (chiU C q i j : K) = ((q ^ C.d i : Kˣ) : K) ^ 2 := by
  have : -((C.d i : ℤ) * -2) = ((C.d i * 2 : ℕ) : ℤ) := by push_cast; ring
  rw [chiU, h, this, zpow_natCast, pow_mul]; push_cast; rfl
omit [DecidableEq I] in
theorem chiU_symm (i j : I) : chiU C q i j = chiU C q j i := by rw [chiU, chiU, C.symm]
omit [DecidableEq I] in
theorem chiU_inv_self (i : I) : (((chiU C q i i)⁻¹ : Kˣ) : K) = ((q ^ C.d i : Kˣ) : K) ^ 2 := by
  have h := chiU_self (C := C) (q := q) i
  rw [pp, ← Units.val_pow_eq_pow_val] at h
  rw [Units.ext h, inv_pow, inv_inv, Units.val_pow_eq_pow_val]
omit [DecidableEq I] in
theorem chiU_inv_zero {i j : I} (h : C.A i j = 0) : (((chiU C q i j)⁻¹ : Kˣ) : K) = 1 := by rw [chiU, h]; simp
omit [DecidableEq I] in
theorem chiU_inv_one {i j : I} (h : C.A i j = -1) : (((chiU C q i j)⁻¹ : Kˣ) : K) = pp C q i := by
  rw [Units.ext (chiU_one h)]

omit [DecidableEq I] in
theorem chiU_inv_two {i j : I} (h : C.A i j = -2) : (((chiU C q i j)⁻¹ : Kˣ) : K) = pp C q i ^ 2 := by
  have h1 : chiU C q i j = (q ^ C.d i) ^ 2 := Units.ext (by rw [chiU_two h]; push_cast; rfl)
  rw [h1, pp, ← inv_pow, Units.val_pow_eq_pow_val]

/-! ### Skew derivations -/

local notation "U" => UqMinus C q
local notation "𝐅" => UqMinus.F C q

omit [DecidableEq I] in
theorem F_comm {i j : I} (h : C.A i j = 0) : 𝐅 i * 𝐅 j = 𝐅 j * 𝐅 i := (ser_zero h _ _).1 (UqMinus.serre C q (ne_of h le_rfl))
omit [DecidableEq I] in
theorem F_serre {i j : I} (h : C.A i j = -1) : S (pp C q i) (𝐅 i) (𝐅 j) = 0 :=
  (ser_one h _ _).1 (UqMinus.serre C q (ne_of h (by norm_num)))

omit [DecidableEq I] in
theorem F_serre4 {i j : I} (h : C.A i j = -2) : S4 (pp C q i) (𝐅 i) (𝐅 j) = 0 :=
  (ser_two h _ _).1 (UqMinus.serre C q (ne_of h (by norm_num)))

/-- The operator `(a, b) ↦ (χ x a + D b, x b)` on `U × U`. -/
def dbl {A : Type*} [Ring A] [Algebra K A] (χ : K) (D : A →ₗ[K] A) (x : A) : Module.End K (A × A) :=
  LinearMap.prod (χ • (LinearMap.mulLeft K x ∘ₗ LinearMap.fst K A A) + D ∘ₗ LinearMap.snd K A A)
    (LinearMap.mulLeft K x ∘ₗ LinearMap.snd K A A)

@[simp] theorem dbl_apply {A : Type*} [Ring A] [Algebra K A] (χ : K) (D : A →ₗ[K] A) (x : A) (v : A × A) :
    dbl χ D x v = (χ • (x * v.1) + D v.2, x * v.2) := rfl

/-- `D` can be the inhomogeneous term of a skew derivation at the vertex `i` with characters `χ`. -/
structure Der (i : I) (χ : I → K) (D : U →ₗ[K] U) : Prop where
  zero : ∀ k, C.A i k = 0 → ∀ v, D (𝐅 k * v) = χ k • (𝐅 k * D v)
  one : ∀ k, C.A i k = -1 → ∀ v, pp C q i • (D (𝐅 i * (𝐅 k * v)) + χ i • (𝐅 i * D (𝐅 k * v)))
    - (1 + pp C q i ^ 2) • (D (𝐅 k * (𝐅 i * v)) + (χ i * χ k) • (𝐅 i * (𝐅 k * D v)))
    + (pp C q i * χ k) • (𝐅 k * D (𝐅 i * v) + χ i • (𝐅 k * (𝐅 i * D v))) = 0
  two : ∀ k, C.A i k = -2 → ∀ v,
    pp C q i ^ 2 • (D (𝐅 i * (𝐅 i * (𝐅 k * v))) + χ i • (𝐅 i * D (𝐅 i * (𝐅 k * v))) + χ i ^ 2 • (𝐅 i * (𝐅 i * D (𝐅 k * v))))
    - (1 + pp C q i ^ 2 + pp C q i ^ 4) • (D (𝐅 i * (𝐅 k * (𝐅 i * v))) + χ i • (𝐅 i * D (𝐅 k * (𝐅 i * v)))
      + (χ i ^ 2 * χ k) • (𝐅 i * (𝐅 i * (𝐅 k * D v))))
    + (1 + pp C q i ^ 2 + pp C q i ^ 4) • (D (𝐅 k * (𝐅 i * (𝐅 i * v))) + (χ i * χ k) • (𝐅 i * (𝐅 k * D (𝐅 i * v)))
      + (χ i ^ 2 * χ k) • (𝐅 i * (𝐅 k * (𝐅 i * D v))))
    - (pp C q i ^ 2 * χ k) • (𝐅 k * D (𝐅 i * (𝐅 i * v)) + χ i • (𝐅 k * (𝐅 i * D (𝐅 i * v)))
      + χ i ^ 2 • (𝐅 k * (𝐅 i * (𝐅 i * D v)))) = 0
  back : ∀ j, C.A j i = -1 → ∀ v, (pp C q j * χ j ^ 2) • (𝐅 j * (𝐅 j * D v))
    - ((1 + pp C q j ^ 2) * χ j) • (𝐅 j * D (𝐅 j * v)) + pp C q j • D (𝐅 j * (𝐅 j * v)) = 0
  back2 : ∀ j, C.A j i = -2 → ∀ v, (pp C q j ^ 2 * χ j ^ 3) • (𝐅 j * (𝐅 j * (𝐅 j * D v)))
    - ((1 + pp C q j ^ 2 + pp C q j ^ 4) * χ j ^ 2) • (𝐅 j * (𝐅 j * D (𝐅 j * v)))
    + ((1 + pp C q j ^ 2 + pp C q j ^ 4) * χ j) • (𝐅 j * D (𝐅 j * (𝐅 j * v))) - pp C q j ^ 2 • D (𝐅 j * (𝐅 j * (𝐅 j * v))) = 0

theorem Der.serre (hC : Laced C) {i : I} {χ : I → K} {D : U →ₗ[K] U} (h : Der i χ D) (j k : I) (hjk : j ≠ k) :
    serreElt C q j k (dbl (χ j) (if i = j then D else 0) (𝐅 j)) (dbl (χ k) (if i = k then D else 0) (𝐅 k)) = 0 := by
  rcases hC.entry j k hjk with h0 | h0 | ⟨h0, -⟩
  · rw [ser_zero h0]
    have hc := F_comm (q := q) h0
    refine LinearMap.ext fun ⟨u, v⟩ => ?_
    have hu := congrArg (· * u) hc
    have hv := congrArg (· * v) hc
    simp only [mul_assoc] at hu hv
    simp only [Module.End.mul_apply, dbl_apply]
    refine Prod.ext ?_ hv
    by_cases hj : i = j
    · subst hj
      have := h.zero k h0 v
      simp only [if_true, if_neg hjk, LinearMap.zero_apply, add_zero, mul_add, mul_smul_comm, this]
      linear_combination (norm := module) (χ i * χ k) • hu
    by_cases hk : i = k
    · subst hk
      have := h.zero j (zero_symm h0) v
      simp only [if_true, if_neg hj, LinearMap.zero_apply, add_zero, mul_add, mul_smul_comm, this]
      linear_combination (norm := module) (χ i * χ j) • hu
    · simp only [if_neg hj, if_neg hk, LinearMap.zero_apply, add_zero, mul_smul_comm]
      linear_combination (norm := module) (χ j * χ k) • hu
  · rw [ser_one h0]
    have hc := F_serre (q := q) h0
    refine LinearMap.ext fun ⟨u, v⟩ => ?_
    have hu := congrArg (· * u) hc
    have hv := congrArg (· * v) hc
    simp only [S, sub_mul, add_mul, smul_mul_assoc, mul_assoc, zero_mul] at hu hv
    simp only [S, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, dbl_apply,
      LinearMap.zero_apply]
    refine Prod.ext ?_ hv
    simp only [Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero]
    by_cases hj : i = j
    · subst hj
      have := h.one k h0 v
      simp only [if_true, if_neg hjk, LinearMap.zero_apply, add_zero, mul_add, mul_smul_comm] at this ⊢
      linear_combination (norm := module) (χ i ^ 2 * χ k) • hu + this
    by_cases hk : i = k
    · subst hk
      have := h.back j h0 v
      simp only [if_true, if_neg hj, LinearMap.zero_apply, add_zero, mul_add, mul_smul_comm] at this ⊢
      linear_combination (norm := module) (χ j ^ 2 * χ i) • hu + this
    · simp only [if_neg hj, if_neg hk, LinearMap.zero_apply, add_zero, mul_smul_comm]
      linear_combination (norm := module) (χ j ^ 2 * χ k) • hu

  · rw [ser_two h0]
    have hc := F_serre4 (q := q) h0
    refine LinearMap.ext fun ⟨u, v⟩ => ?_
    have hu := congrArg (· * u) hc
    have hv := congrArg (· * v) hc
    simp only [S4, sub_mul, add_mul, smul_mul_assoc, mul_assoc, zero_mul] at hu hv
    simp only [S4, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, dbl_apply,
      LinearMap.zero_apply]
    refine Prod.ext ?_ hv
    simp only [Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero]
    by_cases hj : i = j
    · subst hj
      have := h.two k h0 v
      simp only [if_true, if_neg hjk, LinearMap.zero_apply, add_zero, mul_add, mul_smul_comm] at this ⊢
      linear_combination (norm := module) (χ i ^ 3 * χ k) • hu + this
    by_cases hk : i = k
    · subst hk
      have := h.back2 j h0 v
      simp only [if_true, if_neg hj, LinearMap.zero_apply, add_zero, mul_add, mul_smul_comm] at this ⊢
      linear_combination (norm := module) (χ j ^ 3 * χ i) • hu + this
    · simp only [if_neg hj, if_neg hk, LinearMap.zero_apply, add_zero, mul_smul_comm]
      linear_combination (norm := module) (χ j ^ 3 * χ k) • hu

/-- The skew derivation. -/
noncomputable def der (hC : Laced C) {i : I} {χ : I → K} {D : U →ₗ[K] U} (h : Der i χ D) : U →ₗ[K] U :=
  LinearMap.fst K _ _ ∘ₗ LinearMap.applyₗ (0, 1) ∘ₗ
    (UqMinus.lift C q (fun j => dbl (χ j) (if i = j then D else 0) (𝐅 j)) (h.serre hC)).toLinearMap

theorem der_one (hC : Laced C) {i : I} {χ : I → K} {D : U →ₗ[K] U} (h : Der i χ D) : der hC h 1 = 0 := by simp [der]

theorem der_F_mul (hC : Laced C) {i : I} {χ : I → K} {D : U →ₗ[K] U} (h : Der i χ D) (j : I) (x : U) :
    der hC h (𝐅 j * x) = χ j • (𝐅 j * der hC h x) + if i = j then D x else 0 := by
  have key : (LinearMap.snd K _ _ ∘ₗ LinearMap.applyₗ (0, 1) ∘ₗ (UqMinus.lift C q
      (fun j => dbl (χ j) (if i = j then D else 0) (𝐅 j)) (h.serre hC)).toLinearMap) = LinearMap.id := by
    refine linear_ext C q (by simp) fun k y hy => ?_
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.applyₗ_apply_apply,
      LinearMap.snd_apply, LinearMap.id_apply] at hy ⊢
    rw [map_mul, lift_F, Module.End.mul_apply, dbl_apply, hy]
  have hx := LinearMap.congr_fun key x
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.applyₗ_apply_apply,
    LinearMap.snd_apply, LinearMap.id_apply] at hx
  simp only [der, LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.applyₗ_apply_apply, LinearMap.fst_apply]
  rw [map_mul, lift_F, Module.End.mul_apply, dbl_apply, hx]
  dsimp only
  split_ifs <;> rfl

/-! ### Kashiwara's `e'_i` -/

omit [DecidableEq I] in
theorem der_eK (i : I) : Der (C := C) (q := q) i (fun j => (chiU C q i j : K)) LinearMap.id where
  zero k h v := by simp [chiU_zero h]
  one k h v := by
    have hq := q_pp (C := C) (q := q) i
    simp only [LinearMap.id_apply, chiU_self, chiU_one h]
    linear_combination (norm := module) (1 + pp C q i ^ 2) • (hq • (𝐅 k * (𝐅 i * v))) - ((1 + pp C q i ^ 2) * pp C q i) • (hq • (𝐅 i * (𝐅 k * v)))
  two k h v := by
    have hq := q_pp (C := C) (q := q) i
    simp only [LinearMap.id_apply, chiU_self, chiU_two h]
    generalize ((q ^ C.d i : Kˣ) : K) = u at *
    generalize pp C q i = p at *
    linear_combination (norm := module) (-u*p^7 - u*p^5 - u*p^3 - p^6 - p^4 - p^2) • (hq • (𝐅 i * (𝐅 i * (𝐅 k * v)))) + (u*p^7 + 2*u*p^5 + 2*u*p^3 + u*p + p^6 + 2*p^4 + 2*p^2 + 1) • (hq • (𝐅 i * (𝐅 k * (𝐅 i * v)))) + (-u*p^5 - u*p^3 - u*p - p^4 - p^2 - 1) • (hq • (𝐅 k * (𝐅 i * (𝐅 i * v))))
  back j h v := by
    have hq := q_pp (C := C) (q := q) j
    simp only [LinearMap.id_apply, chiU_symm i j, chiU_one h]
    linear_combination (norm := module) (((q ^ C.d j : Kˣ) : K) - pp C q j) • (hq • (𝐅 j * (𝐅 j * v)))
  back2 j h v := by
    have hq := q_pp (C := C) (q := q) j
    simp only [LinearMap.id_apply, chiU_symm i j, chiU_two h]
    generalize ((q ^ C.d j : Kˣ) : K) = u at *
    generalize pp C q j = p at *
    linear_combination (norm := module) (u^5*p + u^4 - u^3*p^3 - u^3*p - u^2*p^2 - u^2 + u*p^3 + p^2) • (hq • (𝐅 j * (𝐅 j * (𝐅 j * v))))

/-- **Kashiwara's `e'_i`**: `e'_i(1) = 0` and `e'_i(F_j x) = δ_{ij} x + q^{−(α_i, α_j)} F_j e'_i(x)`. -/
noncomputable def eK (hC : Laced C) (i : I) : U →ₗ[K] U := der hC (der_eK (q := q) i)

theorem eK_one (hC : Laced C) (i : I) : eK (q := q) hC i 1 = 0 := der_one _ _
theorem eK_F_mul (hC : Laced C) (i j : I) (x : U) :
    eK hC i (𝐅 j * x) = (if i = j then x else 0) + (chiU C q i j : K) • (𝐅 j * eK hC i x) := by
  rw [eK, der_F_mul, add_comm]; rfl

/-! ### The Verma module -/

omit [DecidableEq I] in
theorem serreElt_smul (i j : I) {A : Type*} [Ring A] [Algebra K A] (a b : K) (x y : A) :
    serreElt C q i j (a • x) (b • y) = (a ^ C.serreLen i j * b) • serreElt C q i j x y := by
  simp only [serreElt, QuantumWeight.serre, Finset.smul_sum]
  refine Finset.sum_congr rfl fun n hn => ?_
  have h1 : a ^ (C.serreLen i j - n) * a ^ n = a ^ C.serreLen i j := by
    rw [← pow_add, Nat.sub_add_cancel (by simpa [Nat.lt_succ_iff] using hn)]
  simp only [smul_pow, smul_mul_assoc, mul_smul_comm, smul_smul]
  congr 1
  rw [← h1]; ring

/-- The algebra map `F_j ↦ c_j F_j`. -/
noncomputable def scal (c : I → Kˣ) : U →ₐ[K] U :=
  UqMinus.lift C q (fun j => (c j : K) • 𝐅 j) fun i j h => by rw [serreElt_smul, UqMinus.serre C q h, smul_zero]

omit [DecidableEq I] in
theorem scal_scal {c c' : I → Kˣ} (h : ∀ i, c i * c' i = 1) (x : U) : scal c (scal c' x) = x := by
  have : (scal (C := C) (q := q) c).comp (scal c') = AlgHom.id K _ := UqMinus.hom_ext C q fun i => by
    simp only [AlgHom.comp_apply, scal, lift_F, map_smul, smul_smul, AlgHom.id_apply]
    rw [← Units.val_mul, mul_comm, h, Units.val_one, one_smul]
  exact AlgHom.congr_fun this x

variable (C q)

variable (c : I → Kˣ)

/-- The action of `K_i`. -/
noncomputable def kO (i : I) : Module.End K U := (c i : K) • (scal (chiU C q i)).toLinearMap
/-- The action of `K_i⁻¹`. -/
noncomputable def lO (i : I) : Module.End K U := (((c i)⁻¹ : Kˣ) : K) • (scal fun j => (chiU C q i j)⁻¹).toLinearMap

/-- `K_i` as a unit. -/
noncomputable def kV (i : I) : (Module.End K U)ˣ where
  val := kO C q c i
  inv := lO C q c i
  val_inv := LinearMap.ext fun x => by
    simp only [kO, lO, Module.End.mul_apply, LinearMap.smul_apply, map_smul, AlgHom.toLinearMap_apply]
    rw [scal_scal (by simp), smul_smul, Units.inv_mul, one_smul]; rfl
  inv_val := LinearMap.ext fun x => by
    simp only [kO, lO, Module.End.mul_apply, LinearMap.smul_apply, map_smul, AlgHom.toLinearMap_apply]
    rw [scal_scal (by simp), smul_smul, Units.mul_inv, one_smul]; rfl

/-- `[E_i, F_i]` on the Verma module. -/
noncomputable def hV (i : I) : Module.End K U := r i • (kO C q c i - lO C q c i)

variable {C q c}

omit [DecidableEq I] in
theorem kO_one (i : I) : kO C q c i 1 = (c i : K) • 1 := by simp [kO]
omit [DecidableEq I] in
theorem lO_one (i : I) : lO C q c i 1 = (((c i)⁻¹ : Kˣ) : K) • 1 := by simp [lO]
omit [DecidableEq I] in
theorem kO_F (i j : I) (x : U) : kO C q c i (𝐅 j * x) = (chiU C q i j : K) • (𝐅 j * kO C q c i x) := by
  simp only [kO, LinearMap.smul_apply, AlgHom.toLinearMap_apply, map_mul]
  rw [show scal (chiU C q i) (𝐅 j) = (chiU C q i j : K) • 𝐅 j by simp [scal], smul_mul_assoc, mul_smul_comm, smul_comm]
omit [DecidableEq I] in
theorem lO_F (i j : I) (x : U) : lO C q c i (𝐅 j * x) = (((chiU C q i j)⁻¹ : Kˣ) : K) • (𝐅 j * lO C q c i x) := by
  simp only [lO, LinearMap.smul_apply, AlgHom.toLinearMap_apply, map_mul]
  rw [show scal (fun j => (chiU C q i j)⁻¹) (𝐅 j) = (((chiU C q i j)⁻¹ : Kˣ) : K) • 𝐅 j by simp [scal], smul_mul_assoc,
    mul_smul_comm, smul_comm]
omit [DecidableEq I] in
theorem kV_comm (i j : I) : Commute (kV C q c i) (kV C q c j) := by
  refine Units.ext (linear_ext C q ?_ fun m x hx => ?_)
  · change kO C q c i (kO C q c j 1) = kO C q c j (kO C q c i 1)
    simp only [kO_one, map_smul]; rw [smul_comm]
  · change kO C q c i (kO C q c j x) = kO C q c j (kO C q c i x) at hx
    change kO C q c i (kO C q c j (𝐅 m * x)) = kO C q c j (kO C q c i (𝐅 m * x))
    simp only [kO_F, map_smul, hx]; rw [smul_comm]
omit [DecidableEq I] in
theorem kO_hV (i j : I) : kO C q c i * hV C q r c j = hV C q r c j * kO C q c i := by
  have h1 : kO C q c i * kO C q c j = kO C q c j * kO C q c i := congrArg Units.val (kV_comm i j)
  have h2 : kO C q c i * lO C q c j = lO C q c j * kO C q c i := congrArg Units.val (kV_comm i j).inv_right
  refine LinearMap.ext fun x => ?_
  have h1 := LinearMap.congr_fun h1 x
  have h2 := LinearMap.congr_fun h2 x
  simp only [Module.End.mul_apply] at h1 h2
  simp only [hV, Module.End.mul_apply, LinearMap.smul_apply, LinearMap.sub_apply, map_smul, map_sub, h1, h2]

omit [DecidableEq I] in
theorem der_eV (i : I) : Der (C := C) (q := q) i (fun _ => 1) (hV C q r c i) where
  zero k h v := by
    simp only [hV, LinearMap.smul_apply, LinearMap.sub_apply, kO_F, lO_F, chiU_zero h, chiU_inv_zero h, mul_smul_comm, mul_sub,
      one_smul]
  one k h v := by
    have hq := q_pp (C := C) (q := q) i
    simp only [hV, LinearMap.smul_apply, LinearMap.sub_apply, kO_F, lO_F, chiU_one h, chiU_inv_one h, chiU_self,
      chiU_inv_self, mul_smul_comm, mul_sub]
    generalize kO C q c i v = a
    generalize lO C q c i v = b
    generalize ((q ^ C.d i : Kˣ) : K) = u at *
    generalize pp C q i = p at *
    linear_combination (norm := module) (r i * (1 + p ^ 2)) • (hq • (𝐅 i * (𝐅 k * a)))
      - (r i * p * (1 + p ^ 2)) • (hq • (𝐅 k * (𝐅 i * a)))
      - (r i * (u * p + 1)) • (hq • (𝐅 i * (𝐅 k * b))) + (r i * p * (u * p + 1)) • (hq • (𝐅 k * (𝐅 i * b)))
  two k h v := by
    have hq := q_pp (C := C) (q := q) i
    simp only [hV, LinearMap.smul_apply, LinearMap.sub_apply, kO_F, lO_F, chiU_two h, chiU_inv_two h, chiU_self,
      chiU_inv_self, mul_smul_comm, mul_sub]
    generalize kO C q c i v = a
    generalize lO C q c i v = b
    generalize ((q ^ C.d i : Kˣ) : K) = u at *
    generalize pp C q i = p at *
    linear_combination (norm := module) (u*p^5*r i + u*p^3*r i + u*p*r i + p^4*r i + p^2*r i + r i) • (hq • (𝐅 i * (𝐅 i * (𝐅 k * a)))) + (-u^3*p^3*r i - u^2*p^2*r i - u*p^3*r i - u*p*r i - p^2*r i - r i) • (hq • (𝐅 i * (𝐅 i * (𝐅 k * b)))) + (-u*p^7*r i - 2*u*p^5*r i - 2*u*p^3*r i - u*p*r i - p^6*r i - 2*p^4*r i - 2*p^2*r i - r i) • (hq • (𝐅 i * (𝐅 k * (𝐅 i * a)))) + (u^3*p^5*r i + u^3*p^3*r i + u^3*p*r i + u^2*p^4*r i + u^2*p^2*r i + u^2*r i + u*p^5*r i + u*p^3*r i + u*p*r i + p^4*r i + p^2*r i + r i) • (hq • (𝐅 i * (𝐅 k * (𝐅 i * b)))) + (u*p^7*r i + u*p^5*r i + u*p^3*r i + p^6*r i + p^4*r i + p^2*r i) • (hq • (𝐅 k * (𝐅 i * (𝐅 i * a)))) + (-u^3*p^5*r i - u^3*p^3*r i - u^2*p^4*r i - u^2*p^2*r i - u*p^3*r i - p^2*r i) • (hq • (𝐅 k * (𝐅 i * (𝐅 i * b))))
  back j h v := by
    have hq := q_pp (C := C) (q := q) j
    simp only [hV, LinearMap.smul_apply, LinearMap.sub_apply, kO_F, lO_F, chiU_symm i j, chiU_one h, chiU_inv_one h,
      mul_smul_comm, mul_sub]
    generalize kO C q c i v = a
    generalize lO C q c i v = b
    generalize ((q ^ C.d j : Kˣ) : K) = u at *
    generalize pp C q j = p at *
    linear_combination (norm := module) (r i * (u - p)) • (hq • (𝐅 j * (𝐅 j * a)))
  back2 j h v := by
    have hq := q_pp (C := C) (q := q) j
    simp only [hV, LinearMap.smul_apply, LinearMap.sub_apply, kO_F, lO_F, chiU_symm i j, chiU_two h, chiU_inv_two h,
      mul_smul_comm, mul_sub]
    generalize kO C q c i v = a
    generalize lO C q c i v = b
    generalize ((q ^ C.d j : Kˣ) : K) = u at *
    generalize pp C q j = p at *
    linear_combination (norm := module) (-u^5*p*r i - u^4*r i + u^3*p^3*r i + u^3*p*r i + u^2*p^2*r i + u^2*r i - u*p^3*r i - p^2*r i) • (hq • (𝐅 j * (𝐅 j * (𝐅 j * a))))

variable (q c) in
/-- The action of `E_i`. -/
noncomputable def eV (hC : Laced C) (i : I) : Module.End K U := der hC (der_eV (c := c) r i)

theorem eV_one (hC : Laced C) (i : I) : eV q r c hC i 1 = 0 := der_one _ _
theorem eV_F (hC : Laced C) (i j : I) (x : U) :
    eV q r c hC i (𝐅 j * x) = 𝐅 j * eV q r c hC i x + if i = j then hV C q r c i x else 0 := by
  rw [eV, der_F_mul, one_smul]

variable (q c) in
/-- The operators of the Verma module. -/
noncomputable def gV (hC : Laced C) : Gens I (Module.End K U) := ⟨eV q r c hC, fun i => LinearMap.mulLeft K (𝐅 i), kV C q c⟩

section SerreE

variable {A : Type*} [Ring A] [Algebra K A] {x y f k l : A} {p u c : K}

theorem S_comm_one (hu : u * p = 1) (h1 : x * f = f * x + c • (k - l)) (h2 : y * f = f * y)
    (h3 : k * x = u ^ 2 • (x * k)) (h4 : l * x = p ^ 2 • (x * l)) (h5 : k * y = p • (y * k)) (h6 : l * y = u • (y * l)) :
    S p x y * f = f * S p x y := by
  have e1 : ∀ z, x * (f * z) = f * (x * z) + c • (k * z - l * z) := fun z => by
    rw [← mul_assoc, h1, add_mul, smul_mul_assoc, sub_mul, mul_assoc]
  have e2 : ∀ z, y * (f * z) = f * (y * z) := fun z => by rw [← mul_assoc, h2, mul_assoc]
  have e3 : ∀ z, k * (x * z) = u ^ 2 • (x * (k * z)) := fun z => by rw [← mul_assoc, h3, smul_mul_assoc, mul_assoc]
  have e4 : ∀ z, l * (x * z) = p ^ 2 • (x * (l * z)) := fun z => by rw [← mul_assoc, h4, smul_mul_assoc, mul_assoc]
  have e5 : ∀ z, k * (y * z) = p • (y * (k * z)) := fun z => by rw [← mul_assoc, h5, smul_mul_assoc, mul_assoc]
  have e6 : ∀ z, l * (y * z) = u • (y * (l * z)) := fun z => by rw [← mul_assoc, h6, smul_mul_assoc, mul_assoc]
  simp only [S, add_mul, sub_mul, mul_add, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, h1, h2, h3, h4, h5, h6, e1, e2,
    e3, e4, e5, e6]
  linear_combination (norm := module) (c * (u * p + 1)) • (hu • (x * (y * k))) - (c * p * (u * p + 1)) • (hu • (y * (x * k)))
    - (c * (1 + p ^ 2)) • (hu • (x * (y * l))) + (c * p * (1 + p ^ 2)) • (hu • (y * (x * l)))

theorem S_comm_two (hu : u * p = 1) (h1 : y * f = f * y + c • (k - l)) (h2 : x * f = f * x)
    (h3 : k * x = p • (x * k)) (h4 : l * x = u • (x * l)) :
    S p x y * f = f * S p x y := by
  have e1 : ∀ z, y * (f * z) = f * (y * z) + c • (k * z - l * z) := fun z => by
    rw [← mul_assoc, h1, add_mul, smul_mul_assoc, sub_mul, mul_assoc]
  have e2 : ∀ z, x * (f * z) = f * (x * z) := fun z => by rw [← mul_assoc, h2, mul_assoc]
  have e3 : ∀ z, k * (x * z) = p • (x * (k * z)) := fun z => by rw [← mul_assoc, h3, smul_mul_assoc, mul_assoc]
  have e4 : ∀ z, l * (x * z) = u • (x * (l * z)) := fun z => by rw [← mul_assoc, h4, smul_mul_assoc, mul_assoc]
  simp only [S, add_mul, sub_mul, mul_add, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, h1, h2, h3, h4, e1, e2, e3, e4]
  linear_combination (norm := module) -(c * (u - p)) • (hu • (x * (x * l)))

theorem S4_comm_one (hu : u * p = 1) (h1 : x * f = f * x + c • (k - l)) (h2 : y * f = f * y)
    (h3 : k * x = u ^ 2 • (x * k)) (h4 : l * x = p ^ 2 • (x * l)) (h5 : k * y = p ^ 2 • (y * k)) (h6 : l * y = u ^ 2 • (y * l)) :
    S4 p x y * f = f * S4 p x y := by
  have e1 : ∀ z, x * (f * z) = f * (x * z) + c • (k * z - l * z) := fun z => by
    rw [← mul_assoc, h1, add_mul, smul_mul_assoc, sub_mul, mul_assoc]
  have e2 : ∀ z, y * (f * z) = f * (y * z) := fun z => by rw [← mul_assoc, h2, mul_assoc]
  have e3 : ∀ z, k * (x * z) = u ^ 2 • (x * (k * z)) := fun z => by rw [← mul_assoc, h3, smul_mul_assoc, mul_assoc]
  have e4 : ∀ z, l * (x * z) = p ^ 2 • (x * (l * z)) := fun z => by rw [← mul_assoc, h4, smul_mul_assoc, mul_assoc]
  have e5 : ∀ z, k * (y * z) = p ^ 2 • (y * (k * z)) := fun z => by rw [← mul_assoc, h5, smul_mul_assoc, mul_assoc]
  have e6 : ∀ z, l * (y * z) = u ^ 2 • (y * (l * z)) := fun z => by rw [← mul_assoc, h6, smul_mul_assoc, mul_assoc]
  simp only [S4, add_mul, sub_mul, mul_add, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, h1, h2, h3, h4, h5, h6, e1, e2,
    e3, e4, e5, e6]
  linear_combination (norm := module) (u^3*p^3*c + u^2*p^2*c + u*p^3*c + u*p*c + p^2*c + c) • (hu • (x * (x * (y * k)))) + (-u*p^5*c - u*p^3*c - u*p*c - p^4*c - p^2*c - c) • (hu • (x * (x * (y * l)))) + (-u^3*p^5*c - u^3*p^3*c - u^3*p*c - u^2*p^4*c - u^2*p^2*c - u^2*c - u*p^5*c - u*p^3*c - u*p*c - p^4*c - p^2*c - c) • (hu • (x * (y * (x * k)))) + (u*p^7*c + 2*u*p^5*c + 2*u*p^3*c + u*p*c + p^6*c + 2*p^4*c + 2*p^2*c + c) • (hu • (x * (y * (x * l)))) + (u^3*p^5*c + u^3*p^3*c + u^2*p^4*c + u^2*p^2*c + u*p^3*c + p^2*c) • (hu • (y * (x * (x * k)))) + (-u*p^7*c - u*p^5*c - u*p^3*c - p^6*c - p^4*c - p^2*c) • (hu • (y * (x * (x * l))))

theorem S4_comm_two (hu : u * p = 1) (h1 : y * f = f * y + c • (k - l)) (h2 : x * f = f * x)
    (h3 : k * x = p ^ 2 • (x * k)) (h4 : l * x = u ^ 2 • (x * l)) :
    S4 p x y * f = f * S4 p x y := by
  have e1 : ∀ z, y * (f * z) = f * (y * z) + c • (k * z - l * z) := fun z => by
    rw [← mul_assoc, h1, add_mul, smul_mul_assoc, sub_mul, mul_assoc]
  have e2 : ∀ z, x * (f * z) = f * (x * z) := fun z => by rw [← mul_assoc, h2, mul_assoc]
  have e3 : ∀ z, k * (x * z) = p ^ 2 • (x * (k * z)) := fun z => by rw [← mul_assoc, h3, smul_mul_assoc, mul_assoc]
  have e4 : ∀ z, l * (x * z) = u ^ 2 • (x * (l * z)) := fun z => by rw [← mul_assoc, h4, smul_mul_assoc, mul_assoc]
  simp only [S4, add_mul, sub_mul, mul_add, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, h1, h2, h3, h4, e1, e2, e3, e4]
  linear_combination (norm := module) (u^5*p*c + u^4*c - u^3*p^3*c - u^3*p*c - u^2*p^2*c - u^2*c + u*p^3*c + p^2*c) • (hu • (x * (x * (x * l))))

end SerreE

theorem k_eV (hC : Laced C) (i j : I) : Wt (kV C q c i) (chiU C q i j)⁻¹ (eV q r c hC j) := by
  refine linear_ext C q ?_ fun m x hx => ?_
  · change kO C q c i (eV q r c hC j 1) = (((chiU C q i j)⁻¹ : Kˣ) : K) • eV q r c hC j (kO C q c i 1)
    rw [eV_one, kO_one, map_zero, map_smul, eV_one, smul_zero, smul_zero]
  · change kO C q c i (eV q r c hC j x) = (((chiU C q i j)⁻¹ : Kˣ) : K) • eV q r c hC j (kO C q c i x) at hx
    change kO C q c i (eV q r c hC j (𝐅 m * x)) = (((chiU C q i j)⁻¹ : Kˣ) : K) • eV q r c hC j (kO C q c i (𝐅 m * x))
    rw [kO_F, map_smul, eV_F, eV_F, map_add, kO_F, hx]
    by_cases hjm : j = m
    · subst hjm
      have h0 : kO C q c i (hV C q r c j x) = hV C q r c j (kO C q c i x) := LinearMap.congr_fun (kO_hV r i j) x
      have h1 : (((chiU C q i j)⁻¹ : Kˣ) : K) * (chiU C q i j : K) = 1 := Units.inv_mul _
      rw [if_pos rfl, if_pos rfl, h0]
      simp only [mul_smul_comm]
      linear_combination (norm := module) -h1 • hV C q r c j (kO C q c i x)
    · rw [if_neg hjm, if_neg hjm]
      simp only [mul_smul_comm, map_zero, add_zero]
      rw [smul_comm]

theorem ef_eV (hC : Laced C) (i j : I) : eV q r c hC i * LinearMap.mulLeft K (𝐅 j) =
    LinearMap.mulLeft K (𝐅 j) * eV q r c hC i + if i = j then hV C q r c i else 0 := by
  refine LinearMap.ext fun x => ?_
  simp only [LinearMap.add_apply, Module.End.mul_apply, LinearMap.mulLeft_apply, eV_F]
  split_ifs <;> rfl

theorem serre_eV (hC : Laced C) (i j : I) (hij : i ≠ j) : serreElt C q i j (eV q r c hC i) (eV q r c hC j) = 0 := by
  -- an element that commutes with all `F_m` and kills `1` is zero
  have key : ∀ Z : Module.End K U, Z 1 = 0 → (∀ m, Z * LinearMap.mulLeft K (𝐅 m) = LinearMap.mulLeft K (𝐅 m) * Z) → Z = 0 := by
    intro Z h1 h2
    refine linear_ext C q h1 fun m x hx => ?_
    have := LinearMap.congr_fun (h2 m) x
    simp only [Module.End.mul_apply, LinearMap.mulLeft_apply] at this
    rw [this, hx]; simp
  have hk : ∀ a b, kO C q c a * eV q r c hC b = (((chiU C q a b)⁻¹ : Kˣ) : K) • (eV q r c hC b * kO C q c a) := fun a b => k_eV r hC a b
  have hl : ∀ a b, lO C q c a * eV q r c hC b = (chiU C q a b : K) • (eV q r c hC b * lO C q c a) := fun a b => by
    have := (k_eV (q := q) (c := c) r hC a b).inv; rwa [inv_inv] at this
  have hself : ∀ a, eV q r c hC a * LinearMap.mulLeft K (𝐅 a) = LinearMap.mulLeft K (𝐅 a) * eV q r c hC a + r a • (kO C q c a - lO C q c a) := by
    intro a
    have := ef_eV (q := q) (c := c) r hC a a
    rwa [if_pos rfl] at this
  have hne : ∀ a b, a ≠ b → eV q r c hC a * LinearMap.mulLeft K (𝐅 b) = LinearMap.mulLeft K (𝐅 b) * eV q r c hC a := fun a b h => by
    rw [ef_eV, if_neg h, add_zero]
  rcases hC.entry i j hij with h | h | ⟨h, -⟩
  · rw [ser_zero h, ← sub_eq_zero]
    have h' := zero_symm h
    have c0 : ∀ a b, C.A a b = 0 → ∀ x, hV C q r c a (eV q r c hC b x) = eV q r c hC b (hV C q r c a x) := fun a b h x => by
      have h1 := LinearMap.congr_fun (hk a b) x
      have h2 := LinearMap.congr_fun (hl a b) x
      rw [chiU_inv_zero h, one_smul] at h1
      rw [chiU_zero h, one_smul] at h2
      simp only [Module.End.mul_apply] at h1 h2
      simp only [hV, LinearMap.smul_apply, LinearMap.sub_apply, map_smul, map_sub, h1, h2]
    refine key _ ?_ fun m => LinearMap.ext fun x => ?_
    · simp only [LinearMap.sub_apply, Module.End.mul_apply, eV_one, map_zero, sub_zero]
    · simp only [LinearMap.sub_apply, Module.End.mul_apply, LinearMap.mulLeft_apply, eV_F, map_add, mul_sub]
      by_cases h1 : i = m
      · subst h1
        rw [if_pos rfl, if_pos rfl, if_neg hij.symm, if_neg hij.symm, map_zero, c0 i j h]; abel
      by_cases h2 : j = m
      · subst h2
        rw [if_pos rfl, if_pos rfl, if_neg hij, if_neg hij, map_zero, c0 j i h']; abel
      · rw [if_neg h1, if_neg h1, if_neg h2, if_neg h2, map_zero, map_zero]; abel
  · rw [ser_one h]
    have hq := q_pp (C := C) (q := q) i
    refine key _ ?_ fun m => ?_
    · change pp C q i • eV q r c hC i (eV q r c hC i (eV q r c hC j 1)) - (1 + pp C q i ^ 2) • eV q r c hC i (eV q r c hC j (eV q r c hC i 1))
        + pp C q i • eV q r c hC j (eV q r c hC i (eV q r c hC i 1)) = 0
      simp only [eV_one, map_zero, smul_zero, sub_zero, add_zero]
    by_cases hi : i = m
    · subst hi
      exact S_comm_one hq (hself i) (hne j i hij.symm) (by rw [hk, chiU_inv_self]) (by rw [hl, chiU_self])
        (by rw [hk, chiU_inv_one h]) (by rw [hl, chiU_one h])
    by_cases hj : j = m
    · subst hj
      exact S_comm_two hq (hself j) (hne i j hij) (by rw [hk, chiU_symm, chiU_inv_one h]) (by rw [hl, chiU_symm, chiU_one h])
    · exact S_comm_two (c := (0 : K)) (k := (0 : Module.End K U)) (l := (0 : Module.End K U)) hq (by rw [hne j m hj]; simp) (hne i m hi) (by simp) (by simp)
  · rw [ser_two h]
    have hq := q_pp (C := C) (q := q) i
    refine key _ ?_ fun m => ?_
    · change pp C q i ^ 2 • eV q r c hC i (eV q r c hC i (eV q r c hC i (eV q r c hC j 1)))
        - (1 + pp C q i ^ 2 + pp C q i ^ 4) • eV q r c hC i (eV q r c hC i (eV q r c hC j (eV q r c hC i 1)))
        + (1 + pp C q i ^ 2 + pp C q i ^ 4) • eV q r c hC i (eV q r c hC j (eV q r c hC i (eV q r c hC i 1)))
        - pp C q i ^ 2 • eV q r c hC j (eV q r c hC i (eV q r c hC i (eV q r c hC i 1))) = 0
      simp only [eV_one, map_zero, smul_zero, sub_zero, add_zero]
    by_cases hi : i = m
    · subst hi
      exact S4_comm_one hq (hself i) (hne j i hij.symm) (by rw [hk, chiU_inv_self]) (by rw [hl, chiU_self])
        (by rw [hk, chiU_inv_two h]) (by rw [hl, chiU_two h])
    by_cases hj : j = m
    · subst hj
      exact S4_comm_two hq (hself j) (hne i j hij) (by rw [hk, chiU_symm, chiU_inv_two h]) (by rw [hl, chiU_symm, chiU_two h])
    · exact S4_comm_two (c := (0 : K)) (k := (0 : Module.End K U)) (l := (0 : Module.End K U)) hq (by rw [hne j m hj]; simp) (hne i m hi) (by simp) (by simp)

/-- **The Verma module with highest weight vector `K_i ↦ c_i`** is a module over the quantum group. -/
theorem isUq_gV (hC : Laced C) : IsUq (A := Module.End K (UqMinus C q)) C q r (gV q r c hC) where
  kk i j := kV_comm i j
  ke i j := by
    have := k_eV (q := q) (c := c) r hC i j
    rwa [chiU, ← zpow_neg, neg_neg] at this
  kf i j := LinearMap.ext fun x => kO_F i j x
  ef i j := by
    refine LinearMap.ext fun x => ?_
    change eV q r c hC i (𝐅 j * x) - 𝐅 j * eV q r c hC i x = _
    rw [eV_F, add_sub_cancel_left]
    split_ifs <;> rfl
  se := serre_eV r hC
  sf i j h := by
    have := congrArg (Algebra.lmul K U) (UqMinus.serre C q h)
    simp only [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow, map_zero] at this
    exact this

variable (q c) in
/-- The Verma module. -/
noncomputable def verma (hC : Laced C) : UqG C q r →ₐ[K] Module.End K U := UqG.lift (isUq_gV (c := c) r hC)

theorem verma_F (hC : Laced C) (i : I) : verma q r c hC ((UqG.gen C q r).f i) = LinearMap.mulLeft K (𝐅 i) :=
  congrFun (congrArg Gens.f (UqG.map_lift (isUq_gV (c := c) r hC))) i
theorem verma_E (hC : Laced C) (i : I) : verma q r c hC ((UqG.gen C q r).e i) = eV q r c hC i :=
  congrFun (congrArg Gens.e (UqG.map_lift (isUq_gV (c := c) r hC))) i
theorem verma_K (hC : Laced C) (i : I) : verma q r c hC (((UqG.gen C q r).k i)⁻¹ : (UqG C q r)ˣ) = lO C q c i :=
  congrArg (fun u : (Module.End K U)ˣ => ((u⁻¹ : (Module.End K U)ˣ) : Module.End K U))
    (congrFun (congrArg Gens.k (UqG.map_lift (isUq_gV (c := c) r hC))) i)

/-! ### The negative half -/

variable (C q) in
/-- The weight `−ρ`: `K_i ↦ q_i⁻¹`. -/
def rho (i : I) : Kˣ := (q ^ C.d i)⁻¹

variable (C q) in
/-- `U_q^- → U_q`. -/
noncomputable def ι : U →ₐ[K] UqG C q r := UqMinus.lift C q (UqG.gen C q r).f (UqG.isUq C q r).sf

@[simp] theorem ι_F (i : I) : ι C q r (𝐅 i) = (UqG.gen C q r).f i := lift_F ..

theorem verma_ι (hC : Laced C) (x : U) : verma q r (rho C q) hC (ι C q r x) = LinearMap.mulLeft K x := by
  have : (verma q r (rho C q) hC).comp (ι C q r) = Algebra.lmul K U := UqMinus.hom_ext C q fun i => by
    rw [AlgHom.comp_apply, ι_F, verma_F]; rfl
  exact AlgHom.congr_fun this x

/-- **`U_q^-` embeds in the quantum group.** -/
theorem ι_injective (hC : Laced C) : Function.Injective (ι C q r) := fun x y h => by
  have := congrArg (fun z => verma q r (rho C q) hC z 1) h
  simpa [verma_ι] using this

omit [DecidableEq I] in
theorem kO_rho (i : I) : kO C q (rho C q) i 1 = pp C q i • 1 := kO_one i
omit [DecidableEq I] in
theorem lO_rho (i : I) : lO C q (rho C q) i 1 = ((q ^ C.d i : Kˣ) : K) • 1 := by rw [lO_one, rho, inv_inv]

/-! ### Independence over the powers of `T_i(F_i)` -/

section Sep

variable {r} (G : Good C q r)
include G

omit [DecidableEq I] in
/-- `[n] = r (qⁿ − q⁻ⁿ)`. -/
theorem qInt_eq (i : I) (n : ℕ) : qInt (q ^ C.d i) n = r i * (((q ^ C.d i : Kˣ) : K) ^ n - pp C q i ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [qInt_succ, ih, pow_succ, pow_succ]
    change _ + pp C q i * _ = _
    linear_combination -((q ^ C.d i : Kˣ) : K) ^ n * G.hr i

omit [DecidableEq I] in
/-- `[n+1]² − [n]² = [2n+1]`. -/
theorem qInt_sq (i : I) (n : ℕ) : qInt (q ^ C.d i) (n + 1) ^ 2 - qInt (q ^ C.d i) n ^ 2
    = r i * (((q ^ C.d i : Kˣ) : K) ^ (2 * n + 1) - pp C q i ^ (2 * n + 1)) := by
  have hq := q_pp (C := C) (q := q) i
  have h1 : ((q ^ C.d i : Kˣ) : K) ^ n * pp C q i ^ n = 1 := by rw [← mul_pow, hq, one_pow]
  have h2 := G.hr i
  rw [qInt_eq G, qInt_eq G]
  simp only [pow_succ, pow_mul', pow_zero, one_mul] at *
  generalize ((q ^ C.d i : Kˣ) : K) = u at *
  change r i * (u - pp C q i) = 1 at h2
  generalize pp C q i = p at *
  generalize u ^ n = a at *
  generalize p ^ n = b at *
  linear_combination r i ^ 2 * 2 * h1 - 2 * r i ^ 2 * a * b * hq
      - 2 * r i ^ 2 * h1 + (r i * (a ^ 2 * u - b ^ 2 * p)) * h2 + r i ^ 2 * (a ^ 2 + b ^ 2) * hq

variable (hC : Laced C) (i : I)

theorem eV_pow (n : ℕ) : eV q r (rho C q) hC i (𝐅 i ^ (n + 1)) = -(qInt (q ^ C.d i) (n + 1) ^ 2) • 𝐅 i ^ n := by
  have hk : ∀ n, kO C q (rho C q) i (𝐅 i ^ n) = pp C q i ^ (2 * n + 1) • 𝐅 i ^ n := by
    intro n
    induction n with
    | zero => rw [pow_zero, kO_rho]; simp
    | succ n ih => rw [pow_succ', kO_F, ih, chiU_self, mul_smul_comm, smul_smul]; congr 1; ring
  have hl : ∀ n, lO C q (rho C q) i (𝐅 i ^ n) = ((q ^ C.d i : Kˣ) : K) ^ (2 * n + 1) • 𝐅 i ^ n := by
    intro n
    induction n with
    | zero => rw [pow_zero, lO_rho]; simp
    | succ n ih => rw [pow_succ', lO_F, ih, chiU_inv_self, mul_smul_comm, smul_smul]; congr 1; ring
  induction n with
  | zero =>
    have := eV_F (c := rho C q) r hC i i (1 : U)
    rw [mul_one, eV_one, mul_zero, zero_add, if_pos rfl, hV, LinearMap.smul_apply, LinearMap.sub_apply, kO_rho, lO_rho] at this
    rw [zero_add, pow_one, this, pow_zero]
    have h1 := G.hr i
    change r i * (_ - pp C q i) = 1 at h1
    simp only [qInt_succ, qInt_zero, mul_zero, add_zero, pow_zero, one_pow]
    linear_combination (norm := module) -h1 • (1 : U)
  | succ n ih =>
    rw [pow_succ', eV_F, ih, if_pos rfl, hV, LinearMap.smul_apply, LinearMap.sub_apply, hk, hl, mul_smul_comm, ← pow_succ']
    have h1 := qInt_sq G i (n + 1)
    linear_combination (norm := module) h1 • 𝐅 i ^ (n + 1)

variable (hu : ∀ n, IsUnit (qInt (q ^ C.d i) (n + 1)))
include hu hC

/-- `T_i(F_i)` on the Verma module lowers the powers of `F_i`. -/
theorem verma_TF (n : ℕ) : ∃ c : K, IsUnit c ∧
    verma q r (rho C q) hC (tF C q (UqG.gen C q r) i i) (𝐅 i ^ (n + 1)) = c • 𝐅 i ^ n := by
  have hl : ∀ n, ∃ c : K, IsUnit c ∧ lO C q (rho C q) i (𝐅 i ^ n) = c • 𝐅 i ^ n := by
    intro n
    induction n with
    | zero => exact ⟨_, Units.isUnit (q ^ C.d i), by rw [pow_zero, lO_rho]⟩
    | succ n ih =>
      obtain ⟨c, hc, h⟩ := ih
      exact ⟨_, (Units.isUnit (chiU C q i i)⁻¹).mul hc, by rw [pow_succ', lO_F, h, mul_smul_comm, smul_smul]⟩
  obtain ⟨c, hc, h⟩ := hl n
  refine ⟨qInt (q ^ C.d i) (n + 1) ^ 2 * c, ((hu n).pow 2).mul hc, ?_⟩
  rw [tF_self, map_neg, map_mul, verma_K, verma_E, LinearMap.neg_apply, Module.End.mul_apply, eV_pow G, map_smul, h]
  module

omit hu in
set_option linter.unusedSectionVars false in
theorem verma_TF_one : verma q r (rho C q) hC (tF C q (UqG.gen C q r) i i) 1 = 0 := by
  rw [tF_self, map_neg, map_mul, verma_E, LinearMap.neg_apply, Module.End.mul_apply, eV_one, map_zero, neg_zero]

/-- **`U_q^-` is independent over the powers of `T_i(F_i)`**: an element of `U_q^-` written as `∑ b_n T_i(F_i)^n` with `b_n` in
`U_q^-` is `b_0`. -/
theorem sep (N : ℕ) (b : ℕ → U) (c : U)
    (h : ι C q r c = ∑ n ∈ Finset.range N, ι C q r (b n) * tF C q (UqG.gen C q r) i i ^ n) :
    ∀ n, 0 < n → n < N → b n = 0 := by
  set X := verma q r (rho C q) hC (tF C q (UqG.gen C q r) i i) with hX
  have h0 : ∀ m n, n < m → (X ^ m) (𝐅 i ^ n) = 0 := by
    intro m
    induction m with
    | zero => intro n hn; omega
    | succ m ih =>
      intro n hn
      rw [pow_succ, Module.End.mul_apply]
      cases n with
      | zero => rw [pow_zero, hX, verma_TF_one G hC i, map_zero]
      | succ n =>
        obtain ⟨c, -, h⟩ := verma_TF G hC i hu n
        rw [hX, h, map_smul, ← hX, ih n (by omega), smul_zero]
  have h1 : ∀ n, ∃ c : K, IsUnit c ∧ (X ^ n) (𝐅 i ^ n) = c • 1 := by
    intro n
    induction n with
    | zero => exact ⟨1, isUnit_one, by simp⟩
    | succ n ih =>
      obtain ⟨c, hc, h⟩ := verma_TF G hC i hu n
      obtain ⟨c', hc', h'⟩ := ih
      exact ⟨c * c', hc.mul hc', by rw [pow_succ, Module.End.mul_apply, hX, h, map_smul, ← hX, h', smul_smul]⟩
  have h2 : ∀ x, c * x = ∑ n ∈ Finset.range N, b n * (X ^ n) x := by
    intro x
    have := congrArg (fun z => verma q r (rho C q) hC z x) h
    simpa only [map_sum, map_mul, map_pow, verma_ι, LinearMap.sum_apply, Module.End.mul_apply, LinearMap.mulLeft_apply] using this
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn hN
    have hc : c = b 0 := by
      have h3 := h2 1
      rw [mul_one, Finset.sum_eq_single_of_mem 0 (Finset.mem_range.2 (by omega))] at h3
      · simpa using h3
      · intro m _ hm
        have := h0 m 0 (by omega)
        rw [pow_zero] at this
        rw [this, mul_zero]
    have h3 := h2 (𝐅 i ^ n)
    obtain ⟨u, hu', h4⟩ := h1 n
    have h5 : ∑ m ∈ Finset.range N, b m * (X ^ m) (𝐅 i ^ n) = b 0 * 𝐅 i ^ n + u • b n := by
      rw [← Finset.sum_subset (s₁ := {0, n})]
      · rw [Finset.sum_pair hn.ne, h4, pow_zero, mul_smul_comm, mul_one]; rfl
      · intro m hm; simp only [Finset.mem_insert, Finset.mem_singleton] at hm
        rw [Finset.mem_range]; omega
      · intro m hm hm'
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hm'
        rcases lt_or_gt_of_ne hm'.2 with h6 | h6
        · rw [ih m h6 (by omega) (Finset.mem_range.1 hm), zero_mul]
        · rw [h0 m n h6, mul_zero]
    rw [h5, hc] at h3
    exact cancel hu' ((left_eq_add.1 h3).trans (smul_zero u).symm)

end Sep

end QuantumWeight.PBWCrystal.Lusztig
