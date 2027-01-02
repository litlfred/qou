/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.EWChoicesOverSMModel
import QOU.StandardModel.QuarkMassConditionalConjectures
import QOU.Nuclear.WeakAmplitudeWeightTrace
import CompactQuantumMetrics.DatumObservability

/-!
# The heavy-quark locks and the weak-amplitude reading are free over a model of S0–S2

Audit `docs/audits/2027-01-02-rows-51-52.md` (rows 51 and 52 of the Selected-to-Derived list).

Both blocks are definitions that record a choice of the model:
`def:heavy-quark-yukawa-boundary-locks` (`HeavyQuarkYukawaBoundaryLocks`) and
`def:weak-amplitude-weight-trace` (`WeakAmplitudeIsWeightTrace`). Their pages say the axioms
S0–S2 of `def:standard-model` do not select them. Here that is proved in Lean, the way
`EWChoicesOverSMModel.rule1_free_over_model` does it: two readouts, each paired with the same
model `SMModel s k` of S0–S2 (built by `sm_model`), at the weak `q = s⁶` of that model; they agree
on everything except the choice and report different values.

**Row 51, the texture.** Which couplings carry the Clebsch `g` is free. Readout A is the
model's locks (`y_μ = -g y_s`, `y_d = -g y_e`, the Clebsch on the lepton side). Readout B is the
same locks with the Clebsch on the quark side (`y_s = -g y_μ`, `y_e = -g y_d`,
`y_b² y_c = g² y_μ² y_t`), with the same `g`, the same `y_s` and the same heavy couplings. B fails
A's generation-2 lock, and `y_μ` differs, whenever `g² ≠ 1` (`texture_free`,
`texture_free_over_model`). At the model over `ℚ` with `s = 2`, `g² ≠ 1` holds
(`qClebsch_sq_ne_one_at_two`), so nothing is assumed beyond the model (`texture_free_at_two`).

**Row 51, the boundaries.** The rung at which a lock is imposed is free. With one running
transport of the ratio `y_b / y_τ` by a factor `r` per rung (`ρ(j) = c · r^j`), imposing
`ρ = 1` at rung `a` or at rung `b ≠ a` gives different values `c` of the ratio at rung `0`
whenever `r` is not a root of unity (`boundary_free`, `boundary_free_over_model`). The axioms fix
neither the transport nor the rung. The same argument applies to each of the three boundaries.

**Row 52, the weighting.** That the amplitude is the `K^{⊗3}`-weighted difference (Cartan weight
in the observable) is free. Readout A meets `WeakAmplitudeIsWeightTrace`; readout B is the same
state on the same selected elements with the Cartan weight in the density and conditioned on the
charge sector, which reads the plain difference `φ(M_n) - φ(M_p)` (Bichon–De Rijdt–Vaes,
eq. 1.1; audit `2026-12-18-np-conditional-attacks`). When the two selected elements have the same
state value `t ≠ 0` (as `V³` does on both weight spaces, `tr V³ = -P(q) q⁻⁶`), A gives
`(q - q⁻¹) t ≠ 0` and B gives `0`; B is not an instance of the class
(`weighting_free`, `weighting_free_over_model`).

**Row 52, the selection.** Which elements are read is free: two selections with different state
values `t ≠ t'` both meet the class, with amplitudes differing by `(q - q⁻¹)(t - t')`
(`selection_free`, `selection_free_over_model`).

Everything is over `[CommRing R]` or `[IsDomain R]`. No placeholder proof, no new axiom, no
matrix type, no bundled linear map, no fraction, no measured value, no `classical`.
-/

set_option autoImplicit false

open QOU.QuantumUniverse QOU.StandardModel.StrandGrid
open QOU.StandardModel.EWChoicesOverSMModel
open QOU.StandardModel.QuarkMassConditionalConjectures
open QOU.Nuclear.WeakAmplitude

universe u

namespace QOU.StandardModel.QuarkLocksAndWeakAmplitudeOverSMModel

/-! ## Row 51: which couplings carry the Clebsch -/

section Texture

variable {R : Type*} [CommRing R]

