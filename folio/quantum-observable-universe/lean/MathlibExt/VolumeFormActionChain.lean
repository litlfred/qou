import MathlibExt.VolumeFormAction
import MathlibExt.VolumeFormChain
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# The exact chain of a volume form gives the laws of its action

`MathlibExt.VolumeFormAction` uses the lowest-degree part of exactness, `ExactAt`, on functions on
words. Here it is derived from the exact chain of the form, `formChain`, over any commutative ring over
which the part of degree two of the ring of the form has a basis, for example over any field.

* `mem_L_two_of_law`: a quadratic form that vanishes in the ring of `ω` is a law of `ω`.
* `exactAt_of_exact`: an exact chain gives `ExactAt` at every length.
* `ne_zero_of_exact`: a form with an exact chain is not zero.
-/

set_option autoImplicit false

namespace MathlibExt.VolumeFormAction

open TensorProduct Module Finset
open MathlibExt.RegularRank (Chain formChain part mulLetter delL del dL dL_tmul letterChain)

variable {X : Type*}

/-- A partial from the left. -/
theorem win_left {R : Type*} (t : List X → R) (p : List X) : win t p [] = fun w => t (p ++ w) := by
  funext w; simp [win]

/-! ## Values of a tensor -/

section Value
variable {R : Type*} [CommRing R] {A : Type*} [AddCommGroup A] [Module R A]

/-- The value at the word `s` of a tensor with functions on words as its second factor. -/
noncomputable def val (N : Submodule R (List X → R)) (s : List X) : A ⊗[R] N →ₗ[R] A :=
  TensorProduct.lift ((LinearMap.lsmul R A).flip.compl₂ (LinearMap.proj s ∘ₗ N.subtype))

@[simp] theorem val_tmul (N : Submodule R (List X → R)) (s : List X) (b : A) (u : N) :
    val N s (b ⊗ₜ u) = (u : List X → R) s • b := by
  simp [val]

