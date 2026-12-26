import MathlibExt.ExteriorPairing
import MathlibExt.QuantumPlanePBW
import QOU.MassTheory.MuonConeBlochMass
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# The muon law: the class is rigid, and the multiplicity leaves no small correction

The muon law reads `ħ² · μ = m_e · V`, with `ħ = 1 − p`, `p = q⁻¹`, and `V` the volume of the class `2[ζ₆]` in the Bloch group.
It is a product of two things, and this file proves one statement about each.

**The class.** The differential of the volume pairs a shape `z` with `β(1 − z, z)`, for an alternating pairing `β` on units
(`β = ℓ ∧ θ` with `ℓ = log|·|` and `θ = d arg`). Every alternating pairing factors through the exterior square
(`ExteriorAlgebra.liftPairing`), and the Bloch group is
the kernel of the map to the exterior square. So the pairing is zero on the whole Bloch group (`deltaP_eq_zero_of_mem_blochGroup`):
along a family of Bloch classes the volume has no first-order variation, and it cannot pick up a series in `q`.

**The multiplicity.** `1/ħ²` counts the states of a free module of rank one on two generators of degree one, with `n + 1` states in
degree `n`: the quantum plane, which is the vacuum ring at `n = 2`, has this count (`coneSeries_eq_quantumPlane`). Each way of changing that count has a definite price. Removing states, the lowest one included, lowers the law by at least
the fraction `ħ²` (`removed_states_cost`). Moving the whole count by `s ≥ 1` degrees changes it by at least `ħ` (`shift_cost`,
`unshift_cost`). Giving a generator a higher degree lowers it by at least the factor `1 + p` (`weighted_generators_cost`). A relation in
degree `k` lowers it by exactly the fraction `p ^ k` (`relation_cost`).

What is not proved here: that the mass *is* a multiplicity times a Bloch class. That is the physical premise of the law. No measured
value enters.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-/

namespace QOU.MassTheory.MuonLawWeightGrading

open QOU.Archimedean.PreArchimedeanBloch

/-! ## The class -/

section Class

variable {F G : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] [AddCommGroup G]

/-- **No first-order variation on the Bloch group.** An alternating pairing vanishes on every Bloch class. -/
theorem deltaP_eq_zero_of_mem_blochGroup (β : Additive Fˣ →+ Additive Fˣ →+ G)
    (hβ : ∀ a, β a a = 0) (hanti : ∀ a b, β b a = - β a b)
    {c : PreBloch F} (hc : c ∈ BlochGroup F) : deltaP β hanti c = 0 := by
  have factor : deltaP β hanti =
      (ExteriorAlgebra.liftPairing β hβ).comp (deltaP (wedge F) (wedge_antisymm (F := F))) := by
    refine QuotientAddGroup.addMonoidHom_ext _ (FreeAbelianGroup.lift_ext _ _ (fun e => ?_))
    simp only [AddMonoidHom.comp_apply, QuotientAddGroup.mk'_apply, deltaP_mk, delta,
      FreeAbelianGroup.lift_apply_of, wedge_apply, ExteriorAlgebra.liftPairing_ι_mul_ι]
  rw [factor, AddMonoidHom.comp_apply, AddMonoidHom.mem_ker.mp hc, map_zero]

/-- The pairing `(a, b) ↦ ℓ a · θ b − ℓ b · θ a` of two additive functions on units. -/
def crossPairing {R : Type*} [CommRing R] (ℓ θ : Additive Fˣ →+ R) : Additive Fˣ →+ Additive Fˣ →+ R :=
  (AddMonoidHom.mul.compl₂ θ).comp ℓ - ((AddMonoidHom.mul.compl₂ θ).comp ℓ).flip

omit [Nontrivial F] [DecidableEq F] in
theorem crossPairing_apply {R : Type*} [CommRing R] (ℓ θ : Additive Fˣ →+ R) (a b : Additive Fˣ) :
    crossPairing ℓ θ a b = ℓ a * θ b - ℓ b * θ a := rfl

/-- The case of the volume: `β = ℓ ∧ θ` for two additive functions on units (`log|·|` and the variation of the argument). -/
theorem volume_variation_eq_zero {R : Type*} [CommRing R] (ℓ θ : Additive Fˣ →+ R)
    {c : PreBloch F} (hc : c ∈ BlochGroup F) :
    deltaP (crossPairing ℓ θ) (fun a b => by simp only [crossPairing_apply]; ring) c = 0 :=
  deltaP_eq_zero_of_mem_blochGroup _ (fun a => by simp only [crossPairing_apply]; ring) _ hc

end Class

/-! ## The multiplicity -/

section Multiplicity

/-- **The multiplicity is the state count of the quantum plane.** The cone series `Σ (n + 1) pⁿ = 1/ħ²` of `MuonConeBlochMass` is the
Hilbert series of `R⟨u, v⟩ / (u v − q v u)`, the vacuum ring at `n = 2`, for every `q`: the relation orders the letters and does not
change the count. -/
theorem coneSeries_eq_quantumPlane {R : Type*} [CommRing R] [Nontrivial R] (q : R) :
    MuonRelation.coneSeries R = PowerSeries.mk fun n => (QuantumPlane.gradedRank q n : R) := by
  ext n
  rw [MuonRelation.coeff_coneSeries, PowerSeries.coeff_mk, QuantumPlane.gradedRank_eq]
  push_cast
  rfl

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {p : R}

