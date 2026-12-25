import QOU.StandardModel.GaugeCommutantHighestWeight

/-!
# The two-strand `U_q(gl₃)` commutant by highest weights, basis-free

`W ⊗ W` is described by module axioms only. Two weight operators `L₀`, `L₁` (the `q`-power of
the number of tensor factors equal to `e₀`, resp. `e₁`), raising operators `E₁` (`e₁ ↦ e₀`) and
`E₂` (`e₂ ↦ e₁`), and a crossing `g` commuting with all four. The six weight spaces are given by
generators: the three diagonal lines `R s₀`, `R s₁`, `R s₂`, and three two-generator blocks
`R m₀₁ + R n₀₁`, `R m₀₂ + R n₀₂`, `R m₁₂ + R n₁₂`, whose symmetric vectors are the lowered
diagonal vectors `m₀₁ = E₁ s₁`, `m₁₂ = E₂ s₂`, `m₀₂ = E₁ m₁₂`. The raising operators link the
blocks: `E₂ n₁₂ = s₁`, `E₁ n₁₂ = n₀₂`, `E₂ n₀₂ = n₀₁`.

From these axioms, an endomorphism `T` commuting with `L₀, L₁, E₁, E₂`

* acts on the three diagonal vectors by one scalar (`sym_scalar`: the symmetric part is
  simple), because `E₁² s₁ = [2] s₀` and `E₂² s₂ = [2] s₁`;
* acts on the three antisymmetric highest-weight vectors `a_ij = (g - qi) n_ij` by one scalar
  (`alt_scalar`: the antisymmetric part is simple), because `E₁ a₁₂ = a₀₂`, `E₂ a₀₂ = a₀₁`;
* and so lies in `span{1, g}` (`commutant_eq_span`). The crossing has eigenvalue `qi` on the
  symmetric part and `-q` on the antisymmetric part (`g_alt`), so the two parts are distinct.

`GaugeCommutantHighestWeightGl3Model.lean` realises the axioms on `Fin 3 × Fin 3 → R`.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.GaugeCommutantHighestWeight

/-- `y` has weight `(α, β)` for the weight operators `L₀`, `L₁`. -/
def IsWt {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A]
    (L₀ L₁ : Module.End R A) (α β : R) (y : A) : Prop :=
  L₀ y = α • y ∧ L₁ y = β • y