/-- A tensor with all values zero is zero, if the first factor has a basis. -/
theorem eq_zero_of_val {ι : Type*} [DecidableEq ι] (e : Basis ι R A)
    (N : Submodule R (List X → R)) (z : A ⊗[R] N) (h : ∀ s, val N s z = 0) : z = 0 := by
  have key : ∀ (z : A ⊗[R] N) (s : List X) i,
      ((TensorProduct.equivFinsuppOfBasisLeft e z) i : List X → R) s = e.repr (val N s z) i := by
    intro z s i
    induction z using TensorProduct.inductionOn with
    | tmul b u => simp [mul_comm]
    | add y y' hy hy' => simp [hy, hy']
  refine (TensorProduct.equivFinsuppOfBasisLeft e).map_eq_zero_iff.1 ?_
  ext i s
  simp [key, h]

end Value

variable {K : Type*} [CommRing K]

/-- The two spans of left partials are the same. -/
theorem L_eq (ω : List X → K) (k j : ℕ) : L ω k j = RegularRank.L ω k j := by
  simp only [L, RegularRank.L, win_left]

theorem L_deg {ω : List X → K} {k j : ℕ} (hd : Deg k ω) {t : List X → K} (ht : t ∈ L ω k j) :
    Deg j t := by
  intro w hw
  have : L ω k j ≤ LinearMap.ker (LinearMap.proj (R := K) (φ := fun _ : List X => K) w) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨p, h, rfl⟩
    exact hd.win p [] (by simpa using h) w hw
  exact this ht

/-! ## The ring in degrees one and two -/

section Rep
variable [DecidableEq X]

/-- The letter `a` followed by a combination of letters, as a function on words. -/
def pre (a : X) : (X → K) →ₗ[K] (List X → K) where
  toFun v := fun
    | [c, b] => if c = a then v b else 0
    | _ => 0
  map_add' v v' := by
    funext w; rcases w with _ | ⟨c, _ | ⟨b, _ | ⟨_, _⟩⟩⟩ <;> simp
    split <;> simp
  map_smul' r v := by
    funext w; rcases w with _ | ⟨c, _ | ⟨b, _ | ⟨_, _⟩⟩⟩ <;> simp

/-- The ring of the form, cut off after degree two. -/
abbrev Cut (ω : List X → K) (k : ℕ) := K × (X → K) × ((List X → K) ⧸ RegularRank.L ω k 2)

/-- Multiplication by a letter on the left. -/
def cutLetter (ω : List X → K) (k : ℕ) (a : X) : Module.End K (Cut ω k) :=
  LinearMap.prod 0 (LinearMap.prod ((LinearMap.fst K K _).smulRight (Pi.single a 1))
    ((Submodule.mkQ _ ∘ₗ pre a) ∘ₗ LinearMap.fst K _ _ ∘ₗ LinearMap.snd K K _))

theorem cutLetter_apply (ω : List X → K) (k : ℕ) (a : X) (z : Cut ω k) :
    cutLetter ω k a z = (0, z.1 • Pi.single a 1, Submodule.mkQ _ (pre a z.2.1)) := rfl

variable [Fintype X]

theorem sum_pre {r : List X → K} (hr : Deg 2 r) :
    ∑ a, ∑ b, r [a, b] • pre a (Pi.single b (1 : K)) = r := by
  funext w
  rcases w with _ | ⟨c, _ | ⟨b, _ | ⟨d, w⟩⟩⟩
  · simp [pre, hr [] (by simp)]
  · simp [pre, hr [c] (by simp)]
  · simp [pre, Finset.sum_apply, Pi.single_apply, Finset.sum_ite_eq]
  · simp [pre, hr (c :: b :: d :: w) (by simp)]

theorem cut_quadratic (ω : List X → K) (k : ℕ) {r : List X → K} (hr : Deg 2 r) (z : Cut ω k) :
    (∑ a, ∑ b, r [a, b] • (cutLetter ω k a * cutLetter ω k b)) z
      = (0, 0, z.1 • Submodule.mkQ _ r) := by
  have h : ∀ a b, (r [a, b] • (cutLetter ω k a * cutLetter ω k b)) z
      = LinearMap.inr K K _ (LinearMap.inr K (X → K) _
          (z.1 • Submodule.mkQ (RegularRank.L ω k 2) (r [a, b] • pre a (Pi.single b (1 : K))))) := by
    intro a b
    simp [Module.End.mul_apply, cutLetter_apply, smul_comm z.1]
  simp only [LinearMap.sum_apply, h, ← map_sum, ← Finset.smul_sum, sum_pre hr]
  simp

/-- The ring of the form acts on its part of degree at most two. -/
noncomputable def cut {ω : List X → K} {k : ℕ} (hd : Deg k ω) :
    RegularRank.FormRing ω k →ₐ[K] Module.End K (Cut ω k) :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (cutLetter ω k), by
    rintro _ _ ⟨h⟩
    simp only [map_sum, map_smul, map_mul, map_zero, FreeAlgebra.lift_ι_apply]
    refine LinearMap.ext fun z => ?_
    rw [cut_quadratic ω k (L_deg hd (by rwa [L_eq]))]
    simp [(Submodule.Quotient.mk_eq_zero _).2 h]⟩

theorem cut_letter {ω : List X → K} {k : ℕ} (hd : Deg k ω) (a : X) :
    cut hd (RegularRank.FormRing.letter ω k a) = cutLetter ω k a := by
  simp [cut, RegularRank.FormRing.letter]

/-- **The ring has no further laws in degree two.** -/
theorem mem_L_two_of_law {ω : List X → K} {k : ℕ} (hd : Deg k ω) {r : List X → K} (hr : Deg 2 r)
    (h : ∑ a, ∑ b, r [a, b] •
      (RegularRank.FormRing.letter ω k a * RegularRank.FormRing.letter ω k b) = 0) :
    r ∈ L ω k 2 := by
  have e := congrArg (fun φ => cut hd φ (1, 0, 0)) h
  simp only [map_sum, map_smul, map_mul, cut_letter, map_zero] at e
  rw [cut_quadratic ω k hr] at e
  rw [L_eq]
  simpa using e

omit [DecidableEq X] in
theorem law_of_mem {ω : List X → K} {k : ℕ} {r : List X → K} (h : r ∈ L ω k 2) :
    ∑ a, ∑ b, r [a, b] •
      (RegularRank.FormRing.letter ω k a * RegularRank.FormRing.letter ω k b) = 0 := by
  rw [L_eq] at h
  simpa [RegularRank.FormRing.letter] using RingQuot.mkAlgHom_rel K (RegularRank.FormRel.law h)

/-- The coefficient of a letter. -/
noncomputable def coeff {ω : List X → K} {k : ℕ} (hd : Deg k ω) (c : X) :
    RegularRank.FormRing ω k →ₗ[K] K where
  toFun b := (cut hd b (1, 0, 0)).2.1 c
  map_add' _ _ := by simp
  map_smul' _ _ := by simp

theorem coeff_letter {ω : List X → K} {k : ℕ} (hd : Deg k ω) (c a : X) :
    coeff hd c (RegularRank.FormRing.letter ω k a) = if c = a then 1 else 0 := by
  simp [coeff, cut_letter, cutLetter_apply, Pi.single_apply]

end Rep

/-! ## The bridge -/

/-- A tensor over a part of a ring is zero if its values are, if that part has a basis. -/
theorem part_eq_zero {ι : Type*} [DecidableEq ι] {A : Type*} [Ring A] [Algebra K A] (x : X → A)
    (t : ℕ) (e : Basis ι K (part K x t)) {N : Submodule K (List X → K)} (z : part K x t ⊗[K] N)
    (h : ∀ s, val N s z = 0) : z = 0 :=
  eq_zero_of_val e N z h

section Bridge
variable [Fintype X] [DecidableEq X] {ω : List X → K} {k : ℕ}

/-- The letters as elements of the part of degree one. -/
noncomputable def one : part K (RegularRank.FormRing.letter ω k) 0 :=
  ⟨1, Submodule.subset_span ⟨[], rfl, by simp⟩⟩

omit [DecidableEq X] in
theorem exists_one_tmul {N : Type*} [AddCommGroup N] [Module K N]
    (z : part K (RegularRank.FormRing.letter ω k) 0 ⊗[K] N) : ∃ u : N, z = one ⊗ₜ u := by
  have h : ∀ b : part K (RegularRank.FormRing.letter ω k) 0, ∃ c : K, b = c • one := by
    rintro ⟨b, hb⟩
    have : part K (RegularRank.FormRing.letter ω k) 0 ≤ Submodule.span K {1} := by
      refine Submodule.span_mono ?_
      rintro _ ⟨w, hw, rfl⟩
      obtain rfl := List.length_eq_zero_iff.1 hw
      simp
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 (this hb)
    exact ⟨c, rfl⟩
  induction z using TensorProduct.inductionOn with
  | tmul b u => obtain ⟨c, rfl⟩ := h b; exact ⟨c • u, by rw [TensorProduct.smul_tmul]⟩
  | add y y' hy hy' =>
    obtain ⟨u, rfl⟩ := hy; obtain ⟨u', rfl⟩ := hy'
    exact ⟨u + u', by rw [TensorProduct.tmul_add]⟩

/-- `∑ a, x_a ⊗ u_a`. -/
noncomputable def fan {N : Type*} [AddCommGroup N] [Module K N] (u : X → N) :
    part K (RegularRank.FormRing.letter ω k) 1 ⊗[K] N :=
  ∑ a, mulLetter (RegularRank.FormRing.letter ω k) 0 a one ⊗ₜ u a

theorem dL_one (j : ℕ) (u : RegularRank.L ω k (j + 1)) :
    dL (RegularRank.FormRing.letter ω k) ω k 0 j (one ⊗ₜ u) = fan fun a => delL ω k j a u :=
  dL_tmul _ _ _ _ _ _ _

/-- The letters are independent. -/
theorem fan_injective (hd : Deg k ω) {N : Type*} [AddCommGroup N] [Module K N] {u v : X → N}
    (h : (fan u : part K (RegularRank.FormRing.letter ω k) 1 ⊗[K] N) = fan v) : u = v := by
  funext c
  have := congrArg (TensorProduct.lid K N ∘
    ((coeff hd c ∘ₗ Submodule.subtype _).rTensor N)) h
  simpa [fan, one, coeff_letter] using this

/-- The value of `∑ a b, x_a x_b ⊗ ∂_b u_a` at the word `s`. -/
theorem val_dL_fan (j : ℕ) (u : X → RegularRank.L ω k (j + 1)) (s : List X) :
    ((val _ s (dL (RegularRank.FormRing.letter ω k) ω k 1 j (fan u)) :
        part K (RegularRank.FormRing.letter ω k) 2) : RegularRank.FormRing ω k)
      = ∑ a, ∑ b, (u a : List X → K) (b :: s) •
        (RegularRank.FormRing.letter ω k a * RegularRank.FormRing.letter ω k b) := by
  simp [fan, dL_tmul, one, delL, del]

/-- **An exact chain gives the lowest-degree part of exactness**, at every length, if the part of
degree two of the ring has a basis. -/
theorem exactAt_of_exact {ι : Type*} [DecidableEq ι]
    (e₂ : Basis ι K (part K (RegularRank.FormRing.letter ω k) 2)) (hd : Deg k ω) (hE : (formChain ω k).Exact k) {m : ℕ} (hm : 1 ≤ m) :
    ExactAt (L ω k) m := by
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
  have ex : ∀ z, dL (RegularRank.FormRing.letter ω k) ω k 1 j z = 0 ↔
      ∃ y, dL (RegularRank.FormRing.letter ω k) ω k 0 (j + 1) y = z := fun z =>
    hE.d_eq_zero_iff (t := 0) (j := j) z
  intro t ht
  constructor
  · intro h
    refine ⟨fun a => ?_, fun s hs => ?_⟩
    · rw [L_eq] at h ⊢
      rw [win_left]; exact RegularRank.del_mem a h
    · refine mem_L_two_of_law hd (ht.win [] s (by simp; omega)) ?_
      rw [L_eq] at h
      have h0 := (ex (dL (RegularRank.FormRing.letter ω k) ω k 0 (j + 1)
        (one ⊗ₜ[K] (⟨t, h⟩ : RegularRank.L ω k (j + 1 + 1))))).2 ⟨_, rfl⟩
      rw [dL_one] at h0
      have := val_dL_fan j (fun a => delL ω k (j + 1) a ⟨t, h⟩) s
      rw [h0] at this
      simpa [delL, del, win] using this.symm
  · rintro ⟨h1, h2⟩
    have h1' : ∀ a, del a t ∈ RegularRank.L ω k (j + 1) := fun a => by
      have := h1 a; rw [L_eq, win_left] at this; exact this
    have hz : dL (RegularRank.FormRing.letter ω k) ω k 1 j (fan fun a => ⟨del a t, h1' a⟩) = 0 := by
      apply part_eq_zero (RegularRank.FormRing.letter ω k) (1 + 1) e₂
      intro s
      apply Subtype.ext
      rw [val_dL_fan]
      by_cases hs : s.length + 1 = j + 1
      · simpa [win, del] using law_of_mem (h2 s hs)
      · refine sum_eq_zero fun a _ => sum_eq_zero fun b _ => ?_
        have : t (a :: b :: s) = 0 := ht _ (by simp; omega)
        simp [del, this]
    obtain ⟨y, hy⟩ := (ex _).1 hz
    obtain ⟨u, rfl⟩ := exists_one_tmul y
    rw [dL_one] at hy
    have e := fan_injective hd hy
    have hu : (u : List X → K) = t := by
      funext w
      rcases w with _ | ⟨a, w⟩
      · have hu : (u : List X → K) ∈ L ω k (j + 1 + 1) := by rw [L_eq]; exact u.2
        rw [ht [] (by simp), L_deg hd hu [] (by simp)]
      · exact congrFun (congrArg Subtype.val (congrFun e a)) w
    rw [L_eq, ← hu]
    exact u.2

/-- A form with an exact chain is not zero. -/
theorem ne_zero_of_exact [Nontrivial K] (hE : (formChain ω k).Exact k) : ω ≠ 0 := by
  rintro rfl
  have h : finrank K (RegularRank.L (0 : List X → K) k 0) = 1 := hE.one_P
  have b : RegularRank.L (0 : List X → K) k 0 = ⊥ := by
    unfold RegularRank.L
    rw [Submodule.span_eq_bot]
    rintro _ ⟨p, _, rfl⟩
    rfl
  rw [b, finrank_bot] at h
  omega

end Bridge

end MathlibExt.VolumeFormAction
