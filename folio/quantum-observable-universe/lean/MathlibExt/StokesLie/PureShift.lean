import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.Tactic.Group

/-!
# Solutions of a pure `q`-shift equation along the half spirals

For a unit `q`, a solution of `X(q z) = z^{-d} B X(z)` on a set stable under `z ↦ q^{-1} z` is
carried by the equation to the full preimage of the image of that set in the quotient by `q^ℤ`.

-- Ref: [sauloy2004] https://arxiv.org/abs/math/0409393 (sections 2.1 and 2.2)
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

section Group

variable {G : Type*} [CommGroup G]

/-- The `m`-th point `q^{-m} z` of the discrete half spiral of `z`. -/
def back (q : G) (m : ℕ) (z : G) : G := (q⁻¹) ^ m * z

theorem back_succ (q : G) (m : ℕ) (z : G) : q * back q (m + 1) z = back q m z := by
  simp only [back, pow_succ']
  group

theorem back_zero (q z : G) : back q 0 z = z := by simp [back]

theorem back_succ_mul (q z : G) (m : ℕ) : back q (m + 1) (q * z) = back q m z := by
  simp only [back, pow_succ]
  group

/-- The set `U` is stable under `z ↦ q^{-1} z`: a sector, up to germs at `0`. -/
def Inv (q : G) (U : Set G) : Prop := ∀ z ∈ U, q⁻¹ * z ∈ U

theorem Inv.back {q : G} {U : Set G} (hU : Inv q U) {z : G} (hz : z ∈ U) (m : ℕ) :
    back q m z ∈ U := by
  induction m with
  | zero => rwa [back_zero]
  | succ m ih =>
    have := hU _ ih
    rwa [← back_succ, inv_mul_cancel_left] at this

/-- The product `(q^{-1} z) ⋯ (q^{-m} z)`. -/
def spiralUnit (q z : G) (m : ℕ) : G := ∏ l ∈ Finset.range m, back q (l + 1) z

theorem spiralUnit_succ_mul (q z : G) (m : ℕ) :
    spiralUnit q (q * z) (m + 1) = z * spiralUnit q z m := by
  rw [spiralUnit, Finset.prod_range_succ', mul_comm]
  simp only [back_succ_mul, back_zero]
  rfl

/-- The points whose half spiral enters `U`: the full preimage of the horizon of `U`. -/
def sat (q : G) (U : Set G) : Set G := {z | ∃ m : ℕ, back q m z ∈ U}

theorem subset_sat (q : G) (U : Set G) : U ⊆ sat q U := fun z hz => ⟨0, by rwa [back_zero]⟩

theorem inv_sat {q : G} {U : Set G} (hU : Inv q U) : Inv q (sat q U) := by
  rintro z ⟨m, hm⟩
  refine ⟨m, ?_⟩
  have := hU _ hm
  rwa [show q⁻¹ * back q m z = back q m (q⁻¹ * z) by simp only [back]; group] at this

theorem sat_eq_preimage {q : G} {U : Set G} (hU : Inv q U) :
    sat q U = QuotientGroup.mk ⁻¹' ((QuotientGroup.mk : G → G ⧸ Subgroup.zpowers q) '' U) := by
  ext z
  constructor
  · rintro ⟨m, hm⟩
    refine ⟨_, hm, QuotientGroup.eq.2 ⟨m, ?_⟩⟩
    change q ^ (m : ℤ) = _
    simp only [back, zpow_natCast, mul_inv_rev, inv_pow, inv_inv]
    rw [mul_comm, ← mul_assoc, mul_inv_cancel, one_mul]
  · rintro ⟨u, hu, h⟩
    obtain ⟨k, hk⟩ := QuotientGroup.eq.1 h
    have hz : z = q ^ k * u := by
      rw [show q ^ k = u⁻¹ * z from hk, mul_comm, mul_inv_cancel_left]
    obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
    · refine ⟨n, ?_⟩
      rw [hz, back, zpow_natCast, inv_pow, inv_mul_cancel_left]
      exact hu
    · refine subset_sat q U ?_
      rw [hz, zpow_neg, zpow_natCast, ← inv_pow]
      exact hU.back hu n

theorem inv_preimage (q : G) (D : Set (G ⧸ Subgroup.zpowers q)) :
    Inv q (QuotientGroup.mk ⁻¹' D) := by
  intro z hz
  have : ((q⁻¹ * z : G) : G ⧸ Subgroup.zpowers q) = z :=
    QuotientGroup.eq.2 ⟨1, by simp [mul_comm]⟩
  change ((q⁻¹ * z : G) : G ⧸ Subgroup.zpowers q) ∈ D
  rwa [this]

theorem mk_mul (q z : G) : ((q * z : G) : G ⧸ Subgroup.zpowers q) = z :=
  QuotientGroup.eq.2 ⟨-1, by simp [mul_comm]⟩

end Group

section Module

variable {R : Type*} [CommRing R] {E : Type*} [AddCommGroup E] [Module R E]

/-- `X` solves the pure equation `X(q z) = z^{-d} B X(z)` of slope `d` on the sector `U`. -/
def Solves (q : Rˣ) (U : Set Rˣ) (d : ℤ) (B : E ≃ₗ[R] E) (X : Rˣ → E) : Prop :=
  ∀ z, z ∈ U → q * z ∈ U → X (q * z) = ((z ^ (-d) : Rˣ) : R) • B (X z)

/-- The value at `z` of the solution whose value at `q^{-m} z` is that of `X`. -/
noncomputable def transport (q : Rˣ) (d : ℤ) (B : E ≃ₗ[R] E) (X : Rˣ → E) (m : ℕ) (z : Rˣ) : E :=
  ((spiralUnit q z m ^ (-d) : Rˣ) : R) • (B ^ m) (X (back q m z))

theorem transport_succ_mul (q : Rˣ) (d : ℤ) (B : E ≃ₗ[R] E) (X : Rˣ → E) (m : ℕ) (z : Rˣ) :
    transport q d B X (m + 1) (q * z) =
      ((z ^ (-d) : Rˣ) : R) • B (transport q d B X m z) := by
  simp only [transport, spiralUnit_succ_mul, back_succ_mul, map_smul, mul_zpow, Units.val_mul,
    mul_smul, pow_succ']
  rfl

theorem Solves.transport_succ {q : Rˣ} {U : Set Rˣ} (hU : Inv q U) {d : ℤ} {B : E ≃ₗ[R] E}
    {X : Rˣ → E} (h : Solves q U d B X) {z : Rˣ} {m : ℕ} (hz : back q m z ∈ U) :
    transport q d B X (m + 1) z = transport q d B X m z := by
  have hw : back q (m + 1) z ∈ U := by
    have := hU _ hz
    rwa [← back_succ, inv_mul_cancel_left] at this
  have h1 := h _ hw (by rwa [back_succ])
  rw [back_succ] at h1
  simp only [transport, h1, map_smul, smul_smul]
  rw [spiralUnit, Finset.prod_range_succ, mul_zpow, Units.val_mul, pow_succ]
  rfl

theorem Solves.transport_eq {q : Rˣ} {U : Set Rˣ} (hU : Inv q U) {d : ℤ} {B : E ≃ₗ[R] E}
    {X : Rˣ → E} (h : Solves q U d B X) {z : Rˣ} {m k : ℕ} (hz : back q m z ∈ U) (hk : m ≤ k) :
    back q k z ∈ U ∧ transport q d B X k z = transport q d B X m z := by
  induction k, hk using Nat.le_induction with
  | base => exact ⟨hz, rfl⟩
  | succ k _ ih =>
    refine ⟨?_, (h.transport_succ hU ih.1).trans ih.2⟩
    have := hU _ ih.1
    rwa [← back_succ, inv_mul_cancel_left] at this

theorem Solves.eq_transport {q : Rˣ} {W : Set Rˣ} {d : ℤ}
    {B : E ≃ₗ[R] E} {g : Rˣ → E} (h : Solves q W d B g) (hW : Inv q W) {z : Rˣ} (hz : z ∈ W)
    (m : ℕ) : g z = transport q d B g m z := by
  have := (h.transport_eq hW (z := z) (m := 0) (by rwa [back_zero]) (Nat.zero_le m)).2
  rw [this]
  simp only [transport, spiralUnit, back_zero, Finset.range_zero, Finset.prod_empty, one_zpow,
    Units.val_one, one_smul, pow_zero]
  rfl

/-- The extension is unique. -/
theorem Solves.eqOn_sat {q : Rˣ} {U : Set Rˣ} (hU : Inv q U) {d : ℤ} {B : E ≃ₗ[R] E}
    {g g' : Rˣ → E} (h : Solves q (sat q U) d B g) (h' : Solves q (sat q U) d B g')
    (he : Set.EqOn g g' U) : Set.EqOn g g' (sat q U) := by
  rintro z ⟨m, hm⟩
  rw [h.eq_transport (inv_sat hU) ⟨m, hm⟩ m, h'.eq_transport (inv_sat hU) ⟨m, hm⟩ m,
    transport, transport, he hm]

end Module

end MathlibExt.StokesLie
