import Mathlib.Tactic
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The `sl₃` structure-constant tensor is the commutator of two Casimir legs

Formalises two results of the probe
`computations/probes/mn_own_identity/mn_three_gluon_vertex_probe.py`
(pre-registration `PREREGISTRATION-three-gluon-vertex.md`, measurements M1 and M4).

`V = R³` with basis `e₀, e₁, e₂`; `V^{⊗3}` has basis `e_x`, `x ∈ Idx3 = Fin 3 × Fin 3 × Fin 3`.
Operators are endomorphisms of `Idx3 → R`, given by kernels on `Idx3 × Idx3`. `permOp σ` sends `e_y ↦ e_{σ y}`; `P₁₂, P₂₃, P₁₃` are the
slot transpositions and `C = P₁₂ P₂₃` (`cyc`).

## (A) `[Ω₁₂, Ω₂₃] = −F`, `F = −¼ (C − C²)`

* `omega12_omega23_commutator` (any commutative ring): with `Ω_{ij} = (P_{ij} − 1/3)/2`,
  `[Ω₁₂, Ω₂₃] = ¼ (C − C²)`. The one non-formal input is the braid relation of the
  transpositions, `P₂₃ P₁₂ = C²`, checked on the 27 basis labels.
* `gellMann i r`: the eight Gell-Mann generators `T^a = λ^a/2`, written over any commutative
  ring in which `2` is a unit and that contains `i` with `i² = −1` and `r` with `3r² = 1` (`r`
  stands for `1/√3` in `λ₈`). `gellMann_hyps_satisfiable` shows `ℂ` is such a ring, so the hypotheses are not
  vacuous.
* `fierz`: `Σ_a T^a_{ab} T^a_{cd} = ½ (δ_{ad} δ_{cb} − ⅓ δ_{ab} δ_{cd})` (81 cases).
  Hence `omega12GM_eq` etc.: the Casimir tensor `Σ_a T^a ⊗ T^a` on slots `ij` is `(P_{ij} − 1/3)/2`.
* `fGM i r = Σ_{a,b} T^a ⊗ T^b ⊗ [T^a, T^b]`. **Dictionary**: the structure constants are
  *defined* by `[T^a, T^b] = i f^{abc} T^c`, so `fGM = i f^{abc} T^a ⊗ T^b ⊗ T^c` term by term;
  this file does not tabulate the 512 numbers `f^{abc}` (the probe does, and checks the defining
  relation). `fGM_eq_commutator`: `F = [Ω₁₃, Ω₂₃]` for any family `T`.
* `fGM_eq_neg_quarter_cyc`: `F = −¼ (C − C²)`; `omega_commutator_eq_neg_fGM`: `[Ω₁₂, Ω₂₃] = −F`.
  No `d^{abc}` component appears: the commutator is exactly a multiple of the antisymmetrised
  3-cycle. This is standard `sl₃` algebra, not a QOU result.

## (B) The `F`-coefficient of the photon letter and of the Borromean core

Jimbo braiding `Ř_c` on `V ⊗ V` (convention of the probe and of `def:down-quark`):
`Ř_c e_{ii} = q e_{ii}`, `Ř_c e_{ij} = e_{ji}` (`i < j`), `Ř_c e_{ij} = e_{ji} + h e_{ij}` (`i > j`),
`h = q − q⁻¹`; `σ₀ = Ř_c ⊗ 1`, `σ₁ = 1 ⊗ Ř_c`, `σ₁⁻¹ = 1 ⊗ (Ř_c − h)`.
The photon letter is `σ₀ σ₁⁻¹` (`letter`) and the Borromean core is `V³ = (σ₀ σ₁⁻¹)³` (`core`).

`hs M X = Σ_{x,y} M_{xy} X_{xy} = tr(Mᵀ X)` is the Hilbert–Schmidt pairing, and
`fOp = −¼ (C − C²)` (`= fGM`, `fGM_eq_fOp`). The probe's "F-coefficient" of `X` is the coefficient
of `F` in the classical-`SU(3)` Haar average of `X`, expanded in its adapted basis
`{1, P₁₂+P₁₃+P₂₃, C+C², C−C², P₁₂−P₂₃, P₁₂−2P₁₃+P₂₃}`. Here:

* `hs_fOp_permOp_*`, `hs_fOp_cyc_add_cyc_sq`: `F` is HS-orthogonal to `1`, to each transposition,
  and to `C + C²`, i.e. to the other five adapted vectors; `hs_fOp_fOp`: `⟨F, F⟩ = 3`.
  Hence the `F`-coefficient of the HS-orthogonal projection of `X` onto the span of the
  permutation operators is `fCoef X = ⟨F, X⟩ / ⟨F, F⟩`.
* `fCoef_letter`: `fCoef (σ₀σ₁⁻¹) = −(q+1)²/(2q)`.
* `fCoef_core`: `fCoef (V³) = −(q−1)²(q+1)⁴(q⁴+1)/(2q⁵)` (zero at `q = 1`).
* Comparisons from the probe: `fCoef_s0s1` (`σ₀σ₁`: the same `−(q+1)²/(2q)`),
  `fCoef_s1inv_s0` (`σ₁⁻¹σ₀`: `+(q+1)²/(2q)`), `fCoef_s0s1s0` (`σ₀σ₁σ₀`: `0` at every `q`).

These are exact identities over any commutative ring in which `q`, `2` and `3` are units.

**Not formalised.** (1) That the Haar average over `SU(3)` is the HS-orthogonal projection onto
the commutant, and that the commutant of `SU(3)` on `V^{⊗3}` is spanned by the six permutation
operators (Schur–Weyl duality); `fCoef` is therefore the probe's F-coefficient only through these
two standard facts. (2) The numbers `f^{abc}` and `d^{abc}` themselves (see the dictionary above).
(3) The probe's measurements M2, M3, M5 (CYBE, `ħ`-expansion, four strands). The projection is
classical `SU(3)` and not `U_q`-covariant, as the probe states; nothing here selects a vertex, a
coupling or a gluon (the gluon of `def:derived-atom` step 4 stays open).

Base ring (§7c): a commutative ring throughout; `i² = −1` and `3r² = 1` are hypotheses; only `gellMann_hyps_satisfiable` mentions `ℂ`.

-- Ref: [kassel1995] Kassel, *Quantum Groups*, ch. VIII (Jimbo `R`-matrix)
-- Ref: [fulton-harris1991] Fulton–Harris, *Representation Theory*, §6 (Schur–Weyl), §15 (`sl₃`)
-- Ref: [leitner2026] computations/probes/mn_own_identity/mn_three_gluon_vertex_probe.py (M1, M4)
-/

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace QOU.Braiding.ColourStructureConstantCommutator

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back. `X ⊗ₑ Y` is the tensor product of operators on product index
types (the operator form of the Kronecker product), `ktr X` the transpose operator and
`kds X Y` the block-diagonal operator on a sum index type. -/

section Kernel

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]
variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

