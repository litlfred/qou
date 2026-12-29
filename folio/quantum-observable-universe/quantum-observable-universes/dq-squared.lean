import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring
import MathlibExt.SymplecticLefschetz


/-!
# QOU.dq_squared — Non-vanishing of dq² (archimedean form)

The q-deformed exterior derivative satisfies:

  dq²(α) = q⁻¹(1 - q⁻¹) dθ ∧ ℒ_ξ α

Thus dq² = 0 iff q = 1 or α is Reeb-invariant.

LaTeX label: `prop:dq-squared`

## References

- [leitner2026] §1-quantum-observable-universe/dq-squared

**Base ring** (AGENTS.md §7c): the archimedean realisation of the
categorical `prop:categorical-dq-squared` obstruction. The formula
`q⁻¹(1 - q⁻¹) · dθ · ℒ_ξ α` needs the modulus to be invertible, so `q` is
carried as a **unit** `q : Rˣ` over a generic `{R : Type*} [CommRing R]`
and `↑q⁻¹` is a `Units` coercion — no field, no ring inverse. (Carrying the
unit *replaces* the old `q : R` plus `q_ne_zero` field: over a domain the
two are the same datum.)

The vanishing **iff** additionally needs `[IsDomain R]`, and that hypothesis
is genuine rather than technical: the forward direction reads off a factor
from a vanishing product. Over `ℤ/6` the statement is FALSE — take
`q = 5` (a unit, `q⁻¹ = 5`), `dθ = 3 ≠ 0`, `ℒ_ξ α = 3 ≠ 0`; then
`q⁻¹(1 − q⁻¹) = 5·(−4) = 4` and `4·3·3 = 36 = 0`, yet `q ≠ 1` and
`ℒ_ξ α ≠ 0`. `ℤ[q, q⁻¹]` *is* a domain, so the substrate ring qualifies;
a field is not needed.

The "archimedean" qualifier names the *geometric interpretation*
(`ω_V ↦ dθ` the symplectic form, `[ξ, α] ↦ ℒ_ξ α` the Lie derivative) of
the same algebraic identity; the `q = 1` disjunct is an algebraic fact, not
the archimedean `0 < q`. Specialise via `ι : R → ℝ, q ↦ q₀` for numerical
evaluation.

**Design note.** The obstruction `dqSquared` is a `def` of the data,
*not* a free structure field (a free field would be logically
independent of the inputs, making the vanishing iff vacuous).
-/

namespace QOU

/-- **Archimedean dq² data**: substrate `q` (as a unit — the invertibility
    witness is the unit structure itself), the Lie-derivative value `ℒ_ξ α`,
    and the Levi form `dθ`. -/
-- Ref: [leitner2026] §1
structure ArchimedeanDqSquared (R : Type*) [CommRing R] where
  /-- The substrate parameter q, carried as a unit (algebraic
      invertibility — not the archimedean `0 < q`). -/
  q : Rˣ
  /-- The Lie derivative value ℒ_ξ α (scalar representative). -/
  lie_deriv : R
  /-- The Levi form value dθ(·, ·) (scalar representative). -/
  levi_form : R

variable {R : Type*} [CommRing R]

/-- The archimedean dq² value: `dq²(α) = q⁻¹(1 - q⁻¹) · dθ · ℒ_ξ α`.
    Defined as a function of the data so the vanishing theorem is
    non-vacuous. -/
-- Ref: [leitner2026] §1
def ArchimedeanDqSquared.dqSquared (d : ArchimedeanDqSquared R) : R :=
  (↑d.q⁻¹ : R) * (1 - (↑d.q⁻¹ : R)) * d.levi_form * d.lie_deriv

/-- **Non-vanishing of dq²** (archimedean statement of `prop:dq-squared`).

    For a nondegenerate Levi form (`dθ ≠ 0`), `dq²(α) = 0 ⟺ q = 1 ∨ ℒ_ξ α = 0`:
    the q-deformed de Rham operator fails to be a cochain differential away
    from the classical limit `q = 1`, except on Reeb-invariant forms. This
    is the decl named by the content block's `lean.ref`.

    `[IsDomain R]` is essential, not cosmetic — see the module docstring for
    the `ℤ/6` counterexample without it. -/
