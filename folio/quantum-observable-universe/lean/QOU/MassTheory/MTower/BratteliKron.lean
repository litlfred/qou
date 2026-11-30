import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import MathlibExt.Electrical.StarMesh

/-!
# F8: the Bratteli conditional expectation is a Kron (star–mesh) reduction

Front F8 (epic `qou-mfx2`), owner 2026-11-30: *"Define conductance on the Bratteli tower from the
Markov walk and check that 1/R_k equals the Kron energy ratio, in Lean if cheap."*  Owner card
"Chain + C1 Lean (Recommended)".

Setting (probe `f8_tower_network_probe.py`). Per-minimal-idempotent Ocneanu weights `w λ`; the
walk `p(μ → λ) = w λ / w μ`; trace compatibility `w μ = Σ_{λ > μ} w λ` (Kirchhoff current
conservation). For `y = E_k x` with diagonal Gelfand–Tsetlin blocks `a λ` at the star centre `μ`,
the conditional expectation is the weighted mean `Σ w λ a λ / W`, and Pythagoras
`‖y‖² = ‖E y‖² + ‖y − E y‖²` has defect

  `Σ w λ a λ² − W · mean² = (1/W) Σ_{λ<λ'} w λ w λ' (a λ − a λ')²`,

the Dirichlet energy of the star–mesh network obtained by eliminating `μ`, whose mesh
conductances are `w λ w λ' / W` (`MathlibExt.Electrical.starMesh` with no prior leaf–leaf edge).
Hence `1 − 1/R_k = (E_Kron + E_off)/‖y‖²`, with `E_off` the off-diagonal GT leakage.

* `star_double_sum`: the identity above, division-free, over any commutative ring.
* `star_defect_eq_mesh`: the same with the mean, over a field.
* `mesh_eq_starMesh`: the mesh conductance is the corpus `starMesh` entry.
* `slot3_defect`: the 3-strand nucleon slot `k = 3` (`(2) → (3),(2,1)`; `(1,1) → (2,1)`):
  `N₃ − N₂ = (w₃ w₂₁ / w₂)(a − B₁₁)² + w₂₁ (B₁₂² + B₂₁²)`.
* `bond_defect`: one rung (T2): `w₂ l₊² + w₁₁ l₋² − (w₂ l₊ + w₁₁ l₋)² = w₂ w₁₁ (l₊ − l₋)²`
  when `w₂ + w₁₁ = 1`.
* `unknot_dtn`: T1, the grounded unknot ladder (series 1, shunt `q + q⁻¹ − 2`) has Möbius
  fixed point `G = 1 − q⁻¹`.
-/

namespace QOU.MTower.F8

open Finset

section Ring
variable {R : Type*} [CommRing R] {ι : Type*}

/-- Star variance = mesh energy (division-free form). -/
theorem star_double_sum (s : Finset ι) (w a : ι → R) :
    ∑ i ∈ s, ∑ j ∈ s, w i * w j * (a i - a j) ^ 2 =
      2 * ((∑ i ∈ s, w i) * (∑ i ∈ s, w i * a i ^ 2) - (∑ i ∈ s, w i * a i) ^ 2) := by
  have h : ∀ i j, w i * w j * (a i - a j) ^ 2 =
      w j * (w i * a i ^ 2) + w i * (w j * a j ^ 2) - 2 * ((w i * a i) * (w j * a j)) := by
    intro i j; ring
  simp_rw [h, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul,
    ← Finset.mul_sum]
  ring

end Ring

section Field
variable {K : Type*} [Field K] {ι : Type*}

/-- Pythagoras defect of the weighted mean (the conditional expectation onto the star centre)
equals the Kron mesh energy with conductances `w i * w j / W`. -/
theorem star_defect_eq_mesh (s : Finset ι) (w a : ι → K) (hW : ∑ i ∈ s, w i ≠ 0)
    (h2 : (2 : K) ≠ 0) :
    ∑ i ∈ s, w i * a i ^ 2 - (∑ i ∈ s, w i) * ((∑ i ∈ s, w i * a i) / ∑ i ∈ s, w i) ^ 2 =
      (∑ i ∈ s, ∑ j ∈ s, w i * w j / (∑ i ∈ s, w i) * (a i - a j) ^ 2) / 2 := by
  have key := star_double_sum s w a
  have e : ∑ i ∈ s, ∑ j ∈ s, w i * w j / (∑ i ∈ s, w i) * (a i - a j) ^ 2 =
      (∑ i ∈ s, ∑ j ∈ s, w i * w j * (a i - a j) ^ 2) / ∑ i ∈ s, w i := by
    rw [Finset.sum_div]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_div]; refine Finset.sum_congr rfl fun j _ => ?_
    ring
  rw [e, key]
  field_simp

