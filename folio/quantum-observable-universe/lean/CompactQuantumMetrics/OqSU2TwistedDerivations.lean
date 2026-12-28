import CompactQuantumMetrics.OqSU2Characters
import CompactQuantumMetrics.HaarMomentKernel

/-!
# Twisted derivations of `O_q(SU(2))` and the jump of `Aut⊗(τ)` at `q = 1`

Consequences of the character classification (`OqSU2Characters.lean`), all over a generic
commutative ring or field, with no analysis and no empirical input.

## Twisted derivations (the "which character?" gap of `OqSU2Coproduct.lean`)

A left-invariant vector field of a covariant calculus is `X_φ = (id ⊗ φ)Δ` for a functional
`φ` with the twisted Leibniz rule `φ(xy) = φ(x) χ(y) + ε(x) φ(y)` (`leftInvOp_leibniz`).
`χ` must be a character, so by `char_eq_diagChar` it is `χ_u = (u, 0, 0, u⁻¹)` whenever
`q² − 1` is a unit: the twist is a point of the torus `Aut⊗(τ)`.

* `twistedDerivation_rels`: for twist `χ_u`, `φ(1) = 0`, `φ(δ) = −u⁻¹ φ(α)`,
  `(1 − q u) φ(β) = 0` and `(1 − q u) φ(γ) = 0`.
* `twistedDerivation_offDiag_forces`: over a field, a twisted derivation that is non-zero
  on `β` or on `γ` has `u = q⁻¹`. The off-diagonal fields of a calculus are therefore
  twisted by exactly the point `χ_{q⁻¹}` whose two-sided action is the Haar modular
  automorphism (`modularAut_eq_twoSided`). A diagonal (Cartan) field leaves `u` free.
* `twistedDerivation_ext`: twisted derivations agreeing on `α, β, γ, δ` are equal (the
  kernel of a twisted derivation is a subalgebra).
* `twistedDerivation_cartan_unique`: over a field, for `u ≠ q⁻¹, 1`, every `χ_u`-twisted
  derivation is `(φ(α)/(1 − u)) • (ε − χ_u)`. This settles the form of the Cartan functional:
  it is `(ε − χ_u)/c`, with only the twist `u` and the scale `c` free.
* `epsSubChar_pivotal_alpha`: at the pivotal twist, `(ε − χ_{q⁻¹})(α) = 1 − q⁻¹ = ħ_q`.
  At `u = q⁻¹` itself, `twistedDerivation_rels` and `twistedDerivation_ext` show a twisted
  derivation is determined by `φ(α), φ(β), φ(γ)`: at most three dimensions, the size of the
  3D covariant calculus. Existence of the off-diagonal ones is not proved here.

## Haar is fixed by its modular automorphism

* `haarState_modularAut`: `h ∘ σ = h` for `q² ≠ 1`, from `σ = L_{χ_{q⁻¹}} ∘ R_{χ_{q⁻¹}}` and
  one-sided invariance under every character.

## The classical limit is a jump of `Aut⊗(τ)`

* `points_jump_at_one`: over any field `K`, for every `ε ≠ 0` with `ε ≠ −2` no character of
  `O_{1+ε}(SU(2))` is non-zero on `β`, while `O_1(SU(2))` has one. The points of `Aut⊗(τ)`
  are the torus at every `q = 1 + ε` with `ε ≠ 0`, however small, and jump to a group
  containing a unipotent point at `q = 1`. Taking `K` non-archimedean (the surreals,
  `ε` infinitesimal) shows a standard part cannot recover the classical points: the classical
  limit passes through the Hopf algebra (the coend of `τ`), not through groups of points.

No empirical value enters any proof.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R]

section twisted

variable (q u : Rˣ)

