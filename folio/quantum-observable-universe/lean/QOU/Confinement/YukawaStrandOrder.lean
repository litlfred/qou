import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# Strand order and Yukawa strengths of the right-handed singlet channels

Bean `qou-99qc`. Owner (Carl, 2026-11-21) adopted the right-handed singlet of #8694: the `−q⁻¹`
line `s = q·ud − du` of the Jimbo crossing on matter ⊗ Higgs (`RightHandedSingletChannel.lean`).
Owner asked to *"derive order + strengths"*. Pre-registered in
`computations/probes/qbeta_yukawa_strand_order/PREREGISTRATION.md` (commit `0629a1398d`).

Basis of `V ⊗ V`: `uu, ud, du, dd` = indices `0, 1, 2, 3`. `Rc` is the corpus crossing (the
matrix of `ChargedCurrentW.Rc`, #8638, and `RightHandedSingletChannel.Rc`, re-stated so this file
depends on Mathlib only). "Matter-left" means matter is the first tensor factor; "Higgs-left"
means the Higgs is. The vev slot of `Φ = (φ⁺, φ⁰)` is `d`, of `Φ̃ = (φ⁰*, φ⁻)` is `u`.

## Results (generic field `K`, §7c)

**Strand order — NOT forced.**
1. `Cc_Rc_Cc` : charge conjugation `C` (`u ↔ d` on both strands) conjugates the crossing to the
   strand-flipped crossing, `C·Ř·C = P·Ř·P`. So the singlet projector of the other order is
   `C·P_R·C` (`PRflip_eq_conj`), and the order exchanges the two vev entries
   (`PRflip_diag`): `q²/(q²+1) ↔ 1/(q²+1)`, which is also `q ↦ q⁻¹` (`entry_bar`).
2. `weak_kills_singlet_both` : the weak insertion `−h·P_L` annihilates the singlet in both
   orders. The owner-ruled `leftLine`/`rightLine` are defined on a letter, not on a choice of
   tensor factor, so the left-handed vertex does not select an order.
3. `ptrR_PR`, `ptrR_scalar_iff`, `ptrR_PR_K`, `ptrL_PR_Kinv` : the pivotal partial trace over the
   Higgs strand with weight `diag(a, b)` is `diag(b·q²/(q²+1), a/(q²+1))` on the matter strand; it
   is a scalar (a module map) iff `a = q²·b`, and with the bare `K = diag(q, q⁻¹)` it is
   `[2]⁻¹·1`. The mirror statement (left trace, `K⁻¹`) holds for the Higgs-left order. This
   reduction is order-free and flavour-blind, but it sums over BOTH Higgs slots: it does not use
   the vacuum. With the vacuum and the owner-ruled `tr e_H = 1` (vev weight `1`, #8694
   `vev_charge_zero_of_trace_one`) the reduction is the plain compression, which is
   order-dependent (item 1).

**Strengths — NOT derived.** `split` is the #8676 / #8694 form
`(y_d² − y_e²)·c_Φ̃ + (y_ν² − y_u²)·c_Φ`.
* `split_flavourBlind` (`y` depends only on the doublet slot, e.g. any rule through the
  generation label alone, the channel quantum dimension `1`, or the common `tr e_H = 1`): `0`.
* `split_typeOnly` (`y_u = y_d = y_q`, `y_ν = y_e = y_ℓ`): `(y_q² − y_ℓ²)(c_Φ̃ − c_Φ)`;
  `split_typeOnly_matterLeft` gives `−(y_q² − y_ℓ²)(q² − 1)/(q² + 1)`, and
  `split_typeOnly_order_sum` shows the Higgs-left value is its negative.
* `split_balanced` : with the order-free weights `c_Φ = c_Φ̃ = κ`, the split is
  `(y_d² − y_e² + y_ν² − y_u²)·κ`, `0` for type-only strengths.
* `split_order_difference` : matter-left minus Higgs-left is
  `(y_d² − y_e² − y_ν² + y_u²)·(1 − q²)/(q² + 1)`.

