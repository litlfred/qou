import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import QOU.Observations.TwistedCellDirac
import Mathlib.Algebra.BigOperators.GroupWithZero.Action

/-!
# QOU.Observations.DiracCoulombReduction — the Dirac operator with a mass and a potential,
reduced to the large component

Ring-first, no measured value.  `R` is a commutative ring of scalars and `A` an `R`-algebra of
operators.  The twisted Dirac operator with the time component and the mass is the pair of
equations for the large component `φ` and the small component `χ`,

  `(V + M) φ + T χ = E φ`,   `T φ + (V − M) χ = E χ`,

where `M ∈ R` is the rest energy, `V ∈ A` the scalar potential `A₀`, `T ∈ A` the kinetic
(Clifford) part and `E = M + ε`.  This is `γ⁰ = diag(1, −1)` written out on the two components,
so no matrix is used.

1. `large_component_equation` (Pauli elimination): if `K = (2M + ε) − V` is invertible, then
   `χ = K⁻¹ T φ` and `(ε − V) φ = T K⁻¹ T φ`.
2. `resolvent_two_terms`: with `u` an inverse of `2M`, exactly
   `T K⁻¹ T = u T² − u² T (ε − V) T + u² T (ε − V)² K⁻¹ T`.
   The first term is the Pauli kinetic term; the second carries the order-`1/c²` corrections;
   the third is the explicit remainder.
3. `clifford_sandwich`: for Clifford `σ_a` commuting with momenta and potential, with
   `[p_a, W] = d_a`, `(σ·p) W (σ·p) = Σ p_a W p_a + Σ_{a<b} σ_a σ_b (d_a p_b − d_b p_a)`:
   the second sum is the spin-orbit term.
4. `darwin_split`: with `[p_a, d_a] = e_a` and `2h = 1`,
   `p_a W p_a = h (p_a² W + W p_a²) − h e_a`: the last term is the Darwin term.
-/

namespace QOU.Observations.DiracCoulombReduction

open Finset

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Pauli elimination of the small component.** -/
theorem large_component_equation (M ε : R) (V T φ χ Kinv : A)
    (h1 : (V + M • 1) * φ + T * χ = (M + ε) • φ)
    (h2 : T * φ + (V - M • 1) * χ = (M + ε) • χ)
    (hK : Kinv * ((2 * M + ε) • 1 - V) = 1) :
    χ = Kinv * T * φ ∧ (ε • 1 - V) * φ = T * (Kinv * T * φ) := by
  have hχ : ((2 * M + ε) • 1 - V) * χ = T * φ := by
    have : ((2 * M + ε) • (1 : A) - V) * χ = (M + ε) • χ - (V - M • 1) * χ := by
      simp only [sub_mul, smul_mul_assoc, one_mul]
      rw [show (2 * M + ε) = (M + ε) + M by ring, add_smul]; abel
    rw [this, ← h2]; abel
  have hc : χ = Kinv * T * φ := by
    rw [mul_assoc, ← hχ, ← mul_assoc, hK, one_mul]
  refine ⟨hc, ?_⟩
  rw [show T * (Kinv * T * φ) = T * χ by rw [hc]]
  have : (ε • (1 : A) - V) * φ = (M + ε) • φ - (V + M • 1) * φ := by
    simp only [sub_mul, add_mul, add_smul, smul_mul_assoc, one_mul]; module
  rw [this, ← h1]; abel

/-- **The resolvent, expanded twice, with exact remainder.**  If `u (2M) = 1` and `Kinv` is a
right inverse of `K = (2M + ε) − V`, then
`T K⁻¹ T = u T² − u² T (ε − V) T + u² T (ε − V)² K⁻¹ T`. -/
theorem resolvent_two_terms (M ε u : R) (V T Kinv : A) (hu : u * (2 * M) = 1)
    (hK : ((2 * M + ε) • 1 - V) * Kinv = 1) :
    T * Kinv * T = u • (T * T) - (u * u) • (T * (ε • 1 - V) * T)
      + (u * u) • (T * ((ε • 1 - V) * (ε • 1 - V)) * Kinv * T) := by
  set W : A := ε • 1 - V with hW
  have hK' : (2 * M) • Kinv + W * Kinv = 1 := by
    rw [← hK, hW]; simp only [add_smul, sub_mul, add_mul, smul_mul_assoc, one_mul]; abel
  -- `Kinv = u − u W Kinv`
  have h1 : Kinv = u • (1 : A) - u • (W * Kinv) := by
    have := congrArg (fun z => u • z) hK'
    simp only [smul_add, smul_smul, hu, one_smul] at this
    rw [← this]; abel
  have h2 : Kinv = u • (1 : A) - (u * u) • W + (u * u) • (W * W * Kinv) := by
    conv_lhs => rw [h1]
    conv_lhs => rw [h1]
    simp only [mul_sub, mul_smul_comm, mul_one, smul_sub, smul_smul, ← mul_assoc]
    abel
  conv_lhs => rw [h2]
  simp only [mul_add, mul_sub, add_mul, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one,
    ← mul_assoc]