-- Ref: [leitner2026] §1
theorem dq_squared [IsDomain R] (d : ArchimedeanDqSquared R)
    (h_levi : d.levi_form ≠ 0) :
    d.dqSquared = 0 ↔ (d.q = 1 ∨ d.lie_deriv = 0) := by
  unfold ArchimedeanDqSquared.dqSquared
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h1 | hlie
    · rcases mul_eq_zero.mp h1 with h2 | hlevi
      · rcases mul_eq_zero.mp h2 with hinv0 | hsub
        · exact absurd hinv0 (Units.ne_zero _)
        · left
          have hinv : (↑d.q⁻¹ : R) = 1 := (sub_eq_zero.mp hsub).symm
          exact inv_eq_one.mp (Units.val_eq_one.mp hinv)
      · exact absurd hlevi h_levi
    · right; exact hlie
  · intro h
    rcases h with hq1 | hlie
    · rw [hq1]; simp
    · rw [hlie]; ring

/-- dq² vanishes on Reeb-invariant forms. -/
-- Ref: [leitner2026] §1
theorem dq_squared_zero_reeb_invariant (d : ArchimedeanDqSquared R)
    (h : d.lie_deriv = 0) : d.dqSquared = 0 := by
  unfold ArchimedeanDqSquared.dqSquared
  rw [h]; ring

/-- dq² vanishes at q = 1 (classical limit). -/
-- Ref: [leitner2026] §1
theorem dq_squared_zero_classical (d : ArchimedeanDqSquared R)
    (hq : d.q = 1) : d.dqSquared = 0 := by
  unfold ArchimedeanDqSquared.dqSquared
  rw [hq]; simp

/-- On horizontal ℒ_ξ-invariant forms, dq defines a cochain complex. -/
-- Ref: [leitner2026] §1
theorem dq_cochain_on_invariant (d : ArchimedeanDqSquared R)
    (h : d.lie_deriv = 0) : d.dqSquared = 0 :=
  dq_squared_zero_reeb_invariant d h


/-! ## The operator computation

The scalar model above takes the formula for `d_q²` as its definition. The
declarations below prove the formula: in any `R`-algebra of operators on forms,
from `d² = 0`, `Θ ∧ Θ = 0`, `[d, 𝓛_ξ] = 0`, `𝓛_ξ Θ = 0` and Leibniz. -/


/-- The operators of the archimedean `d_q` computation, as elements of an
`R`-algebra `E` (for example `Module.End R Ω•(M)`): `d` the exterior
derivative, `e = Θ ∧ (−)`, `L = 𝓛_ξ` and `w = dΘ ∧ (−)`. The fields are the
identities the narrative proof uses: `d² = 0`, `Θ ∧ Θ = 0`, Cartan's
`[d, 𝓛_ξ] = 0`, `𝓛_ξ Θ = 0`, and the Leibniz rule `d(Θ ∧ α) = dΘ ∧ α − Θ ∧ dα`. -/
structure ContactOperators (E : Type*) [Ring E] where
  d : E
  e : E
  L : E
  w : E
  d_sq : d * d = 0
  e_sq : e * e = 0
  d_L : d * L = L * d
  e_L : e * L = L * e
  leibniz : d * e + e * d = w

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- The deformed differential `d_q = a d + b Θ ∧ 𝓛_ξ`. -/
def ContactOperators.dq (c : ContactOperators E) (a b : R) : E :=
  a • c.d + b • (c.e * c.L)

