import Mathlib.Algebra.Star.Unitary
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Algebra.Basic
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# Rank-one projectors and the adjoint sphere: the algebra (ring-first)

Algebraic core of `prop:fai-projector-coadjoint-orbit-full`. `A` is a `K`-algebra with an
involution (think `End τ(V)` with the adjoint), carrying a trace `tr` with `tr 1 = 2`, a
determinant, a reference projector `ρ₀`, and the spectral facts of a two-dimensional
Hermitian space as hypotheses (`Fibre`). The one archimedean step, that `End` of a
two-dimensional complex inner product space is such a `Fibre`, is
`QOU.Transcendental.QuantumObservableUniverses.ProjectorOrbitFibre`.

No fractions: the traceless part is doubled, `J ρ = 2ρ − 1`, so the target set is
`{Y | Y* = Y, tr Y = 0, Y² = 1}` (twice the sphere `X² = ¼`).

* `J_mem_sym`, `J_injective`, `isProj_of_two_smul`, `J_conj` — `J` is an equivariant
  bijection from rank-one projectors onto the doubled sphere.
* `exists_su_conj`, `mem_orbit_iff` — `SU` acts transitively on rank-one projectors.
* `mem_stabilizer_iff` — the stabiliser of `ρ₀` is its commutant in `SU`.
* `projEquivQuotient` — rank-one projectors `≃ SU ⧸ T`.
* `traceless_sq`, `mem_sym_iff_traceForm` — a traceless self-adjoint `X` has
  `X² = μ²·1` and `tr X² = 2μ²`; the doubled sphere is `tr(Y²) = 2`.
* `traceForm_invariant`, `traceForm_definite` — the trace form is conjugation-invariant and
  definite on traceless self-adjoint elements.
-/

set_option autoImplicit false

namespace QOU.ProjectorOrbitAlgebra

/-- A two-dimensional Hermitian fibre, as algebraic data with its spectral facts. -/
structure Fibre (K A : Type*) [CommRing K] [StarRing K] [Ring A] [StarRing A] [Algebra K A]
    [StarModule K A] where
  tr : A → K
  tr_add : ∀ a b, tr (a + b) = tr a + tr b
  tr_smul : ∀ (k : K) a, tr (k • a) = k * tr a
  tr_one : tr 1 = 2
  tr_comm : ∀ a b, tr (a * b) = tr (b * a)
  two_cancel : ∀ a : A, (2 : K) • a = 0 → a = 0
  two_cancelK : ∀ k : K, 2 * k = 0 → k = 0
  det : A →* K
  proper : ∀ x : A, star x * x = 0 → x = 0
  rho0 : A
  rho0_idem : rho0 * rho0 = rho0
  rho0_sa : star rho0 = rho0
  rho0_tr : tr rho0 = 1
  det_phase : ∀ c : K, det (rho0 + c • (1 - rho0)) = c
  det_unitary : ∀ U ∈ unitary A, star (det U) * det U = 1
  /-- spectral theorem for projectors: every rank-one projector is a unitary conjugate of `ρ₀` -/
  spectral_proj : ∀ ρ : A, ρ * ρ = ρ → star ρ = ρ → tr ρ = 1 →
    ∃ U ∈ unitary A, U * rho0 * star U = ρ
  /-- spectral theorem for traceless self-adjoint elements -/
  spectral_traceless : ∀ X : A, star X = X → tr X = 0 →
    ∃ (μ : K) (Q : A), Q * Q = Q ∧ X = μ • ((2 : K) • Q - 1)

variable {K A : Type*} [CommRing K] [StarRing K] [Ring A] [StarRing A] [Algebra K A]
  [StarModule K A] (F : Fibre K A)

namespace Fibre

/-- Rank-one projectors. -/
def IsProj (ρ : A) : Prop := ρ * ρ = ρ ∧ star ρ = ρ ∧ F.tr ρ = 1

/-- The doubled sphere: traceless self-adjoint involutions. -/
def Sym (Y : A) : Prop := Y * Y = 1 ∧ star Y = Y ∧ F.tr Y = 0

theorem tr_sub (a b : A) : F.tr (a - b) = F.tr a - F.tr b := by
  have := F.tr_add (a - b) b; rw [sub_add_cancel] at this; rw [this]; ring

/-- The doubled traceless part. -/
def J (ρ : A) : A := (2 : K) • ρ - 1

