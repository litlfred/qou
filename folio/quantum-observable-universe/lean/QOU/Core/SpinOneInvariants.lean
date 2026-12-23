import MathlibExt.UqSl2Classification
import QOU.Core.exists_axiom_2_observability

/-!
# The invariants of the spin-1 module, classical and quantum

`lem:qou-exists-axiom-2`: `Hom(𝟙, V₁) = 0`, over a commutative ring `R`.

* `mem_maxTriv_iff`: `x ∈ 𝔰𝔩₂(R)` is invariant for the adjoint action exactly when it is
  `diag(a, −a)` with `2a = 0`. So there are no non-zero invariants exactly when `2` is not a zero
  divisor (`maxTriv_eq_bot_iff`);
* `adjointEquiv`: the adjoint module is the module `V_{1,2}` of `MathlibExt.UqSl2Modules` at `q = 1`;
* `intertwines_iff`, `hom_spinOne_iff`: for a unit `q`, the maps `𝟙 → V₁` of `U_q(𝔰𝔩₂)`-modules
  are the `a` with `(q + q⁻¹) a = 0`. So `Hom(𝟙, V₁) = 0` exactly when `q + q⁻¹` is not a zero
  divisor;
* `hom_eq_zero`: `Hom(𝟙, V_{1,n}) = 0` for `n ≥ 1` if `[2], …, [n]` are not zero divisors;
* `type_one_classification`: over a field, for `q` not a root of unity, the simple
  finite-dimensional type-1 modules are the `V_{1,n}`. Here a field is needed: over a ring with a
  proper non-zero ideal `I`, the submodule `I · V` is stable, so no `V_{1,n}` is simple.

-- Ref: [kassel1995] Ch. VI
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverse

open LieAlgebra.SpecialLinear UqSl2Mod

section Ring

variable {R : Type*} [CommRing R]

/-! ## The adjoint module -/

