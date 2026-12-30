import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

set_option autoImplicit false

/-!
# N28 (b): the real form of the central metric on Woronowicz's 4D calculus

Setting (cited, not formalised here).
* Heckenberger–Schmüdgen, q-alg/9512001, Lemma `l-invmetrika`: invariant metrics on
  `Γ_{±,z}` over `O(SL_q(2))` are `g'(η_ij ⊗ η_kl) = q^{2j} α δ_il δ_jk + β δ_ij δ_kl`
  (indices `i, j ∈ {1, 2}`; here `Fin 2`, so `q^{2j}` is `q ^ (2 * (j + 1))`).
* Sibling file `T2BimoduleMetricRatio.bimodule_forces_ratio`: the central (bimodule) one has
  `β = −q⁴ α`.
* HS §6 (stated there for real `q`), and checked numerically in `scripts/realform.py`:
  `Γ` is a `*`-calculus for `SU_q(2)`, `(u^i_j)^* = κ(u^j_i)`, with `η_ij^* = −η_ji`;
  the same check gives `η_ij^* = −s_i s_j η_ji` for `SU_q(1,1)`, `s = (1, −1)`.
* The Hermitian form of a metric is `H(ξ, ζ) = g'(ξ ⊗ ζ^*)` (HS §6). For coefficient vectors
  `x, y` with real entries in the basis `η`, it is the bilinear expression `Hform` below.

Proved here, ring-first, over any commutative ring:
* `gram_compact`, `gram_split`: in the basis `θ' = q² η₁₁ + η₂₂` (= `q⁴ Σ q^{-2i} η_ii`, the
  Ad-invariant inner form up to scale), `v = η₁₁ − η₂₂`, `η₁₂`, `η₂₁`, the Hermitian form of the
  central metric is diagonal, with entries
  `α q⁶ (q² + 1), −α q² (q² + 1), −α q⁴, −α q²` (compact) and
  `α q⁶ (q² + 1), −α q² (q² + 1), +α q⁴, +α q²` (`SU_q(1,1)`).
* `compact_lorentzian_theta_timelike`, `split_lorentzian_theta_spacelike`: for `q > 0`, `α > 0`
  in an ordered field these give signature `(1, 3)` with `θ` the odd direction (compact), and
  `(3, 1)` with `v` the odd direction and `θ` on the majority side (`SU_q(1,1)`).
  By Sylvester's law the signature does not depend on the basis; this holds for every `q > 0`,
  not only near `q = 1`.
* `split_eq_compact_twist`, `twist_preserves_metric`: the two involutions differ by the torus
  conjugation `η_kl ↦ s_k s_l η_kl`, which preserves every invariant metric.
-/

namespace QOU.PreTranscription.T2CentralMetricRealForm

open Finset

variable {R : Type*} [CommRing R]

/-- HS invariant metric on the left-invariant basis `η_ij` (indices in `Fin 2`). -/
def gp (q α β : R) (i j k l : Fin 2) : R :=
  q ^ (2 * (j.val + 1)) * α * (if i = l ∧ j = k then 1 else 0)
    + β * (if i = j ∧ k = l then 1 else 0)

/-- Hermitian form `H(x, y) = g'(x ⊗ y^*)` for real coefficient vectors, with the involution
`η_kl^* = −s_k s_l η_lk`. -/
def Hform (s : Fin 2 → R) (q α β : R) (x y : Fin 2 → Fin 2 → R) : R :=
  ∑ i, ∑ j, ∑ k, ∑ l, x i j * y k l * (-(s k * s l)) * gp q α β i j l k

/-- Compact sign vector (`SU_q(2)`) and split one (`SU_q(1,1)`). -/
def sC : Fin 2 → R := fun _ => 1
def sS : Fin 2 → R := fun i => if i = 0 then 1 else -1

/-- Basis vectors (coefficients in the `η` basis). -/
def th (q : R) : Fin 2 → Fin 2 → R := fun i j => if i = j then (if i = 0 then q ^ 2 else 1) else 0
def vv : Fin 2 → Fin 2 → R := fun i j => if i = j then (if i = 0 then 1 else -1) else 0
def e12 : Fin 2 → Fin 2 → R := fun i j => if i = 0 ∧ j = 1 then 1 else 0
def e21 : Fin 2 → Fin 2 → R := fun i j => if i = 1 ∧ j = 0 then 1 else 0

section
variable (q α : R)

local notation "Hc" => Hform (sC : Fin 2 → R) q α (-(q ^ 4) * α)
local notation "Hs" => Hform (sS : Fin 2 → R) q α (-(q ^ 4) * α)

theorem gram_compact :
    Hc (th q) (th q) = α * q ^ 6 * (q ^ 2 + 1) ∧ Hc vv vv = -(α * q ^ 2 * (q ^ 2 + 1)) ∧
    Hc e12 e12 = -(α * q ^ 4) ∧ Hc e21 e21 = -(α * q ^ 2) ∧
    Hc (th q) vv = 0 ∧ Hc vv (th q) = 0 ∧ Hc (th q) e12 = 0 ∧ Hc e12 (th q) = 0 ∧
    Hc (th q) e21 = 0 ∧ Hc e21 (th q) = 0 ∧ Hc vv e12 = 0 ∧ Hc e12 vv = 0 ∧
    Hc vv e21 = 0 ∧ Hc e21 vv = 0 ∧ Hc e12 e21 = 0 ∧ Hc e21 e12 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [Hform, gp, sC, th, vv, e12, e21, Fin.sum_univ_two] <;> ring

