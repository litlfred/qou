/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesSpinorModule
import QOU.Lichnerowicz.DolbeaultDiracSquare
import QOU.Core.DiracPowerExpansion

/-!
# The off-diagonal twisted derivations exist, and they give a Dirac operator on Podleś spinors

Owner, 2026-12-07: *"Try all with you what you can derive"*. Audit:
`docs/audits/2026-12-07-spinor-module-categorical-dirac.md` §5–§6.

`OqSU2TwistedDerivations.lean` showed that at the pivotal twist `u = q⁻¹` a twisted derivation
is determined by `φ(α), φ(β), φ(γ)`, but left their existence open. This file proves they exist,
over any commutative ring, and builds a Dirac operator on the Podleś spinors from them.

## Results (sorry-free)

**§5 Existence.** For every `a b c ∈ R` the matrices
`α ↦ [[1, a], [0, q⁻¹]]`, `β ↦ [[0, b], [0, 0]]`, `γ ↦ [[0, c], [0, 0]]`, `δ ↦ [[1, −qa], [0, q]]`
satisfy the seven relations (`twist_quad`), so they define `twistHom : O_q(SU(2)) → M₂(R)`.
Its image is upper triangular (`twistHom_lower`); the diagonal entries are the counit and
`χ_{q⁻¹}` (`entry00_eq`, `entry11_eq`); the corner `twistDer` is an `(ε, χ_{q⁻¹})`-twisted
derivation (`twistDer_leibniz`) with values `(a, b, c, −qa)`. So the space of twisted
derivations at the pivotal twist is exactly three-dimensional (with
`twistedDerivation_ext`), the size of Woronowicz's 3D calculus.

**§6 The Dirac operator.** The left-invariant fields `X_φ = (id ⊗ φ)Δ` (`field`) act on the
generators by `α ↦ aα + cβ`, `β ↦ bα − qaβ`, `γ ↦ aγ + cδ`, `δ ↦ bγ − qaδ`.
* `field_shift`: a field that shifts each generator's weight by `s` maps `F n` to `F (n + s)`.
* `raise_shift`, `lower_shift`: `X₊ = X_{(0,1,0)}` maps `F n → F (n + 2)`, `X₋ = X_{(0,0,1)}`
  maps `F n → F (n − 2)`.
* `dirac`: `D(x, y) = (X₊ y, X₋ x)` on `A ⊕ A`, preserving the Podleś spinors
  `F 1 ⊕ F (−1)` (`dirac_podles`). It is odd for `Γ = diag(1, −1)` (`dirac_odd`), which is
  the Reeb derivation there.
* `podles_corpus_sq`: the corpus operator `q⁻¹D + (ℏm)Γ` squares to `q⁻²D² + (ℏm)²`.
* `dirac_sq_alpha`, `dirac_sq_beta`: `D² = 1` on the lowest spinors `α ∈ F 1`, `β ∈ F (−1)`.

**§7 Lifts.** `corpus_sq_midpoint`: if the Reeb lift `L` satisfies `2L = Γ` (the Levi-Civita
lift, the midpoint of the orbital lift `Γ` and the Kosmann lift `0`), then
`4𝒟² = 4q⁻²D² + ℏ²`, with no fraction in the statement.

Scope: `D` is built from the left-invariant fields of the twisted derivations; that it equals
Dąbrowski–Sitarz's operator up to normalisation, and its full spectrum, are not proved. No
measured value enters.
-/

namespace QOU.QuantumGroup.PodlesSpinorDirac

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! ## §5 Twisted derivations as algebra maps into `2 × 2` matrices -/

/-- Image of `α`. -/
def tA (a : R) : Matrix (Fin 2) (Fin 2) R := !![1, a; 0, ((q⁻¹ : Rˣ) : R)]
/-- Image of `β`. -/
def tB (b : R) : Matrix (Fin 2) (Fin 2) R := !![0, b; 0, 0]
/-- Image of `γ`. -/
def tG (c : R) : Matrix (Fin 2) (Fin 2) R := !![0, c; 0, 0]
/-- Image of `δ`. -/
def tD (a : R) : Matrix (Fin 2) (Fin 2) R := !![1, -((q : R) * a); 0, (q : R)]

