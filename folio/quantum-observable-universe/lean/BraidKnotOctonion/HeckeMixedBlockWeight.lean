import BraidKnotOctonion.WeightSpaceY3IsHeckeIdempotent

/-!
# The sign and mixed block weights of the convention-D trace on `H₃(q)`

Companion to `HeckeTrivialBlockWeight` (the trivial block, `τ(p₃) = y₃`). Here:

* `b_i = σ_i − q`, with `σ_i b_i = b_i σ_i = −q⁻¹ b_i`, and the antisymmetriser
  `x₋ = b₀b₁b₀ − b₀`, which satisfies `x₋ y = y x₋ = χ₋(y) x₋` for the sign character
  `χ₋ : σ ↦ −q⁻¹`.
* `jimboTrace_antisymm3`: **`τ(x₋) = 0`** for every `q` with `q² + 1 ≠ 0`. So the sign block
  carries weight `y₁₁₁ = 0`, by the Markov property alone (no matrices).
* `p111 = x₋/χ₋(x₋)` is a central idempotent, orthogonal to `p₃`.
* `p21 = 1 − p₃ − p₁₁₁` is a central idempotent (`p21_mul_p21`, `p21_mul`, `mul_p21`) and
  **`τ(p21) = 2q²/(q² + 1)² = 2·y₂₁`** (`jimboTrace_p21_eq_two_y21`), with `y₂₁ = 1/[2]²` the
  weight-space value in `WeightSpaceMarkov`. The factor `2` is the dimension of the `(2,1)` block.

So all three weights `y₃, y₂₁, y₁₁₁` of `WeightSpaceMarkov` are traces of central idempotents
of `H₃(q)` itself. Generic field. No measured value enters.
-/

namespace QOU.IwahoriHecke.HeckeMixedBlockWeight

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.JimboActionKernel
open QOU.IwahoriHecke.TLKernelRootOfUnity QOU.IwahoriHecke.HeckeTrivialBlockWeight
open QOU.IwahoriHecke.WeightSpaceY3IsHeckeIdempotent

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)

local notation "H" => Hecke K q qi 2

/-- `b_i = σ_i − q`, the `−qi`-eigenvector of `σ_i` up to scale. -/
noncomputable def b (i : Fin 2) : H := Hecke.σ K q qi 2 i - q • 1

include hqi in
theorem b_mul_σ (i : Fin 2) : b q qi i * Hecke.σ K q qi 2 i = (-qi) • b q qi i := by
  have h := Hecke.σ_quadratic_qou K q qi 2 hqi i
  rw [b, sub_mul, h, smul_mul_assoc, one_mul]
  match_scalars
  · ring
  · linear_combination (-1) * hqi

include hqi in
theorem σ_mul_b (i : Fin 2) : Hecke.σ K q qi 2 i * b q qi i = (-qi) • b q qi i := by
  have h := Hecke.σ_quadratic_qou K q qi 2 hqi i
  rw [b, mul_sub, h, mul_smul_comm, mul_one]
  match_scalars
  · ring
  · linear_combination (-1) * hqi