theorem gram_split :
    Hs (th q) (th q) = α * q ^ 6 * (q ^ 2 + 1) ∧ Hs vv vv = -(α * q ^ 2 * (q ^ 2 + 1)) ∧
    Hs e12 e12 = α * q ^ 4 ∧ Hs e21 e21 = α * q ^ 2 ∧
    Hs (th q) vv = 0 ∧ Hs vv (th q) = 0 ∧ Hs (th q) e12 = 0 ∧ Hs e12 (th q) = 0 ∧
    Hs (th q) e21 = 0 ∧ Hs e21 (th q) = 0 ∧ Hs vv e12 = 0 ∧ Hs e12 vv = 0 ∧
    Hs vv e21 = 0 ∧ Hs e21 vv = 0 ∧ Hs e12 e21 = 0 ∧ Hs e21 e12 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [Hform, gp, sS, th, vv, e12, e21, Fin.sum_univ_two] <;> ring

/-- The torus conjugation `η_kl ↦ s_k s_l η_kl`, `s = (1, −1)`. -/
def twist (y : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun k l => sS k * sS l * y k l

/-- The two involutions differ by the torus conjugation: the split Hermitian form is the compact
one with its second argument conjugated. This holds for every invariant metric. -/
theorem split_eq_compact_twist (q α β : R) (x y : Fin 2 → Fin 2 → R) :
    Hform sS q α β x y = Hform sC q α β x (twist y) := by
  simp [Hform, sC, twist, sS, Fin.sum_univ_two]

/-- The torus conjugation preserves every invariant metric. -/
theorem twist_preserves_metric (q α β : R) (i j k l : Fin 2) :
    (sS i * sS j) * (sS k * sS l) * gp q α β i j k l = gp q α β i j k l := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp [gp, sS]

/-- The `(θ, v)` block of the central metric (bilinear, before the involution) has
determinant `−q⁸ α²`: the block is indefinite for every invertible `q`, `α`. -/
theorem diag_block_det :
    (q ^ 2 * α + -(q ^ 4) * α) * (q ^ 4 * α + -(q ^ 4) * α) - (-(q ^ 4) * α) ^ 2
      = -(q ^ 8 * α ^ 2) := by ring

end

section ordered
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

theorem compact_lorentzian_theta_timelike (q α : F) (hq : 0 < q) (hα : 0 < α) :
    0 < Hform (sC : Fin 2 → F) q α (-(q ^ 4) * α) (th q) (th q) ∧
    Hform (sC : Fin 2 → F) q α (-(q ^ 4) * α) vv vv < 0 ∧
    Hform (sC : Fin 2 → F) q α (-(q ^ 4) * α) e12 e12 < 0 ∧
    Hform (sC : Fin 2 → F) q α (-(q ^ 4) * α) e21 e21 < 0 := by
  obtain ⟨h1, h2, h3, h4, -⟩ := gram_compact q α
  have p2 : 0 < q ^ 2 := pow_pos hq 2
  have p4 : 0 < q ^ 4 := pow_pos hq 4
  have p6 : 0 < q ^ 6 := pow_pos hq 6
  have s1 : 0 < q ^ 2 + 1 := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [h1]; exact mul_pos (mul_pos hα p6) s1
  · rw [h2]; have := mul_pos (mul_pos hα p2) s1; linarith
  · rw [h3]; have := mul_pos hα p4; linarith
  · rw [h4]; have := mul_pos hα p2; linarith

theorem split_lorentzian_theta_spacelike (q α : F) (hq : 0 < q) (hα : 0 < α) :
    0 < Hform (sS : Fin 2 → F) q α (-(q ^ 4) * α) (th q) (th q) ∧
    Hform (sS : Fin 2 → F) q α (-(q ^ 4) * α) vv vv < 0 ∧
    0 < Hform (sS : Fin 2 → F) q α (-(q ^ 4) * α) e12 e12 ∧
    0 < Hform (sS : Fin 2 → F) q α (-(q ^ 4) * α) e21 e21 := by
  obtain ⟨h1, h2, h3, h4, -⟩ := gram_split q α
  have p2 : 0 < q ^ 2 := pow_pos hq 2
  have p4 : 0 < q ^ 4 := pow_pos hq 4
  have p6 : 0 < q ^ 6 := pow_pos hq 6
  have s1 : 0 < q ^ 2 + 1 := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [h1]; exact mul_pos (mul_pos hα p6) s1
  · rw [h2]; have := mul_pos (mul_pos hα p2) s1; linarith
  · rw [h3]; exact mul_pos hα p4
  · rw [h4]; exact mul_pos hα p2

end ordered

end QOU.PreTranscription.T2CentralMetricRealForm

#print axioms QOU.PreTranscription.T2CentralMetricRealForm.gram_compact
#print axioms QOU.PreTranscription.T2CentralMetricRealForm.gram_split
#print axioms QOU.PreTranscription.T2CentralMetricRealForm.diag_block_det
#print axioms QOU.PreTranscription.T2CentralMetricRealForm.compact_lorentzian_theta_timelike
#print axioms QOU.PreTranscription.T2CentralMetricRealForm.split_lorentzian_theta_spacelike
#print axioms QOU.PreTranscription.T2CentralMetricRealForm.split_eq_compact_twist
#print axioms QOU.PreTranscription.T2CentralMetricRealForm.twist_preserves_metric
