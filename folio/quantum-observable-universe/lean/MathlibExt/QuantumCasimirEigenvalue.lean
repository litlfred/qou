import MathlibExt.QuantumFundamentalModules
import MathlibExt.QuantumWeightIntertwiner

/-!
# The eigenvalue of the quantum Casimir element of `U_q(𝔰𝔩₂)`

Let `A` be a commutative ring, `q ∈ Aˣ`, and `δ = q − q⁻¹` a unit of `A`. On a weight module of
`U_q(𝔰𝔩₂)` let

  `C = F E + δ⁻² (q K + q⁻¹ K⁻¹ − (q + q⁻¹))`.

* `casimir_highest`: on a highest-weight module of highest weight `n`, `C` is the scalar
  `δ⁻² (q^{n+1} + q^{−n−1} − (q + q⁻¹))`.
* `casimir_highest_even`: for `n = 2j` this scalar is `[j] [j+1]`.
* `K_mul_E`, `K_mul_F`, `EF_comm`: the defining relations of `U_q(𝔰𝔩₂)` hold on every weight module.

Over a field such a module exists for every `n ≥ 0`: `QWt.exists_highest`.

*Proof.* Write `t(m) = δ⁻² (q^{m+1} + q^{−m−1} − (q + q⁻¹))`, so that `C = F E + t(m)` on vectors of
weight `m`, and `t(m) − t(m−2) = [m]`. On the highest-weight vector `E = 0` and `C = t(n)`. If
`C w = t(n) w` and `w` has weight `m`, then `F w` has weight `m − 2` and
`F E F w = F (F E + [m]) w = (t(n) − t(m) + [m]) F w`, so `C F w = t(n) F w`. ∎

No quantum integer has to be invertible, and centrality of `C` is not used.

-- Ref: [kassel1995] Kassel, "Quantum Groups", §VI.4
-/

namespace QuantumWeight

namespace QWt

variable {A : Type*} [CommRing A] {q : Aˣ} (δ : Aˣ)

/-- `t(m) = δ⁻² (q^{m+1} + q^{−m−1} − (q + q⁻¹))`. -/
def casT (q δ : Aˣ) (m : ℤ) : A :=
  ((δ⁻¹ : Aˣ) : A) ^ 2 * (((q ^ (m + 1) : Aˣ) : A) + ((q ^ (-m - 1) : Aˣ) : A)
    - ((q : A) + ((q⁻¹ : Aˣ) : A)))

/-- The quantum Casimir element `F E + δ⁻² (q K + q⁻¹ K⁻¹ − (q + q⁻¹))`. -/
def casimir {M : Type*} [AddCommGroup M] [Module A M]
    (ρ : QWt q (cartanA 1) (fun _ => 1) (Module.End A M)) : Module.End A M :=
  ρ.F 0 * ρ.E 0 + ((δ⁻¹ : Aˣ) : A) ^ 2 • ((q : A) • ρ.Kz 0 1 + ((q⁻¹ : Aˣ) : A) • ρ.Kz 0 (-1)
    - ((q : A) + ((q⁻¹ : Aˣ) : A)) • 1)

variable (hδ : (δ : A) = (q : A) - ((q⁻¹ : Aˣ) : A))

include hδ in
lemma casT_step (m : ℤ) : casT q δ m - casT q δ (m - 2) = qIntZ q m := by
  have h1 := sub_mul_qIntZ q m
  rw [← hδ] at h1
  have h2 : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have h3 : ((δ⁻¹ : Aˣ) : A) * δ = 1 := δ.inv_mul
  have e1 : ((q ^ (m + 1) : Aˣ) : A) = q * ((q ^ m : Aˣ) : A) := by
    rw [zpow_add, zpow_one, mul_comm, Units.val_mul]
  have e2 : ((q ^ (-m - 1) : Aˣ) : A) = ((q⁻¹ : Aˣ) : A) * ((q ^ (-m) : Aˣ) : A) := by
    rw [zpow_sub, zpow_one, mul_comm, Units.val_mul]
  have e3 : ((q ^ (m - 2 + 1) : Aˣ) : A) = ((q⁻¹ : Aˣ) : A) * ((q ^ m : Aˣ) : A) := by
    rw [show m - 2 + 1 = m - 1 by ring, zpow_sub, zpow_one, mul_comm, Units.val_mul]
  have e4 : ((q ^ (-(m - 2) - 1) : Aˣ) : A) = q * ((q ^ (-m) : Aˣ) : A) := by
    rw [show -(m - 2) - 1 = -m + 1 by ring, zpow_add, zpow_one, mul_comm, Units.val_mul]
  rw [casT, casT, e1, e2, e3, e4]
  rw [hδ] at h1 h3
  linear_combination (-((δ⁻¹ : Aˣ) : A) ^ 2 * ((q : A) - ((q⁻¹ : Aˣ) : A))) * h1
    + (((δ⁻¹ : Aˣ) : A) * ((q : A) - ((q⁻¹ : Aˣ) : A)) + 1) * qIntZ q m * h3

