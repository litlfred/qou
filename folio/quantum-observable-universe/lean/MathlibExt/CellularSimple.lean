import MathlibExt.CellularAlgebra
import Mathlib.RingTheory.Nakayama
import Mathlib.Order.WellFounded

/-!
# Cellular algebras: homomorphisms between cell modules, and the simple modules

A. Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group* (1999), Chapter 2,
2.10 to 2.13, for an arbitrary cellular algebra in the sense of Graham and Lehrer.

* **Proposition 2.10** (`proposition_2_10`, `proposition_2_10_field`). Homomorphisms from a cell
  module to a quotient of a cell module.
* **Corollary 2.11** (`corollary_2_11`, `corollary_2_11_field`). The simple heads are pairwise
  not isomorphic.
* **Lemma 2.12** (`lemma_2_12`). The radical of the cell module of a minimal cell is zero.
* **Theorem 2.13** (`theorem_2_13`, `theorem_2_13_field`). The list of all simple modules.

## Ground ring

The source takes a field. Here `R` is any commutative ring.

* 2.12 needs no hypothesis.
* In 2.10 a non-zero form gives nothing over a general ring, since its values may all be zero
  divisors. What holds is that every value of the form on `C^λ` kills every homomorphism
  `C^λ → C^μ / M`, unless `λ ≤ μ`.
* In 2.13 the simple modules correspond to the pairs `(λ, 𝔪)`, `𝔪` a maximal ideal of `R`, for
  which the form on `C^λ` is not zero modulo `𝔪`. For a field `𝔪 = 0` and this is the list of
  the source.

## The order in 2.10

The source prints `λ ≥ μ` in 2.10 (i). That is false: let `A = R[x] / (x²)` over a field, with cells
`0 < 1`, `c⁰ = 1` and `c¹ = x`. The form on `C⁰` is not zero, and `C⁰ ≅ C¹`, so there is a non-zero
homomorphism `C⁰ → C¹`. The source's proof gives `λ ≤ μ`, which is also what its Corollary 2.14 uses.

The source takes a finite poset in 2.13. The ascending chain condition is enough.

## The argument for 2.13

Let `E` be simple. Take `λ` maximal with `E c^λ_{st} ≠ 0` for some `s`, `t`, and `n` with
`n c^λ_{st} ≠ 0`. As the cells above `λ` kill `E`, the map `c_v ↦ n c^λ_{sv}` is a homomorphism
from `C^λ`, onto `E`. Its kernel is the radical of the form modulo the annihilator of `E` in `R`.
No filtration of the algebra and no induction on cells is used.
-/

-- Ref: [mathas1999] Proposition 2.10, Corollary 2.11, Lemma 2.12, Theorem 2.13 (pp. 11–13);
-- J. J. Graham and G. I. Lehrer, Cellular algebras, Invent. Math. 123 (1996).

open MulOpposite

namespace MathlibExt.CellularAlgebra

variable {R A Λ : Type*} [CommRing R] [Ring A] [Algebra R A] [PartialOrder Λ]
  {T : Λ → Type*} [∀ l, Fintype (T l)] [∀ l, DecidableEq (T l)]

namespace CellularBasis

variable (D : CellularBasis R A T) {l m : Λ}

omit [∀ l, DecidableEq (T l)] in
theorem c_mem_atLeast (s t : T l) : D.c s t ∈ D.atLeast l :=
  Submodule.subset_span ⟨l, le_rfl, s, t, rfl⟩

/-- `A^λ` kills the cell module `C^μ` unless `λ ≤ μ`. -/
theorem smul_eq_zero_of_not_le (h : ¬ l ≤ m) {a : A} (ha : a ∈ D.atLeast l) (x : D.Cell m) :
    op a • x = 0 := by
  funext v
  rw [op_smul_apply]
  refine Finset.sum_eq_zero fun t _ => ?_
  rw [coeff, D.coord_above t v (D.mem_above_of_mem h (D.mul_atLeast_mem ha _)
    (D.atLeast_mul_mem (D.c_mem_atLeast t t) a)), mul_zero]

