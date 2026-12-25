import MathlibExt.FoxCalculusClosedBraid
import MathlibExt.OneLoopTorsion.Adjoint
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.GroupTheory.Perm.Cycle.Basic

/-!
# The twisted torsion of the exterior of a closed braid

Let `w` be a braid word on `n + 1` strands. The group of the closed braid has the generators `x₀, …, xₙ` and the
relations `xᵢ = w(xᵢ)`, where `w(xᵢ)` is Artin's action; the relation for `i = 0` follows from the others. Let the
group act on a module `A`, with `xᵢ` acting by `Xᵢ`. So the tuple `X` is fixed by the word: `acts w X = X`.

A cocycle on the free group is given by its values `zᵢ` on the generators. `twistedBurau w X` takes `z` to the values on
the elements `w(xᵢ)`. Its coefficients are the Fox derivatives of `w(xᵢ)` by `xⱼ`, applied to the representation.

The exterior of the closed braid collapses to the complex of this presentation. Its chain complex with coefficients in
`A` has the torsion

  `τ = det (1 - B)₀₀ / det (1 - X₀)`,

where `B = twistedBurau w X` and `( )₀₀` means that the first relation and the first generator are deleted. This is
Wada's form of the torsion. For `Xᵢ = t ^ eᵢ Ad ρ(xᵢ)` it is the polynomial torsion of Dubois and Yamaguchi, up to
sign and a power of `t`.

* `stepBurau`, `twistedBurau`: the cocycle values after a crossing and after a word.
* `reducedDet`: the determinant with the first strand deleted.
* `components`: the number of components of the closed braid.
* `adjointTorsion w ρ e`: the torsion for `t ^ eᵢ Ad ρ(xᵢ)` over the field of rational functions in `t`.
* `TwistedTorsionDuality`: the statement of Dubois and Yamaguchi, equation (32), for closed braids.

-- Ref: [dubois-yamaguchi2012-multivariable-torsion] J. Dubois, Y. Yamaguchi, arXiv:0906.1500, Theorem 14 and
equations (32), (33).
-/

set_option autoImplicit false

namespace TwistedTorsion

open ClosedBraid OneLoopTorsion

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] {n : ℕ}

/-- The values of a cocycle after one crossing. For `σᵢ` the tuple `(xᵢ, xᵢ₊₁)` becomes `(xᵢ xᵢ₊₁ xᵢ⁻¹, xᵢ)`, and the
cocycle rule `z(gh) = z(g) + g z(h)` gives the value `zᵢ + Xᵢ zᵢ₊₁ - Xᵢ Xᵢ₊₁ Xᵢ⁻¹ zᵢ` on the first entry. -/
def stepBurau : Fin n × Bool → (Fin (n + 1) → (Module.End R A)ˣ) → (Fin (n + 1) → A) → Fin (n + 1) → A
  | (i, true), X, z => put i (z i.castSucc + X i.castSucc • z i.succ -
      (X i.castSucc * X i.succ * (X i.castSucc)⁻¹) • z i.castSucc) (z i.castSucc) z
  | (i, false), X, z => put i (z i.succ)
      ((X i.succ)⁻¹ • (z i.castSucc + X i.castSucc • z i.succ - z i.succ)) z

/-- **The twisted Burau map** of a braid word: the values of the cocycle `z` on the images of the generators. -/
def burauFun : Word n → (Fin (n + 1) → (Module.End R A)ˣ) → (Fin (n + 1) → A) → Fin (n + 1) → A
  | [], _, z => z
  | g :: w, X, z => stepBurau g (acts w X) (burauFun w X z)