theorem J_mem_sym (ρ : A) (h : F.IsProj ρ) : F.Sym (J (K := K) ρ) := by
  obtain ⟨hi, hh, ht⟩ := h
  refine ⟨?_, ?_, ?_⟩
  · unfold J
    have e : ((2 : K) • ρ - 1) * ((2 : K) • ρ - 1) = (4 : K) • (ρ * ρ) - (4 : K) • ρ + 1 := by
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
      module
    rw [e, hi]; module
  · rw [J, star_sub, star_smul, star_one, hh]; simp
  · rw [J, F.tr_sub, F.tr_smul, F.tr_one, ht]; ring

include F in
theorem J_injective : Function.Injective (J (K := K) (A := A)) := by
  intro a b h
  unfold J at h
  have : (2 : K) • (a - b) = 0 := by rw [smul_sub]; exact sub_eq_zero.2 (sub_left_injective h)
  exact sub_eq_zero.1 (F.two_cancel _ this)

/-- **The inverse direction:** a half of `1 + Y` is a rank-one projector. -/
theorem isProj_of_two_smul (Y ρ : A) (hY : F.Sym Y) (h2 : (2 : K) • ρ = 1 + Y) :
    F.IsProj ρ ∧ J (K := K) ρ = Y := by
  obtain ⟨hs, hh, ht⟩ := hY
  have hJ : J (K := K) ρ = Y := by rw [J, h2]; abel
  refine ⟨⟨?_, ?_, ?_⟩, hJ⟩
  · -- `4ρ² = (1 + Y)² = 2(1 + Y) = 4ρ`
    have e : (2 : K) • ((2 : K) • (ρ * ρ - ρ)) = 0 := by
      have : ((2 : K) • ρ) * ((2 : K) • ρ) = (2 : K) • ((2 : K) • ρ) := by
        rw [h2]; simp only [add_mul, mul_add, one_mul, mul_one, hs]; module
      rw [smul_mul_assoc, mul_smul_comm] at this
      rw [smul_sub, smul_sub, this]; simp
    exact sub_eq_zero.1 (F.two_cancel _ (F.two_cancel _ e))
  · have : (2 : K) • (star ρ - ρ) = 0 := by
      rw [smul_sub, show (2 : K) • star ρ = star ((2 : K) • ρ) by rw [star_smul]; simp,
        h2, star_add, star_one, hh]
      simp
    exact sub_eq_zero.1 (F.two_cancel _ this)
  · have := congrArg F.tr h2
    rw [F.tr_smul, F.tr_add, F.tr_one, ht] at this
    exact sub_eq_zero.1 (F.two_cancelK _ (by linear_combination this))

/-- **Equivariance** under unitary conjugation. -/
theorem J_conj (u : A) (hu : u ∈ unitary A) (ρ : A) :
    J (K := K) (u * ρ * star u) = u * J (K := K) ρ * star u := by
  have h1 : u * star u = 1 := unitary.mul_star_self_of_mem hu
  simp only [J, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, h1]

theorem isProj_conj (u : A) (hu : u ∈ unitary A) (ρ : A) (h : F.IsProj ρ) :
    F.IsProj (u * ρ * star u) := by
  obtain ⟨hi, hh, ht⟩ := h
  have h1 : star u * u = 1 := unitary.star_mul_self_of_mem hu
  refine ⟨?_, ?_, ?_⟩
  · calc u * ρ * star u * (u * ρ * star u) = u * (ρ * (star u * u) * ρ) * star u := by
          noncomm_ring
      _ = u * ρ * star u := by rw [h1, mul_one, hi]
  · rw [star_mul, star_mul, star_star, hh, mul_assoc]
  · rw [F.tr_comm, ← mul_assoc, h1, one_mul, ht]

theorem isProj_rho0 : F.IsProj F.rho0 := ⟨F.rho0_idem, F.rho0_sa, F.rho0_tr⟩

/-- The phase correction `D = ρ₀ + c (1 − ρ₀)`. -/
def phase (c : K) : A := F.rho0 + c • (1 - F.rho0)

theorem phase_unitary (c : K) (hc : star c * c = 1) : F.phase c ∈ unitary A := by
  have hs : star (F.phase c) = F.rho0 + star c • (1 - F.rho0) := by
    simp only [phase, star_add, star_smul, star_sub, star_one, F.rho0_sa]
  have hc2 : c * star c = 1 := by rw [mul_comm]; exact hc
  have hi := F.rho0_idem
  rw [unitary.mem_iff, hs]
  constructor
  · simp only [phase, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_sub, sub_mul,
      mul_one, one_mul, hi, sub_self, smul_zero, add_zero]
    rw [add_sub_cancel_left, smul_smul, hc2, one_smul]; abel
  · simp only [phase, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_sub, sub_mul,
      mul_one, one_mul, hi, sub_self, smul_zero, add_zero]
    rw [add_sub_cancel_left, smul_smul, hc, one_smul]; abel