omit [∀ l, DecidableEq (T l)] in
theorem rankOne_mem (y z : D.Cell l) : D.rankOne y z ∈ D.atLeast l :=
  Submodule.sum_mem _ fun s _ => Submodule.sum_mem _ fun t _ =>
    Submodule.smul_mem _ _ (D.c_mem_atLeast s t)

/-- A homomorphism `θ` from a cell module satisfies `⟨x, y⟩ θ(z) = θ(x) · (y ⊗ z)`. -/
theorem map_form_smul {E : Type*} [AddCommGroup E] [Module Aᵐᵒᵖ E] (θ : D.Cell l →ₗ[Aᵐᵒᵖ] E)
    (x y z : D.Cell l) : θ (D.form x y • z) = op (D.rankOne y z) • θ x := by
  rw [← rankOne_smul, map_smul]

/-! ### Proposition 2.10 -/

/-- **Mathas (1999), Proposition 2.10, over a commutative ring.** Let `θ : C^λ → C^μ / M` be a
homomorphism of right modules, and `x`, `y` in `C^λ`.

1. If not `λ ≤ μ`, then `⟨x, y⟩ θ = 0`.
2. If `μ = λ`, then `⟨x, y⟩ θ(z) = ⟨a, y⟩ z` modulo `M` for all `z`, where `θ(x)` is the class of
   `a`. -/
theorem proposition_2_10 (x y : D.Cell l) :
    (∀ (M : Submodule Aᵐᵒᵖ (D.Cell m)) (θ : D.Cell l →ₗ[Aᵐᵒᵖ] D.Cell m ⧸ M), ¬ l ≤ m →
      ∀ z, D.form x y • θ z = 0) ∧
    (∀ (M : Submodule Aᵐᵒᵖ (D.Cell l)) (θ : D.Cell l →ₗ[Aᵐᵒᵖ] D.Cell l ⧸ M) (a : D.Cell l),
      θ x = M.mkQ a → ∀ z, D.form x y • θ z = M.mkQ (D.form a y • z)) := by
  have hsmul : ∀ {k : Λ} (M : Submodule Aᵐᵒᵖ (D.Cell k)) (θ : D.Cell l →ₗ[Aᵐᵒᵖ] D.Cell k ⧸ M)
      (r : R) (z : D.Cell l), r • θ z = θ (r • z) := fun M θ r z => by
    rw [← algebraMap_smul Aᵐᵒᵖ r z, map_smul, algebraMap_smul]
  refine ⟨fun M θ h z => ?_, fun M θ a ha z => ?_⟩
  · rw [hsmul, map_form_smul]
    obtain ⟨b, hb⟩ := M.mkQ_surjective (θ x)
    rw [← hb, ← map_smul, D.smul_eq_zero_of_not_le h (D.rankOne_mem y z), map_zero]
  · rw [hsmul, map_form_smul, ha, ← map_smul, rankOne_smul]

/-- **Mathas (1999), Proposition 2.10.** Suppose that `R` is a field and that `D^λ ≠ 0`. Let `M`
be a proper submodule of `C^μ`.

1. If there is a non-zero homomorphism `C^λ → C^μ / M`, then `λ ≤ μ`.
2. If `μ = λ`, then the homomorphisms `C^λ → C^λ / M` are the multiples of the projection by
   the elements of `R`, each for one element: `Hom_A(C^λ, C^λ / M) ≅ R`.