/-- The four matrices satisfy the seven relations, for every `a b c`. -/
theorem twist_quad (a b c : R) : IsOqSU2Quadruple q (tA q a) (tB b) (tG c) (tD q a) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [tA, tB, tG, tD, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (-b) * h1
    | linear_combination (-c) * h1
    | linear_combination (-a) * h1


/-- The algebra map `O_q(SU(2)) → M₂(R)` of the quadruple. -/
noncomputable def twistHom (a b c : R) : OqSU2 R q →ₐ[R] Matrix (Fin 2) (Fin 2) R :=
  liftQuadruple q _ _ _ _ (twist_quad q a b c)

/-- Every image is upper triangular. -/
theorem twistHom_lower (a b c : R) (x : OqSU2 R q) : twistHom q a b c x 1 0 = 0 := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R (OqSU2Rel (R := R) q) x
  induction y using FreeAlgebra.induction with
  | grade0 r =>
    rw [AlgHom.commutes, AlgHom.commutes]
    simp [Algebra.algebraMap_eq_smul_one]
  | grade1 i =>
    have : twistHom q a b c (RingQuot.mkAlgHom R (OqSU2Rel q) (FreeAlgebra.ι R i)) =
        (![tA q a, tB b, tG c, tD q a] : Fin 4 → _) i := liftQuadruple_gen q _ _ _ _ _ i
    rw [this]; fin_cases i <;> simp [tA, tB, tG, tD]
  | mul x y hx hy =>
    rw [map_mul, map_mul, Matrix.mul_apply, Fin.sum_univ_two, hx, hy]; simp
  | add x y hx hy => rw [map_add, map_add, Matrix.add_apply, hx, hy, add_zero]

/-- The `(0,0)` entry is the counit. -/
noncomputable def entry00 (a b c : R) : OqSU2 R q →ₐ[R] R where
  toFun x := twistHom q a b c x 0 0
  map_one' := by simp
  map_mul' x y := by
    rw [map_mul, Matrix.mul_apply, Fin.sum_univ_two, twistHom_lower]; ring
  map_zero' := by simp
  map_add' x y := by simp
  commutes' r := by rw [AlgHom.commutes]; simp [Algebra.algebraMap_eq_smul_one]

/-- The `(1,1)` entry is the diagonal character at `u = q⁻¹`. -/
noncomputable def entry11 (a b c : R) : OqSU2 R q →ₐ[R] R where
  toFun x := twistHom q a b c x 1 1
  map_one' := by simp
  map_mul' x y := by
    rw [map_mul, Matrix.mul_apply, Fin.sum_univ_two, twistHom_lower]; ring
  map_zero' := by simp
  map_add' x y := by simp
  commutes' r := by rw [AlgHom.commutes]; simp [Algebra.algebraMap_eq_smul_one]

theorem entry00_eq (a b c : R) : entry00 q a b c = counit q := by
  apply algHom_ext <;> simp [entry00, twistHom, tA, tB, tG, tD, diagCharAlgHom]

theorem entry11_eq (a b c : R) : entry11 q a b c = diagCharAlgHom q q⁻¹ := by
  apply algHom_ext <;> simp [entry11, twistHom, tA, tB, tG, tD, diagCharAlgHom]

/-- The twisted derivation: the `(0,1)` entry. -/
noncomputable def twistDer (a b c : R) : OqSU2 R q →ₗ[R] R where
  toFun x := twistHom q a b c x 0 1
  map_add' x y := by simp
  map_smul' r x := by simp

/-- **Existence.** `φ(xy) = φ(x) χ_{q⁻¹}(y) + ε(x) φ(y)`, for every `a b c`. -/
theorem twistDer_leibniz (a b c : R) (x y : OqSU2 R q) :
    twistDer q a b c (x * y) =
      twistDer q a b c x * diagCharAlgHom q q⁻¹ y + counit q x * twistDer q a b c y := by
  rw [← entry11_eq q a b c, ← entry00_eq q a b c]
  simp only [twistDer, entry00, entry11, LinearMap.coe_mk, AddHom.coe_mk, AlgHom.coe_mk,
    RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, map_mul, Matrix.mul_apply, Fin.sum_univ_two]
  ring

@[simp] theorem twistDer_alpha (a b c : R) : twistDer q a b c (α q) = a := by
  simp [twistDer, twistHom, tA]
@[simp] theorem twistDer_beta (a b c : R) : twistDer q a b c (β q) = b := by
  simp [twistDer, twistHom, tB]
@[simp] theorem twistDer_gamma (a b c : R) : twistDer q a b c (γ q) = c := by
  simp [twistDer, twistHom, tG]
@[simp] theorem twistDer_delta (a b c : R) : twistDer q a b c (δ q) = -((q : R) * a) := by
  simp [twistDer, twistHom, tD]

/-! ## §6 The left-invariant fields and the Dirac operator on Podleś spinors -/

/-- The left-invariant field `X_φ = (id ⊗ φ)Δ` of the twisted derivation. -/
noncomputable def field (a b c : R) : OqSU2 R q →ₗ[R] OqSU2 R q := leftInvOp q (twistDer q a b c)

theorem field_leibniz (a b c : R) (f g : OqSU2 R q) :
    field q a b c (f * g) =
      field q a b c f * rightTrans q (diagCharAlgHom q q⁻¹) g + f * field q a b c g :=
  leftInvOp_leibniz q _ _ (twistDer_leibniz q a b c) f g

theorem field_alpha (a b c : R) : field q a b c (α q) = a • α q + c • β q := by
  simp [field, leftInvOp, coprod_alpha]
theorem field_beta (a b c : R) : field q a b c (β q) = b • α q + (-((q : R) * a)) • β q := by
  simp [field, leftInvOp, coprod_beta]
theorem field_gamma (a b c : R) : field q a b c (γ q) = a • γ q + c • δ q := by
  simp [field, leftInvOp, coprod_gamma]
theorem field_delta (a b c : R) : field q a b c (δ q) = b • γ q + (-((q : R) * a)) • δ q := by
  simp [field, leftInvOp, coprod_delta]

theorem field_one (a b c : R) : field q a b c 1 = 0 := by
  simp [field, leftInvOp, twistDer, Algebra.TensorProduct.one_def]

theorem mono_mem (l : List (Fin 4)) : mono (R := R) q l ∈ F q (wordWt l) :=
  Submodule.subset_span ⟨l, rfl, rfl⟩

theorem mem_F_of_eq {m n : ℤ} (h : m = n) {x : OqSU2 R q} (hx : x ∈ F q m) : x ∈ F q n :=
  h ▸ hx

theorem F_add {n : ℤ} {x y : OqSU2 R q} (hx : x ∈ F q n) (hy : y ∈ F q n) : x + y ∈ F q n :=
  Submodule.add_mem _ hx hy

theorem F_smul {n : ℤ} (r : R) {x : OqSU2 R q} (hx : x ∈ F q n) : r • x ∈ F q n := Submodule.smul_mem _ r hx

theorem F_mul {m n k : ℤ} {x y : OqSU2 R q} (hx : x ∈ F q m) (hy : y ∈ F q n) (h : m + n = k) : x * y ∈ F q k :=
  mem_F_of_eq q h (wtSpan_mul_le q m n (Submodule.mul_mem_mul hx hy))

/-- Induction on elements of weight `n`: words, sums and multiples. -/
theorem F_induction {n : ℤ} {P : OqSU2 R q → Prop} (word : ∀ l, wordWt l = n → P (mono q l)) (zero : P 0)
    (add : ∀ x y, P x → P y → P (x + y)) (smul : ∀ (r : R) x, P x → P (r • x)) {x : OqSU2 R q} (hx : x ∈ F q n) :
    P x := by
  induction hx using Submodule.span_induction with
  | mem y hy => obtain ⟨l, hl, rfl⟩ := hy; exact word l hl
  | zero => exact zero
  | add y z _ _ hy hz => exact add y z hy hz
  | smul r y _ hy => exact smul r y hy

/-- Every element of weight `m + n` is a sum of products of weights `m` and `n`, as an induction principle. -/
theorem F_mul_induction (m n : ℤ) {k : ℤ} (hk : m + n = k) {P : OqSU2 R q → Prop}
    (mul : ∀ x ∈ F q m, ∀ y ∈ F q n, P (x * y))
    (add : ∀ x ∈ F q k, ∀ y ∈ F q k, P x → P y → P (x + y)) {x : OqSU2 R q} (hx : x ∈ F q k) : P x := by
  subst hk
  rw [← oqSU2_strongly_graded] at hx
  induction hx using Submodule.mul_induction_on' with
  | mem_mul_mem u hu v hv => exact mul u hu v hv
  | add p hp p' hp' ih ih' => exact add p (wtSpan_mul_le q m n hp) p' (wtSpan_mul_le q m n hp') ih ih'

/-- **Weight shift.** If `X_φ` shifts every generator's weight by `s`, it maps `F n` to `F (n + s)`. -/
theorem field_shift (a b c : R) (s : ℤ)
    (hgen : ∀ i, field q a b c (gen q i) ∈ F q (wt i + s)) (n : ℤ) {x : OqSU2 R q}
    (hx : x ∈ F q n) : field q a b c x ∈ F q (n + s) := by
  have hmono : ∀ l, field q a b c (mono q l) ∈ F q (wordWt l + s) := by
    intro l
    induction l with
    | nil => simp [mono, field_one]
    | cons i l ih =>
      have hm : mono (R := R) q (i :: l) = gen q i * mono q l := by simp [mono]
      have hw : wordWt (i :: l) = wt i + wordWt l := by simp [wordWt]
      rw [hm, field_leibniz, hw]
      refine Submodule.add_mem _ ?_ ?_
      · have hR := rightTrans_F q q⁻¹ _ (mono_mem q l)
        rw [hR, Algebra.mul_smul_comm]
        refine Submodule.smul_mem _ _ (mem_F_of_eq q (m := wt i + s + wordWt l) (by ring) ?_)
        exact wtSpan_mul_le q _ _ (Submodule.mul_mem_mul (hgen i) (mono_mem q l))
      · exact mem_F_of_eq q (m := wt i + (wordWt l + s)) (by ring)
          (wtSpan_mul_le q _ _ (Submodule.mul_mem_mul (gen_mem q i) ih))
  induction hx using Submodule.span_induction with
  | mem y hy => obtain ⟨l, rfl, rfl⟩ := hy; exact hmono l
  | zero => simp
  | add y z _ _ hy hz => rw [map_add]; exact Submodule.add_mem _ hy hz
  | smul r y _ hy => rw [map_smul]; exact Submodule.smul_mem _ _ hy

/-- The raising field `X₊ = X_{(0,1,0)}`: `β ↦ α`, `δ ↦ γ`, `α, γ ↦ 0`. -/
noncomputable abbrev raise : OqSU2 R q →ₗ[R] OqSU2 R q := field q 0 1 0
/-- The lowering field `X₋ = X_{(0,0,1)}`: `α ↦ β`, `γ ↦ δ`, `β, δ ↦ 0`. -/
noncomputable abbrev lower : OqSU2 R q →ₗ[R] OqSU2 R q := field q 0 0 1

theorem raise_shift (n : ℤ) {x : OqSU2 R q} (hx : x ∈ F q n) : raise q x ∈ F q (n + 2) := by
  refine field_shift q 0 1 0 2 (fun i => ?_) n hx
  fin_cases i
  · show raise q (α q) ∈ _; simp [field_alpha]
  · show raise q (β q) ∈ _; simpa [field_beta, wt] using alpha_mem (R := R) q
  · show raise q (γ q) ∈ _; simp [field_gamma]
  · show raise q (δ q) ∈ _; simpa [field_delta, wt] using gamma_mem (R := R) q

theorem lower_shift (n : ℤ) {x : OqSU2 R q} (hx : x ∈ F q n) : lower q x ∈ F q (n - 2) := by
  rw [sub_eq_add_neg]
  refine field_shift q 0 0 1 (-2) (fun i => ?_) n hx
  fin_cases i
  · show lower q (α q) ∈ _; simpa [field_alpha, wt] using beta_mem (R := R) q
  · show lower q (β q) ∈ _; simp [field_beta]
  · show lower q (γ q) ∈ _; simpa [field_gamma, wt] using delta_mem (R := R) q
  · show lower q (δ q) ∈ _; simp [field_delta]

/-- The free spinor module `A ⊕ A`; the Podleś spinors are its submodule `F 1 ⊕ F (−1)`. -/
abbrev Spinor := OqSU2 R q × OqSU2 R q

/-- The chirality grading `Γ = diag(1, −1)`, which is the Reeb derivation on `F 1 ⊕ F (−1)`
(`torus_F`). -/
def chirality : Module.End R (Spinor q) :=
  LinearMap.prodMap LinearMap.id (-LinearMap.id)

/-- **The Dąbrowski–Sitarz-type Dirac operator** `D(x, y) = (X₊ y, X₋ x)`. -/
noncomputable def dirac : Module.End R (Spinor q) :=
  LinearMap.prod (raise q ∘ₗ LinearMap.snd R _ _) (lower q ∘ₗ LinearMap.fst R _ _)

@[simp] theorem dirac_apply (p : Spinor q) : dirac q p = (raise q p.2, lower q p.1) := rfl

/-- `D` maps the Podleś spinors `F 1 ⊕ F (−1)` to themselves. -/
theorem dirac_podles {x y : OqSU2 R q} (hx : x ∈ F q 1) (hy : y ∈ F q (-1)) :
    (dirac q (x, y)).1 ∈ F q 1 ∧ (dirac q (x, y)).2 ∈ F q (-1) := by
  refine ⟨by simpa using raise_shift q (-1) hy, by simpa using lower_shift q 1 hx⟩

theorem chirality_sq : chirality q * chirality q = (1 : Module.End R (Spinor q)) := by
  ext p <;> simp [chirality]

theorem dirac_odd : dirac q * chirality q = -(chirality q * dirac q) := by
  ext p <;> simp [chirality]

/-- **The corpus operator on Podleś spinors** is massive: `𝒟² = q⁻² D² + (ℏ m)²`. -/
theorem podles_corpus_sq (qinv b : R) :
    corpusDirac qinv b (dirac q) (chirality q) * corpusDirac qinv b (dirac q) (chirality q) =
      (qinv * qinv) • (dirac q * dirac q) + (b * b) • 1 :=
  corpus_sq (chirality_sq q) (dirac_odd q) qinv b

/-- `D² (α, 0) = (α, 0)`: the lowest positive spinor `α ∈ F 1` has `D² = 1`. -/
theorem dirac_sq_alpha : (dirac q * dirac q) (α q, 0) = ((α q, 0) : Spinor q) := by
  simp [field_alpha, field_beta]

/-- `D² (0, β) = (0, β)`. -/
theorem dirac_sq_beta : (dirac q * dirac q) (0, β q) = ((0, β q) : Spinor q) := by
  simp [field_alpha, field_beta]

/-! ## §7 The three lifts of the Reeb term -/

section Lifts

variable {E : Type*} [Ring E] [Algebra R E] {Γ D L : E}

/-- **Midpoint lift.** If `2L = Γ` (the Levi-Civita lift is the midpoint of the orbital lift
`Γ` and the Kosmann lift `0`), then `4𝒟² = 4q⁻²D² + ℏ²`: the mass is `ℏ/2`. -/
theorem corpus_sq_midpoint (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (hL : (2 : R) • L = Γ)
    (qinv c : R) :
    (2 * 2 : R) • (corpusDirac qinv c D L * corpusDirac qinv c D L) =
      (2 * qinv * (2 * qinv)) • (D * D) + (c * c) • (1 : E) := by
  have h2 : (2 : R) • corpusDirac qinv c D L = corpusDirac (2 * qinv) c D Γ := by
    simp only [corpusDirac, smul_add, smul_smul, ← hL]; rw [mul_comm 2 c]
  rw [← corpus_sq hΓ hD, ← h2, smul_mul_smul_comm]

end Lifts

end QOU.QuantumGroup.PodlesSpinorDirac

/-! ### The Podleś spinor operators are the odd and two-term Dirac operators (owner card 2026-12-19, `docs/audits/2026-12-19-dirac-operator-usage-audit.md` §6 D2) -/

section DiracBridge
open CategoryTheory CategoryTheory.Limits

namespace QOU.DiracBridges

section Podles
open QOU.QuantumGroup.PodlesSpinorDirac QOU.QuantumGroup.PodlesSpinorModule
universe v
variable {R : Type v} [CommRing R] (q : Rˣ)

/-- The Dąbrowski–Sitarz-type operator is the Dolbeault-shaped odd operator of `(X₋, X₊)`. -/
theorem PodlesSpinorDirac.dirac_eq_dolbeault :
    dirac q = QOU.Lichnerowicz.DolbeaultDirac.dirac (lower q) (raise q) := rfl

/-- **The Podleś spinor Dirac operator is the odd Dirac operator of `(X₋, X₊)`.** -/
theorem PodlesSpinorDirac.oddDirac_podles :
    (MathlibExt.OddDirac.oddDirac prodBicone (ModuleCat.ofHom (lower q))
      (ModuleCat.ofHom (raise q))).hom = dirac q := by
  rw [DolbeaultDirac.oddDirac_prodBicone]; rfl

/-- Its chirality is the odd Dirac grading. -/
theorem PodlesSpinorDirac.chirality_eq_grading :
    (MathlibExt.OddDirac.grading
      (prodBicone (R := R) (V₀ := QOU.AlgebraicSubstrate.OqSU2 R q)
        (V₁ := QOU.AlgebraicSubstrate.OqSU2 R q))).hom = chirality q := by
  rw [grading_prodBicone]; rfl

/-- The corpus operator on spinors is the two-term operator of `QOU.DiracPowerExpansion`. -/
theorem PodlesSpinorModule.corpusDirac_eq_twoTerm {E : Type*} [Ring E] [Algebra R E]
    (qinv c : R) (Dop L : E) :
    corpusDirac qinv c Dop L = QOU.DiracPowerExpansion.twoTerm qinv c Dop L := rfl

end Podles

end QOU.DiracBridges

end DiracBridge