/-- **Relations satisfied by a `χ_u`-twisted derivation.** If
`φ(xy) = φ(x) χ_u(y) + ε(x) φ(y)` for all `x, y`, then `φ(1) = 0`, `φ(δ) = −u⁻¹ φ(α)`, and
`(1 − q u) φ(β) = 0 = (1 − q u) φ(γ)`. -/
theorem twistedDerivation_rels (φ : OqSU2 R q →ₗ[R] R)
    (hφ : ∀ x y : OqSU2 R q,
      φ (x * y) = φ x * diagCharAlgHom q u y + counit q x * φ y) :
    φ 1 = 0 ∧
    φ (δ q) = -(((u⁻¹ : Rˣ) : R) * φ (α q)) ∧
    (1 - (q : R) * u) * φ (β q) = 0 ∧
    (1 - (q : R) * u) * φ (γ q) = 0 := by
  have hχα : diagCharAlgHom q u (α q) = (u : R) := by simp [diagCharAlgHom]
  have hχβ : diagCharAlgHom q u (β q) = 0 := by simp [diagCharAlgHom]
  have hχγ : diagCharAlgHom q u (γ q) = 0 := by simp [diagCharAlgHom]
  have hχδ : diagCharAlgHom q u (δ q) = ((u⁻¹ : Rˣ) : R) := by simp [diagCharAlgHom]
  have hεα : counit (R := R) q (α q) = 1 := by simp [counit, diagCharAlgHom]
  have hεβ : counit (R := R) q (β q) = 0 := by simp [counit, diagCharAlgHom]
  have hεγ : counit (R := R) q (γ q) = 0 := by simp [counit, diagCharAlgHom]
  have hεδ : counit (R := R) q (δ q) = 1 := by simp [counit, diagCharAlgHom]
  -- `φ(1) = φ(1)·1 + 1·φ(1)`
  have h1 : φ 1 = 0 := by
    have := hφ 1 1
    simp only [mul_one, map_one, one_mul] at this
    calc φ 1 = (φ 1 + φ 1) - φ 1 := by ring
      _ = φ 1 - φ 1 := by rw [← this]
      _ = 0 := sub_self _
  refine ⟨h1, ?_, ?_, ?_⟩
  · -- `αδ − q βγ = 1`, and `φ(βγ) = 0`.
    have hbg := hφ (β q) (γ q)
    rw [hχγ, hεβ] at hbg
    have had := hφ (α q) (δ q)
    rw [hχδ, hεα] at had
    have hdet := congrArg φ (rel_det_left (R := R) q)
    rw [map_sub, map_smul, smul_eq_mul, had, hbg, h1] at hdet
    linear_combination hdet
  · -- `αβ = q βα`.
    have hab := hφ (α q) (β q)
    rw [hχβ, hεα] at hab
    have hba := hφ (β q) (α q)
    rw [hχα, hεβ] at hba
    have hrel := congrArg φ (rel_ab (R := R) q)
    rw [map_smul, smul_eq_mul, hab, hba] at hrel
    linear_combination hrel
  · -- `αγ = q γα`.
    have hag := hφ (α q) (γ q)
    rw [hχγ, hεα] at hag
    have hga := hφ (γ q) (α q)
    rw [hχα, hεγ] at hga
    have hrel := congrArg φ (rel_ag (R := R) q)
    rw [map_smul, smul_eq_mul, hag, hga] at hrel
    linear_combination hrel

end twisted

section domain

variable {K : Type*} [CommRing K] (q u : Kˣ)

/-- **Off-diagonal fields are twisted by the pivotal point.** Over an integral
domain, a `χ_u`-twisted derivation that is non-zero on `β` or on `γ` has `u = q⁻¹`. -/
theorem twistedDerivation_offDiag_forces [NoZeroDivisors K] (φ : OqSU2 K q →ₗ[K] K)
    (hφ : ∀ x y : OqSU2 K q,
      φ (x * y) = φ x * diagCharAlgHom q u y + counit q x * φ y)
    (hoff : φ (β q) ≠ 0 ∨ φ (γ q) ≠ 0) : u = q⁻¹ := by
  obtain ⟨-, -, hb, hg⟩ := twistedDerivation_rels q u φ hφ
  have hqu : 1 - (q : K) * u = 0 := by
    rcases hoff with h | h
    · exact (mul_eq_zero.mp hb).resolve_right h
    · exact (mul_eq_zero.mp hg).resolve_right h
  exact eq_inv_of_mul_eq_one_right (Units.ext (by
    rw [Units.val_mul, Units.val_one]
    exact (sub_eq_zero.1 hqu).symm))

/-- **Haar is fixed by its modular automorphism**, `h ∘ σ = h`, if `q² - 1` is a unit. -/
theorem haarState_modularAut (hu : IsUnit ((q : K) ^ 2 - 1)) (x : OqSU2 K q) :
    haarState q (modularAut q x) = haarState q x := by
  rw [modularAut_eq_twoSided, AlgHom.comp_apply]
  exact (zeroWeightFunctional_leftTrans_char q _ hu _ _).trans
    (zeroWeightFunctional_rightTrans_char q _ hu _ _)

end domain

section jump

variable {K : Type*} [CommRing K]