/-- **Removing states.** Let `d n` states be missing in each degree `n < N`, the lowest state among them. If `h` is the free count
less the missing states, then the law `ħ² · h` falls short of `1` by at least `ħ²`. -/
theorem removed_states_cost (hp : 0 ≤ p) {N : ℕ} (d : ℕ → ℕ) (hN : 0 < N) (hd : 1 ≤ d 0) {h : R}
    (hh : (1 - p) ^ 2 * (h + ∑ n ∈ Finset.range N, (d n : R) * p ^ n) = 1) :
    (1 - p) ^ 2 * h ≤ 1 - (1 - p) ^ 2 := by
  have h0 : (1 : R) ≤ ∑ n ∈ Finset.range N, (d n : R) * p ^ n :=
    calc (1 : R) ≤ (d 0 : R) * p ^ 0 := by simpa using (Nat.one_le_cast (α := R)).mpr hd
      _ ≤ _ := Finset.single_le_sum (f := fun n => (d n : R) * p ^ n)
          (fun n _ => mul_nonneg (Nat.cast_nonneg _) (pow_nonneg hp _)) (Finset.mem_range.mpr hN)
  nlinarith [mul_le_mul_of_nonneg_left h0 (sq_nonneg (1 - p))]

/-- **Moving the count up** by `s ≥ 1` degrees lowers the law by at least `ħ`. -/
theorem shift_cost (hp : 0 ≤ p) (hp1 : p ≤ 1) {s : ℕ} (hs : 1 ≤ s) {h : R}
    (hh : (1 - p) ^ 2 * h = p ^ s) : (1 - p) ^ 2 * h ≤ 1 - (1 - p) := by
  rw [hh, sub_sub_cancel]
  simpa using pow_le_pow_of_le_one hp hp1 hs

/-- **Moving the count down** by `s ≥ 1` degrees raises the law by at least `ħ`. -/
theorem unshift_cost (hp : 0 < p) (hp1 : p ≤ 1) {s : ℕ} (hs : 1 ≤ s) {h : R}
    (hh : p ^ s * ((1 - p) ^ 2 * h) = 1) : 1 + (1 - p) ≤ (1 - p) ^ 2 * h := by
  have hps : p ^ s ≤ p := by simpa using pow_le_pow_of_le_one hp.le hp1 hs
  have hpos : 0 < (1 - p) ^ 2 * h := by
    by_contra hn
    have := mul_nonpos_of_nonneg_of_nonpos (pow_nonneg hp.le s) (not_lt.mp hn)
    linarith
  have h1 : 1 ≤ p * ((1 - p) ^ 2 * h) := le_trans hh.ge (mul_le_mul_of_nonneg_right hps hpos.le)
  by_contra hn
  nlinarith [mul_lt_mul_of_pos_left (not_le.mp hn) hp, sq_nonneg (1 - p)]

/-- **Generators of higher degree.** If one generator has degree `a ≥ 1` and the other `b ≥ 2`, the law falls by at least the factor
`1 + p`. -/
theorem weighted_generators_cost (hp : 0 ≤ p) (hp1 : p ≤ 1) {a b : ℕ} (ha : 1 ≤ a) (hb : 2 ≤ b) {h : R}
    (h0 : 0 ≤ h) (hh : (1 - p ^ a) * (1 - p ^ b) * h = 1) : (1 + p) * ((1 - p) ^ 2 * h) ≤ 1 := by
  have h1 : 1 - p ≤ 1 - p ^ a :=
    sub_le_sub_left ((pow_le_pow_of_le_one hp hp1 ha).trans_eq (pow_one p)) 1
  have h2 : 1 - p ^ 2 ≤ 1 - p ^ b := sub_le_sub_left (pow_le_pow_of_le_one hp hp1 hb) 1
  have h3 : (1 - p) * (1 - p ^ 2) ≤ (1 - p ^ a) * (1 - p ^ b) :=
    mul_le_mul h1 h2 (sub_nonneg.mpr (pow_le_one₀ hp hp1)) (le_trans (sub_nonneg.mpr hp1) h1)
  calc (1 + p) * ((1 - p) ^ 2 * h) = (1 - p) * (1 - p ^ 2) * h := by ring
    _ ≤ (1 - p ^ a) * (1 - p ^ b) * h := mul_le_mul_of_nonneg_right h3 h0
    _ = 1 := hh

/-- **A relation in degree `k`** lowers the law by exactly the fraction `p ^ k`. -/
theorem relation_cost {S : Type*} [CommRing S] {p h h₀ : S} {k : ℕ} (h0 : (1 - p) ^ 2 * h₀ = 1)
    (hh : h = (1 - p ^ k) * h₀) : (1 - p) ^ 2 * h = 1 - p ^ k := by
  rw [hh, mul_left_comm, h0, mul_one]

end Multiplicity

end QOU.MassTheory.MuonLawWeightGrading
