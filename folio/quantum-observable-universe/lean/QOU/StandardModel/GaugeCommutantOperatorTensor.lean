import QOU.StandardModel.GaugeCommutantTensor
import QOU.StandardModel.GaugeCommutantHighestWeightModel
import QOU.StandardModel.GaugeCommutantHighestWeightGl3Model
import Mathlib.LinearAlgebra.Pi

/-!
# The joint gauge commutant for linear endomorphisms

`GaugeCommutantTensor.joint_commutant` is stated for kernels `α → α → R`. Here every linear
endomorphism `T` of `α → R` (with `α` finite) is read as its kernel `kerOf T`, the values of
`T` on the indicator vectors. The kernel of a composite is the kernel product, so commuting
endomorphisms have commuting kernels, and the joint statement transfers to endomorphisms of
`α × β → R`, with `T ⊗ U` the endomorphism whose kernel is the tensor of kernels.

Fed with the two highest-weight commutant theorems (`gl2_commutant`, `gl3_commutant`), this gives
the flavour-colour joint commutant on `(V ⊗ V) ⊗ (W ⊗ W)`.
-/

namespace QOU.StandardModel.GaugeCommutantOperatorTensor

open Finset QOU.StandardModel.GaugeCommutantTensor

variable {R : Type*} [CommRing R]

section Bridge

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The endomorphism of `ι → R` with kernel `M`. -/
def kop (M : ι → ι → R) : Module.End R (ι → R) where
  toFun f i := ∑ j, M i j * f j
  map_add' f g := by funext i; simp [mul_add, sum_add_distrib]
  map_smul' c f := by funext i; simp [mul_sum]; exact sum_congr rfl fun j _ => by ring

/-- The kernel of an endomorphism: its values on the indicator vectors. -/
def kerOf (T : Module.End R (ι → R)) : ι → ι → R :=
  fun i j => T (fun k => if j = k then 1 else 0) i

theorem kop_kerOf (T : Module.End R (ι → R)) : kop (kerOf T) = T := by
  refine LinearMap.ext fun f => funext fun i => ?_
  conv_rhs => rw [LinearMap.pi_apply_eq_sum_univ T f]
  simp [kop, kerOf, Finset.sum_apply, mul_comm]

theorem kerOf_kop (M : ι → ι → R) : kerOf (kop M) = M := by
  funext i j
  simp [kerOf, kop]

theorem kerOf_injective : Function.Injective (kerOf (R := R) (ι := ι)) := fun T U h => by
  rw [← kop_kerOf T, ← kop_kerOf U, h]

theorem kerOf_mul (T U : Module.End R (ι → R)) : kerOf (T * U) = kmul (kerOf T) (kerOf U) := by
  funext i k
  conv_lhs => rw [← kop_kerOf T]
  simp [kerOf, kop, kmul]

omit [Fintype ι] in
theorem kerOf_one : kerOf (1 : Module.End R (ι → R)) = kone := by
  funext i j
  simp [kerOf, kone, eq_comm]

theorem kerOf_add (T U : Module.End R (ι → R)) : kerOf (T + U) = kerOf T + kerOf U := rfl

theorem kerOf_smul (c : R) (T : Module.End R (ι → R)) : kerOf (c • T) = c • kerOf T := rfl

theorem kop_add (M N : ι → ι → R) : kop (M + N) = kop M + kop N :=
  kerOf_injective (by rw [kerOf_add, kerOf_kop, kerOf_kop, kerOf_kop])

theorem kop_smul (c : R) (M : ι → ι → R) : kop (c • M) = c • kop M :=
  kerOf_injective (by rw [kerOf_smul, kerOf_kop, kerOf_kop])

/-- Commuting endomorphisms have commuting kernels, and conversely. -/
theorem comm_iff (T X : Module.End R (ι → R)) :
    T * X = X * T ↔ kmul (kerOf T) (kerOf X) = kmul (kerOf X) (kerOf T) := by
  rw [← kerOf_mul, ← kerOf_mul]
  exact kerOf_injective.eq_iff.symm

end Bridge