Cited result: hecke-alg#proposition:2.10 -/
theorem proposition_2_10_field (hR : IsField R) (hne : Nontrivial (D.Cell l ⧸ D.rad l)) :
    (∀ (M : Submodule Aᵐᵒᵖ (D.Cell m)) (θ : D.Cell l →ₗ[Aᵐᵒᵖ] D.Cell m ⧸ M), θ ≠ 0 → l ≤ m) ∧
    (∀ M : Submodule Aᵐᵒᵖ (D.Cell l), M ≠ ⊤ →
      Function.Bijective fun r : R => (r • M.mkQ : D.Cell l →ₗ[Aᵐᵒᵖ] D.Cell l ⧸ M)) := by
  have hne' : D.radMod l ⊥ ≠ ⊤ := fun htop => by
    haveI := Submodule.subsingleton_quotient_iff_eq_top.2 htop
    exact not_subsingleton _ this
  obtain ⟨x, y, hxy⟩ := D.radMod_ne_top_iff.1 hne'
  obtain ⟨r, hr⟩ := hR.mul_inv_cancel hxy
  refine ⟨fun M θ hθ => ?_, fun M hM => ⟨fun a b hab => ?_, fun θ => ?_⟩⟩
  · by_contra h
    refine hθ (LinearMap.ext fun z => ?_)
    have := congrArg (r • ·) ((D.proposition_2_10 x y).1 M θ h z)
    simpa [smul_smul, mul_comm r, hr] using this
  · by_contra hne
    obtain ⟨s, hs⟩ := hR.mul_inv_cancel (sub_ne_zero.2 hne)
    refine hM ((Submodule.eq_top_iff').2 fun z => ?_)
    have h1 := LinearMap.congr_fun hab (s • z)
    simp only [LinearMap.smul_apply, ← sub_eq_zero (b := b • _), ← sub_smul] at h1
    rw [← (M.mkQ.map_smul_of_tower (a - b) (s • z)), smul_smul, hs, one_smul] at h1
    exact (Submodule.Quotient.mk_eq_zero M).1 h1
  · obtain ⟨a, ha⟩ := M.mkQ_surjective (θ x)
    refine ⟨r * D.form a y, LinearMap.ext fun z => ?_⟩
    have := congrArg (r • ·) ((D.proposition_2_10 (m := l) x y).2 M θ a ha.symm z)
    simp only [smul_smul, mul_comm r, hr, one_smul] at this
    rw [this, LinearMap.smul_apply, M.mkQ.map_smul_of_tower, smul_smul, mul_comm r]

/-! ### Corollary 2.11 -/

/-- **Mathas (1999), Corollary 2.11, over a commutative ring.** Let `𝔪` and `𝔫` be maximal ideals
of `R`. If `C^λ / rad_𝔪 C^λ` and `C^μ / rad_𝔫 C^μ` are not zero and isomorphic, then `λ = μ` and
`𝔪 = 𝔫`. -/
theorem corollary_2_11 {𝔪 𝔫 : Ideal R} (h𝔪 : 𝔪.IsMaximal) (h𝔫 : 𝔫.IsMaximal)
    (hl : D.radMod l 𝔪 ≠ ⊤) (hm : D.radMod m 𝔫 ≠ ⊤)
    (e : (D.Cell l ⧸ D.radMod l 𝔪) ≃ₗ[Aᵐᵒᵖ] (D.Cell m ⧸ D.radMod m 𝔫)) : l = m ∧ 𝔪 = 𝔫 := by
  -- the maximal ideal is the annihilator
  have hann : ∀ {k : Λ} {𝔞 : Ideal R}, 𝔞.IsMaximal → D.radMod k 𝔞 ≠ ⊤ → ∀ r : R,
      (∀ z : D.Cell k ⧸ D.radMod k 𝔞, algebraMap R Aᵐᵒᵖ r • z = 0) ↔ r ∈ 𝔞 := by
    intro k 𝔞 h𝔞 hk r
    constructor
    · intro h
      by_contra hr
      obtain ⟨s, i, hi, hs⟩ := h𝔞.exists_inv hr
      refine hk ((Submodule.eq_top_iff').2 fun z => ?_)
      have h1 := (Submodule.Quotient.mk_eq_zero (D.radMod k 𝔞)).1 (h (Submodule.Quotient.mk z))
      change algebraMap R Aᵐᵒᵖ r • z ∈ D.radMod k 𝔞 at h1
      rw [algebraMap_smul] at h1
      intro w
      have h2 : D.form z w = s * D.form (r • z) w + i * D.form z w := by
        rw [map_smul, LinearMap.smul_apply, smul_eq_mul, ← mul_assoc, ← add_mul, hs, one_mul]
      rw [h2]
      exact 𝔞.add_mem (𝔞.mul_mem_left _ (h1 w)) (𝔞.mul_mem_right _ hi)
    · intro hr z
      obtain ⟨z, rfl⟩ := (D.radMod k 𝔞).mkQ_surjective z
      rw [algebraMap_smul, ← (D.radMod k 𝔞).mkQ.map_smul_of_tower]
      refine (Submodule.Quotient.mk_eq_zero _).2 fun w => ?_
      rw [map_smul, LinearMap.smul_apply, smul_eq_mul]
      exact 𝔞.mul_mem_right _ hr
  have hid : 𝔪 = 𝔫 := by
    ext r
    rw [← hann h𝔪 hl r, ← hann h𝔫 hm r]
    refine ⟨fun h z => ?_, fun h z => ?_⟩
    · have := congrArg e (h (e.symm z))
      rwa [map_smul, map_zero, e.apply_symm_apply] at this
    · refine e.injective ?_
      rw [map_smul, map_zero, h]
  subst hid
  -- one inequality, for either side
  have hle : ∀ {j k : Λ}, D.radMod j 𝔪 ≠ ⊤ → D.radMod k 𝔪 ≠ ⊤ →
      ((D.Cell j ⧸ D.radMod j 𝔪) ≃ₗ[Aᵐᵒᵖ] (D.Cell k ⧸ D.radMod k 𝔪)) → j ≤ k := by
    intro j k hj hk f
    by_contra h
    obtain ⟨x, y, hxy⟩ := D.radMod_ne_top_iff.1 hj
    have h0 := (D.proposition_2_10 x y).1 _ (f.toLinearMap ∘ₗ (D.radMod j 𝔪).mkQ) h
    refine hxy ((hann h𝔪 hk _).1 fun z => ?_)
    obtain ⟨w, hw⟩ := (D.radMod j 𝔪).mkQ_surjective (f.symm z)
    have := h0 w
    rw [LinearMap.comp_apply, hw] at this
    change D.form x y • f (f.symm z) = 0 at this
    rw [algebraMap_smul]
    rwa [f.apply_symm_apply] at this
  exact ⟨le_antisymm (hle hl hm e) (hle hm hl e.symm), rfl⟩

/-- **Mathas (1999), Corollary 2.11.** Suppose that `R` is a field. If `D^λ ≠ 0` and
`D^λ ≅ D^μ`, then `λ = μ`.
Cited result: hecke-alg#corollary:2.11 -/
theorem corollary_2_11_field (hR : IsField R) (hne : Nontrivial (D.Cell l ⧸ D.rad l))
    (e : (D.Cell l ⧸ D.rad l) ≃ₗ[Aᵐᵒᵖ] (D.Cell m ⧸ D.rad m)) : l = m := by
  have hmax : (⊥ : Ideal R).IsMaximal := by
    letI := hR.toField
    exact Ideal.bot_isMaximal
  have h1 : D.radMod l ⊥ ≠ ⊤ := fun h => by
    haveI := Submodule.subsingleton_quotient_iff_eq_top.2 h
    exact not_subsingleton _ this
  have h2 : D.radMod m ⊥ ≠ ⊤ := fun h => by
    haveI := Submodule.subsingleton_quotient_iff_eq_top.2 h
    haveI := e.toEquiv.subsingleton
    exact not_subsingleton _ this
  exact (D.corollary_2_11 hmax hmax h1 h2 e).1

/-! ### Lemma 2.12 -/

/-- **Mathas (1999), Lemma 2.12.** If `λ` is a minimal element of the poset, then
`rad C^λ = 0`; consequently `C^λ = D^λ`. Over every commutative ring.
Cited result: hecke-alg#lemma:2.12 -/
theorem lemma_2_12 (hl : IsMin l) :
    D.rad l = ⊥ ∧ Function.Bijective (D.rad l).mkQ := by
  have h0 : D.rad l = ⊥ := by
    refine (Submodule.eq_bot_iff _).2 fun x hx => ?_
    -- `x` is killed by every basis element, so by `1`
    have hk : ∀ a : A, op a • x = 0 := by
      intro a
      induction D.basis.mem_span a using Submodule.span_induction with
      | mem _ h =>
        obtain ⟨⟨k, s, t⟩, rfl⟩ := h
        by_cases hkl : k ≤ l
        · obtain rfl := le_antisymm hkl (hl hkl)
          have h1 := (D.proposition_2_7 x x).2.2 s t
          have h2 : D.form x (D.e s) = 0 := (Submodule.mem_bot R).1 (hx (D.e s))
          rw [h2, zero_smul] at h1
          exact h1
        · exact D.smul_eq_zero_of_not_le hkl (D.c_mem_atLeast s t) x
      | zero => rw [op_zero, zero_smul]
      | add _ _ _ _ h1 h2 => rw [op_add, add_smul, h1, h2, add_zero]
      | smul r _ _ h => rw [op_smul, smul_assoc, h, smul_zero]
    simpa using hk 1
  exact ⟨h0, LinearMap.ker_eq_bot.1 ((Submodule.ker_mkQ _).trans h0), Submodule.mkQ_surjective _⟩

/-! ### Theorem 2.13 -/

section Classification

variable {E : Type*} [AddCommGroup E] [Module Aᵐᵒᵖ E]

/-- The elements of `A` that kill `E`, as an `R`-submodule. -/
def killer (R A E : Type*) [CommRing R] [Ring A] [Algebra R A] [AddCommGroup E] [Module Aᵐᵒᵖ E] :
    Submodule R A where
  carrier := {a | ∀ n : E, op a • n = 0}
  add_mem' ha hb n := by rw [op_add, add_smul, ha, hb, add_zero]
  zero_mem' n := by rw [op_zero, zero_smul]
  smul_mem' r a ha n := by
    rw [Algebra.smul_def, Algebra.commutes, op_mul, mul_smul, ha, smul_zero]

/-- If the cells above `λ` kill `E`, then `c_v ↦ n · c_{sv}` is a homomorphism `C^λ → E`. -/
noncomputable def toModule (n : E) (s : T l) (h : ∀ a ∈ D.above l, ∀ z : E, op a • z = 0) :
    D.Cell l →ₗ[Aᵐᵒᵖ] E where
  toFun x := op (∑ v, (x : T l → R) v • D.c s v) • n
  map_add' x y := by
    rw [← add_smul, ← op_add, ← Finset.sum_add_distrib]
    congr 3
    funext v
    exact add_smul _ _ _
  map_smul' b x := by
    obtain ⟨a, rfl⟩ := op_surjective b
    rw [RingHom.id_apply, smul_smul, ← op_mul, ← sub_eq_zero, ← sub_smul, ← op_sub]
    refine h _ ?_ n
    have h1 : ∑ v, ((op a • x : D.Cell l) : T l → R) v • D.c s v
        = ∑ t, (x : T l → R) t • ∑ v, D.coeff t a v • D.c s v := by
      simp only [op_smul_apply, Finset.sum_smul, Finset.smul_sum, smul_smul]
      exact Finset.sum_comm
    rw [h1, Finset.sum_mul, ← Finset.sum_sub_distrib]
    refine Submodule.sum_mem _ fun t _ => ?_
    rw [smul_mul_assoc, ← smul_sub, ← neg_sub, smul_neg]
    exact Submodule.neg_mem _ (Submodule.smul_mem _ _ (D.mul_sub_mem s t a))

theorem toModule_e (n : E) (s : T l) (h : ∀ a ∈ D.above l, ∀ z : E, op a • z = 0) (v : T l) :
    D.toModule n s h (D.e v) = op (D.c s v) • n := by
  change op (∑ w, (D.e v : T l → R) w • D.c s w) • n = _
  congr 2
  simp [e_apply]

/-- A simple module onto which a cell module maps is `C^λ / rad_𝔪 C^λ` for the maximal ideal `𝔪`
of the elements of `R` that kill it, if some `c^λ_{st}` does not kill it. -/
theorem exists_head [IsSimpleModule Aᵐᵒᵖ E] (θ : D.Cell l →ₗ[Aᵐᵒᵖ] E)
    (hθ : Function.Surjective θ) {s t : T l} {n : E} (hn : op (D.c s t) • n ≠ 0) :
    ∃ 𝔪 : Ideal R, 𝔪.IsMaximal ∧ D.radMod l 𝔪 ≠ ⊤ ∧ LinearMap.ker θ = D.radMod l 𝔪 := by
  have hs : ∀ (r : R) z, θ (r • z) = algebraMap R Aᵐᵒᵖ r • θ z := fun r z => by
    rw [← algebraMap_smul Aᵐᵒᵖ r z, map_smul]
  let 𝔪 : Ideal R :=
    { carrier := {r | ∀ z, θ (r • z) = 0}
      add_mem' := fun ha hb z => by rw [add_smul, map_add, ha, hb, add_zero]
      zero_mem' := fun z => by rw [zero_smul, map_zero]
      smul_mem' := fun c r hr z => by rw [smul_eq_mul, mul_comm, mul_smul]; exact hr _ }
  have hE : ∃ z, θ z ≠ 0 := by
    obtain ⟨z, hz⟩ := hθ (op (D.c s t) • n)
    exact ⟨z, hz ▸ hn⟩
  -- an `r` outside `𝔪` is invertible modulo `𝔪` (Nakayama)
  have hinv : ∀ r : R, r ∉ 𝔪 → ∃ q, 1 + r * q ∈ 𝔪 := by
    intro r hr
    let N : Submodule Aᵐᵒᵖ (D.Cell l) :=
      { carrier := {z | ∃ w, θ z = θ (r • w)}
        add_mem' := by
          rintro a b ⟨u, hu⟩ ⟨v, hv⟩
          exact ⟨u + v, by rw [map_add, hu, hv, smul_add, map_add]⟩
        zero_mem' := ⟨0, by rw [smul_zero]⟩
        smul_mem' := by
          rintro b z ⟨w, hw⟩
          exact ⟨b • w, by rw [map_smul, hw, ← map_smul, smul_comm]⟩ }
    have hker : LinearMap.ker θ < N := by
      refine lt_of_le_of_ne (fun z hz => ⟨0, by rw [smul_zero, map_zero]; exact hz⟩) fun he => hr ?_
      intro z
      have : r • z ∈ N := ⟨z, rfl⟩
      rw [← he] at this
      exact this
    have hco : IsCoatom (LinearMap.ker θ) := by
      rw [← isSimpleModule_iff_isCoatom]
      exact IsSimpleModule.congr (θ.quotKerEquivOfSurjective hθ)
    have hNtop : N = ⊤ := hco.2 _ hker
    -- `C = r C + K`, as `R`-modules
    let K : Submodule R (D.Cell l) := (LinearMap.ker θ).restrictScalars R
    have hfg : (⊤ : Submodule R (D.Cell l ⧸ K)).FG := by
      haveI : Module.Finite R (D.Cell l) := inferInstanceAs (Module.Finite R (T l → R))
      exact Module.finite_def.1 inferInstance
    obtain ⟨a, ha1, ha2⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul
      (Ideal.span {r}) (⊤ : Submodule R (D.Cell l ⧸ K)) hfg (by
        rintro z -
        obtain ⟨z, rfl⟩ := K.mkQ_surjective z
        obtain ⟨w, hw⟩ : z ∈ N := hNtop ▸ Submodule.mem_top
        have : K.mkQ z = r • K.mkQ w := by
          rw [← map_smul]
          refine (Submodule.Quotient.eq K).2 ?_
          change θ (z - r • w) = 0
          rw [map_sub, hw, sub_self]
        rw [this]
        exact Submodule.smul_mem_smul (Ideal.mem_span_singleton_self r) Submodule.mem_top)
    obtain ⟨q, hq⟩ := Ideal.mem_span_singleton'.1 ha1
    refine ⟨q, fun z => ?_⟩
    have h1 := ha2 (K.mkQ z) Submodule.mem_top
    rw [← map_smul] at h1
    have h2 : θ (a • z) = 0 := (Submodule.Quotient.mk_eq_zero K).1 h1
    rwa [show 1 + r * q = a by linear_combination hq]
  have h𝔪 : 𝔪.IsMaximal := by
    refine Ideal.isMaximal_iff.2 ⟨fun h1 => ?_, fun J r hJ hr hrJ => ?_⟩
    · obtain ⟨z, hz⟩ := hE
      exact hz (by simpa using h1 z)
    · obtain ⟨q, hq⟩ := hinv r hr
      have := J.sub_mem (hJ hq) (J.mul_mem_right q hrJ)
      rwa [add_sub_cancel_right] at this
  -- a product of `c` that survives shows that the form is not zero modulo `𝔪`
  have hne : D.radMod l 𝔪 ≠ ⊤ := by
    intro htop
    obtain ⟨z, rfl⟩ := hθ n
    refine hn ?_
    rw [← map_smul, (D.proposition_2_7 z z).2.2 s t]
    have : z ∈ D.radMod l 𝔪 := htop ▸ Submodule.mem_top
    exact this (D.e s) (D.e t)
  refine ⟨𝔪, h𝔪, hne, ?_⟩
  have hle : LinearMap.ker θ ≤ D.radMod l 𝔪 := by
    intro x hx y z
    rw [map_form_smul, LinearMap.mem_ker.1 hx, smul_zero]
  have hco : IsCoatom (LinearMap.ker θ) := by
    rw [← isSimpleModule_iff_isCoatom]
    exact IsSimpleModule.congr (θ.quotKerEquivOfSurjective hθ)
  exact (hco.le_iff.1 hle).resolve_left hne |>.symm

/-- **Every simple module is the head of a cell module.** -/
theorem exists_equiv_head [WellFoundedGT Λ] [IsSimpleModule Aᵐᵒᵖ E] :
    ∃ (l : Λ) (𝔪 : Ideal R), 𝔪.IsMaximal ∧ D.radMod l 𝔪 ≠ ⊤ ∧
      Nonempty (E ≃ₗ[Aᵐᵒᵖ] D.Cell l ⧸ D.radMod l 𝔪) := by
  let S : Set Λ := {k | ∃ (s t : T k) (n : E), op (D.c s t) • n ≠ 0}
  have hS : S.Nonempty := by
    by_contra hS
    have h0 : (⊤ : Submodule R A) ≤ killer R A E := by
      rw [← D.basis.span_eq]
      refine Submodule.span_le.2 ?_
      rintro _ ⟨⟨k, s, t⟩, rfl⟩ n
      by_contra h
      exact hS ⟨k, s, t, n, h⟩
    haveI := IsSimpleModule.nontrivial Aᵐᵒᵖ E
    obtain ⟨n, hn⟩ := exists_ne (0 : E)
    exact hn (by simpa using h0 (Submodule.mem_top (x := (1 : A))) n)
  obtain ⟨l, ⟨s, t, n, hn⟩, hmax⟩ := WellFounded.has_min (wellFounded_gt (α := Λ)) S hS
  have habove : ∀ a ∈ D.above l, ∀ z : E, op a • z = 0 := by
    have : D.above l ≤ killer R A E := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨k, hk, u, v, rfl⟩ z
      by_contra h
      exact hmax k ⟨u, v, z, h⟩ hk
    exact fun a ha => this ha
  have hθ : Function.Surjective (D.toModule n s habove) := by
    refine (LinearMap.surjective_or_eq_zero _).resolve_right fun h => hn ?_
    rw [← D.toModule_e n s habove t, h, LinearMap.zero_apply]
  obtain ⟨𝔪, h1, h2, h3⟩ := D.exists_head _ hθ hn
  exact ⟨l, 𝔪, h1, h2,
    ⟨((Submodule.quotEquivOfEq _ _ h3.symm).trans
      ((D.toModule n s habove).quotKerEquivOfSurjective hθ)).symm⟩⟩

end Classification

/-- **Mathas (1999), Theorem 2.13** (Graham and Lehrer), over a commutative ring. Let the poset of
cells satisfy the ascending chain condition. Send a pair `(λ, 𝔪)`, where `𝔪` is a maximal ideal of
`R` and the form on `C^λ` is not zero modulo `𝔪`, to `C^λ / rad_𝔪 C^λ`. These modules are simple,
no two of them are isomorphic, and every simple module is isomorphic to one of them. -/
theorem theorem_2_13 [WellFoundedGT Λ] :
    (∀ (l : Λ) (𝔪 : Ideal R), 𝔪.IsMaximal → D.radMod l 𝔪 ≠ ⊤ →
      IsSimpleModule Aᵐᵒᵖ (D.Cell l ⧸ D.radMod l 𝔪)) ∧
    (∀ (l m : Λ) (𝔪 𝔫 : Ideal R), 𝔪.IsMaximal → 𝔫.IsMaximal → D.radMod l 𝔪 ≠ ⊤ →
      D.radMod m 𝔫 ≠ ⊤ →
      Nonempty ((D.Cell l ⧸ D.radMod l 𝔪) ≃ₗ[Aᵐᵒᵖ] D.Cell m ⧸ D.radMod m 𝔫) → l = m ∧ 𝔪 = 𝔫) ∧
    ∀ (E : Type*) [AddCommGroup E] [Module Aᵐᵒᵖ E], IsSimpleModule Aᵐᵒᵖ E →
      ∃ (l : Λ) (𝔪 : Ideal R), 𝔪.IsMaximal ∧ D.radMod l 𝔪 ≠ ⊤ ∧
        Nonempty (E ≃ₗ[Aᵐᵒᵖ] D.Cell l ⧸ D.radMod l 𝔪) :=
  ⟨fun _ _ h h' => isSimpleModule_iff_isCoatom.2 (D.isCoatom_radMod h h'),
    fun _ _ _ _ h1 h2 h3 h4 ⟨e⟩ => D.corollary_2_11 h1 h2 h3 h4 e,
    fun _ _ _ _ => D.exists_equiv_head⟩

/-- **Mathas (1999), Theorem 2.13** (Graham and Lehrer). Suppose that `R` is a field and that the
poset of cells is finite (or satisfies the ascending chain condition). Then the `D^λ ≠ 0` are a
complete set of pairwise inequivalent irreducible `A`-modules.
Cited result: hecke-alg#theorem:2.13 -/
theorem theorem_2_13_field [WellFoundedGT Λ] (hR : IsField R) :
    (∀ l : Λ, Nontrivial (D.Cell l ⧸ D.rad l) → IsSimpleModule Aᵐᵒᵖ (D.Cell l ⧸ D.rad l)) ∧
    (∀ l m : Λ, Nontrivial (D.Cell l ⧸ D.rad l) → Nontrivial (D.Cell m ⧸ D.rad m) →
      Nonempty ((D.Cell l ⧸ D.rad l) ≃ₗ[Aᵐᵒᵖ] D.Cell m ⧸ D.rad m) → l = m) ∧
    ∀ (E : Type*) [AddCommGroup E] [Module Aᵐᵒᵖ E], IsSimpleModule Aᵐᵒᵖ E →
      ∃ l : Λ, Nontrivial (D.Cell l ⧸ D.rad l) ∧ Nonempty (E ≃ₗ[Aᵐᵒᵖ] D.Cell l ⧸ D.rad l) := by
  refine ⟨fun l h => (proposition_2_9_field.{_, _, _, _, 0} D hR l h).1.1,
    fun _ _ h _ ⟨e⟩ => D.corollary_2_11_field hR h e, fun E _ _ hE => ?_⟩
  obtain ⟨l, 𝔪, h𝔪, hne, ⟨e⟩⟩ := D.exists_equiv_head (E := E)
  have h0 : 𝔪 = ⊥ := by
    letI := hR.toField
    exact (Ideal.eq_bot_or_top 𝔪).resolve_right h𝔪.ne_top
  subst h0
  haveI := IsSimpleModule.nontrivial Aᵐᵒᵖ E
  exact ⟨l, e.symm.toEquiv.nontrivial, ⟨e⟩⟩

end CellularBasis

end MathlibExt.CellularAlgebra