## What is NOT claimed

* No strand order is selected; no strength is derived; no MeV number. Which rule fixes the
  strengths, if any, is open. Nothing is compared with `Q_β`.
* That the partial pivotal trace is the right reduction for an energy. It is recorded because it
  is the only order-free reduction found, and it is flavour-blind.

-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-- Ref: [kassel1995] Quantum Groups, Springer GTM 155, §VIII and §XIV (pivotal partial traces)
-/

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false

namespace QOU.QuarkState.YukawaStrandOrder

open Finset

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back.  -/

section Kernel

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]
variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

/-- The trace is the sum of the diagonal entries. -/
theorem trace_eq_sum (X : Module.End R (n → R)) : LinearMap.trace R _ X = ∑ i, ent X i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix']
  change ∑ i, LinearMap.toMatrix' X i i = _
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (fun j' => if j' = i then (1 : R) else 0) = Pi.single i 1 := by
    funext j; simp [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, ent, hs]

end Kernel


variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

/-- `Ring.inverse a = b` from `a * b = 1`. -/
theorem inv_of_mul_eq_one {a b : K} (h : a * b = 1) : ri a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc ri a = ri a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-- `[2]⁻¹ = q/(q² + 1)` for a unit `q` with `q² + 1` a unit. -/
theorem inv_qTwo {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ri (q + ri q) = q * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  apply inv_of_mul_eq_one
  · linear_combination ((ri (q ^ 2 + 1))) * e + (1) * e2

/-- The Jimbo crossing on `V ⊗ V`. -/
noncomputable def Rc (q : K) : Module.End K (Fin 4 → K) :=
  kop ![![q, 0, 0, 0], ![0, 0, 1, 0], ![0, 1, q - ri q, 0], ![0, 0, 0, q]]

/-- The swap of the two tensor factors. -/
def swap : Module.End K (Fin 4 → K) := kop ![![1, 0, 0, 0], ![0, 0, 1, 0], ![0, 1, 0, 0], ![0, 0, 0, 1]]

/-- Charge conjugation `u ↔ d` on both strands. -/
def Cc : Module.End K (Fin 4 → K) := kop ![![0, 0, 0, 1], ![0, 0, 1, 0], ![0, 1, 0, 0], ![1, 0, 0, 0]]

/-- Right-line projector `P_R = [2]⁻¹(q − Ř)` of the corpus crossing. -/
noncomputable def PR (q : K) : Module.End K (Fin 4 → K) :=
  ri (q + ri q) • (q • (1 : Module.End K (Fin 4 → K)) - Rc q)

/-- Right-line projector of the strand-flipped crossing `P·Ř·P`. -/
noncomputable def PRflip (q : K) : Module.End K (Fin 4 → K) :=
  ri (q + ri q) • (q • (1 : Module.End K (Fin 4 → K)) - swap * Rc q * swap)

/-- The singlet of the corpus crossing, `q·ud − du`. -/
def sing (q : K) : Fin 4 → K := ![0, q, -1, 0]

/-- The singlet of the flipped crossing, `q·du − ud`. -/
def singFlip (q : K) : Fin 4 → K := ![0, -1, q, 0]

local macro "mat4" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_smul, ent_sub, ent_one, Fin.sum_univ_four] <;> (try ring)))

/-! ## 1. Charge conjugation relates the two orders -/

theorem Cc_sq : (Cc : Module.End K (Fin 4 → K)) * Cc = 1 := by
  simp only [Cc]; mat4

/-- **`C·Ř·C = P·Ř·P`.** -/
theorem Cc_Rc_Cc (q : K) : Cc * Rc q * Cc = swap * Rc q * swap := by
  simp only [Cc, Rc, swap]; mat4

/-- The other order's singlet projector is the charge conjugate of this one. -/
theorem PRflip_eq_conj (q : K) : PRflip q = Cc * PR q * Cc := by
  have h1 : (Cc : Module.End K (Fin 4 → K)) * Cc = 1 := Cc_sq
  rw [PRflip, PR, ← Cc_Rc_Cc, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul,
    mul_smul_comm, smul_mul_assoc, mul_one, h1]

