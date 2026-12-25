import Mathlib.RingTheory.Kaehler.Polynomial
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Algebra.CharP.Two

/-!
# The maximal prolongation of Kähler differentials, and curvature

Ring-first, over a commutative ring `R` and a commutative `R`-algebra `S`, with first-order
calculus `Ω = Ω[S⁄R]` (Kähler differentials).

The **maximal prolongation** of a first-order calculus puts
`Ω² = Ω ⊗_S Ω / ⟨Σ daᵢ ⊗ dbᵢ : Σ aᵢ dbᵢ = 0⟩`, the largest quotient on which
`d(Σ aᵢ dbᵢ) = Σ daᵢ ∧ dbᵢ` is well defined. Here the relations `Σ aᵢ dbᵢ = 0` are the kernel of
the presentation `S →₀ S ↠ Ω` (Mathlib's `KaehlerDifferential.kerTotal`).

* `prolRel_eq_symmRel`: for Kähler differentials the prolongation relations are exactly the
  symmetric ones `da ⊗ db + db ⊗ da`.
* `prolRel_le_altRel`: so `Ω²_max` always surjects onto `∧²_S Ω` (in its standard presentation
  `Ω ⊗_S Ω / ⟨ω ⊗ ω⟩`), with `2`-torsion kernel (`two_smul_mem_prolRel`).
* `prolRel_eq_altRel_of_isUnit_two`: when `2` is a unit in `S`, `Ω²_max = ∧²_S Ω`.
* `charTwo_counterexample`: the unit hypothesis is needed. Over `𝔽₂[X]`, `dX ⊗ dX` is in the
  alternating relations but not in the prolongation relations, since the pairing
  `ω ⊗ η ↦ (ω/dX)(η/dX)` kills `da ⊗ db + db ⊗ da = 2a′b′ (dX ⊗ dX)` but not `dX ⊗ dX`.
  So the canonical surjection `Ω²_max(𝔽₂[X]) ↠ ∧²` is not injective.
* `d1`, `d1_smul`: the second differential `d : Ω → Ω²_max` with `d(c ω) = dc ∧ ω + c dω`
  and `d(db) = 0`.
* `extend`, `curvature`, `curvature_smul`: for a connection `∇ : E → Ω ⊗_S E`
  (`∇(a e) = da ⊗ e + a ∇e`), the extension `∇₁(ω ⊗ e) = dω ⊗ e − ω ∧ ∇e` is well defined on
  `Ω ⊗_S E` (balanced because one-forms anticommute in `Ω²_max`), and the curvature
  `∇₁ ∘ ∇ : E → Ω²_max ⊗_S E` is `S`-linear, with no condition on `2`.
  `isConnection_trivial`: `e ↦ de ⊗ 1` is a connection on `S`.

Scope: commutative `S` and its Kähler calculus. The noncommutative (bimodule) and categorical
versions are not covered here.

## References
- [beggs-majid2020] Beggs, Majid, *Quantum Riemannian Geometry*, Chapter 1 (maximal prolongation).
-/

set_option autoImplicit false

open TensorProduct KaehlerDifferential

namespace MathlibExt.KaehlerProlongation

variable (R S : Type*) [CommRing R] [CommRing S] [Algebra R S]

local notation "Ω" => Ω[S⁄R]

/-- `d̃ : Σ aᵢ dbᵢ ↦ Σ daᵢ ⊗ dbᵢ`, on formal combinations `single b a`. -/
noncomputable def dTilde : (S →₀ S) →ₗ[R] Ω ⊗[S] Ω :=
  Finsupp.lsum R fun b =>
    (((TensorProduct.mk S Ω Ω).flip (D R S b)).restrictScalars R).comp (D R S).toLinearMap

@[simp] lemma dTilde_single (b a : S) : dTilde R S (Finsupp.single b a) = D R S a ⊗ₜ D R S b := by
  simp [dTilde]

/-- The **prolongation relations**: `Σ daᵢ ⊗ dbᵢ` over all relations `Σ aᵢ dbᵢ = 0`. -/
noncomputable def prolRel : Submodule S (Ω ⊗[S] Ω) :=
  Submodule.span S (dTilde R S '' (LinearMap.ker (Finsupp.linearCombination S (D R S)) : Set _))

/-- The symmetric relations `da ⊗ db + db ⊗ da`. -/
noncomputable def symmRel : Submodule S (Ω ⊗[S] Ω) :=
  Submodule.span S (Set.range fun x : S × S => D R S x.1 ⊗ₜ D R S x.2 + D R S x.2 ⊗ₜ D R S x.1)

/-- The alternating relations `ω ⊗ ω`: the standard presentation of `∧²_S Ω`. -/
noncomputable def altRel : Submodule S (Ω ⊗[S] Ω) :=
  Submodule.span S (Set.range fun ω : Ω => ω ⊗ₜ ω)

lemma symmRel_le_prolRel : symmRel R S ≤ prolRel R S := by
  rw [symmRel, Submodule.span_le]
  rintro _ ⟨⟨a, b⟩, rfl⟩
  refine Submodule.subset_span ⟨Finsupp.single b a + Finsupp.single a b - Finsupp.single (a * b) 1,
    ?_, ?_⟩
  · simp [LinearMap.mem_ker, Derivation.leibniz]
  · simp

/-- The S-submodule of formal combinations all of whose `S`-multiples `d̃` sends into `symmRel`. -/
noncomputable def goodSub : Submodule S (S →₀ S) where
  carrier := {x | ∀ c : S, dTilde R S (c • x) ∈ symmRel R S}
  add_mem' hx hy c := by simpa [smul_add] using add_mem (hx c) (hy c)
  zero_mem' c := by simp
  smul_mem' c' x hx c := by simpa [smul_smul] using hx (c * c')

lemma ker_le_goodSub :
    LinearMap.ker (Finsupp.linearCombination S (D R S)) ≤ goodSub R S := by
  rw [kerTotal_eq, kerTotal, Submodule.span_le]
  rintro _ ((⟨⟨x, y⟩, rfl⟩ | ⟨⟨x, y⟩, rfl⟩) | ⟨r, rfl⟩) c
  · simp [smul_add, smul_sub, Finsupp.smul_single, tmul_add]
  · have : dTilde R S (c • (Finsupp.single y x + Finsupp.single x y - Finsupp.single (x * y) 1)) =
        c • (D R S x ⊗ₜ D R S y + D R S y ⊗ₜ D R S x) := by
      simp only [smul_add, smul_sub, Finsupp.smul_single, smul_eq_mul, mul_one, map_add,
        map_sub, dTilde_single, Derivation.leibniz, add_tmul, tmul_add, smul_tmul, tmul_smul]
      simp only [smul_tmul']
      abel
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨x, y⟩, rfl⟩)
  · simp [Finsupp.smul_single]

/-- **The prolongation relations are the symmetric ones**: for Kähler differentials,
`Ω²_max = Ω ⊗_S Ω / ⟨da ⊗ db + db ⊗ da⟩`. -/
theorem prolRel_eq_symmRel : prolRel R S = symmRel R S := by
  refine le_antisymm ?_ (symmRel_le_prolRel R S)
  rw [prolRel, Submodule.span_le]
  rintro _ ⟨x, hx, rfl⟩
  simpa using ker_le_goodSub R S hx 1

lemma symm_mem (ω η : Ω) : ω ⊗ₜ η + η ⊗ₜ ω ∈ symmRel R S := by
  have hspan := span_range_derivation R S
  have key : ∀ b : S, ∀ ω : Ω, ω ⊗ₜ D R S b + D R S b ⊗ₜ ω ∈ symmRel R S := by
    intro b ω
    have : ω ∈ Submodule.span S (Set.range (D R S)) := by rw [hspan]; trivial
    induction this using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨a, rfl⟩ := hx
      exact Submodule.subset_span ⟨⟨a, b⟩, rfl⟩
    | zero => simp
    | add x y _ _ hx hy =>
      simpa [add_tmul, tmul_add, add_add_add_comm] using add_mem hx hy
    | smul c x _ hx =>
      simpa [smul_tmul', tmul_smul, smul_add] using Submodule.smul_mem _ c hx
  have : η ∈ Submodule.span S (Set.range (D R S)) := by rw [hspan]; trivial
  induction this using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨b, rfl⟩ := hx
    exact key b ω
  | zero => simp
  | add x y _ _ hx hy =>
    simpa [add_tmul, tmul_add, add_add_add_comm] using add_mem hx hy
  | smul c x _ hx =>
    simpa [smul_tmul', tmul_smul, smul_add] using Submodule.smul_mem _ c hx

lemma symmRel_le_altRel : symmRel R S ≤ altRel R S := by
  rw [symmRel, Submodule.span_le]
  rintro _ ⟨⟨a, b⟩, rfl⟩
  have h : D R S a ⊗ₜ D R S b + D R S b ⊗ₜ D R S a =
      (D R S a + D R S b) ⊗ₜ[S] (D R S a + D R S b) - D R S a ⊗ₜ[S] D R S a -
        D R S b ⊗ₜ[S] D R S b := by
    simp only [add_tmul, tmul_add]; abel
  show D R S a ⊗ₜ[S] D R S b + D R S b ⊗ₜ[S] D R S a ∈ altRel R S
  rw [h]
  exact sub_mem (sub_mem (Submodule.subset_span ⟨_, rfl⟩) (Submodule.subset_span ⟨_, rfl⟩))
    (Submodule.subset_span ⟨_, rfl⟩)

/-- **The maximal prolongation always surjects onto `∧²`**: `prolRel ≤ altRel`. -/
theorem prolRel_le_altRel : prolRel R S ≤ altRel R S := by
  rw [prolRel_eq_symmRel]; exact symmRel_le_altRel R S

/-- **With `2` a unit, the maximal prolongation is `∧²_S Ω`.** -/
theorem prolRel_eq_altRel_of_isUnit_two (h2 : IsUnit (2 : S)) : prolRel R S = altRel R S := by
  refine le_antisymm (prolRel_le_altRel R S) ?_
  rw [prolRel_eq_symmRel, altRel, Submodule.span_le]
  rintro _ ⟨ω, rfl⟩
  obtain ⟨u, hu⟩ := h2
  have e : ω ⊗ₜ[S] ω = (↑u⁻¹ : S) • (ω ⊗ₜ ω + ω ⊗ₜ ω) := by
    rw [← two_smul S (ω ⊗ₜ[S] ω), smul_smul, ← hu, Units.inv_mul, one_smul]
  show ω ⊗ₜ[S] ω ∈ symmRel R S
  rw [e]
  exact Submodule.smul_mem _ _ (symm_mem R S ω ω)

/-- The kernel of `Ω²_max ↠ ∧²` is `2`-torsion: `2 • (ω ⊗ ω) ∈ prolRel`. -/
theorem two_smul_mem_prolRel (ω : Ω) : (2 : S) • (ω ⊗ₜ[S] ω) ∈ prolRel R S := by
  rw [prolRel_eq_symmRel, two_smul]; exact symm_mem R S ω ω

/-! ## The second differential and the curvature of a connection -/

/-- The maximal prolongation `Ω²_max = Ω ⊗_S Ω / prolRel`. -/
abbrev Omega2 := (Ω ⊗[S] Ω) ⧸ prolRel R S

/-- The wedge product `Ω × Ω → Ω²_max`. -/
noncomputable def wedge : Ω →ₗ[S] Ω →ₗ[S] Omega2 R S :=
  (TensorProduct.mk S Ω Ω).compr₂ (prolRel R S).mkQ

lemma wedge_apply (ω η : Ω) : wedge R S ω η = (prolRel R S).mkQ (ω ⊗ₜ η) := rfl

/-- One-forms anticommute in `Ω²_max`. -/
lemma wedge_comm (ω η : Ω) : wedge R S ω η = -wedge R S η ω := by
  rw [eq_neg_iff_add_eq_zero, wedge_apply, wedge_apply, ← map_add, Submodule.mkQ_apply,
    Submodule.Quotient.mk_eq_zero, prolRel_eq_symmRel]
  exact symm_mem R S ω η

/-- The presentation map `Σ aᵢ dbᵢ ↤ Σ aᵢ ⊗ bᵢ`, as an `R`-linear surjection. -/
noncomputable abbrev pres : (S →₀ S) →ₗ[R] Ω :=
  (Finsupp.linearCombination S (D R S)).restrictScalars R

lemma pres_surjective : Function.Surjective (pres R S) := linearCombination_surjective R S

lemma ker_pres_le : LinearMap.ker (pres R S) ≤
    LinearMap.ker ((prolRel R S).mkQ.restrictScalars R ∘ₗ dTilde R S) := by
  intro x hx
  have h := ker_le_goodSub R S (show x ∈ LinearMap.ker (Finsupp.linearCombination S (D R S))
    from hx) 1
  rw [one_smul] at h
  simp only [LinearMap.mem_ker, LinearMap.comp_apply, LinearMap.restrictScalars_apply,
    Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, prolRel_eq_symmRel]
  exact h

/-- The **second differential** `d : Ω → Ω²_max`, `d(Σ aᵢ dbᵢ) = Σ daᵢ ∧ dbᵢ`. It is well
defined exactly because of the prolongation relations. -/
noncomputable def d1 : Ω →ₗ[R] Omega2 R S :=
  (LinearMap.ker (pres R S)).liftQ _ (ker_pres_le R S) ∘ₗ
    ((pres R S).quotKerEquivOfSurjective (pres_surjective R S)).symm.toLinearMap

lemma d1_pres (x : S →₀ S) : d1 R S (pres R S x) = (prolRel R S).mkQ (dTilde R S x) := by
  simp only [d1, LinearMap.comp_apply, LinearEquiv.coe_coe]
  rw [show ((pres R S).quotKerEquivOfSurjective (pres_surjective R S)).symm (pres R S x) =
      Submodule.Quotient.mk x from
    (LinearEquiv.symm_apply_eq _).2 rfl]
  rfl

lemma d1_smul_D (a b : S) : d1 R S (a • D R S b) = wedge R S (D R S a) (D R S b) := by
  have : a • D R S b = pres R S (Finsupp.single b a) := by simp
  rw [this, d1_pres, dTilde_single]; rfl

lemma d1_D (b : S) : d1 R S (D R S b) = 0 := by
  rw [← one_smul S (D R S b), d1_smul_D, Derivation.map_one_eq_zero, map_zero, LinearMap.zero_apply]

/-- **Leibniz rule for `d` on one-forms**: `d(c ω) = dc ∧ ω + c dω`. -/
lemma d1_smul (c : S) (ω : Ω) : d1 R S (c • ω) = wedge R S (D R S c) ω + c • d1 R S ω := by
  obtain ⟨x, rfl⟩ := pres_surjective R S ω
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    rw [map_add, smul_add, map_add, hx, hy, map_add, map_add, smul_add]; abel
  | single b a =>
    have h1 : c • pres R S (Finsupp.single b a) = (c * a) • D R S b := by simp [smul_smul]
    have h2 : pres R S (Finsupp.single b a) = a • D R S b := by simp
    rw [h1, h2, d1_smul_D, d1_smul_D, Derivation.leibniz]
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply]
    rw [add_comm]

variable {R S}
variable {E : Type*} [AddCommGroup E] [Module S E] [Module R E]

/-- A **connection** on an `S`-module `E`: `∇(a e) = da ⊗ e + a ∇e`. -/
def IsConnection (nabla : E →ₗ[R] Ω ⊗[S] E) : Prop :=
  ∀ (a : S) (e : E), nabla (a • e) = D R S a ⊗ₜ e + a • nabla e

variable (nabla : E →ₗ[R] Ω[S⁄R] ⊗[S] E)

/-- The balanced additive map `(ω, e) ↦ dω ⊗ e − ω ∧ ∇e`. -/
noncomputable def extendAux : Ω →+ E →+ Omega2 R S ⊗[S] E where
  toFun ω :=
    { toFun := fun e => d1 R S ω ⊗ₜ e - (wedge R S ω).rTensor E (nabla e)
      map_zero' := by simp
      map_add' := fun e e' => by simp only [tmul_add, map_add]; abel }
  map_zero' := by ext e; simp
  map_add' ω ω' := by
    ext e; simp only [map_add, add_tmul, LinearMap.add_apply, LinearMap.rTensor_add,
      AddMonoidHom.coe_mk, ZeroHom.coe_mk, AddMonoidHom.add_apply]; abel


lemma extendAux_apply (ω : Ω) (e : E) :
    extendAux nabla ω e = d1 R S ω ⊗ₜ e - (wedge R S ω).rTensor E (nabla e) := rfl

omit [Module R E] in
lemma rTensor_wedge_tmul (ω η : Ω) (e : E) :
    (wedge R S ω).rTensor E (η ⊗ₜ e) = wedge R S ω η ⊗ₜ e := rfl


lemma extendAux_balanced (hN : IsConnection nabla) (c : S) (ω : Ω) (e : E) :
    extendAux nabla (c • ω) e = extendAux nabla ω (c • e) := by
  rw [extendAux_apply, extendAux_apply, d1_smul, hN, wedge_comm R S (D R S c) ω]
  simp only [map_smul, LinearMap.rTensor_smul, LinearMap.smul_apply, map_add, rTensor_wedge_tmul,
    add_tmul, tmul_smul, ← smul_tmul', neg_tmul]
  abel

/-- The **extension of `∇` to one-forms**: `∇₁(ω ⊗ e) = dω ⊗ e − ω ∧ ∇e`. -/
noncomputable def extend (hN : IsConnection nabla) : Ω ⊗[S] E →+ Omega2 R S ⊗[S] E :=
  TensorProduct.liftAddHom (extendAux nabla) (extendAux_balanced nabla hN)

lemma extend_tmul (hN : IsConnection nabla) (ω : Ω) (e : E) :
    extend nabla hN (ω ⊗ₜ e) = d1 R S ω ⊗ₜ e - (wedge R S ω).rTensor E (nabla e) := rfl

/-- `∇₁(a t) = da ∧ t + a ∇₁ t`. -/
lemma extend_smul (hN : IsConnection nabla) (a : S) (t : Ω ⊗[S] E) :
    extend nabla hN (a • t) = (wedge R S (D R S a)).rTensor E t + a • extend nabla hN t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add x y hx hy => rw [smul_add, map_add, hx, hy, map_add, map_add, smul_add]; abel
  | tmul ω e =>
    rw [smul_tmul', extend_tmul, extend_tmul, d1_smul]
    simp only [map_smul, LinearMap.rTensor_smul, LinearMap.smul_apply, add_tmul,
      rTensor_wedge_tmul, ← smul_tmul', smul_sub]
    abel

/-- The **curvature** `F = ∇₁ ∘ ∇ : E → Ω²_max ⊗_S E`. -/
noncomputable def curvature (hN : IsConnection nabla) : E → Omega2 R S ⊗[S] E :=
  fun e => extend nabla hN (nabla e)

/-- **The curvature of a connection is `S`-linear**: `F(a e) = a F(e)`. No antisymmetry
hypothesis, and no condition on `2`: the cross terms `da ∧ ∇e` cancel exactly. -/
theorem curvature_smul (hN : IsConnection nabla) (a : S) (e : E) :
    curvature nabla hN (a • e) = a • curvature nabla hN e := by
  simp only [curvature]
  rw [hN, map_add, extend_smul, extend_tmul, d1_D, zero_tmul, zero_sub]
  abel

/-- The **trivial connection** `e ↦ de ⊗ 1` on `S` itself: the hypothesis `IsConnection` is
satisfiable. -/
noncomputable def trivialConnection : S →ₗ[R] Ω[S⁄R] ⊗[S] S :=
  (((TensorProduct.mk S Ω[S⁄R] S).flip 1).restrictScalars R).comp (D R S).toLinearMap

theorem isConnection_trivial : IsConnection (trivialConnection (R := R) (S := S)) := by
  intro a e
  change D R S (a * e) ⊗ₜ[S] (1 : S) = D R S a ⊗ₜ[S] e + a • (D R S e ⊗ₜ[S] (1 : S))
  rw [Derivation.leibniz, add_tmul, smul_tmul, smul_tmul, smul_eq_mul, smul_eq_mul, mul_one,
    mul_one, add_comm]
  congr 1
  rw [smul_tmul', smul_tmul, smul_eq_mul, mul_one]

section CharTwo

open Polynomial

/-- The pairing `ω ⊗ η ↦ (ω/dX)(η/dX)` on `Ω[𝔽₂[X]⁄𝔽₂]`. -/
noncomputable def coeffPairing :
    Ω[(ZMod 2)[X]⁄ZMod 2] ⊗[(ZMod 2)[X]] Ω[(ZMod 2)[X]⁄ZMod 2] →ₗ[(ZMod 2)[X]] (ZMod 2)[X] :=
  TensorProduct.lift
    ((LinearMap.mul (ZMod 2)[X] (ZMod 2)[X]).compl₁₂ (polynomialEquiv (ZMod 2)).toLinearMap
      (polynomialEquiv (ZMod 2)).toLinearMap)

lemma coeffPairing_tmul (ω η) :
    coeffPairing (ω ⊗ₜ η) = polynomialEquiv (ZMod 2) ω * polynomialEquiv (ZMod 2) η := rfl

lemma symmRel_le_ker_coeffPairing :
    symmRel (ZMod 2) (ZMod 2)[X] ≤ LinearMap.ker coeffPairing := by
  rw [symmRel, Submodule.span_le]
  rintro _ ⟨⟨a, b⟩, rfl⟩
  simp only [SetLike.mem_coe, LinearMap.mem_ker, map_add, coeffPairing_tmul, polynomialEquiv_D]
  have h2 : (2 : (ZMod 2)[X]) = 0 := CharTwo.two_eq_zero
  rw [mul_comm (derivative b), ← two_mul, h2, zero_mul]

/-- **Characteristic two counterexample.** Over `𝔽₂[X]`, `dX ⊗ dX` lies in the alternating
relations but not in the prolongation relations: the maximal prolongation `Ω²_max` is not
`∧²`, and the map `Ω²_max ↠ ∧²` is not injective. -/
theorem charTwo_counterexample :
    D (ZMod 2) (ZMod 2)[X] X ⊗ₜ D (ZMod 2) (ZMod 2)[X] X ∈ altRel (ZMod 2) (ZMod 2)[X] ∧
      D (ZMod 2) (ZMod 2)[X] X ⊗ₜ D (ZMod 2) (ZMod 2)[X] X ∉ prolRel (ZMod 2) (ZMod 2)[X] := by
  refine ⟨Submodule.subset_span ⟨_, rfl⟩, fun h => ?_⟩
  rw [prolRel_eq_symmRel] at h
  have := symmRel_le_ker_coeffPairing h
  simp [LinearMap.mem_ker, coeffPairing_tmul] at this

end CharTwo

end MathlibExt.KaehlerProlongation