variable {M : Type*} [AddCommGroup M] [Module A M]
  {ρ : QWt q (cartanA 1) (fun _ => 1) (Module.End A M)}

lemma casimir_weight {μ : Fin 1 → ℤ} {x : M} (hx : ρ.P μ x = x) :
    ρ.casimir δ x = ρ.F 0 (ρ.E 0 x) + casT q δ (μ 0) • x := by
  have h : ∀ z : ℤ, ρ.Kz 0 z x = ((q ^ (z * μ 0) : Aˣ) : A) • x := fun z => by
    rw [Kz_weight ρ 0 z hx, pow_one]
  have e1 : ((q ^ (μ 0 + 1) : Aˣ) : A) = q * ((q ^ (1 * μ 0) : Aˣ) : A) := by
    rw [zpow_add, zpow_one, one_mul, mul_comm, Units.val_mul]
  have e2 : ((q ^ (-μ 0 - 1) : Aˣ) : A) = ((q⁻¹ : Aˣ) : A) * ((q ^ (-1 * μ 0) : Aˣ) : A) := by
    rw [zpow_sub, zpow_one, neg_one_mul, mul_comm, Units.val_mul]
  rw [casimir, casT, e1, e2, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.sub_apply,
    LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply, h, h,
    Module.End.mul_apply, Module.End.one_apply, smul_smul, smul_smul, ← add_smul, ← sub_smul,
    smul_smul]

/-! ### The relations of `U_q(𝔰𝔩₂)` -/

variable (ρ) in
lemma K_inv_mul_K : ρ.Kz 0 (-1) * ρ.Kz 0 1 = 1 := ρ.ext_right fun μ => by
  rw [mul_assoc, Kz_P, mul_smul_comm, Kz_P, smul_smul, ← Units.val_mul, ← zpow_add, one_mul,
    neg_one_mul, add_neg_cancel, zpow_zero, Units.val_one, one_smul, one_mul]

variable (ρ) in
lemma K_mul_K_inv : ρ.Kz 0 1 * ρ.Kz 0 (-1) = 1 := by
  rw [(ρ.Kz_commute 0 0 1 (-1)).eq, K_inv_mul_K]

variable (ρ) in
/-- `K E = q² E K`. -/
lemma K_mul_E : ρ.Kz 0 1 * ρ.E 0 = ((q : A) * q) • (ρ.E 0 * ρ.Kz 0 1) := by
  rw [Kz_E, pow_one, one_mul, show cartanA 1 0 0 = 2 from rfl, zpow_two, Units.val_mul]

variable (ρ) in
/-- `K F = q⁻² F K`. -/
lemma K_mul_F :
    ρ.Kz 0 1 * ρ.F 0 = (((q⁻¹ : Aˣ) : A) * ((q⁻¹ : Aˣ) : A)) • (ρ.F 0 * ρ.Kz 0 1) := by
  rw [Kz_F, pow_one, one_mul, show cartanA 1 0 0 = 2 from rfl, zpow_neg, zpow_two, mul_inv,
    Units.val_mul]

include hδ in
variable (ρ) in
/-- `E F − F E = δ⁻¹ (K − K⁻¹)`. -/
lemma EF_comm : ρ.E 0 * ρ.F 0 - ρ.F 0 * ρ.E 0
    = ((δ⁻¹ : Aˣ) : A) • (ρ.Kz 0 1 - ρ.Kz 0 (-1)) := ρ.ext_right fun μ => by
  have h1 := sub_mul_qIntZ q (μ 0)
  rw [← hδ] at h1
  rw [ρ.EF, if_pos rfl, smul_mul_assoc, sub_mul, Kz_P, Kz_P, ← sub_smul, smul_smul, pow_one,
    one_mul, neg_one_mul, ← h1, ← mul_assoc, δ.inv_mul, one_mul]

