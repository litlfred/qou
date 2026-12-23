import FothLeitner2003.LeafRank

/-!
# Proposition 4.2 of [fothleitner2003]: `ℵ` on `ℍP¹`

`ℍP¹ = Σ\Sp(2)`, and the point with coordinate `v ∈ ℍ` is `Σ k_v`, where `k_v` has the rows
`r (-v̄, 1)` and `r (1, v)` with `r² (1 + |v|²) = 1`. Translate `T_{Σg}` from the right to
`𝔰𝔭_2 / 𝔰`. There the invariant 4-vector field `χ` is a constant multiple of `ω_{12}`, and
`ℵ(Σ g)` is the image of `Ad_g Λ - Λ`.

Modulo `𝔰`, the map `Ad_{k_v}` acts on the entry `u ∈ ℍ` at `(1, 2)` by
`u ↦ -r² (v̄ u v̄ + ū)`. Its determinant is `r⁸ (|v|² + 1) (|v|² - 1)³`. So
`ℵ(Σ k_v) = -2 r⁶ (1 + 3 |v|⁴) ω_{12}` (`alephR_kv`), and dividing by the value at `v = 0` gives
the factor `(1 + 3ρ⁴)/(1 + ρ²)³` of Proposition 4.2 with `ρ = |v|` (`prop_4_2`). The paper found
this factor by a computer-assisted computation.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §4, Prop. 4.2.
-/

namespace FothLeitner2003.HP1

open ExteriorAlgebra Quaternion
open Matrix hiding map
open BruhatQuatrisson
open LeafRank (alephR)

variable {K : Type*} [Field K]

/-- The coset representative `k_v`, with `r` in place of `1/√(1+|v|²)`. -/
def kv (r : K) (v : ℍ[K]) : Mat K 2 :=
  !![-(r • star v), r • 1; r • 1, r • v]

/-- `|v|²` in coordinates. -/
def nsq (v : ℍ[K]) : K := v.re ^ 2 + v.imI ^ 2 + v.imJ ^ 2 + v.imK ^ 2

/-- `k_v ∈ Sp(2)`. -/
lemma kv_mem {r : K} {v : ℍ[K]} (h : r ^ 2 * (1 + nsq v) = 1) : IsSp (kv r v) := by
  unfold nsq at h
  constructor <;>
  · refine Matrix.ext fun i j => ?_
    simp only [star_eq_conjTranspose, Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply]
    fin_cases i <;> fin_cases j <;> ext <;> simp [kv] <;>
      first | linear_combination h | ring1 | exact Or.inr (by ring1)

/-- `Ad_{k_v}` on the entry at `(1, 2)`, modulo the diagonal: `u ↦ -r² (v̄ u v̄ + ū)`. -/
def Tv (r : K) (v : ℍ[K]) : ℍ[K] →ₗ[K] ℍ[K] where
  toFun u := (-r ^ 2) • (star v * u * star v + star u)
  map_add' x y := by simp only [mul_add, add_mul, star_add, smul_add]; abel
  map_smul' t x := by
    simp only [mul_smul_comm, smul_mul_assoc, Quaternion.star_smul, RingHom.id_apply]
    module

lemma det_Tv (r : K) (v : ℍ[K]) :
    LinearMap.det (Tv r v) = r ^ 8 * (nsq v + 1) * (nsq v - 1) ^ 3 := by
  rw [det_toQb]
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove, Tv, unit, nsq]
  ring

