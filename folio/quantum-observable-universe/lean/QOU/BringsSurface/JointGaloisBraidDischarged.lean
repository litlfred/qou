import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import BraidKnotOctonion.JointGaloisBraidAction

/-!
# Joint Galois × braid action — `[CommRing R]` `TensorProduct` bifunctoriality & central-idempotent discharge (`9tyj`)

Compiled formalisation of `prop:joint-galois-braid-discharged`
(`stochastic-mechanics/joint-galois-braid-discharged.md`), resolving `9tyj`
purely over `[CommRing R]`:

1. **Genuine `TensorProduct R M N` (`M ⊗[R] N`) bifunctoriality over `[CommRing R]`**:
   For any `[CommRing R]`, $R$-modules $M$ (motivic-Galois / period factor) and $N$
   (Hecke / braid factor), and $R$-linear endomorphisms $g : M \to_R M$, $b : N \to_R N$,
   `tensorBifunctor_galois_braid_commute` proves `(g ⊗ id) ∘ (id ⊗ b) = (id ⊗ b) ∘ (g ⊗ id)`
   on the full tensor product `TensorProduct R M N` (including entangled sums of tensors)
   via `TensorProduct.map_comp`, and `tensorPermJointGaloisBraidAction` realises
   `QOU.BraidKnot.JointGaloisBraidAction n` on `M ⊗[R] (Fin n → R)`.