/-- The trace is the sum of the diagonal entries. -/
theorem trace_eq_sum (X : Module.End R (n → R)) : LinearMap.trace R _ X = ∑ i, ent X i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix']
  change ∑ i, LinearMap.toMatrix' X i i = _
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (fun j' => if j' = i then (1 : R) else 0) = Pi.single i 1 := by
    funext j; simp [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, ent]

theorem ent_sum {ι : Type*} (s : Finset ι) (X : ι → (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (∑ e ∈ s, X e) i j = ∑ e ∈ s, ent (X e) i j := by
  simp [ent, LinearMap.sum_apply, Finset.sum_apply]

end Kernel


/-- Basis labels of `V^{⊗3}`, `V = R³`: (slot 1, slot 2, slot 3). -/
abbrev Idx3 := Fin 3 × Fin 3 × Fin 3

/-- Exchange of slots 1 and 2. -/
def swap12 : Equiv.Perm Idx3 where
  toFun x := (x.2.1, x.1, x.2.2)
  invFun x := (x.2.1, x.1, x.2.2)
  left_inv _ := rfl
  right_inv _ := rfl

/-- Exchange of slots 2 and 3. -/
def swap23 : Equiv.Perm Idx3 where
  toFun x := (x.1, x.2.2, x.2.1)
  invFun x := (x.1, x.2.2, x.2.1)
  left_inv _ := rfl
  right_inv _ := rfl

/-- Exchange of slots 1 and 3. -/
def swap13 : Equiv.Perm Idx3 where
  toFun x := (x.2.2, x.2.1, x.1)
  invFun x := (x.2.2, x.2.1, x.1)
  left_inv _ := rfl
  right_inv _ := rfl

/-- Braid relation of the transpositions: `P₂₃ P₁₂ = (P₁₂ P₂₃)²`. -/
theorem swap23_mul_swap12 : swap23 * swap12 = (swap12 * swap23) * (swap12 * swap23) := by
  ext x <;> rcases x with ⟨a, b, c⟩ <;> rfl

theorem swap13_mul_swap23 : swap13 * swap23 = (swap12 * swap23) * (swap12 * swap23) := by
  ext x <;> rcases x with ⟨a, b, c⟩ <;> rfl

theorem swap23_mul_swap13 : swap23 * swap13 = swap12 * swap23 := by
  ext x <;> rcases x with ⟨a, b, c⟩ <;> rfl

section Perm
variable {R : Type*} [CommRing R]

/-- The operator `e_y ↦ e_{σ y}` of a permutation of basis labels. -/
def permOp (σ : Equiv.Perm Idx3) : Module.End R (Idx3 → R) := kop fun x y => if x = σ y then 1 else 0

theorem permOp_mul (σ τ : Equiv.Perm Idx3) :
    (permOp σ : Module.End R (Idx3 → R)) * permOp τ = permOp (σ * τ) := by
  refine ext_ent fun x y => ?_
  simp only [permOp, ent_mul, ent_kop, mul_ite, mul_one, mul_zero, Equiv.Perm.mul_apply]
  rw [Finset.sum_ite_eq']; simp
  try congr

theorem permOp_one : (permOp 1 : Module.End R (Idx3 → R)) = 1 := by
  refine ext_ent fun x y => ?_; simp [permOp, ent_kop, ent_one]
  try congr

end Perm

section CommutatorPerm
variable {R : Type*} [CommRing R]

/-- `Ω = (P − 1/3)/2` on the pair of slots exchanged by `σ`. -/
noncomputable def omegaP (σ : Equiv.Perm Idx3) : Module.End R (Idx3 → R) := Ring.inverse (2 : R) • (permOp σ - Ring.inverse (3 : R) • 1)

/-- The cyclic permutation operator `C = P₁₂ P₂₃`. -/
def cyc : Module.End R (Idx3 → R) := permOp swap12 * permOp swap23

theorem cyc_eq : (cyc : Module.End R (Idx3 → R)) = permOp (swap12 * swap23) := permOp_mul _ _

theorem cyc_sq : (cyc : Module.End R (Idx3 → R)) * cyc = permOp swap23 * permOp swap12 := by
  simp only [cyc, permOp_mul, swap23_mul_swap12]

lemma comm_shift {A : Type*} [Ring A] [Algebra R A] (t s : R) (a b : A) :
    (t • (a - s • 1)) * (t • (b - s • 1)) - (t • (b - s • 1)) * (t • (a - s • 1))
      = (t * t) • (a * b - b * a) := by
  simp only [smul_sub, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one, smul_smul]
  module

/-- **(A), permutation form.** `[Ω₁₂, Ω₂₃] = ¼ (C − C²)` on `V^{⊗3}`. -/
theorem omega12_omega23_commutator :
    (omegaP swap12 : Module.End R (Idx3 → R)) * omegaP swap23 - omegaP swap23 * omegaP swap12
      = Ring.inverse (4 : R) • (cyc - cyc * cyc) := by
  have h4 : Ring.inverse (4 : R) = Ring.inverse 2 * Ring.inverse 2 := by
    rw [← Ring.mul_inverse_rev]; norm_num
  rw [cyc_sq, omegaP, omegaP, cyc, h4]
  simp only [smul_sub, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
  module

end CommutatorPerm

section GellMann
variable {K : Type*} [CommRing K]
/-- The Gell-Mann generators `T^a = λ^a / 2`, `a = 1..8` (indexed `0..7`); `i` plays `√−1` and
`r` plays `1/√3`. -/
noncomputable def gellMann (i r : K) : Fin 8 → Module.End K (Fin 3 → K) :=
  ![Ring.inverse (2 : K) • kop ![![0, 1, 0], ![1, 0, 0], ![0, 0, 0]],
    Ring.inverse (2 : K) • kop ![![0, -i, 0], ![i, 0, 0], ![0, 0, 0]],
    Ring.inverse (2 : K) • kop ![![1, 0, 0], ![0, -1, 0], ![0, 0, 0]],
    Ring.inverse (2 : K) • kop ![![0, 0, 1], ![0, 0, 0], ![1, 0, 0]],
    Ring.inverse (2 : K) • kop ![![0, 0, -i], ![0, 0, 0], ![i, 0, 0]],
    Ring.inverse (2 : K) • kop ![![0, 0, 0], ![0, 0, 1], ![0, 1, 0]],
    Ring.inverse (2 : K) • kop ![![0, 0, 0], ![0, 0, -i], ![0, i, 0]],
    Ring.inverse (2 : K) • kop ![![r, 0, 0], ![0, r, 0], ![0, 0, -2 * r]]]

set_option maxHeartbeats 1000000 in
/-- **Fierz identity** for `sl₃`: `Σ_a T^a_{ab} T^a_{cd} = ½ (δ_{ad} δ_{cb} − ⅓ δ_{ab} δ_{cd})`. -/
theorem fierz (i r : K) (hi : i ^ 2 = -1) (h2 : IsUnit (2 : K)) (hr : 3 * r ^ 2 = 1) (a b c d : Fin 3) :
    ∑ e, ent (gellMann i r e) a b * ent (gellMann i r e) c d
      = Ring.inverse (2 : K) * ((if a = d ∧ c = b then 1 else 0) - Ring.inverse (3 : K) * (if a = b ∧ c = d then 1 else 0)) := by
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have e3 : Ring.inverse (3 : K) = r ^ 2 := by
    rw [← Ring.mul_inverse_cancel_left _ (r ^ 2) (IsUnit.of_mul_eq_one (a := _) _ hr)]
    linear_combination -Ring.inverse (3 : K) * hr
  simp only [Fin.sum_univ_eight, gellMann, e3]
  generalize Ring.inverse (2 : K) = h at e2
  have hu : IsUnit (12 : K) := IsUnit.of_mul_eq_one (a := _) (h ^ 2 * r ^ 2) (by
    linear_combination 3 * r ^ 2 * (2 * h + 1) * e2 + hr)
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> simp [ent_smul, ent_kop] <;>
    refine hu.mul_left_cancel ?_ <;> grind

/-- `A ⊗ B ⊗ C` on `V^{⊗3}`. -/
def tens3 (A B C : Module.End K (Fin 3 → K)) : Module.End K (Idx3 → K) :=
  kop fun x y => ent A x.1 y.1 * ent B x.2.1 y.2.1 * ent C x.2.2 y.2.2

theorem tens3_mul (A B C A' B' C' : Module.End K (Fin 3 → K)) :
    tens3 A B C * tens3 A' B' C' = tens3 (A * A') (B * B') (C * C') := by
  refine ext_ent fun ⟨x1, x2, x3⟩ ⟨y1, y2, y3⟩ => ?_
  simp only [tens3, ent_mul, ent_kop, Fintype.sum_prod_type, Fin.sum_univ_three]
  ring

theorem tens3_sub_right (A B C D : Module.End K (Fin 3 → K)) :
    tens3 A B (C - D) = tens3 A B C - tens3 A B D := by
  refine ext_ent fun x y => ?_; simp [tens3, ent_kop, ent_sub, mul_sub]

/-- `Ω₁₂ = Σ_a T^a ⊗ T^a ⊗ 1` built from the Gell-Mann generators. -/
noncomputable def omega12GM (i r : K) : Module.End K (Idx3 → K) := ∑ e, tens3 (gellMann i r e) (gellMann i r e) 1
/-- `Ω₂₃ = Σ_a 1 ⊗ T^a ⊗ T^a`. -/
noncomputable def omega23GM (i r : K) : Module.End K (Idx3 → K) := ∑ e, tens3 1 (gellMann i r e) (gellMann i r e)
/-- `Ω₁₃ = Σ_a T^a ⊗ 1 ⊗ T^a`. -/
noncomputable def omega13GM (i r : K) : Module.End K (Idx3 → K) := ∑ e, tens3 (gellMann i r e) 1 (gellMann i r e)

theorem omega12GM_eq (i r : K) (hi : i ^ 2 = -1) (h2 : IsUnit (2 : K))
    (hr : 3 * r ^ 2 = 1) :
    omega12GM i r = omegaP swap12 := by
  refine ext_ent fun ⟨x1, x2, x3⟩ ⟨y1, y2, y3⟩ => ?_
  simp only [omega12GM, ent_sum, tens3, ent_kop, ← Finset.sum_mul, fierz i r hi h2 hr]
  simp only [omegaP, permOp, swap12, ent_smul, ent_sub, ent_one, ent_kop,
    Equiv.coe_fn_mk, Prod.mk.injEq, smul_eq_mul]
  by_cases h : x3 = y3 <;> simp [h]

theorem omega23GM_eq (i r : K) (hi : i ^ 2 = -1) (h2 : IsUnit (2 : K))
    (hr : 3 * r ^ 2 = 1) :
    omega23GM i r = omegaP swap23 := by
  refine ext_ent fun ⟨x1, x2, x3⟩ ⟨y1, y2, y3⟩ => ?_
  simp only [omega23GM, ent_sum, tens3, ent_kop, mul_assoc, ← Finset.mul_sum, fierz i r hi h2 hr]
  simp only [omegaP, permOp, swap23, ent_smul, ent_sub, ent_one, ent_kop,
    Equiv.coe_fn_mk, Prod.mk.injEq, smul_eq_mul]
  by_cases h : x1 = y1 <;> simp [h]

theorem omega13GM_eq (i r : K) (hi : i ^ 2 = -1) (h2 : IsUnit (2 : K))
    (hr : 3 * r ^ 2 = 1) :
    omega13GM i r = omegaP swap13 := by
  refine ext_ent fun ⟨x1, x2, x3⟩ ⟨y1, y2, y3⟩ => ?_
  simp only [omega13GM, ent_sum, tens3, ent_kop, mul_right_comm _ (ent (1 : Module.End K (Fin 3 → K)) _ _),
    ← Finset.sum_mul, fierz i r hi h2 hr]
  simp only [omegaP, permOp, swap13, ent_smul, ent_sub, ent_one, ent_kop,
    Equiv.coe_fn_mk, Prod.mk.injEq, smul_eq_mul]
  by_cases h : x2 = y2 <;> simp [h]

/-- `F = Σ_{a,b} T^a ⊗ T^b ⊗ [T^a, T^b]`. -/
noncomputable def fGM (i r : K) : Module.End K (Idx3 → K) :=
  ∑ e, ∑ f, tens3 (gellMann i r e) (gellMann i r f)
    (gellMann i r e * gellMann i r f - gellMann i r f * gellMann i r e)

theorem fGM_eq_commutator (i r : K) :
    fGM i r = omega13GM i r * omega23GM i r - omega23GM i r * omega13GM i r := by
  simp only [fGM, omega13GM, omega23GM, Finset.sum_mul_sum, tens3_mul, one_mul, mul_one,
    tens3_sub_right, Finset.sum_sub_distrib]
  rw [Finset.sum_comm (f := fun x y => tens3 _ _ (gellMann i r y * gellMann i r x))]


/-- **(A), structure-constant form.** `F = i f^{abc} T^a ⊗ T^b ⊗ T^c = −¼ (C − C²)`. -/
theorem fGM_eq_neg_quarter_cyc (i r : K) (hi : i ^ 2 = -1) (h2 : IsUnit (2 : K))
    (hr : 3 * r ^ 2 = 1) :
    fGM i r = -Ring.inverse (4 : K) • (cyc - cyc * cyc) := by
  have h4 : Ring.inverse (4 : K) = Ring.inverse 2 * Ring.inverse 2 := by
    rw [← Ring.mul_inverse_rev]; norm_num
  rw [fGM_eq_commutator, omega13GM_eq i r hi h2 hr, omega23GM_eq i r hi h2 hr, omegaP, omegaP, h4,
    cyc_eq, permOp_mul]
  simp only [smul_sub, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul,
    permOp_mul, swap13_mul_swap23, swap23_mul_swap13]
  module

/-- **(A), the probe's M1.** `[Ω₁₂, Ω₂₃] = −F = −i f^{abc} T^a ⊗ T^b ⊗ T^c`, with `Ω` the
Gell-Mann Casimir tensor `Σ_a T^a ⊗ T^a`. -/
theorem omega_commutator_eq_neg_fGM (i r : K) (hi : i ^ 2 = -1) (h2 : IsUnit (2 : K))
    (hr : 3 * r ^ 2 = 1) :
    omega12GM i r * omega23GM i r - omega23GM i r * omega12GM i r = -fGM i r := by
  rw [omega12GM_eq i r hi h2 hr, omega23GM_eq i r hi h2 hr, omega12_omega23_commutator,
    fGM_eq_neg_quarter_cyc i r hi h2 hr]
  module

end GellMann

section Braid
variable {K : Type*} [CommRing K]

/-- Basis vector `e_y` of `V^{⊗3}`. -/
def bvec (y : Idx3) : Idx3 → K := fun x => if x = y then 1 else 0

/-- Column `(i,j)` of the Jimbo braiding `Ř_c` on `V ⊗ V`: coefficient of `e_{kl}` in `Ř_c e_{ij}`. -/
noncomputable def rcCol (q : K) (ij kl : Fin 3 × Fin 3) : K :=
  if ij.1 = ij.2 then (if kl = ij then q else 0)
  else if ij.1 < ij.2 then (if kl = (ij.2, ij.1) then 1 else 0)
  else (if kl = (ij.2, ij.1) then 1 else 0) + (if kl = ij then q - Ring.inverse q else 0)

/-- Column of `Ř_c⁻¹ = Ř_c − h`. -/
noncomputable def rcInvCol (q : K) (ij kl : Fin 3 × Fin 3) : K :=
  rcCol q ij kl - (if kl = ij then q - Ring.inverse q else 0)

/-- `σ₀ = Ř_c ⊗ 1` on slots 1,2. -/
noncomputable def s0 (q : K) : Module.End K (Idx3 → K) := kop fun x y => rcCol q (y.1, y.2.1) (x.1, x.2.1) * (if x.2.2 = y.2.2 then 1 else 0)
/-- `σ₁ = 1 ⊗ Ř_c` on slots 2,3. -/
noncomputable def s1 (q : K) : Module.End K (Idx3 → K) := kop fun x y => (if x.1 = y.1 then 1 else 0) * rcCol q (y.2.1, y.2.2) (x.2.1, x.2.2)
/-- `σ₁⁻¹ = 1 ⊗ Ř_c⁻¹`. -/
noncomputable def s1inv (q : K) : Module.End K (Idx3 → K) := kop fun x y => (if x.1 = y.1 then 1 else 0) * rcInvCol q (y.2.1, y.2.2) (x.2.1, x.2.2)

theorem mulVec_bvec (M : Module.End K (Idx3 → K)) (y : Idx3) : M (bvec y) = fun x => ent M x y := by
  have hb : bvec y = (Pi.single y (1 : K) : Idx3 → K) := by funext x; simp [bvec, Pi.single_apply]
  rw [hb]; rfl

theorem s0_bvec (q : K) (a b c : Fin 3) :
    s0 q (bvec (a, b, c)) =
      if a = b then q • bvec (a, b, c)
      else if a < b then bvec (b, a, c)
      else bvec (b, a, c) + (q - Ring.inverse q) • bvec (a, b, c) := by
  rw [mulVec_bvec]; funext ⟨x1, x2, x3⟩
  by_cases h3 : x3 = c <;> by_cases hab : a = b
  · subst hab h3; simp [ent_kop, s0, rcCol, bvec]
  all_goals by_cases hlt : a < b <;> simp [ent_kop, s0, rcCol, bvec, hab, hlt, h3]

theorem s1inv_bvec (q : K) (a b c : Fin 3) :
    s1inv q (bvec (a, b, c)) =
      if b = c then Ring.inverse q • bvec (a, b, c)
      else if b < c then bvec (a, c, b) - (q - Ring.inverse q) • bvec (a, b, c)
      else bvec (a, c, b) := by
  rw [mulVec_bvec]; funext ⟨x1, x2, x3⟩
  by_cases h1 : x1 = a <;> by_cases hbc : b = c
  · subst h1 hbc; simp [ent_kop, s1inv, rcInvCol, rcCol, bvec]; split_ifs <;> ring
  all_goals by_cases hlt : b < c <;> simp [ent_kop, s1inv, rcInvCol, rcCol, bvec, hbc, hlt, h1]

theorem s1_bvec (q : K) (a b c : Fin 3) :
    s1 q (bvec (a, b, c)) =
      if b = c then q • bvec (a, b, c)
      else if b < c then bvec (a, c, b)
      else bvec (a, c, b) + (q - Ring.inverse q) • bvec (a, b, c) := by
  rw [mulVec_bvec]; funext ⟨x1, x2, x3⟩
  by_cases h1 : x1 = a <;> by_cases hbc : b = c
  · subst h1 hbc; simp [ent_kop, s1, rcCol, bvec]
  all_goals by_cases hlt : b < c <;> simp [ent_kop, s1, rcCol, bvec, hbc, hlt, h1]

/-- Hilbert–Schmidt pairing `⟨M, X⟩ = tr(Mᵀ X)`. -/
def hs (M X : Module.End K (Idx3 → K)) : K := ∑ x, ∑ y, ent M x y * ent X x y

theorem hs_permOp (σ : Equiv.Perm Idx3) (X : Module.End K (Idx3 → K)) :
    hs (permOp σ) X = ∑ y, ent X (σ y) y := by
  rw [hs, Finset.sum_comm]; congr 1; funext y
  simp [permOp, ent_kop, ite_mul]

/-- The permutation form of `F`: `−¼ (C − C²)`, `C = P₁₂ P₂₃`. -/
noncomputable def fOp : Module.End K (Idx3 → K) :=
  -Ring.inverse (4 : K) • (permOp (swap12 * swap23) - permOp ((swap12 * swap23) * (swap12 * swap23)))

/-- `⟨F, X⟩ = −¼ Σ_y (X_{C y, y} − X_{C² y, y})`. -/
theorem hs_fOp (X : Module.End K (Idx3 → K)) :
    hs fOp X = -Ring.inverse (4 : K) * ∑ y, ((X (bvec y)) ((swap12 * swap23) y)
      - (X (bvec y)) (((swap12 * swap23) * (swap12 * swap23)) y)) := by
  have hlin : ∀ (c : K) (A B : Module.End K (Idx3 → K)), hs (c • (A - B)) X = c * (hs A X - hs B X) := by
    intro c A B; simp only [hs, ent_smul, ent_sub, smul_eq_mul, mul_sub, sub_mul,
      Finset.sum_sub_distrib, Finset.mul_sum, mul_assoc]
  rw [fOp, hlin, hs_permOp, hs_permOp, ← Finset.sum_sub_distrib]
  simp [mulVec_bvec]

/-- The photon chiral letter `σ₀ σ₁⁻¹` on `V^{⊗3}`. -/
noncomputable def letter (q : K) : Module.End K (Idx3 → K) := s0 q * s1inv q

set_option maxHeartbeats 4000000 in
theorem hs_fOp_letter (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    hs fOp (letter q) = -3 * (q + 1) ^ 2 * Ring.inverse (2 * q) := by
  rw [hs_fOp]
  simp only [letter, Module.End.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [s1inv_bvec q, s0_bvec, map_sub, map_smul, bvec, swap12, swap23]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  rw [show (4 : K) = 2 ^ 2 by norm_num]
  simp only [← Ring.inverse_pow, Ring.mul_inverse_rev]
  · linear_combination (-3*Ring.inverse 2*(2*q^2*Ring.inverse q*Ring.inverse 2
      - q^2*Ring.inverse q + 4*q*Ring.inverse q*Ring.inverse 2 - 2*q*Ring.inverse q
      + 2*q*Ring.inverse 2 + 2*Ring.inverse q*Ring.inverse 2 - Ring.inverse q
      + 4*Ring.inverse 2)) * e + (3*q*Ring.inverse q^2*Ring.inverse 2*(q + 1)^2) * e2


/-- The Borromean core `V³ = (σ₀ σ₁⁻¹)³`. -/
noncomputable def core (q : K) : Module.End K (Idx3 → K) := letter q * letter q * letter q

set_option maxHeartbeats 8000000 in
theorem hs_fOp_core (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    hs fOp (core q) = -3 * (q - 1) ^ 2 * (q + 1) ^ 4 * (q ^ 4 + 1) * Ring.inverse (2 * q ^ 5) := by
  have h000 : core q (bvec (0, 0, 0)) ((swap12 * swap23) (0, 0, 0))
      - core q (bvec (0, 0, 0)) (((swap12 * swap23) * (swap12 * swap23)) (0, 0, 0)) = 0 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h001 : core q (bvec (0, 0, 1)) ((swap12 * swap23) (0, 0, 1))
      - core q (bvec (0, 0, 1)) (((swap12 * swap23) * (swap12 * swap23)) (0, 0, 1)) = q^4 - 3*q^3*Ring.inverse q + 4*q^2*Ring.inverse q^2 + q^2*Ring.inverse q - 3*q*Ring.inverse q^3 - 2*q*Ring.inverse q^2 + Ring.inverse q^4 + Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h002 : core q (bvec (0, 0, 2)) ((swap12 * swap23) (0, 0, 2))
      - core q (bvec (0, 0, 2)) (((swap12 * swap23) * (swap12 * swap23)) (0, 0, 2)) = q^4 - 3*q^3*Ring.inverse q + 4*q^2*Ring.inverse q^2 + q^2*Ring.inverse q - 3*q*Ring.inverse q^3 - 2*q*Ring.inverse q^2 + Ring.inverse q^4 + Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h010 : core q (bvec (0, 1, 0)) ((swap12 * swap23) (0, 1, 0))
      - core q (bvec (0, 1, 0)) (((swap12 * swap23) * (swap12 * swap23)) (0, 1, 0)) = q^5 - 2*q^4*Ring.inverse q + q^3*Ring.inverse q^2 + q^3 - 2*q^2*Ring.inverse q + q*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h011 : core q (bvec (0, 1, 1)) ((swap12 * swap23) (0, 1, 1))
      - core q (bvec (0, 1, 1)) (((swap12 * swap23) * (swap12 * swap23)) (0, 1, 1)) = q^4*Ring.inverse q - 4*q^3*Ring.inverse q^2 + q^3*Ring.inverse q + 6*q^2*Ring.inverse q^3 - 2*q^2*Ring.inverse q^2 + q^2*Ring.inverse q - 4*q*Ring.inverse q^4 + q*Ring.inverse q^3 - 2*q*Ring.inverse q^2 + Ring.inverse q^5 + Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h012 : core q (bvec (0, 1, 2)) ((swap12 * swap23) (0, 1, 2))
      - core q (bvec (0, 1, 2)) (((swap12 * swap23) * (swap12 * swap23)) (0, 1, 2)) = q^4 - 4*q^3*Ring.inverse q + 6*q^2*Ring.inverse q^2 + 2*q^2 - 4*q*Ring.inverse q^3 - 4*q*Ring.inverse q + Ring.inverse q^4 + 2*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h020 : core q (bvec (0, 2, 0)) ((swap12 * swap23) (0, 2, 0))
      - core q (bvec (0, 2, 0)) (((swap12 * swap23) * (swap12 * swap23)) (0, 2, 0)) = q^5 - 2*q^4*Ring.inverse q + q^3*Ring.inverse q^2 + q^3 - 2*q^2*Ring.inverse q + q*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h021 : core q (bvec (0, 2, 1)) ((swap12 * swap23) (0, 2, 1))
      - core q (bvec (0, 2, 1)) (((swap12 * swap23) * (swap12 * swap23)) (0, 2, 1)) = q^4 - 4*q^3*Ring.inverse q + 6*q^2*Ring.inverse q^2 + 2*q^2 - 4*q*Ring.inverse q^3 - 4*q*Ring.inverse q + Ring.inverse q^4 + 2*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h022 : core q (bvec (0, 2, 2)) ((swap12 * swap23) (0, 2, 2))
      - core q (bvec (0, 2, 2)) (((swap12 * swap23) * (swap12 * swap23)) (0, 2, 2)) = q^4*Ring.inverse q - 4*q^3*Ring.inverse q^2 + q^3*Ring.inverse q + 6*q^2*Ring.inverse q^3 - 2*q^2*Ring.inverse q^2 + q^2*Ring.inverse q - 4*q*Ring.inverse q^4 + q*Ring.inverse q^3 - 2*q*Ring.inverse q^2 + Ring.inverse q^5 + Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h100 : core q (bvec (1, 0, 0)) ((swap12 * swap23) (1, 0, 0))
      - core q (bvec (1, 0, 0)) (((swap12 * swap23) * (swap12 * swap23)) (1, 0, 0)) = q^3*Ring.inverse q + q^2*Ring.inverse q^3 - 2*q^2*Ring.inverse q^2 - 2*q*Ring.inverse q^4 + q*Ring.inverse q^3 + Ring.inverse q^5 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h101 : core q (bvec (1, 0, 1)) ((swap12 * swap23) (1, 0, 1))
      - core q (bvec (1, 0, 1)) (((swap12 * swap23) * (swap12 * swap23)) (1, 0, 1)) = 2*q^5 - 9*q^4*Ring.inverse q + 16*q^3*Ring.inverse q^2 + 3*q^3 - 14*q^2*Ring.inverse q^3 - 7*q^2*Ring.inverse q + 6*q*Ring.inverse q^4 + 5*q*Ring.inverse q^2 - Ring.inverse q^5 - Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h102 : core q (bvec (1, 0, 2)) ((swap12 * swap23) (1, 0, 2))
      - core q (bvec (1, 0, 2)) (((swap12 * swap23) * (swap12 * swap23)) (1, 0, 2)) = q^4 - 4*q^3*Ring.inverse q + 6*q^2*Ring.inverse q^2 + 2*q^2 - 4*q*Ring.inverse q^3 - 4*q*Ring.inverse q + Ring.inverse q^4 + 2*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h110 : core q (bvec (1, 1, 0)) ((swap12 * swap23) (1, 1, 0))
      - core q (bvec (1, 1, 0)) (((swap12 * swap23) * (swap12 * swap23)) (1, 1, 0)) = -q^5 + 5*q^4*Ring.inverse q + q^4 - 10*q^3*Ring.inverse q^2 - 4*q^3*Ring.inverse q - q^3 + 10*q^2*Ring.inverse q^3 + 6*q^2*Ring.inverse q^2 + 4*q^2*Ring.inverse q + q^2 - 5*q*Ring.inverse q^4 - 4*q*Ring.inverse q^3 - 5*q*Ring.inverse q^2 - 2*q*Ring.inverse q + Ring.inverse q^5 + Ring.inverse q^4 + 2*Ring.inverse q^3 + Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h111 : core q (bvec (1, 1, 1)) ((swap12 * swap23) (1, 1, 1))
      - core q (bvec (1, 1, 1)) (((swap12 * swap23) * (swap12 * swap23)) (1, 1, 1)) = 0 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h112 : core q (bvec (1, 1, 2)) ((swap12 * swap23) (1, 1, 2))
      - core q (bvec (1, 1, 2)) (((swap12 * swap23) * (swap12 * swap23)) (1, 1, 2)) = q^4 - 3*q^3*Ring.inverse q + 4*q^2*Ring.inverse q^2 + q^2*Ring.inverse q - 3*q*Ring.inverse q^3 - 2*q*Ring.inverse q^2 + Ring.inverse q^4 + Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h120 : core q (bvec (1, 2, 0)) ((swap12 * swap23) (1, 2, 0))
      - core q (bvec (1, 2, 0)) (((swap12 * swap23) * (swap12 * swap23)) (1, 2, 0)) = q^4 - 4*q^3*Ring.inverse q + 6*q^2*Ring.inverse q^2 + 2*q^2 - 4*q*Ring.inverse q^3 - 4*q*Ring.inverse q + Ring.inverse q^4 + 2*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h121 : core q (bvec (1, 2, 1)) ((swap12 * swap23) (1, 2, 1))
      - core q (bvec (1, 2, 1)) (((swap12 * swap23) * (swap12 * swap23)) (1, 2, 1)) = q^5 - 2*q^4*Ring.inverse q + q^3*Ring.inverse q^2 + q^3 - 2*q^2*Ring.inverse q + q*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h122 : core q (bvec (1, 2, 2)) ((swap12 * swap23) (1, 2, 2))
      - core q (bvec (1, 2, 2)) (((swap12 * swap23) * (swap12 * swap23)) (1, 2, 2)) = q^4*Ring.inverse q - 4*q^3*Ring.inverse q^2 + q^3*Ring.inverse q + 6*q^2*Ring.inverse q^3 - 2*q^2*Ring.inverse q^2 + q^2*Ring.inverse q - 4*q*Ring.inverse q^4 + q*Ring.inverse q^3 - 2*q*Ring.inverse q^2 + Ring.inverse q^5 + Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h200 : core q (bvec (2, 0, 0)) ((swap12 * swap23) (2, 0, 0))
      - core q (bvec (2, 0, 0)) (((swap12 * swap23) * (swap12 * swap23)) (2, 0, 0)) = q^3*Ring.inverse q + q^2*Ring.inverse q^3 - 2*q^2*Ring.inverse q^2 - 2*q*Ring.inverse q^4 + q*Ring.inverse q^3 + Ring.inverse q^5 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h201 : core q (bvec (2, 0, 1)) ((swap12 * swap23) (2, 0, 1))
      - core q (bvec (2, 0, 1)) (((swap12 * swap23) * (swap12 * swap23)) (2, 0, 1)) = q^4 - 4*q^3*Ring.inverse q + 6*q^2*Ring.inverse q^2 + 2*q^2 - 4*q*Ring.inverse q^3 - 4*q*Ring.inverse q + Ring.inverse q^4 + 2*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h202 : core q (bvec (2, 0, 2)) ((swap12 * swap23) (2, 0, 2))
      - core q (bvec (2, 0, 2)) (((swap12 * swap23) * (swap12 * swap23)) (2, 0, 2)) = 2*q^5 - 9*q^4*Ring.inverse q + 16*q^3*Ring.inverse q^2 + 3*q^3 - 14*q^2*Ring.inverse q^3 - 7*q^2*Ring.inverse q + 6*q*Ring.inverse q^4 + 5*q*Ring.inverse q^2 - Ring.inverse q^5 - Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h210 : core q (bvec (2, 1, 0)) ((swap12 * swap23) (2, 1, 0))
      - core q (bvec (2, 1, 0)) (((swap12 * swap23) * (swap12 * swap23)) (2, 1, 0)) = q^4 - 4*q^3*Ring.inverse q + 6*q^2*Ring.inverse q^2 + 2*q^2 - 4*q*Ring.inverse q^3 - 4*q*Ring.inverse q + Ring.inverse q^4 + 2*Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h211 : core q (bvec (2, 1, 1)) ((swap12 * swap23) (2, 1, 1))
      - core q (bvec (2, 1, 1)) (((swap12 * swap23) * (swap12 * swap23)) (2, 1, 1)) = q^3*Ring.inverse q + q^2*Ring.inverse q^3 - 2*q^2*Ring.inverse q^2 - 2*q*Ring.inverse q^4 + q*Ring.inverse q^3 + Ring.inverse q^5 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h212 : core q (bvec (2, 1, 2)) ((swap12 * swap23) (2, 1, 2))
      - core q (bvec (2, 1, 2)) (((swap12 * swap23) * (swap12 * swap23)) (2, 1, 2)) = 2*q^5 - 9*q^4*Ring.inverse q + 16*q^3*Ring.inverse q^2 + 3*q^3 - 14*q^2*Ring.inverse q^3 - 7*q^2*Ring.inverse q + 6*q*Ring.inverse q^4 + 5*q*Ring.inverse q^2 - Ring.inverse q^5 - Ring.inverse q^3 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h220 : core q (bvec (2, 2, 0)) ((swap12 * swap23) (2, 2, 0))
      - core q (bvec (2, 2, 0)) (((swap12 * swap23) * (swap12 * swap23)) (2, 2, 0)) = -q^5 + 5*q^4*Ring.inverse q + q^4 - 10*q^3*Ring.inverse q^2 - 4*q^3*Ring.inverse q - q^3 + 10*q^2*Ring.inverse q^3 + 6*q^2*Ring.inverse q^2 + 4*q^2*Ring.inverse q + q^2 - 5*q*Ring.inverse q^4 - 4*q*Ring.inverse q^3 - 5*q*Ring.inverse q^2 - 2*q*Ring.inverse q + Ring.inverse q^5 + Ring.inverse q^4 + 2*Ring.inverse q^3 + Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h221 : core q (bvec (2, 2, 1)) ((swap12 * swap23) (2, 2, 1))
      - core q (bvec (2, 2, 1)) (((swap12 * swap23) * (swap12 * swap23)) (2, 2, 1)) = -q^5 + 5*q^4*Ring.inverse q + q^4 - 10*q^3*Ring.inverse q^2 - 4*q^3*Ring.inverse q - q^3 + 10*q^2*Ring.inverse q^3 + 6*q^2*Ring.inverse q^2 + 4*q^2*Ring.inverse q + q^2 - 5*q*Ring.inverse q^4 - 4*q*Ring.inverse q^3 - 5*q*Ring.inverse q^2 - 2*q*Ring.inverse q + Ring.inverse q^5 + Ring.inverse q^4 + 2*Ring.inverse q^3 + Ring.inverse q^2 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  have h222 : core q (bvec (2, 2, 2)) ((swap12 * swap23) (2, 2, 2))
      - core q (bvec (2, 2, 2)) (((swap12 * swap23) * (swap12 * swap23)) (2, 2, 2)) = 0 := by
    simp only [core, letter, Module.End.mul_apply]
    simp [s1inv_bvec q, s0_bvec, map_add, map_sub, map_smul, bvec, swap12, swap23]
    try ring
  rw [hs_fOp]
  simp only [Fintype.sum_prod_type, Fin.sum_univ_three]
  simp only [h000, h001, h002, h010, h011, h012, h020, h021, h022, h100, h101, h102, h110, h111, h112, h120, h121, h122, h200, h201, h202, h210, h211, h212, h220, h221, h222]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  rw [show (4 : K) = 2 ^ 2 by norm_num]
  simp only [← Ring.inverse_pow, Ring.mul_inverse_rev]
  linear_combination (3*Ring.inverse 2*(q^9*Ring.inverse q^4 + 2*q^8*Ring.inverse q^4 + q^8*Ring.inverse q^3 - q^7*Ring.inverse q^4 + 2*q^7*Ring.inverse q^3 + q^7*Ring.inverse q^2 - 4*q^6*Ring.inverse q^4 - q^6*Ring.inverse q^3 + 2*q^6*Ring.inverse q^2 + q^6*Ring.inverse q - 4*q^5*Ring.inverse q^3 - q^5*Ring.inverse q^2 + 2*q^5*Ring.inverse q + q^5 + 4*q^4*Ring.inverse q^4 - 4*q^4*Ring.inverse q^2 - q^4*Ring.inverse q + 2*q^4 + 4*q^3*Ring.inverse q^3 - 4*q^3*Ring.inverse q + 5*q^3*Ring.inverse 2 - q^3 - 4*q^2*Ring.inverse q^4 + 4*q^2*Ring.inverse q^2 - 3*q^2*Ring.inverse q*Ring.inverse 2 + 13*q^2*Ring.inverse 2 - 4*q^2 - q*Ring.inverse q^4 - 4*q*Ring.inverse q^3 - 3*q*Ring.inverse q^2*Ring.inverse 2 - 18*q*Ring.inverse q*Ring.inverse 2 + 4*q*Ring.inverse q + 2*Ring.inverse q^4 + 5*Ring.inverse q^3*Ring.inverse 2 - Ring.inverse q^3 + 13*Ring.inverse q^2*Ring.inverse 2 - 4*Ring.inverse q^2 - 8*Ring.inverse 2 + 4)) * e + (-3*Ring.inverse 2*(q^5 + 2*q^4 - q^3 - 4*q^2 + Ring.inverse q^5 + 2*Ring.inverse q^4 - Ring.inverse q^3 - 4*Ring.inverse q^2 + 4)) * e2

/-- `σ₀ σ₁` (for comparison with the photon letter). -/
noncomputable def s0s1 (q : K) : Module.End K (Idx3 → K) := s0 q * s1 q
/-- `σ₁⁻¹ σ₀` (the photon letter in the reversed order). -/
noncomputable def s1invS0 (q : K) : Module.End K (Idx3 → K) := s1inv q * s0 q
/-- `σ₀ σ₁ σ₀`. -/
noncomputable def s0s1s0 (q : K) : Module.End K (Idx3 → K) := s0 q * s1 q * s0 q

/-- The `σ`-relations hold for these matrices: `σ₁ σ₁⁻¹ = 1` (so `s1inv` is the inverse), checked
column by column. -/
theorem s1_mul_s1inv (q : K) (hq : IsUnit q) : s1 q * s1inv q = 1 := by
  refine ext_ent fun x ⟨a, b, c⟩ => ?_
  have := congrFun (show (s1 q * s1inv q) (bvec (a, b, c)) = (1 : Module.End K (Idx3 → K)) (bvec (a, b, c)) by
    rw [Module.End.mul_apply, Module.End.one_apply, s1inv_bvec]
    by_cases hbc : b = c
    · subst hbc; simp [s1_bvec, map_smul, smul_smul, Ring.inverse_mul_cancel q hq]
    by_cases hlt : b < c
    · have hcb : ¬ c < b := lt_asymm hlt
      simp [hbc, hlt, s1_bvec, map_sub, map_smul, hcb, Ne.symm hbc]
    · have hcb : c < b := lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hbc)
      simp [hbc, hlt, s1_bvec, hcb, Ne.symm hbc]) x
  simpa only [mulVec_bvec] using this

set_option maxHeartbeats 4000000 in
theorem hs_fOp_s0s1 (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    hs fOp (s0s1 q) = -3 * (q + 1) ^ 2 * Ring.inverse (2 * q) := by
  rw [hs_fOp]
  simp only [s0s1, Module.End.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [s1_bvec q, s0_bvec, map_add, map_smul, bvec, swap12, swap23]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  rw [show (4 : K) = 2 ^ 2 by norm_num]
  simp only [← Ring.inverse_pow, Ring.mul_inverse_rev]
  · linear_combination (-3*Ring.inverse 2*(2*q^2*Ring.inverse q*Ring.inverse 2
      - q^2*Ring.inverse q + 4*q*Ring.inverse q*Ring.inverse 2 - 2*q*Ring.inverse q
      + 2*q*Ring.inverse 2 + 2*Ring.inverse q*Ring.inverse 2 - Ring.inverse q
      + 4*Ring.inverse 2)) * e + (3*q*Ring.inverse q^2*Ring.inverse 2*(q + 1)^2) * e2

set_option maxHeartbeats 4000000 in
theorem hs_fOp_s1invS0 (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    hs fOp (s1invS0 q) = 3 * (q + 1) ^ 2 * Ring.inverse (2 * q) := by
  rw [hs_fOp]
  simp only [s1invS0, Module.End.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [s1inv_bvec q, s0_bvec, map_add, map_smul, bvec, swap12, swap23]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  rw [show (4 : K) = 2 ^ 2 by norm_num]
  simp only [← Ring.inverse_pow, Ring.mul_inverse_rev]
  · linear_combination (-3*Ring.inverse 2*(2*q^2*Ring.inverse q*Ring.inverse 2
      - q^2*Ring.inverse q + 4*q*Ring.inverse q*Ring.inverse 2 - 2*q*Ring.inverse q
      + 2*q*Ring.inverse 2 + 2*Ring.inverse q*Ring.inverse 2 - Ring.inverse q
      + 4*Ring.inverse 2)) * e + (3*q*Ring.inverse q^2*Ring.inverse 2*(q + 1)^2) * e2

set_option maxRecDepth 20000 in
set_option maxHeartbeats 4000000 in
theorem hs_fOp_s0s1s0 (q : K) : hs fOp (s0s1s0 q) = 0 := by
  rw [hs_fOp]; refine mul_eq_zero_of_right _ ?_
  simp only [s0s1s0, Module.End.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [s1_bvec q, s0_bvec, map_add, map_smul, bvec, swap12, swap23]
  ring

/-! ### Orthogonality: `F` against the other adapted vectors -/

theorem hs_fOp_permOp_one : hs fOp (permOp 1 : Module.End K (Idx3 → K)) = 0 := by
  rw [hs_fOp]; refine mul_eq_zero_of_right _ ?_
  simp only [mulVec_bvec, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [permOp, ent_kop, swap12, swap23]

theorem hs_fOp_permOp_swap12 : hs fOp (permOp swap12 : Module.End K (Idx3 → K)) = 0 := by
  rw [hs_fOp]; refine mul_eq_zero_of_right _ ?_
  simp only [mulVec_bvec, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [permOp, ent_kop, swap12, swap23]

theorem hs_fOp_permOp_swap23 : hs fOp (permOp swap23 : Module.End K (Idx3 → K)) = 0 := by
  rw [hs_fOp]; refine mul_eq_zero_of_right _ ?_
  simp only [mulVec_bvec, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [permOp, ent_kop, swap12, swap23]
  try ring

theorem hs_fOp_permOp_swap13 : hs fOp (permOp swap13 : Module.End K (Idx3 → K)) = 0 := by
  rw [hs_fOp]; refine mul_eq_zero_of_right _ ?_
  simp only [mulVec_bvec, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [permOp, ent_kop, swap12, swap23, swap13]
  try ring

theorem hs_fOp_cyc_add_cyc_sq :
    hs fOp (permOp (swap12 * swap23) + permOp ((swap12 * swap23) * (swap12 * swap23)) :
      Module.End K (Idx3 → K)) = 0 := by
  rw [hs_fOp]; refine mul_eq_zero_of_right _ ?_
  simp only [mulVec_bvec, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [ent_add, permOp, ent_kop, swap12, swap23]

theorem hs_fOp_fOp (h2 : IsUnit (2 : K)) : hs (fOp : Module.End K (Idx3 → K)) fOp = 3 := by
  rw [hs_fOp]
  simp only [mulVec_bvec, Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [fOp, ent_smul, ent_sub, ent_neg, permOp, ent_kop, swap12, swap23]
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  rw [show (4 : K) = 2 ^ 2 by norm_num, ← Ring.inverse_pow]
  · linear_combination (3*(2*Ring.inverse 2 + 1)*(4*Ring.inverse 2^2 + 1)) * e2

/-- The `F`-coefficient: `⟨F, X⟩ / ⟨F, F⟩`. Since `F` is HS-orthogonal to the other five adapted
vectors (lemmas above), this is the coefficient of `F` in the HS-orthogonal projection of `X` onto
the span of the six permutation operators. -/
noncomputable def fCoef (X : Module.End K (Idx3 → K)) : K := hs fOp X * Ring.inverse (hs fOp fOp)

/-- `X − fCoef X • F` is HS-orthogonal to `F`. -/
theorem hs_fOp_sub_fCoef (X : Module.End K (Idx3 → K)) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    hs fOp (X - fCoef X • fOp) = 0 := by
  have hlin : hs fOp (X - fCoef X • fOp) = hs fOp X - fCoef X * hs fOp fOp := by
    simp only [hs, ent_sub, ent_smul, smul_eq_mul, mul_sub,
      Finset.sum_sub_distrib, Finset.mul_sum]
    congr 1; refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => by ring
  rw [hlin, fCoef, hs_fOp_fOp h2, mul_assoc, Ring.inverse_mul_cancel _ h3, mul_one, sub_self]

/-- **(B), photon letter.** `fCoef (σ₀ σ₁⁻¹) = −(q+1)²/(2q)`. -/
theorem fCoef_letter (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    fCoef (letter q) = -(q + 1) ^ 2 * Ring.inverse (2 * q) := by
  rw [fCoef, hs_fOp_letter q hq h2, hs_fOp_fOp h2]
  linear_combination (-(q + 1) ^ 2 * Ring.inverse (2 * q)) * Ring.mul_inverse_cancel _ h3

/-- **(B), Borromean core.** `fCoef ((σ₀ σ₁⁻¹)³) = −(q−1)²(q+1)⁴(q⁴+1)/(2q⁵)`. -/
theorem fCoef_core (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    fCoef (core q) = -(q - 1) ^ 2 * (q + 1) ^ 4 * (q ^ 4 + 1) * Ring.inverse (2 * q ^ 5) := by
  rw [fCoef, hs_fOp_core q hq h2, hs_fOp_fOp h2]
  linear_combination (-(q - 1) ^ 2 * (q + 1) ^ 4 * (q ^ 4 + 1) * Ring.inverse (2 * q ^ 5)) *
    Ring.mul_inverse_cancel _ h3

theorem fCoef_s0s1 (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    fCoef (s0s1 q) = -(q + 1) ^ 2 * Ring.inverse (2 * q) := by
  rw [fCoef, hs_fOp_s0s1 q hq h2, hs_fOp_fOp h2]
  linear_combination (-(q + 1) ^ 2 * Ring.inverse (2 * q)) * Ring.mul_inverse_cancel _ h3

theorem fCoef_s1invS0 (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    fCoef (s1invS0 q) = (q + 1) ^ 2 * Ring.inverse (2 * q) := by
  rw [fCoef, hs_fOp_s1invS0 q hq h2, hs_fOp_fOp h2]
  linear_combination ((q + 1) ^ 2 * Ring.inverse (2 * q)) * Ring.mul_inverse_cancel _ h3

theorem fCoef_s0s1s0 (q : K) : fCoef (s0s1s0 q) = 0 := by
  rw [fCoef, hs_fOp_s0s1s0 q, zero_mul]

end Braid

section Bridge
variable {K : Type*} [CommRing K]

/-- The Gell-Mann `F` of (A) is the `fOp` of (B). -/
theorem fGM_eq_fOp (i r : K) (hi : i ^ 2 = -1) (h2 : IsUnit (2 : K))
    (hr : 3 * r ^ 2 = 1) : fGM i r = fOp := by
  rw [fGM_eq_neg_quarter_cyc i r hi h2 hr, fOp, cyc_eq, permOp_mul]

end Bridge

/-- The hypotheses of the Gell-Mann section are satisfiable: `ℂ` with `i = I` and `r` a square
root of `1/3`, which exists because `ℂ` is algebraically closed (no `Real.sqrt`, transcendental
boundary, owner ruling 2026-11-27). -/
theorem gellMann_hyps_satisfiable :
    ∃ i r : ℂ, i ^ 2 = -1 ∧ IsUnit (2 : ℂ) ∧ 3 * r ^ 2 = 1 := by
  obtain ⟨r, hr⟩ := IsAlgClosed.exists_pow_nat_eq (3 : ℂ)⁻¹ two_pos
  exact ⟨Complex.I, r, Complex.I_sq, isUnit_iff_ne_zero.mpr two_ne_zero,
    by rw [hr, mul_inv_cancel₀ three_ne_zero]⟩

end QOU.Braiding.ColourStructureConstantCommutator
