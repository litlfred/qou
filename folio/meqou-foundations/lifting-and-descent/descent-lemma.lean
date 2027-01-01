import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.Algebra.Prod
import Mathlib.Logic.Function.Basic
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Algebra.Star.Subalgebra
import Mathlib.CategoryTheory.Linear.Basic
import MathlibExt.TangentHopfAlgebra
import MathlibExt.MatrixUnitsDivide

set_option autoImplicit false

/-!
# QOU.DescentLemma — Descent along the brane tower

**Lemma** ([`lem:descent`](descent-lemma.md)). The restriction `rₙ : Aₙ → A_{n-1}` is split by the
ascent `ℓₙ`, and descent is the **compression** `𝔡ₙ(φ) = rₙ ∘ φ ∘ ℓₙ`.

From `r ∘ ℓ = id` alone:

* `descentCompression_surjective`: `𝔡 : End(M) → End(N)` is a surjective **linear** map.
* `descentHom_surjective`: on `blockEnd ℓ r`, the endomorphisms commuting with `e = ℓ ∘ r`, it is a
  surjective **algebra** homomorphism.
* `descentCompression_not_multiplicative`: on all of `End(M)` it is not multiplicative in general.
* `not_surjective_matrix_algHom`: over a field there is no surjective algebra map from `k × k` to
  `j × j` matrices when `0 < j < k`, so the restriction to `blockEnd` cannot be avoided for a
  general split pair.

Equivariance: `descentCompression_intertwines`, `descentCompression_conj` and `descentHom_sandwich`
for an equivariant pair; `adEnd_hom`, `hopf_r_equivariant`, `hopf_l_equivariant` and
`descentCompression_hopf_intertwines` derive it for the Hopf adjoint action when `r`, `ℓ` are Hopf
morphisms.

The brane tower itself: `TangentAlgebra.tower` constructs `A₀ = A`, `Aₙ₊₁ = Sym(Ω¹)` for a
commutative Hopf algebra `A`, with `ℓₙ`, `rₙ` Hopf maps; `tower_descentHom_surjective` and
`tower_descent_intertwines` apply the results above to it. By `adEnd_of_comm` the adjoint action
is trivial on a commutative Hopf algebra.

The archimedean realisation: with `ℓ` an isometry and `r = ℓ†`, `archDescentHom_surjective` makes
descent a surjective `*`-algebra homomorphism from the operators commuting with `ℓ ℓ†`.

The predicate `descent_surjective` over a caller-supplied algebra map, its closure under
composition and its failure for the diagonal `ℤ → ℤ × ℤ` are kept at the top of the file.

Not encoded: that `(C, A₀, τ)` is the original quantum observable universe (here only
`tower A 0 = A` as a Hopf algebra), and the identification of `Γ(J¹ S_n, SU_{q_n}(2))` with the
Hilbert-space operator algebra (the functor `τ`).

## References

- [leitner2026] §3 Lifting and Descent
-/

namespace QOU

/-- **Surjectivity of a descent homomorphism** ([`lem:descent`]), as a
proposition over a caller-supplied algebra map.

`descentMap` is surjective. For `lem:descent` the source is `blockEnd ℓ r`, not all of `End(Aₙ)`.

**Named, not asserted.** The lemma is `tower_descentHom_surjective`. -/
-- Ref: [leitner2026] §3 Lifting and Descent
def descent_surjective {R A B : Type*} [CommSemiring R] [Semiring A] [Semiring B]
    [Algebra R A] [Algebra R B] (descentMap : A →ₐ[R] B) : Prop :=
  Function.Surjective descentMap

/-- Surjective algebra maps compose. Not directly applicable to successive `descentHom`s, whose
sources are proper subalgebras in general. -/
-- Ref: [leitner2026] §3 Lifting and Descent
theorem descentSurjective_comp {R A B C : Type*} [CommSemiring R]
    [Semiring A] [Semiring B] [Semiring C]
    [Algebra R A] [Algebra R B] [Algebra R C]
    {f : A →ₐ[R] B} {g : B →ₐ[R] C}
    (hf : descent_surjective f) (hg : descent_surjective g) :
    descent_surjective (g.comp f) :=
  hg.comp hf

/-- **The predicate is refutable at a concrete algebra map**, which is why it is
named rather than carried as a `sorry`.

The diagonal `ℤ →ₐ[ℤ] ℤ × ℤ` is an algebra homomorphism whose image misses
`(1, 0)`: a preimage would have to equal `1` in the first coordinate and `0`
in the second. -/
theorem not_descentSurjective_diagonal :
    ¬ descent_surjective (Algebra.ofId ℤ (ℤ × ℤ)) := by
  intro h
  obtain ⟨r, hr⟩ := h (1, 0)
  have h1 : r = 1 := congrArg Prod.fst hr
  have h2 : r = 0 := congrArg Prod.snd hr
  omega

section Compression

