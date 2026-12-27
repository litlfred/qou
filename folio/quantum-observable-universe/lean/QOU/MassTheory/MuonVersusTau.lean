/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.MassTheory.MuonMultipletDressing
import QOU.Observations.TauConnectorMonodromy

/-!
# What separates the muon from the tau in the volume law

The lepton words are `lep g = σ₀^(2g) σ₁⁻¹`, with the muon at `g = 2` and the tau at `g = 3`. The connector to the electron is `lep g · e⁻¹`.

* `connector_conj_inv_iff`: the connector is conjugate to its own inverse exactly for `g = 2`.
* `connector_conj_vertex_iff`: it is conjugate to the single vertex `V = σ₀σ₁⁻¹` exactly for `g = 2`.
* `dressing_le`: no dressing of a singlet, with or without relations, counts more than the free one.
* `heavier_not_from_dressing`: so if the muon is freely dressed and both particles have the same unit, relations in the dressing of the tau only make it lighter.

No measured value enters.
-/

namespace QOU.MassTheory.MuonVersusTau

open QOU.Observations.ConnectorVol41Chain QOU.Observations.TauConnectorMonodromy

section Braid

/-- Every generator has exponent one. -/
theorem exp_rel : ∀ r ∈ braidRel, FreeGroup.lift (fun _ : Gen => Multiplicative.ofAdd (1 : ℤ)) r = 1 := by
  intro r hr
  rw [Set.mem_singleton_iff.mp hr]
  simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
  rfl

/-- The exponent sum of a braid. -/
def expSum : B3 →* Multiplicative ℤ := PresentedGroup.toGroup exp_rel

theorem expSum_σ0 : expSum σ0 = Multiplicative.ofAdd 1 := PresentedGroup.toGroup.of exp_rel

theorem expSum_σ1 : expSum σ1 = Multiplicative.ofAdd 1 := PresentedGroup.toGroup.of exp_rel

/-- The connector of `lep g` has exponent sum `2g − 4`. -/
theorem expSum_connector (g : ℕ) : (expSum (lep g * e⁻¹)).toAdd = 2 * (g : ℤ) - 4 := by
  simp only [lep, e, map_mul, map_inv, map_pow, expSum_σ0, expSum_σ1, toAdd_mul, toAdd_inv, toAdd_pow, toAdd_ofAdd, nsmul_eq_mul]
  push_cast
  ring

/-- Conjugate braids have the same exponent sum. -/
theorem expSum_eq_of_isConj {x y : B3} (h : IsConj x y) : expSum x = expSum y := by
  obtain ⟨c, hc⟩ := isConj_iff.mp h
  rw [← hc, map_mul, map_mul, map_inv, mul_right_comm, mul_inv_cancel, one_mul]

/-- The half twist turns the vertex into its inverse. -/
theorem half_twist_conj_vertex : IsConj (σ0 * σ1⁻¹) (σ0 * σ1⁻¹)⁻¹ := by
  have h : σ0 * σ1 * σ0 = σ1 * σ0 * σ1 := braid_relation
  have h0 : e * σ0 = σ1 * e := by
    simp only [e]
    calc σ0 * σ1 * σ0 * σ0 = σ1 * σ0 * σ1 * σ0 := by rw [h]
      _ = σ1 * (σ0 * σ1 * σ0) := by group
  have h1 : e * σ1 = σ0 * e := by
    simp only [e]
    calc σ0 * σ1 * σ0 * σ1 = σ0 * (σ1 * σ0 * σ1) := by group
      _ = σ0 * (σ0 * σ1 * σ0) := by rw [h]
  refine isConj_iff.mpr ⟨e, ?_⟩
  have h2 : e * σ1⁻¹ = σ0⁻¹ * e := by
    rw [eq_inv_mul_iff_mul_eq, ← mul_assoc, ← h1, mul_assoc, mul_inv_cancel, mul_one]
  rw [← mul_assoc, h0, mul_assoc σ1, h2, mul_inv_rev, inv_inv]
  group