/-- **The points of `Aut⊗(τ)` jump at `q = 1`.** For every unit `q` of a commutative ring `K`
such that `q² - 1` is a unit, every character of `O_q(SU(2))` vanishes on `β`; at `q = 1` there
is a character that does not. Over a field the condition is `q ≠ ±1`, and for `q = 1 + ε` over a
non-archimedean `K` it includes infinitesimal `ε`. -/
theorem points_jump_at_one [Nontrivial K] :
    (∀ (q : Kˣ), IsUnit ((q : K) ^ 2 - 1) →
      ∀ χ : OqSU2 K q →ₐ[K] K, χ (β q) = 0) ∧
    ∃ χ : OqSU2 K (1 : Kˣ) →ₐ[K] K, χ (β 1) ≠ 0 :=
  ⟨fun _ hu χ => (char_offdiag_zero hu χ).1, exists_nondiag_char_at_one⟩

end jump

section cartan

variable (q u : Rˣ)

/-- `ε − χ_u` is a `χ_u`-twisted derivation, for every `u`. -/
theorem epsSubChar_twisted (x y : OqSU2 R q) :
    ((counit q).toLinearMap - (diagCharAlgHom q u).toLinearMap) (x * y) =
      ((counit q).toLinearMap - (diagCharAlgHom q u).toLinearMap) x * diagCharAlgHom q u y +
        counit q x * ((counit q).toLinearMap - (diagCharAlgHom q u).toLinearMap) y := by
  simp only [LinearMap.sub_apply, AlgHom.toLinearMap_apply, map_mul]
  ring

/-- At the pivotal point `u = q⁻¹`, `(ε − χ_{q⁻¹})(α) = 1 − q⁻¹ = ħ_q`. -/
theorem epsSubChar_pivotal_alpha :
    ((counit q).toLinearMap - (diagCharAlgHom q q⁻¹).toLinearMap) (α q) =
      1 - (((q⁻¹ : Rˣ) : R)) := by
  simp [counit, diagCharAlgHom]

/-- Two `χ`-twisted derivations that agree on the four generators agree everywhere:
the kernel of a twisted derivation is a subalgebra. -/
theorem twistedDerivation_ext (χ : OqSU2 R q →ₐ[R] R) (φ ψ : OqSU2 R q →ₗ[R] R)
    (hφ : ∀ x y : OqSU2 R q, φ (x * y) = φ x * χ y + counit q x * φ y)
    (hψ : ∀ x y : OqSU2 R q, ψ (x * y) = ψ x * χ y + counit q x * ψ y)
    (hα : φ (α q) = ψ (α q)) (hβ : φ (β q) = ψ (β q))
    (hγ : φ (γ q) = ψ (γ q)) (hδ : φ (δ q) = ψ (δ q)) : φ = ψ := by
  set D := φ - ψ with hD
  have hDl : ∀ x y, D (x * y) = D x * χ y + counit q x * D y := by
    intro x y; simp only [hD, LinearMap.sub_apply, hφ, hψ]; ring
  have hD1 : D 1 = 0 := by
    have := hDl 1 1
    simp only [mul_one, map_one, one_mul] at this
    calc D 1 = (D 1 + D 1) - D 1 := by ring
      _ = D 1 - D 1 := by rw [← this]
      _ = 0 := sub_self _
  let S : Subalgebra R (OqSU2 R q) :=
    { carrier := {x | D x = 0}
      mul_mem' := by
        intro x y hx hy
        simp only [Set.mem_setOf_eq] at hx hy ⊢
        rw [hDl, hx, hy]; ring
      add_mem' := by
        intro x y hx hy
        simp only [Set.mem_setOf_eq] at hx hy ⊢
        rw [map_add, hx, hy, add_zero]
      algebraMap_mem' := by
        intro r
        simp only [Set.mem_setOf_eq]
        rw [Algebra.algebraMap_eq_smul_one, map_smul, hD1, smul_zero] }
  ext x
  have hx : x ∈ S := mem_of_gens S (by simp [S, hD, hα]) (by simp [S, hD, hβ])
    (by simp [S, hD, hγ]) (by simp [S, hD, hδ]) x
  have : D x = 0 := hx
  simpa [hD, sub_eq_zero] using this

end cartan

section cartanField

variable (q u : Rˣ)

