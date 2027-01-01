import MathlibExt.ExactChain
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.LinearAlgebra.Pi
import Mathlib.Data.Set.Finite.List

/-!
# The ring and the chain of a volume form

A form of degree `k` on the letters `X`, over a ring, is a function `ω` on words. Its partials of length
`j` are the span `L ω k j` of the functions `w ↦ ω (p ++ w)` for the words `p` of length `k - j`.

* `FormRing ω k`: the ring on the letters whose laws are the partials of length two.
* `formChain ω k`: the chain of the form, `b ⊗ u ↦ ∑ a, b x_a ⊗ ∂_a u`.
* `formChain_exact_two`, `continuum_two`: for two letters and `ω = u x₀ x₁ + v x₁ x₀` with units `u, v` of
  a commutative ring (`u u' = 1`, `v v' = 1`), the chain is exact and the part of degree `t` has dimension `t + 1`.
-/

set_option autoImplicit false

namespace MathlibExt.RegularRank

open TensorProduct Module Finset

variable {K : Type*} [CommRing K] {X : Type*}

/-- The span of the left partials of length `j` of a form `ω` of degree `k`. -/
def L (ω : List X → K) (k j : ℕ) : Submodule K (List X → K) :=
  Submodule.span K {t | ∃ p : List X, p.length + j = k ∧ t = fun w => ω (p ++ w)}

/-- The partial by one letter. -/
def del (a : X) : (List X → K) →ₗ[K] (List X → K) where
  toFun t := fun w => t (a :: w)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem del_mem {ω : List X → K} {k j : ℕ} (a : X) {t : List X → K} (ht : t ∈ L ω k (j + 1)) :
    del a t ∈ L ω k j := by
  have : L ω k (j + 1) ≤ (L ω k j).comap (del a) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨p, hp, rfl⟩
    refine Submodule.subset_span ⟨p ++ [a], by simp; omega, ?_⟩
    funext w; simp [del]
  exact this ht

theorem L_eq_bot {ω : List X → K} {k j : ℕ} (h : k < j) : L ω k j = ⊥ := by
  unfold L; rw [Submodule.span_eq_bot]; rintro _ ⟨p, hp, _⟩; omega

/-- The partial by a letter, on the partials. -/
def delL (ω : List X → K) (k j : ℕ) (a : X) : L ω k (j + 1) →ₗ[K] L ω k j :=
  (del a).restrict fun _ h => del_mem a h

section Finite

variable [Finite X]

theorem finite_words (n : ℕ) : {p : List X | p.length = n}.Finite := List.finite_length_eq X n

instance (ω : List X → K) (k j : ℕ) : Module.Finite K (L ω k j) := by
  refine Module.Finite.span_of_finite K
    (((finite_words (X := X) (k - j)).image fun p => fun w => ω (p ++ w)).subset ?_)
  rintro _ ⟨p, hp, rfl⟩
  exact ⟨p, by simp; omega, rfl⟩

end Finite

section Ring

variable {A : Type*} [Ring A] [Algebra K A] (x : X → A)

/-- The part of degree `t`: the span of the words of length `t`. -/
def part (K : Type*) [CommRing K] [Algebra K A] (x : X → A) (t : ℕ) : Submodule K A :=
  Submodule.span K {a | ∃ w : List X, w.length = t ∧ a = (w.map x).prod}

theorem mul_letter_mem {t : ℕ} {b : A} (hb : b ∈ part K x t) (a : X) : b * x a ∈ part K x (t + 1) := by
  have : part K x t ≤ (part K x (t + 1)).comap (LinearMap.mulRight K (x a)) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨w, hw, rfl⟩
    exact Submodule.subset_span ⟨w ++ [a], by simp [hw], by simp⟩
  exact this hb

/-- A part times a letter. -/
def mulLetter (t : ℕ) (a : X) : part K x t →ₗ[K] part K x (t + 1) :=
  (LinearMap.mulRight K (x a)).restrict fun _ h => mul_letter_mem x h a

@[simp] theorem coe_mulLetter (t : ℕ) (a : X) (b : part K x t) :
    (mulLetter x t a b : A) = b * x a := rfl

instance [Finite X] (t : ℕ) : Module.Finite K (part K x t) := by
  refine Module.Finite.span_of_finite K
    (((finite_words (X := X) t).image fun w => (w.map x).prod).subset ?_)
  rintro _ ⟨w, hw, rfl⟩
  exact ⟨w, hw, rfl⟩

variable [Fintype X] [DecidableEq X]

/-- A part times a combination of letters. -/
def mulL (t : ℕ) : part K x t ⊗[K] (X → K) →ₗ[K] part K x (t + 1) :=
  TensorProduct.lift
    (∑ a, (LinearMap.proj (R := K) (φ := fun _ : X => K) a).smulRight (mulLetter x t a)).flip