theorem phase_fix (c : K) : F.phase c * F.rho0 * star (F.phase c) = F.rho0 := by
  have hi := F.rho0_idem
  simp only [phase, star_add, star_smul, star_sub, star_one, F.rho0_sa, add_mul, mul_add,
    smul_mul_assoc, mul_smul_comm, mul_sub, sub_mul, mul_one, one_mul, hi, sub_self,
    smul_zero, add_zero]

/-- `SU`: unitaries of determinant one. -/
def SU : Subgroup (unitary A) where
  carrier := {u | F.det (u : A) = 1}
  one_mem' := by simp
  mul_mem' := by
    intro a b ha hb
    simp only [Set.mem_setOf_eq, Submonoid.coe_mul, map_mul] at *
    rw [ha, hb, one_mul]
  inv_mem' := by
    intro a ha
    simp only [Set.mem_setOf_eq] at *
    have h : ((a⁻¹ : unitary A) : A) * (a : A) = 1 := by
      rw [← Submonoid.coe_mul, inv_mul_cancel, OneMemClass.coe_one]
    have := congrArg F.det h
    rw [map_mul, ha, mul_one, map_one] at this
    exact this

/-- **Transitivity of `SU`.** -/
theorem exists_su_conj (ρ : A) (h : F.IsProj ρ) :
    ∃ u ∈ F.SU, ρ = ((u : unitary A) : A) * F.rho0 * star ((u : unitary A) : A) := by
  obtain ⟨hi, hh, ht⟩ := h
  obtain ⟨U, hU, hUr⟩ := F.spectral_proj ρ hi hh ht
  set d := F.det U
  have hd : star d * d = 1 := F.det_unitary U hU
  have hc : star (star d) * star d = 1 := by rw [star_star, mul_comm]; exact hd
  refine ⟨⟨U * F.phase (star d), mul_mem hU (F.phase_unitary _ hc)⟩, ?_, ?_⟩
  · show F.det (U * F.phase (star d)) = 1
    rw [map_mul, phase, F.det_phase, mul_comm]; exact hd
  · show ρ = U * F.phase (star d) * F.rho0 * star (U * F.phase (star d))
    rw [star_mul]
    calc ρ = U * F.rho0 * star U := hUr.symm
      _ = U * (F.phase (star d) * F.rho0 * star (F.phase (star d))) * star U := by
          rw [F.phase_fix]
      _ = _ := by noncomm_ring

/-- Elements of `A`, as the space `SU` acts on by conjugation. -/
@[ext] structure Op (A : Type*) where
  val : A

/-- `SU` acts by conjugation. -/
instance conjAction : MulAction F.SU (Op A) where
  smul u X := ⟨((u : unitary A) : A) * X.val * star ((u : unitary A) : A)⟩
  one_smul X := by ext1; show (1 : A) * X.val * star (1 : A) = X.val; simp
  mul_smul u v X := by
    ext1
    show (((u * v : F.SU) : unitary A) : A) * X.val * star (((u * v : F.SU) : unitary A) : A)
      = ((u : unitary A) : A) * (((v : unitary A) : A) * X.val *
          star ((v : unitary A) : A)) * star ((u : unitary A) : A)
    simp only [Subgroup.coe_mul, Submonoid.coe_mul, star_mul]; noncomm_ring

theorem smul_val (u : F.SU) (X : Op A) :
    (u • X).val = ((u : unitary A) : A) * X.val * star ((u : unitary A) : A) := rfl

/-- **The orbit of `ρ₀` is the set of rank-one projectors.** -/
theorem mem_orbit_iff (ρ : A) : Op.mk ρ ∈ MulAction.orbit F.SU (Op.mk F.rho0) ↔ F.IsProj ρ := by
  constructor
  · rintro ⟨u, hu⟩
    have : ρ = ((u : unitary A) : A) * F.rho0 * star ((u : unitary A) : A) := by
      have := congrArg Op.val hu; rw [smul_val] at this; exact this.symm
    rw [this]; exact F.isProj_conj _ (u : unitary A).2 _ F.isProj_rho0
  · intro h
    obtain ⟨u, hu, he⟩ := F.exists_su_conj ρ h
    exact ⟨⟨u, hu⟩, by ext1; rw [smul_val]; exact he.symm⟩