/-- **Uniqueness of the Cartan functional.** Over a commutative ring, if `1 - q u` is not a zero
divisor and `1 - u` is a unit, every `χ_u`-twisted derivation is a scalar multiple of `ε − χ_u`:
`φ = φ(α) (1 − u)⁻¹ • (ε − χ_u)`. So the Cartan field of a covariant calculus is
`(ε − χ_u)/c` with one free scale `c`; only the twist `u` and `c` remain to be fixed. Over a field
the conditions are `u ≠ q⁻¹` and `u ≠ 1`. -/
theorem twistedDerivation_cartan_unique (hpiv : 1 - (q : R) * u ∈ nonZeroDivisors R)
    (h1 : IsUnit (1 - (u : R))) (φ : OqSU2 R q →ₗ[R] R)
    (hφ : ∀ x y : OqSU2 R q,
      φ (x * y) = φ x * diagCharAlgHom q u y + counit q x * φ y) :
    φ = (φ (α q) * Ring.inverse (1 - (u : R))) •
      ((counit q).toLinearMap - (diagCharAlgHom q u).toLinearMap) := by
  obtain ⟨-, hd, hb, hg⟩ := twistedDerivation_rels q u φ hφ
  have hb0 : φ (β q) = 0 := (mul_left_mem_nonZeroDivisors_eq_zero_iff hpiv).1 hb
  have hg0 : φ (γ q) = 0 := (mul_left_mem_nonZeroDivisors_eq_zero_iff hpiv).1 hg
  have h1' : (1 - (u : R)) * Ring.inverse (1 - (u : R)) = 1 := Ring.mul_inverse_cancel _ h1
  apply twistedDerivation_ext q (diagCharAlgHom q u) φ _ hφ
  · intro x y
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, AlgHom.toLinearMap_apply, map_mul,
      smul_eq_mul]
    ring
  · simp only [LinearMap.smul_apply, LinearMap.sub_apply, AlgHom.toLinearMap_apply, smul_eq_mul,
      counit, diagCharAlgHom, liftQuadruple_alpha, Units.val_one]
    linear_combination -φ (α q) * h1'
  · simp [counit, diagCharAlgHom, hb0]
  · simp [counit, diagCharAlgHom, hg0]
  · rw [hd]
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, AlgHom.toLinearMap_apply,
      smul_eq_mul, counit, diagCharAlgHom, liftQuadruple_delta, Units.val_one, inv_one]
    linear_combination (φ (α q) * ↑u⁻¹) * h1' +
      φ (α q) * Ring.inverse (1 - (u : R)) * u.mul_inv

end cartanField

/-- **Every item of the Cartan-functional page.** For every unit `u` the functional `ε − χ_u`
satisfies the twisted Leibniz rule `φ(xy) = φ(x) χ_u(y) + ε(x) φ(y)`. If `1 − q u` is not a zero
divisor and `1 − u` is a unit, the linear maps with this rule are exactly the scalar multiples of
`ε − χ_u`, and each such `φ` is `φ(α) / (1 − u) · (ε − χ_u)`. -/
theorem cartan_every_item (q u : Rˣ) :
    (∀ x y : OqSU2 R q,
      (counit q (x * y) - diagCharAlgHom q u (x * y)) =
        (counit q x - diagCharAlgHom q u x) * diagCharAlgHom q u y +
          counit q x * (counit q y - diagCharAlgHom q u y)) ∧
    (1 - (q : R) * u ∈ nonZeroDivisors R → IsUnit (1 - (u : R)) → ∀ φ : OqSU2 R q →ₗ[R] R,
      ((∀ x y : OqSU2 R q, φ (x * y) = φ x * diagCharAlgHom q u y + counit q x * φ y) →
        φ = (φ (α q) * Ring.inverse (1 - (u : R))) •
          ((counit q).toLinearMap - (diagCharAlgHom q u).toLinearMap)) ∧
      ((∀ x y : OqSU2 R q, φ (x * y) = φ x * diagCharAlgHom q u y + counit q x * φ y) ↔
        ∃ c : R, φ = c • ((counit q).toLinearMap - (diagCharAlgHom q u).toLinearMap))) := by
  refine ⟨fun x y => epsSubChar_twisted q u x y, fun hp h1 φ =>
    ⟨twistedDerivation_cartan_unique q u hp h1 φ, fun h =>
      ⟨_, twistedDerivation_cartan_unique q u hp h1 φ h⟩, ?_⟩⟩
  rintro ⟨c, rfl⟩ x y
  have e := epsSubChar_twisted q u x y
  simp only [LinearMap.smul_apply, smul_eq_mul]
  rw [e]
  ring

end QOU.AlgebraicSubstrate.OqSU2