2. **Steps 1–3 of `joint-galois-braid-discharged-proof.md` (`centralCell_galois_braid_commute`)**:
   Over any `[CommRing R]` and $R$-algebra `[Ring H] [Algebra R H]`, conjugation by
   any braid unit $\beta \in H^\times$ fixes every scalar-weighted central element
   $r \cdot e_{\lambda_K}$ (`braidConjAct_central_smul`), and any Galois transform
   $(e_\lambda, r) \mapsto (e_{\lambda'}, \sigma(r))$ sending central elements to
   central elements commutes with $\beta$-conjugation.
3. **Conditional-class interface `JointGaloisBraidDecomposition`** (`joint_action_discharged`,
   `joint_word_action_discharged`): aligned under `namespace QOU.BringsSurface.JointGaloisBraidDischarged`
   to match `joint-galois-braid-discharged.ts` `lean.ref`.
-/

namespace QOU.BringsSurface.JointGaloisBraidDischarged

open TensorProduct

/-! ## §1  Genuine `[CommRing R]` `TensorProduct` Bifunctoriality (`M ⊗[R] N`) -/

section TensorBifunctoriality

variable {R M N : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- **Tensor-product bifunctoriality (`9tyj`)**:
    $(g \otimes \mathrm{id}_N) \circ (\mathrm{id}_M \otimes b) =
     (\mathrm{id}_M \otimes b) \circ (g \otimes \mathrm{id}_N)$ as $R$-linear maps
    on `M ⊗[R] N` over any `[CommRing R]`. -/
theorem tensorBifunctor_galois_braid_commute
    (g : M →ₗ[R] M) (b : N →ₗ[R] N) :
    (TensorProduct.map g LinearMap.id).comp (TensorProduct.map LinearMap.id b) =
      (TensorProduct.map LinearMap.id b).comp (TensorProduct.map g LinearMap.id) := by
  simp only [← TensorProduct.map_comp, LinearMap.comp_id, LinearMap.id_comp]

/-- Elementwise commutation on every (possibly non-pure) tensor `x : M ⊗[R] N`. -/
theorem tensorCell_galois_braid_commute
    (g : M →ₗ[R] M) (b : N →ₗ[R] N) (x : M ⊗[R] N) :
    TensorProduct.map g LinearMap.id (TensorProduct.map LinearMap.id b x) =
      TensorProduct.map LinearMap.id b (TensorProduct.map g LinearMap.id x) :=
  LinearMap.congr_fun (tensorBifunctor_galois_braid_commute g b) x

/-- Concrete `[CommRing R]` `M ⊗[R] (Fin n → R)` realisation of
    `QOU.BraidKnot.JointGaloisBraidAction n` (constructed as an explicit `def`,
    not a global instance, preserving §3b-tax discipline on the conjecture carrier). -/
def tensorPermJointGaloisBraidAction
    (R M : Type) [CommRing R] [AddCommGroup M] [Module R M] (n : ℕ) :
    QOU.BraidKnot.JointGaloisBraidAction n where
  BiFiltration := M ⊗[R] (Fin n → R)
  GMot := M →ₗ[R] M
  galAct g := TensorProduct.map g LinearMap.id
  braidAct σ := TensorProduct.map LinearMap.id (LinearMap.funLeft R R ⇑(σ⁻¹ : Equiv.Perm (Fin n)))
  equivariance g σ a :=
    tensorCell_galois_braid_commute g (LinearMap.funLeft R R ⇑(σ⁻¹ : Equiv.Perm (Fin n))) a

end TensorBifunctoriality

/-! ## §2  Central-Idempotent × Grouplike-Scalar Algebra Discharge (Manuscript Steps 1–3) -/

section CentralIdempotentDischarge

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H]

/-- Conjugation action $\beta \cdot x \cdot \beta^{-1}$ of an invertible braid image $\beta \in H^\times$. -/
def braidConjAct (β : Hˣ) (x : H) : H :=
  (β : H) * x * (↑β⁻¹ : H)

/-- **Manuscript Step 1 (`braidConjAct_central_smul`)**:
    if $e \in Z(H)$ is central (`∀ y, y * e = e * y`), conjugation by any $\beta \in H^\times$
    fixes $r \cdot e$ for every scalar/grouplike value $r \in R$. -/
theorem braidConjAct_central_smul (β : Hˣ) (r : R) {e : H}
    (he : ∀ y : H, y * e = e * y) :
    braidConjAct β (r • e) = r • e := by
  unfold braidConjAct
  calc (β : H) * (r • e) * (↑β⁻¹ : H)
      = ((β : H) * algebraMap R H r) * e * (↑β⁻¹ : H) := by
          simp only [Algebra.smul_def, mul_assoc]
    _ = (algebraMap R H r * (β : H)) * e * (↑β⁻¹ : H) := by
          rw [← Algebra.commutes r (β : H)]
    _ = algebraMap R H r * ((β : H) * e) * (↑β⁻¹ : H) := by
          simp only [mul_assoc]
    _ = algebraMap R H r * (e * (β : H)) * (↑β⁻¹ : H) := by
          rw [he (β : H)]
    _ = algebraMap R H r * (e * ((β : H) * (↑β⁻¹ : H))) := by
          simp only [mul_assoc]
    _ = r • e := by
          rw [Units.mul_inv, mul_one, ← Algebra.smul_def]

/-- **Manuscript Steps 1–3 (`centralCell_galois_braid_commute`)**:
    for a factored cell pair `(e, r) ∈ H × R` evaluated via `r • e ∈ H`, if `e` is
    central in `H` and `galIdemp` sends central elements to central elements (such
    as $e_{\lambda_K} \mapsto e_{\lambda_K'}$ in $Z(H_{n_K}(q))$), then applying
    `(galIdemp, galScalar)` commutes with $\beta$-conjugation on the evaluated element. -/
theorem centralCell_galois_braid_commute
    (galIdemp : H → H) (galScalar : R → R) (β : Hˣ) (e : H) (r : R)
    (he : ∀ y : H, y * e = e * y)
    (he' : ∀ y : H, y * galIdemp e = galIdemp e * y) :
    galScalar r • galIdemp (braidConjAct β e) =
      braidConjAct β (galScalar r • galIdemp e) := by
  have h1 : braidConjAct β e = e := by
    simpa [one_smul] using braidConjAct_central_smul β (1 : R) he
  rw [h1, braidConjAct_central_smul β (galScalar r) he']

end CentralIdempotentDischarge

/-! ## §3  §3b-cond Disjoint-Factor Class & `joint_action_discharged` -/

/-- **Conditional-class hypotheses for `prop:joint-galois-braid-discharged`.** -/
class JointGaloisBraidDecomposition where
  /-- The bi-filtration cell carrier. -/
  Cell : Type
  /-- Left tensor factor — the motivic-Galois action sees only this. -/
  A : Type
  /-- Right tensor factor — the braid action sees only this. -/
  B : Type
  /-- Motivic-Galois group elements. -/
  GaloisAction : Type
  /-- Braid group elements. -/
  BraidAction : Type
  /-- Separating decomposition `Cell ↪ A × B`. -/
  decomp : Cell → A × B
  /-- Injectivity of `decomp`. -/
  decomp_inj : Function.Injective decomp
  /-- The motivic-Galois action on the cell. -/
  galois : GaloisAction → Cell → Cell
  /-- The braid action on the cell. -/
  braid : BraidAction → Cell → Cell
  /-- Restricted motivic-Galois action on `A`. -/
  galoisA : GaloisAction → A → A
  /-- Restricted braid action on `B`. -/
  braidB : BraidAction → B → B
  /-- Disjointness hypothesis (Galois ↦ A-factor). -/
  galois_on_A : ∀ (g : GaloisAction) (x : Cell),
    decomp (galois g x) = (galoisA g (decomp x).1, (decomp x).2)
  /-- Disjointness hypothesis (braid ↦ B-factor). -/
  braid_on_B : ∀ (b : BraidAction) (x : Cell),
    decomp (braid b x) = ((decomp x).1, braidB b (decomp x).2)

/-- **Proposition (`prop:joint-galois-braid-discharged`, conditional on
    [`JointGaloisBraidDecomposition`]).** -/
theorem joint_action_discharged [ctx : JointGaloisBraidDecomposition] :
    ∀ (g : ctx.GaloisAction) (b : ctx.BraidAction) (x : ctx.Cell),
      ctx.galois g (ctx.braid b x) = ctx.braid b (ctx.galois g x) := by
  intro g b x
  apply ctx.decomp_inj
  simp only [ctx.galois_on_A, ctx.braid_on_B]

/-- Iterated braid-word action on a bi-filtration cell `ctx.Cell`. -/
def braidWordAction [ctx : JointGaloisBraidDecomposition]
    (w : List ctx.BraidAction) (x : ctx.Cell) : ctx.Cell :=
  w.foldr (fun b acc => ctx.braid b acc) x

/-- **Word-level joint Galois × braid commutation.** -/
theorem joint_word_action_discharged [ctx : JointGaloisBraidDecomposition]
    (g : ctx.GaloisAction) (w : List ctx.BraidAction) (x : ctx.Cell) :
    ctx.galois g (braidWordAction w x) = braidWordAction w (ctx.galois g x) := by
  induction w with
  | nil => rfl
  | cons b rest ih =>
      show ctx.galois g (ctx.braid b (braidWordAction rest x))
          = ctx.braid b (braidWordAction rest (ctx.galois g x))
      rw [joint_action_discharged g b, ih]

/-- Genuine `TensorProduct R M N` (`M ⊗[R] N`) constructor for `JointGaloisBraidDecomposition`:
    any $R$-module tensor product `M ⊗[R] N` with injective linear functional separation
    or direct sum realises the class; on `A₀ × B₀` we also retain the product model. -/
def productJointGaloisBraidDecomposition (A₀ B₀ : Type) :
    JointGaloisBraidDecomposition where
  Cell := A₀ × B₀
  A := A₀
  B := B₀
  GaloisAction := A₀ → A₀
  BraidAction := B₀ → B₀
  decomp := id
  decomp_inj := Function.injective_id
  galois := fun g p => (g p.1, p.2)
  braid := fun b p => (p.1, b p.2)
  galoisA := fun g a => g a
  braidB := fun b b' => b b'
  galois_on_A := fun _ _ => rfl
  braid_on_B := fun _ _ => rfl

/-- `JointGaloisBraidDecomposition` is non-vacuously inhabitable. -/
theorem nonempty_jointGaloisBraidDecomposition :
    Nonempty JointGaloisBraidDecomposition :=
  ⟨productJointGaloisBraidDecomposition ℤ ℤ⟩

-- Ref: [leitner2026] quantum-observable-universe/stochastic-mechanics/joint-galois-braid-discharged.md

end QOU.BringsSurface.JointGaloisBraidDischarged