/-- `(a, b, c) ↦ (a, b; c, −a)`. -/
def slMk (a b c : R) : sl (Fin 2) R :=
  ⟨!![a, b; c, -a], by rw [sl, LieSubalgebra.mem_mk_iff']; simp [Matrix.trace_fin_two]⟩

theorem slMk_eta (x : sl (Fin 2) R) : slMk (x.1 0 0) (x.1 0 1) (x.1 1 0) = x := by
  have ht : Matrix.trace (x : Matrix (Fin 2) (Fin 2) R) = 0 := x.2
  rw [Matrix.trace_fin_two] at ht
  refine Subtype.ext (Matrix.ext fun i j => ?_)
  fin_cases i <;> fin_cases j
  · rfl
  · rfl
  · rfl
  · change -(x.1 0 0) = x.1 1 1
    linear_combination -ht

theorem lie_slMk (a b c a' b' c' : R) :
    ⁅slMk a b c, slMk a' b' c'⁆ =
      slMk (b * c' - b' * c) (2 * (a * b' - b * a')) (2 * (c * a' - a * c')) := by
  refine Subtype.ext ?_
  rw [LieSubalgebra.coe_bracket, Ring.lie_def]
  simp only [slMk, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> ring

theorem slMk_inj {a b c a' b' c' : R} (h : slMk a b c = slMk a' b' c') :
    a = a' ∧ b = b' ∧ c = c' := by
  have h' := congrArg Subtype.val h
  exact ⟨congrFun (congrFun h' 0) 0, congrFun (congrFun h' 0) 1, congrFun (congrFun h' 1) 0⟩

theorem slMk_zero : slMk (0 : R) 0 0 = 0 := by
  refine Subtype.ext (Matrix.ext fun i j => ?_)
  fin_cases i <;> fin_cases j <;> simp [slMk]

/-- **The invariants of the adjoint module**, over any commutative ring: the matrices
`diag(a, −a)` with `2a = 0`. -/
theorem mem_maxTriv_iff (x : sl (Fin 2) R) :
    x ∈ LieModule.maxTrivSubmodule R (sl (Fin 2) R) (sl (Fin 2) R) ↔
      ∃ a : R, 2 * a = 0 ∧ x = slMk a 0 0 := by
  rw [LieModule.mem_maxTrivSubmodule]
  constructor
  · intro h
    have e1 := h (slMk 0 1 0)
    have e2 := h (slMk 0 0 1)
    rw [← slMk_eta x, lie_slMk, ← slMk_zero] at e1 e2
    obtain ⟨h1, h2, -⟩ := slMk_inj e1
    obtain ⟨h3, -, -⟩ := slMk_inj e2
    refine ⟨x.1 0 0, by linear_combination -h2, ?_⟩
    have hb : x.1 0 1 = 0 := by linear_combination -h3
    have hc : x.1 1 0 = 0 := by linear_combination h1
    conv_lhs => rw [← slMk_eta x, hb, hc]
  · rintro ⟨a, ha, rfl⟩ y
    rw [← slMk_eta y, lie_slMk, ← slMk_zero]
    congr 1
    · ring
    · linear_combination -(y.1 0 1) * ha
    · linear_combination (y.1 1 0) * ha

/-- The adjoint module has no non-zero invariant exactly when `2` is not a zero divisor. -/
theorem maxTriv_eq_bot_iff :
    LieModule.maxTrivSubmodule R (sl (Fin 2) R) (sl (Fin 2) R) = ⊥ ↔ ∀ a : R, 2 * a = 0 → a = 0 := by
  constructor
  · intro h a ha
    have : slMk a 0 0 ∈ LieModule.maxTrivSubmodule R (sl (Fin 2) R) (sl (Fin 2) R) :=
      (mem_maxTriv_iff _).2 ⟨a, ha, rfl⟩
    rw [h, LieSubmodule.mem_bot, ← slMk_zero] at this
    exact (slMk_inj this).1
  · intro h
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨a, ha, rfl⟩ := (mem_maxTriv_iff x).1 hx
    rw [LieSubmodule.mem_bot, h a ha, slMk_zero]

/-- The coordinates of the adjoint module: `v₀ = E`, `v₁ = −H`, `v₂ = −F`. -/
def adjointEquiv : (Fin 3 → R) ≃ₗ[R] sl (Fin 2) R where
  toFun v := slMk (-v 1) (v 0) (-v 2)
  invFun x := ![x.1 0 1, -x.1 0 0, -x.1 1 0]
  map_add' v w := by
    refine Subtype.ext (Matrix.ext fun i j => ?_)
    fin_cases i <;> fin_cases j <;> simp [slMk] <;> ring
  map_smul' r v := by
    refine Subtype.ext (Matrix.ext fun i j => ?_)
    fin_cases i <;> fin_cases j <;> simp [slMk]
  left_inv v := by
    funext i
    fin_cases i <;> simp [slMk]
  right_inv x := by
    conv_rhs => rw [← slMk_eta x]
    simp

/-- **The adjoint module is `V_{1,2}` at `q = 1`**: `E` and `F` act by the raising and the lowering
operator, and `H` acts on `v_i` by the weight `2 − 2i`. -/
theorem adjointEquiv_action (v : Fin 3 → R) :
    adjointEquiv ((V (1 : Rˣ) 2 (one_mul (1 : R))).e v) = ⁅slMk (0 : R) 1 0, adjointEquiv v⁆ ∧
    adjointEquiv ((V (1 : Rˣ) 2 (one_mul (1 : R))).f v) = ⁅slMk (0 : R) 0 1, adjointEquiv v⁆ ∧
    adjointEquiv (fun i => (2 - 2 * (i.val : R)) * v i) = ⁅slMk (1 : R) 0 0, adjointEquiv v⁆ := by
  have h2 : qInt (1 : Rˣ) 2 = (2 : R) := by simp [qInt_succ, one_add_one_eq_two]
  refine ⟨?_, ?_, ?_⟩
  · change slMk _ _ _ = ⁅slMk (0 : R) 1 0, slMk _ _ _⁆
    rw [lie_slMk]
    congr 1 <;> simp [eV_apply, h2]
  · change slMk _ _ _ = ⁅slMk (0 : R) 0 1, slMk _ _ _⁆
    rw [lie_slMk]
    congr 1 <;> simp [fV_apply, h2]
  · change slMk _ _ _ = ⁅slMk (1 : R) 0 0, slMk _ _ _⁆
    rw [lie_slMk]
    congr 1
    · simp
    · simp
    · simp; ring

/-! ## The quantum modules -/

variable (q : Rˣ)

/-- `𝟙`, the trivial module `V_{1,0}`: `e` and `f` act by `0` and `k` by `1`. -/
theorem trivial_action (v : Fin 1 → R) :
    (V q 0 (one_mul (1 : R))).e v = 0 ∧ (V q 0 (one_mul (1 : R))).f v = 0 ∧
      (V q 0 (one_mul (1 : R))).k v = v := by
  refine ⟨funext fun i => ?_, funext fun i => ?_, funext fun i => ?_⟩ <;>
    obtain rfl : i = 0 := Fin.fin_one_eq_zero i
  · simp [eV_apply]
  · simp [fV_apply]
  · simp [kV_apply]

/-- A module map `𝟙 → M` is the same as an invariant vector, the image of `1`. -/
theorem intertwines_trivial_iff {M : Type*} [AddCommGroup M] [Module R M] (ρ : QRep q M)
    (φ : (Fin 1 → R) →ₗ[R] M) :
    QIntertwines (V q 0 (one_mul (1 : R))) ρ φ ↔
      ρ.e (φ 1) = 0 ∧ ρ.f (φ 1) = 0 ∧ ρ.k (φ 1) = φ 1 := by
  have hv : ∀ v : Fin 1 → R, v = v 0 • (1 : Fin 1 → R) := fun v => funext fun i => by
    obtain rfl : i = 0 := Subsingleton.elim _ _; simp
  constructor
  · intro h
    refine ⟨?_, ?_, ?_⟩
    · rw [← LinearMap.comp_apply, ← h.e, LinearMap.comp_apply, (trivial_action q 1).1, map_zero]
    · rw [← LinearMap.comp_apply, ← h.f, LinearMap.comp_apply, (trivial_action q 1).2.1, map_zero]
    · rw [← LinearMap.comp_apply, ← h.k, LinearMap.comp_apply, (trivial_action q 1).2.2]
  · rintro ⟨h1, h2, h3⟩
    refine ⟨?_, ?_, ?_⟩ <;> refine LinearMap.ext fun v => ?_
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, (trivial_action q v).1, map_zero, hv v,
        map_smul, map_smul, h1, smul_zero]
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, (trivial_action q v).2.1, map_zero, hv v,
        map_smul, map_smul, h2, smul_zero]
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, (trivial_action q v).2.2, hv v,
        map_smul, map_smul, h3]

theorem qInt_two : qInt q 2 = (q : R) + ((q⁻¹ : Rˣ) : R) := by simp [qInt_succ]

/-- **The maps `𝟙 → V₁`**, over any commutative ring: they send `1` to `a v₁` with
`(q + q⁻¹) a = 0`. -/
theorem intertwines_iff (φ : (Fin 1 → R) →ₗ[R] (Fin 3 → R)) :
    QIntertwines (V q 0 (one_mul (1 : R))) (V q 2 (one_mul (1 : R))) φ ↔
      ∃ a : R, ((q : R) + ((q⁻¹ : Rˣ) : R)) * a = 0 ∧ φ 1 = Pi.single 1 a := by
  rw [intertwines_trivial_iff]
  constructor
  · rintro ⟨he, hf, -⟩
    refine ⟨φ 1 1, ?_, ?_⟩
    · have := congrFun he 0
      simpa [eV_apply, qInt_two] using this
    · funext i
      fin_cases i
      · have := congrFun hf 1
        simpa [fV_apply] using this
      · simp
      · have := congrFun he 1
        simpa [eV_apply] using this
  · rintro ⟨a, ha, h⟩
    rw [h]
    refine ⟨funext fun i => ?_, funext fun i => ?_, funext fun i => ?_⟩ <;> fin_cases i <;>
      simp [eV_apply, fV_apply, kV_apply, qInt_two, ha]

/-- **`Hom(𝟙, V₁) = 0` exactly when `q + q⁻¹` is not a zero divisor.** -/
theorem hom_spinOne_iff :
    (∀ φ : (Fin 1 → R) →ₗ[R] (Fin 3 → R),
      QIntertwines (V q 0 (one_mul (1 : R))) (V q 2 (one_mul (1 : R))) φ → φ = 0) ↔
      ∀ a : R, ((q : R) + ((q⁻¹ : Rˣ) : R)) * a = 0 → a = 0 := by
  constructor
  · intro h a ha
    let φ : (Fin 1 → R) →ₗ[R] (Fin 3 → R) :=
      (LinearMap.single R (fun _ => R) 1 ∘ₗ LinearMap.toSpanSingleton R R a) ∘ₗ LinearMap.proj 0
    have h1 : φ 1 = Pi.single 1 a := by simp [φ]
    have h2 := h φ ((intertwines_iff q φ).2 ⟨a, ha, h1⟩)
    rw [h2] at h1
    simpa using (congrFun h1 1).symm
  · intro h φ hφ
    obtain ⟨a, ha, h1⟩ := (intertwines_iff q φ).1 hφ
    rw [h a ha, Pi.single_zero] at h1
    refine (Pi.basisFun R (Fin 1)).ext fun i => ?_
    obtain rfl : i = 0 := Subsingleton.elim _ _
    have : (Pi.basisFun R (Fin 1)) 0 = 1 := by funext i; obtain rfl : i = 0 := Subsingleton.elim _ _; simp
    rw [this, h1]; rfl

/-- `Hom(𝟙, V_{1,n}) = 0` for `n ≥ 1`, when `[2], …, [n]` are not zero divisors. -/
theorem hom_eq_zero {n : ℕ} (hn : 1 ≤ n)
    (h : ∀ m, 2 ≤ m → m ≤ n → ∀ a : R, qInt q m * a = 0 → a = 0)
    {φ : (Fin 1 → R) →ₗ[R] (Fin (n + 1) → R)}
    (hφ : QIntertwines (V q 0 (one_mul (1 : R))) (V q n (one_mul (1 : R))) φ) : φ = 0 := by
  have h' : ∀ m, 1 ≤ m → m ≤ n → ∀ a : R, qInt q m * a = 0 → a = 0 := fun m h1 h2 a ha => by
    rcases h1.eq_or_lt with rfl | h3
    · simpa using ha
    · exact h m h3 h2 a ha
  obtain ⟨he, hf, -⟩ := (intertwines_trivial_iff q _ φ).1 hφ
  have h1 : φ 1 = 0 := by
    funext i
    obtain ⟨i, hi⟩ := i
    by_cases h0 : i < n
    · have := congrFun hf ⟨i + 1, by omega⟩
      rw [v_f, fV_apply, dif_pos (Nat.succ_pos i)] at this
      exact h' (i + 1) (by omega) (by omega) _ this
    · have := congrFun he ⟨i - 1, by omega⟩
      rw [v_e, eV_apply, dif_pos (show i - 1 < n by omega), one_mul] at this
      have e : (⟨i - 1 + 1, by omega⟩ : Fin (n + 1)) = ⟨i, hi⟩ := Fin.ext (by simp; omega)
      simp only [e] at this
      exact h' _ (by omega) (by omega) _ this
  refine (Pi.basisFun R (Fin 1)).ext fun i => ?_
  obtain rfl : i = 0 := Subsingleton.elim _ _
  have : (Pi.basisFun R (Fin 1)) 0 = 1 := by funext i; obtain rfl : i = 0 := Subsingleton.elim _ _; simp
  rw [this, h1]; rfl

end Ring

/-! ## The type-1 modules over a field -/

section Field

variable {𝕜 : Type*} [Field 𝕜] {q : 𝕜ˣ}

/-- A module is of *type 1* when every eigenvalue of `k` is a power of `q`. -/
def IsTypeOne {W : Type*} [AddCommGroup W] [Module 𝕜 W] (ρ : QRep q W) : Prop :=
  ∀ (c : 𝕜) (w : W), w ≠ 0 → ρ.k w = c • w → ∃ m : ℤ, c = ((q ^ m : 𝕜ˣ) : 𝕜)

theorem isTypeOne_V (n : ℕ) : IsTypeOne (V q n (one_mul (1 : 𝕜))) := by
  intro c w hw h
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hw
  have := congrFun h i
  rw [v_k, kV_apply, Pi.smul_apply, smul_eq_mul, one_mul] at this
  refine ⟨((n - i.val : ℕ) : ℤ) - (i.val : ℤ), ?_⟩
  rw [← mul_right_cancel₀ hi this, zpow_sub, zpow_natCast, zpow_natCast, ← inv_pow]
  push_cast
  rfl

/-- **The simple finite-dimensional type-1 modules**, for `q` not a root of unity, are the
`V_{1,n}`, one in each dimension. -/
theorem type_one_classification (hq : ∀ n : ℕ, 0 < n → (q : 𝕜) ^ n ≠ 1) :
    (∀ n, (V q n (one_mul (1 : 𝕜))).IsSimple ∧ IsTypeOne (V q n (one_mul (1 : 𝕜)))) ∧
    ∀ {W : Type*} [AddCommGroup W] [Module 𝕜 W] [FiniteDimensional 𝕜 W] (ρ : QRep q W),
      ρ.IsSimple → IsTypeOne ρ → ∃ n : ℕ, Module.finrank 𝕜 W = n + 1 ∧
        ∃ φ : (Fin (n + 1) → 𝕜) ≃ₗ[𝕜] W,
          QIntertwines (V q n (one_mul (1 : 𝕜))) ρ φ.toLinearMap := by
  refine ⟨fun n => ⟨isSimple_V hq n _, isTypeOne_V n⟩, fun ρ hs ht => ?_⟩
  obtain ⟨n, ε, hε, -, hr, φ, hφ⟩ := ρ.exists_iso_of_isSimple hq hs
  have hk : ρ.k (φ (Pi.single 0 1)) = (ε * (q : 𝕜) ^ n) • φ (Pi.single 0 1) := by
    have h1 : ρ.k (φ (Pi.single 0 1)) = φ (kV q ε n (Pi.single 0 1)) :=
      (LinearMap.congr_fun hφ.k (Pi.single 0 1)).symm
    rw [h1, kV_single, map_smul]; simp
  have h0 : φ (Pi.single 0 1) ≠ 0 := by
    rw [Ne, LinearEquiv.map_eq_zero_iff]
    exact fun h => one_ne_zero (α := 𝕜) (by simpa using congrFun h 0)
  obtain ⟨m, hm⟩ := ht _ _ h0 hk
  have hε1 : ε = ((q ^ (m - n) : 𝕜ˣ) : 𝕜) := by
    rw [zpow_sub, zpow_natCast, Units.val_mul, ← hm, ← Units.val_pow_eq_pow_val, mul_assoc,
      Units.mul_inv, mul_one]
  have hz : q ^ (2 * (m - n)) = 1 := by
    refine Units.ext ?_
    rw [two_mul, zpow_add, Units.val_mul, ← hε1, hε, Units.val_one]
  have hm0 : m - n = 0 := by
    by_contra hne
    refine hq (2 * (m - n)).natAbs (by omega) ?_
    rw [← Units.val_pow_eq_pow_val, Units.val_eq_one]
    rcases Int.natAbs_eq (2 * (m - n)) with h | h
    · rw [← zpow_natCast, ← h, hz]
    · rw [← zpow_natCast, ← neg_eq_iff_eq_neg.2 h, zpow_neg, hz, inv_one]
  obtain rfl : ε = 1 := by rw [hε1, hm0, zpow_zero, Units.val_one]
  exact ⟨n, hr, φ, hφ⟩

end Field

/-- **`lem:qou-exists-axiom-2`.**

1. Over a commutative ring the invariants of the adjoint module are the `diag(a, −a)` with
   `2a = 0`; they vanish exactly when `2` is not a zero divisor.
2. The adjoint module is `V₁` at `q = 1`.
3. For a unit `q`, the maps `𝟙 → V₁` correspond to the `a` with `(q + q⁻¹) a = 0`; they vanish
   exactly when `q + q⁻¹` is not a zero divisor.
4. Over a field, for `q` not a root of unity, the simple finite-dimensional type-1 modules are the
   `V_{1,n}`, one in each dimension `n + 1`, and `Hom(𝟙, V_{1,n}) = 0` for `n ≥ 1`. -/
theorem spin_one_invariants :
    (∀ (R : Type*) [CommRing R],
      (∀ x : sl (Fin 2) R, x ∈ LieModule.maxTrivSubmodule R (sl (Fin 2) R) (sl (Fin 2) R) ↔
        ∃ a : R, 2 * a = 0 ∧ x = slMk a 0 0) ∧
      (LieModule.maxTrivSubmodule R (sl (Fin 2) R) (sl (Fin 2) R) = ⊥ ↔
        ∀ a : R, 2 * a = 0 → a = 0) ∧
      (∀ v : Fin 3 → R,
        adjointEquiv ((V (1 : Rˣ) 2 (one_mul (1 : R))).e v) = ⁅slMk (0 : R) 1 0, adjointEquiv v⁆ ∧
        adjointEquiv ((V (1 : Rˣ) 2 (one_mul (1 : R))).f v) = ⁅slMk (0 : R) 0 1, adjointEquiv v⁆ ∧
        adjointEquiv (fun i => (2 - 2 * (i.val : R)) * v i) = ⁅slMk (1 : R) 0 0, adjointEquiv v⁆) ∧
      ∀ q : Rˣ,
        (∀ φ : (Fin 1 → R) →ₗ[R] (Fin 3 → R),
          QIntertwines (V q 0 (one_mul (1 : R))) (V q 2 (one_mul (1 : R))) φ ↔
            ∃ a : R, ((q : R) + ((q⁻¹ : Rˣ) : R)) * a = 0 ∧ φ 1 = Pi.single 1 a) ∧
        ((∀ φ : (Fin 1 → R) →ₗ[R] (Fin 3 → R),
          QIntertwines (V q 0 (one_mul (1 : R))) (V q 2 (one_mul (1 : R))) φ → φ = 0) ↔
            ∀ a : R, ((q : R) + ((q⁻¹ : Rˣ) : R)) * a = 0 → a = 0)) ∧
    ∀ (𝕜 : Type*) [Field 𝕜] (q : 𝕜ˣ), (∀ n : ℕ, 0 < n → (q : 𝕜) ^ n ≠ 1) →
      (∀ n, (V q n (one_mul (1 : 𝕜))).IsSimple ∧ IsTypeOne (V q n (one_mul (1 : 𝕜)))) ∧
      (∀ (W : Type*) [AddCommGroup W] [Module 𝕜 W] [FiniteDimensional 𝕜 W] (ρ : QRep q W),
        ρ.IsSimple → IsTypeOne ρ → ∃ n : ℕ, Module.finrank 𝕜 W = n + 1 ∧
          ∃ φ : (Fin (n + 1) → 𝕜) ≃ₗ[𝕜] W,
            QIntertwines (V q n (one_mul (1 : 𝕜))) ρ φ.toLinearMap) ∧
      ∀ n, 1 ≤ n → ∀ φ : (Fin 1 → 𝕜) →ₗ[𝕜] (Fin (n + 1) → 𝕜),
        QIntertwines (V q 0 (one_mul (1 : 𝕜))) (V q n (one_mul (1 : 𝕜))) φ → φ = 0 :=
  ⟨fun _ _ => ⟨mem_maxTriv_iff, maxTriv_eq_bot_iff, adjointEquiv_action,
      fun q => ⟨intertwines_iff q, hom_spinOne_iff q⟩⟩,
    fun _ _ q hq => ⟨fun n => ⟨isSimple_V hq n _, isTypeOne_V n⟩, fun _ _ _ _ ρ => (type_one_classification hq).2 ρ,
      fun _ hn _ hφ => hom_eq_zero q hn (fun _ h2 _ _ ha =>
        (mul_eq_zero.1 ha).resolve_left (qInt_ne_zero hq (by omega))) hφ⟩⟩

end QOU.QuantumObservableUniverse
