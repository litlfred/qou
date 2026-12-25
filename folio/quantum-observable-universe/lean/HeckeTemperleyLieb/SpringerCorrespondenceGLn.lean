import HeckeTemperleyLieb.Specht
import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.RingTheory.Nilpotent.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Springer's theorem for `GL_n` (Shoji's survey, Theorem 2.1)

-- Ref: [arxiv-1909.06744v1] T. Shoji, *Springer correspondence for symmetric spaces* (survey),
--   Thm 2.1, §2, p. 3 (`sec-002-2-springer-correspondence-for-gln.md` l. 12–75).
-- Ref: [springer1976] T. A. Springer, *Trigonometric sums, Green functions of finite groups
--   and representations of Weyl groups*, Invent. Math. 36 (1976) — where it is proved.

## Scope modelled

`k` algebraically closed of characteristic `p ≥ 0`, `ℓ ≠ p` prime, coefficients `Q̄_ℓ`,
`G = GL_n(k)`, `W ≅ S_n`. For unipotent `x`, `𝓑_x = {gB : g⁻¹xg ∈ B}` is the Springer fibre and
`d_x = dim 𝓑_x`. The theorem: (i) each `H^i(𝓑_x, Q̄_ℓ)` is an `S_n`-module; (ii) `H^{2d_x}` is
irreducible; (iii) `x ↦ H^{2d_x}(𝓑_x)` induces a bijection `G_uni/∼_G → S_n^∧`; (iv) for
`x ∈ O_λ`, `H^{2d_x}(𝓑_x) ≅ V_λ`.

## What Mathlib has, and what is a named hypothesis