/-- **The stabiliser of `ρ₀` is its commutant.** -/
theorem mem_stabilizer_iff (u : F.SU) :
    u ∈ MulAction.stabilizer F.SU (Op.mk F.rho0) ↔
      ((u : unitary A) : A) * F.rho0 = F.rho0 * ((u : unitary A) : A) := by
  set U : A := ((u : unitary A) : A)
  have h1 : star U * U = 1 := unitary.star_mul_self_of_mem (u : unitary A).2
  have h2 : U * star U = 1 := unitary.mul_star_self_of_mem (u : unitary A).2
  rw [MulAction.mem_stabilizer_iff, Op.ext_iff, smul_val]
  show U * F.rho0 * star U = F.rho0 ↔ _
  constructor
  · intro h
    calc U * F.rho0 = U * F.rho0 * (star U * U) := by rw [h1, mul_one]
      _ = F.rho0 * U := by rw [← mul_assoc, h]
  · intro h; rw [h, mul_assoc, h2, mul_one]

/-- **`ℙ(V) ≅ SU/T`**, `T` the stabiliser of `ρ₀`. -/
noncomputable def projEquivQuotient :
    {ρ : A // F.IsProj ρ} ≃ F.SU ⧸ MulAction.stabilizer F.SU (Op.mk F.rho0) :=
  (Equiv.mk (α := {ρ : A // F.IsProj ρ}) (β := MulAction.orbit F.SU (Op.mk F.rho0))
    (fun ρ => ⟨Op.mk ρ.1, (F.mem_orbit_iff ρ.1).2 ρ.2⟩)
    (fun X => ⟨X.1.val, (F.mem_orbit_iff X.1.val).1 X.2⟩)
    (fun _ => rfl) (fun _ => rfl)).trans
    (MulAction.orbitEquivQuotientStabilizer F.SU (Op.mk F.rho0))

/-- **A traceless self-adjoint element squares to a scalar:** `X = μ(2Q − 1)` gives
`X² = μ²·1` and `tr X² = 2μ²`. -/
theorem traceless_sq (X : A) (hh : star X = X) (ht : F.tr X = 0) :
    ∃ μ : K, X * X = (μ * μ) • (1 : A) ∧ F.tr (X * X) = 2 * (μ * μ) := by
  obtain ⟨μ, Q, hQ, rfl⟩ := F.spectral_traceless X hh ht
  have hsq : (μ • ((2 : K) • Q - 1)) * (μ • ((2 : K) • Q - 1)) = (μ * μ) • (1 : A) := by
    simp only [smul_mul_assoc, mul_smul_comm, sub_mul, mul_sub, mul_one, one_mul, hQ,
      smul_smul]
    module
  refine ⟨μ, hsq, ?_⟩
  rw [hsq, F.tr_smul, F.tr_one]; ring

/-- **The doubled sphere is `tr(Y²) = 2`** among traceless self-adjoint elements. -/
theorem mem_sym_iff_traceForm (Y : A) (hh : star Y = Y) (ht : F.tr Y = 0) :
    F.Sym Y ↔ F.tr (Y * Y) = 2 := by
  obtain ⟨μ, hsq, htr⟩ := F.traceless_sq Y hh ht
  constructor
  · rintro ⟨h, -, -⟩; rw [h, F.tr_one]
  · intro h
    refine ⟨?_, hh, ht⟩
    have : μ * μ = 1 := by
      have := F.two_cancelK (μ * μ - 1) (by linear_combination htr.symm.trans h)
      linear_combination this
    rw [hsq, this, one_smul]

/-- **The trace form is invariant under unitary conjugation.** -/
theorem traceForm_invariant (u : A) (hu : u ∈ unitary A) (X Y : A) :
    F.tr ((u * X * star u) * (u * Y * star u)) = F.tr (X * Y) := by
  have h1 : star u * u = 1 := unitary.star_mul_self_of_mem hu
  have e : (u * X * star u) * (u * Y * star u) = u * (X * (star u * u) * Y) * star u := by
    noncomm_ring
  rw [e, h1, mul_one, F.tr_comm, ← mul_assoc, h1, one_mul]

/-- **The trace form is definite** on traceless self-adjoint elements. -/
theorem traceForm_definite (X : A) (hh : star X = X) (ht : F.tr X = 0)
    (h0 : F.tr (X * X) = 0) : X = 0 := by
  obtain ⟨μ, hsq, htr⟩ := F.traceless_sq X hh ht
  have hμ : μ * μ = 0 := F.two_cancelK _ (by rw [← htr, h0])
  rw [hμ, zero_smul] at hsq
  exact F.proper X (by rw [hh, hsq])

end Fibre

end QOU.ProjectorOrbitAlgebra
