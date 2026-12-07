import QOU.Observations.ConnectorVol41Chain
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.Perm.Fin

/-!
# `B₃` parity and connector traces (statements only)

Owner ruling #10757 (relayed by the M_tower lead). No physics claim is made here.

**Parity.** `perm : B3 →* Perm (Fin 3)`, `σ₀ ↦ (0 1)`, `σ₁ ↦ (1 2)`. The closure of `β` has one component per cycle
of `perm β` (fixed points included). On `S₃`: `perm β` is odd ⇔ its cycle type is `{2}` (a transposition) ⇔ the
closure has exactly two components (`odd_iff_cycleType`, `odd_iff_two_components`).

**Connector traces.** With `ρ : B3 →* SL(2, ℤ)` (`σ₀ ↦ [[1,1],[0,1]]`, `σ₁ ↦ [[1,0],[-1,1]]`, corpus
`ConnectorVol41Chain.ρ`) and `e = σ₀σ₁σ₀`, the connector trace `tr ρ(β e⁻¹)` is
* `3` for `μ = σ₀⁴σ₁⁻¹`, `5` for `K₅ = σ₀⁶σ₁⁻¹`, `2` for `K₇ = σ₀⁵σ₁σ₀` (the corpus representatives,
  `tau-candidates-braid-closure-figure.md`), `−2` for `T(3,4) = (σ₀σ₁)⁴`;
* NOT invariant under conjugating `β` alone: `tr ρ(σ₁ μ σ₁⁻¹ · e⁻¹) = 11 ≠ 3`;
* invariant under simultaneous conjugation of `β` and `e`, and under conjugating `β` alone by `Δ₃ = σ₀σ₁σ₀ = e`.
-/

namespace QOU.Observations.ConnectorParityTraces

open QOU.Observations.ConnectorVol41Chain Matrix Equiv

/-! ### Parity -/

theorem perm_rel : ∀ r ∈ braidRel,
    FreeGroup.lift (fun g => match g with | Gen.s0 => swap (0 : Fin 3) 1 | Gen.s1 => swap (1 : Fin 3) 2) r = 1 := by
  intro r hr
  simp only [braidRel, Set.mem_singleton_iff] at hr
  subst hr
  simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
  decide

/-- The underlying permutation of a three-strand braid. -/
def perm : B3 →* Perm (Fin 3) := PresentedGroup.toGroup perm_rel

@[simp] theorem perm_σ0 : perm σ0 = swap 0 1 := PresentedGroup.toGroup.of perm_rel
@[simp] theorem perm_σ1 : perm σ1 = swap 1 2 := PresentedGroup.toGroup.of perm_rel

/-- Number of closure components of a braid with permutation `p`: the cycles of `p`, fixed points included. -/
def components (p : Perm (Fin 3)) : ℕ := p.cycleType.card + (3 - p.support.card)

/-- On `S₃`, odd ⇔ cycle type `{2}`. -/
theorem odd_iff_cycleType (p : Perm (Fin 3)) : Perm.sign p = -1 ↔ p.cycleType = {2} := by
  revert p; decide

/-- On `S₃`, odd ⇔ exactly two closure components. -/
theorem odd_iff_two_components (p : Perm (Fin 3)) : Perm.sign p = -1 ↔ components p = 2 := by
  revert p; decide

/-- For braids: `π(β) ∈ S₃ ∖ A₃` ⇔ the closure of `β` has exactly two components. -/
theorem braid_odd_iff_two_components (β : B3) : Perm.sign (perm β) = -1 ↔ components (perm β) = 2 :=
  odd_iff_two_components _

/-! ### Connector traces -/

/-- `K₅ = σ₀⁶σ₁⁻¹` (corpus representative). -/
def K5 : B3 := σ0 ^ 6 * σ1⁻¹
/-- `K₇ = σ₀⁵σ₁σ₀` (corpus representative of the class of `σ₀⁶σ₁`). -/
def K7 : B3 := σ0 ^ 5 * σ1 * σ0
/-- `T(3,4) = (σ₀σ₁)⁴`. -/
def T34 : B3 := (σ0 * σ1) ^ 4