lemma mkQ_Ad_kv (r : K) (v u : ℍ[K]) :
    (diagS K 2).mkQ (Ad (kv r v) (E 0 1 u)) = (diagS K 2).mkQ (E 0 1 (Tv r v u)) := by
  refine (Submodule.Quotient.eq _).2 ⟨fun p q hpq => ?_, fun p => ?_⟩
  · rw [Matrix.sub_apply, LeafRank.Ad_E_apply, LeafRank.E_apply]
    fin_cases p <;> fin_cases q <;> first | exact absurd rfl hpq | skip
    all_goals
      simp only [kv, Tv, LinearMap.coe_mk, AddHom.coe_mk, Fin.zero_eta, Fin.mk_one, of_apply,
        cons_val', cons_val_zero, cons_val_one, cons_val_fin_one, star_neg, Quaternion.star_smul,
        star_star, star_one, star_add, StarMul.star_mul, zero_ne_one, one_ne_zero, and_self, if_true,
        if_false, neg_mul, mul_neg, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, mul_assoc]
      module
  · rw [Matrix.sub_apply, LeafRank.Ad_E_apply, LeafRank.E_apply]
    fin_cases p
    all_goals
      simp only [kv, Fin.zero_eta, Fin.mk_one, of_apply,
        cons_val', cons_val_zero, cons_val_one, cons_val_fin_one, star_neg, Quaternion.star_smul,
        star_star, star_one, StarMul.star_mul, zero_ne_one, one_ne_zero, and_false, false_and, star_sub,
        if_false, neg_mul, mul_neg, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, sub_zero]
      module

/-- **`ℵ` on `ℍP¹`**, translated to the identity. -/
theorem alephR_kv {r : K} {v : ℍ[K]} (h : r ^ 2 * (1 + nsq v) = 1) :
    alephR (kv r v) =
      (-2 * r ^ 6 * (1 + 3 * nsq v ^ 2)) • map (diagS K 2).mkQ (omega 0 1) := by
  have hL : Lam K 2 = omega 0 1 := by simp [Lam, Fin.sum_univ_two]
  have h1 : map (diagS K 2).mkQ (map (Ad (kv r v)) (omega 0 1)) =
      LinearMap.det (Tv r v) • map (diagS K 2).mkQ (omega 0 1) := by
    have h2 := alt_det (qb (K := K))
      ((ιMulti K 4).compLinearMap ((diagS K 2).mkQ ∘ₗ E 0 1)) (Tv r v)
    rw [qb_eq] at h2
    rw [omega, map_apply_ιMulti, map_apply_ιMulti, map_apply_ιMulti]
    refine Eq.trans (congrArg (ιMulti K 4) (funext fun k => ?_)) h2
    exact mkQ_Ad_kv r v (unit k)
  rw [alephR, kappaR, hL, map_sub, h1, det_Tv]
  have h3 : r ^ 8 * (nsq v + 1) * (nsq v - 1) ^ 3 - 1 = -2 * r ^ 6 * (1 + 3 * nsq v ^ 2) := by
    have h4 : (r ^ 2 * (1 + nsq v)) ^ 3 = 1 := by rw [h, one_pow]
    linear_combination (r ^ 6 * (nsq v - 1) ^ 3) * h + h4
  rw [← h3, sub_smul, one_smul]

/-- **Proposition 4.2 of [fothleitner2003]**: `ℵ = (1 + 3ρ⁴)/(1 + ρ²)³ · χ` with `ρ = |v|`, where
`χ` is the invariant 4-vector field with the value of `ℵ` at the South pole `v = 0`. -/
theorem prop_4_2 {r : K} {v : ℍ[K]} (h : r ^ 2 * (1 + nsq v) = 1) :
    alephR (kv r v) = ((1 + 3 * nsq v ^ 2) / (1 + nsq v) ^ 3) • alephR (kv (1 : K) 0) := by
  have h0 : nsq (0 : ℍ[K]) = 0 := by simp [nsq]
  have hN : 1 + nsq v ≠ 0 := right_ne_zero_of_mul_eq_one h
  rw [alephR_kv h, alephR_kv (by rw [h0]; ring), h0, smul_smul]
  congr 1
  have h4 : (r ^ 2 * (1 + nsq v)) ^ 3 = 1 := by rw [h, one_pow]
  field_simp
  linear_combination (-2 * (1 + 3 * nsq v ^ 2)) * h4

end FothLeitner2003.HP1