Mathlib has `LinearMap.GeneralLinearGroup k (Fin n → k)`, `IsAlgClosed`, `ℚ_[ℓ]`, `AlgebraicClosure`, `Representation` and
`YoungDiagram`; the corpus has the Specht modules `S^μ ⊆ M^μ`
(`QOU.BraidKnot.Specht.SpechtSubmodule`, with `S^{(n)}` trivial and `S^{(1^n)}` the sign, which
is exactly Shoji's normalisation of `V_λ` in (2.1)). Mathlib lacks étale cohomology with `Q̄_ℓ`
coefficients, the flag variety, Springer fibres and the Springer action. `SpringerData` carries
them: for each unipotent `x` a dimension `d_x`, graded finite-dimensional `Q̄_ℓ`-spaces
`H x i` with an `S_n`-action (this is clause (i), built into the data), and the structural
properties Mathlib can express: vanishing above degree `2d_x`, non-zero top degree, invariance
under conjugation (`𝓑_{gxg⁻¹} ≅ 𝓑_x` equivariantly), and `d_1 = n(n−1)/2` (`𝓑_1 = 𝓑`).
`SpringerThm21` states (ii)–(iv) relative to any such data; it is a `def … : Prop`.

**Vacuity.** No clause of `SpringerThm21` is satisfied by a degenerate instance: (ii) and
the surjectivity half of (iii) need every irreducible of `S_n`, in particular `S^μ` for all
`p(n)` shapes, to occur as a top cohomology, and (iv) pins each one to its Jordan type. A wrong
instance makes the Prop false, not trivially true.

## Readings chosen

* `O_λ` is the class of Jordan type `λ`: Jordan blocks of sizes `λ_i`, i.e. (`HasJordanType`)
  `rank (x − 1)^j = n − Σ_{c<j} λ'_c` for every `j`, where `λ'_c` is the length of column `c`.
* "Irreducible" is: non-zero, and no `S_n`-stable subspace other than `0` and the whole.
* `S_n^∧` (iso classes of irreducibles) is quantified over finite-dimensional
  `Q̄_ℓ`-representations in `Type`.
* `V_λ ≅ S^λ` is read through the corpus Specht module, `S_n` acting on `M^λ` through
  `Fin n ≃ Fin |λ|`.

Proved here: `conj_unipotent`, and `hasJordanType_conj` (conjugate unipotents have the same
Jordan type), which is what makes (iii) and (iv) compatible.

## Base ring (§7c)

`GL_n(k)`, unipotent elements, conjugation and `hasJordanType_conj` are over any commutative ring
`k`. `SpringerData` and `SpringerThm21` take for `k` the algebraically closed field of the source. Cohomology and representations
are over a field `C` standing for `Q̄_ℓ`, `ℓ ≠ char k` (the `ell` fields): `C` is any
algebraically closed field of characteristic `0`, and the source's statement is the instance
`C = AlgebraicClosure ℚ_[ℓ]`. `C` is a parameter rather than that closure only because
`Mathlib.NumberTheory.Padics.PadicNumbers` is not among the restored Mathlib oleans in this
build; nothing in the statement uses more of `Q̄_ℓ` than "algebraically closed of
characteristic `0`" (the source itself remarks `Q̄_ℓ ≃ ℂ`).
-/

namespace QOU.Springer

open QOU.BraidKnot.Specht Module

section Ring

/-! `GL_n`, unipotent elements and conjugation make sense over any commutative ring. -/

variable (k : Type) [CommRing k] (n : ℕ)

/-- `GL_n(k)`, the units of `End(k^n)`. -/
abbrev GLn : Type := LinearMap.GeneralLinearGroup k (Fin n → k)

/-- The unipotent elements of `GL_n(k)`. -/
def Unipotent : Type := {x : GLn k n // IsNilpotent ((x : End k (Fin n → k)) - 1)}

variable {k n}

lemma conj_sub_one (g x : GLn k n) :
    ((g * x * g⁻¹ : GLn k n) : End k (Fin n → k)) - 1 =
      (g : End k (Fin n → k)) * ((x : End k (Fin n → k)) - 1) *
        ((g⁻¹ : GLn k n) : End k (Fin n → k)) := by
  rw [Units.val_mul, Units.val_mul, mul_sub, sub_mul, mul_one, Units.mul_inv]

lemma conj_pow_sub_one (g x : GLn k n) (j : ℕ) :
    (((g * x * g⁻¹ : GLn k n) : End k (Fin n → k)) - 1) ^ j =
      (g : End k (Fin n → k)) * ((x : End k (Fin n → k)) - 1) ^ j *
        ((g⁻¹ : GLn k n) : End k (Fin n → k)) := by
  rw [conj_sub_one, Units.conj_pow]

/-- Conjugates of unipotents are unipotent. -/
theorem conj_unipotent (g : GLn k n) (x : Unipotent k n) :
    IsNilpotent (((g * x.1 * g⁻¹ : GLn k n) : End k (Fin n → k)) - 1) := by
  obtain ⟨j, hj⟩ := x.2
  exact ⟨j, by rw [conj_pow_sub_one, hj, mul_zero, zero_mul]⟩

/-- The conjugation action `x ↦ g x g⁻¹` on unipotents. -/
def conjU (g : GLn k n) (x : Unipotent k n) : Unipotent k n :=
  ⟨g * x.1 * g⁻¹, conj_unipotent g x⟩

/-- The identity is unipotent. -/
def Unipotent.one : Unipotent k n := ⟨1, ⟨1, by simp⟩⟩

/-- `x ∈ O_μ`: the Jordan blocks of `x` have the row lengths of `μ`, i.e.
`rank (x − 1)^j = n − (number of cells of μ in its first j columns)`. -/
def HasJordanType (x : Unipotent k n) (μ : YoungDiagram) : Prop :=
  μ.card = n ∧ ∀ j : ℕ,
    finrank k (LinearMap.range (((x.1 : End k (Fin n → k)) - 1) ^ j)) =
      n - ∑ c ∈ Finset.range j, μ.colLen c

/-- **Conjugate unipotents have the same Jordan type.** -/
theorem hasJordanType_conj (g : GLn k n) {x : Unipotent k n} {μ : YoungDiagram}
    (h : HasJordanType x μ) : HasJordanType (conjU g x) μ := by
  refine ⟨h.1, fun j => ?_⟩
  rw [← h.2 j]
  show finrank k (LinearMap.range ((((g * x.1 * g⁻¹ : GLn k n) : End k (Fin n → k)) - 1) ^ j)) = _
  erw [conj_pow_sub_one]
  have hr : LinearMap.range ((g : End k (Fin n → k)) * ((x.1 : End k (Fin n → k)) - 1) ^ j *
      ((g⁻¹ : GLn k n) : End k (Fin n → k))) =
      (LinearMap.range (((x.1 : End k (Fin n → k)) - 1) ^ j)).map (g : End k (Fin n → k)) := by
    ext v
    constructor
    · rintro ⟨w, rfl⟩
      exact ⟨_, ⟨((g⁻¹ : GLn k n) : End k (Fin n → k)) w, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨w, rfl⟩, rfl⟩
      refine ⟨(g : End k (Fin n → k)) w, ?_⟩
      have h1 : ((g⁻¹ : GLn k n) : End k (Fin n → k)) ((g : End k (Fin n → k)) w) = w :=
        LinearMap.congr_fun (Units.inv_mul g) w
      simp only [Module.End.mul_apply, h1]
  rw [hr]
  exact LinearEquiv.finrank_map_eq (LinearMap.GeneralLinearGroup.generalLinearEquiv k _ g) _

end Ring

/-- Two representations of one group are isomorphic. -/
def RepEquivalent {C G V W : Type} [CommRing C] [Group G] [AddCommGroup V] [Module C V]
    [AddCommGroup W] [Module C W] (ρ : Representation C G V) (σ : Representation C G W) : Prop :=
  ∃ e : V ≃ₗ[C] W, ∀ g v, e (ρ g v) = σ g (e v)

/-- Irreducible: non-zero, and no stable subspace but `0` and the whole space. -/
def IsIrreducibleRep {C G V : Type} [CommRing C] [Group G] [AddCommGroup V] [Module C V]
    (ρ : Representation C G V) : Prop :=
  Nontrivial V ∧ ∀ U : Submodule C V, (∀ g, ∀ v ∈ U, ρ g v ∈ U) → U = ⊥ ∨ U = ⊤

/-- **Springer fibre cohomology of `GL_n(k)` (foundation).** Stands for
`x ↦ (H^i(𝓑_x, Q̄_ℓ))_i` with Springer's `S_n`-action, and `d_x = dim 𝓑_x`. Mathlib has no
étale cohomology, flag varieties or Springer fibres; the statement `SpringerThm21` is relative
to any instance. Fields beyond the data are the properties of these objects that Mathlib can
express (see the module docstring). -/
structure SpringerData (k : Type) [Field k] [IsAlgClosed k] (n : ℕ) (C : Type) [Field C]
    [IsAlgClosed C] [CharZero C] where
  /-- The prime `ℓ ≠ char k`; `C` stands for `Q̄_ℓ`. -/
  ell : ℕ
  ell_prime : ell.Prime
  ell_ne_char : ringChar k ≠ ell
  /-- `d_x = dim 𝓑_x`. -/
  dim : Unipotent k n → ℕ
  /-- `H^i(𝓑_x, Q̄_ℓ)`. -/
  H : Unipotent k n → ℕ → Type
  [acg : ∀ x i, AddCommGroup (H x i)]
  [mod : ∀ x i, Module C (H x i)]
  [fin : ∀ x i, FiniteDimensional C (H x i)]
  /-- Springer's action of `W ≅ S_n` (clause (i)). -/
  act : ∀ x i, Representation C (Equiv.Perm (Fin n)) (H x i)
  /-- Cohomology of a variety of dimension `d` vanishes above degree `2d`. -/
  vanish : ∀ x i, 2 * dim x < i → Subsingleton (H x i)
  /-- The top cohomology of a projective variety of dimension `d` is non-zero. -/
  top_nontrivial : ∀ x, Nontrivial (H x (2 * dim x))
  /-- `g : 𝓑_x ≅ 𝓑_{gxg⁻¹}`, compatibly with the `S_n`-action. -/
  dim_conj : ∀ g x, dim (conjU g x) = dim x
  conj : ∀ g x i, RepEquivalent (act x i) (act (conjU g x) i)
  /-- `𝓑_1 = 𝓑 = G/B` has dimension `n(n−1)/2`. -/
  dim_one : dim Unipotent.one = n * (n - 1) / 2

attribute [instance] SpringerData.acg SpringerData.mod SpringerData.fin

variable {k : Type} [Field k] [IsAlgClosed k] {n : ℕ} {C : Type} [Field C] [IsAlgClosed C] [CharZero C]

/-- The top Springer representation `H^{2d_x}(𝓑_x)`. -/
abbrev SpringerData.top (S : SpringerData k n C) (x : Unipotent k n) :
    Representation C (Equiv.Perm (Fin n)) (S.H x (2 * S.dim x)) :=
  S.act x (2 * S.dim x)

/-- `H ≅ S^μ` as `S_n`-modules, `S_n` acting on `M^μ` through `Fin n ≃ Fin |μ|`. -/
def IsoToSpecht {C : Type} [CommRing C] {V : Type} [AddCommGroup V] [Module C V]
    (ρ : Representation C (Equiv.Perm (Fin n)) V) (μ : YoungDiagram) (h : n = nOf μ) :
    Prop :=
  ∃ e : V ≃ₗ[C] SpechtSubmodule (k := C) μ, ∀ σ v,
    ((e (ρ σ v) : SpechtSubmodule (k := C) μ) : Mtab (k := C) μ) =
      Mtab.rep μ ((finCongr h).permCongr σ) (e v)

/-- **Springer's theorem for `GL_n`** (Shoji, Thm 2.1), relative to the Springer data `S`:
(ii) every top Springer representation is irreducible; (iii) `x ↦ H^{2d_x}(𝓑_x)` is injective
on conjugacy classes and onto the irreducibles of `S_n`; (iv) for `x ∈ O_μ` it is the Specht
module `S^μ`. Clause (i) is the `act` field of `S`.

Cited result: arxiv-1909.06744v1#theorem:2.1 -/
def SpringerThm21 (S : SpringerData k n C) : Prop :=
  (∀ x, IsIrreducibleRep (S.top x)) ∧
  (∀ x y, RepEquivalent (S.top x) (S.top y) ↔ ∃ g, conjU g x = y) ∧
  (∀ (V : Type) [AddCommGroup V] [Module C V] [FiniteDimensional C V]
      (ρ : Representation C (Equiv.Perm (Fin n)) V),
      IsIrreducibleRep ρ → ∃ x, RepEquivalent ρ (S.top x)) ∧
  (∀ (μ : YoungDiagram) (h : n = nOf μ) (x : Unipotent k n),
      HasJordanType x μ → IsoToSpecht (S.top x) μ h)

end QOU.Springer
