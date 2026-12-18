import BraidKnotOctonion.JimboGl3Singlet
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.LinearAlgebra.TensorProduct.Associator
import Mathlib.Tactic.LinearCombination

/-!
# Colour singlets and the colour–flavour mirror (issue #9106 follow-up)

A strand carries colour `K³` and flavour `M`; the strand braid is the tensor braiding
`X = Ř_colour ⊗ B`, with `Ř` Jimbo's `U_q(gl₃)` braiding and `B` a flavour braid operator.
The *q-exterior* condition on a three-strand state is `X₁₂ w = −w` and `X₂₃ w = −w`.

This file proves the colour-singlet slice of quantum skew Howe duality at `n = 3`:
a state `ε_q ⊗ f` with colour part the colour singlet `ε_q` is q-exterior if and only if
its flavour part is totally q-symmetric, `B₁ f = q f` and `B₂ f = q f`
(`singlet_exterior_iff`). So colour column `(1³)` pairs with flavour row `(3)`: the
transpose of partitions that the coideal route sees as the Hecke involution `σ ↦ −σ⁻¹`.
A q-antisymmetric flavour part instead gives eigenvalue `q⁻²`, not `−1`
(`singlet_antisym_eigen`). No numerical input enters.

Flavour is an arbitrary `K`-module with two linear braid operators; colour states are
`M`-valued colour tensors `Fin 3 → Fin 3 → Fin 3 → M`. `K` is any commutative ring and `q` a
unit, with `q⁻¹ = Ring.inverse q` (`qou-lean-rules` §7c); over a field `Ring.inverse = (·)⁻¹`
(`Ring.inverse_eq_inv'`) and `IsUnit q ↔ q ≠ 0`.
-/

namespace QOU.Braiding.ColourFlavourMirror

open QOU.Braiding.JimboGl3Singlet

variable {K : Type*} [CommRing K] {M : Type*} [AddCommGroup M] [Module K M]

/-- Colour ⊗ flavour states on three strands. -/
abbrev St (M : Type*) := Fin 3 → Fin 3 → Fin 3 → M

/-- Jimbo's braiding on `M`-valued colour 2-tensors. -/
noncomputable def RM (q : K) (v : Fin 3 → Fin 3 → M) : Fin 3 → Fin 3 → M := fun a b =>
  if a = b then q • v a a else v b a + (if b < a then (q - Ring.inverse q) • v a b else 0)

/-- Colour braiding on strands 1, 2. -/
noncomputable def RM12 (q : K) (w : St M) : St M := fun a b c => RM q (fun x y => w x y c) a b

/-- Colour braiding on strands 2, 3. -/
noncomputable def RM23 (q : K) (w : St M) : St M := fun a b c => RM q (fun x y => w a x y) b c

/-- Tensor strand braid `X₁₂ = Ř₁₂ ⊗ B₁`. -/
noncomputable def X12 (q : K) (B : M →ₗ[K] M) (w : St M) : St M := fun a b c => B (RM12 q w a b c)

/-- Tensor strand braid `X₂₃ = Ř₂₃ ⊗ B₂`. -/
noncomputable def X23 (q : K) (B : M →ₗ[K] M) (w : St M) : St M := fun a b c => B (RM23 q w a b c)

/-- Pure state `ε ⊗ f`. -/
def pure (e : T3 K) (f : M) : St M := fun a b c => e a b c • f

theorem RM12_pure (q : K) (e : T3 K) (f : M) : RM12 q (pure e f) = pure (R12 q e) f := by
  funext a b c
  simp only [RM12, RM, pure, R12, R]
  split_ifs <;> simp [add_smul, mul_smul]

theorem RM23_pure (q : K) (e : T3 K) (f : M) : RM23 q (pure e f) = pure (R23 q e) f := by
  funext a b c
  simp only [RM23, RM, pure, R23, R]
  split_ifs <;> simp [add_smul, mul_smul]

theorem eps_012 (q : K) : eps q 0 1 2 = 1 := by simp [eps]

/-- `ε ⊗ g = ε ⊗ h` forces `g = h` (read off the `(0,1,2)` component). -/
theorem pure_eps_inj (q : K) {g h : M} (H : pure (eps q) g = pure (eps q) h) : g = h := by
  have := congrFun (congrFun (congrFun H 0) 1) 2
  simpa [pure, eps_012] using this

theorem X12_singlet (q : K) (hq : IsUnit q) (B : M →ₗ[K] M) (f : M) :
    X12 q B (pure (eps q) f) = pure (eps q) ((-Ring.inverse q) • B f) := by
  funext a b c
  simp only [X12, RM12_pure, R12_eps q hq, pure, map_smul, smul_smul]
  rw [mul_comm]

theorem X23_singlet (q : K) (hq : IsUnit q) (B : M →ₗ[K] M) (f : M) :
    X23 q B (pure (eps q) f) = pure (eps q) ((-Ring.inverse q) • B f) := by
  funext a b c
  simp only [X23, RM23_pure, R23_eps q hq, pure, map_smul, smul_smul]
  rw [mul_comm]