/-- **`d_q² = a b · dΘ ∧ 𝓛_ξ`** for any scalars `a, b`: the squares of the two
pieces vanish and the cross terms combine through Leibniz into `dΘ ∧ 𝓛_ξ`. -/
theorem ContactOperators.dq_sq (c : ContactOperators E) (a b : R) :
    c.dq a b * c.dq a b = (a * b) • (c.w * c.L) := by
  have h1 : c.e * c.L * c.d = c.e * c.d * c.L := by rw [mul_assoc, ← c.d_L, ← mul_assoc]
  have h2 : c.e * c.L * (c.e * c.L) = 0 := by
    rw [← mul_assoc, mul_assoc c.e, ← c.e_L, ← mul_assoc, c.e_sq, zero_mul, zero_mul]
  have h3 : c.d * (c.e * c.L) + c.e * c.d * c.L = c.w * c.L := by
    rw [← mul_assoc, ← add_mul, c.leibniz]
  simp only [ContactOperators.dq, add_mul, mul_add, smul_mul_smul_comm, c.d_sq, h1, h2,
    smul_zero, zero_add, add_zero]
  rw [mul_comm b a, ← smul_add, add_comm, h3]

/-- With `a = q⁻¹`, `b = 1 − q⁻¹` for a unit `q`: the archimedean formula
`d_q² = q⁻¹(1 − q⁻¹) · dΘ ∧ 𝓛_ξ`. -/
theorem dq_squared_operator (c : ContactOperators E) (q : Rˣ) :
    c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) * c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹)
      = ((↑q⁻¹ : R) * (1 - ↑q⁻¹)) • (c.w * c.L) :=
  c.dq_sq _ _

/-- At `q = 1` the coefficient vanishes, so `d_q² = 0`. -/
theorem dq_squared_operator_classical (c : ContactOperators E) :
    c.dq ((↑(1 : Rˣ)⁻¹ : R)) (1 - ↑(1 : Rˣ)⁻¹) * c.dq ((↑(1 : Rˣ)⁻¹ : R)) (1 - ↑(1 : Rˣ)⁻¹)
      = 0 := by
  rw [dq_squared_operator]; simp

/-- On a Reeb-invariant form (`𝓛_ξ α = 0`), `d_q² α = 0` for every `q`. -/
theorem dq_squared_operator_reeb_invariant {M : Type*} [AddCommGroup M] [Module E M] [Module R M]
    [IsScalarTower R E M] (c : ContactOperators E) (q : Rˣ) (α : M) (hα : c.L • α = 0) :
    (c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) * c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹)) • α = 0 := by
  rw [dq_squared_operator, smul_assoc, mul_smul c.w c.L α, hα, smul_zero, smul_zero]

/-- **Converse, under injectivity of `dΘ ∧ (−)` on `𝓛_ξ α`.** Over a domain, with
`Ω` torsion-free, if `q ≠ 1` and wedging with `dΘ` is injective on `𝓛_ξ α`, then
`d_q² α = 0` forces `𝓛_ξ α = 0`. The injectivity is the hypothesis the
statement names: it holds on horizontal forms of degree below `½ rank H` by the
Lefschetz property of the symplectic form `dΘ` on `H`. -/
theorem dq_squared_operator_converse [IsDomain R] {M : Type*} [AddCommGroup M] [Module E M] [Module R M]
    [IsScalarTower R E M] [NoZeroSMulDivisors R M] (c : ContactOperators E) (q : Rˣ)
    (hq : q ≠ 1) (α : M) (hinj : c.w • (c.L • α) = 0 → c.L • α = 0)
    (h : (c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) * c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹)) • α = 0) :
    c.L • α = 0 := by
  rw [dq_squared_operator, smul_assoc, mul_smul c.w c.L α] at h
  apply hinj
  have hab : ((↑q⁻¹ : R) * (1 - ↑q⁻¹)) ≠ 0 := by
    refine mul_ne_zero (Units.ne_zero _) ?_
    intro h0
    apply hq
    have : ((q⁻¹ : Rˣ) : R) = 1 := (sub_eq_zero.mp h0).symm
    exact inv_eq_one.mp (Units.val_eq_one.mp this)
  exact (eq_zero_or_eq_zero_of_smul_eq_zero h).resolve_left hab

