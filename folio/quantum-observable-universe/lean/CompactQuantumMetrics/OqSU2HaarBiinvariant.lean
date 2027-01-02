import CompactQuantumMetrics.OqSU2Coassoc
import MathlibExt.TannakaCoendOneObject
import QOU.FluidDynamics.q_ns_haar_coproduct_invariance

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The antipode, averaging, and cosemisimplicity of `O_p(SU(2))` (Karoubi–TL milestone M9b)

Plan `docs/audits/2026-12-07-karoubi-tl-plan.md`, row M9: every finite comodule is a summand of a
sum of tensor powers `V^{⊗n}`, `V = K²`. This file proves the ring-first form for comodules that
are **finite free** (corepresentations `C : ι → ι → O_p(SU(2))`), at generic `p`.

## Literature, and the route taken

The Haar functional of `SU_q(2)` is Woronowicz's [woronowicz1987]; its algebraic construction
and its values `h((βγ)^k) = (−q)^k / [k+1]_{q²}` are in Koornwinder [koornwinder1989] and
Klimyk–Schmüdgen [klimyk-schmudgen1997] §4.3.2, where `h` is the functional that is `1` on `1`
and `0` on the matrix coefficients of every `V_n`, `n ≥ 1` (Peter–Weyl). Complete reducibility
from a normalised Haar functional is the dual Maschke theorem: a Hopf algebra with a normalised
integral is cosemisimple (Larson–Sweedler [larson-sweedler1969], Sweedler [sweedler1969] §14;
for CQG algebras, Dijkhuizen–Koornwinder, recalled in `library/arxiv-math-0606222v2` §3).
Klimyk–Schmüdgen and Dijkhuizen–Koornwinder work over `ℂ` and use positivity (unitarity). The
argument here is the purely algebraic averaging one, so it runs over any commutative ring.

* **Target 1 (Haar bi-invariance) was already in the corpus, ring-first.**
  `q_ns_haar_coproduct_invariance` proves `(id ⊗ h) Δ = h(·) 1` and `(h ⊗ id) Δ = h(·) 1` for
  `h = haarState p` over a commutative ring with `p^n − 1` a unit for all `n > 0`; the moments are
  `(−p)^k · Ring.inverse [k+1]_{p²}` (`HaarMomentKernel`), fraction-free. `haarState_biinvariant`
  collects the three facts.
* **The antipode** (new in the corpus). `S(α, β, γ, δ) = (δ, −p⁻¹β, −pγ, α)`, an algebra map into
  the opposite algebra (`antipodeOp`), with both antipode axioms on the whole algebra
  (`sL_coprod`, `sR_coprod`). The axioms are checked on the four generators and carried through
  products by the identities `sL_mul`, `sR_mul`; the generators are never commuted except by the
  seven defining relations.
* **Corepresentations and their inverses.** For a corepresentation `C` (`IsCorep`:
  `Δ C_ij = ∑_k C_ik ⊗ C_kj`, `ε C_ij = δ_ij`), `S(C)` is a two-sided inverse of `C`
  (`IsCorep.antipode_mul`, `IsCorep.mul_antipode`), and `Δ S(C_lb) = ∑_j S(C_jb) ⊗ S(C_lj)`
  (`IsCorep.coprod_antipode`), proved by uniqueness of two-sided inverses, not by a general
  anti-coalgebra theorem.
* **Averaging.** For `T : K^ι → K^κ` and corepresentations `C`, `D`, the average
  `avg h C D T = h(D · T · S(C))` is a comodule map (`avg_isCoMap`; only right invariance is
  used), commutes with precomposition by comodule maps (`avg_comp`), and fixes the identity
  (`avg_id`). This is the group average `∫ g T g⁻¹ dg` with `S` for `g⁻¹`.
* **Peter–Weyl spanning.** The matrix coefficients `word t` of the tensor powers span `O_p(SU(2))`
  (`mem_span_words`): products of coefficients are coefficients (`tpow_mul_tpow`).
* **M9b.** `exists_tpowSum_summand` (for any normalised right-invariant `h`) and
  `exists_tpowSum_summand_haar` (for `haarState`, generic `p`): every corepresentation `C` on a
  finite free module is a comodule retract of a finite block sum `⊕_b (K²)^{⊗N_b}`, i.e. there are
  comodule maps `I : C → ⊕_b (K²)^{⊗N_b}`, `P : ⊕_b (K²)^{⊗N_b} → C`, `P ∘ I = id`.
  `exists_tpow_retract(_haar)` is the same statement block by block, and `idem_of_retract` shows
  `I ∘ P` is idempotent.

  Proof: expand `C_ij = ∑_t c_ij(t) word_t` (spanning). The `K`-linear maps `I₀ e_j =
  ∑_{i,t} c_ij(t) e_{w_t}` (block `(i, t)`) and `P₀` (read coordinate `v_t` of block `(i, t)` into
  `e_i`) are not equivariant, but `P₀ ∘ avg(I₀) = id`: inside `h` the expansion reassembles
  `∑_l C_al S(C_lb) = δ_ab` (`proj0_avgArr`). Then `P = avg(P₀)`, `I = avg(I₀)` are comodule maps
  and `P ∘ I = avg(P₀ ∘ I) = avg(id) = id`.

## Hypotheses

`K` a commutative ring, `p : Kˣ`. The antipode, the averaging calculus and the spanning need
nothing more. The Haar instance needs `p^n − 1` a unit for every `n > 0` (`p` not a root of
unity, stated fraction-free). No field hypothesis, no division; non-vacuity over `ℚ` at `p = 2`.

## Not proved here

* Comodules that are not free of finite rank (finitely generated projective ones, or infinite
  ones). Over a field every finite-dimensional comodule is free, so the field case is covered.
* Uniqueness of the decomposition, the multiplicities, and the identification of the summands
  with the `V_n` (this needs the Jones–Wenzl idempotents of `Karoubi(TL)` on the tensor-power side,
  see `HeckeTemperleyLieb/KaroubiTLCosemisimple.lean` for the link with the TL category).
* A Mathlib `CategoryTheory` comodule category; the statements are about matrices of elements of
  `O_p(SU(2))` and are never reordered.
* The anti-coalgebra property `Δ ∘ S = (S ⊗ S) ∘ τ ∘ Δ` on all of `O_p(SU(2))` (only on
  corepresentation entries) and bijectivity of `S`.
* Roots of unity: there `q_ns_haar_coproduct_invariance` shows no normalised invariant functional
  exists, and cosemisimplicity fails.

No measured value enters any proof.

-- Ref: [woronowicz1987] [koornwinder1989] [klimyk-schmudgen1997]
-- Ref: [larson-sweedler1969] [sweedler1969]
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2

open TensorProduct MulOpposite

variable {K : Type*} [CommRing K] (p : Kˣ)

local notation "O" => OqSU2 K p
local notation "pi" => (((p⁻¹ : Kˣ) : K))

/-- `p⁻¹ p = 1` in `K`. -/
theorem pi_mul_p : pi * (p : K) = 1 := by simp
/-- `p p⁻¹ = 1` in `K`. -/
theorem p_mul_pi : (p : K) * pi = 1 := by simp