/-- **Statement of `prop:dirac-coulomb-large-component`.**  Pauli elimination and the twice
expanded resolvent with exact remainder, for a two-sided inverse `K⁻¹` of `K = (2M + ε) − V`
and an inverse `u` of `2M`. -/
theorem large_component_statement (M ε u : R) (V T φ χ Kinv : A)
    (h1 : (V + M • 1) * φ + T * χ = (M + ε) • φ)
    (h2 : T * φ + (V - M • 1) * χ = (M + ε) • χ)
    (hKl : Kinv * ((2 * M + ε) • 1 - V) = 1) (hKr : ((2 * M + ε) • 1 - V) * Kinv = 1)
    (hu : u * (2 * M) = 1) :
    χ = Kinv * T * φ ∧ (ε • 1 - V) * φ = T * (Kinv * T * φ)
      ∧ T * Kinv * T = u • (T * T) - (u * u) • (T * (ε • 1 - V) * T)
          + (u * u) • (T * ((ε • 1 - V) * (ε • 1 - V)) * Kinv * T) :=
  ⟨(large_component_equation M ε V T φ χ Kinv h1 h2 hKl).1,
    (large_component_equation M ε V T φ χ Kinv h1 h2 hKl).2,
    resolvent_two_terms M ε u V T Kinv hu hKr⟩

section Clifford

variable (σ p : Fin 3 → A) (W : A) (d : Fin 3 → A)

/-- **The Clifford sandwich: spin-orbit.** -/
theorem clifford_sandwich (hσ : ∀ a, σ a * σ a = 1)
    (hanti : ∀ a b, a ≠ b → σ a * σ b = -(σ b * σ a))
    (hσp : ∀ a b, σ a * p b = p b * σ a) (hσW : ∀ a, σ a * W = W * σ a)
    (hpp : ∀ a b, p a * p b = p b * p a) (hd : ∀ a, p a * W - W * p a = d a) :
    (∑ a, σ a * p a) * W * (∑ a, σ a * p a)
      = ∑ a, p a * W * p a
        + (σ 0 * σ 1 * (d 0 * p 1 - d 1 * p 0) + σ 0 * σ 2 * (d 0 * p 2 - d 2 * p 0)
          + σ 1 * σ 2 * (d 1 * p 2 - d 2 * p 1)) := by
  have hterm : ∀ a b, σ a * p a * W * (σ b * p b) = σ a * σ b * (p a * W * p b) := by
    intro a b
    rw [show σ a * p a * W * (σ b * p b) = σ a * (p a * (W * σ b)) * p b by noncomm_ring,
      ← hσW b, show p a * (σ b * W) = (p a * σ b) * W by noncomm_ring, ← hσp b a]
    noncomm_ring
  have hpair : ∀ a b, p a * W * p b - p b * W * p a = d a * p b - d b * p a := by
    intro a b
    rw [← hd a, ← hd b]
    rw [show (p a * W - W * p a) * p b - (p b * W - W * p b) * p a
        = p a * W * p b - p b * W * p a - W * (p a * p b) + W * (p b * p a) by noncomm_ring,
      hpp a b]
    abel
  simp only [Fin.sum_univ_three, add_mul, mul_add, hterm, hσ, one_mul]
  rw [hanti 1 0 (by decide), hanti 2 0 (by decide), hanti 2 1 (by decide), ← hpair 0 1,
    ← hpair 0 2, ← hpair 1 2]
  noncomm_ring

end Clifford

/-- **The Darwin split.**  With `[p, W] = d`, `[p, d] = e` and `2h = 1`,
`p W p = h (p² W + W p²) − h e`. -/
theorem darwin_split (h : R) (hh : 2 * h = 1) (p W d e : A) (hd : p * W - W * p = d)
    (he : p * d - d * p = e) :
    p * W * p = h • (p * p * W + W * (p * p)) - h • e := by
  have key : p * p * W + W * (p * p) = (2 : R) • (p * W * p) + e := by
    rw [← he, ← hd]; rw [two_smul]; noncomm_ring
  rw [key, smul_add, smul_smul, mul_comm h 2, hh, one_smul]; abel

/-- **The Darwin split, doubled** (no half needed): `2 (p W p) = p² W + W p² − e`. -/
theorem darwin_double (p W d e : A) (hd : p * W - W * p = d) (he : p * d - d * p = e) :
    (2 : R) • (p * W * p) = p * p * W + W * (p * p) - e := by
  rw [← he, ← hd, two_smul]; noncomm_ring

section FirstOrder

variable (σ p d e : Fin 3 → A) (V : A)

/-- `P² = Σ p_a²`. -/
def psq : A := ∑ a, p a * p a

/-- `σ · p`. -/
def sdot : A := ∑ a, σ a * p a