/-- Module axioms for the two-strand `U_q(gl₃)` module `W ⊗ W` with its crossing `g`. -/
structure TwoStrand3 (R A : Type*) [CommRing R] [AddCommGroup A] [Module R A] where
  q : R
  qi : R
  L₀ : Module.End R A
  L₁ : Module.End R A
  E₁ : Module.End R A
  E₂ : Module.End R A
  g : Module.End R A
  s₀ : A
  s₁ : A
  s₂ : A
  n₀₁ : A
  n₀₂ : A
  n₁₂ : A
  hq : q * qi = 1
  /-- `E₁` moves one tensor factor from `e₁` to `e₀`. -/
  L₀E₁ : ∀ x, L₀ (E₁ x) = q • E₁ (L₀ x)
  L₁E₁ : ∀ x, L₁ (E₁ x) = qi • E₁ (L₁ x)
  /-- `E₂` moves one tensor factor from `e₂` to `e₁`. -/
  L₀E₂ : ∀ x, L₀ (E₂ x) = E₂ (L₀ x)
  L₁E₂ : ∀ x, L₁ (E₂ x) = q • E₂ (L₁ x)
  w₀ : IsWt L₀ L₁ (q * q) 1 s₀
  w₁ : IsWt L₀ L₁ 1 (q * q) s₁
  w₂ : IsWt L₀ L₁ 1 1 s₂
  w₀₁ : IsWt L₀ L₁ q q n₀₁
  w₀₂ : IsWt L₀ L₁ q 1 n₀₂
  w₁₂ : IsWt L₀ L₁ 1 q n₁₂
  /-- Every vector is a sum of weight vectors for the six weights. -/
  decomp : ∀ x, ∃ y₀ y₁ y₂ y₀₁ y₀₂ y₁₂ : A, x = y₀ + y₁ + y₂ + y₀₁ + y₀₂ + y₁₂ ∧
    IsWt L₀ L₁ (q * q) 1 y₀ ∧ IsWt L₀ L₁ 1 (q * q) y₁ ∧ IsWt L₀ L₁ 1 1 y₂ ∧
    IsWt L₀ L₁ q q y₀₁ ∧ IsWt L₀ L₁ q 1 y₀₂ ∧ IsWt L₀ L₁ 1 q y₁₂
  /-- The diagonal weight spaces are lines. -/
  sp₀ : ∀ y, IsWt L₀ L₁ (q * q) 1 y → ∃ r : R, y = r • s₀
  sp₁ : ∀ y, IsWt L₀ L₁ 1 (q * q) y → ∃ r : R, y = r • s₁
  sp₂ : ∀ y, IsWt L₀ L₁ 1 1 y → ∃ r : R, y = r • s₂
  /-- The mixed weight spaces have two generators each. -/
  sp₀₁ : ∀ y, IsWt L₀ L₁ q q y → ∃ r t : R, y = r • E₁ s₁ + t • n₀₁
  sp₀₂ : ∀ y, IsWt L₀ L₁ q 1 y → ∃ r t : R, y = r • E₁ (E₂ s₂) + t • n₀₂
  sp₁₂ : ∀ y, IsWt L₀ L₁ 1 q y → ∃ r t : R, y = r • E₂ s₂ + t • n₁₂
  E₁E₁s₁ : E₁ (E₁ s₁) = (q + qi) • s₀
  E₂E₂s₂ : E₂ (E₂ s₂) = (q + qi) • s₁
  E₂n₁₂ : E₂ n₁₂ = s₁
  E₁n₁₂ : E₁ n₁₂ = n₀₂
  E₂n₀₂ : E₂ n₀₂ = n₀₁
  /-- The highest-weight vectors of weight `(1, q)` for `E₂` are `R (g n₁₂ - qi n₁₂)`. -/
  prim : ∀ y, IsWt L₀ L₁ 1 q y → E₂ y = 0 → ∃ r : R, y = r • (g n₁₂ - qi • n₁₂)
  s₀_free : ∀ r : R, r • s₀ = 0 → r = 0
  s₁_free : ∀ r : R, r • s₁ = 0 → r = 0
  /-- The crossing satisfies the Hecke relation `g² = (qi - q) g + 1`. -/
  hecke : ∀ x, g (g x) = (qi - q) • g x + x
  gL₀ : ∀ x, g (L₀ x) = L₀ (g x)
  gL₁ : ∀ x, g (L₁ x) = L₁ (g x)
  gE₁ : ∀ x, g (E₁ x) = E₁ (g x)
  gE₂ : ∀ x, g (E₂ x) = E₂ (g x)
  gs₀ : g s₀ = qi • s₀
  gs₁ : g s₁ = qi • s₁
  gs₂ : g s₂ = qi • s₂

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] (V : TwoStrand3 R A)

namespace TwoStrand3

/-- The antisymmetric highest-weight vectors. -/
def a₀₁ : A := V.g V.n₀₁ - V.qi • V.n₀₁
/-- See `a₀₁`. -/
def a₀₂ : A := V.g V.n₀₂ - V.qi • V.n₀₂
/-- See `a₀₁`. -/
def a₁₂ : A := V.g V.n₁₂ - V.qi • V.n₁₂

theorem E₁a₁₂ : V.E₁ V.a₁₂ = V.a₀₂ := by simp [a₁₂, a₀₂, ← V.gE₁, V.E₁n₁₂]
theorem E₂a₀₂ : V.E₂ V.a₀₂ = V.a₀₁ := by simp [a₀₂, a₀₁, ← V.gE₂, V.E₂n₀₂]

/-- `g` has eigenvalue `-q` on the antisymmetric part. -/
theorem g_alt (n : A) : V.g (V.g n - V.qi • n) = (-V.q) • (V.g n - V.qi • n) := by
  simp only [map_sub, map_smul, V.hecke]
  have hn : (1 - V.q * V.qi) • n = 0 := by rw [V.hq, sub_self, zero_smul]
  linear_combination (norm := module) hn

variable {V} (T : Module.End R A)

/-- Commuting with the weight operators preserves weights. -/
theorem wt_map (hL₀ : ∀ x, T (V.L₀ x) = V.L₀ (T x)) (hL₁ : ∀ x, T (V.L₁ x) = V.L₁ (T x))
    {α β : R} {y : A} (hy : IsWt V.L₀ V.L₁ α β y) : IsWt V.L₀ V.L₁ α β (T y) :=
  ⟨by rw [← hL₀, hy.1, map_smul], by rw [← hL₁, hy.2, map_smul]⟩