include hqi in
theorem b_braid : b q qi 0 * b q qi 1 * b q qi 0 - b q qi 0 =
    b q qi 1 * b q qi 0 * b q qi 1 - b q qi 1 := by
  have hb := Hecke.σ_braid K q qi 2 0 (by norm_num)
  have h0 := Hecke.σ_quadratic_qou K q qi 2 hqi 0
  have h1 := Hecke.σ_quadratic_qou K q qi 2 hqi 1
  have hb' : Hecke.σ K q qi 2 0 * (Hecke.σ K q qi 2 1 * Hecke.σ K q qi 2 0)
      = Hecke.σ K q qi 2 1 * (Hecke.σ K q qi 2 0 * Hecke.σ K q qi 2 1) := by
    simpa [mul_assoc] using hb
  simp only [b, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul,
    smul_sub, mul_assoc]
  rw [hb', h0, h1]
  match_scalars
  · ring
  · ring
  · linear_combination (1) * hqi
  · ring
  · ring
  · linear_combination (-1) * hqi

/-- `x₋ = b₀b₁b₀ − b₀`, the unnormalised antisymmetriser. -/
noncomputable def antisymm3 : H := b q qi 0 * b q qi 1 * b q qi 0 - b q qi 0

include hqi in
theorem antisymm3_mul_σ (i : Fin 2) :
    antisymm3 q qi * Hecke.σ K q qi 2 i = (-qi) • antisymm3 q qi := by
  fin_cases i
  · show (b q qi 0 * b q qi 1 * b q qi 0 - b q qi 0) * Hecke.σ K q qi 2 0 = _
    rw [sub_mul, mul_assoc (b q qi 0 * b q qi 1), b_mul_σ q qi hqi, mul_smul_comm, antisymm3,
      smul_sub]
  · show (b q qi 0 * b q qi 1 * b q qi 0 - b q qi 0) * Hecke.σ K q qi 2 1 = _
    rw [b_braid q qi hqi, sub_mul, mul_assoc (b q qi 1 * b q qi 0), b_mul_σ q qi hqi,
      mul_smul_comm, antisymm3, b_braid q qi hqi, smul_sub]

include hqi in
theorem σ_mul_antisymm3 (i : Fin 2) :
    Hecke.σ K q qi 2 i * antisymm3 q qi = (-qi) • antisymm3 q qi := by
  fin_cases i
  · show Hecke.σ K q qi 2 0 * (b q qi 0 * b q qi 1 * b q qi 0 - b q qi 0) = _
    rw [mul_sub, ← mul_assoc, ← mul_assoc, σ_mul_b q qi hqi, smul_mul_assoc, smul_mul_assoc,
      antisymm3, smul_sub]
  · show Hecke.σ K q qi 2 1 * (b q qi 0 * b q qi 1 * b q qi 0 - b q qi 0) = _
    rw [b_braid q qi hqi, mul_sub, ← mul_assoc, ← mul_assoc, σ_mul_b q qi hqi, smul_mul_assoc,
      smul_mul_assoc, antisymm3, b_braid q qi hqi, smul_sub]

/-- The sign character `σ_i ↦ −qi`. -/
noncomputable def chiS : H →ₐ[K] K :=
  Hecke.lift K q qi 2 (fun _ => -qi)
    (fun _ => by
      simp only [smul_eq_mul, mul_one]
      ring)
    (fun _ _ => rfl) (fun _ _ _ => mul_comm _ _)

@[simp] theorem chiS_σ (i : Fin 2) : chiS q qi (Hecke.σ K q qi 2 i) = -qi :=
  Hecke.lift_σ K q qi 2 _ _ _ _ i

include hqi in
theorem antisymm3_mul (y : H) : antisymm3 q qi * y = chiS q qi y • antisymm3 q qi := by
  have hy : y ∈ Algebra.adjoin K (Set.range (Hecke.σ K q qi 2)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; exact Algebra.mem_top
  induction hy using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [chiS_σ, antisymm3_mul_σ q qi hqi]
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply,
      Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
  | add y z _ _ hy hz => rw [mul_add, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [← mul_assoc, hy, smul_mul_assoc, hz, smul_smul, map_mul]

include hqi in
theorem mul_antisymm3 (y : H) : y * antisymm3 q qi = chiS q qi y • antisymm3 q qi := by
  have hy : y ∈ Algebra.adjoin K (Set.range (Hecke.σ K q qi 2)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; exact Algebra.mem_top
  induction hy using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [chiS_σ, σ_mul_antisymm3 q qi hqi]
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  | add y z _ _ hy hz => rw [add_mul, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [mul_assoc, hz, mul_smul_comm, hy, smul_smul, map_mul, mul_comm]

theorem chiS_b (i : Fin 2) : chiS q qi (b q qi i) = -(q + qi) := by
  rw [b, map_sub, chiS_σ, map_smul, map_one, smul_eq_mul, mul_one]; ring

include hqi in
/-- `χ₋(x₋) = −[2][3]`, in closed form `−(q² + 1)(q⁴ + q² + 1)·qi³`. -/
theorem chiS_antisymm3_eq :
    chiS q qi (antisymm3 q qi) = -((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * qi ^ 3) := by
  rw [antisymm3, map_sub, map_mul, map_mul, chiS_b, chiS_b]
  linear_combination (q ^ 5 * qi ^ 2 + q ^ 4 * qi + 2 * q ^ 3 * qi ^ 2 + q ^ 3 + 2 * q ^ 2 * qi
      + 2 * q * qi ^ 2 - q - qi) * hqi

/-- The trivial character kills `x₋` (`χ(b_i) = 0`). -/
theorem chi_antisymm3 : chi q qi (antisymm3 q qi) = 0 := by
  have : chi q qi (b q qi 0) = 0 := by
    rw [b, map_sub, chi_σ, map_smul, map_one, smul_eq_mul, mul_one, sub_self]
  rw [antisymm3, map_sub, map_mul, map_mul, this]; ring

theorem b_zero_eq_incl :
    b q qi 0 = heckeIncl K q qi 1 (Hecke.σ K q qi 1 (Fin.last 0) - q • 1) := by
  rw [map_sub, map_smul, map_one, heckeIncl_σ]
  rfl

theorem b_one_eq : b q qi 1 = Hecke.σ K q qi 2 (Fin.last 1) - q • 1 := rfl

include hqi in
theorem b_mul_self (i : Fin 2) : b q qi i * b q qi i = (-(q + qi)) • b q qi i := by
  conv_lhs => rw [show b q qi i = Hecke.σ K q qi 2 i - q • 1 from rfl, mul_sub]
  rw [← b, b_mul_σ q qi hqi, mul_smul_comm, mul_one]
  match_scalars <;> ring

include hqi in
/-- **`τ(x₋) = 0`**: the sign block has convention-D weight `0`. -/
theorem jimboTrace_antisymm3 (hq21 : IsUnit (q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (antisymm3 q qi) = 0 := by
  set r21 := Ring.inverse (q ^ 2 + 1) with hr21
  have h21 : (q ^ 2 + 1) * r21 = 1 := Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
  let T := jimboMarkovOf q qi hqi hq21
  have hT : ∀ n x, jimboTraceOf q qi hqi n x = T.tr n x := fun _ _ => rfl
  set c : Hecke K q qi 1 := Hecke.σ K q qi 1 (Fin.last 0) - q • 1 with hc
  set u : K := q ^ 3 * r21 - q with hu
  have hc0 : T.tr 1 c = u := by
    rw [hc, map_sub, map_smul, T.param_eq, T.tr_one, smul_eq_mul, mul_one, ← hr21]
  have hb0 : T.tr 2 (b q qi 0) = u := by rw [b_zero_eq_incl, ← hc, T.tr_incl, hc0]
  have hb01 : T.tr 2 (b q qi 0 * b q qi 1) = u * u := by
    rw [b_zero_eq_incl, ← hc, b_one_eq, mul_sub, map_sub, T.tr_markov, mul_smul_comm, mul_one,
      map_smul, T.tr_incl, hc0, smul_eq_mul, hu]
    ring
  rw [hT, antisymm3, map_sub, T.tr_cyclic, ← mul_assoc, b_mul_self q qi hqi, smul_mul_assoc,
    map_smul, hb01, hb0, smul_eq_mul, hu]
  linear_combination (q * (q ^ 6 * r21 ^ 2 + q ^ 5 * qi * r21 ^ 2 - 2 * q ^ 4 * r21
      - 2 * q ^ 3 * qi * r21 + q ^ 2 * r21 + q ^ 2 - q * qi * r21 ^ 2
      + q * qi - 1)) * hqi
    + (-q ^ 2 * qi * (q ^ 4 * r21 + q ^ 3 * qi * r21 - q ^ 2 * r21 - q ^ 2
      - q * qi * r21 - q * qi + r21 + 1)) * h21

/-- The central idempotent of the sign block, `p₁₁₁ = χ₋(x₋)⁻¹ • x₋`. -/
noncomputable def p111 : H := Ring.inverse (chiS q qi (antisymm3 q qi)) • antisymm3 q qi

include hqi in
theorem chiS_antisymm3_isUnit (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    IsUnit (chiS q qi (antisymm3 q qi)) := by
  rw [chiS_antisymm3_eq q qi hqi]
  have hqiU : IsUnit qi := IsUnit.of_mul_eq_one q (mul_comm q qi ▸ hqi)
  exact ((hq21.mul h3).mul (hqiU.pow 3)).neg

include hqi in
theorem chiS_antisymm3_ne_zero [Nontrivial K] (hq21 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) : chiS q qi (antisymm3 q qi) ≠ 0 :=
  (chiS_antisymm3_isUnit q qi hqi hq21 h3).ne_zero

include hqi in
theorem p111_mul_p111 (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    p111 q qi * p111 q qi = p111 q qi := by
  have hc := chiS_antisymm3_isUnit q qi hqi hq21 h3
  rw [p111, smul_mul_smul_comm, antisymm3_mul q qi hqi, smul_smul]
  congr 1
  rw [mul_assoc, Ring.inverse_mul_cancel _ hc, mul_one]

include hqi in
theorem p111_mul (y : H) : p111 q qi * y = chiS q qi y • p111 q qi := by
  rw [p111, smul_mul_assoc, antisymm3_mul q qi hqi, smul_comm]

include hqi in
theorem mul_p111 (y : H) : y * p111 q qi = chiS q qi y • p111 q qi := by
  rw [p111, mul_smul_comm, mul_antisymm3 q qi hqi, smul_comm]

include hqi in
theorem jimboTrace_p111 (hq21 : IsUnit (q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (p111 q qi) = 0 := by
  rw [p111, map_smul, jimboTrace_antisymm3 q qi hqi hq21, smul_zero]

include hqi in
/-- `p₃ p₁₁₁ = 0`. -/
theorem p3_mul_p111 : p3 q qi * p111 q qi = 0 := by
  rw [p3_mul q qi hqi, p111, map_smul, chi_antisymm3, smul_zero, zero_smul]

include hqi in
theorem p111_mul_p3 : p111 q qi * p3 q qi = 0 := by
  rw [mul_p3 q qi hqi, p111, map_smul, chi_antisymm3, smul_zero, zero_smul]

/-- The central idempotent of the mixed `(2,1)` block. -/
noncomputable def p21 : H := 1 - p3 q qi - p111 q qi

include hqi in
theorem p21_mul (y : H) : p21 q qi * y = y * p21 q qi := by
  rw [p21, sub_mul, sub_mul, mul_sub, mul_sub, one_mul, mul_one, p3_mul q qi hqi,
    mul_p3 q qi hqi, p111_mul q qi hqi, mul_p111 q qi hqi]

include hqi in
theorem p21_mul_p21 (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    p21 q qi * p21 q qi = p21 q qi := by
  have e3 := p3_mul_p3 q qi hqi hq21 h3
  have e1 := p111_mul_p111 q qi hqi hq21 h3
  have e31 := p3_mul_p111 q qi hqi
  have e13 := p111_mul_p3 q qi hqi
  simp only [p21, sub_mul, mul_sub, one_mul, mul_one, e3, e1, e31, e13]
  abel

include hqi in
/-- **`τ(p₂₁) = 2q² · ((q² + 1)²)⁻¹`.** -/
theorem jimboTrace_p21 (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (p21 q qi) = 2 * q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  let T := jimboMarkovOf q qi hqi hq21
  have h1 : jimboTraceOf q qi hqi 2 1 = 1 := T.tr_one 2
  have h21sq : IsUnit ((q ^ 2 + 1) ^ 2) := hq21.pow 2
  rw [p21, map_sub, map_sub, h1, jimboTrace_p3 q qi hqi hq21 h3, jimboTrace_p111 q qi hqi hq21,
    sub_zero]
  apply h21sq.mul_right_cancel
  have e := Ring.inverse_mul_cancel _ h21sq
  linear_combination -(q ^ 4 + 1 + 2 * q ^ 2) * e

include hqi in
/-- **`τ(p₂₁) = 2·y₂₁`**: the weight-space `y₂₁ = 1/[2]²` times the block dimension `2`. -/
theorem jimboTrace_p21_eq_two_y21 (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (p21 q qi) = 2 * QOU.QBeta.WeightSpaceMarkov.y21R q := by
  have hqu : IsUnit q := IsUnit.of_mul_eq_one qi hqi
  have hri : Ring.inverse q = qi :=
    hqu.mul_left_cancel ((Ring.mul_inverse_cancel q hqu).trans hqi.symm)
  have h21sq : IsUnit ((q ^ 2 + 1) ^ 2) := hq21.pow 2
  have hq2sq : IsUnit ((q + qi) ^ 2) := by
    have hq_add : IsUnit (q + qi) :=
      IsUnit.of_mul_eq_one (q * Ring.inverse (q ^ 2 + 1)) (by
        linear_combination Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
          + Ring.inverse (q ^ 2 + 1) * hqi)
    exact hq_add.pow 2
  rw [jimboTrace_p21 q qi hqi hq21 h3, QOU.QBeta.WeightSpaceMarkov.y21R, hri]
  apply h21sq.mul_right_cancel
  have e1 := Ring.inverse_mul_cancel _ h21sq
  have e2 := Ring.inverse_mul_cancel _ hq2sq
  have hrel : (q ^ 2 + 1) ^ 2 = q ^ 2 * (q + qi) ^ 2 := by
    linear_combination -(2 * q ^ 2 + 1 + q * qi) * hqi
  calc 2 * q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) * (q ^ 2 + 1) ^ 2
      = 2 * q ^ 2 := by rw [mul_assoc, e1, mul_one]
    _ = 2 * q ^ 2 * (Ring.inverse ((q + qi) ^ 2) * (q + qi) ^ 2) := by rw [e2, mul_one]
    _ = 2 * Ring.inverse ((q + qi) ^ 2) * (q ^ 2 + 1) ^ 2 := by rw [hrel]; ring

end QOU.IwahoriHecke.HeckeMixedBlockWeight
