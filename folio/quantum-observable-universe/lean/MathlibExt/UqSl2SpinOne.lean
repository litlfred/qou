import Mathlib.Algebra.Lie.Classical
import Mathlib.Algebra.Lie.Abelian
import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.RingTheory.SimpleModule.Basic
import MathlibExt.UqSl2Classification

/-!
# The spin-1 module and the type-1 modules of `U_q(𝔰𝔩₂)` over a commutative ring

`R` is a commutative ring and `q` a unit of `R`.

* `mem_maxTriv_iff`: `x ∈ 𝔰𝔩₂(R)` is invariant for the adjoint action exactly when it is `a H`
  with `2a = 0`. So there are no non-zero invariants exactly when `2` is not a zero divisor
  (`maxTriv_eq_bot_iff`);
* `adjointEquiv`: as an `𝔰𝔩₂`-module, the adjoint module is the module `V_{1,2}` of
  `MathlibExt.UqSl2Modules` at `q = 1`;
* `intertwines_iff`, `hom_spinOne_iff`: the maps `𝟙 → V₁` of `U_q(𝔰𝔩₂)`-modules are the `a` with
  `(q + q⁻¹) a = 0`. So `Hom(𝟙, V₁) = 0` exactly when `q + q⁻¹` is not a zero divisor;
* `hom_eq_zero`: `Hom(𝟙, V_{1,n}) = 0` for `n ≥ 1` if `[2], …, [n]` are not zero divisors;
* `stable_iff`: if `[1], …, [n]` are units, the stable submodules of `V_{ε,n}` are the `I · V_{ε,n}`
  for the ideals `I` of `R`. Over a field this says that `V_{ε,n}` is simple;
* `exists_quotient_of_isSimple`, `exists_quotient_of_isTypeOne`: if `q^m − 1` is a unit for every
  `m ≥ 1`, every simple module that is finitely generated over `R` is `V_{±1,n} / 𝔪 V_{±1,n}` for a
  maximal ideal `𝔪`, with sign `+1` for the modules of type 1. Over a field `𝔪 = 0`, and the
  condition on `q` says that `q` is not a root of unity.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI
-/

set_option autoImplicit false

namespace UqSl2Mod

open LieAlgebra.SpecialLinear

variable {R : Type*} [CommRing R]

/-! ## The adjoint module -/

/-- `a H + b E + c F`. -/
def slMk (a b c : R) : sl (Fin 2) R :=
  singleSubSingle 0 1 a + single 0 1 (by decide) b + single 1 0 (by decide) c

theorem slMk_entries (a b c : R) :
    (slMk a b c).1 0 0 = a ∧ (slMk a b c).1 0 1 = b ∧ (slMk a b c).1 1 0 = c ∧
      (slMk a b c).1 1 1 = -a := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [slMk]

theorem sl_ext {x y : sl (Fin 2) R} (h0 : x.1 0 0 = y.1 0 0) (h1 : x.1 0 1 = y.1 0 1)
    (h2 : x.1 1 0 = y.1 1 0) : x = y := by
  have tr : ∀ z : sl (Fin 2) R, z.1 1 1 = -z.1 0 0 := fun z => by
    have hz : ∑ i, z.1 i i = 0 := z.2
    rw [Fin.sum_univ_two] at hz
    linear_combination hz
  refine Subtype.ext (funext fun i => funext fun j => ?_)
  fin_cases i <;> fin_cases j
  · exact h0
  · exact h1
  · exact h2
  · exact (tr x).trans ((congrArg Neg.neg h0).trans (tr y).symm)

theorem slMk_eta (x : sl (Fin 2) R) : slMk (x.1 0 0) (x.1 0 1) (x.1 1 0) = x :=
  sl_ext (slMk_entries _ _ _).1 (slMk_entries _ _ _).2.1 (slMk_entries _ _ _).2.2.1