include hδ in
/-- **The Casimir element is a scalar on a highest-weight module.** -/
theorem casimir_highest {lam : Fin 1 → ℤ} {v : M} (hv : ρ.IsHighest lam v) (x : M) :
    ρ.casimir δ x = casT q δ (lam 0) • x := by
  have key : ∀ l, ρ.casimir δ (ρ.word v l) = casT q δ (lam 0) • ρ.word v l := by
    intro l
    induction l with
    | nil =>
      change ρ.casimir δ v = _ • v
      rw [casimir_weight δ hv.P_v, hv.E_v, map_zero, zero_add]
    | cons i l ih =>
      obtain rfl : i = 0 := Subsingleton.elim _ _
      rw [casimir_weight δ (P_word hv.P_v l)] at ih
      rw [casimir_weight δ (P_word hv.P_v (0 :: l))]
      change ρ.F 0 (ρ.E 0 (ρ.F 0 (ρ.word v l))) + casT q δ (wtOf _ lam l 0 - _) • ρ.F 0 (ρ.word v l)
        = _ • ρ.F 0 (ρ.word v l)
      rw [E_F_word hv.P_v, if_pos rfl, eq_sub_of_add_eq ih, pow_one]
      have h1 := casT_step δ hδ (wtOf (cartanA 1) lam l 0)
      have h2 : root (cartanA 1) 0 0 = 2 := rfl
      rw [h2, ← h1, ← map_smul, ← map_add, ← map_smul]
      congr 1
      module
  have hx : x ∈ Submodule.span A (Set.range (ρ.word v)) := hv.span ▸ Submodule.mem_top
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨l, rfl⟩ := h; exact key l
  | zero => rw [map_zero, smul_zero]
  | add x y _ _ hx hy => rw [map_add, hx, hy, smul_add]
  | smul k x _ hx => rw [map_smul, hx, smul_comm]

include hδ in
/-- `t(2j) = [j] [j+1]`. -/
lemma casT_even (j : ℤ) : casT q δ (2 * j) = qIntZ q j * qIntZ q (j + 1) := by
  have h1 := sub_mul_qIntZ q j
  have h2 := sub_mul_qIntZ q (j + 1)
  have h3 : ((δ⁻¹ : Aˣ) : A) * δ = 1 := δ.inv_mul
  have hm : ∀ a b : ℤ, ((q ^ a : Aˣ) : A) * ((q ^ b : Aˣ) : A) = ((q ^ (a + b) : Aˣ) : A) :=
    fun a b => by rw [zpow_add, Units.val_mul]
  have e1 := hm j (j + 1)
  have e2 := hm (-j) (-(j + 1))
  have e3 := hm j (-(j + 1))
  have e4 := hm (-j) (j + 1)
  rw [show j + (j + 1) = 2 * j + 1 by ring] at e1
  rw [show -j + -(j + 1) = -(2 * j) - 1 by ring] at e2
  rw [show j + -(j + 1) = -1 by ring, zpow_neg_one] at e3
  rw [show -j + (j + 1) = 1 by ring, zpow_one] at e4
  rw [← hδ] at h1 h2
  have h4 : (((q ^ j : Aˣ) : A) - ((q ^ (-j) : Aˣ) : A))
      * (((q ^ (j + 1) : Aˣ) : A) - ((q ^ (-(j + 1)) : Aˣ) : A))
      = ((q ^ (2 * j + 1) : Aˣ) : A) + ((q ^ (-(2 * j) - 1) : Aˣ) : A)
        - ((q : A) + ((q⁻¹ : Aˣ) : A)) := by
    linear_combination e1 + e2 - e3 - e4
  rw [casT, ← h4, ← h1, ← h2]
  linear_combination (((δ⁻¹ : Aˣ) : A) * δ + 1) * qIntZ q j * qIntZ q (j + 1) * h3

include hδ in
/-- **On the module of highest weight `2j` the Casimir element is `[j] [j+1]`.** -/
theorem casimir_highest_even {j : ℤ} {v : M} (hv : ρ.IsHighest (fun _ => 2 * j) v) (x : M) :
    ρ.casimir δ x = (qIntZ q j * qIntZ q (j + 1)) • x := by
  rw [casimir_highest δ hδ hv, casT_even δ hδ]

end QWt

end QuantumWeight