variable {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

/-- The endomorphism `T ⊗ U` of `α × β → R`. -/
def otens (T : Module.End R (α → R)) (U : Module.End R (β → R)) : Module.End R (α × β → R) :=
  kop (ktens (kerOf T) (kerOf U))

/-- **Joint commutant for endomorphisms.** If the commutant of `Gf` in `End(α → R)` is
`span{1, g}` and that of `Gc` in `End(β → R)` is `span{1, h}`, and `g` has an off-diagonal
entry `1`, then an endomorphism of `α × β → R` commuting with every `X ⊗ 1` and `1 ⊗ Y` is a
combination of `1 ⊗ 1`, `1 ⊗ h`, `g ⊗ 1`, `g ⊗ h`. -/
theorem joint_commutant_op (Gf : Set (Module.End R (α → R))) (Gc : Set (Module.End R (β → R)))
    (g : Module.End R (α → R)) (h : Module.End R (β → R))
    (hg : ∀ M : Module.End R (α → R), (∀ X ∈ Gf, M * X = X * M) → ∃ u v : R, M = u • 1 + v • g)
    (hh : ∀ M : Module.End R (β → R), (∀ Y ∈ Gc, M * Y = Y * M) → ∃ u v : R, M = u • 1 + v • h)
    {a₀ a₁ : α} (h01 : a₀ ≠ a₁) (hg01 : kerOf g a₀ a₁ = 1)
    (S : Module.End R (α × β → R))
    (hSf : ∀ X ∈ Gf, S * otens X 1 = otens X 1 * S)
    (hSc : ∀ Y ∈ Gc, S * otens 1 Y = otens 1 Y * S) :
    ∃ c₁ c₂ c₃ c₄ : R, S = c₁ • otens 1 1 + c₂ • otens 1 h + c₃ • otens g 1 + c₄ • otens g h := by
  have kg : ∀ M, Comm (kerOf '' Gf) M → ∃ u v : R, M = u • kone + v • kerOf g := by
    intro M hM
    obtain ⟨u, v, huv⟩ := hg (kop M) fun X hX => by
      rw [comm_iff, kerOf_kop]; exact hM _ ⟨X, hX, rfl⟩
    refine ⟨u, v, ?_⟩
    rw [← kerOf_kop M, huv, kerOf_add, kerOf_smul, kerOf_smul, kerOf_one]
  have kh : ∀ M, Comm (kerOf '' Gc) M → ∃ u v : R, M = u • kone + v • kerOf h := by
    intro M hM
    obtain ⟨u, v, huv⟩ := hh (kop M) fun Y hY => by
      rw [comm_iff, kerOf_kop]; exact hM _ ⟨Y, hY, rfl⟩
    refine ⟨u, v, ?_⟩
    rw [← kerOf_kop M, huv, kerOf_add, kerOf_smul, kerOf_smul, kerOf_one]
  obtain ⟨c₁, c₂, c₃, c₄, hc⟩ := joint_commutant (kerOf '' Gf) (kerOf '' Gc) (kerOf g) (kerOf h)
    kg kh h01 hg01 (kerOf S)
    (by
      rintro _ ⟨X, hX, rfl⟩
      have := (comm_iff S (otens X 1)).mp (hSf X hX)
      rwa [otens, kerOf_kop, kerOf_one] at this)
    (by
      rintro _ ⟨Y, hY, rfl⟩
      have := (comm_iff S (otens 1 Y)).mp (hSc Y hY)
      rwa [otens, kerOf_kop, kerOf_one] at this)
  refine ⟨c₁, c₂, c₃, c₄, ?_⟩
  rw [← kop_kerOf S, hc]
  simp only [otens, kerOf_one, kop_add, kop_smul]

open QOU.StandardModel.GaugeCommutantHighestWeight in
/-- **Flavour-colour joint commutant.** On `(V ⊗ V) ⊗ (W ⊗ W)`, over a commutative domain
with `q, p` invertible and `q, p ≠ ±1`, `q², p² ≠ -1`, every endomorphism commuting with the
`gl₂` generators on the first factor and the `gl₃` generators on the second is a combination
of `1 ⊗ 1`, `1 ⊗ h`, `g ⊗ 1`, `g ⊗ h`, with `g`, `h` the two crossings. -/
theorem flavour_colour_commutant [IsDomain R] {q qi p pi : R}
    (hq : q * qi = 1) (hq1 : q - 1 ≠ 0) (hq2 : q + 1 ≠ 0) (hq3 : q ^ 2 + 1 ≠ 0)
    (hp : p * pi = 1) (hp1 : p - 1 ≠ 0) (hp2 : p + 1 ≠ 0) (hp3 : p ^ 2 + 1 ≠ 0)
    (S : Module.End R (VV × WW → R))
    (hSf : ∀ X ∈ ({mK q, mE q qi} : Set (Module.End R (VV → R))),
      S * otens X 1 = otens X 1 * S)
    (hSc : ∀ Y ∈ ({mL p 0, mL p 1, mE₁ p pi, mE₂ p pi} : Set (Module.End R (WW → R))),
      S * otens 1 Y = otens 1 Y * S) :
    ∃ c₁ c₂ c₃ c₄ : R, S = c₁ • otens 1 1 + c₂ • otens 1 (mH p pi) +
      c₃ • otens (mG q qi) 1 + c₄ • otens (mG q qi) (mH p pi) := by
  refine joint_commutant_op _ _ (mG q qi) (mH p pi) ?_ ?_ (a₀ := (0, 1)) (a₁ := (1, 0))
    (by decide) ?_ S hSf hSc
  · intro M hM
    exact gl2_commutant hq hq1 hq2 hq3 M (fun x => congrFun (congrArg DFunLike.coe
      (hM _ (by simp))) x) (fun x => congrFun (congrArg DFunLike.coe (hM _ (by simp))) x)
  · intro M hM
    exact gl3_commutant hp hp1 hp2 hp3 M
      (fun x => congrFun (congrArg DFunLike.coe (hM _ (by simp))) x)
      (fun x => congrFun (congrArg DFunLike.coe (hM _ (by simp))) x)
      (fun x => congrFun (congrArg DFunLike.coe (hM _ (by simp))) x)
      (fun x => congrFun (congrArg DFunLike.coe (hM _ (by simp))) x)
  · simp [kerOf, mG]

end QOU.StandardModel.GaugeCommutantOperatorTensor