/-- **The symmetric part is simple.** `T` acts on `s₀, s₁, s₂` by one scalar. -/
theorem sym_scalar [IsDomain R] (h2 : V.q + V.qi ≠ 0)
    (hL₀ : ∀ x, T (V.L₀ x) = V.L₀ (T x)) (hL₁ : ∀ x, T (V.L₁ x) = V.L₁ (T x))
    (hE₁ : ∀ x, T (V.E₁ x) = V.E₁ (T x)) (hE₂ : ∀ x, T (V.E₂ x) = V.E₂ (T x)) :
    ∃ c : R, T V.s₀ = c • V.s₀ ∧ T V.s₁ = c • V.s₁ ∧ T V.s₂ = c • V.s₂ := by
  obtain ⟨c₀, h₀⟩ := V.sp₀ _ (wt_map T hL₀ hL₁ V.w₀)
  obtain ⟨c₁, h₁⟩ := V.sp₁ _ (wt_map T hL₀ hL₁ V.w₁)
  obtain ⟨c₂, h₂⟩ := V.sp₂ _ (wt_map T hL₀ hL₁ V.w₂)
  have k₁ : T (V.E₁ (V.E₁ V.s₁)) = V.E₁ (V.E₁ (T V.s₁)) := by rw [hE₁, hE₁]
  rw [V.E₁E₁s₁, map_smul, h₀, h₁, map_smul, map_smul, V.E₁E₁s₁, smul_smul, smul_smul] at k₁
  have k₂ : T (V.E₂ (V.E₂ V.s₂)) = V.E₂ (V.E₂ (T V.s₂)) := by rw [hE₂, hE₂]
  rw [V.E₂E₂s₂, map_smul, h₁, h₂, map_smul, map_smul, V.E₂E₂s₂, smul_smul, smul_smul] at k₂
  have e₁ : ((V.q + V.qi) * (c₀ - c₁)) • V.s₀ = 0 := by
    rw [mul_sub, sub_smul, k₁, mul_comm]; simp
  have e₂ : ((V.q + V.qi) * (c₁ - c₂)) • V.s₁ = 0 := by
    rw [mul_sub, sub_smul, k₂, mul_comm]; simp
  have d₁ := sub_eq_zero.mp ((mul_eq_zero.mp (V.s₀_free _ e₁)).resolve_left h2)
  have d₂ := sub_eq_zero.mp ((mul_eq_zero.mp (V.s₁_free _ e₂)).resolve_left h2)
  exact ⟨c₀, h₀, by rw [h₁, d₁], by rw [h₂, ← d₂, d₁]⟩

/-- The core step: with `T' = T - c`, `T'` sends each `n_ij` to `t • a_ij` for one `t`. -/
theorem alt_core (T' : Module.End R A) (hs₁ : T' V.s₁ = 0)
    (hL₀ : ∀ x, T' (V.L₀ x) = V.L₀ (T' x)) (hL₁ : ∀ x, T' (V.L₁ x) = V.L₁ (T' x))
    (hE₁ : ∀ x, T' (V.E₁ x) = V.E₁ (T' x)) (hE₂ : ∀ x, T' (V.E₂ x) = V.E₂ (T' x)) :
    ∃ t : R, T' V.n₁₂ = t • V.a₁₂ ∧ T' V.n₀₂ = t • V.a₀₂ ∧ T' V.n₀₁ = t • V.a₀₁ := by
  obtain ⟨t, ht⟩ := V.prim (T' V.n₁₂) (wt_map T' hL₀ hL₁ V.w₁₂)
    (by rw [← hE₂, V.E₂n₁₂, hs₁])
  change T' V.n₁₂ = t • V.a₁₂ at ht
  have h02 : T' V.n₀₂ = t • V.a₀₂ := by rw [← V.E₁n₁₂, hE₁, ht, map_smul, E₁a₁₂]
  refine ⟨t, ht, h02, ?_⟩
  rw [← V.E₂n₀₂, hE₂, h02, map_smul, E₂a₀₂]