variable {R M N : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  [AddCommGroup N] [Module R N]

/-- **Compression along a split pair** `ℓ : N → M`, `r : M → N`:
`𝔡(φ) = r ∘ φ ∘ ℓ`. With `ℓ` the unit section and `r` the counit
restriction this is the descent map of `lem:descent`. It is linear; it is not
multiplicative (`descentCompression_not_multiplicative`). -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 3
def descentCompression (ℓ : N →ₗ[R] M) (r : M →ₗ[R] N) :
    Module.End R M →ₗ[R] Module.End R N where
  toFun φ := r ∘ₗ φ ∘ₗ ℓ
  map_add' φ ψ := by ext x; simp
  map_smul' c φ := by ext x; simp

@[simp] lemma descentCompression_apply (ℓ : N →ₗ[R] M) (r : M →ₗ[R] N)
    (φ : Module.End R M) : descentCompression ℓ r φ = r ∘ₗ φ ∘ₗ ℓ := rfl

/-- **Descent is surjective as a linear map**, given only `r ∘ ℓ = id`:
`φ` is the compression of `ℓ ∘ φ ∘ r`. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 3
theorem descentCompression_surjective {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N}
    (hrl : r ∘ₗ ℓ = LinearMap.id) :
    Function.Surjective (descentCompression ℓ r) := by
  intro φ
  refine ⟨ℓ ∘ₗ φ ∘ₗ r, ?_⟩
  ext x
  have h : ∀ y, r (ℓ y) = y := fun y => LinearMap.congr_fun hrl y
  simp [h]

/-- **The block-diagonal endomorphisms**: those commuting with the idempotent
`e = ℓ ∘ r`. They form a subalgebra of `End(M)`, and it is on this subalgebra
that descent is an algebra map. -/
def blockEnd (ℓ : N →ₗ[R] M) (r : M →ₗ[R] N) : Subalgebra R (Module.End R M) where
  carrier := {φ | (ℓ ∘ₗ r) * φ = φ * (ℓ ∘ₗ r)}
  mul_mem' {φ ψ} hφ hψ := by
    simp only [Set.mem_setOf_eq] at *
    rw [← mul_assoc, hφ, mul_assoc, hψ, mul_assoc]
  add_mem' {φ ψ} hφ hψ := by
    simp only [Set.mem_setOf_eq] at *
    rw [mul_add, add_mul, hφ, hψ]
  algebraMap_mem' c := by
    simp only [Set.mem_setOf_eq, Algebra.commutes]

lemma mem_blockEnd {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N} {φ : Module.End R M} :
    φ ∈ blockEnd ℓ r ↔ (ℓ ∘ₗ r) * φ = φ * (ℓ ∘ₗ r) := Iff.rfl

/-- **The descent homomorphism** on block-diagonal endomorphisms, an `R`-algebra
map. Multiplicativity: `r φ ψ ℓ = r φ (ℓ r) ψ ℓ` because `φ` commutes with
`ℓ ∘ r` and `r ∘ ℓ = id`. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 3
def descentHom {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N} (hrl : r ∘ₗ ℓ = LinearMap.id) :
    blockEnd ℓ r →ₐ[R] Module.End R N where
  toFun φ := r ∘ₗ (φ : Module.End R M) ∘ₗ ℓ
  map_one' := by
    show r ∘ₗ LinearMap.id ∘ₗ ℓ = LinearMap.id
    rw [LinearMap.id_comp]; exact hrl
  map_mul' φ ψ := by
    have hφ := (mem_blockEnd.mp φ.2)
    have h : ∀ y, r (ℓ y) = y := fun y => LinearMap.congr_fun hrl y
    ext x
    have := LinearMap.congr_fun hφ ((ψ : Module.End R M) (ℓ x))
    simp only [Module.End.mul_apply, LinearMap.comp_apply] at this ⊢
    simp only [Subalgebra.coe_mul, Module.End.mul_apply]
    rw [← this, h]
  map_zero' := by ext x; simp
  map_add' φ ψ := by ext x; simp
  commutes' c := by
    ext x
    have h : ∀ y, r (ℓ y) = y := fun y => LinearMap.congr_fun hrl y
    simp [Algebra.algebraMap_eq_smul_one, h]

/-- **`lem:descent`, in the form that holds**: descent is a surjective algebra
homomorphism from the block-diagonal subalgebra of `End(M)` onto `End(N)`,
for any split pair `r ∘ ℓ = id`. The lift `ℓ ∘ φ ∘ r` is block-diagonal. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 3
theorem descentHom_surjective {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N}
    (hrl : r ∘ₗ ℓ = LinearMap.id) : Function.Surjective (descentHom hrl) := by
  intro φ
  have h : ∀ y, r (ℓ y) = y := fun y => LinearMap.congr_fun hrl y
  refine ⟨⟨ℓ ∘ₗ φ ∘ₗ r, ?_⟩, ?_⟩
  · rw [mem_blockEnd]; ext x; simp [h]
  · ext x; simp [descentHom, h]

/-- **Compression is not multiplicative on all of `End(M)`.** `M = ℤ × ℤ`,
`N = ℤ`, `ℓ = inl`, `r = fst`, `φ` the swap: `𝔡(φ * φ) = 𝔡(1) = 1` but
`𝔡(φ) = 0`. This is why the lemma restricts to the block-diagonal subalgebra. -/
theorem descentCompression_not_multiplicative :
    let ℓ : ℤ →ₗ[ℤ] ℤ × ℤ := LinearMap.inl ℤ ℤ ℤ
    let r : ℤ × ℤ →ₗ[ℤ] ℤ := LinearMap.fst ℤ ℤ ℤ
    let φ : Module.End ℤ (ℤ × ℤ) := (LinearEquiv.prodComm ℤ ℤ ℤ).toLinearMap
    r ∘ₗ ℓ = LinearMap.id ∧
      descentCompression ℓ r (φ * φ) ≠ descentCompression ℓ r φ * descentCompression ℓ r φ := by
  intro ℓ r φ
  refine ⟨by ext; simp [ℓ, r], fun h => ?_⟩
  have := LinearMap.congr_fun h 1
  simp [ℓ, r, φ] at this

/-! ### Intertwining the `G_q`-actions (`lem:descent`, proof Step 4)

An action on each level is a map `ρ : H → End(M)`, `ρ' : H → End(N)`, and the
split pair is **equivariant** when `r ∘ ρ h = ρ' h ∘ r` and
`ρ h ∘ ℓ = ℓ ∘ ρ' h`. The induced action on endomorphisms is a finite sum of
sandwiches `φ ↦ Σᵢ ρ(uᵢ) φ ρ(vᵢ)`: one term `ρ(g) φ ρ(g⁻¹)` for a group, and
`Σ ρ(h₍₁₎) φ ρ(S h₍₂₎)` for the adjoint action of a Hopf algebra (any
presentation of `Δ h`). Descent commutes with every such operator, so it
intertwines the actions on `End(M)` and `End(N)`. Nothing about `H` is used
beyond the two equivariance equations. -/

/-- **Descent commutes with one sandwich.** -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 4
theorem descentCompression_sandwich {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N}
    {a b : Module.End R M} {a' b' : Module.End R N}
    (ha : r ∘ₗ a = a' ∘ₗ r) (hb : b ∘ₗ ℓ = ℓ ∘ₗ b') (φ : Module.End R M) :
    descentCompression ℓ r (a * φ * b) = a' * descentCompression ℓ r φ * b' := by
  ext x
  have h1 := LinearMap.congr_fun hb x
  have h2 := LinearMap.congr_fun ha (φ (ℓ (b' x)))
  simp only [LinearMap.comp_apply] at h1 h2
  simp [Module.End.mul_apply, h1, h2]

/-- **Descent intertwines any finite-sum action** `φ ↦ Σᵢ ρ(uᵢ) φ ρ(vᵢ)` built
from an equivariant pair of actions. Covers group conjugation and the Hopf
adjoint action. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 4
theorem descentCompression_intertwines {H ι : Type*} {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N}
    {ρ : H → Module.End R M} {ρ' : H → Module.End R N}
    (hr : ∀ h, r ∘ₗ ρ h = ρ' h ∘ₗ r) (hl : ∀ h, ρ h ∘ₗ ℓ = ℓ ∘ₗ ρ' h)
    (s : Finset ι) (u v : ι → H) (φ : Module.End R M) :
    descentCompression ℓ r (∑ i ∈ s, ρ (u i) * φ * ρ (v i)) =
      ∑ i ∈ s, ρ' (u i) * descentCompression ℓ r φ * ρ' (v i) := by
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => descentCompression_sandwich (hr _) (hl _) φ

/-- **Group case**: for representations `ρ : G →* End(M)`, `ρ' : G →* End(N)`
with `r`, `ℓ` equivariant, descent commutes with conjugation. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 4
theorem descentCompression_conj {G : Type*} [Group G] {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N}
    {ρ : G →* Module.End R M} {ρ' : G →* Module.End R N}
    (hr : ∀ g, r ∘ₗ ρ g = ρ' g ∘ₗ r) (hl : ∀ g, ρ g ∘ₗ ℓ = ℓ ∘ₗ ρ' g)
    (g : G) (φ : Module.End R M) :
    descentCompression ℓ r (ρ g * φ * ρ g⁻¹) =
      ρ' g * descentCompression ℓ r φ * ρ' g⁻¹ :=
  descentCompression_sandwich (hr g) (hl g⁻¹) φ

/-- **Equivariant actions preserve the block-diagonal subalgebra**: `ρ h`
commutes with `e = ℓ ∘ r`, so a sandwich of a block-diagonal `φ` by `ρ`-values
stays block-diagonal. Hence the action restricts to `blockEnd ℓ r` and the
descent homomorphism `descentHom` is itself equivariant. -/
theorem rho_mem_blockEnd {H : Type*} {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N}
    {ρ : H → Module.End R M} {ρ' : H → Module.End R N}
    (hr : ∀ h, r ∘ₗ ρ h = ρ' h ∘ₗ r) (hl : ∀ h, ρ h ∘ₗ ℓ = ℓ ∘ₗ ρ' h) (h : H) :
    ρ h ∈ blockEnd ℓ r := by
  rw [mem_blockEnd]
  ext x
  have h1 := LinearMap.congr_fun (hr h) x
  have h2 := LinearMap.congr_fun (hl h) (r x)
  simp only [LinearMap.comp_apply] at h1 h2
  simp [Module.End.mul_apply, h1, h2]

/-- **`descentHom` is equivariant** for an equivariant pair of actions. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 4
theorem descentHom_sandwich {H : Type*} {ℓ : N →ₗ[R] M} {r : M →ₗ[R] N}
    (hrl : r ∘ₗ ℓ = LinearMap.id)
    {ρ : H → Module.End R M} {ρ' : H → Module.End R N}
    (hr : ∀ h, r ∘ₗ ρ h = ρ' h ∘ₗ r) (hl : ∀ h, ρ h ∘ₗ ℓ = ℓ ∘ₗ ρ' h)
    (a b : H) (φ : blockEnd ℓ r) :
    descentHom hrl (⟨ρ a, rho_mem_blockEnd hr hl a⟩ * φ * ⟨ρ b, rho_mem_blockEnd hr hl b⟩) =
      ρ' a * descentHom hrl φ * ρ' b :=
  descentCompression_sandwich (hr a) (hl b) (φ : Module.End R M)

/-- **Along the brane tower.** For any tower of levels with ascent `ℓₙ` and
descent `rₙ` satisfying `rₙ ∘ ℓₙ = id` (the data of
`def:recursive-brane-tower`), descent at every level is a surjective algebra
homomorphism on the block-diagonal subalgebra. -/
-- Ref: [leitner2026] §3 Lifting and Descent
theorem descentHom_tower_surjective {R : Type*} [CommRing R] (level : ℕ → Type*)
    [∀ n, AddCommGroup (level n)] [∀ n, Module R (level n)]
    (ascent : ∀ n, level n →ₗ[R] level (n + 1)) (descent : ∀ n, level (n + 1) →ₗ[R] level n)
    (retraction : ∀ n, descent n ∘ₗ ascent n = LinearMap.id) (n : ℕ) :
    Function.Surjective (descentHom (retraction n)) :=
  descentHom_surjective (retraction n)

end Compression

/-! ### The Hopf adjoint action, and equivariance of `r_n`, `ℓ_n` (proof Step 4)

`adEnd h` is `a ↦ Σ h₍₁₎ a S(h₍₂₎)`. A Hopf morphism, an algebra map `f` with
`(f ⊗ f) ∘ Δ = Δ ∘ f` and `f ∘ S = S ∘ f`, intertwines it: `f ∘ ad_h = ad_{f h} ∘ f`
(`adEnd_hom`). With `r` and `ℓ` both Hopf morphisms and `r ∘ ℓ = id`, the algebra
`A_{n-1}` acts on `A_n` through `ℓ` and on itself, `r` and `ℓ` are equivariant
(`hopf_r_equivariant`, `hopf_l_equivariant`), and descent intertwines the induced
actions on endomorphisms (`descentCompression_hopf_intertwines`). -/

section HopfAction
open TensorProduct
variable {R A B : Type*} [CommRing R] [Ring A] [Ring B] [HopfAlgebra R A] [HopfAlgebra R B]

/-- core of the adjoint action on a tensor -/
def adCore (a : A) (t : A ⊗[R] A) : A :=
  LinearMap.mul' R A (TensorProduct.map (LinearMap.mulRight R a) (HopfAlgebra.antipode R) t)

lemma adCore_add_left (a b : A) (t : A ⊗[R] A) : adCore (R := R) (a + b) t = adCore a t + adCore b t := by
  induction t using TensorProduct.induction_on with
  | zero => simp [adCore]
  | tmul x y => simp [adCore, mul_add, add_mul]
  | add s t hs ht => simp only [adCore, map_add] at *; rw [hs, ht]; abel

lemma adCore_smul_left (c : R) (a : A) (t : A ⊗[R] A) : adCore (R := R) (c • a) t = c • adCore a t := by
  induction t using TensorProduct.induction_on with
  | zero => simp [adCore]
  | tmul x y => simp [adCore]
  | add s t hs ht => simp only [adCore, map_add] at *; rw [hs, ht, smul_add]

/-- The adjoint action `ad_h a = Σ h₍₁₎ a S(h₍₂₎)`, linear in `a`. -/
def adEnd (h : A) : Module.End R A where
  toFun a := adCore a (Coalgebra.comul (R := R) h)
  map_add' a b := adCore_add_left a b _
  map_smul' c a := adCore_smul_left c a _

lemma adCore_hom (f : A →ₐ[R] B)
    (hS : f.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ f.toLinearMap)
    (a : A) (t : A ⊗[R] A) :
    f (adCore a t) = adCore (f a) (TensorProduct.map f.toLinearMap f.toLinearMap t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp [adCore]
  | tmul x y =>
    have := LinearMap.congr_fun hS y
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply] at this
    simp [adCore, this]
  | add s t hs ht => simp only [adCore, map_add] at *; rw [hs, ht]

theorem adEnd_hom (f : A →ₐ[R] B)
    (hΔ : TensorProduct.map f.toLinearMap f.toLinearMap ∘ₗ Coalgebra.comul (R := R)
      = Coalgebra.comul (R := R) ∘ₗ f.toLinearMap)
    (hS : f.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ f.toLinearMap)
    (h : A) : f.toLinearMap ∘ₗ adEnd h = adEnd (f h) ∘ₗ f.toLinearMap := by
  ext a
  have := LinearMap.congr_fun hΔ h
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply] at this
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, adEnd, LinearMap.coe_mk, AddHom.coe_mk]
  rw [adCore_hom f hS, this]

/-- `r` is equivariant for the action of `A_{n-1}` through `ℓ`. -/
theorem hopf_r_equivariant (r : A →ₐ[R] B) (ℓ : B →ₐ[R] A)
    (hrl : r.toLinearMap ∘ₗ ℓ.toLinearMap = LinearMap.id)
    (hΔ : TensorProduct.map r.toLinearMap r.toLinearMap ∘ₗ Coalgebra.comul (R := R)
      = Coalgebra.comul (R := R) ∘ₗ r.toLinearMap)
    (hS : r.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ r.toLinearMap)
    (x : B) : r.toLinearMap ∘ₗ adEnd (ℓ x) = adEnd x ∘ₗ r.toLinearMap := by
  rw [adEnd_hom r hΔ hS]
  have : r (ℓ x) = x := LinearMap.congr_fun hrl x
  rw [this]

/-- `ℓ` is equivariant for the same action. -/
theorem hopf_l_equivariant (ℓ : B →ₐ[R] A)
    (hΔ : TensorProduct.map ℓ.toLinearMap ℓ.toLinearMap ∘ₗ Coalgebra.comul (R := R)
      = Coalgebra.comul (R := R) ∘ₗ ℓ.toLinearMap)
    (hS : ℓ.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ ℓ.toLinearMap)
    (x : B) : adEnd (ℓ x) ∘ₗ ℓ.toLinearMap = ℓ.toLinearMap ∘ₗ adEnd x :=
  (adEnd_hom ℓ hΔ hS x).symm

/-- **Descent intertwines the Hopf actions**, derived from `r`, `ℓ` being Hopf
morphisms with `r ∘ ℓ = id`. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 4
theorem descentCompression_hopf_intertwines {ι : Type*} (r : A →ₐ[R] B) (ℓ : B →ₐ[R] A)
    (hrl : r.toLinearMap ∘ₗ ℓ.toLinearMap = LinearMap.id)
    (hΔr : TensorProduct.map r.toLinearMap r.toLinearMap ∘ₗ Coalgebra.comul (R := R)
      = Coalgebra.comul (R := R) ∘ₗ r.toLinearMap)
    (hSr : r.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ r.toLinearMap)
    (hΔl : TensorProduct.map ℓ.toLinearMap ℓ.toLinearMap ∘ₗ Coalgebra.comul (R := R)
      = Coalgebra.comul (R := R) ∘ₗ ℓ.toLinearMap)
    (hSl : ℓ.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ ℓ.toLinearMap)
    (s : Finset ι) (u v : ι → B) (φ : Module.End R A) :
    descentCompression ℓ.toLinearMap r.toLinearMap
        (∑ i ∈ s, adEnd (ℓ (u i)) * φ * adEnd (ℓ (v i))) =
      ∑ i ∈ s, adEnd (u i) * descentCompression ℓ.toLinearMap r.toLinearMap φ * adEnd (v i) :=
  descentCompression_intertwines (ρ := fun x => adEnd (ℓ x)) (ρ' := adEnd)
    (hopf_r_equivariant r ℓ hrl hΔr hSr) (hopf_l_equivariant ℓ hΔl hSl) s u v φ

end HopfAction

/-! ### The brane tower itself (proof Step 1)

The hypotheses above are met by the tower `A₀ = A`, `Aₙ₊₁ = T(Aₙ) = Sym(Ω¹)` of any
commutative Hopf algebra: `TangentAlgebra.tower` constructs every level as a commutative Hopf
algebra and `ℓₙ`, `rₙ` as Hopf maps with `rₙ ∘ ℓₙ = id`. So the two theorems below have no
hypothesis on the levels or on the maps. -/

section Tower
open TangentAlgebra TensorProduct
universe w v
variable {R : Type w} [CommRing R] (A : CommHopf.{w, v} R) (n : ℕ)

/-- `rₙ ∘ ℓₙ = id` for the tangent tower, as linear maps. -/
theorem tower_retraction :
    (towerRetr A n : (tower A (n + 1)).carrier →ₗ[R] (tower A n).carrier) ∘ₗ
      (towerIncl A n : (tower A n).carrier →ₗ[R] (tower A (n + 1)).carrier) = LinearMap.id :=
  LinearMap.ext (towerRetr_towerIncl A n)

/-- **Descent along the brane tower is a surjective algebra homomorphism** on the
block-diagonal endomorphisms, at every level, for every commutative Hopf algebra `A`. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Steps 1 and 3
theorem tower_descentHom_surjective :
    Function.Surjective (descentHom (tower_retraction A n)) :=
  descentHom_surjective (tower_retraction A n)

/-- **On a commutative Hopf algebra the adjoint action is trivial**: `ad_h = ε(h)`. -/
theorem adEnd_of_comm {B : Type*} [CommRing B] [HopfAlgebra R B] (h : B) :
    adEnd h = Coalgebra.counit (R := R) h • (1 : Module.End R B) := by
  ext a
  have key : ∀ t : B ⊗[R] B, adCore a t =
      LinearMap.mul' R B ((HopfAlgebra.antipode R).lTensor B t) * a := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp [adCore]
    | tmul x y => simp [adCore, mul_right_comm]
    | add s t hs ht => simp only [adCore, map_add, add_mul] at *; rw [hs, ht]
  change adCore a (Coalgebra.comul (R := R) h) = _
  rw [key, HopfAlgebra.mul_antipode_lTensor_comul_apply]
  simp [Algebra.smul_def]

/-- **Descent along the brane tower intertwines the Hopf adjoint actions**, at every level.
By `adEnd_of_comm` these actions are scalars here, so on the tower this is automatic; the
statement with content is `descentCompression_hopf_intertwines`. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 4
theorem tower_descent_intertwines {ι : Type*} (s : Finset ι)
    (u v : ι → (tower A n).carrier) (φ : Module.End R (tower A (n + 1)).carrier) :
    let ℓ := (towerIncl A n : (tower A n).carrier →ₐ[R] (tower A (n + 1)).carrier)
    let r := (towerRetr A n : (tower A (n + 1)).carrier →ₐ[R] (tower A n).carrier)
    descentCompression ℓ.toLinearMap r.toLinearMap
        (∑ i ∈ s, adEnd (ℓ (u i)) * φ * adEnd (ℓ (v i))) =
      ∑ i ∈ s, adEnd (u i) * descentCompression ℓ.toLinearMap r.toLinearMap φ * adEnd (v i) :=
  descentCompression_hopf_intertwines _ _ (tower_retraction A n)
    (CoalgHomClass.map_comp_comul (towerRetr A n)) (LinearMap.ext (towerRetr_antipode A n))
    (CoalgHomClass.map_comp_comul (towerIncl A n)) (LinearMap.ext (towerIncl_antipode A n))
    s u v φ

end Tower

/-! ### The archimedean realisation: a surjective `*`-homomorphism

At the archimedean wall the levels are Hilbert spaces `E` (level `n`) and `F`
(level `n − 1`), the section `ℓ : F → E` is an isometry (`ℓ† ℓ = id`) and the
restriction is its adjoint `r = ℓ†`. Then `𝔡(φ) = ℓ† φ ℓ` commutes with the
adjoint (`archDescent_star`), the operators commuting with the projection
`e = ℓ ℓ†` form a `*`-subalgebra (`archBlockEnd`), and descent is a surjective
`*`-algebra homomorphism from it onto all bounded operators on `F`
(`archDescentHom`, `archDescentHom_surjective`). -/

section Archimedean
open ContinuousLinearMap
variable {𝕜 E F : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
  [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]

noncomputable def archDescent (ℓ : F →L[𝕜] E) (φ : E →L[𝕜] E) : F →L[𝕜] F := adjoint ℓ ∘L φ ∘L ℓ

theorem archDescent_star (ℓ : F →L[𝕜] E) (φ : E →L[𝕜] E) :
    archDescent ℓ (star φ) = star (archDescent ℓ φ) := by
  simp only [archDescent, star_eq_adjoint, adjoint_comp, adjoint_adjoint, comp_assoc]

theorem archDescent_surjective {ℓ : F →L[𝕜] E} (hiso : adjoint ℓ ∘L ℓ = ContinuousLinearMap.id 𝕜 F) :
    Function.Surjective (archDescent ℓ) := by
  intro ψ
  refine ⟨ℓ ∘L ψ ∘L adjoint ℓ, ?_⟩
  simp only [archDescent, ← comp_assoc, hiso]
  simp only [comp_assoc, hiso, ContinuousLinearMap.comp_id, ContinuousLinearMap.id_comp]

def archBlockEnd (ℓ : F →L[𝕜] E) : StarSubalgebra 𝕜 (E →L[𝕜] E) where
  carrier := {φ | (ℓ ∘L adjoint ℓ) * φ = φ * (ℓ ∘L adjoint ℓ)}
  mul_mem' {φ ψ} hφ hψ := by
    simp only [Set.mem_setOf_eq] at *
    rw [← mul_assoc, hφ, mul_assoc, hψ, mul_assoc]
  add_mem' {φ ψ} hφ hψ := by
    simp only [Set.mem_setOf_eq] at *
    rw [mul_add, add_mul, hφ, hψ]
  algebraMap_mem' c := by simp only [Set.mem_setOf_eq, Algebra.commutes]
  star_mem' {φ} hφ := by
    simp only [Set.mem_setOf_eq] at *
    have he : star (ℓ ∘L adjoint ℓ) = ℓ ∘L adjoint ℓ := by
      simp [star_eq_adjoint, adjoint_comp]
    have := congrArg star hφ
    rw [star_mul, star_mul, he] at this
    exact this.symm

noncomputable def archDescentHom {ℓ : F →L[𝕜] E} (hiso : adjoint ℓ ∘L ℓ = ContinuousLinearMap.id 𝕜 F) :
    archBlockEnd ℓ →⋆ₐ[𝕜] (F →L[𝕜] F) where
  toFun φ := archDescent ℓ φ
  map_one' := by
    show adjoint ℓ ∘L ContinuousLinearMap.id 𝕜 E ∘L ℓ = ContinuousLinearMap.id 𝕜 F
    rw [ContinuousLinearMap.id_comp]; exact hiso
  map_mul' φ ψ := by
    have hφ : (ℓ ∘L adjoint ℓ) * (φ : E →L[𝕜] E) = φ * (ℓ ∘L adjoint ℓ) := φ.2
    ext x
    have := congrArg (fun T : E →L[𝕜] E => adjoint ℓ (T ((ψ : E →L[𝕜] E) (ℓ x)))) hφ
    have h : ∀ y, adjoint ℓ (ℓ y) = y := fun y => by
      simpa using congrArg (fun T : F →L[𝕜] F => T y) hiso
    simp only [ContinuousLinearMap.mul_apply, ContinuousLinearMap.comp_apply, h] at this
    simp only [archDescent, MulMemClass.coe_mul, ContinuousLinearMap.mul_apply,
      ContinuousLinearMap.comp_apply]
    exact this
  map_zero' := by ext; simp [archDescent]
  map_add' φ ψ := by ext; simp [archDescent]
  commutes' c := by
    have h : ∀ y, adjoint ℓ (ℓ y) = y := fun y => by
      simpa using congrArg (fun T : F →L[𝕜] F => T y) hiso
    ext x; simp [archDescent, Algebra.algebraMap_eq_smul_one, h]
  map_star' φ := archDescent_star ℓ φ

theorem archDescentHom_surjective {ℓ : F →L[𝕜] E} (hiso : adjoint ℓ ∘L ℓ = ContinuousLinearMap.id 𝕜 F) :
    Function.Surjective (archDescentHom hiso) := by
  intro ψ
  have h : ∀ y, adjoint ℓ (ℓ y) = y := fun y => by
    simpa using congrArg (fun T : F →L[𝕜] F => T y) hiso
  refine ⟨⟨ℓ ∘L ψ ∘L adjoint ℓ, ?_⟩, ?_⟩
  · show (ℓ ∘L adjoint ℓ) * _ = _ * (ℓ ∘L adjoint ℓ)
    ext x; simp [h]
  · ext x; simp [archDescentHom, archDescent, h]

/-- **Archimedean equivariance**: if `ℓ` intertwines `a` with `a'` and `a†`
with `a'†` (e.g. unitaries of a compact group action), descent commutes with
conjugation. -/
-- Ref: [leitner2026] §3 Lifting and Descent, descent-lemma-proof Step 4
theorem archDescent_sandwich (ℓ : F →L[𝕜] E) {a b : E →L[𝕜] E} {a' b' : F →L[𝕜] F}
    (ha : star a ∘L ℓ = ℓ ∘L star a') (hb : b ∘L ℓ = ℓ ∘L b') (φ : E →L[𝕜] E) :
    archDescent ℓ (a * φ * b) = a' * archDescent ℓ φ * b' := by
  have ha' : adjoint ℓ ∘L a = a' ∘L adjoint ℓ := by
    have := congrArg adjoint ha
    simpa [star_eq_adjoint, adjoint_comp] using this
  simp only [archDescent, mul_def, ← comp_assoc, ha']
  simp only [comp_assoc, hb]

end Archimedean

/-- **No surjective algebra map shrinks a full matrix algebra.** Over a field,
for `0 < j < k` no `K`-algebra homomorphism `M_k(K) → M_j(K)` is surjective:
`M_k(K)` is simple, so the map is injective, hence a linear isomorphism, and
`k² = j²` fails. So for a split pair of general objects the restriction to block-diagonal
endomorphisms cannot be dropped. -/
theorem not_surjective_matrix_algHom {K : Type*} [Field K] {k j : ℕ}
    (hj : 0 < j) (hjk : j < k)
    (f : Matrix (Fin k) (Fin k) K →ₐ[K] Matrix (Fin j) (Fin j) K) :
    ¬ Function.Surjective f := by
  intro hs
  haveI : Nonempty (Fin j) := ⟨⟨0, hj⟩⟩
  haveI : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
  have hinj : Function.Injective f := (f.toRingHom).injective
  have e := LinearEquiv.ofBijective f.toLinearMap ⟨hinj, hs⟩
  have := e.finrank_eq
  simp [Module.finrank_matrix] at this
  nlinarith

namespace DescentCategory
open CategoryTheory
universe v u
variable {C : Type u} [Category.{v} C] [Preadditive C] {S : Type*} [CommRing S] [Linear S C] {X Y : C} (l : Y ⟶ X) (r : X ⟶ Y)

/-- The compression `𝔡(φ) = r ∘ φ ∘ ℓ` along `ℓ : Y ⟶ X`, `r : X ⟶ Y` in a linear category. -/
def compress : End X →ₗ[S] End Y where
  toFun φ := End.of (l ≫ φ.asHom ≫ r)
  map_add' φ ψ := End.ext ((by simp : ∀ φ ψ : X ⟶ X, l ≫ (φ + ψ) ≫ r = l ≫ φ ≫ r + l ≫ ψ ≫ r)
    φ.asHom ψ.asHom)
  map_smul' s φ := End.ext ((by simp : ∀ φ : X ⟶ X, l ≫ (s • φ) ≫ r = s • (l ≫ φ ≫ r)) φ.asHom)

/-- The endomorphisms that commute with `e = ℓ ∘ r`. -/
def block (S : Type*) [CommRing S] [Linear S C] (l : Y ⟶ X) (r : X ⟶ Y) : Subalgebra S (End X) :=
  Subalgebra.centralizer S {End.of (r ≫ l)}

theorem mem_block {φ : End X} : φ ∈ block S l r ↔ (r ≫ l) ≫ φ.asHom = φ.asHom ≫ r ≫ l := by
  rw [block, Subalgebra.mem_centralizer_iff]
  simp only [Set.mem_singleton_iff, forall_eq]
  rw [End.ext_iff, End.mul_asHom, End.mul_asHom]
  exact eq_comm

/-- **Descent in a linear category.** For a split pair `ℓ ≫ r = 𝟙` compression is a surjective linear map on the endomorphisms, and
on those that commute with `e` it is a surjective algebra homomorphism. -/
theorem descent (h : l ≫ r = 𝟙 Y) :
    Function.Surjective (compress (S := S) l r) ∧
    ∃ F : block S l r →ₐ[S] End Y, (∀ φ, (F φ).asHom = l ≫ (φ : End X).asHom ≫ r) ∧
      Function.Surjective F := by
  have hs : ∀ ψ : Y ⟶ Y, l ≫ (r ≫ ψ ≫ l) ≫ r = ψ := fun ψ => by
    simp only [Category.assoc, h, Category.comp_id]; rw [← Category.assoc, h, Category.id_comp]
  refine ⟨fun ψ => ⟨End.of (r ≫ ψ.asHom ≫ l), End.ext (hs ψ.asHom)⟩,
    AlgHom.ofLinearMap ((compress (S := S) l r).comp (block S l r).val.toLinearMap)
    ?_ ?_, fun _ => rfl, fun ψ => ⟨⟨End.of (r ≫ ψ.asHom ≫ l), (mem_block l r).2 ?_⟩,
      End.ext (hs ψ.asHom)⟩⟩
  · apply End.ext
    change l ≫ 𝟙 X ≫ r = 𝟙 Y
    rw [Category.id_comp, h]
  · rintro ⟨⟨φ⟩, hφ⟩ ⟨⟨ψ⟩, hψ⟩
    have hψ' := (mem_block l r).1 hψ
    apply End.ext
    change l ≫ (ψ ≫ φ) ≫ r = (l ≫ ψ ≫ r) ≫ l ≫ φ ≫ r
    have : (l ≫ ψ ≫ r) ≫ l ≫ φ ≫ r = l ≫ (ψ ≫ r ≫ l) ≫ φ ≫ r := by simp only [Category.assoc]
    rw [this, ← hψ']
    simp only [Category.assoc]
    rw [← Category.assoc l r, h, Category.id_comp]
  · have e : l ≫ r ≫ l = l := by rw [← Category.assoc, h, Category.id_comp]
    have e2 : ∀ g : Y ⟶ X, l ≫ r ≫ g = g := fun g => by rw [← Category.assoc, h, Category.id_comp]
    simp only [Category.assoc, e, e2]

end DescentCategory

section EveryItem
open TangentAlgebra TensorProduct CategoryTheory CategoryTheory.Limits
universe w v

/-- `ℓₙ` and `rₙ` respect the counits. -/
theorem tower_counit {R : Type w} [CommRing R] (A : CommHopf.{w, v} R) (n : ℕ) :
    (∀ x, Coalgebra.counit (R := R) (towerIncl A n x) = Coalgebra.counit (R := R) x) ∧
      ∀ x, Coalgebra.counit (R := R) (towerRetr A n x) = Coalgebra.counit (R := R) x :=
  ⟨CoalgHomClass.counit_comp_apply (towerIncl A n), CoalgHomClass.counit_comp_apply (towerRetr A n)⟩

/-- **Every item of `lem:descent`.**
(1) At every level of the brane tower of a commutative Hopf algebra `A`, with `A₀ = A`: `rₙ ∘ ℓₙ = id`,
the two maps respect the comultiplications and the antipodes (they are algebra maps by their
type), `𝔡(φ) = r ∘ φ ∘ ℓ` is a surjective linear map, and on the subalgebra of the `φ` that commute
with `e = ℓ ∘ r` it is a surjective algebra homomorphism. The two maps respect the counits. The same
holds for the endomorphisms of a split pair of objects in any linear category.
(2) Compression along a split pair is not multiplicative in general.
(3) Between sums of `k` and of `j` copies of an object whose endomorphisms are the scalars of a
nonzero commutative ring, a unital ring homomorphism of the endomorphism rings needs `k ∣ j`; for
`0 < j < k` there is none.
(4) For any split pair of Hopf morphisms, commutative or not, `r` and `ℓ` are equivariant for the
adjoint action, descent commutes with all finite sums of sandwiches, and the action preserves the
subalgebra; the same for a group with `r`, `ℓ` equivariant.
(5) On a commutative Hopf algebra the adjoint action is `h ▷ a = ε(h) a`.
(6) For Hilbert spaces with `ℓ` an isometry and `r = ℓ†`: `𝔡(φ†) = 𝔡(φ)†`, and on the `*`-subalgebra
of the bounded operators that commute with `ℓ ℓ†` descent is a surjective `*`-homomorphism. -/
theorem descent_lemma_every_item :
    (∀ {R : Type w} [CommRing R] (A : CommHopf.{w, v} R), tower A 0 = A ∧ ∀ n : ℕ,
      let ℓ := (towerIncl A n : (tower A n).carrier →ₐ[R] (tower A (n + 1)).carrier)
      let r := (towerRetr A n : (tower A (n + 1)).carrier →ₐ[R] (tower A n).carrier)
      r.toLinearMap ∘ₗ ℓ.toLinearMap = LinearMap.id ∧
      TensorProduct.map r.toLinearMap r.toLinearMap ∘ₗ Coalgebra.comul (R := R)
        = Coalgebra.comul (R := R) ∘ₗ r.toLinearMap ∧
      r.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ r.toLinearMap ∧
      TensorProduct.map ℓ.toLinearMap ℓ.toLinearMap ∘ₗ Coalgebra.comul (R := R)
        = Coalgebra.comul (R := R) ∘ₗ ℓ.toLinearMap ∧
      ℓ.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ ℓ.toLinearMap ∧
      (∀ φ, descentCompression ℓ.toLinearMap r.toLinearMap φ =
        r.toLinearMap ∘ₗ φ ∘ₗ ℓ.toLinearMap) ∧
      Function.Surjective (descentCompression ℓ.toLinearMap r.toLinearMap) ∧
      (∀ φ, φ ∈ blockEnd ℓ.toLinearMap r.toLinearMap ↔
        (ℓ.toLinearMap ∘ₗ r.toLinearMap) * φ = φ * (ℓ.toLinearMap ∘ₗ r.toLinearMap)) ∧
      ∃ F : blockEnd ℓ.toLinearMap r.toLinearMap →ₐ[R] Module.End R (tower A n).carrier,
        (∀ φ, F φ = descentCompression ℓ.toLinearMap r.toLinearMap φ) ∧ Function.Surjective F) ∧
    (∀ {R : Type w} [CommRing R] (A : CommHopf.{w, v} R) (n : ℕ),
      (∀ x, Coalgebra.counit (R := R) (towerIncl A n x) = Coalgebra.counit (R := R) x) ∧
      ∀ x, Coalgebra.counit (R := R) (towerRetr A n x) = Coalgebra.counit (R := R) x) ∧
    (∀ {C : Type w} [Category.{v} C] [Preadditive C] {S : Type v} [CommRing S] [Linear S C]
      {X Y : C} (ℓ : Y ⟶ X) (r : X ⟶ Y), ℓ ≫ r = 𝟙 Y →
      (∀ φ : CategoryTheory.End X, (QOU.DescentCategory.compress (S := S) ℓ r φ).asHom = ℓ ≫ φ.asHom ≫ r) ∧
      Function.Surjective (QOU.DescentCategory.compress (S := S) ℓ r) ∧
      (∀ φ : CategoryTheory.End X, φ ∈ QOU.DescentCategory.block S ℓ r ↔
        (r ≫ ℓ) ≫ φ.asHom = φ.asHom ≫ r ≫ ℓ) ∧
      ∃ F : QOU.DescentCategory.block S ℓ r →ₐ[S] CategoryTheory.End Y,
        (∀ φ, (F φ).asHom = ℓ ≫ (φ : CategoryTheory.End X).asHom ≫ r) ∧ Function.Surjective F) ∧
    (∃ (ℓ : ℤ →ₗ[ℤ] ℤ × ℤ) (r : ℤ × ℤ →ₗ[ℤ] ℤ) (φ : Module.End ℤ (ℤ × ℤ)), r ∘ₗ ℓ = LinearMap.id ∧
      descentCompression ℓ r (φ * φ) ≠ descentCompression ℓ r φ * descentCompression ℓ r φ) ∧
    (∀ {C : Type w} [Category.{v} C] [Preadditive C] {S : Type v} [CommRing S] [Nontrivial S]
      [Linear S C] {k j : ℕ} (X : C) [HasBiproduct fun _ : Fin k => X]
      [HasBiproduct fun _ : Fin j => X], (Function.Bijective fun s : S => s • 𝟙 X) →
      (Nonempty (CategoryTheory.End (⨁ fun _ : Fin k => X) →+*
        CategoryTheory.End (⨁ fun _ : Fin j => X)) → k ∣ j) ∧
      (0 < j → j < k → IsEmpty (CategoryTheory.End (⨁ fun _ : Fin k => X) →+*
        CategoryTheory.End (⨁ fun _ : Fin j => X)))) ∧
    (∀ {R : Type w} {A B : Type v} [CommRing R] [Ring A] [Ring B] [HopfAlgebra R A]
      [HopfAlgebra R B] (r : A →ₐ[R] B) (ℓ : B →ₐ[R] A),
      r.toLinearMap ∘ₗ ℓ.toLinearMap = LinearMap.id →
      TensorProduct.map r.toLinearMap r.toLinearMap ∘ₗ Coalgebra.comul (R := R)
        = Coalgebra.comul (R := R) ∘ₗ r.toLinearMap →
      r.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ r.toLinearMap →
      TensorProduct.map ℓ.toLinearMap ℓ.toLinearMap ∘ₗ Coalgebra.comul (R := R)
        = Coalgebra.comul (R := R) ∘ₗ ℓ.toLinearMap →
      ℓ.toLinearMap ∘ₗ HopfAlgebra.antipode R = HopfAlgebra.antipode R ∘ₗ ℓ.toLinearMap →
      (∀ x : B, r.toLinearMap ∘ₗ adEnd (ℓ x) = adEnd x ∘ₗ r.toLinearMap ∧
        adEnd (ℓ x) ∘ₗ ℓ.toLinearMap = ℓ.toLinearMap ∘ₗ adEnd x ∧
        adEnd (ℓ x) ∈ blockEnd ℓ.toLinearMap r.toLinearMap) ∧
      ∀ {ι : Type} (s : Finset ι) (u v : ι → B) (φ : Module.End R A),
        (descentCompression ℓ.toLinearMap r.toLinearMap
            (∑ i ∈ s, adEnd (ℓ (u i)) * φ * adEnd (ℓ (v i))) =
          ∑ i ∈ s, adEnd (u i) * descentCompression ℓ.toLinearMap r.toLinearMap φ * adEnd (v i)) ∧
        (φ ∈ blockEnd ℓ.toLinearMap r.toLinearMap →
          ∑ i ∈ s, adEnd (ℓ (u i)) * φ * adEnd (ℓ (v i)) ∈
            blockEnd ℓ.toLinearMap r.toLinearMap)) ∧
    (∀ {R : Type w} {M N G : Type v} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N]
      [Module R N] [Group G] (ℓ : N →ₗ[R] M) (r : M →ₗ[R] N) (ρ : G →* Module.End R M)
      (ρ' : G →* Module.End R N),
      (∀ g, r ∘ₗ ρ g = ρ' g ∘ₗ r) → (∀ g, ρ g ∘ₗ ℓ = ℓ ∘ₗ ρ' g) → ∀ (g : G) (φ : Module.End R M),
      descentCompression ℓ r (ρ g * φ * ρ g⁻¹) = ρ' g * descentCompression ℓ r φ * ρ' g⁻¹ ∧
      (φ ∈ blockEnd ℓ r → ρ g * φ * ρ g⁻¹ ∈ blockEnd ℓ r)) ∧
    (∀ {R : Type w} [CommRing R] {B : Type v} [CommRing B] [HopfAlgebra R B] (h a : B),
      adEnd (R := R) h a = Coalgebra.counit (R := R) h • a) ∧
    (∀ {𝕜 : Type w} {E F : Type v} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
      [CompleteSpace E] [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]
      (ℓ : F →L[𝕜] E), ContinuousLinearMap.adjoint ℓ ∘L ℓ = ContinuousLinearMap.id 𝕜 F →
      (∀ φ : E →L[𝕜] E, archDescent ℓ φ = ContinuousLinearMap.adjoint ℓ ∘L φ ∘L ℓ ∧
        archDescent ℓ (star φ) = star (archDescent ℓ φ)) ∧
      ∃ (P : StarSubalgebra 𝕜 (E →L[𝕜] E)) (Φ : P →⋆ₐ[𝕜] (F →L[𝕜] F)),
        (∀ φ, φ ∈ P ↔ (ℓ ∘L ContinuousLinearMap.adjoint ℓ) * φ =
          φ * (ℓ ∘L ContinuousLinearMap.adjoint ℓ)) ∧
        (∀ φ, Φ φ = archDescent ℓ φ) ∧ Function.Surjective Φ) := by
  refine ⟨fun {R} _ A => ⟨rfl, fun n => ⟨tower_retraction A n,
      CoalgHomClass.map_comp_comul (towerRetr A n), LinearMap.ext (towerRetr_antipode A n),
      CoalgHomClass.map_comp_comul (towerIncl A n), LinearMap.ext (towerIncl_antipode A n),
      fun _ => rfl, descentCompression_surjective (tower_retraction A n), fun _ => Iff.rfl,
      descentHom (tower_retraction A n), fun _ => rfl, tower_descentHom_surjective A n⟩⟩,
    fun A n => tower_counit A n, fun {C} _ _ {S} _ _ {X Y} ℓ r h => ⟨fun _ => rfl,
      (QOU.DescentCategory.descent (S := S) ℓ r h).1, fun _ => QOU.DescentCategory.mem_block ℓ r,
      (QOU.DescentCategory.descent (S := S) ℓ r h).2⟩,
    ⟨_, _, _, descentCompression_not_multiplicative⟩,
    fun {C} _ _ {S} _ _ _ {k j} X _ _ hX => ⟨fun ⟨f⟩ => MathlibExt.dvd_of_end_biproduct X hX f,
      fun h0 h => MathlibExt.isEmpty_end_biproduct X hX h0 h⟩,
    fun {R A B} _ _ _ _ _ r ℓ hrl hΔr hSr hΔl hSl => ?_,
    fun {R M N G} _ _ _ _ _ _ ℓ r ρ ρ' hr hl g φ => ⟨descentCompression_conj hr hl g φ, fun hφ =>
      mul_mem (mul_mem (rho_mem_blockEnd (ρ := ρ) (ρ' := ρ') hr hl g) hφ)
        (rho_mem_blockEnd (ρ := ρ) (ρ' := ρ') hr hl g⁻¹)⟩,
    fun {R} _ {B} _ _ h a => by rw [adEnd_of_comm]; rfl,
    fun {𝕜 E F} _ _ _ _ _ _ _ ℓ hiso => ⟨fun φ => ⟨rfl, archDescent_star ℓ φ⟩, archBlockEnd ℓ,
      archDescentHom hiso, fun _ => Iff.rfl, fun _ => rfl, archDescentHom_surjective hiso⟩⟩
  have hr := hopf_r_equivariant r ℓ hrl hΔr hSr
  have hl := hopf_l_equivariant ℓ hΔl hSl
  have hb : ∀ x : B, adEnd (ℓ x) ∈ blockEnd ℓ.toLinearMap r.toLinearMap := fun x =>
    rho_mem_blockEnd (ρ := fun x => adEnd (ℓ x)) (ρ' := adEnd) hr hl x
  exact ⟨fun x => ⟨hr x, hl x, hb x⟩, fun s u v φ =>
    ⟨descentCompression_hopf_intertwines r ℓ hrl hΔr hSr hΔl hSl s u v φ, fun hφ =>
      sum_mem fun i _ => mul_mem (mul_mem (hb (u i)) hφ) (hb (v i))⟩⟩

end EveryItem

end QOU