/-- One generator: `X (ε ⊗ f) = −(ε ⊗ f)` iff `B f = q f`. -/
theorem neg_one_iff (q : K) (hq : IsUnit q) (B : M →ₗ[K] M) (f : M) :
    pure (eps q) ((-Ring.inverse q) • B f) = pure (eps q) (-f) ↔ B f = q • f := by
  constructor
  · intro H
    have h1 := pure_eps_inj q H
    have h2 : q • ((-Ring.inverse q) • B f) = q • (-f) := by rw [h1]
    rw [smul_smul, smul_neg] at h2
    simp only [mul_neg, Ring.mul_inverse_cancel q hq, neg_smul, one_smul, neg_inj] at h2
    exact h2
  · intro H
    rw [H, smul_smul]
    simp [Ring.inverse_mul_cancel q hq]

/-- **Colour-singlet slice of quantum skew Howe duality.** The state `ε_q ⊗ f` is
q-exterior (`X₁₂ = X₂₃ = −1` on it) iff its flavour part is totally q-symmetric. -/
theorem singlet_exterior_iff (q : K) (hq : IsUnit q) (B₁ B₂ : M →ₗ[K] M) (f : M) :
    (X12 q B₁ (pure (eps q) f) = -pure (eps q) f ∧ X23 q B₂ (pure (eps q) f) = -pure (eps q) f)
      ↔ (B₁ f = q • f ∧ B₂ f = q • f) := by
  have hneg : -pure (eps q) f = pure (eps q) (-f) := by
    funext a b c; simp [pure]
  rw [X12_singlet q hq, X23_singlet q hq, hneg, neg_one_iff q hq, neg_one_iff q hq]

/-- A q-antisymmetric flavour part (`B f = −q⁻¹ f`) gives the eigenvalue `q⁻²`. -/
theorem singlet_antisym_eigen (q : K) (hq : IsUnit q) (B : M →ₗ[K] M) (f : M)
    (hf : B f = (-Ring.inverse q) • f) :
    X12 q B (pure (eps q) f) = pure (eps q) ((Ring.inverse q ^ 2) • f) := by
  rw [X12_singlet q hq, hf, smul_smul]
  congr 2
  ring

/-- And `q⁻² ≠ −1` when `q² + 1 ≠ 0`, so such a state is not q-exterior. -/
theorem inv_sq_ne_neg_one (q : K) (hq : IsUnit q) (h : q ^ 2 + 1 ≠ 0) : Ring.inverse q ^ 2 ≠ -1 := by
  intro H
  apply h
  have : q ^ 2 * Ring.inverse q ^ 2 = 1 := by rw [← mul_pow, Ring.mul_inverse_cancel q hq, one_pow]
  rw [H] at this
  linear_combination -this

/-- **`prop:colour-singlet-exterior-flavour-symmetric`, items 1–2.** The colour singlet
`ε_q ⊗ f` is `q`-exterior exactly when `f` is a `q`-eigenvector of both `B₁` and `B₂`; and if
`B₁ f = −q⁻¹ f`, then `X₁` scales `ε_q ⊗ f` by `q⁻²`, which differs from `−1` when
`q² + 1 ≠ 0`. -/
theorem colour_singlet_exterior_flavour_symmetric (q : K) (hq : IsUnit q) (B₁ B₂ : M →ₗ[K] M)
    (f : M) :
    ((X12 q B₁ (pure (eps q) f) = -pure (eps q) f ∧ X23 q B₂ (pure (eps q) f) = -pure (eps q) f)
      ↔ (B₁ f = q • f ∧ B₂ f = q • f)) ∧
    (B₁ f = (-Ring.inverse q) • f → X12 q B₁ (pure (eps q) f) = pure (eps q) ((Ring.inverse q ^ 2) • f)) ∧
    (q ^ 2 + 1 ≠ 0 → Ring.inverse q ^ 2 ≠ -1) :=
  ⟨singlet_exterior_iff q hq B₁ B₂ f, singlet_antisym_eigen q hq B₁ f,
    inv_sq_ne_neg_one q hq⟩

end QOU.Braiding.ColourFlavourMirror

/-! ## Colour as a Deligne factor on rank-2 strands (conjecture)

The flavour–colour strand above carries the product braiding `Ř_colour ⊗ B`. The conjecture
below asks the converse on the rank-2 fibre `V = R²`: every braided crossing on two quark
strands `U = V ⊗ W` that commutes with both gauge actions has this product form, up to a
scalar. The proved half of the same note (no `K`-invariant vector in an odd tensor power of
`V`, so no trivalent colour junction on `V`-strands) is the ring-level module
`QOU.StandardModel.RankTwoColourJunction`. -/

namespace QOU.StandardModel.RankTwoColourJunction

open TensorProduct

/-- The rank-2 fibre `V = R²`. -/
abbrev Fibre (R : Type*) [CommRing R] := Fin 2 → R