/-- The first letter of a partial, and the rest. -/
noncomputable def splitL (ω : List X → K) (k j : ℕ) :
    L ω k (j + 1) →ₗ[K] (X → K) ⊗[K] L ω k j :=
  ∑ a, (TensorProduct.mk K (X → K) (L ω k j) (Pi.single a 1)) ∘ₗ delL ω k j a

/-- The chain of a form, over any ring with letters `x`. -/
noncomputable def letterChain (ω : List X → K) (k : ℕ) : Chain K (X → K) where
  B := fun t => part K x t
  P := fun j => L ω k j
  mul := mulL x
  split := splitL ω k

/-- The maps of the chain of a form. -/
noncomputable def dL (ω : List X → K) (k t j : ℕ) :
    part K x t ⊗[K] L ω k (j + 1) →ₗ[K] part K x (t + 1) ⊗[K] L ω k j :=
  (mulL x t).rTensor (L ω k j) ∘ₗ
    (TensorProduct.assoc K (part K x t) (X → K) (L ω k j)).symm.toLinearMap ∘ₗ
      (splitL ω k j).lTensor (part K x t)

theorem d_eq (ω : List X → K) (k t j : ℕ) : (letterChain x ω k).d t j = dL x ω k t j := rfl

variable (ω : List X → K) (k : ℕ)

omit [DecidableEq X] in
theorem mulL_tmul (t : ℕ) (b : part K x t) (f : X → K) :
    mulL x t (b ⊗ₜ f) = ∑ a, f a • mulLetter x t a b := by
  simp [mulL, LinearMap.sum_apply]

/-- **The map of the chain**: `b ⊗ u ↦ ∑ a, b x_a ⊗ ∂_a u`. -/
theorem dL_tmul (t j : ℕ) (b : part K x t) (u : L ω k (j + 1)) :
    dL x ω k t j (b ⊗ₜ u) = ∑ a, mulLetter x t a b ⊗ₜ delL ω k j a u := by
  have h : splitL ω k j u = ∑ a, (Pi.single a 1 : X → K) ⊗ₜ delL ω k j a u := by
    simp [splitL, LinearMap.sum_apply]
  have m : ∀ a : X, mulL x t (b ⊗ₜ Pi.single a 1) = mulLetter x t a b := fun a => by
    rw [mulL_tmul, Finset.sum_eq_single a]
    · simp
    · intro c _ hc; simp [hc]
    · simp
  simp only [dL, LinearMap.comp_apply, LinearMap.lTensor_tmul, h, TensorProduct.tmul_sum, map_sum,
    LinearEquiv.coe_coe, TensorProduct.assoc_symm_tmul, LinearMap.rTensor_tmul, m]

end Ring

/-- The laws of a form: its partials of length two vanish. -/
inductive FormRel [Fintype X] (ω : List X → K) (k : ℕ) : FreeAlgebra K X → FreeAlgebra K X → Prop
  | law {r : List X → K} (h : r ∈ L ω k 2) :
      FormRel ω k (∑ a, ∑ b, r [a, b] • (FreeAlgebra.ι K a * FreeAlgebra.ι K b)) 0

/-- **The ring of a volume form**: the letters, with the partials of length two as laws. -/
abbrev FormRing [Fintype X] (ω : List X → K) (k : ℕ) := RingQuot (FormRel ω k)

/-- The letters of the ring. -/
def FormRing.letter [Fintype X] (ω : List X → K) (k : ℕ) (a : X) : FormRing ω k :=
  RingQuot.mkAlgHom K (FormRel ω k) (FreeAlgebra.ι K a)

/-- **The chain of a volume form.** -/
noncomputable def formChain [Fintype X] [DecidableEq X] (ω : List X → K) (k : ℕ) : Chain K (X → K) :=
  letterChain (FormRing.letter ω k) ω k

/-! ## Two letters -/

section Two

/-- The form `u x₀ x₁ + v x₁ x₀`. -/
def pairForm (u v : K) : List (Fin 2) → K := fun w =>
  if w = [0, 1] then u else if w = [1, 0] then v else 0

variable {u v u' v' : K}

local notation "x₀" => FormRing.letter (pairForm u v) 2 0
local notation "x₁" => FormRing.letter (pairForm u v) 2 1

theorem pairForm_mem : pairForm u v ∈ L (pairForm u v) 2 2 :=
  Submodule.subset_span ⟨[], rfl, rfl⟩

theorem L_two : L (pairForm u v) 2 2 = Submodule.span K {pairForm u v} := by
  unfold L; congr 1; ext t; constructor
  · rintro ⟨p, hp, rfl⟩
    obtain rfl : p = [] := List.length_eq_zero_iff.1 (by omega)
    rfl
  · rintro rfl; exact ⟨[], rfl, rfl⟩

theorem law : u • (x₀ * x₁) + v • (x₁ * x₀) = 0 := by
  have h := RingQuot.mkAlgHom_rel K (FormRel.law (pairForm_mem (u := u) (v := v)))
  simpa [Fin.sum_univ_two, pairForm, FormRing.letter] using h