open MathlibExt.SymplecticLefschetz in
/-- **Converse in low degree.** Suppose the horizontal covectors `V` have a Darboux
frame `B` of rank `2n` for `dΘ`, the horizontal forms embed in `Ω` by `φ`, and
wedging with `dΘ` restricts to them as `ω ∧ (−)`. Over a domain containing `ℚ`, if
`q ≠ 1` and `𝓛_ξ α` is horizontal of degree `k < n`, then `d_q² α = 0` forces
`𝓛_ξ α = 0`. The injectivity that `dq_squared_operator_converse` assumes is
supplied by `Darboux.omega_mul_injective_of_rat`. -/
theorem dq_squared_operator_converse_of_degree [IsDomain R] [Algebra ℚ R]
    {V ι M : Type*} [AddCommGroup V] [Module R V] [Fintype ι] [DecidableEq ι]
    [AddCommGroup M] [Module E M] [Module R M] [IsScalarTower R E M] [NoZeroSMulDivisors R M]
    (B : Darboux R V ι) (c : ContactOperators E) (q : Rˣ) (hq : q ≠ 1)
    (φ : ExteriorAlgebra R V →ₗ[R] M) (hφ : Function.Injective φ)
    (hw : ∀ x, c.w • φ x = φ (B.omega * x))
    (α : M) {k : ℕ} (hk : k < Fintype.card ι) {x : ExteriorAlgebra R V} (hx : x ∈ deg R V k)
    (hL : c.L • α = φ x)
    (h : (c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) * c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹)) • α = 0) :
    c.L • α = 0 := by
  refine dq_squared_operator_converse c q hq α (fun h0 => ?_) h
  rw [hL, hw] at h0
  rw [hL, B.omega_mul_injective_of_rat hk hx (hφ (h0.trans (map_zero φ).symm)), map_zero]

/-- **Every item of `prop:dq-squared`.** The formula for `d_q²`; `d_q² = 0` at `q = 1`; `d_q² α = 0`
for a Reeb-invariant form; the converse over a domain when `Ω` has no torsion and wedging with `dΘ`
is injective on `𝓛_ξ α`; and that injectivity in degree `k < n` for a Darboux frame of rank `2n`. -/
theorem dq_squared_every_item {M V ι : Type*} [AddCommGroup M] [Module E M] [Module R M]
    [IsScalarTower R E M] [AddCommGroup V] [Module R V] [Fintype ι] [DecidableEq ι]
    (c : ContactOperators E) (q : Rˣ) :
    c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) * c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹)
        = ((↑q⁻¹ : R) * (1 - ↑q⁻¹)) • (c.w * c.L) ∧
    (q = 1 → c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) * c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) = 0) ∧
    (∀ α : M, c.L • α = 0 →
      (c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) * c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹)) • α = 0) ∧
    (IsDomain R → NoZeroSMulDivisors R M → q ≠ 1 → ∀ α : M,
      (c.w • (c.L • α) = 0 → c.L • α = 0) →
      (c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹) * c.dq (↑q⁻¹ : R) (1 - ↑q⁻¹)) • α = 0 → c.L • α = 0) ∧
    (∀ [Algebra ℚ R] (B : MathlibExt.SymplecticLefschetz.Darboux R V ι)
      (φ : ExteriorAlgebra R V →ₗ[R] M), Function.Injective φ →
      (∀ x, c.w • φ x = φ (B.omega * x)) → ∀ (α : M) (k : ℕ), k < Fintype.card ι →
      ∀ x ∈ MathlibExt.SymplecticLefschetz.deg R V k, c.L • α = φ x →
      c.w • (c.L • α) = 0 → c.L • α = 0) := by
  refine ⟨dq_squared_operator c q, ?_, dq_squared_operator_reeb_invariant c q, ?_, ?_⟩
  · rintro rfl
    exact dq_squared_operator_classical c
  · intro _ _ hq α hinj h
    exact dq_squared_operator_converse c q hq α hinj h
  · intro _ B φ hφ hw α k hk x hx hL h0
    rw [hL, hw] at h0
    rw [hL, B.omega_mul_injective_of_rat hk hx (hφ (h0.trans (map_zero φ).symm)), map_zero]

end QOU