/-- The flipped crossing has the flipped singlet as its `−q⁻¹` line. -/
theorem flip_mulVec_singFlip (q : K) (hq : IsUnit q) :
    (swap * Rc q * swap : Module.End K (Fin 4 → K)) (singFlip q) = (-ri q) • singFlip q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i; fin_cases i <;>
    simp [swap, Rc, singFlip, Module.End.mul_apply, kop_apply, Fin.sum_univ_four]
  · linear_combination (-1) * e

/-- **The two orders swap the vev entries.** Corpus order: `ud ↦ q²/(q²+1)`, `du ↦ 1/(q²+1)`;
flipped order: the reverse. -/
theorem PRflip_diag (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ent (PR q) 1 1 = q ^ 2 * ri (q ^ 2 + 1) ∧ ent (PR q) 2 2 = 1 * ri (q ^ 2 + 1) ∧
      ent (PRflip q) 1 1 = 1 * ri (q ^ 2 + 1) ∧ ent (PRflip q) 2 2 = q ^ 2 * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have hi := inv_qTwo hq h2
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [PR, PRflip, Rc, swap, ent_smul, ent_sub, ent_one, ent_mul, ent_kop, Fin.sum_univ_four, hi]
  · ring
  · linear_combination ((ri (q ^ 2 + 1))) * e
  · linear_combination ((ri (q ^ 2 + 1))) * e
  · ring

/-- The swap of entries is `q ↦ q⁻¹`. -/
theorem entry_bar (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ri q ^ 2 * ri (ri q ^ 2 + 1) = 1 * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have h4 : ri (ri q ^ 2 + 1) = q ^ 2 * ri (q ^ 2 + 1) := by
    apply inv_of_mul_eq_one
    · linear_combination ((ri (q ^ 2 + 1))*((ri q)*q + 1)) * e + (1) * e2
  rw [h4]
  · linear_combination ((ri (q ^ 2 + 1))*((ri q)*q + 1)) * e

/-! ## 2. The left-handed vertex does not select an order -/

/-- **The weak insertion `−h·(1 − P_R)` kills the singlet in both orders.** -/
theorem weak_kills_singlet_both (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ((-(q - ri q)) • (1 - PR q)) (sing q) = 0 ∧
      ((-(q - ri q)) • (1 - PRflip q)) (singFlip q) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have hi := inv_qTwo hq h2
  constructor <;> (ext i; fin_cases i <;>
    simp [PR, PRflip, Rc, swap, sing, singFlip, apply_eq_sum, ent_smul, ent_sub, ent_one,
      ent_mul, ent_kop, Fin.sum_univ_four, hi])
  all_goals first
    | linear_combination (norm := ring1) (ri q - q) * ri (q ^ 2 + 1) * e + (ri q - q) * e2
    | linear_combination (norm := ring1) (q - ri q) * ri (q ^ 2 + 1) * e + (q - ri q) * e2
    | skip
  · linear_combination (-q^2*(ri (q ^ 2 + 1)) - (ri (q ^ 2 + 1)) + 1) * e + ((q - 1)*(q + 1)) * e2
  · linear_combination (-q^2*(ri (q ^ 2 + 1)) - (ri (q ^ 2 + 1)) + 1) * e + ((q - 1)*(q + 1)) * e2

/-! ## 3. Pivotal partial traces: the order-free reduction does not use the vacuum -/

/-- Right partial trace with weight `diag(a, b)` on the second (Higgs) strand:
`(id ⊗ tr)((1 ⊗ diag(a, b))·M)`. Index `(i, s) ↦ 2i + s`. -/
def ptrR (M : Module.End K (Fin 4 → K)) (a b : K) : Module.End K (Fin 2 → K) :=
  kop fun i j => a * ent M ⟨2 * i.val, by omega⟩ ⟨2 * j.val, by omega⟩ +
    b * ent M ⟨2 * i.val + 1, by omega⟩ ⟨2 * j.val + 1, by omega⟩

/-- Left partial trace with weight `diag(a, b)` on the first (Higgs) strand. Index
`(s, i) ↦ 2s + i`. -/
def ptrL (M : Module.End K (Fin 4 → K)) (a b : K) : Module.End K (Fin 2 → K) :=
  kop fun i j => a * ent M ⟨i.val, by omega⟩ ⟨j.val, by omega⟩ +
    b * ent M ⟨2 + i.val, by omega⟩ ⟨2 + j.val, by omega⟩

/-- **Matter-left reduction:** `diag(b·q²/(q²+1), a/(q²+1))`. -/
theorem ptrR_PR (q a b : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ptrR (PR q) a b = kop ![![b * q ^ 2 * ri (q ^ 2 + 1), 0], ![0, a * ri (q ^ 2 + 1)]] := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have hi := inv_qTwo hq h2
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [ptrR, PR, Rc, ent_kop, ent_smul, ent_sub, ent_one, hi]
  · ring
  · linear_combination ((ri (q ^ 2 + 1))*a) * e

/-- **The reduction is a scalar (flavour-blind module map) iff `a = q²·b`.** -/
theorem ptrR_scalar_iff (q a b : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ent (ptrR (PR q) a b) 0 0 = ent (ptrR (PR q) a b) 1 1 ↔ a = q ^ 2 * b := by
  rw [ptrR_PR q a b hq h2]
  rw [ent_kop, ent_kop]
  change b * q ^ 2 * ri (q ^ 2 + 1) = a * ri (q ^ 2 + 1) ↔ _
  have e2 := Ring.mul_inverse_cancel _ h2
  constructor
  · intro h; linear_combination (-(q ^ 2 + 1)) * h + (b * q ^ 2 - a) * e2
  · intro h; rw [h]; ring

/-- **With the bare pivot `K = diag(q, q⁻¹)` the matter-left reduction is `[2]⁻¹·1`.** -/
theorem ptrR_PR_K (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ptrR (PR q) q (ri q) = ri (q + ri q) • (1 : Module.End K (Fin 2 → K)) := by
  rw [ptrR_PR q q (ri q) hq h2, inv_qTwo hq h2]
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [ent_kop, ent_smul, ent_one]
  · linear_combination (q*(ri (q ^ 2 + 1))) * e

/-- **Higgs-left: the left trace with `K⁻¹ = diag(q⁻¹, q)` on the Higgs strand is `[2]⁻¹·1`.**
In this order the corpus crossing acts on Higgs ⊗ matter, so its projector is `PR q`. -/
theorem ptrL_PR_Kinv (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ptrL (PR q) (ri q) q = ri (q + ri q) • (1 : Module.End K (Fin 2 → K)) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have hi := inv_qTwo hq h2
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [ptrL, PR, Rc, ent_kop, ent_smul, ent_sub, ent_one, hi]
  all_goals first
    | linear_combination (norm := ring1) (ri q - q) * ri (q ^ 2 + 1) * e + (ri q - q) * e2
    | linear_combination (norm := ring1) (q - ri q) * ri (q ^ 2 + 1) * e + (q - ri q) * e2
    | linear_combination (norm := ring1) ri (q ^ 2 + 1) * e + e2
    | linear_combination (norm := ring1) (-ri (q ^ 2 + 1)) * e - e2
    | skip
  · linear_combination (q*(ri (q ^ 2 + 1))) * e
  · linear_combination (q*(ri (q ^ 2 + 1))) * e

/-- **The vacuum breaks the balance.** Restricting the right reduction to the vev slot with the
owner-ruled weight `1` (`tr e_H = 1`) returns the plain entries: `Φ` (vev `d`) gives the matter
`u` slot `q²/(q²+1)`, `Φ̃` (vev `u`) gives the matter `d` slot `1/(q²+1)`; they differ unless
`q² = 1`. -/
theorem vev_restricted_entries (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ent (ptrR (PR q) 0 1) 0 0 = q ^ 2 * ri (q ^ 2 + 1) ∧ ent (ptrR (PR q) 1 0) 1 1 = 1 * ri (q ^ 2 + 1) := by
  rw [ptrR_PR q 0 1 hq h2, ptrR_PR q 1 0 hq h2]
  simp [ent_kop]

/-! ## 4. The split under each strength rule -/

/-- The split `(y_d² − y_e²)·c_Φ̃ + (y_ν² − y_u²)·c_Φ` (#8676 / #8694). -/
def split (yu yd yn ye cPhi cConj : K) : K :=
  yd ^ 2 * cConj + yn ^ 2 * cPhi - yu ^ 2 * cPhi - ye ^ 2 * cConj

/-- Matter-left weights `(c_Φ, c_Φ̃) = (q²/(q²+1), 1/(q²+1))`. -/
noncomputable def splitML (q yu yd yn ye : K) : K :=
  split yu yd yn ye (q ^ 2 * ri (q ^ 2 + 1)) (1 * ri (q ^ 2 + 1))

/-- Higgs-left weights `(c_Φ, c_Φ̃) = (1/(q²+1), q²/(q²+1))`. -/
noncomputable def splitHL (q yu yd yn ye : K) : K :=
  split yu yd yn ye (1 * ri (q ^ 2 + 1)) (q ^ 2 * ri (q ^ 2 + 1))

/-- **Flavour-blind strengths give `0`, in either order.** Strengths depending only on the
doublet slot (`y_u = y_ν = a`, `y_d = y_e = b`) cover every rule through the generation label,
the channel quantum dimension or the common `tr e_H = 1` normalisation (`a = b`). -/
theorem split_flavourBlind (a b cPhi cConj : K) : split a b a b cPhi cConj = 0 := by
  unfold split; ring

/-- **Type-only strengths:** `(y_q² − y_ℓ²)(c_Φ̃ − c_Φ)`. -/
theorem split_typeOnly (yq yl cPhi cConj : K) :
    split yq yq yl yl cPhi cConj = (yq ^ 2 - yl ^ 2) * (cConj - cPhi) := by
  unfold split; ring

theorem split_typeOnly_matterLeft (q yq yl : K) :
    splitML q yq yq yl yl = -((yq ^ 2 - yl ^ 2) * ((q ^ 2 - 1) * ri (q ^ 2 + 1))) := by
  unfold splitML split; ring

/-- **The type-only split is odd under the order swap.** -/
theorem split_typeOnly_order_sum (q yq yl : K) :
    splitML q yq yq yl yl + splitHL q yq yq yl yl = 0 := by
  unfold splitML splitHL split; ring

/-- **Order-free (balanced) weights:** `(y_d² − y_e² + y_ν² − y_u²)·κ`. -/
theorem split_balanced (yu yd yn ye κ : K) :
    split yu yd yn ye κ κ = (yd ^ 2 - ye ^ 2 + yn ^ 2 - yu ^ 2) * κ := by
  unfold split; ring

theorem split_balanced_typeOnly (yq yl κ : K) : split yq yq yl yl κ κ = 0 := by
  unfold split; ring

/-- **Matter-left minus Higgs-left.** -/
theorem split_order_difference (q yu yd yn ye : K) :
    splitML q yu yd yn ye - splitHL q yu yd yn ye =
      (yd ^ 2 - ye ^ 2 - yn ^ 2 + yu ^ 2) * ((1 - q ^ 2) * ri (q ^ 2 + 1)) := by
  unfold splitML splitHL split; ring

/-- At `q = 1` the two orders agree (both weights `½`). -/
theorem split_order_agree_at_one (yu yd yn ye : K) :
    splitML 1 yu yd yn ye = splitHL 1 yu yd yn ye := by
  unfold splitML splitHL split; ring

end QOU.QuarkState.YukawaStrandOrder