theorem lie_slMk (a b c a' b' c' : R) :
    ⁅slMk a b c, slMk a' b' c'⁆ =
      slMk (b * c' - b' * c) (2 * (a * b' - b * a')) (2 * (c * a' - a * c')) := by
  obtain ⟨x0, x1, x2, x3⟩ := slMk_entries a b c
  obtain ⟨y0, y1, y2, y3⟩ := slMk_entries a' b' c'
  obtain ⟨z0, z1, z2, -⟩ := slMk_entries (b * c' - b' * c) (2 * (a * b' - b * a'))
    (2 * (c * a' - a * c'))
  have e : ∀ i j, (⁅slMk a b c, slMk a' b' c'⁆ : sl (Fin 2) R).1 i j =
      ((slMk a b c).1 i 0 * (slMk a' b' c').1 0 j + (slMk a b c).1 i 1 * (slMk a' b' c').1 1 j) -
      ((slMk a' b' c').1 i 0 * (slMk a b c).1 0 j +
        (slMk a' b' c').1 i 1 * (slMk a b c).1 1 j) := fun i j => by
    rw [← Fin.sum_univ_two fun k => (slMk a b c).1 i k * (slMk a' b' c').1 k j,
      ← Fin.sum_univ_two fun k => (slMk a' b' c').1 i k * (slMk a b c).1 k j]
    rfl
  refine sl_ext ?_ ?_ ?_
  · rw [e, z0, x0, x1, x2, y0, y1, y2]; ring
  · rw [e, z1, x0, x1, x3, y0, y1, y3]; ring
  · rw [e, z2, x0, x2, x3, y0, y2, y3]; ring

theorem slMk_inj {a b c a' b' c' : R} (h : slMk a b c = slMk a' b' c') :
    a = a' ∧ b = b' ∧ c = c' := by
  obtain ⟨x0, x1, x2, -⟩ := slMk_entries a b c
  obtain ⟨y0, y1, y2, -⟩ := slMk_entries a' b' c'
  rw [h] at x0 x1 x2
  exact ⟨x0.symm.trans y0, x1.symm.trans y1, x2.symm.trans y2⟩

theorem slMk_zero : slMk (0 : R) 0 0 = 0 := by simp [slMk]

/-- **The invariants of the adjoint module**, over any commutative ring: the
`a H` with `2a = 0`. -/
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
    simp only [slMk, Pi.add_apply, neg_add, map_add]; abel
  map_smul' r v := by
    simp only [slMk, Pi.smul_apply, smul_add, ← map_smul, smul_neg, RingHom.id_apply]
  left_inv v := by
    obtain ⟨h0, h1, h2, -⟩ := slMk_entries (-v 1) (v 0) (-v 2)
    funext i
    fin_cases i
    · exact h1
    · exact (congrArg Neg.neg h0).trans (neg_neg _)
    · exact (congrArg Neg.neg h2).trans (neg_neg _)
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

/-! ## Stable submodules and simple modules -/

theorem isUnit_qInt {m : ℕ} (h : IsUnit ((q : R) ^ (2 * m) - 1)) : IsUnit (qInt q m) := by
  refine isUnit_of_mul_isUnit_right (x := (q : R) ^ m * ((q : R) - ((q⁻¹ : Rˣ) : R))) ?_
  have e : (q : R) ^ m * ((q⁻¹ : Rˣ) : R) ^ m = 1 := by rw [← mul_pow, Units.mul_inv, one_pow]
  have : (q : R) ^ m * ((q : R) - ((q⁻¹ : Rˣ) : R)) * qInt q m = (q : R) ^ (2 * m) - 1 := by
    rw [mul_assoc, sub_mul_qInt, two_mul, pow_add]
    linear_combination -e
  rwa [this]

section Stable

variable {q} {n : ℕ} {ε : R} {hε : ε * ε = 1}

theorem smul_single_mem {S : Submodule R (Fin (n + 1) → R)} (hS : (V q n hε).Stable S)
    (hu : ∀ m, 1 ≤ m → m ≤ n → IsUnit (qInt q m)) {a : R}
    (ha : (Pi.single 0 a : Fin (n + 1) → R) ∈ S) :
    ∀ (i : ℕ) (hi : i < n + 1), (Pi.single ⟨i, hi⟩ a : Fin (n + 1) → R) ∈ S := by
  intro i
  induction i with
  | zero => exact fun _ => ha
  | succ i ih =>
    intro hi
    have h1 := (hS _ (ih (by omega))).2.1
    obtain ⟨u, hu'⟩ := hu (i + 1) (by omega) (by omega)
    have h2 : (V q n hε).f (Pi.single ⟨i, by omega⟩ a) =
        (u : R) • (Pi.single ⟨i + 1, hi⟩ a : Fin (n + 1) → R) := by
      funext j
      obtain ⟨j, hj⟩ := j
      rw [v_f, fV_apply, Pi.smul_apply, smul_eq_mul, hu']
      by_cases hji : j = i + 1
      · subst hji; simp
      · rw [Pi.single_eq_of_ne (fun h => hji (Fin.mk.inj_iff.1 h)), mul_zero]
        split_ifs with h0
        · rw [Pi.single_eq_of_ne (fun h => hji (by
            have h2 : j - 1 = i := Fin.mk.inj_iff.1 h
            have h3 : 0 < j := h0
            omega)),
            mul_zero]
        · rfl
    rw [h2] at h1
    simpa using S.smul_mem ((u⁻¹ : Rˣ) : R) h1

theorem single_zero_mem {S : Submodule R (Fin (n + 1) → R)} (hS : (V q n hε).Stable S)
    (hu : ∀ m, 1 ≤ m → m ≤ n → IsUnit (qInt q m)) :
    ∀ (j : ℕ) (hj : j < n + 1) (v : Fin (n + 1) → R), v ∈ S → (∀ i, j < i.val → v i = 0) →
      (Pi.single 0 (v ⟨j, hj⟩) : Fin (n + 1) → R) ∈ S := by
  intro j
  induction j with
  | zero =>
    intro hj v hv h
    convert hv
    funext i
    by_cases hi : i = 0
    · subst hi; simp
    · rw [Pi.single_eq_of_ne hi, h i (Nat.pos_of_ne_zero fun h' => hi (Fin.ext h'))]
  | succ j ih =>
    intro hj v hv h
    obtain ⟨u, hu'⟩ := (isUnit_iff_exists_inv.2 ⟨ε, hε⟩ : IsUnit ε).mul (hu (n - j) (by omega) (by omega))
    have h1 := ih (by omega) _ (hS v hv).1 fun i hi => by
      rw [v_e, eV_apply]
      split_ifs with h0
      · rw [h _ (by simpa using hi), mul_zero]
      · rfl
    rw [v_e, eV_apply, dif_pos (show j < n by omega)] at h1
    have h2 := S.smul_mem ((u⁻¹ : Rˣ) : R) h1
    rwa [← Pi.single_smul, smul_eq_mul, ← hu', ← mul_assoc, Units.inv_mul, one_mul] at h2

/-- **The stable submodules of `V_{ε,n}`** are the `I · V_{ε,n}` for the ideals `I` of `R`, when
`[1], …, [n]` are units. -/
theorem stable_iff (hu : ∀ m, 1 ≤ m → m ≤ n → IsUnit (qInt q m))
    (S : Submodule R (Fin (n + 1) → R)) :
    (V q n hε).Stable S ↔ ∃ J : Ideal R, ∀ v, v ∈ S ↔ ∀ i, v i ∈ J := by
  constructor
  · intro hS
    refine ⟨S.comap (LinearMap.single R (fun _ => R) 0), fun v => ⟨fun hv => ?_, fun hv => ?_⟩⟩
    · have key : ∀ (j : ℕ) (v : Fin (n + 1) → R), v ∈ S → (∀ i, j ≤ i.val → v i = 0) →
          ∀ i, (Pi.single 0 (v i) : Fin (n + 1) → R) ∈ S := by
        intro j
        induction j with
        | zero => intro v _ h i; rw [h i (Nat.zero_le _), Pi.single_zero]; exact S.zero_mem
        | succ j ih =>
          intro v hv h i
          by_cases hj : j < n + 1
          · have h1 := single_zero_mem hS hu j hj v hv fun i hi => h i hi
            by_cases hi : i = ⟨j, hj⟩
            · rw [hi]; exact h1
            · have h2 := ih (v - Pi.single ⟨j, hj⟩ (v ⟨j, hj⟩))
                (S.sub_mem hv (smul_single_mem hS hu h1 j hj)) (fun k hk => by
                  by_cases hk' : k = ⟨j, hj⟩
                  · subst hk'; simp
                  · rw [Pi.sub_apply, Pi.single_eq_of_ne hk', sub_zero]
                    exact h k (lt_of_le_of_ne hk fun h' => hk' (Fin.ext h'.symm))) i
              rwa [Pi.sub_apply, Pi.single_eq_of_ne hi, sub_zero] at h2
          · exact ih v hv (fun k hk => absurd k.2 (by omega)) i
      exact key (n + 1) v hv (fun i hi => absurd i.2 (by omega))
    · rw [← Finset.univ_sum_single v]
      exact S.sum_mem fun i _ => smul_single_mem hS hu (hv i) i.1 i.2
  · rintro ⟨J, hJ⟩ v hv
    have hv' := (hJ v).1 hv
    refine ⟨(hJ _).2 fun i => ?_, (hJ _).2 fun i => ?_, (hJ _).2 fun i => ?_, (hJ _).2 fun i => ?_⟩
    · rw [v_e, eV_apply]; split_ifs
      · exact J.mul_mem_left _ (hv' _)
      · exact J.zero_mem
    · rw [v_f, fV_apply]; split_ifs
      · exact J.mul_mem_left _ (hv' _)
      · exact J.zero_mem
    · rw [v_k, kV_apply]; exact J.mul_mem_left _ (hv' _)
    · rw [v_kinv, kinvV_apply]; exact J.mul_mem_left _ (hv' _)

end Stable

/-! ### Reduction modulo a maximal ideal -/

section Reduce

variable {q} {W : Type*} [AddCommGroup W] [Module R W]

/-- An `R`-linear map between modules killed by `𝔪`, as an `R ⧸ 𝔪`-linear map. -/
private def quotEnd {m : Ideal R} [Module (R ⧸ m) W] [IsScalarTower R (R ⧸ m) W]
    (g : Module.End R W) : Module.End (R ⧸ m) W where
  toFun := g
  map_add' := g.map_add
  map_smul' c w := by
    obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective c
    have h : ∀ x : W, Ideal.Quotient.mk m r • x = r • x := fun x => algebraMap_smul (R ⧸ m) r x
    rw [RingHom.id_apply, h, h, map_smul]

private theorem map_qInt {A : Type*} [CommRing A] (g : R →+* A) (n : ℕ) :
    g (qInt q n) = qInt (Units.map (g : R →* A) q) n := by
  induction n with
  | zero => simp
  | succ n ih => rw [qInt_succ, qInt_succ, map_add, map_mul, map_pow, ih]; rfl

/-- **The simple modules over a commutative ring.** Let `q^m − 1` be a unit for every `m ≥ 1`. A
simple `U_q(𝔰𝔩₂)`-module that is finitely generated over `R` is the quotient `V_{ε,n} / 𝔪 V_{ε,n}`
for a maximal ideal `𝔪`, a number `n` and a sign `ε`. -/
theorem exists_quotient_of_isSimple (hq : ∀ m : ℕ, 0 < m → IsUnit ((q : R) ^ m - 1))
    [Module.Finite R W] (ρ : QRep q W) (hs : ρ.IsSimple) :
    ∃ m : Ideal R, m.IsMaximal ∧ ∃ (n : ℕ) (ε : R) (hε : ε * ε = 1), (ε = 1 ∨ ε = -1) ∧
      ∃ ψ : (Fin (n + 1) → R) →ₗ[R] W, QIntertwines (V q n hε) ρ ψ ∧ Function.Surjective ψ ∧
        ∀ v, ψ v = 0 ↔ ∀ i, v i ∈ m := by
  haveI := hs.1
  -- a maximal ideal `m` with `m W ≠ W`
  obtain ⟨N, hN⟩ := IsCoatomic.exists_coatom (Submodule R W)
  haveI : IsSimpleModule R (W ⧸ N) := isSimpleModule_iff_isCoatom.2 hN
  set m : Ideal R := Module.annihilator R (W ⧸ N) with hm
  have hmax : m.IsMaximal := IsSimpleModule.annihilator_isMaximal
  have hmN : m • (⊤ : Submodule R W) ≤ N := Submodule.smul_le.2 fun r hr w _ => by
    have := Module.mem_annihilator.1 hr (N.mkQ w)
    rwa [← map_smul, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at this
  have hst : ρ.Stable (m • (⊤ : Submodule R W)) := by
    have : ∀ g : Module.End R W, ∀ w ∈ m • (⊤ : Submodule R W), g w ∈ m • (⊤ : Submodule R W) :=
      fun g w hw => by
        have h1 := Submodule.mem_map_of_mem (f := g) hw
        rw [Submodule.map_smul''] at h1
        exact Submodule.smul_mono le_rfl le_top h1
    exact fun w hw => ⟨this _ w hw, this _ w hw, this _ w hw, this _ w hw⟩
  have hbot : m • (⊤ : Submodule R W) = ⊥ :=
    (hs.2 _ hst).resolve_right fun h => hN.1 (top_le_iff.1 (h ▸ hmN))
  have htor : Module.IsTorsionBySet R W m := fun w a => by
    have := Submodule.smul_mem_smul a.2 (Submodule.mem_top (x := w) (R := R))
    rwa [hbot, Submodule.mem_bot] at this
  letI : Module (R ⧸ m) W := htor.module
  haveI : IsScalarTower R (R ⧸ m) W := htor.isScalarTower
  letI := Ideal.Quotient.field m
  have hsm : ∀ (r : R) (w : W), Ideal.Quotient.mk m r • w = r • w := fun r w =>
    algebraMap_smul (R ⧸ m) r w
  -- the module over the residue field
  set q' : (R ⧸ m)ˣ := Units.map (Ideal.Quotient.mk m : R →* R ⧸ m) q with hq'
  let ρ' : QRep q' W :=
    { e := quotEnd ρ.e
      f := quotEnd ρ.f
      k := quotEnd ρ.k
      kinv := quotEnd ρ.kinv
      k_kinv := LinearMap.ext fun w => LinearMap.congr_fun ρ.k_kinv w
      kinv_k := LinearMap.ext fun w => LinearMap.congr_fun ρ.kinv_k w
      ke := LinearMap.ext fun w =>
        (LinearMap.congr_fun ρ.ke w).trans (hsm (q ^ 2 : R) (ρ.e (ρ.k w))).symm
      kf := LinearMap.ext fun w =>
        (hsm (q ^ 2 : R) (ρ.k (ρ.f w))).trans (LinearMap.congr_fun ρ.kf w)
      ef := LinearMap.ext fun w =>
        (hsm ((q : R) - ((q⁻¹ : Rˣ) : R)) (ρ.e (ρ.f w) - ρ.f (ρ.e w))).trans
          (LinearMap.congr_fun ρ.ef w) }
  have hq0 : ∀ j : ℕ, 0 < j → (q' : R ⧸ m) ^ j ≠ 1 := fun j hj h => by
    have h1 : Ideal.Quotient.mk m ((q : R) ^ j - 1) = 0 := by
      rw [map_sub, map_pow, map_one, sub_eq_zero]; exact h
    exact hmax.ne_top (Ideal.eq_top_of_isUnit_mem _ (Ideal.Quotient.eq_zero_iff_mem.1 h1) (hq j hj))
  have hs' : ρ'.IsSimple := by
    refine ⟨hs.1, fun S hS => ?_⟩
    rcases hs.2 (S.restrictScalars R) (fun w hw => hS w hw) with h | h
    · exact Or.inl ((Submodule.restrictScalars_eq_bot_iff _ _ _).1 h)
    · exact Or.inr ((Submodule.restrictScalars_eq_top_iff _ _ _).1 h)
  haveI : Module.Finite (R ⧸ m) W := Module.Finite.of_restrictScalars_finite R (R ⧸ m) W
  obtain ⟨n, ε', hε', hsign, -, φ, hφ⟩ := ρ'.exists_iso_of_isSimple hq0 hs'
  obtain ⟨ε, hε, hεs, hεm⟩ : ∃ ε : R, ε * ε = 1 ∧ (ε = 1 ∨ ε = -1) ∧
      Ideal.Quotient.mk m ε = ε' := by
    rcases hsign with rfl | rfl
    · exact ⟨1, one_mul 1, Or.inl rfl, map_one _⟩
    · exact ⟨-1, by ring, Or.inr rfl, by simp⟩
  subst hεm
  let red : (Fin (n + 1) → R) → Fin (n + 1) → R ⧸ m := fun v i => Ideal.Quotient.mk m (v i)
  let ψ : (Fin (n + 1) → R) →ₗ[R] W :=
    { toFun := fun v => φ (red v)
      map_add' := fun v w => by rw [← map_add]; exact congrArg φ (funext fun i => map_add _ _ _)
      map_smul' := fun r v => by
        rw [RingHom.id_apply, ← hsm, ← map_smul]
        exact congrArg φ (funext fun i => map_mul _ _ _) }
  have hinv : Ideal.Quotient.mk m ((q⁻¹ : Rˣ) : R) = ((q'⁻¹ : (R ⧸ m)ˣ) : R ⧸ m) := rfl
  refine ⟨m, hmax, n, ε, hε, hεs, ψ, ⟨?_, ?_, ?_⟩, fun w => ?_, fun v => ?_⟩
  · refine LinearMap.ext fun v => ?_
    refine Eq.trans (congrArg φ (funext fun i => ?_)) (LinearMap.congr_fun hφ.e (red v))
    change Ideal.Quotient.mk m (eV q ε n v i) = eV q' _ n (red v) i
    rw [eV_apply, eV_apply]
    split_ifs
    · rw [map_mul, map_mul, map_qInt]
    · exact map_zero _
  · refine LinearMap.ext fun v => ?_
    refine Eq.trans (congrArg φ (funext fun i => ?_)) (LinearMap.congr_fun hφ.f (red v))
    change Ideal.Quotient.mk m (fV q n v i) = fV q' n (red v) i
    rw [fV_apply, fV_apply]
    split_ifs
    · rw [map_mul, map_qInt]
    · exact map_zero _
  · refine LinearMap.ext fun v => ?_
    refine Eq.trans (congrArg φ (funext fun i => ?_)) (LinearMap.congr_fun hφ.k (red v))
    change Ideal.Quotient.mk m (kV q ε n v i) = kV q' _ n (red v) i
    rw [kV_apply, kV_apply, map_mul, map_mul, map_mul, map_pow, map_pow, hinv]
    rfl
  · obtain ⟨v', rfl⟩ := φ.surjective w
    choose v hv using fun i => Ideal.Quotient.mk_surjective (v' i)
    exact ⟨v, congrArg φ (funext hv)⟩
  · change φ (red v) = 0 ↔ _
    rw [LinearEquiv.map_eq_zero_iff]
    exact ⟨fun h i => Ideal.Quotient.eq_zero_iff_mem.1 (congrFun h i),
      fun h => funext fun i => Ideal.Quotient.eq_zero_iff_mem.2 (h i)⟩

/-- A module is of *type 1* when `k` acts on each of its eigenvectors by a power of `q`. -/
def IsTypeOne (ρ : QRep q W) : Prop :=
  ∀ (c : R) (w : W), w ≠ 0 → ρ.k w = c • w → ∃ j : ℤ, ρ.k w = ((q ^ j : Rˣ) : R) • w

/-- **The simple type-1 modules over a commutative ring.** Let `q^m − 1` be a unit for every
`m ≥ 1`. A simple `U_q(𝔰𝔩₂)`-module of type 1 that is finitely generated over `R` is
`V_{1,n} / 𝔪 V_{1,n}` for exactly one number `n`, where `𝔪`, the annihilator of the module, is a
maximal ideal. -/
theorem exists_quotient_of_isTypeOne (hq : ∀ m : ℕ, 0 < m → IsUnit ((q : R) ^ m - 1))
    [Module.Finite R W] (ρ : QRep q W) (hs : ρ.IsSimple) (ht : IsTypeOne ρ) :
    (Module.annihilator R W).IsMaximal ∧ ∃! n : ℕ, ∃ ψ : (Fin (n + 1) → R) →ₗ[R] W,
      QIntertwines (V q n (one_mul (1 : R))) ρ ψ ∧ Function.Surjective ψ ∧
        ∀ v, ψ v = 0 ↔ ∀ i, v i ∈ Module.annihilator R W := by
  obtain ⟨m, hm, n, ε, hε, -, ψ, hψ, hsurj, hker⟩ := exists_quotient_of_isSimple hq ρ hs
  have hann : Module.annihilator R W = m := Ideal.ext fun r => by
    rw [Module.mem_annihilator]
    constructor
    · intro h
      have h1 := (hker (r • (Pi.single 0 1 : Fin (n + 1) → R))).1 ((map_smul ψ _ _).trans (h _)) 0
      simpa using h1
    · intro h w
      obtain ⟨v, rfl⟩ := hsurj w
      rw [← map_smul]
      exact (hker _).2 fun i => m.mul_mem_right (v i) h
  rw [hann]
  have hq1 : ∀ (a b : ℕ) (w : W), ((q : R) ^ a) • w = ((q : R) ^ b) • w → a ≠ b → w = 0 := by
    have : ∀ (a d : ℕ) (w : W), 0 < d → ((q : R) ^ a) • w = ((q : R) ^ (a + d)) • w → w = 0 := by
      intro a d w hd h
      have h1 : ((q : R) ^ a * ((q : R) ^ d - 1)) • w = 0 := by
        rw [mul_sub, mul_one, ← pow_add, sub_smul, ← h, sub_self]
      exact (((q.isUnit.pow a).mul (hq d hd)).smul_eq_zero).1 h1
    intro a b w h hab
    rcases Nat.lt_or_gt_of_ne hab with h' | h'
    · exact this a (b - a) w (by omega) (by rw [h]; congr 2; omega)
    · exact this b (a - b) w (by omega) (by rw [← h]; congr 2; omega)
  have hone : (1 : R) ∉ m := fun h => hm.ne_top ((Ideal.eq_top_iff_one _).2 h)
  have hw0 : ∀ {n' : ℕ} {ψ' : (Fin (n' + 1) → R) →ₗ[R] W}, (∀ v, ψ' v = 0 ↔ ∀ i, v i ∈ m) →
      ψ' (Pi.single 0 1) ≠ 0 := fun h h' => hone (by simpa using (h _).1 h' 0)
  have hkw : ∀ {n' : ℕ} {ε' : R} {hε' : ε' * ε' = 1} {ψ' : (Fin (n' + 1) → R) →ₗ[R] W},
      QIntertwines (V q n' hε') ρ ψ' → ρ.k (ψ' (Pi.single 0 1)) =
        (ε' * (q : R) ^ n') • ψ' (Pi.single 0 1) := fun h => by
    have h1 := (LinearMap.congr_fun h.k (Pi.single 0 1)).symm
    rw [LinearMap.comp_apply, LinearMap.comp_apply, v_k, kV_single, map_smul] at h1
    simpa using h1
  -- the sign is `+1`
  have hsign : ∀ w : W, ε • w = w := by
    obtain ⟨j, hj⟩ := ht _ _ (hw0 hker) (hkw hψ)
    rw [hkw hψ] at hj
    set w₀ := ψ (Pi.single 0 1) with hw₀
    have e1 : ε • w₀ = ((q ^ (j - n) : Rˣ) : R) • w₀ := by
      have := congrArg (fun x => (((q ^ n : Rˣ)⁻¹ : Rˣ) : R) • x) hj
      simp only [smul_smul] at this
      rw [mul_left_comm, ← Units.val_pow_eq_pow_val, Units.inv_mul, mul_one, ← Units.val_mul,
        ← zpow_natCast, ← zpow_neg, ← zpow_add] at this
      rw [this]; congr 3; ring_nf
    have e2 : ((q ^ (2 * (j - n)) : Rˣ) : R) • w₀ = w₀ := by
      rw [two_mul, zpow_add, Units.val_mul, mul_smul, ← e1, smul_comm, ← e1, smul_smul, hε,
        one_smul]
    have e3 : j - n = 0 := by
      by_contra hne
      refine hw0 hker (hq1 (2 * (j - n)).natAbs 0 w₀ ?_ (by omega))
      rw [pow_zero, one_smul, ← Units.val_pow_eq_pow_val, ← zpow_natCast]
      rcases Int.natAbs_eq (2 * (j - n)) with h | h
      · rw [← h, e2]
      · rw [← neg_eq_iff_eq_neg.2 h, zpow_neg]
        conv_lhs => rw [← e2, smul_smul, Units.inv_mul, one_smul]
    have e4 : ε • w₀ = w₀ := by rw [e1, e3, zpow_zero, Units.val_one, one_smul]
    have e5 : ε - 1 ∈ m := by
      have : ψ (Pi.single 0 (ε - 1)) = 0 := by
        rw [show (Pi.single 0 (ε - 1) : Fin (n + 1) → R) =
            (ε - 1) • (Pi.single 0 1 : Fin (n + 1) → R) by
          rw [← Pi.single_smul, smul_eq_mul, mul_one], map_smul, sub_smul, one_smul, e4, sub_self]
      simpa using (hker _).1 this 0
    intro w
    obtain ⟨v, rfl⟩ := hsurj w
    rw [← sub_eq_zero, ← map_smul, ← map_sub, hker]
    intro i
    have : (ε • v - v) i = v i * (ε - 1) := by
      simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]
    exact m.mul_mem_left _ e5
  have hε1 : ∀ w : W, (ε • w) = w := hsign
  have hψ1 : QIntertwines (V q n (one_mul (1 : R))) ρ ψ := by
    refine ⟨?_, hψ.f, ?_⟩
    · rw [← hψ.e]
      refine LinearMap.ext fun v => ?_
      rw [LinearMap.comp_apply, LinearMap.comp_apply, ← hε1 (ψ _), ← map_smul]
      refine congrArg ψ (funext fun i => ?_)
      rw [Pi.smul_apply, smul_eq_mul, v_e, v_e, eV_apply, eV_apply]
      split_ifs <;> ring
    · rw [← hψ.k]
      refine LinearMap.ext fun v => ?_
      rw [LinearMap.comp_apply, LinearMap.comp_apply, ← hε1 (ψ _), ← map_smul]
      refine congrArg ψ (funext fun i => ?_)
      rw [Pi.smul_apply, smul_eq_mul, v_k, v_k, kV_apply, kV_apply]
      ring
  refine ⟨hm, n, ⟨ψ, hψ1, hsurj, hker⟩, ?_⟩
  rintro n' ⟨ψ', hψ', -, hker'⟩
  by_contra hne
  obtain ⟨v, hv⟩ := hsurj (ψ' (Pi.single 0 1))
  -- the highest weight vector of the second module is a multiple of the first
  have hev : ψ ((V q n (one_mul (1 : R))).e v) = 0 := by
    have h1 := LinearMap.congr_fun hψ1.e v
    have h2 := LinearMap.congr_fun hψ'.e (Pi.single 0 1)
    rw [LinearMap.comp_apply, LinearMap.comp_apply] at h1 h2
    rw [h1, hv, ← h2]
    convert map_zero ψ' using 2
    funext i
    rw [v_e, eV_apply]
    split_ifs
    · rw [Pi.single_eq_of_ne (fun h => by simpa using congrArg Fin.val h), mul_zero]; rfl
    · rfl
  have hvi : ∀ i, i ≠ 0 → v i ∈ m := by
    intro i hi
    have hi0 : 0 < i.val := Nat.pos_of_ne_zero fun h => hi (Fin.ext h)
    have h1 := (hker _).1 hev ⟨i.val - 1, by omega⟩
    rw [v_e, eV_apply, dif_pos (show i.val - 1 < n by omega), one_mul] at h1
    have e : (⟨i.val - 1 + 1, by omega⟩ : Fin (n + 1)) = i := Fin.ext (by simp; omega)
    simp only [e] at h1
    obtain ⟨u, hu⟩ := isUnit_qInt q (m := n - (i.val - 1)) (hq _ (by omega))
    rw [← hu] at h1
    simpa using m.mul_mem_left ((u⁻¹ : Rˣ) : R) h1
  have hv0 : ψ' (Pi.single 0 1) = v 0 • ψ (Pi.single 0 1) := by
    rw [← hv, ← map_smul, ← sub_eq_zero, ← map_sub, hker]
    intro i
    by_cases hi : i = 0
    · subst hi; simp
    · simpa [Pi.single_eq_of_ne hi] using hvi i hi
  refine hw0 hker' (hq1 n n' _ ?_ (Ne.symm hne))
  have h1 := hkw hψ'
  rw [one_mul] at h1
  rw [← h1, hv0, map_smul, hkw hψ1, one_mul, smul_comm]

end Reduce

/-- **`lem:qou-exists-axiom-2`.** Let `R` be a commutative ring.

1. The invariants of the adjoint module are the `a H` with `2a = 0`; they vanish exactly when `2` is
   not a zero divisor.
2. As an `𝔰𝔩₂`-module, the adjoint module is `V₁` at `q = 1`.
3. For a unit `q`, the maps `𝟙 → V₁` correspond to the `a` with `(q + q⁻¹) a = 0`; they vanish
   exactly when `q + q⁻¹` is not a zero divisor.
4. Let `q^m − 1` be a unit for every `m ≥ 1`. The stable submodules of `V_{1,n}` are the
   `I · V_{1,n}`; a simple type-1 module that is finitely generated over `R` is
   `V_{1,n} / 𝔪 V_{1,n}` for exactly one `n`, where `𝔪`, its annihilator, is a maximal ideal; and
   `Hom(𝟙, V_{1,n}) = 0` for `n ≥ 1`. -/
theorem spin_one_invariants (R : Type*) [CommRing R] :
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
          ∀ a : R, ((q : R) + ((q⁻¹ : Rˣ) : R)) * a = 0 → a = 0) ∧
      ((∀ m : ℕ, 0 < m → IsUnit ((q : R) ^ m - 1)) →
        (∀ (n : ℕ) (S : Submodule R (Fin (n + 1) → R)), (V q n (one_mul (1 : R))).Stable S ↔
          ∃ J : Ideal R, ∀ v, v ∈ S ↔ ∀ i, v i ∈ J) ∧
        (∀ (W : Type*) [AddCommGroup W] [Module R W] [Module.Finite R W] (ρ : QRep q W),
          ρ.IsSimple → IsTypeOne ρ → (Module.annihilator R W).IsMaximal ∧
            ∃! n : ℕ, ∃ ψ : (Fin (n + 1) → R) →ₗ[R] W,
              QIntertwines (V q n (one_mul (1 : R))) ρ ψ ∧ Function.Surjective ψ ∧
                ∀ v, ψ v = 0 ↔ ∀ i, v i ∈ Module.annihilator R W) ∧
        ∀ n, 1 ≤ n → ∀ φ : (Fin 1 → R) →ₗ[R] (Fin (n + 1) → R),
          QIntertwines (V q 0 (one_mul (1 : R))) (V q n (one_mul (1 : R))) φ → φ = 0) :=
  ⟨mem_maxTriv_iff, maxTriv_eq_bot_iff, adjointEquiv_action, fun q =>
    ⟨intertwines_iff q, hom_spinOne_iff q, fun hq =>
      ⟨fun n S => stable_iff (fun _ h1 _ => isUnit_qInt q (hq _ (by omega))) S,
        fun W _ _ _ ρ hs ht => exists_quotient_of_isTypeOne hq ρ hs ht,
        fun n hn φ hφ => hom_eq_zero q hn (fun m h1 _ a ha =>
          (isUnit_qInt q (m := m) (hq _ (by omega))).mul_right_eq_zero.1 ha) hφ⟩⟩⟩

end UqSl2Mod