theorem put_add {M : Type*} [Add M] (i : Fin n) (a b a' b' : M) (Y Y' : Fin (n + 1) → M) :
    put i (a + a') (b + b') (Y + Y') = put i a b Y + put i a' b' Y' := by
  refine funext fun k => ?_
  by_cases h2 : k = i.succ
  · subst h2; simp [put_succ]
  by_cases h1 : k = i.castSucc
  · subst h1; simp [put_castSucc]
  · simp [put_of_ne h1 h2]

theorem put_smul {M S : Type*} [SMul S M] (i : Fin n) (c : S) (a b : M) (Y : Fin (n + 1) → M) :
    put i (c • a) (c • b) (c • Y) = c • put i a b Y := by
  refine funext fun k => ?_
  by_cases h2 : k = i.succ
  · subst h2; simp [put_succ]
  by_cases h1 : k = i.castSucc
  · subst h1; simp [put_castSucc]
  · simp [put_of_ne h1 h2]

/-- The step as a linear map. -/
def stepLin (g : Fin n × Bool) (X : Fin (n + 1) → (Module.End R A)ˣ) : (Fin (n + 1) → A) →ₗ[R] Fin (n + 1) → A where
  toFun := stepBurau g X
  map_add' z z' := by
    obtain ⟨i, _ | _⟩ := g <;> simp only [stepBurau, ← put_add] <;> congr 1 <;>
      simp only [Pi.add_apply, smul_add, smul_sub] <;> abel
  map_smul' c z := by
    have hc : ∀ (u : (Module.End R A)ˣ) (a : A), u • c • a = c • u • a := fun u a => map_smul (u : Module.End R A) c a
    obtain ⟨i, _ | _⟩ := g <;> simp only [stepBurau, ← put_smul, RingHom.id_apply] <;> congr 1 <;>
      simp only [Pi.smul_apply, smul_add, smul_sub, hc]

/-- The twisted Burau map as a linear map. -/
def twistedBurau : Word n → (Fin (n + 1) → (Module.End R A)ˣ) → (Fin (n + 1) → A) →ₗ[R] Fin (n + 1) → A
  | [], _ => LinearMap.id
  | g :: w, X => stepLin g (acts w X) ∘ₗ twistedBurau w X

/-- The affine map `a ↦ X a + z`. Pairs `(X, z)` multiply by the cocycle rule. -/
def aff (X : (Module.End R A)ˣ) (z : A) : Equiv.Perm A where
  toFun a := X • a + z
  invFun a := X⁻¹ • (a - z)
  left_inv a := by simp
  right_inv a := by simp

/-- **The twisted Burau map gives the cocycle values**: Artin's action on the affine maps `(Xᵢ, zᵢ)` has the translation
parts `twistedBurau w X z`. -/
theorem acts_aff (w : Word n) (X : Fin (n + 1) → (Module.End R A)ˣ) (z : Fin (n + 1) → A) :
    (acts w fun k => aff (X k) (z k)) = fun k => aff (acts w X k) (twistedBurau w X z k) := by
  induction w with
  | nil => rfl
  | cons g w ih =>
    rw [acts, ih]
    obtain ⟨i, _ | _⟩ := g <;> refine funext fun k => ?_ <;> by_cases h2 : k = i.succ <;>
      by_cases h1 : k = i.castSucc
    all_goals first
      | (exact absurd (h1.symm.trans h2) (Fin.castSucc_lt_succ (i := _)).ne)
      | (subst h1; simp only [acts, act, twistedBurau, LinearMap.comp_apply, stepLin, LinearMap.coe_mk, AddHom.coe_mk,
          stepBurau, put_castSucc]
         try (refine Equiv.ext fun a => ?_
              simp only [Equiv.Perm.mul_apply, Equiv.Perm.inv_def, aff, Equiv.coe_fn_mk, Equiv.coe_fn_symm_mk, mul_smul,
                smul_add, smul_sub]
              abel))
      | (subst h2; simp only [acts, act, twistedBurau, LinearMap.comp_apply, stepLin, LinearMap.coe_mk, AddHom.coe_mk,
          stepBurau, put_succ]
         try (refine Equiv.ext fun a => ?_
              simp only [Equiv.Perm.mul_apply, Equiv.Perm.inv_def, aff, Equiv.coe_fn_mk, Equiv.coe_fn_symm_mk, mul_smul,
                smul_add, smul_sub]
              abel))
      | simp only [acts, act, twistedBurau, LinearMap.comp_apply, stepLin, LinearMap.coe_mk, AddHom.coe_mk, stepBurau,
          put_of_ne h1 h2]

/-- The endomorphism of the strands `1, …, n` left when the strand `0` is deleted. -/
def deleteFirst (f : (Fin (n + 1) → A) →ₗ[R] Fin (n + 1) → A) : (Fin n → A) →ₗ[R] Fin n → A :=
  LinearMap.funLeft R A Fin.succ ∘ₗ f ∘ₗ LinearMap.pi (Fin.cons 0 fun i => LinearMap.proj i)

/-- `det (1 - B)₀₀`, with the first relation and the first generator deleted. -/
noncomputable def reducedDet (w : Word n) (X : Fin (n + 1) → (Module.End R A)ˣ) : R :=
  LinearMap.det (deleteFirst (LinearMap.id - twistedBurau w X))

/-- The permutation of the strands. -/
def perm (w : Word n) : Equiv.Perm (Fin (n + 1)) := (w.map fun g => Equiv.swap g.1.castSucc g.1.succ).prod

/-- **The number of components** of the closed braid: the number of cycles of the permutation, fixed points included. -/
noncomputable def components (w : Word n) : ℕ := Nat.card (Quotient (Equiv.Perm.SameCycle.setoid (perm w)))

/-- `c Ad g`, for a unit `c` and `g` in `SL₂`. -/
noncomputable def scaledAd {S : Type*} [CommRing S] (c : Sˣ) (g : SL2 S) : (Module.End S (Fin 3 → S))ˣ :=
  Units.map (algebraMap S (Module.End S (Fin 3 → S))).toMonoidHom c * (Ad (A := S)).toHomUnits g

variable (k : Type*) [CommRing k] [IsDomain k]

/-- The variable `t` as a unit of the field of rational functions. -/
noncomputable def tUnit : (RatFunc k)ˣ := Units.mk0 RatFunc.X
  (RatFunc.algebraMap_X (K := k) ▸ RatFunc.algebraMap_ne_zero Polynomial.X_ne_zero)

variable {k}

/-- The tuple `t ^ eᵢ Ad ρ(xᵢ)` over the rational functions. -/
noncomputable def adjointTuple {n : ℕ} (ρ : Fin (n + 1) → SL2 k) (e : Fin (n + 1) → ℤ) :
    Fin (n + 1) → (Module.End (RatFunc k) (Fin 3 → RatFunc k))ˣ :=
  fun i => scaledAd (tUnit k ^ e i) (SL2.map (algebraMap k (RatFunc k)) (ρ i))

/-- **The adjoint torsion** `det (1 - B)₀₀ / det (1 - X₀)` for the representation `ρ` of the group of the closed braid
and the homomorphism to the integers that sends the meridian `xᵢ` to `eᵢ`. -/
noncomputable def adjointTorsion (w : Word n) (ρ : Fin (n + 1) → SL2 k) (e : Fin (n + 1) → ℤ) : RatFunc k :=
  reducedDet w (adjointTuple ρ e) /
    LinearMap.det (1 - (adjointTuple ρ e 0 : Module.End (RatFunc k) (Fin 3 → RatFunc k)))

/-- **The duality with sign** (Dubois–Yamaguchi, Theorem 14 with the sign of equation (32)) for the exterior of a closed
braid with `b` components, a representation `ρ` in `SL₂` over an integral domain in which `2 ≠ 0`, and a homomorphism
`φ` to the integers that is positive on the meridians: the torsion for `-φ` is `(-1) ^ b` times the torsion for `φ`,
up to a power of `t`.

Cited result: arxiv-0906.1500v4#theorem:14 (part; missing: the three-manifolds that are not exteriors of links in the
three-sphere) -/
def TwistedTorsionDuality (k : Type*) [CommRing k] [IsDomain k] : Prop := (2 : k) ≠ 0 →
  ∀ (n : ℕ) (w : Word n) (ρ : Fin (n + 1) → SL2 k) (e : Fin (n + 1) → ℤ), acts w ρ = ρ → final w e = e →
    (∀ i, 0 < e i) → ∃ m : ℤ, adjointTorsion w ρ (-e) = (-1) ^ components w * RatFunc.X ^ m * adjointTorsion w ρ e

end TwistedTorsion