/-- The images `S(α, β, γ, δ) = (δ, −p⁻¹β, −pγ, α)`, read in the opposite algebra, satisfy the
seven relations. In the opposite algebra a relation `xy = p yx` becomes `S(y)S(x) = p S(x)S(y)`,
which is one of the original relations again (for example `ab` becomes `βδ = p δβ`). -/
theorem antipodeQuad : IsOqSU2Quadruple (R := K) p (op (δ p)) (op (-pi • β p))
    (op (-(p : K) • γ p)) (op (α p)) where
  ab := by
    apply unop_injective
    simp only [unop_mul, unop_op, unop_smul, smul_mul_assoc, mul_smul_comm, smul_smul, rel_bd]
    congr 1; simp
  ag := by
    apply unop_injective
    simp only [unop_mul, unop_op, unop_smul, smul_mul_assoc, mul_smul_comm, smul_smul, rel_gd]
    congr 1; ring
  bd := by
    apply unop_injective
    simp only [unop_mul, unop_op, unop_smul, smul_mul_assoc, mul_smul_comm, smul_smul, rel_ab]
    congr 1; ring
  gd := by
    apply unop_injective
    simp only [unop_mul, unop_op, unop_smul, smul_mul_assoc, mul_smul_comm, smul_smul, rel_ag]
    congr 1; simp
  bg := by
    apply unop_injective
    simp only [unop_mul, unop_op, smul_mul_assoc, mul_smul_comm, smul_smul, rel_bg]
    congr 1; ring
  det_left := by
    apply unop_injective
    simp only [unop_mul, unop_op, unop_smul, unop_sub, unop_one, smul_mul_assoc, mul_smul_comm,
      smul_smul, ← rel_bg]
    rw [← rel_det_left p]; congr 2; simp
  det_right := by
    apply unop_injective
    simp only [unop_mul, unop_op, unop_smul, unop_sub, unop_one, smul_mul_assoc, mul_smul_comm,
      smul_smul, ← rel_bg]
    rw [← rel_det_right p]; congr 2; simp

/-- The antipode as an algebra map into the opposite algebra. -/
noncomputable def antipodeOp : O →ₐ[K] Oᵐᵒᵖ := liftQuadruple p _ _ _ _ (antipodeQuad p)

/-- The antipode `S`. -/
noncomputable def antipode : O →ₗ[K] O :=
  (MulOpposite.opLinearEquiv K).symm.toLinearMap ∘ₗ (antipodeOp p).toLinearMap

/-- `S` is `unop ∘ antipodeOp`. -/
theorem antipode_apply (x : O) : antipode p x = unop (antipodeOp p x) := rfl

/-- `S` reverses products. -/
theorem antipode_mul (x y : O) : antipode p (x * y) = antipode p y * antipode p x := by
  simp [antipode_apply]

/-- `S 1 = 1`. -/
theorem antipode_one : antipode p (1 : O) = 1 := by simp [antipode_apply]

/-- `S α = δ`. -/
@[simp] theorem antipode_alpha : antipode p (α p) = δ p := by simp [antipode_apply, antipodeOp]
/-- `S β = −p⁻¹ β`. -/
@[simp] theorem antipode_beta : antipode p (β p) = -pi • β p := by
  simp [antipode_apply, antipodeOp]
/-- `S γ = −p γ`. -/
@[simp] theorem antipode_gamma : antipode p (γ p) = -(p : K) • γ p := by
  simp [antipode_apply, antipodeOp]
/-- `S δ = α`. -/
@[simp] theorem antipode_delta : antipode p (δ p) = α p := by simp [antipode_apply, antipodeOp]

/-- Induction over `O_p(SU(2))`: a property of scalars and generators closed under sums and
products holds everywhere (the algebra is a quotient of the free algebra on four letters). -/
theorem induction {P : O → Prop} (h_alg : ∀ r : K, P (algebraMap K O r))
    (h_gen : ∀ i, P (gen p i)) (h_add : ∀ x y, P x → P y → P (x + y))
    (h_mul : ∀ x y, P x → P y → P (x * y)) (x : O) : P x := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective K (OqSU2Rel p) x
  induction y using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact h_alg r
  | grade1 i => exact h_gen i
  | mul a b ha hb => rw [map_mul]; exact h_mul _ _ ha hb
  | add a b ha hb => rw [map_add]; exact h_add _ _ ha hb

/-- `ε α = 1`. -/
@[simp] theorem counitK_alpha : counit p (α p) = 1 := by simp [counit, diagCharAlgHom]
/-- `ε β = 0`. -/
@[simp] theorem counitK_beta : counit p (β p) = 0 := by simp [counit, diagCharAlgHom]
/-- `ε γ = 0`. -/
@[simp] theorem counitK_gamma : counit p (γ p) = 0 := by simp [counit, diagCharAlgHom]
/-- `ε δ = 1`. -/
@[simp] theorem counitK_delta : counit p (δ p) = 1 := by simp [counit, diagCharAlgHom]

/-! ### The left antipode axiom -/

/-- `a ⊗ b ↦ S(a) b`. -/
noncomputable def sL : O ⊗[K] O →ₗ[K] O :=
  LinearMap.mul' K O ∘ₗ TensorProduct.map (antipode p) LinearMap.id

/-- `sL (a ⊗ b) = S(a) b`. -/
@[simp] theorem sL_tmul (a b : O) : sL p (a ⊗ₜ b) = antipode p a * b := by simp [sL]

/-- `(c ⊗ d, z) ↦ S(c) z d`. -/
noncomputable def twL : O ⊗[K] O →ₗ[K] O →ₗ[K] O :=
  TensorProduct.lift (LinearMap.mk₂ K
    (fun c d => LinearMap.mulLeft K (antipode p c) ∘ₗ LinearMap.mulRight K d)
    (fun c₁ c₂ d => by ext z; simp [add_mul])
    (fun r c d => by ext z; simp)
    (fun c d₁ d₂ => by ext z; simp [mul_add])
    (fun r c d => by ext z; simp))

/-- `twL (c ⊗ d) z = S(c) z d`. -/
@[simp] theorem twL_tmul (c d z : O) : twL p (c ⊗ₜ d) z = antipode p c * z * d := by
  simp [twL, mul_assoc]

/-- Why `sL ∘ Δ` is closed under products: `sL(st) = twL t (sL s)`, since
`S(ac) bd = S(c) (S(a) b) d`. -/
theorem sL_mul (s t : O ⊗[K] O) : sL p (s * t) = twL p t (sL p s) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul c d =>
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => simp [Algebra.TensorProduct.tmul_mul_tmul, antipode_mul, mul_assoc]
    | add s₁ s₂ h₁ h₂ => simp only [add_mul, map_add, h₁, h₂]
  | add t₁ t₂ h₁ h₂ => simp only [mul_add, map_add, h₁, h₂, LinearMap.add_apply]

/-- `twL t 1 = sL t`. -/
theorem twL_one (t : O ⊗[K] O) : twL p t 1 = sL p t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul c d => simp
  | add t₁ t₂ h₁ h₂ => simp only [map_add, LinearMap.add_apply, h₁, h₂]

/-- **The left antipode axiom** `μ (S ⊗ id) Δ = η ε` on all of `O_p(SU(2))`. -/
theorem sL_coprod (x : O) : sL p (coprod p x) = algebraMap K O (counit p x) := by
  induction x using induction p with
  | h_alg r =>
    rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, map_smul,
      Algebra.TensorProduct.one_def, sL_tmul, antipode_one, mul_one,
      Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_self,
      RingHom.id_apply]
  | h_gen i =>
    fin_cases i
    · show sL p (coprod p (α p)) = algebraMap K O (counit p (α p))
      simp only [coprod_alpha, map_add, sL_tmul, antipode_alpha, antipode_beta, counitK_alpha,
        map_one, smul_mul_assoc]
      rw [← rel_det_right p]; module
    · show sL p (coprod p (β p)) = algebraMap K O (counit p (β p))
      simp only [coprod_beta, map_add, sL_tmul, antipode_alpha, antipode_beta, counitK_beta,
        map_zero, neg_smul, neg_mul, smul_mul_assoc, rel_bd, smul_smul, pi_mul_p, one_smul,
        add_neg_cancel]
    · show sL p (coprod p (γ p)) = algebraMap K O (counit p (γ p))
      simp only [coprod_gamma, map_add, sL_tmul, antipode_gamma, antipode_delta, counitK_gamma,
        map_zero, smul_mul_assoc, rel_ag]
      module
    · show sL p (coprod p (δ p)) = algebraMap K O (counit p (δ p))
      simp only [coprod_delta, map_add, sL_tmul, antipode_gamma, antipode_delta, counitK_delta,
        map_one, smul_mul_assoc, ← rel_bg]
      rw [← rel_det_left p]; module
  | h_add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | h_mul x y hx hy =>
    rw [map_mul, sL_mul, hx, Algebra.algebraMap_eq_smul_one, map_smul, twL_one, hy, map_mul,
      map_mul, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, smul_smul,
      smul_mul_assoc, one_mul, smul_smul]