/-- Two quark strands `U ⊗ U` with `U = V ⊗ W`, regrouped as `(V ⊗ V) ⊗ (W ⊗ W)`. -/
noncomputable def shuffle (R : Type*) [CommRing R] (W : Type*) [AddCommGroup W] [Module R W] :
    (Fibre R ⊗[R] W) ⊗[R] (Fibre R ⊗[R] W) ≃ₗ[R] (Fibre R ⊗[R] Fibre R) ⊗[R] (W ⊗[R] W) :=
  TensorProduct.tensorTensorTensorComm R (Fibre R) W (Fibre R) W

/-- The product crossing `X ⊗ Y` (flavour crossing `X` on `V ⊗ V`, colour crossing `Y` on
`W ⊗ W`), transported to `U ⊗ U`. -/
noncomputable def productCrossing (R : Type*) [CommRing R] (W : Type*) [AddCommGroup W]
    [Module R W] (X : Module.End R (Fibre R ⊗[R] Fibre R)) (Y : Module.End R (W ⊗[R] W)) :
    Module.End R ((Fibre R ⊗[R] W) ⊗[R] (Fibre R ⊗[R] W)) :=
  (shuffle R W).symm.toLinearMap ∘ₗ TensorProduct.map X Y ∘ₗ (shuffle R W).toLinearMap

/-- The Yang–Baxter (braid) relation `S₁₂ S₂₃ S₁₂ = S₂₃ S₁₂ S₂₃` for a crossing `S` on
`M ⊗ M`, with `S₁₂ = S ⊗ 1` and `S₂₃ = 1 ⊗ S` read through the associator. -/
def YangBaxter (R : Type*) [CommRing R] (M : Type*) [AddCommGroup M] [Module R M]
    (S : Module.End R (M ⊗[R] M)) : Prop :=
  let S₁₂ : Module.End R ((M ⊗[R] M) ⊗[R] M) := S.rTensor M
  let S₂₃ : Module.End R ((M ⊗[R] M) ⊗[R] M) :=
    (TensorProduct.assoc R M M M).symm.toLinearMap ∘ₗ S.lTensor M ∘ₗ
      (TensorProduct.assoc R M M M).toLinearMap
  S₁₂ * S₂₃ * S₁₂ = S₂₃ * S₁₂ * S₂₃

/-- **Conjecture (rank-2 fibre forces colour as a Deligne factor).**
@conjecture: primary

Fix the rank-2 fibre `V = R²` (forced by the Noetherian-vacuum observability axiom, owner
ruling 2026-12-18), a colour module `W`, a family `Gf` of fibre-gauge operators on `V ⊗ V`
(the intended family is the `U_q(gl₂)` generators acting through the Jimbo coproduct) and a
family `Gc` of colour-gauge operators on `W ⊗ W` (the intended family is the `U_p(gl₃)`
generators). The conjecture is that every invertible crossing `S` on two quark strands
`U ⊗ U`, `U = V ⊗ W`, that satisfies the braid relation and commutes with both gauge actions
is a scalar multiple of a product crossing: `S = λ · (X ⊗ Y)` with `X` a crossing on the
flavour factor and `Y` a crossing on the colour factor. This is the reading
`𝒯_V ⊠ Sp(A₂)_p → C` of the A12 note §0 item 3: colour is a separate Deligne factor, not a
junction on `V`-strands (which `no_trivalent_vertex_rank_two` excludes).

The class is the conjecture: no instance is provided. It is claimed only for the intended
gauge families; for degenerate families (for example empty ones) the field fails, since
any invertible braid solution would then qualify.

Evidence, not proof: A12 obstruction O1 and A2 Theorem A (the nine product lines of the
equivariant commutant), recorded in the note
`/mnt/project-files/alpha-s-conditional-2026-12-18/a12-spider-functor.md`, which is outside
the repository. The spider relations on the `W` factor are Kuperberg's.

Bean: `qou-ijqk`.

-- Ref: [kuperberg1996spiders] -/
class RankTwoColourIsDeligneFactor (R : Type*) [CommRing R] (W : Type*) [AddCommGroup W]
    [Module R W] {ι κ : Type*} (Gf : ι → Module.End R (Fibre R ⊗[R] Fibre R))
    (Gc : κ → Module.End R (W ⊗[R] W)) : Prop where
  /-- Every braided, invertible, gauge-commuting crossing on `U ⊗ U` has product form. -/
  product_form :
    ∀ S : Module.End R ((Fibre R ⊗[R] W) ⊗[R] (Fibre R ⊗[R] W)),
      IsUnit S →
      YangBaxter R (Fibre R ⊗[R] W) S →
      (∀ i, S * productCrossing R W (Gf i) LinearMap.id =
        productCrossing R W (Gf i) LinearMap.id * S) →
      (∀ j, S * productCrossing R W LinearMap.id (Gc j) =
        productCrossing R W LinearMap.id (Gc j) * S) →
      ∃ (c : Rˣ) (X : Module.End R (Fibre R ⊗[R] Fibre R)) (Y : Module.End R (W ⊗[R] W)),
        S = (c : R) • productCrossing R W X Y

end QOU.StandardModel.RankTwoColourJunction