/-- Ordered words `x₁ᵇ x₀ᵃ`. -/
def mono (u v : K) (p : ℕ × ℕ) : FormRing (pairForm u v) 2 :=
  FormRing.letter (pairForm u v) 2 1 ^ p.2 * FormRing.letter (pairForm u v) 2 0 ^ p.1

theorem comm (hu : u * u' = 1) : x₀ * x₁ = (-(v * u')) • (x₁ * x₀) := by
  have h := law (u := u) (v := v)
  have h' := congrArg (u' • ·) h
  simp only [smul_add, smul_smul, smul_zero, mul_comm u' u, hu, one_smul, mul_comm u' v] at h'
  exact (eq_neg_of_add_eq_zero_left h').trans (neg_smul (v * u') _).symm

theorem pow_comm (hu : u * u' = 1) (a : ℕ) : x₀ ^ a * x₁ = (-(v * u')) ^ a • (x₁ * x₀ ^ a) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ, mul_assoc, comm hu, mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc, smul_smul,
      mul_assoc, ← pow_succ' (-(v * u'))]

theorem mono_mul_zero (a b : ℕ) : mono u v (a, b) * x₀ = mono u v (a + 1, b) := by
  simp [mono, mul_assoc, pow_succ]

theorem mono_mul_one (hu : u * u' = 1) (a b : ℕ) :
    mono u v (a, b) * x₁ = (-(v * u')) ^ a • mono u v (a, b + 1) := by
  simp only [mono]
  rw [mul_assoc, pow_comm hu, mul_smul_comm, ← mul_assoc, ← pow_succ]

/-- Right multiplication by `x₀` on ordered words. -/
noncomputable def opZero : Module.End K (ℕ × ℕ →₀ K) :=
  Finsupp.lsum K fun p => Finsupp.lsingle (p.1 + 1, p.2)

/-- Right multiplication by `x₁` on ordered words. -/
noncomputable def opOne (r : K) : Module.End K (ℕ × ℕ →₀ K) :=
  Finsupp.lsum K fun p => r ^ p.1 • Finsupp.lsingle (p.1, p.2 + 1)

@[simp] theorem opZero_single (p : ℕ × ℕ) (c : K) :
    opZero (Finsupp.single p c) = Finsupp.single (p.1 + 1, p.2) c := by simp [opZero]

@[simp] theorem opOne_single (r : K) (p : ℕ × ℕ) (c : K) :
    opOne r (Finsupp.single p c) = Finsupp.single (p.1, p.2 + 1) (r ^ p.1 * c) := by
  simp [opOne]

/-- The ring acts on ordered words from the right. -/
noncomputable def act (hu : u * u' = 1) :
    FormRing (pairForm u v) 2 →ₐ[K] (Module.End K (ℕ × ℕ →₀ K))ᵐᵒᵖ :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K
    ![MulOpposite.op opZero, MulOpposite.op (opOne (-(v * u')))], by
    rintro _ _ ⟨h⟩
    rw [L_two, Submodule.mem_span_singleton] at h
    obtain ⟨c, rfl⟩ := h
    simp only [map_sum, map_smul, map_mul, map_zero, FreeAlgebra.lift_ι_apply, Fin.sum_univ_two]
    apply MulOpposite.unop_injective
    refine Finsupp.lhom_ext fun p a => ?_
    simp [pairForm, Module.End.mul_apply, ← Finsupp.single_add]
    rw [pow_succ]
    linear_combination (-(c * v * (-(v * u')) ^ p.1 * a)) * hu⟩

/-- The coordinates in ordered words. -/
noncomputable def coords (hu : u * u' = 1) : FormRing (pairForm u v) 2 →ₗ[K] (ℕ × ℕ →₀ K) where
  toFun c := (act (v := v) hu c).unop (Finsupp.single (0, 0) 1)
  map_add' _ _ := by simp
  map_smul' _ _ := by simp

theorem act_zero (hu : u * u' = 1) : act (v := v) hu x₀ = MulOpposite.op opZero := by
  simp [act, FormRing.letter]

theorem act_one (hu : u * u' = 1) : act (v := v) hu x₁ = MulOpposite.op (opOne (-(v * u'))) := by
  simp [act, FormRing.letter]

theorem coords_mul_zero (hu : u * u' = 1) (c : FormRing (pairForm u v) 2) :
    coords hu (c * x₀) = opZero (coords hu c) := by
  simp [coords, act_zero]

theorem coords_mul_one (hu : u * u' = 1) (c : FormRing (pairForm u v) 2) :
    coords hu (c * x₁) = opOne (-(v * u')) (coords hu c) := by
  simp [coords, act_one]

/-- An element from its coordinates. -/
noncomputable def ofCoords (u v : K) : (ℕ × ℕ →₀ K) →ₗ[K] FormRing (pairForm u v) 2 :=
  Finsupp.linearCombination K (mono u v)

theorem ofCoords_opZero (m : ℕ × ℕ →₀ K) :
    ofCoords u v (opZero m) = ofCoords u v m * x₀ := by
  have : (ofCoords u v) ∘ₗ opZero = LinearMap.mulRight K x₀ ∘ₗ ofCoords u v :=
    Finsupp.lhom_ext fun p a => by simp [ofCoords, ← mono_mul_zero]
  exact LinearMap.congr_fun this m

theorem ofCoords_opOne (hu : u * u' = 1) (m : ℕ × ℕ →₀ K) :
    ofCoords u v (opOne (-(v * u')) m) = ofCoords u v m * x₁ := by
  have : (ofCoords u v) ∘ₗ opOne (-(v * u')) = LinearMap.mulRight K x₁ ∘ₗ ofCoords u v :=
    Finsupp.lhom_ext fun p a => by
      simp only [ofCoords, LinearMap.comp_apply, opOne_single, Finsupp.linearCombination_single,
        LinearMap.mulRight_apply, smul_mul_assoc, mono_mul_one hu, smul_smul]
      rw [mul_comm]
  exact LinearMap.congr_fun this m

theorem ofCoords_coords_word (hu : u * u' = 1) (w : List (Fin 2)) :
    ofCoords u v (coords hu (w.map (FormRing.letter (pairForm u v) 2)).prod)
      = (w.map (FormRing.letter (pairForm u v) 2)).prod := by
  induction w using List.reverseRecOn with
  | nil => simp [coords, ofCoords, mono]
  | append_singleton w a ih =>
    rw [List.map_append, List.prod_append, List.map_singleton, List.prod_singleton]
    fin_cases a
    · exact (congrArg _ (coords_mul_zero hu _)).trans ((ofCoords_opZero _).trans (by rw [ih]; rfl))
    · exact (congrArg _ (coords_mul_one hu _)).trans ((ofCoords_opOne hu _).trans (by rw [ih]; rfl))

theorem ofCoords_coords (hu : u * u' = 1) {t : ℕ} {c : FormRing (pairForm u v) 2}
    (hc : c ∈ part K (FormRing.letter (pairForm u v) 2) t) : ofCoords u v (coords hu c) = c := by
  have : part K (FormRing.letter (pairForm u v) 2) t
      ≤ LinearMap.eqLocus ((ofCoords u v) ∘ₗ coords hu) LinearMap.id := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨w, -, rfl⟩
    exact ofCoords_coords_word hu w
  exact this hc

theorem opZero_injective : Function.Injective (opZero (K := K)) := by
  have e : (opZero (K := K) : (ℕ × ℕ →₀ K) → _) = Finsupp.mapDomain fun p : ℕ × ℕ => (p.1 + 1, p.2) := by
    funext m; simp only [opZero, Finsupp.mapDomain, Finsupp.lsum_apply]; rfl
  rw [e]
  exact Finsupp.mapDomain_injective fun p p' h => by
    simp only [Prod.mk.injEq, Nat.add_right_cancel_iff] at h; exact Prod.ext h.1 h.2

/-- **The letter `x₀` is not a zero divisor.** -/
theorem eq_zero_of_mul (hu : u * u' = 1) {t : ℕ} {c : FormRing (pairForm u v) 2}
    (hc : c ∈ part K (FormRing.letter (pairForm u v) 2) t) (h : c * x₀ = 0) : c = 0 := by
  have h1 := coords_mul_zero hu c
  rw [h, map_zero] at h1
  rw [← ofCoords_coords hu hc, opZero_injective (h1.symm.trans (map_zero _).symm), map_zero]

theorem mono_mem (a b : ℕ) : mono u v (a, b) ∈ part K (FormRing.letter (pairForm u v) 2) (a + b) :=
  Submodule.subset_span ⟨List.replicate b 1 ++ List.replicate a 0, by simp [add_comm], by simp [mono]⟩

theorem coords_mono (hu : u * u' = 1) (a b : ℕ) :
    coords hu (mono u v (a, b)) = Finsupp.single (a, b) 1 := by
  induction a with
  | zero =>
    induction b with
    | zero => simp [coords, mono]
    | succ b ih =>
      have := mono_mul_one (v := v) hu 0 b
      rw [pow_zero, one_smul] at this
      rw [← this, coords_mul_one, ih]; simp
  | succ a ih => rw [← mono_mul_zero, coords_mul_zero, ih]; simp

theorem part_eq_span (hu : u * u' = 1) (t : ℕ) : part K (FormRing.letter (pairForm u v) 2) t
    = Submodule.span K (Set.range fun i : Fin (t + 1) => mono u v (i, t - i)) := by
  apply le_antisymm
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨w, hw, rfl⟩
    induction w using List.reverseRecOn generalizing t with
    | nil =>
      obtain rfl : t = 0 := by simpa using hw.symm
      exact Submodule.subset_span ⟨0, by simp [mono]⟩
    | append_singleton w a ih =>
      obtain ⟨t, rfl⟩ : ∃ s, t = s + 1 := ⟨w.length, by simpa using hw.symm⟩
      have h := ih t (by simpa using hw)
      rw [List.map_append, List.prod_append, List.map_singleton, List.prod_singleton]
      suffices H : Submodule.span K (Set.range fun i : Fin (t + 1) => mono u v (i, t - i)) ≤
          (Submodule.span K (Set.range fun i : Fin (t + 1 + 1) => mono u v (i, t + 1 - i))).comap
            (LinearMap.mulRight K (FormRing.letter (pairForm u v) 2 a)) from H h
      refine Submodule.span_le.2 ?_
      rintro _ ⟨i, rfl⟩
      have hi := i.2
      fin_cases a
      · refine Submodule.subset_span ⟨⟨i + 1, by omega⟩, ?_⟩
        have := mono_mul_zero (u := u) (v := v) i (t - i)
        simpa using this.symm
      · have := mono_mul_one (v := v) hu i (t - i)
        change mono u v ((i : ℕ), t - i) * x₁ ∈ Submodule.span K _
        rw [this]
        refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨i, by omega⟩, ?_⟩)
        have e : t + 1 - (i : ℕ) = t - i + 1 := by omega
        simp [e]
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨i, rfl⟩
    have := mono_mem (u := u) (v := v) i (t - i)
    rwa [Nat.add_sub_cancel' (by omega : (i : ℕ) ≤ t)] at this

/-- **The part of degree `t` has dimension `t + 1`.** -/
theorem finrank_part_two [Nontrivial K] (hu : u * u' = 1) (t : ℕ) :
    finrank K (part K (FormRing.letter (pairForm u v) 2) t) = t + 1 := by
  have li : LinearIndependent K fun i : Fin (t + 1) => mono u v ((i : ℕ), t - i) := by
    refine LinearIndependent.of_comp (coords hu) ?_
    have e : (coords hu ∘ fun i : Fin (t + 1) => mono u v ((i : ℕ), t - i))
        = (fun p : ℕ × ℕ => Finsupp.single p (1 : K)) ∘ fun i : Fin (t + 1) => ((i : ℕ), t - (i : ℕ)) :=
      funext fun i => coords_mono hu _ _
    rw [e]
    exact (Finsupp.linearIndependent_single_one K (ℕ × ℕ)).comp _ fun i j h =>
      Fin.ext (congrArg Prod.fst h)
  rw [part_eq_span hu, finrank_span_eq_card li, Fintype.card_fin]

/-- The function that is `1` on the word `w₀` and zero on every other word. -/
def delta (w₀ : List (Fin 2)) : List (Fin 2) → K := fun w => if w = w₀ then 1 else 0

theorem del_zero_pairForm : del 0 (pairForm u v) = u • delta [1] := by
  funext w; simp [del, pairForm, delta]

theorem del_one_pairForm : del 1 (pairForm u v) = v • delta [0] := by
  funext w; simp [del, pairForm, delta]

theorem del_delta (a b : Fin 2) : del a (delta (K := K) [b]) = if a = b then delta [] else 0 := by
  funext w; by_cases h : a = b <;> simp [del, delta, h]

theorem L_one (hu : u * u' = 1) (hv : v * v' = 1) :
    L (pairForm u v) 2 1 = Submodule.span K (Set.range ![delta [0], delta [1]]) := by
  apply le_antisymm
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨a, rfl⟩ := List.length_eq_one_iff.1 (by omega : p.length = 1)
    fin_cases a
    · change del 0 (pairForm u v) ∈ Submodule.span K _
      rw [del_zero_pairForm]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩)
    · change del 1 (pairForm u v) ∈ Submodule.span K _
      rw [del_one_pairForm]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩)
  · refine Submodule.span_le.2 ?_
    have h0 := del_mem 0 (pairForm_mem (u := u) (v := v))
    have h1 := del_mem 1 (pairForm_mem (u := u) (v := v))
    rw [del_zero_pairForm] at h0
    rw [del_one_pairForm] at h1
    rintro _ ⟨i, rfl⟩
    fin_cases i
    · simpa [smul_smul, mul_comm v' v, hv] using Submodule.smul_mem _ v' h1
    · simpa [smul_smul, mul_comm u' u, hu] using Submodule.smul_mem _ u' h0

theorem L_zero (hu : u * u' = 1) : L (pairForm u v) 2 0 = Submodule.span K {delta []} := by
  apply le_antisymm
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨p, hp, rfl⟩
    rw [SetLike.mem_coe, Submodule.mem_span_singleton]
    refine ⟨pairForm u v p, ?_⟩
    funext w
    rcases w with _ | ⟨a, w⟩
    · simp [delta]
    · have : (p ++ a :: w).length ≠ 2 := by simp; omega
      have h : ∀ q : List (Fin 2), q.length ≠ 2 → pairForm u v q = 0 := fun q hq => by
        unfold pairForm
        rw [ite_eq_right (by rintro rfl; exact hq rfl), ite_eq_right (by rintro rfl; exact hq rfl)]
      simp [delta, h _ this]
  · rw [Submodule.span_singleton_le_iff_mem]
    have h : u • delta (K := K) [] ∈ L (pairForm u v) 2 0 :=
      Submodule.subset_span ⟨[0, 1], rfl, by funext w; simp [delta, pairForm]⟩
    simpa [smul_smul, mul_comm u' u, hu] using Submodule.smul_mem _ u' h

theorem finrank_L_zero [Nontrivial K] (hu : u * u' = 1) : finrank K (L (pairForm u v) 2 0) = 1 := by
  have li : LinearIndependent K ![delta (K := K) []] :=
    LinearIndependent.of_subsingleton' 0 fun c h => by simpa [delta] using congrFun h []
  rw [L_zero hu, ← Matrix.range_cons_empty (delta (K := K) []) ![], finrank_span_eq_card li, Fintype.card_fin]

/-- The constant partial. -/
def one' (hu : u * u' = 1) : L (pairForm u v) 2 0 :=
  ⟨delta [], by rw [L_zero hu]; exact Submodule.mem_span_singleton_self _⟩

/-- The letters among the partials. -/
def letter' (hu : u * u' = 1) (hv : v * v' = 1) (a : Fin 2) : L (pairForm u v) 2 (0 + 1) :=
  ⟨delta [a], by
    rw [L_one hu hv]
    exact Submodule.subset_span ⟨a, by fin_cases a <;> rfl⟩⟩

theorem delL_letter (hu : u * u' = 1) (hv : v * v' = 1) (a b : Fin 2) :
    delL (pairForm u v) 2 0 a (letter' hu hv b) = if a = b then one' hu else 0 := by
  apply Subtype.ext
  have := del_delta (K := K) a b
  split_ifs with h <;> simpa [h, one', letter', delL] using this

/-- The form itself, among the partials. -/
def top' (u v : K) : L (pairForm u v) 2 (0 + 1 + 1) := ⟨pairForm u v, pairForm_mem⟩

theorem delL_top_zero (hu : u * u' = 1) (hv : v * v' = 1) :
    delL (pairForm u v) 2 (0 + 1) 0 (top' u v) = u • letter' hu hv 1 :=
  Subtype.ext del_zero_pairForm

theorem delL_top_one (hu : u * u' = 1) (hv : v * v' = 1) :
    delL (pairForm u v) 2 (0 + 1) 1 (top' u v) = v • letter' hu hv 0 :=
  Subtype.ext (del_one_pairForm (u := u))

theorem eq_smul_one' (hu : u * u' = 1) (y : L (pairForm u v) 2 0) : ∃ c : K, y = c • one' hu := by
  obtain ⟨y, hy⟩ := y
  have h := hy
  rw [L_zero hu, Submodule.mem_span_singleton] at h
  obtain ⟨c, rfl⟩ := h
  exact ⟨c, rfl⟩

theorem eq_smul_top' (y : L (pairForm u v) 2 (0 + 1 + 1)) : ∃ c : K, y = c • top' u v := by
  obtain ⟨y, hy⟩ := y
  have h := hy
  rw [show 0 + 1 + 1 = 2 from rfl, L_two, Submodule.mem_span_singleton] at h
  obtain ⟨c, rfl⟩ := h
  exact ⟨c, rfl⟩

theorem eq_smul_letter' (hu : u * u' = 1) (hv : v * v' = 1) (y : L (pairForm u v) 2 (0 + 1)) :
    ∃ c c' : K, y = c • letter' hu hv 0 + c' • letter' hu hv 1 := by
  obtain ⟨y, hy⟩ := y
  have h := hy
  rw [show 0 + 1 = 1 from rfl, L_one hu hv, Submodule.mem_span_range_iff_exists_fun] at h
  obtain ⟨c, rfl⟩ := h
  exact ⟨c 0, c 1, Subtype.ext (by simp [Fin.sum_univ_two, letter'])⟩

local notation "Lt" => FormRing.letter (pairForm u v) 2

theorem split_letter (hu : u * u' = 1) (hv : v * v' = 1) (a : Fin 2) :
    splitL (pairForm u v) 2 0 (letter' hu hv a) = (Pi.single a 1 : Fin 2 → K) ⊗ₜ one' hu := by
  simp only [splitL, LinearMap.sum_apply, LinearMap.comp_apply, delL_letter, TensorProduct.mk_apply]
  rw [Finset.sum_eq_single a]
  · simp
  · intro c _ hc; simp [hc]
  · simp

theorem split_top (hu : u * u' = 1) (hv : v * v' = 1) : splitL (pairForm u v) 2 (0 + 1) (top' u v)
    = u • (Pi.single 0 1 : Fin 2 → K) ⊗ₜ letter' hu hv 1
      + v • (Pi.single 1 1 : Fin 2 → K) ⊗ₜ letter' hu hv 0 := by
  simp [splitL, LinearMap.sum_apply, delL_top_zero hu hv, delL_top_one hu hv, TensorProduct.tmul_smul]

theorem mulL_letter (t : ℕ) (m : part K Lt t) (a : Fin 2) :
    mulL Lt t (m ⊗ₜ Pi.single a 1) = mulLetter Lt t a m := by
  rw [mulL_tmul, Finset.sum_eq_single a]
  · simp
  · intro c _ hc; simp [hc]
  · simp

theorem generated_two (t : ℕ) : ∀ m ∈ part K Lt (t + 1), ∃ m₀ m₁ : part K Lt t,
    m = (m₀ : FormRing (pairForm u v) 2) * Lt 0 + (m₁ : FormRing (pairForm u v) 2) * Lt 1 := by
  intro m hm
  induction hm using Submodule.span_induction with
  | mem m h =>
    obtain ⟨w, hw, rfl⟩ := h
    obtain ⟨w', a, rfl⟩ := (List.eq_nil_or_concat w).resolve_left (by rintro rfl; simp at hw)
    let m' : part K Lt t := ⟨(w'.map Lt).prod, Submodule.subset_span ⟨w', by simpa using hw, rfl⟩⟩
    fin_cases a
    · exact ⟨m', 0, by simp [m']⟩
    · exact ⟨0, m', by simp [m']⟩
  | zero => exact ⟨0, 0, by simp⟩
  | add m m' _ _ h h' =>
    obtain ⟨a, b, rfl⟩ := h; obtain ⟨a', b', rfl⟩ := h'
    exact ⟨a + a', b + b', by simp [add_mul]; abel⟩
  | smul c m _ h =>
    obtain ⟨a, b, rfl⟩ := h
    exact ⟨c • a, c • b, by simp [smul_add]⟩

/-- An element `m'` with `m x₀ + m' x₁ = 0` has no coordinate at `x₁ᵇ`. -/
theorem coords_eq_zero (hu : u * u' = 1) {c c' : FormRing (pairForm u v) 2} (h : c * x₀ + c' * x₁ = 0) (n : ℕ) :
    coords hu c' (0, n) = 0 := by
  have h1 := congrArg (coords hu) h
  rw [map_add, map_zero, coords_mul_zero, coords_mul_one] at h1
  have z : ∀ m : ℕ × ℕ →₀ K, opZero m (0, n + 1) = 0 := fun m => by
    have : (Finsupp.lapply (0, n + 1)) ∘ₗ opZero (K := K) = 0 := Finsupp.lhom_ext fun p a => by simp
    exact LinearMap.congr_fun this m
  have o : ∀ m : ℕ × ℕ →₀ K, opOne (-(v * u')) m (0, n + 1) = m (0, n) := fun m => by
    have : (Finsupp.lapply (0, n + 1)) ∘ₗ opOne (-(v * u')) = Finsupp.lapply (R := K) (M := K) ((0, n) : ℕ × ℕ) :=
      Finsupp.lhom_ext fun p a => by
        obtain ⟨i, j⟩ := p
        rcases i with _ | i <;> simp [Finsupp.single_apply]
    exact LinearMap.congr_fun this m
  have h2 := DFunLike.congr_fun h1 (0, n + 1)
  rwa [Finsupp.add_apply, z, o, zero_add] at h2

/-- An element of the part of degree `t` in ordered words. -/
theorem exists_sum (hu : u * u' = 1) {t : ℕ} {c : FormRing (pairForm u v) 2} (hc : c ∈ part K Lt t) :
    ∃ r : Fin (t + 1) → K, ∑ i, r i • mono u v ((i : ℕ), t - i) = c := by
  rw [part_eq_span hu, Submodule.mem_span_range_iff_exists_fun] at hc
  exact hc

theorem coords_sum (hu : u * u' = 1) {t : ℕ} (r : Fin (t + 1) → K) :
    coords hu (∑ i, r i • mono u v ((i : ℕ), t - i)) (0, t) = r 0 := by
  simp only [map_sum, map_smul, coords_mono hu, Finsupp.finsetSum_apply, Finsupp.smul_apply]
  rw [Finset.sum_eq_single 0]
  · simp
  · intro i _ hi
    rw [Finsupp.single_eq_of_ne]
    · simp
    · intro h; exact hi (Fin.ext (by simpa using (congrArg Prod.fst h).symm))
  · simp

/-- **Division by `x₀`**: if `m x₀ + m' x₁ = 0`, then `m'` is a multiple of `x₀`. -/
theorem exists_div (hu : u * u' = 1) {t : ℕ} {c c' : FormRing (pairForm u v) 2} (hc : c' ∈ part K Lt (t + 1))
    (h : c * x₀ + c' * x₁ = 0) : ∃ n ∈ part K Lt t, c' = n * x₀ := by
  obtain ⟨r, rfl⟩ := exists_sum hu hc
  have h0 := coords_eq_zero hu h (t + 1)
  rw [coords_sum hu] at h0
  refine ⟨∑ i : Fin (t + 1), r i.succ • mono u v ((i : ℕ), t - i), Submodule.sum_mem _ fun i _ =>
    Submodule.smul_mem _ _ ?_, ?_⟩
  · have := mono_mem (u := u) (v := v) i (t - i)
    rwa [Nat.add_sub_cancel' (by omega : (i : ℕ) ≤ t)] at this
  · rw [Fin.sum_univ_succ, h0, zero_smul, zero_add, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_mul_assoc, mono_mul_zero]
    simp

theorem eq_zero_of_degree_zero (hu : u * u' = 1) {c c' : FormRing (pairForm u v) 2} (hc : c' ∈ part K Lt 0)
    (h : c * x₀ + c' * x₁ = 0) : c' = 0 := by
  obtain ⟨r, rfl⟩ := exists_sum hu hc
  have h0 := coords_eq_zero hu h 0
  rw [coords_sum hu] at h0
  simp [h0]

/-- **The chain of a form in two letters is exact**, over any ring in which the two coefficients are units. -/
theorem formChain_exact_two [Nontrivial K] (hu : u * u' = 1) (hv : v * v' = 1) :
    (formChain (pairForm u v) 2).Exact 2 := by
  have sum : ∀ t (m m' : part K Lt t), mulL Lt t (m ⊗ₜ Pi.single 0 1) + mulL Lt t (m' ⊗ₜ Pi.single 1 1) = 0 →
      (m : FormRing (pairForm u v) 2) * x₀ + (m' : FormRing (pairForm u v) 2) * x₁ = 0 := fun t m m' h => by
    rw [mulL_letter, mulL_letter] at h
    exact congrArg Subtype.val h
  refine Chain.exact_two (formChain (pairForm u v) 2) (a := u) (a' := u') (c := v) hu (Pi.single 0 1) (Pi.single 1 1)
    (one' hu) (letter' hu hv 0) (letter' hu hv 1) (top' u v) (eq_smul_one' hu) (eq_smul_letter' hu hv) eq_smul_top'
    (finrank_part_two hu 0) (finrank_L_zero hu) (fun j hj => ?_)
    ((LinearMap.proj (R := K) (φ := fun _ : List (Fin 2) => K) []).comp (Submodule.subtype _))
    (by change delta (K := K) [] [] = 1; simp [delta])
    ((LinearMap.proj (R := K) (φ := fun _ : List (Fin 2) => K) [1]).comp
      (Submodule.subtype _)) (by change delta (K := K) [0] [1] = 0; simp [delta])
    (by change delta (K := K) [1] [1] = 1; simp [delta])
    (split_letter hu hv 0) (split_letter hu hv 1) (split_top hu hv)
    (fun t m => ?_) (fun t (m : part K Lt t) h => ?_)
    (fun (m m' : part K Lt 0) h => Subtype.ext (eq_zero_of_degree_zero hu m'.2 (sum 0 m m' h)))
    (fun t (m m' : part K Lt (t + 1)) h => ?_) (fun t (m : part K Lt t) => ?_)
  · change Subsingleton (L (pairForm u v) 2 j)
    rw [L_eq_bot hj]; infer_instance
  · obtain ⟨m₀, m₁, h⟩ := generated_two t m.1 m.2
    refine ⟨m₀, m₁, ?_⟩
    change m = mulL Lt t (m₀ ⊗ₜ Pi.single 0 1) + mulL Lt t (m₁ ⊗ₜ Pi.single 1 1)
    rw [mulL_letter, mulL_letter]
    exact Subtype.ext h
  · change mulL Lt t (m ⊗ₜ Pi.single 0 1) = 0 at h
    rw [mulL_letter] at h
    exact Subtype.ext (eq_zero_of_mul hu m.2 (congrArg Subtype.val h))
  · obtain ⟨n, hn, e⟩ := exists_div hu m'.2 (sum (t + 1) m m' h)
    refine ⟨⟨n, hn⟩, ?_⟩
    change m' = mulL Lt t (_ ⊗ₜ Pi.single 0 1)
    rw [mulL_letter]
    exact Subtype.ext e
  · change u • mulL Lt (t + 1) (mulL Lt t (m ⊗ₜ Pi.single 0 1) ⊗ₜ Pi.single 1 1)
      + v • mulL Lt (t + 1) (mulL Lt t (m ⊗ₜ Pi.single 1 1) ⊗ₜ Pi.single 0 1) = 0
    rw [mulL_letter, mulL_letter, mulL_letter, mulL_letter]
    apply Subtype.ext
    have h := congrArg (fun z => (m : FormRing (pairForm u v) 2) * z) (law (u := u) (v := v))
    simpa [mul_add, mul_assoc] using h

/-- **The ring of a form in two letters satisfies the continuum axiom.** -/
theorem continuum_two [Nontrivial K] (hu : u * u' = 1) : (formChain (pairForm u v) 2).Continuum :=
  ⟨1, 1, fun t => by
    change finrank K (part K (FormRing.letter (pairForm u v) 2) t) ≤ _
    rw [finrank_part_two hu]; simp⟩

end Two

end MathlibExt.RegularRank