/-! ### The right antipode axiom -/

/-- `a ⊗ b ↦ a S(b)`. -/
noncomputable def sR : O ⊗[K] O →ₗ[K] O :=
  LinearMap.mul' K O ∘ₗ TensorProduct.map LinearMap.id (antipode p)

/-- `sR (a ⊗ b) = a S(b)`. -/
@[simp] theorem sR_tmul (a b : O) : sR p (a ⊗ₜ b) = a * antipode p b := by simp [sR]

/-- `(a ⊗ b, z) ↦ a z S(b)`. -/
noncomputable def twR : O ⊗[K] O →ₗ[K] O →ₗ[K] O :=
  TensorProduct.lift (LinearMap.mk₂ K
    (fun a b => LinearMap.mulLeft K a ∘ₗ LinearMap.mulRight K (antipode p b))
    (fun a₁ a₂ b => by ext z; simp [add_mul])
    (fun r a b => by ext z; simp)
    (fun a b₁ b₂ => by ext z; simp [mul_add])
    (fun r a b => by ext z; simp))

/-- `twR (a ⊗ b) z = a z S(b)`. -/
@[simp] theorem twR_tmul (a b z : O) : twR p (a ⊗ₜ b) z = a * z * antipode p b := by
  simp [twR, mul_assoc]

/-- Why `sR ∘ Δ` is closed under products: `sR(st) = twR s (sR t)`, since
`ac S(bd) = a (c S(d)) S(b)`. -/
theorem sR_mul (s t : O ⊗[K] O) : sR p (s * t) = twR p s (sR p t) := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [Algebra.TensorProduct.tmul_mul_tmul, antipode_mul, mul_assoc]
    | add t₁ t₂ h₁ h₂ => simp only [mul_add, map_add, h₁, h₂]
  | add s₁ s₂ h₁ h₂ => simp only [add_mul, map_add, h₁, h₂, LinearMap.add_apply]

/-- `twR t 1 = sR t`. -/
theorem twR_one (t : O ⊗[K] O) : twR p t 1 = sR p t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul c d => simp
  | add t₁ t₂ h₁ h₂ => simp only [map_add, LinearMap.add_apply, h₁, h₂]

/-- **The right antipode axiom** `μ (id ⊗ S) Δ = η ε` on all of `O_p(SU(2))`. -/
theorem sR_coprod (x : O) : sR p (coprod p x) = algebraMap K O (counit p x) := by
  induction x using induction p with
  | h_alg r =>
    rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, map_smul,
      Algebra.TensorProduct.one_def, sR_tmul, antipode_one, mul_one,
      Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_self,
      RingHom.id_apply]
  | h_gen i =>
    fin_cases i
    · show sR p (coprod p (α p)) = algebraMap K O (counit p (α p))
      simp only [coprod_alpha, map_add, sR_tmul, antipode_alpha, antipode_gamma, counitK_alpha,
        map_one, mul_smul_comm]
      rw [← rel_det_left p]; module
    · show sR p (coprod p (β p)) = algebraMap K O (counit p (β p))
      simp only [coprod_beta, map_add, sR_tmul, antipode_beta, antipode_delta, counitK_beta,
        map_zero, mul_smul_comm, rel_ab, smul_smul, 
        ]
      rw [neg_mul, pi_mul_p]; module
    · show sR p (coprod p (γ p)) = algebraMap K O (counit p (γ p))
      simp only [coprod_gamma, map_add, sR_tmul, antipode_alpha, antipode_gamma, counitK_gamma,
        map_zero, mul_smul_comm, rel_gd]
      module
    · show sR p (coprod p (δ p)) = algebraMap K O (counit p (δ p))
      simp only [coprod_delta, map_add, sR_tmul, antipode_beta, antipode_delta, counitK_delta,
        map_one, mul_smul_comm, ← rel_bg]
      rw [← rel_det_right p]; module
  | h_add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | h_mul x y hx hy =>
    rw [map_mul, sR_mul, hy, Algebra.algebraMap_eq_smul_one, map_smul, twR_one, hx, map_mul,
      map_mul, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, smul_smul,
      smul_mul_assoc, one_mul, smul_smul, mul_comm]

/-! ## Corepresentations -/

section Corep

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- A corepresentation (matrix comodule) of `O_p(SU(2))` on `K^ι`. -/
structure IsCorep (C : ι → ι → O) : Prop where
  coprod_eq : ∀ i j, coprod p (C i j) = ∑ k, C i k ⊗ₜ[K] C k j
  counit_eq : ∀ i j, counit p (C i j) = if i = j then 1 else 0

variable {p}

/-- `S(C) · C = 1`: the left antipode axiom read on the entry `C_ij`. -/
theorem IsCorep.antipode_mul {C : ι → ι → O} (hC : IsCorep p C) (i j : ι) :
    ∑ k, antipode p (C i k) * C k j = if i = j then 1 else 0 := by
  have h := sL_coprod p (C i j)
  rw [hC.coprod_eq, map_sum] at h
  simp only [sL_tmul] at h
  rw [h, hC.counit_eq]; split_ifs <;> simp

/-- `C · S(C) = 1`: the right antipode axiom read on the entry `C_ij`. -/
theorem IsCorep.mul_antipode {C : ι → ι → O} (hC : IsCorep p C) (i j : ι) :
    ∑ k, C i k * antipode p (C k j) = if i = j then 1 else 0 := by
  have h := sR_coprod p (C i j)
  rw [hC.coprod_eq, map_sum] at h
  simp only [sR_tmul] at h
  rw [h, hC.counit_eq]; split_ifs <;> simp

omit [DecidableEq ι] in
/-- Cyclic reordering of a triple finite sum. -/
theorem sum3_comm {M : Type*} [AddCommMonoid M] {α β γ : Type*} [Fintype α] [Fintype β]
    [Fintype γ] (f : α → β → γ → M) :
    ∑ a, ∑ b, ∑ c, f a b c = ∑ b, ∑ c, ∑ a, f a b c := by
  rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm

/-- Two-sided inverses of a square array over a ring are unique. -/
theorem arr_inv_unique {A : Type*} [Ring A] {Z Y Z' : ι → ι → A}
    (hl : ∀ i j, ∑ k, Z i k * Y k j = if i = j then 1 else 0)
    (hr : ∀ i j, ∑ k, Y i k * Z' k j = if i = j then 1 else 0) (i j : ι) : Z i j = Z' i j := by
  have e1 : ∑ k, Z i k * (∑ m, Y k m * Z' m j) = Z i j := by
    simp_rw [hr]; simp [mul_ite]
  have e2 : ∑ m, (∑ k, Z i k * Y k m) * Z' m j = Z' i j := by
    simp_rw [hl]; simp [ite_mul]
  rw [← e1, ← e2]
  simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]
  exact Finset.sum_comm

omit [Fintype ι] [DecidableEq ι] in
/-- `x ⊗ (if P then 1 else 0) = if P then x ⊗ 1 else 0`. -/
theorem tmul_ite_one {x : O} {P : Prop} [Decidable P] :
    x ⊗ₜ[K] (if P then (1 : O) else 0) = if P then x ⊗ₜ[K] (1 : O) else 0 := by
  split_ifs <;> simp

/-- **`S` is an anti-coalgebra map on corepresentation entries**:
`Δ S(C_lb) = ∑_j S(C_jb) ⊗ S(C_lj)`. Both sides are two-sided inverses of `Δ C`. -/
theorem IsCorep.coprod_antipode {C : ι → ι → O} (hC : IsCorep p C) (l b : ι) :
    coprod p (antipode p (C l b)) = ∑ j, antipode p (C j b) ⊗ₜ[K] antipode p (C l j) := by
  refine arr_inv_unique (Z := fun l b => coprod p (antipode p (C l b)))
    (Y := fun i j => coprod p (C i j))
    (Z' := fun l b => ∑ j, antipode p (C j b) ⊗ₜ[K] antipode p (C l j)) ?_ ?_ l b
  · intro i j
    simp only [← map_mul, ← map_sum, hC.antipode_mul]
    split_ifs <;> simp
  · intro i j
    calc ∑ k, coprod p (C i k) * ∑ n, antipode p (C n j) ⊗ₜ[K] antipode p (C k n)
        = ∑ m, ∑ n, (C i m * antipode p (C n j)) ⊗ₜ[K] ∑ k, C m k * antipode p (C k n) := by
          simp only [hC.coprod_eq, Finset.sum_mul, Finset.mul_sum,
            Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.tmul_sum]
          exact (sum3_comm _).trans Finset.sum_comm
      _ = ∑ m, (C i m * antipode p (C m j)) ⊗ₜ[K] (1 : O) := by
          simp only [hC.mul_antipode, tmul_ite_one, Finset.sum_ite_eq, Finset.mem_univ, if_true]
      _ = if i = j then 1 else 0 := by
          rw [← TensorProduct.sum_tmul, hC.mul_antipode]
          split_ifs <;> simp [Algebra.TensorProduct.one_def]


omit [DecidableEq ι] in
/-- Reordering `(a, b, c, d) ↦ (c, d, a, b)` of a fourfold finite sum. -/
theorem sum4_comm {M : Type*} [AddCommMonoid M] {α β γ ε : Type*} [Fintype α] [Fintype β]
    [Fintype γ] [Fintype ε] (f : α → β → γ → ε → M) :
    ∑ a, ∑ b, ∑ c, ∑ d, f a b c d = ∑ c, ∑ d, ∑ a, ∑ b, f a b c d := by
  exact (Finset.sum_congr rfl fun a _ => sum3_comm (f a)).trans
    (sum3_comm fun a c d => ∑ b, f a b c d)

/-! ## Averaging with a right-invariant functional -/

variable {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- `T : K^ι → K^κ` (coefficients `T a b`) is a comodule map from `C` to `D`:
`T · C = D · T`, entrywise, in this order. -/
def IsCoMap (C : ι → ι → O) (D : κ → κ → O) (T : κ → ι → K) : Prop :=
  ∀ a b, ∑ k, T a k • C k b = ∑ k, T k b • D a k

omit [DecidableEq ι] [DecidableEq κ] in
/-- **Comodule maps compose.** -/
theorem IsCoMap.comp {μ : Type*} [Fintype μ] {C : ι → ι → O} {D : κ → κ → O}
    {E : μ → μ → O} {T : κ → ι → K} {S : μ → κ → K} (hT : IsCoMap C D T) (hS : IsCoMap D E S) :
    IsCoMap C E (fun a b => ∑ l, S a l * T l b) := by
  have hT' : ∀ a b, ∑ k, T a k • C k b = ∑ k, T k b • D a k := hT
  have hS' : ∀ a b, ∑ k, S a k • D k b = ∑ k, S k b • E a k := hS
  intro a b
  calc ∑ k, (∑ l, S a l * T l k) • C k b = ∑ l, S a l • ∑ k, T l k • C k b := by
        simp only [Finset.sum_smul, mul_smul, Finset.smul_sum]; exact Finset.sum_comm
    _ = ∑ l, S a l • ∑ k, T k b • D l k := by simp_rw [hT']
    _ = ∑ k, T k b • ∑ l, S a l • D l k := by
        simp only [Finset.smul_sum, smul_smul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [mul_comm]
    _ = ∑ k, T k b • ∑ l, S l k • E a l := by simp_rw [hS']
    _ = ∑ l, (∑ k, S l k * T k b) • E a l := by
        simp only [Finset.smul_sum, Finset.sum_smul, smul_smul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [mul_comm]

variable (p) in
/-- The integrand of the average: `(D · T · S(C))_{ab}`. -/
noncomputable def avgArr (C : ι → ι → O) (D : κ → κ → O) (T : κ → ι → K) (a : κ) (b : ι) : O :=
  ∑ k, ∑ l, D a k * (T k l • antipode p (C l b))

variable (p) in
/-- The **average** of `T` with respect to the functional `h`: `h(D · T · S(C))`. -/
noncomputable def avg (h : O →ₗ[K] K) (C : ι → ι → O) (D : κ → κ → O) (T : κ → ι → K) :
    κ → ι → K :=
  fun a b => h (avgArr p C D T a b)

/-- The coproduct of the integrand: `Δ X_ab = ∑_{ij} D_ai S(C_jb) ⊗ X_ij`, from `Δ D_ak` and
`IsCorep.coprod_antipode`. This is where `X` behaves like `g T g⁻¹`. -/
theorem coprod_avgArr {C : ι → ι → O} {D : κ → κ → O} (hC : IsCorep p C) (hD : IsCorep p D)
    (T : κ → ι → K) (a : κ) (b : ι) :
    coprod p (avgArr p C D T a b) =
      ∑ i, ∑ j, (D a i * antipode p (C j b)) ⊗ₜ[K] avgArr p C D T i j := by
  simp only [avgArr, map_sum, map_mul, map_smul, hD.coprod_eq, hC.coprod_antipode,
    Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, TensorProduct.tmul_sum,
    Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.tmul_smul, mul_smul_comm]
  exact (Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => Finset.sum_comm).trans
    (sum4_comm _)


/-- **The average is a comodule map.** Only right invariance `(id ⊗ h) Δ = h(·) 1` is used. -/
theorem avg_isCoMap {h : O →ₗ[K] K} (hh : ∀ x, leftInvOp p h x = h x • 1) {C : ι → ι → O}
    {D : κ → κ → O} (hC : IsCorep p C) (hD : IsCorep p D) (T : κ → ι → K) :
    IsCoMap C D (avg p h C D T) := by
  have star : ∀ a b, ∑ i, ∑ j, avg p h C D T i j • (D a i * antipode p (C j b)) =
      avg p h C D T a b • (1 : O) := by
    intro a b
    have e := hh (avgArr p C D T a b)
    rw [leftInvOp, LinearMap.comp_apply, AlgHom.toLinearMap_apply, coprod_avgArr hC hD] at e
    simpa [map_sum, conv_tmul, avg] using e
  intro a b
  calc ∑ k, avg p h C D T a k • C k b = ∑ k, (avg p h C D T a k • (1 : O)) * C k b := by
        simp []
    _ = ∑ k, (∑ i, ∑ j, avg p h C D T i j • (D a i * antipode p (C j k))) * C k b := by
        simp_rw [← star]
    _ = ∑ i, ∑ j, avg p h C D T i j • (D a i * ∑ k, antipode p (C j k) * C k b) := by
        simp only [Finset.sum_mul, Finset.mul_sum, smul_mul_assoc, mul_assoc, Finset.smul_sum]
        exact sum3_comm _
    _ = ∑ i, avg p h C D T i b • D a i := by
        simp [hC.antipode_mul, mul_ite, smul_ite]

/-- A comodule map `F : C' → C` intertwines the inverses: `F · S(C') = S(C) · F`. -/
theorem IsCoMap.antipode_comm {ι' : Type*} [Fintype ι'] [DecidableEq ι'] {C' : ι' → ι' → O}
    {C : ι → ι → O} (hC' : IsCorep p C') (hC : IsCorep p C) {F : ι → ι' → K}
    (hF : IsCoMap C' C F) (l : ι) (b : ι') :
    ∑ m, F l m • antipode p (C' m b) = ∑ n, F n b • antipode p (C l n) := by
  have hF' : ∀ a b, ∑ k, F a k • C' k b = ∑ k, F k b • C a k := hF
  symm
  calc ∑ n, F n b • antipode p (C l n)
      = ∑ n, antipode p (C l n) * ∑ m, F n m • ∑ c, C' m c * antipode p (C' c b) := by
        simp [hC'.mul_antipode, smul_ite]
    _ = ∑ c, (∑ n, antipode p (C l n) * ∑ m, F n m • C' m c) * antipode p (C' c b) := by
        simp only [Finset.sum_mul, Finset.mul_sum, Finset.smul_sum, mul_smul_comm,
          smul_mul_assoc, mul_assoc]
        exact (sum3_comm _).symm
    _ = ∑ c, (∑ m, F m c • ∑ n, antipode p (C l n) * C n m) * antipode p (C' c b) := by
        simp_rw [hF']
        simp only [Finset.mul_sum, Finset.smul_sum, mul_smul_comm]
        exact Finset.sum_congr rfl fun c _ => congrArg (· * antipode p (C' c b)) Finset.sum_comm
    _ = ∑ c, F l c • antipode p (C' c b) := by
        simp [hC.antipode_mul, smul_ite]

omit [DecidableEq κ] in
/-- Averaging commutes with precomposition by a comodule map (integrand form). -/
theorem avgArr_comp {ι' : Type*} [Fintype ι'] [DecidableEq ι'] {C' : ι' → ι' → O}
    {C : ι → ι → O} {D : κ → κ → O} (hC' : IsCorep p C') (hC : IsCorep p C) {F : ι → ι' → K}
    (hF : IsCoMap C' C F) (T : κ → ι → K) (a : κ) (b : ι') :
    avgArr p C' D (fun a b => ∑ l, T a l * F l b) a b = ∑ l, F l b • avgArr p C D T a l := by
  have key : ∀ k, ∑ m, (∑ l, T k l * F l m) • antipode p (C' m b) =
      ∑ l, T k l • ∑ m, F l m • antipode p (C' m b) := by
    intro k
    simp only [Finset.sum_smul, mul_smul, Finset.smul_sum]
    exact Finset.sum_comm
  calc avgArr p C' D (fun a b => ∑ l, T a l * F l b) a b
      = ∑ k, D a k * ∑ m, (∑ l, T k l * F l m) • antipode p (C' m b) := by
        simp [avgArr, Finset.mul_sum]
    _ = ∑ k, D a k * ∑ l, T k l • ∑ n, F n b • antipode p (C l n) := by
        simp_rw [key, hF.antipode_comm hC' hC]
    _ = ∑ l, F l b • avgArr p C D T a l := by
        simp only [avgArr, Finset.mul_sum, Finset.smul_sum, mul_smul_comm, smul_smul]
        refine Eq.trans ?_ (sum3_comm _).symm
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => by rw [mul_comm]

omit [DecidableEq κ] in
/-- **Averaging commutes with precomposition by a comodule map.** -/
theorem avg_comp {h : O →ₗ[K] K} {ι' : Type*} [Fintype ι'] [DecidableEq ι'] {C' : ι' → ι' → O}
    {C : ι → ι → O} {D : κ → κ → O} (hC' : IsCorep p C') (hC : IsCorep p C) {F : ι → ι' → K}
    (hF : IsCoMap C' C F) (T : κ → ι → K) (a : κ) (b : ι') :
    avg p h C' D (fun a b => ∑ l, T a l * F l b) a b = ∑ l, avg p h C D T a l * F l b := by
  rw [avg, avgArr_comp hC' hC hF, map_sum]
  simp [avg, mul_comm]

/-- **The average of the identity is the identity** when `h 1 = 1`. -/
theorem avg_id {h : O →ₗ[K] K} (h1 : h 1 = 1) {C : ι → ι → O} (hC : IsCorep p C) (a b : ι) :
    avg p h C C (fun a b => if a = b then 1 else 0) a b = if a = b then 1 else 0 := by
  have : avgArr p C C (fun a b => if a = b then 1 else 0) a b = if a = b then 1 else 0 := by
    simp [avgArr, ite_smul, hC.mul_antipode]
  rw [avg, this]; split_ifs <;> simp [h1]


end Corep

/-! ## Tensor powers of the fundamental corepresentation, and their block sums -/

section TensorPowers

open Coproduct

/-- The fundamental corepresentation `u = ((α, β), (γ, δ))` on `K²`. -/
noncomputable def fund : Fin 2 → Fin 2 → O := ![![α p, β p], ![γ p, δ p]]

variable {p}

/-- `Δ u_ij = ∑_k u_ik ⊗ u_kj`. -/
theorem fund_coprod (i j : Fin 2) :
    coprod p (fund p i j) = ∑ k, fund p i k ⊗ₜ[K] fund p k j := by
  fin_cases i <;> fin_cases j <;> simp [fund, Fin.sum_univ_two]

/-- `ε u_ij = δ_ij`. -/
theorem fund_counit (i j : Fin 2) : counit p (fund p i j) = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [fund]

/-- The fundamental corepresentation `K²` is a corepresentation. -/
theorem isCorep_fund : IsCorep p (fund p) := ⟨fund_coprod, fund_counit⟩

/-- The tensor power `(K²)^{⊗N}` is a corepresentation, with the ordered-product coefficients
`tpow` (the entries are never reordered). -/
theorem isCorep_tpow (N : ℕ) : IsCorep p (tpow (fund p) N) where
  coprod_eq v w := by
    rw [map_tpow (coprod p)]
    simp_rw [fund_coprod]
    exact tpow_tmul _ _ N v w
  counit_eq v w := by
    rw [map_tpow (counit p)]
    simp_rw [fund_counit]
    exact tpow_one N v w

variable {β : Type*} [Fintype β] [DecidableEq β] {ιb : β → Type*} [∀ b, Fintype (ιb b)]
  [∀ b, DecidableEq (ιb b)]

/-- The block-diagonal sum of a family of corepresentations. -/
noncomputable def blockSum (C : ∀ b, ιb b → ιb b → O) : (Σ b, ιb b) → (Σ b, ιb b) → O
  | ⟨b, v⟩, ⟨b', w⟩ => if h : b = b' then C b' (h ▸ v) w else 0

omit [Fintype β] [∀ b, Fintype (ιb b)] [∀ b, DecidableEq (ιb b)] in
/-- Inside one block the block sum is the block. -/
@[simp] theorem blockSum_same (C : ∀ b, ιb b → ιb b → O) (b : β) (v w : ιb b) :
    blockSum C ⟨b, v⟩ ⟨b, w⟩ = C b v w := by
  simp [blockSum]

omit [Fintype β] [∀ b, Fintype (ιb b)] [∀ b, DecidableEq (ιb b)] in
/-- Off the diagonal blocks the block sum vanishes. -/
theorem blockSum_ne (C : ∀ b, ιb b → ιb b → O) {b b' : β} (h : b ≠ b') (v : ιb b)
    (w : ιb b') : blockSum C ⟨b, v⟩ ⟨b', w⟩ = 0 := by
  simp [blockSum, h]

omit [∀ b, DecidableEq (ιb b)] in
/-- A row of the block sum against any column only sees its own block. -/
theorem sum_blockSum_mul (C : ∀ b, ιb b → ιb b → O) (b : β) (v : ιb b)
    (g : (Σ b, ιb b) → O) :
    ∑ y, blockSum C ⟨b, v⟩ y * g y = ∑ u, C b v u * g ⟨b, u⟩ := by
  rw [Fintype.sum_sigma, Finset.sum_eq_single b]
  · simp
  · intro c _ hc
    exact Finset.sum_eq_zero fun u _ => by rw [blockSum_ne C (Ne.symm hc), zero_mul]
  · simp

/-- A block sum of corepresentations is a corepresentation. -/
theorem isCorep_blockSum {C : ∀ b, ιb b → ιb b → O} (hC : ∀ b, IsCorep p (C b)) :
    IsCorep p (blockSum C) where
  coprod_eq x y := by
    obtain ⟨b, v⟩ := x
    obtain ⟨b', w⟩ := y
    rw [Fintype.sum_sigma, Finset.sum_eq_single b]
    · by_cases hb : b = b'
      · subst hb
        simp [(hC b).coprod_eq]
      · simp [blockSum_ne C (b := b) (b' := b') hb]
    · intro c _ hc
      exact Finset.sum_eq_zero fun u _ => by rw [blockSum_ne C (Ne.symm hc), zero_tmul]
    · simp
  counit_eq x y := by
    obtain ⟨b, v⟩ := x
    obtain ⟨b', w⟩ := y
    by_cases hb : b = b'
    · subst hb
      simp [(hC b).counit_eq]
    · simp [blockSum_ne C hb, hb]

omit [∀ b, DecidableEq (ιb b)] in
/-- Scalar form of `sum_blockSum_mul` (a row). -/
theorem sum_smul_blockSum_left (C : ∀ b, ιb b → ιb b → O) (g : (Σ b, ιb b) → K) (b : β)
    (v : ιb b) : ∑ y, g y • blockSum C ⟨b, v⟩ y = ∑ u, g ⟨b, u⟩ • C b v u := by
  rw [Fintype.sum_sigma, Finset.sum_eq_single b]
  · simp
  · intro c _ hc
    exact Finset.sum_eq_zero fun u _ => by rw [blockSum_ne C (Ne.symm hc), smul_zero]
  · simp

omit [∀ b, DecidableEq (ιb b)] in
/-- Scalar form of `sum_blockSum_mul` (a column). -/
theorem sum_smul_blockSum_right (C : ∀ b, ιb b → ιb b → O) (g : (Σ b, ιb b) → K) (b : β)
    (w : ιb b) : ∑ x, g x • blockSum C x ⟨b, w⟩ = ∑ u, g ⟨b, u⟩ • C b u w := by
  rw [Fintype.sum_sigma, Finset.sum_eq_single b]
  · simp
  · intro c _ hc
    exact Finset.sum_eq_zero fun u _ => by rw [blockSum_ne C hc, smul_zero]
  · simp

/-- `(K²)^{⊗N₁} ⊕ ⋯`: the block sum of tensor powers of the fundamental corepresentation. -/
noncomputable abbrev tpowSum (N : β → ℕ) := blockSum (ιb := fun b => Fin (N b) → Fin 2)
  fun b => tpow (fund p) (N b)

/-- A block sum of tensor powers is a corepresentation. -/
theorem isCorep_tpowSum (N : β → ℕ) : IsCorep p (tpowSum (p := p) N) :=
  isCorep_blockSum fun b => isCorep_tpow (N b)


/-! ## The coefficients of tensor powers span `O_p(SU(2))` -/

/-- An index for a matrix coefficient of a tensor power: the length `N` and the row and column
words. -/
abbrev WordIdx := Σ N : ℕ, (Fin N → Fin 2) × (Fin N → Fin 2)

variable (p) in
/-- The matrix coefficient `u_{v₁w₁} ⋯ u_{v_N w_N}` of `(K²)^{⊗N}`. -/
noncomputable def word (t : WordIdx) : O := tpow (fund p) t.1 t.2.1 t.2.2

omit [Fintype β] [DecidableEq β] in
/-- The product of two tensor-power coefficients is the coefficient of the concatenated words. -/
theorem tpow_mul_tpow {A : Type*} [Semiring A] (M : Fin 2 → Fin 2 → A) (a b : ℕ)
    (v w : Fin a → Fin 2) (v' w' : Fin b → Fin 2) :
    tpow M a v w * tpow M b v' w' = tpow M (a + b) (Fin.append v v') (Fin.append w w') := by
  simp only [tpow]
  rw [← List.prod_append, ← List.ofFn_fin_append]
  congr 2
  funext t
  refine Fin.addCases (fun i => ?_) (fun i => ?_) t <;> simp

omit [Fintype β] [DecidableEq β] in
/-- **Peter–Weyl spanning**: the matrix coefficients of the tensor powers `(K²)^{⊗N}` span
`O_p(SU(2))` over `K`. Products of coefficients are coefficients (`tpow_mul_tpow`), so the span
is a subalgebra; it contains the generators. -/
theorem mem_span_words (x : O) : x ∈ Submodule.span K (Set.range (word p)) := by
  induction x using induction p with
  | h_alg r =>
    rw [Algebra.algebraMap_eq_smul_one]
    exact Submodule.smul_mem _ r (Submodule.subset_span ⟨⟨0, Fin.elim0, Fin.elim0⟩, by simp [word]⟩)
  | h_gen i =>
    have key : ∀ a b : Fin 2, fund p a b ∈ Submodule.span K (Set.range (word p)) := fun a b =>
      Submodule.subset_span ⟨⟨1, fun _ => a, fun _ => b⟩, by simp [word, tpow_succ]⟩
    fin_cases i
    · exact key 0 0
    · exact key 0 1
    · exact key 1 0
    · exact key 1 1
  | h_add x y hx hy => exact add_mem hx hy
  | h_mul x y hx hy =>
    open Pointwise in
    have hS : Set.range (word p) * Set.range (word p) ⊆ Set.range (word p) := by
      rintro _ ⟨_, ⟨s, rfl⟩, _, ⟨t, rfl⟩, rfl⟩
      exact ⟨⟨s.1 + t.1, Fin.append s.2.1 t.2.1, Fin.append s.2.2 t.2.2⟩,
        (tpow_mul_tpow _ _ _ _ _ _ _).symm⟩
    have hm := Submodule.mul_mem_mul hx hy
    rw [Submodule.span_mul_span] at hm
    exact Submodule.span_mono hS hm


end TensorPowers

/-! ## Every finite free corepresentation is a summand of a sum of tensor powers -/

section Summand

open Coproduct

universe u

variable {p}
variable {ι : Type u} [Fintype ι] [DecidableEq ι]

/-- The finitely many tensor-power coefficients used to expand the entries of a
corepresentation, `C_ij = ∑_t c_ij(t) · word t`. -/
noncomputable def wordSupp (c : ι × ι → WordIdx →₀ K) : Finset WordIdx :=
  Finset.univ.biUnion fun ij => (c ij).support

/-- Blocks of the ambient sum: one copy of `(K²)^{⊗N_t}` for each row `i` and each word `t`. -/
abbrev BlkIdx (c : ι × ι → WordIdx →₀ K) := ι × ↥(wordSupp c)

/-- Decidable equality of blocks (instance search does not find the product instance through
the subtype on its own). -/
instance BlkIdx.decEq (c : ι × ι → WordIdx →₀ K) : DecidableEq (BlkIdx c) := instDecidableEqProd

/-- The tensor-power length of a block. -/
abbrev blkLen (c : ι × ι → WordIdx →₀ K) : BlkIdx c → ℕ := fun b => b.2.1.1

/-- The `K`-linear (not yet equivariant) embedding: `e_j ↦ ∑_{i,t} c_ij(t) e_{w_t}` in block
`(i, t)`, where `t = (N, v_t, w_t)`. -/
noncomputable def embed0 (c : ι × ι → WordIdx →₀ K) :
    (Σ b : BlkIdx c, Fin (blkLen c b) → Fin 2) → ι → K :=
  fun x j => if x.2 = x.1.2.1.2.2 then c (x.1.1, j) x.1.2.1 else 0

/-- The `K`-linear (not yet equivariant) projection: read the coordinate `v_t` of block
`(i, t)` into `e_i`. -/
noncomputable def proj0 (c : ι × ι → WordIdx →₀ K) :
    ι → (Σ b : BlkIdx c, Fin (blkLen c b) → Fin 2) → K :=
  fun i x => if x.1.1 = i ∧ x.2 = x.1.2.1.2.1 then 1 else 0

/-- The integrand of `avg(I₀)` at a row of block `(i, t)`: the block of `D` and the single
non-zero column `w_t` of `I₀` leave `∑_l u^{⊗N}_{u w_t} c_il(t) S(C_lb)`. -/
theorem avgArr_embed0 (C : ι → ι → O) (c : ι × ι → WordIdx →₀ K) (a : BlkIdx c)
    (u : Fin (blkLen c a) → Fin 2) (b : ι) :
    avgArr p C (tpowSum (p := p) (blkLen c)) (embed0 c) ⟨a, u⟩ b =
      ∑ l, tpow (fund p) a.2.1.1 u a.2.1.2.2 * (c (a.1, l) a.2.1 • antipode p (C l b)) := by
  rw [avgArr]
  simp only [← Finset.mul_sum]
  rw [sum_blockSum_mul (ιb := fun b => Fin (blkLen c b) → Fin 2)]
  simp only [embed0, ite_smul, zero_smul, Finset.mul_sum, mul_ite, mul_zero]
  rw [Finset.sum_comm]
  simp

omit [Fintype ι] [DecidableEq ι] in
/-- Pull a condition that does not depend on the summation variable out of a sum. -/
theorem sum_ite_irrel {α : Type*} [Fintype α] (P : Prop) [Decidable P] (f : α → O) :
    (∑ x, if P then f x else 0) = if P then ∑ x, f x else 0 := by
  split_ifs <;> simp

/-- **The key identity `P₀ ∘ avg(I₀) = id`, before `h`.** Reading coordinate `v_t` of each block
`(a, t)` turns `u^{⊗N}_{v_t w_t}` into `word t`, and summing over `t` reassembles
`∑_l C_al S(C_lb) = δ_ab`. -/
theorem proj0_avgArr {C : ι → ι → O} (hC : IsCorep p C) (c : ι × ι → WordIdx →₀ K)
    (hc : ∀ ij : ι × ι, ((c ij).sum fun t r => r • word p t) = C ij.1 ij.2) (a b : ι) :
    ∑ x, proj0 c a x • avgArr p C (tpowSum (p := p) (blkLen c)) (embed0 c) x b =
      if a = b then 1 else 0 := by
  rw [Fintype.sum_sigma]
  simp only [proj0, ite_smul, one_smul, zero_smul, ite_and, sum_ite_irrel]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [Fintype.sum_prod_type]
  simp only [sum_ite_irrel, Finset.sum_ite_eq', Finset.mem_univ, if_true, avgArr_embed0]
  rw [Finset.sum_comm]
  have hrow : ∀ l, ∑ t : ↥(wordSupp c), c (a, l) t.1 • word p t.1 = C a l := by
    intro l
    rw [← hc (a, l), Finsupp.sum_of_support_subset (c (a, l)) (s := wordSupp c)
      (Finset.subset_biUnion_of_mem (fun ij => (c ij).support) (Finset.mem_univ (a, l)))
      (fun t r => r • word p t) (fun _ _ => zero_smul K _)]
    exact Finset.sum_coe_sort (wordSupp c) fun t => c (a, l) t • word p t
  calc ∑ l, ∑ t : ↥(wordSupp c),
        tpow (fund p) t.1.1 t.1.2.1 t.1.2.2 * (c (a, l) t.1 • antipode p (C l b))
      = ∑ l, (∑ t : ↥(wordSupp c), c (a, l) t.1 • word p t.1) * antipode p (C l b) := by
        simp only [Finset.sum_mul, smul_mul_assoc, mul_smul_comm, word]
    _ = if a = b then 1 else 0 := by simp only [hrow, hC.mul_antipode]

/-- **M9b (cosemisimplicity, given an invariant functional).** Let `h` be a functional on
`O_p(SU(2))` with `h 1 = 1` and `(id ⊗ h) Δ = h(·) 1`. Then every corepresentation `C` of
`O_p(SU(2))` on a finite free module `K^ι` is a comodule direct summand of a finite block sum of
tensor powers `(K²)^{⊗N_b}`: there are comodule maps `I : C → ⊕_b (K²)^{⊗N_b}` and
`P : ⊕_b (K²)^{⊗N_b} → C` with `P ∘ I = id`. -/
theorem exists_tpowSum_summand {h : O →ₗ[K] K} (hh : ∀ x, leftInvOp p h x = h x • 1)
    (h1 : h 1 = 1) {C : ι → ι → O} (hC : IsCorep p C) :
    ∃ (β : Type u) (_ : Fintype β) (_ : DecidableEq β) (N : β → ℕ)
      (I : (Σ b, Fin (N b) → Fin 2) → ι → K) (P : ι → (Σ b, Fin (N b) → Fin 2) → K),
      IsCoMap C (tpowSum (p := p) N) I ∧ IsCoMap (tpowSum (p := p) N) C P ∧
        ∀ a b, ∑ x, P a x * I x b = if a = b then 1 else 0 := by
  choose c hc using fun ij : ι × ι =>
    (Finsupp.mem_span_range_iff_exists_finsupp).1 (mem_span_words (p := p) (C ij.1 ij.2))
  have hD := isCorep_tpowSum (p := p) (blkLen c)
  have hI := avg_isCoMap hh hC hD (embed0 c)
  refine ⟨BlkIdx c, inferInstance, inferInstance, blkLen c, avg p h C _ (embed0 c),
    avg p h _ C (proj0 c), hI, avg_isCoMap hh hD hC (proj0 c), fun a b => ?_⟩
  rw [← avg_comp hC hD hI (proj0 c) a b]
  have hfun : (fun a b => ∑ x, proj0 c a x * avg p h C (tpowSum (p := p) (blkLen c)) (embed0 c) x b)
      = fun a b => if a = b then (1 : K) else 0 := by
    funext a b
    simp only [avg, ← smul_eq_mul, ← map_smul, ← map_sum, proj0_avgArr hC c hc]
    split_ifs <;> simp [h1]
  rw [hfun, avg_id h1 hC]


/-- The split idempotent: `e = I ∘ P` on the ambient sum is idempotent whenever `P ∘ I = id`.
So `C` is the image of an idempotent comodule endomorphism of a sum of tensor powers, an object
of the Karoubi envelope. -/
theorem idem_of_retract {τ : Type*} [Fintype τ] (I : τ → ι → K) (P : ι → τ → K)
    (hPI : ∀ a b, ∑ x, P a x * I x b = if a = b then 1 else 0) (x y : τ) :
    ∑ z, (∑ a, I x a * P a z) * (∑ b, I z b * P b y) = ∑ a, I x a * P a y := by
  have e : ∀ a, ∑ z, P a z * ∑ b, I z b * P b y = P a y := by
    intro a
    simp only [Finset.mul_sum, ← mul_assoc]
    rw [Finset.sum_comm]
    simp only [← Finset.sum_mul, hPI, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq,
      Finset.mem_univ, if_true]
  simp only [Finset.sum_mul, mul_assoc]
  rw [Finset.sum_comm]
  simp only [← Finset.mul_sum, e]

/-- **M9b, block form (given an invariant functional).** The retraction of
`exists_tpowSum_summand`, read block by block: finitely many tensor powers `(K²)^{⊗N_b}` and
comodule maps `I_b : C → (K²)^{⊗N_b}`, `P_b : (K²)^{⊗N_b} → C` with `∑_b P_b ∘ I_b = id`. -/
theorem exists_tpow_retract {h : O →ₗ[K] K} (hh : ∀ x, leftInvOp p h x = h x • 1)
    (h1 : h 1 = 1) {C : ι → ι → O} (hC : IsCorep p C) :
    ∃ (β : Type u) (_ : Fintype β) (N : β → ℕ) (I : ∀ b, (Fin (N b) → Fin 2) → ι → K)
      (P : ∀ b, ι → (Fin (N b) → Fin 2) → K),
      (∀ b, IsCoMap C (tpow (fund p) (N b)) (I b)) ∧
        (∀ b, IsCoMap (tpow (fund p) (N b)) C (P b)) ∧
        ∀ a c, ∑ b, ∑ u, P b a u * I b u c = if a = c then 1 else 0 := by
  obtain ⟨β, _, _, N, I, P, hI, hP, hPI⟩ := exists_tpowSum_summand hh h1 hC
  refine ⟨β, inferInstance, N, fun b u j => I ⟨b, u⟩ j, fun b i u => P i ⟨b, u⟩,
    fun b u j => ?_, fun b i w => ?_, fun a c => ?_⟩
  · have e := hI ⟨b, u⟩ j
    rw [tpowSum, sum_smul_blockSum_left] at e
    exact e
  · have e := hP i ⟨b, w⟩
    rw [tpowSum, sum_smul_blockSum_right] at e
    exact e
  · rw [← hPI a c, Fintype.sum_sigma]

end Summand

/-! ## The Haar functional: ring-first bi-invariance, and M9b -/

section Haar

open QOU.FluidDynamics.HaarCoproductInvariance Coproduct

universe u

variable {p}

/-- **Target 1: the Haar functional is bi-invariant, ring-first.** Over any commutative ring
with `p^n − 1` a unit for every `n > 0` (generic `p`; fraction-free, the moments use
`Ring.inverse` of the units `[k+1]_{p²}`), `h = haarState p` has `h 1 = 1`,
`(id ⊗ h) Δ = h(·) 1` and `(h ⊗ id) Δ = h(·) 1`. Restated from
`q_ns_haar_coproduct_invariance` (where it is proved from the vanishing of `h` on the images of
the three left-invariant fields and the PBW basis) so that M9b can cite one statement. -/
theorem haarState_biinvariant (hp : ∀ n : ℕ, 0 < n → IsUnit ((p : K) ^ n - 1)) :
    haarState p 1 = 1 ∧ (∀ x, leftInvOp p (haarState p) x = haarState p x • 1) ∧
      ∀ x, leftConv p (haarState p) x = haarState p x • 1 :=
  ⟨haarState_one p, haarState_leftInvOp p hp, haarState_leftConv p hp⟩

/-- **M9b, ring-first.** With `p^n − 1` a unit for every `n > 0`, every corepresentation of
`O_p(SU(2))` on a finite free `K`-module is a comodule direct summand of a finite block sum of
tensor powers of the fundamental corepresentation `K²`. -/
theorem exists_tpowSum_summand_haar (hp : ∀ n : ℕ, 0 < n → IsUnit ((p : K) ^ n - 1))
    {ι : Type u} [Fintype ι] [DecidableEq ι] {C : ι → ι → O} (hC : IsCorep p C) :
    ∃ (β : Type u) (_ : Fintype β) (_ : DecidableEq β) (N : β → ℕ)
      (I : (Σ b, Fin (N b) → Fin 2) → ι → K) (P : ι → (Σ b, Fin (N b) → Fin 2) → K),
      IsCoMap C (tpowSum (p := p) N) I ∧ IsCoMap (tpowSum (p := p) N) C P ∧
        ∀ a b, ∑ x, P a x * I x b = if a = b then 1 else 0 :=
  exists_tpowSum_summand (haarState_leftInvOp p hp) (haarState_one p) hC

/-- **M9b, ring-first, block form.** -/
theorem exists_tpow_retract_haar (hp : ∀ n : ℕ, 0 < n → IsUnit ((p : K) ^ n - 1))
    {ι : Type u} [Fintype ι] [DecidableEq ι] {C : ι → ι → O} (hC : IsCorep p C) :
    ∃ (β : Type u) (_ : Fintype β) (N : β → ℕ) (I : ∀ b, (Fin (N b) → Fin 2) → ι → K)
      (P : ∀ b, ι → (Fin (N b) → Fin 2) → K),
      (∀ b, IsCoMap C (tpow (fund p) (N b)) (I b)) ∧
        (∀ b, IsCoMap (tpow (fund p) (N b)) C (P b)) ∧
        ∀ a c, ∑ b, ∑ u, P b a u * I b u c = if a = c then 1 else 0 :=
  exists_tpow_retract (haarState_leftInvOp p hp) (haarState_one p) hC

end Haar

/-! ## Non-vacuity over `ℚ` at `p = 2` -/

section NonVacuity

/-- `p = 2` as a unit of `ℚ`. -/
def twoUnit : ℚˣ := Units.mk0 2 (by norm_num)

/-- `2` is not a root of unity in `ℚ`: `2^n − 1` is a unit for `n > 0`. -/
theorem twoUnit_generic : ∀ n : ℕ, 0 < n → IsUnit (((twoUnit : ℚˣ) : ℚ) ^ n - 1) := by
  intro n hn
  refine isUnit_iff_ne_zero.2 (sub_ne_zero.2 (ne_of_gt ?_))
  simpa [twoUnit] using one_lt_pow₀ (by norm_num : (1 : ℚ) < 2) hn.ne'

/-- The hypotheses of M9b hold over `ℚ` at `p = 2`, and the theorem applies to the
fundamental corepresentation and to `(K²)^{⊗3}`. -/
example : ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (N : β → ℕ)
    (I : (Σ b, Fin (N b) → Fin 2) → Fin 2 → ℚ) (P : Fin 2 → (Σ b, Fin (N b) → Fin 2) → ℚ),
    IsCoMap (fund twoUnit) (tpowSum (p := twoUnit) N) I ∧
      IsCoMap (tpowSum (p := twoUnit) N) (fund twoUnit) P ∧
      ∀ a b, ∑ x, P a x * I x b = if a = b then 1 else 0 :=
  exists_tpowSum_summand_haar twoUnit_generic isCorep_fund

example : haarState twoUnit 1 = 1 ∧
    (∀ x, leftInvOp twoUnit (haarState twoUnit) x = haarState twoUnit x • 1) ∧
    ∀ x, leftConv twoUnit (haarState twoUnit) x = haarState twoUnit x • 1 :=
  haarState_biinvariant twoUnit_generic

/-- The antipode is not the identity: `S(α) = δ ≠ α`, since the diagonal character `χ_2`
sends them to `1/2` and `2`. -/
theorem antipode_alpha_ne : antipode twoUnit (α twoUnit) ≠ α twoUnit := by
  rw [antipode_alpha]
  intro h
  have := congrArg (diagCharAlgHom twoUnit twoUnit) h
  simp [diagCharAlgHom, twoUnit] at this
  norm_num at this

end NonVacuity

end QOU.AlgebraicSubstrate.OqSU2