/-- The connector trace `tr ρ(β e⁻¹)`. -/
def connTr (β : B3) : ℤ := trace (ρ (β * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ)

theorem ρ_e_inv : (ρ e⁻¹ : Matrix (Fin 2) (Fin 2) ℤ) = !![0, -1; 1, 0] := by
  rw [map_inv, SpecialLinearGroup.coe_inv, coe_ρ_e]
  simp [adjugate_fin_two_of]

theorem connTr_eq (β : B3) :
    connTr β = trace ((ρ β : Matrix (Fin 2) (Fin 2) ℤ) * !![0, -1; 1, 0]) := by
  rw [connTr, map_mul, SpecialLinearGroup.coe_mul, ρ_e_inv]

theorem connTr_μ : connTr μ = 3 := by
  rw [connTr_eq, coe_ρ_μ]; simp [trace_fin_two_of]

theorem connTr_K5 : connTr K5 = 5 := by
  have : (ρ K5 : Matrix (Fin 2) (Fin 2) ℤ) = !![7, 6; 1, 1] := by
    have h : ρ K5 = R ^ 6 * Li⁻¹ := by simp [K5]
    rw [h]; sl2_compute
  rw [connTr_eq, this]; simp [trace_fin_two_of]

theorem connTr_K7 : connTr K7 = 2 := by
  have : (ρ K7 : Matrix (Fin 2) (Fin 2) ℤ) = !![-4, 1; -1, 0] := by
    have h : ρ K7 = R ^ 5 * Li * R := by simp [K7]
    rw [h]; sl2_compute
  rw [connTr_eq, this]; simp [trace_fin_two_of]

theorem connTr_T34 : connTr T34 = -2 := by
  have : (ρ T34 : Matrix (Fin 2) (Fin 2) ℤ) = !![0, -1; 1, -1] := by
    have h : ρ T34 = (R * Li) ^ 4 := by simp [T34]
    rw [h]; sl2_compute
  rw [connTr_eq, this]; simp [trace_fin_two_of]

/-- **Counterexample**: conjugating `β` alone changes the connector trace. -/
theorem connTr_conj_σ1_μ : connTr (σ1 * μ * σ1⁻¹) = 11 := by
  have : (ρ (σ1 * μ * σ1⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![9, 4; -7, -3] := by
    have h : ρ (σ1 * μ * σ1⁻¹) = Li * (R ^ 4 * Li⁻¹) * Li⁻¹ := by simp [μ]
    rw [h]; sl2_compute
  rw [connTr_eq, this]; simp [trace_fin_two_of]

theorem connTr_not_conj_invariant : connTr (σ1 * μ * σ1⁻¹) ≠ connTr μ := by
  rw [connTr_conj_σ1_μ, connTr_μ]; decide

/-- Invariance under simultaneous conjugation of `β` and `e`. -/
theorem trace_simultaneous_conj (g β : B3) :
    trace (ρ ((g * β * g⁻¹) * (g * e * g⁻¹)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = connTr β := by
  have : (g * β * g⁻¹) * (g * e * g⁻¹)⁻¹ = g * (β * e⁻¹) * g⁻¹ := by group
  rw [this, connTr, map_mul, map_mul, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_mul,
    trace_mul_comm, ← Matrix.mul_assoc, ← SpecialLinearGroup.coe_mul, ← map_mul, inv_mul_cancel, map_one,
    SpecialLinearGroup.coe_one, Matrix.one_mul]

/-- `Δ₃ = σ₀σ₁σ₀` is `e`; conjugating `β` alone by `Δ₃` preserves the connector trace. -/
theorem connTr_conj_Δ (β : B3) : connTr (e * β * e⁻¹) = connTr β := by
  have h1 : e * β * e⁻¹ * e⁻¹ = e * (β * e⁻¹) * e⁻¹ := by group
  rw [connTr, h1, map_mul, map_mul, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_mul,
    trace_mul_comm, ← Matrix.mul_assoc, ← SpecialLinearGroup.coe_mul, ← map_mul, inv_mul_cancel, map_one,
    SpecialLinearGroup.coe_one, Matrix.one_mul, connTr]

end QOU.Observations.ConnectorParityTraces
