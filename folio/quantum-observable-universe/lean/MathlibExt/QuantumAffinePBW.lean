/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuantumAffineSpace
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot

/-!
# PBW theorem for quantum affine spaces

Let `R` be a commutative ring and `p : Fin n → Fin n → Rˣ` unit parameters. The presented
quantum affine space is

  `Pres p = R⟨x₀, …, x_{n−1}⟩ / (xᵢ xⱼ − pᵢⱼ xⱼ xᵢ, i < j)`.

**Theorem** (`presEquiv`). `Pres p` is isomorphic, as an `R`-algebra, to the monomial model
`QuantumAffine.QA (coeffs p)` of `MathlibExt.QuantumAffineSpace` (`coeffs p i j = pᵢⱼ` for
`i < j`, else `1`), by `xᵢ ↦ xᵢ`. So the ordered monomials `x₀^{m₀} ⋯ x_{n−1}^{m_{n−1}}` form an
`R`-basis of `Pres p`, and `Pres p` is left and right Noetherian over a Noetherian `R`
(`isNoetherianRing`, `isNoetherianRing_op`).

**Proof.** The relations hold in the model (`x_mul_x`), so `xᵢ ↦ xᵢ` defines an algebra map
`toQA`. *Surjective*: every basis vector of the model is a unit times an ordered monomial
(`orderedMono_toQA`). *Injective*: the ordered monomials span `Pres p`, because their span
contains `1` and is stable under left multiplication by each generator: moving `xᵢ` past
`x₀^{m₀} ⋯ x_{i−1}^{m_{i−1}}` costs a unit and then `xᵢ` joins `xᵢ^{mᵢ}` (`gen_mul_orderedMono`,
the straightening step of Bergman's diamond lemma, done by induction on `n`). Their images are
units times distinct basis vectors, hence independent; so `toQA` is injective on a spanning
set's combinations.

Literature: Manin, *Quantum groups and noncommutative geometry* (1988); Bergman, *The diamond
lemma for ring theory*, Adv. Math. 29 (1978) 178–218. Mathlib-generic: no `QOU` import.
-/

set_option autoImplicit false

namespace QuantumAffine

open Finsupp

/-! ## Ordered monomials in any algebra -/

section Ordered

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The ordered monomial `y₀^{e₀} y₁^{e₁} ⋯ y_{n−1}^{e_{n−1}}`. -/
def orderedMono {M : Type*} [Monoid M] : {n : ℕ} → (Fin n → M) → (Fin n → ℕ) → M
  | 0, _, _ => 1
  | _ + 1, y, e => y 0 ^ e 0 * orderedMono (fun j => y j.succ) (fun j => e j.succ)

theorem orderedMono_succ {M : Type*} [Monoid M] {n : ℕ} (y : Fin (n + 1) → M)
    (e : Fin (n + 1) → ℕ) :
    orderedMono y e = y 0 ^ e 0 * orderedMono (fun j => y j.succ) (fun j => e j.succ) := rfl

theorem orderedMono_zero {M : Type*} [Monoid M] :
    ∀ {n : ℕ} (y : Fin n → M), orderedMono y (fun _ => 0) = 1
  | 0, _ => rfl
  | n + 1, y => by rw [orderedMono_succ, pow_zero, one_mul]; exact orderedMono_zero _

theorem map_orderedMono {M N F : Type*} [Monoid M] [Monoid N] [FunLike F M N]
    [MonoidHomClass F M N] (f : F) :
    ∀ {n : ℕ} (y : Fin n → M) (e : Fin n → ℕ), f (orderedMono y e) = orderedMono (f ∘ y) e
  | 0, _, _ => by simp [orderedMono]
  | n + 1, y, e => by
    rw [orderedMono_succ, orderedMono_succ, map_mul, map_pow, map_orderedMono f]
    rfl

/-- If `a b = v • b a` then `a bᵏ = vᵏ • bᵏ a`. -/
theorem mul_pow_comm_smul (a b : A) (v : R) (h : a * b = v • (b * a)) :
    ∀ k : ℕ, a * b ^ k = v ^ k • (b ^ k * a)
  | 0 => by simp
  | k + 1 => by
    rw [pow_succ, ← mul_assoc, mul_pow_comm_smul a b v h k, smul_mul_assoc, mul_assoc, h,
      mul_smul_comm, smul_smul, ← mul_assoc, ← pow_succ, pow_succ v]

/-- **Straightening.** If `yᵢ yⱼ = pᵢⱼ • yⱼ yᵢ` for `i < j`, then `yᵢ` times an ordered monomial
is a unit times the ordered monomial with `eᵢ` raised by one. -/
theorem gen_mul_orderedMono :
    ∀ {n : ℕ} (y : Fin n → A) (p : Fin n → Fin n → Rˣ),
      (∀ i j, i < j → y i * y j = (p i j : R) • (y j * y i)) →
      ∀ (i : Fin n) (e : Fin n → ℕ), ∃ u : Rˣ,
        y i * orderedMono y e = (u : R) • orderedMono y (Function.update e i (e i + 1))
  | 0, _, _, _, i, _ => i.elim0
  | n + 1, y, p, hy, i, e => by
    refine Fin.cases ?_ (fun i' => ?_) i
    · refine ⟨1, ?_⟩
      rw [orderedMono_succ, orderedMono_succ, ← mul_assoc, ← pow_succ']
      simp only [Function.update_self, Units.val_one, one_smul]
      congr 2
    · -- `y (succ i')` passes `y 0 ^ e 0`, then recurse on the tail
      have hc : y i'.succ * y 0 = ((p 0 i'.succ)⁻¹ : Rˣ) • (y 0 * y i'.succ) := by
        rw [hy 0 i'.succ (Fin.succ_pos i'), Units.smul_def, smul_smul, ← Units.val_mul,
          inv_mul_cancel, Units.val_one, one_smul]
      obtain ⟨u', hu'⟩ := gen_mul_orderedMono (fun j => y j.succ) (fun a b => p a.succ b.succ)
        (fun a b hab => hy a.succ b.succ (Fin.succ_lt_succ_iff.mpr hab)) i'
        (fun j => e j.succ)
      refine ⟨(p 0 i'.succ)⁻¹ ^ e 0 * u', ?_⟩
      rw [orderedMono_succ, orderedMono_succ, ← mul_assoc,
        mul_pow_comm_smul _ _ _ hc, smul_mul_assoc, mul_assoc, hu', mul_smul_comm, smul_smul]
      simp only [Function.update_of_ne (Fin.succ_ne_zero i').symm, Units.val_mul,
        Units.val_pow_eq_pow_val]
      congr 3
      funext j
      by_cases hj : j = i'
      · subst hj; simp
      · rw [Function.update_of_ne hj, Function.update_of_ne (fun h => hj (Fin.succ_injective _ h))]

end Ordered

/-! ## The presented algebra -/

variable {R : Type*} [CommRing R] {n : ℕ} (p : Fin n → Fin n → Rˣ)

/-- The defining relations `xᵢ xⱼ ~ pᵢⱼ xⱼ xᵢ` for `i < j`. -/
inductive Rel : FreeAlgebra R (Fin n) → FreeAlgebra R (Fin n) → Prop
  | comm (i j : Fin n) (h : i < j) :
      Rel (FreeAlgebra.ι R i * FreeAlgebra.ι R j)
        ((p i j : R) • (FreeAlgebra.ι R j * FreeAlgebra.ι R i))

/-- The presented quantum affine space `R⟨x⟩ / (xᵢ xⱼ − pᵢⱼ xⱼ xᵢ, i < j)`. -/
abbrev Pres : Type _ := RingQuot (Rel p)

/-- The generators of the presented algebra. -/
noncomputable def pgen (i : Fin n) : Pres p := RingQuot.mkAlgHom R (Rel p) (FreeAlgebra.ι R i)

theorem pgen_rel (i j : Fin n) (h : i < j) :
    pgen p i * pgen p j = (p i j : R) • (pgen p j * pgen p i) := by
  simp only [pgen, ← map_mul, ← map_smul]
  exact RingQuot.mkAlgHom_rel R (Rel.comm i j h)

/-- The model coefficients: `pᵢⱼ` above the diagonal, `1` elsewhere. -/
def coeffs (i j : Fin n) : Rˣ := if i < j then p i j else 1

theorem x_rel (i j : Fin n) (h : i < j) :
    x (coeffs p) i * x (coeffs p) j = (p i j : R) • (x (coeffs p) j * x (coeffs p) i) := by
  rw [x_mul_x]
  simp [coeffs, h, not_lt.mpr h.le]

/-- The algebra map `Pres p → QA (coeffs p)`, `xᵢ ↦ xᵢ`. -/
noncomputable def toQA : Pres p →ₐ[R] QA (coeffs p) :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (x (coeffs p)), fun a b h => by
    cases h with
    | comm i j hij => simp [x_rel p i j hij]⟩

@[simp] theorem toQA_pgen (i : Fin n) : toQA p (pgen p i) = x (coeffs p) i := by
  simp [toQA, pgen]

/-! ## Monomials in the model -/

theorem x_pow (c : Fin n → Fin n → Rˣ) (i : Fin n) :
    ∀ k : ℕ, ∃ u : Rˣ, x c i ^ k = (u : R) • basis c (k • single i 1)
  | 0 => ⟨1, by simp [basis_zero]⟩
  | k + 1 => by
    obtain ⟨u, hu⟩ := x_pow c i k
    refine ⟨u * chi c (k • single i 1) (single i 1), ?_⟩
    rw [pow_succ, hu, x, smul_mul_assoc, basis_mul, smul_smul, succ_nsmul]
    push_cast; rfl

/-- In the model, an ordered monomial in generators `x (τ j)` is a unit times the basis vector
of its exponent. -/
theorem orderedMono_x (c : Fin n → Fin n → Rˣ) :
    ∀ {k : ℕ} (τ : Fin k → Fin n) (e : Fin k → ℕ), ∃ u : Rˣ,
      orderedMono (fun j => x c (τ j)) e = (u : R) • basis c (∑ j, e j • single (τ j) 1)
  | 0, _, _ => ⟨1, by simp [orderedMono, basis_zero]⟩
  | k + 1, τ, e => by
    obtain ⟨u₀, h₀⟩ := x_pow c (τ 0) (e 0)
    obtain ⟨u', h'⟩ := orderedMono_x c (fun j => τ j.succ) (fun j => e j.succ)
    refine ⟨u₀ * u' * chi c (e 0 • single (τ 0) 1) (∑ j : Fin k, e j.succ • single (τ j.succ) 1),
      ?_⟩
    rw [orderedMono_succ, h₀, h', smul_mul_assoc, mul_smul_comm, basis_mul, smul_smul, smul_smul,
      Fin.sum_univ_succ]
    push_cast; ring_nf

/-- The ordered monomial of exponent `m` in the presented algebra. -/
noncomputable def pmono (m : Fin n →₀ ℕ) : Pres p := orderedMono (pgen p) m

theorem sum_single_eq (m : Fin n →₀ ℕ) : ∑ j, m j • single j 1 = m := by
  ext i
  simp

theorem toQA_pmono (m : Fin n →₀ ℕ) :
    ∃ u : Rˣ, toQA p (pmono p m) = (u : R) • basis (coeffs p) m := by
  obtain ⟨u, hu⟩ := orderedMono_x (coeffs p) id m
  refine ⟨u, ?_⟩
  rw [pmono, show toQA p (orderedMono (pgen p) ⇑m) = orderedMono (⇑(toQA p) ∘ pgen p) ⇑m from
    map_orderedMono (toQA p) (pgen p) ⇑m]
  have : (⇑(toQA p) ∘ pgen p) = fun j => x (coeffs p) (id j) := by
    funext j; simp
  rw [this, hu]
  simp only [id, sum_single_eq]

/-! ## Spanning -/

theorem update_eq_add (m : Fin n →₀ ℕ) (i : Fin n) :
    Function.update (⇑m) i (m i + 1) = ⇑(m + Finsupp.single i 1 : Fin n →₀ ℕ) := by
  funext j
  by_cases h : j = i
  · subst h; simp
  · simp [Function.update_of_ne h, Ne.symm h]

/-- The span of the ordered monomials. -/
noncomputable def monoSpan : Submodule R (Pres p) := Submodule.span R (Set.range (pmono p))

theorem pgen_mul_mem (i : Fin n) {z : Pres p} (hz : z ∈ monoSpan p) : pgen p i * z ∈ monoSpan p := by
  induction hz using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨m, rfl⟩ := hw
    obtain ⟨u, hu⟩ := gen_mul_orderedMono (pgen p) p (pgen_rel p) i m
    rw [pmono, hu, update_eq_add]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
  | zero => simp
  | add a b _ _ ha hb => rw [mul_add]; exact Submodule.add_mem _ ha hb
  | smul r a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ ha

theorem one_mem_monoSpan : (1 : Pres p) ∈ monoSpan p := by
  have : pmono p 0 = 1 := orderedMono_zero (pgen p)
  exact this ▸ Submodule.subset_span ⟨0, rfl⟩

theorem monoSpan_eq_top : monoSpan p = ⊤ := by
  rw [eq_top_iff]
  rintro z -
  obtain ⟨w, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel p) z
  suffices h : ∀ s ∈ monoSpan p, RingQuot.mkAlgHom R (Rel p) w * s ∈ monoSpan p by
    simpa using h 1 (one_mem_monoSpan p)
  induction w using FreeAlgebra.induction with
  | grade0 r =>
    intro s hs
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
    exact Submodule.smul_mem _ _ hs
  | grade1 i => intro s hs; exact pgen_mul_mem p i hs
  | mul a b ha hb => intro s hs; rw [map_mul, mul_assoc]; exact ha _ (hb _ hs)
  | add a b ha hb => intro s hs; rw [map_add, add_mul]; exact Submodule.add_mem _ (ha _ hs) (hb _ hs)

/-! ## The isomorphism -/

theorem toQA_surjective : Function.Surjective (toQA p) := by
  intro z
  have hz : z ∈ Submodule.span R (Set.range (basis (coeffs p))) := by
    rw [(basis (coeffs p)).span_eq]; trivial
  induction hz using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨m, rfl⟩ := hw
    obtain ⟨u, hu⟩ := toQA_pmono p m
    refine ⟨((u⁻¹ : Rˣ) : R) • pmono p m, ?_⟩
    rw [map_smul, hu, smul_smul, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_smul]
  | zero => exact ⟨0, map_zero _⟩
  | add a b _ _ ha hb =>
    obtain ⟨a', rfl⟩ := ha; obtain ⟨b', rfl⟩ := hb; exact ⟨a' + b', map_add _ _ _⟩
  | smul r a _ ha => obtain ⟨a', rfl⟩ := ha; exact ⟨r • a', map_smul _ _ _⟩

theorem toQA_injective : Function.Injective (toQA p) := by
  -- coordinates: `toQA (pmono m) = u_m • basis m`, so `repr ∘ toQA` sends `pmono m` to
  -- `single m u_m`; a combination killed by `toQA` has all coefficients zero.
  choose u hu using toQA_pmono p
  let f : ((Fin n →₀ ℕ) →₀ R) →ₗ[R] Pres p := Finsupp.linearCombination R (pmono p)
  have hf : Function.Surjective f := by
    rw [← LinearMap.range_eq_top, Finsupp.range_linearCombination]
    exact monoSpan_eq_top p
  have hli : LinearIndependent R (fun m => toQA p (pmono p m)) := by
    have : (fun m => toQA p (pmono p m)) = fun m => ((u m : Rˣ) : R) • basis (coeffs p) m :=
      funext hu
    rw [this]
    exact (basis (coeffs p)).linearIndependent.units_smul u
  rw [injective_iff_map_eq_zero]
  intro z hz
  obtain ⟨v, rfl⟩ := hf z
  have h1 : toQA p (f v) = Finsupp.linearCombination R (fun m => toQA p (pmono p m)) v :=
    Finsupp.apply_linearCombination R (toQA p).toLinearMap (pmono p) v
  rw [h1] at hz
  rw [linearIndependent_iff.mp hli v hz, map_zero]

/-- **PBW theorem**: the presented quantum affine space is the monomial model. -/
noncomputable def presEquiv : Pres p ≃ₐ[R] QA (coeffs p) :=
  AlgEquiv.ofBijective (toQA p) ⟨toQA_injective p, toQA_surjective p⟩

/-- The ordered monomials are an `R`-basis of the presented quantum affine space. -/
theorem pmono_linearIndependent : LinearIndependent R (pmono p) := by
  choose u hu using toQA_pmono p
  apply LinearIndependent.of_comp (toQA p).toLinearMap
  have : (toQA p).toLinearMap ∘ pmono p = fun m => ((u m : Rˣ) : R) • basis (coeffs p) m := by
    funext m; exact hu m
  rw [this]
  exact (basis (coeffs p)).linearIndependent.units_smul u

variable [IsNoetherianRing R]

/-- **The presented quantum affine space is left Noetherian.** -/
theorem pres_isNoetherianRing : IsNoetherianRing (Pres p) := by
  haveI := QuantumAffine.isNoetherianRing (coeffs p)
  exact isNoetherianRing_of_ringEquiv _ (presEquiv p).toRingEquiv.symm

/-- **The presented quantum affine space is right Noetherian.** -/
theorem pres_isNoetherianRing_op : IsNoetherianRing (Pres p)ᵐᵒᵖ := by
  haveI := QuantumAffine.isNoetherianRing_op (coeffs p)
  exact isNoetherianRing_of_ringEquiv _ (presEquiv p).toRingEquiv.symm.op

end QuantumAffine