/-- **The quark-side texture.** The boundary locks with the Georgi–Jarlskog Clebsch `g` carried by
the quark couplings instead of the lepton couplings: `y_t = g_U`, `y_b = y_τ`, `y_s = -g y_μ`,
`y_e = -g y_d`, and the charm lock `y_b² y_c = g² y_μ² y_t`. It is the texture of
`HeavyQuarkYukawaBoundaryLocks` with the roles of the quark and lepton couplings of the two light
generations exchanged. -/
structure QuarkSideLocks (g gU yt yc yb ys yd ytau ymu ye : R) : Prop where
  top_gauge_yukawa_eq : yt = gU
  bottom_tau_eq : yb = ytau
  strange_muon_eq : ys = -g * ymu
  electron_down_eq : ye = -g * yd
  charm_lock : yb ^ 2 * yc = g ^ 2 * ymu ^ 2 * yt

/-- The two textures with the same `g` and the same `y_s` give the same `y_μ` only if
`(g² - 1) y_s = 0`. -/
theorem texture_cross {g ys ymu ymu' : R} (hA : ymu = -g * ys) (hB : ys = -g * ymu')
    (heq : ymu = ymu') : (g ^ 2 - 1) * ys = 0 := by
  subst heq
  linear_combination g * hA - hB

/-- **The texture is free.** For every proposition `P` with a proof, a `q`-Clebsch
`g = -q⁴[3]_q` with `g² ≠ 1`, in a domain, and any `m ≠ 0`: readout A meets
`HeavyQuarkYukawaBoundaryLocks` (Clebsch on the lepton side), readout B meets `QuarkSideLocks`
(Clebsch on the quark side) and not A's generation-2 lock. Both have the same `g`, the same
`y_t = g_U`, the same `y_b = y_τ` and the same `y_s = -g m`; their `y_μ` differ. -/
theorem texture_free [IsDomain R] (P : Prop) (hP : P) (q qinv gU m : R) (hq : q * qinv = 1)
    (hg : (q ^ 4 * qThree q qinv) ^ 2 ≠ 1) (hm : m ≠ 0) :
    ∃ (g ys yb ymu yd ye yc ymu' yd' ye' yc' : R),
      (P ∧ HeavyQuarkYukawaBoundaryLocks R q qinv g gU gU yc yb ys yd yb ymu ye) ∧
      (P ∧ QuarkSideLocks g gU gU yc' yb ys yd' yb ymu' ye' ∧ ymu' ≠ -g * ys) ∧
      ymu ≠ ymu' := by
  have hg2 : (-(q ^ 4 * qThree q qinv)) ^ 2 - 1 ≠ 0 := by
    rw [neg_sq]; exact sub_ne_zero.2 hg
  have key : (-(q ^ 4 * qThree q qinv)) ^ 2 * m ≠ m := fun e =>
    mul_ne_zero hg2 hm (by linear_combination e)
  refine ⟨-(q ^ 4 * qThree q qinv), -(-(q ^ 4 * qThree q qinv)) * m, 1,
    (-(q ^ 4 * qThree q qinv)) ^ 2 * m, -(-(q ^ 4 * qThree q qinv)), 1,
    (-(q ^ 4 * qThree q qinv)) ^ 2 * (-(-(q ^ 4 * qThree q qinv)) * m) ^ 2 * gU,
    m, 1, -(-(q ^ 4 * qThree q qinv)), (-(q ^ 4 * qThree q qinv)) ^ 2 * m ^ 2 * gU,
    ⟨hP, ?_⟩, ⟨hP, ?_, fun e => key ?_⟩, key⟩
  · exact
      { q_unit := hq
        clebsch_eq := Or.inl rfl
        top_gauge_yukawa_eq := rfl
        bottom_tau_eq := rfl
        muon_strange_eq := by ring
        down_electron_eq := by ring
        charm_lock := by ring }
  · exact
      { top_gauge_yukawa_eq := rfl
        bottom_tau_eq := rfl
        strange_muon_eq := rfl
        electron_down_eq := by ring
        charm_lock := by ring }
  · linear_combination -e

end Texture

/-! ## Row 51: the rung of a boundary -/

section Boundary

variable {R : Type*} [CommRing R]

/-- The ratio `y_b / y_τ` at rung `j` under one transport by the factor `r` per rung, with value
`c` at rung `0`: `ρ(j) = c · r^j`. A lock `y_b = y_τ` at rung `j` is `ρ(j) = 1`. -/
def ratioAt (c r : R) (j : ℕ) : R := c * r ^ j

theorem unit_mul_inv (r : Rˣ) : (r : R) * ((r⁻¹ : Rˣ) : R) = 1 := by
  rw [← Units.val_mul, mul_inv_cancel, Units.val_one]

/-- `r⁻ᵃ · rᵃ = 1`. -/
theorem inv_pow_mul_pow (r : Rˣ) (a : ℕ) : ((r⁻¹ : Rˣ) : R) ^ a * (r : R) ^ a = 1 := by
  rw [← mul_pow, mul_comm, unit_mul_inv, one_pow]

/-- `r⁻⁽ᵃ⁺ᵈ⁾ · rᵃ = r⁻ᵈ`. -/
theorem inv_pow_add_mul_pow (r : Rˣ) (a d : ℕ) :
    ((r⁻¹ : Rˣ) : R) ^ (a + d) * (r : R) ^ a = ((r⁻¹ : Rˣ) : R) ^ d := by
  rw [pow_add, mul_comm (((r⁻¹ : Rˣ) : R) ^ a), mul_assoc, inv_pow_mul_pow, mul_one]

/-- If `r⁻ᵈ = 1` then `rᵈ = 1`. -/
theorem pow_eq_one_of_inv_pow (r : Rˣ) (d : ℕ) (h : ((r⁻¹ : Rˣ) : R) ^ d = 1) :
    (r : R) ^ d = 1 := by
  calc (r : R) ^ d = (r : R) ^ d * ((r⁻¹ : Rˣ) : R) ^ d := by rw [h, mul_one]
    _ = 1 := by rw [← mul_pow, unit_mul_inv, one_pow]

/-- **The rung of a boundary is free.** For every proposition `P` with a proof and one transport
factor `r` that is not a root of unity: the lock at rung `a` and the lock at rung `b > a` are both
met by a ratio of the same transport; the second does not meet the lock at rung `a`, and the two
values at rung `0` differ. -/
theorem boundary_free (P : Prop) (hP : P) (r : Rˣ) (hr : ∀ m : ℕ, 0 < m → (r : R) ^ m ≠ 1)
    (a b : ℕ) (hab : a < b) :
    ∃ c c' : R, (P ∧ ratioAt c (r : R) a = 1) ∧
      (P ∧ ratioAt c' (r : R) b = 1 ∧ ratioAt c' (r : R) a ≠ 1) ∧ c ≠ c' := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hab
  have hd : ((r⁻¹ : Rˣ) : R) ^ (d + 1) ≠ 1 := fun h =>
    hr (d + 1) (Nat.succ_pos d) (pow_eq_one_of_inv_pow r _ h)
  refine ⟨((r⁻¹ : Rˣ) : R) ^ a, ((r⁻¹ : Rˣ) : R) ^ (a + d + 1),
    ⟨hP, inv_pow_mul_pow r a⟩, ⟨hP, inv_pow_mul_pow r _, ?_⟩, fun e => hd ?_⟩
  · rw [ratioAt, add_assoc, inv_pow_add_mul_pow]; exact hd
  · have h2 := inv_pow_add_mul_pow r a (d + 1)
    rw [← add_assoc, ← e, inv_pow_mul_pow] at h2
    exact h2.symm

end Boundary

/-! ## Row 52: the weighting and the selection -/

section Amplitude

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- A scalar comes out of an `R`-homogeneous functional. -/
theorem state_algebraMap_mul (φ : A → R) (hs : ∀ (c : R) (a : A), φ (c • a) = c * φ a)
    (c : R) (a : A) : φ (algebraMap R A c * a) = c * φ a := by
  rw [← Algebra.smul_def, hs]

/-- The reading of `def:weak-amplitude-weight-trace` with a given state and given elements. -/
theorem reading_instance (u : Rˣ) (φ : A → R) (hs : ∀ (c : R) (a : A), φ (c • a) = c * φ a)
    (ht : ∀ a b : A, φ (a * b) = φ (b * a)) (h1 : φ 1 = 1) (Mp Mn : A) :
    WeakAmplitudeIsWeightTrace (u : R) φ (algebraMap R A (Ring.inverse (u : R)))
      (algebraMap R A (u : R)) Mp Mn
      (φ (algebraMap R A (u : R) * Mn) - φ (algebraMap R A (Ring.inverse (u : R)) * Mp)) :=
  { cartan_proton := rfl
    cartan_neutron := rfl
    state_smul := hs
    state_tracial := ht
    state_unital := h1
    amplitude_eq := rfl }

/-- Any amplitude meeting the reading is `u · φ(M_n) - u⁻¹ · φ(M_p)`. -/
theorem reading_value (u : Rˣ) (φ : A → R) (Mp Mn : A) (ε : R)
    (h : WeakAmplitudeIsWeightTrace (u : R) φ (algebraMap R A (Ring.inverse (u : R)))
      (algebraMap R A (u : R)) Mp Mn ε) :
    ε = (u : R) * φ Mn - ((u⁻¹ : Rˣ) : R) * φ Mp := by
  rw [h.amplitude_eq, state_algebraMap_mul φ h.state_smul, state_algebraMap_mul φ h.state_smul,
    Ring.inverse_unit]

/-- **The weighting is free.** For every proposition `P` with a proof, a state `φ` (homogeneous,
tracial, unital) and selected elements with the same state value `t ≠ 0`, at a unit `u` with
`u - u⁻¹ ≠ 0` in a domain: readout A meets `WeakAmplitudeIsWeightTrace` (Cartan weight in the
observable); readout B is the plain difference `φ(M_n) - φ(M_p)` (Cartan weight in the density,
conditioned on the sector) and meets no instance of the class. The amplitudes differ. -/
theorem weighting_free [IsDomain R] (P : Prop) (hP : P) (u : Rˣ) (φ : A → R)
    (hs : ∀ (c : R) (a : A), φ (c • a) = c * φ a) (ht : ∀ a b : A, φ (a * b) = φ (b * a))
    (h1 : φ 1 = 1) (Mp Mn : A) (t : R) (hp : φ Mp = t) (hn : φ Mn = t) (ht0 : t ≠ 0)
    (hu : (u : R) - ((u⁻¹ : Rˣ) : R) ≠ 0) :
    ∃ ε ε' : R,
      (P ∧ WeakAmplitudeIsWeightTrace (u : R) φ (algebraMap R A (Ring.inverse (u : R)))
        (algebraMap R A (u : R)) Mp Mn ε) ∧
      (P ∧ ε' = φ Mn - φ Mp ∧
        ¬ WeakAmplitudeIsWeightTrace (u : R) φ (algebraMap R A (Ring.inverse (u : R)))
          (algebraMap R A (u : R)) Mp Mn ε') ∧
      ε ≠ ε' := by
  have hne : ((u : R) - ((u⁻¹ : Rˣ) : R)) * t ≠ 0 := mul_ne_zero hu ht0
  have hA := reading_instance u φ hs ht h1 Mp Mn
  refine ⟨_, φ Mn - φ Mp, ⟨hP, hA⟩, ⟨hP, rfl, fun h => hne ?_⟩, fun e => hne ?_⟩
  · have e := reading_value u φ Mp Mn _ h
    rw [hp, hn] at e
    linear_combination -e
  · have e1 := reading_value u φ Mp Mn _ hA
    rw [e, hp, hn] at e1
    linear_combination -e1

/-- **The selection is free.** For every proposition `P` with a proof and a state `φ`, two
selections `(M_p, M_n)` and `(M_p', M_n')`, with state values `t` and `t' ≠ t` on both sectors,
both meet `WeakAmplitudeIsWeightTrace` at the same `u` with `u - u⁻¹ ≠ 0`, and their amplitudes
differ by `(u - u⁻¹)(t - t')`. -/
theorem selection_free [IsDomain R] (P : Prop) (hP : P) (u : Rˣ) (φ : A → R)
    (hs : ∀ (c : R) (a : A), φ (c • a) = c * φ a) (ht : ∀ a b : A, φ (a * b) = φ (b * a))
    (h1 : φ 1 = 1) (Mp Mn Mp' Mn' : A) (t t' : R) (hp : φ Mp = t) (hn : φ Mn = t)
    (hp' : φ Mp' = t') (hn' : φ Mn' = t') (htt : t ≠ t')
    (hu : (u : R) - ((u⁻¹ : Rˣ) : R) ≠ 0) :
    ∃ ε ε' : R,
      (P ∧ WeakAmplitudeIsWeightTrace (u : R) φ (algebraMap R A (Ring.inverse (u : R)))
        (algebraMap R A (u : R)) Mp Mn ε) ∧
      (P ∧ WeakAmplitudeIsWeightTrace (u : R) φ (algebraMap R A (Ring.inverse (u : R)))
        (algebraMap R A (u : R)) Mp' Mn' ε') ∧
      ε - ε' = ((u : R) - ((u⁻¹ : Rˣ) : R)) * (t - t') ∧ ε ≠ ε' := by
  have hA := reading_instance u φ hs ht h1 Mp Mn
  have hB := reading_instance u φ hs ht h1 Mp' Mn'
  have eA := reading_value u φ Mp Mn _ hA
  have eB := reading_value u φ Mp' Mn' _ hB
  rw [hp, hn] at eA
  rw [hp', hn'] at eB
  have hd : (φ (algebraMap R A (u : R) * Mn) - φ (algebraMap R A (Ring.inverse (u : R)) * Mp)) -
      (φ (algebraMap R A (u : R) * Mn') - φ (algebraMap R A (Ring.inverse (u : R)) * Mp')) =
      ((u : R) - ((u⁻¹ : Rˣ) : R)) * (t - t') := by
    rw [eA, eB]; ring
  exact ⟨_, _, ⟨hP, hA⟩, ⟨hP, hB⟩, hd, fun e => mul_ne_zero hu (sub_ne_zero.2 htt)
    (by rw [← hd, e, sub_self])⟩

end Amplitude

/-! ## Everything over the model of S0–S2 -/

section OverModel

variable {K : Type u} [CommRing K] [IsDomain K] [IsPrincipalIdealRing K]

omit [IsDomain K] [IsPrincipalIdealRing K] in
/-- The weak `q = s⁶` of the model as a unit, and its inverse. -/
theorem weak_unit_val (s : Kˣ) : ((s ^ 6 : Kˣ) : K) = (s : K) ^ 6 := Units.val_pow_eq_pow_val s 6

omit [IsDomain K] [IsPrincipalIdealRing K] in
theorem weak_unit_inv_val (s : Kˣ) : (((s ^ 6)⁻¹ : Kˣ) : K) = ((s⁻¹ : Kˣ) : K) ^ 6 := by
  rw [← inv_pow, Units.val_pow_eq_pow_val]

omit [IsPrincipalIdealRing K] in
/-- At the weak `q = s⁶` of the model, `q - q⁻¹ ≠ 0`. -/
theorem weak_h_ne_zero (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1)) :
    ((s ^ 6 : Kˣ) : K) - (((s ^ 6)⁻¹ : Kˣ) : K) ≠ 0 := by
  rw [weak_unit_val, weak_unit_inv_val]
  exact h_ne_zero (q_mul_qi s) (q_not_root s (ne_one_of_isUnit s hs))

/-- **Row 51, the texture, over the model**, at the weak `q = s⁶`. -/
theorem texture_free_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ} (hk : k ≠ 0) (gU m : K)
    (hg : (((s : K) ^ 6) ^ 4 * qThree ((s : K) ^ 6) (((s⁻¹ : Kˣ) : K) ^ 6)) ^ 2 ≠ 1)
    (hm : m ≠ 0) :
    ∃ (g ys yb ymu yd ye yc ymu' yd' ye' yc' : K),
      (SMModel s k ∧ HeavyQuarkYukawaBoundaryLocks K ((s : K) ^ 6) (((s⁻¹ : Kˣ) : K) ^ 6)
        g gU gU yc yb ys yd yb ymu ye) ∧
      (SMModel s k ∧ QuarkSideLocks g gU gU yc' yb ys yd' yb ymu' ye' ∧ ymu' ≠ -g * ys) ∧
      ymu ≠ ymu' :=
  texture_free (SMModel s k) (sm_model s hs hf hk) _ _ gU m (q_mul_qi s) hg hm

/-- **Row 51, the rung of a boundary, over the model.** -/
theorem boundary_free_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ} (hk : k ≠ 0) (r : Kˣ)
    (hr : ∀ m : ℕ, 0 < m → (r : K) ^ m ≠ 1) (a b : ℕ) (hab : a < b) :
    ∃ c c' : K, (SMModel s k ∧ ratioAt c (r : K) a = 1) ∧
      (SMModel s k ∧ ratioAt c' (r : K) b = 1 ∧ ratioAt c' (r : K) a ≠ 1) ∧ c ≠ c' :=
  boundary_free (SMModel s k) (sm_model s hs hf hk) r hr a b hab

/-- **Row 52, the weighting, over the model**, at the weak `q = s⁶`. -/
theorem weighting_free_over_model {A : Type*} [Ring A] [Algebra K A] (s : Kˣ)
    (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1)) (hf : (oneQDatum s).Flat) {k : ℤ}
    (hk : k ≠ 0) (φ : A → K) (hsm : ∀ (c : K) (a : A), φ (c • a) = c * φ a)
    (ht : ∀ a b : A, φ (a * b) = φ (b * a)) (h1 : φ 1 = 1) (Mp Mn : A) (t : K)
    (hp : φ Mp = t) (hn : φ Mn = t) (ht0 : t ≠ 0) :
    ∃ ε ε' : K,
      (SMModel s k ∧ WeakAmplitudeIsWeightTrace ((s ^ 6 : Kˣ) : K) φ
        (algebraMap K A (Ring.inverse ((s ^ 6 : Kˣ) : K))) (algebraMap K A ((s ^ 6 : Kˣ) : K))
        Mp Mn ε) ∧
      (SMModel s k ∧ ε' = φ Mn - φ Mp ∧
        ¬ WeakAmplitudeIsWeightTrace ((s ^ 6 : Kˣ) : K) φ
          (algebraMap K A (Ring.inverse ((s ^ 6 : Kˣ) : K)))
          (algebraMap K A ((s ^ 6 : Kˣ) : K)) Mp Mn ε') ∧
      ε ≠ ε' :=
  weighting_free (SMModel s k) (sm_model s hs hf hk) (s ^ 6) φ hsm ht h1 Mp Mn t hp hn ht0
    (weak_h_ne_zero s hs)

/-- **Row 52, the selection, over the model**, at the weak `q = s⁶`. -/
theorem selection_free_over_model {A : Type*} [Ring A] [Algebra K A] (s : Kˣ)
    (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1)) (hf : (oneQDatum s).Flat) {k : ℤ}
    (hk : k ≠ 0) (φ : A → K) (hsm : ∀ (c : K) (a : A), φ (c • a) = c * φ a)
    (ht : ∀ a b : A, φ (a * b) = φ (b * a)) (h1 : φ 1 = 1) (Mp Mn Mp' Mn' : A) (t t' : K)
    (hp : φ Mp = t) (hn : φ Mn = t) (hp' : φ Mp' = t') (hn' : φ Mn' = t') (htt : t ≠ t') :
    ∃ ε ε' : K,
      (SMModel s k ∧ WeakAmplitudeIsWeightTrace ((s ^ 6 : Kˣ) : K) φ
        (algebraMap K A (Ring.inverse ((s ^ 6 : Kˣ) : K))) (algebraMap K A ((s ^ 6 : Kˣ) : K))
        Mp Mn ε) ∧
      (SMModel s k ∧ WeakAmplitudeIsWeightTrace ((s ^ 6 : Kˣ) : K) φ
        (algebraMap K A (Ring.inverse ((s ^ 6 : Kˣ) : K))) (algebraMap K A ((s ^ 6 : Kˣ) : K))
        Mp' Mn' ε') ∧
      ε - ε' = (((s ^ 6 : Kˣ) : K) - (((s ^ 6)⁻¹ : Kˣ) : K)) * (t - t') ∧ ε ≠ ε' :=
  selection_free (SMModel s k) (sm_model s hs hf hk) (s ^ 6) φ hsm ht h1 Mp Mn Mp' Mn' t t'
    hp hn hp' hn' htt (weak_h_ne_zero s hs)

end OverModel

/-! ## The hypotheses are met: the model over `ℚ` with `s = 2` -/

section AtTwo

/-- `s = 2` as a unit of `ℚ`. -/
def two : ℚˣ := Units.mk0 2 two_ne_zero

theorem two_val : ((two : ℚˣ) : ℚ) = 2 := rfl

theorem two_generic : ∀ m : ℕ, 0 < m → IsUnit (((two : ℚˣ) : ℚ) ^ m - 1) := fun m hm => by
  rw [two_val, isUnit_iff_ne_zero]
  exact sub_ne_zero.2 (one_lt_pow₀ (by norm_num : (1 : ℚ) < 2) hm.ne').ne'

theorem two_flat : (oneQDatum two).Flat :=
  UniverseDatum.flat_of_isField (Field.toIsField ℚ) _

theorem two_not_root : ∀ m : ℕ, 0 < m → ((two : ℚˣ) : ℚ) ^ m ≠ 1 :=
  ne_one_of_isUnit two two_generic

/-- At `q = 2⁶`, the `q`-Clebsch squared is not `1`. -/
theorem qClebsch_sq_ne_one_at_two :
    ((((two : ℚˣ) : ℚ) ^ 6) ^ 4 * qThree (((two : ℚˣ) : ℚ) ^ 6) (((two⁻¹ : ℚˣ) : ℚ) ^ 6)) ^ 2
      ≠ 1 := by
  rw [Units.val_inv_eq_inv_val, two_val]
  norm_num [qThree]

/-- **Row 51, the texture, with nothing assumed beyond the model** (`ℚ`, `s = 2`, `k = 1`). -/
theorem texture_free_at_two :
    ∃ (g ys yb ymu yd ye yc ymu' yd' ye' yc' : ℚ),
      (SMModel two 1 ∧ HeavyQuarkYukawaBoundaryLocks ℚ (((two : ℚˣ) : ℚ) ^ 6)
        (((two⁻¹ : ℚˣ) : ℚ) ^ 6) g 1 1 yc yb ys yd yb ymu ye) ∧
      (SMModel two 1 ∧ QuarkSideLocks g 1 1 yc' yb ys yd' yb ymu' ye' ∧ ymu' ≠ -g * ys) ∧
      ymu ≠ ymu' :=
  texture_free_over_model two two_generic two_flat one_ne_zero 1 1 qClebsch_sq_ne_one_at_two
    one_ne_zero

/-- **Row 51, the rung, at the model** with transport factor `2` and rungs `6 < 8`. -/
theorem boundary_free_at_two :
    ∃ c c' : ℚ, (SMModel two 1 ∧ ratioAt c ((two : ℚˣ) : ℚ) 6 = 1) ∧
      (SMModel two 1 ∧ ratioAt c' ((two : ℚˣ) : ℚ) 8 = 1 ∧ ratioAt c' ((two : ℚˣ) : ℚ) 6 ≠ 1) ∧
      c ≠ c' :=
  boundary_free_over_model two two_generic two_flat one_ne_zero two two_not_root 6 8
    (by norm_num)

/-- **Row 52, the weighting, at the model**, on the one-dimensional sector algebra `ℚ` with
`φ = id` and `t = 1`: the hypotheses of `weighting_free_over_model` are met. -/
theorem weighting_free_at_two :
    ∃ ε ε' : ℚ,
      (SMModel two 1 ∧ WeakAmplitudeIsWeightTrace ((two ^ 6 : ℚˣ) : ℚ) (id : ℚ → ℚ)
        (algebraMap ℚ ℚ (Ring.inverse ((two ^ 6 : ℚˣ) : ℚ))) (algebraMap ℚ ℚ ((two ^ 6 : ℚˣ) : ℚ))
        1 1 ε) ∧
      (SMModel two 1 ∧ ε' = id 1 - id 1 ∧
        ¬ WeakAmplitudeIsWeightTrace ((two ^ 6 : ℚˣ) : ℚ) (id : ℚ → ℚ)
          (algebraMap ℚ ℚ (Ring.inverse ((two ^ 6 : ℚˣ) : ℚ)))
          (algebraMap ℚ ℚ ((two ^ 6 : ℚˣ) : ℚ)) 1 1 ε') ∧
      ε ≠ ε' :=
  weighting_free_over_model two two_generic two_flat one_ne_zero id (fun _ _ => rfl)
    (fun a b => mul_comm a b) rfl 1 1 1 rfl rfl one_ne_zero

end AtTwo

end QOU.StandardModel.QuarkLocksAndWeakAmplitudeOverSMModel