/-- The spin-orbit operator `Σ_{a<b} σ_a σ_b (d_a p_b − d_b p_a)`. -/
def spinOrbit : A :=
  σ 0 * σ 1 * (d 0 * p 1 - d 1 * p 0) + σ 0 * σ 2 * (d 0 * p 2 - d 2 * p 0)
    + σ 1 * σ 2 * (d 1 * p 2 - d 2 * p 1)

/-- **The order-`1/c²` Hamiltonian of the Dirac–Coulomb problem.**  Let `σ_a` be Clifford
generators commuting with the momenta `p_a` and the potential `V`, the momenta commute, and
`[p_a, V] = d_a`, `[p_a, d_a] = e_a`.  Let `j, k ∈ R` with `k² = 0` (the first-order
truncation), and suppose the large component `φ` satisfies the reduced equation
`ε φ = (V + j P²) φ − 2k (σ·p)(ε − V)(σ·p) φ`.  Then `ψ = (1 + k P²) φ` satisfies
`ε ψ = H ψ` with
`H = V + j P² − 2kj P⁴ − k Σ_a e_a + 2k Σ_{a<b} σ_a σ_b (d_a p_b − d_b p_a)`:
kinetic, mass-velocity, Darwin and spin-orbit terms. -/
theorem first_order_hamiltonian (hσ : ∀ a, σ a * σ a = 1)
    (hanti : ∀ a b, a ≠ b → σ a * σ b = -(σ b * σ a))
    (hσp : ∀ a b, σ a * p b = p b * σ a) (hσV : ∀ a, σ a * V = V * σ a)
    (hpp : ∀ a b, p a * p b = p b * p a) (hd : ∀ a, p a * V - V * p a = d a)
    (he : ∀ a, p a * d a - d a * p a = e a)
    (j k ε : R) (hk : k * k = 0) (φ : A)
    (hφ : ε • φ = (V + j • psq p) * φ
      - (2 * k) • (sdot σ p * (ε • 1 - V) * sdot σ p * φ)) :
    ε • ((1 + k • psq p) * φ)
      = (V + j • psq p - (2 * k * j) • (psq p * psq p) - k • (∑ a, e a)
          + (2 * k) • spinOrbit σ p d) * ((1 + k • psq p) * φ) := by
  -- `(σ·p)² = P²`
  have hSS : sdot σ p * sdot σ p = psq p := by
    have := QOU.Observations.TwistedCellDirac.dirac_sq_clifford σ p hσ hanti hσp
    rw [sdot, psq, this, hpp 1 0, hpp 2 0, hpp 2 1]; simp
  -- `(σ·p) V (σ·p) = Σ p_a V p_a + SO`, and `2 Σ p_a V p_a = P² V + V P² − Σ e`
  have hSVS : sdot σ p * V * sdot σ p = (∑ a, p a * V * p a) + spinOrbit σ p d :=
    clifford_sandwich σ p V d hσ hanti hσp hσV hpp hd
  have hD : (2 : R) • (∑ a, p a * V * p a) = psq p * V + V * psq p - ∑ a, e a := by
    rw [Finset.smul_sum, Finset.sum_congr rfl
      (fun a _ => darwin_double (R := R) (p a) V (d a) (e a) (hd a) (he a))]
    simp only [psq, Fin.sum_univ_three]
    noncomm_ring
  -- the middle factor
  have hmid : sdot σ p * (ε • 1 - V) * sdot σ p = ε • psq p - sdot σ p * V * sdot σ p := by
    rw [← hSS]; simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one]
  -- energy-independent form
  have h1 : ε • φ = (V + j • psq p - (2 * k) • (psq p * (V + j • psq p))
      + (2 * k) • (sdot σ p * V * sdot σ p)) * φ := by
    have hP : (2 * k) • (ε • (psq p * φ)) = (2 * k) • (psq p * ((V + j • psq p) * φ)) := by
      rw [← mul_smul_comm, hφ]
      simp only [mul_sub, smul_sub, mul_smul_comm, smul_smul,
        show 2 * k * (2 * k) = 0 by linear_combination 4 * hk, zero_smul, sub_zero]
    conv_lhs => rw [hφ]
    rw [hmid]
    simp only [sub_mul, smul_sub, mul_assoc, smul_mul_assoc, add_mul]
    rw [hP]
    simp only [mul_assoc, smul_mul_assoc, add_mul, mul_add]
    abel
  rw [← mul_smul_comm, h1, hSVS]
  have hD' : (2 * k) • (∑ a, p a * V * p a)
      = k • (psq p * V + V * psq p - ∑ a, e a) := by
    rw [mul_comm, ← smul_smul, hD]
  simp only [mul_add, smul_add, hD']
  simp only [add_mul, mul_add, sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc,
    mul_smul_comm, smul_smul, smul_sub, smul_add, ← mul_assoc]
  match_scalars <;> ring_nf <;> simp [sq, hk] <;> ring_nf

end FirstOrder

end QOU.Observations.DiracCoulombReduction