theorem muon_connector_conj_vertex : IsConj (lep 2 * e⁻¹) (σ0 * σ1⁻¹) :=
  isConj_iff.mpr ⟨(σ0 ^ 2)⁻¹, by rw [inv_inv, lep_two, mu_connector_conj]⟩

/-- The connector is one vertex exactly for the muon. -/
theorem connector_conj_vertex_iff (g : ℕ) : IsConj (lep g * e⁻¹) (σ0 * σ1⁻¹) ↔ g = 2 := by
  refine ⟨fun h => ?_, fun h => h ▸ muon_connector_conj_vertex⟩
  have h1 := congrArg Multiplicative.toAdd (expSum_eq_of_isConj h)
  rw [expSum_connector, map_mul, map_inv, expSum_σ0, expSum_σ1, mul_inv_cancel, toAdd_one] at h1
  omega

/-- The connector is conjugate to its own inverse exactly for the muon. -/
theorem connector_conj_inv_iff (g : ℕ) : IsConj (lep g * e⁻¹) (lep g * e⁻¹)⁻¹ ↔ g = 2 := by
  refine ⟨fun h => ?_, ?_⟩
  · have h1 := congrArg Multiplicative.toAdd (expSum_eq_of_isConj h)
    rw [map_inv, toAdd_inv, expSum_connector] at h1
    omega
  · rintro rfl
    have h := muon_connector_conj_vertex
    obtain ⟨c, hc⟩ := isConj_iff.mp h
    have h' : IsConj (lep 2 * e⁻¹)⁻¹ (σ0 * σ1⁻¹)⁻¹ := isConj_iff.mpr ⟨c, by rw [← hc]; group⟩
    exact (h.trans half_twist_conj_vertex).trans h'.symm

end Braid

section Dressing

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A dressing of a singlet has at most `k + 1` states in degree `k`. Its count is at most the free one. -/
theorem dressing_le {p : R} (hp : 0 ≤ p) (hp1 : p ≤ 1) (c : ℕ → R) (hc : ∀ k, c k ≤ 1 + k) (n : ℕ) :
    (1 - p) ^ 2 * ∑ k ∈ range n, c k * p ^ k ≤ 1 := by
  have h1 : ∑ k ∈ range n, c k * p ^ k ≤ ∑ k ∈ range n, (1 + (k : R)) * p ^ k :=
    sum_le_sum fun k _ => mul_le_mul_of_nonneg_right (hc k) (pow_nonneg hp k)
  have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg (1 - p))
  rw [MuonMultipletDressing.count_mul_sq] at h2
  have h3 : 0 ≤ p ^ n * ((1 + (n : R)) * (1 - p) + p) :=
    mul_nonneg (pow_nonneg hp n) (add_nonneg (mul_nonneg (by positivity) (by linarith)) hp)
  linarith

/-- With one unit `s` and a free muon (`ħ² C_μ = 1`), the tau satisfies `m_τ V_μ ≤ m_μ V_τ` for every dressing. -/
theorem heavier_not_from_dressing {h2 s Vm Vt Cm Ct mm mt : R} (hs : 0 ≤ s) (hVm : 0 ≤ Vm) (hVt : 0 ≤ Vt) (hh : 0 < h2)
    (hm : mm = s * Vm * Cm) (ht : mt = s * Vt * Ct) (hCm : h2 * Cm = 1) (hCt : h2 * Ct ≤ 1) : mt * Vm ≤ mm * Vt := by
  have hC : Ct ≤ Cm := le_of_mul_le_mul_left (hCt.trans hCm.ge) hh
  have h := mul_le_mul_of_nonneg_left hC (mul_nonneg (mul_nonneg hs hVm) hVt)
  rw [hm, ht]
  linear_combination h

end Dressing

end QOU.MassTheory.MuonVersusTau