/-- The Kron mesh conductance between two leaves of a star with no prior leaf–leaf edge is the
corpus `starMesh` entry `c a u · c u b · d⁻¹`. -/
theorem mesh_eq_starMesh {V : Type*} [Fintype V] [DecidableEq V] (c : V → V → K) (u a b : V) (W : K) (hab : c a b = 0) :
    MathlibExt.Electrical.starMesh c u W⁻¹ a b = c a u * c u b / W := by
  simp [MathlibExt.Electrical.starMesh, hab, div_eq_mul_inv]

/-- The `k = 3` nucleon slot: `(2) ⊂ (3), (2,1)` and `(1,1) ⊂ (2,1)`, with `w₂ = w₃ + w₂₁`,
`w₁₁ = w₂₁` (trace compatibility). The Pythagoras defect is the Kron mesh energy across
`(3) ~ (2,1)` through `(2)` plus the off-diagonal GT leakage `w₂₁ (B₁₂² + B₂₁²)`. -/
theorem slot3_defect (w3 w21 a b11 b12 b21 b22 : K) (h2 : w3 + w21 ≠ 0) :
    (w3 * a ^ 2 + w21 * (b11 ^ 2 + b12 ^ 2 + b21 ^ 2 + b22 ^ 2)) -
      ((w3 + w21) * ((w3 * a + w21 * b11) / (w3 + w21)) ^ 2 + w21 * (w21 * b22 / w21) ^ 2) =
      w3 * w21 / (w3 + w21) * (a - b11) ^ 2 + w21 * (b12 ^ 2 + b21 ^ 2) := by
  field_simp
  ring

/-- T2, one rung: the bond's Pythagoras defect is the mesh conductance `w₂ w₁₁` between the two
eigen-colours times the squared spectral gap. -/
theorem bond_defect (w2 w11 lp lm : K) (hw : w2 + w11 = 1) :
    w2 * lp ^ 2 + w11 * lm ^ 2 - (w2 * lp + w11 * lm) ^ 2 = w2 * w11 * (lp - lm) ^ 2 := by
  have : w11 = 1 - w2 := by rw [← hw]; ring
  subst this
  ring

/-- T1: the grounded unknot ladder (unit series conductance, shunt `q + q⁻¹ − 2`) has Kron
(Dirichlet-to-Neumann) fixed point `G = 1 − q⁻¹ = 1 − λ_min`. -/
theorem unknot_dtn (q : K) (hq : q ≠ 0) :
    (1 - q⁻¹) = ((q + q⁻¹ - 2) + (1 - q⁻¹)) / (1 + (q + q⁻¹ - 2) + (1 - q⁻¹)) := by
  have : 1 + (q + q⁻¹ - 2) + (1 - q⁻¹) = q := by ring
  rw [this]
  field_simp
  ring

/-- The `k = 3` leakage is a commutator norm: with `s₀ = diag(q, −q⁻¹)` (GT basis) and
`B = ρ_(2,1)(y)`, `‖[B, s₀]‖²_HS = (q + q⁻¹)² (B₁₂² + B₂₁²)`, so
`E_off = w₂₁ (B₁₂² + B₂₁²) = w₂₁ ‖[B, s₀]‖² / [2]²`: the leakage measures how far the nucleon fails
to commute with the `H₂` centre inside the `(2,1)` block. Entries of `[B, s₀]`, row-major:
`0, B₁₂(−q⁻¹ − q), B₂₁(q + q⁻¹), 0`. -/
theorem leak_commutator (q b11 b12 b21 b22 : K) :
    let c11 := b11 * q - q * b11
    let c12 := b12 * (-q⁻¹) - q * b12
    let c21 := b21 * q - (-q⁻¹) * b21
    let c22 := b22 * (-q⁻¹) - (-q⁻¹) * b22
    c11 ^ 2 + c12 ^ 2 + c21 ^ 2 + c22 ^ 2 = (q + q⁻¹) ^ 2 * (b12 ^ 2 + b21 ^ 2) := by
  intro c11 c12 c21 c22
  simp only [c11, c12, c21, c22]
  ring

/-- T3, rank-one chain transfer: if appending one period (nucleon + bond) multiplies the pairing
fidelity by the scalar `t` (F3e piece locality, `N_mul_across` / `Z_eq`), then
`Z_A = Z₀ tᴬ`; the per-period free energy is `ln t` at every `A`, with no eigenvalue problem. -/
theorem chain_rank_one (Z : ℕ → K) (t : K) (h : ∀ A, Z (A + 1) = Z A * t) (A : ℕ) :
    Z A = Z 0 * t ^ A := by
  induction A with
  | zero => simp
  | succ A ih => rw [h, ih, pow_succ, mul_assoc]

end Field

end QOU.MTower.F8