/-- **The commutant is `span{1, g}`.** -/
theorem commutant_eq_span [IsDomain R] (h2 : V.q + V.qi ≠ 0)
    (hL₀ : ∀ x, T (V.L₀ x) = V.L₀ (T x)) (hL₁ : ∀ x, T (V.L₁ x) = V.L₁ (T x))
    (hE₁ : ∀ x, T (V.E₁ x) = V.E₁ (T x)) (hE₂ : ∀ x, T (V.E₂ x) = V.E₂ (T x)) :
    ∃ u v : R, T = u • (1 : Module.End R A) + v • V.g := by
  obtain ⟨c, hs₀, hs₁, hs₂⟩ := sym_scalar T h2 hL₀ hL₁ hE₁ hE₂
  set T' : Module.End R A := T - c • 1 with hT'
  have T's₀ : T' V.s₀ = 0 := by simp [hT', hs₀]
  have T's₁ : T' V.s₁ = 0 := by simp [hT', hs₁]
  have T's₂ : T' V.s₂ = 0 := by simp [hT', hs₂]
  have T'E₁ : ∀ x, T' (V.E₁ x) = V.E₁ (T' x) := by intro x; simp [hT', hE₁]
  have T'E₂ : ∀ x, T' (V.E₂ x) = V.E₂ (T' x) := by intro x; simp [hT', hE₂]
  obtain ⟨t, h12, h02, h01⟩ := alt_core T' T's₁
    (by intro x; simp [hT', hL₀]) (by intro x; simp [hT', hL₁]) T'E₁ T'E₂
  have m01 : T' (V.E₁ V.s₁) = 0 := by rw [T'E₁, T's₁, map_zero]
  have m12 : T' (V.E₂ V.s₂) = 0 := by rw [T'E₂, T's₂, map_zero]
  have m02 : T' (V.E₁ (V.E₂ V.s₂)) = 0 := by rw [T'E₁, m12, map_zero]
  have g01 : V.g (V.E₁ V.s₁) = V.qi • V.E₁ V.s₁ := by rw [V.gE₁, V.gs₁, map_smul]
  have g12 : V.g (V.E₂ V.s₂) = V.qi • V.E₂ V.s₂ := by rw [V.gE₂, V.gs₂, map_smul]
  have g02 : V.g (V.E₁ (V.E₂ V.s₂)) = V.qi • V.E₁ (V.E₂ V.s₂) := by
    rw [V.gE₁, g12, map_smul]
  refine ⟨c - t * V.qi, t, ?_⟩
  ext x
  obtain ⟨y₀, y₁, y₂, y₀₁, y₀₂, y₁₂, rfl, k₀, k₁, k₂, k₀₁, k₀₂, k₁₂⟩ := V.decomp x
  obtain ⟨r₀, rfl⟩ := V.sp₀ _ k₀
  obtain ⟨r₁, rfl⟩ := V.sp₁ _ k₁
  obtain ⟨r₂, rfl⟩ := V.sp₂ _ k₂
  obtain ⟨p₀₁, u₀₁, rfl⟩ := V.sp₀₁ _ k₀₁
  obtain ⟨p₀₂, u₀₂, rfl⟩ := V.sp₀₂ _ k₀₂
  obtain ⟨p₁₂, u₁₂, rfl⟩ := V.sp₁₂ _ k₁₂
  have hT : ∀ y, T y = T' y + c • y := by intro y; simp [hT']
  simp only [hT, map_add, map_smul, T's₀, T's₁, T's₂, m01, m12, m02, h01, h02, h12,
    smul_zero, zero_add, add_zero, LinearMap.add_apply, LinearMap.smul_apply,
    Module.End.one_apply, V.gs₀, V.gs₁, V.gs₂, g01, g12, g02, a₀₁, a₀₂, a₁₂]
  module

/-- **The antisymmetric part is simple.** `T` acts on `a₀₁, a₀₂, a₁₂` by one scalar. -/
theorem alt_scalar [IsDomain R] (h2 : V.q + V.qi ≠ 0)
    (hL₀ : ∀ x, T (V.L₀ x) = V.L₀ (T x)) (hL₁ : ∀ x, T (V.L₁ x) = V.L₁ (T x))
    (hE₁ : ∀ x, T (V.E₁ x) = V.E₁ (T x)) (hE₂ : ∀ x, T (V.E₂ x) = V.E₂ (T x)) :
    ∃ d : R, T V.a₀₁ = d • V.a₀₁ ∧ T V.a₀₂ = d • V.a₀₂ ∧ T V.a₁₂ = d • V.a₁₂ := by
  obtain ⟨u, v, rfl⟩ := commutant_eq_span T h2 hL₀ hL₁ hE₁ hE₂
  refine ⟨u - v * V.q, ?_, ?_, ?_⟩ <;>
  · simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply, a₀₁, a₀₂,
      a₁₂, V.g_alt]
    module

end TwoStrand3

end QOU.StandardModel.GaugeCommutantHighestWeight
