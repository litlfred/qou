import MathlibExt.CompactQuantum.Coamenable
import Mathlib.Algebra.Ring.Subsemiring.Basic

/-!
# The fusion semiring of a compact quantum group

The finite-dimensional corepresentations of `(A, h)`, up to equivalence, are determined by their
characters. So the fusion semiring `R⁺(A)`, with direct sum and tensor product, is the set of
characters in `A` with the sum and the product of `A` (`PositiveHaarAlgebra.fusion`).

An isomorphism of fusion semirings is not assumed to respect any other structure. It does so by
itself:

* `exists_chi`: it takes irreducible characters to irreducible characters, because these are the
  nonzero elements that are not a sum of two nonzero elements;
* `haar_map`: it respects the Haar functional, which reads off the multiplicity of `1`;
* `star_map`: it respects the conjugate, because the conjugate of an irreducible `a` is the only
  irreducible `b` such that `1` occurs in `b a`.

The scalars are an ordered commutative ring `K` and a domain `R` over it with a real part.

-- Ref: [banica1998-quantum-subfactors] Proposition 6.1, step I.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset TensorProduct Coalgebra

namespace MathlibExt

universe u v w u' v' w'

namespace UnitaryCorep

variable {R : Type*} [CommRing R] [StarRing R] {A : Type u} [Ring A] [StarRing A] [Bialgebra R A]
  [StarModule R A]

/-- The direct sum of two unitary corepresentations. -/
def sum {ι κ : Type w} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (u : UnitaryCorep R A ι) (v : UnitaryCorep R A κ) : UnitaryCorep R A (ι ⊕ κ) where
  mat := Sum.elim (fun i => Sum.elim (u.mat i) fun _ => 0) fun i => Sum.elim (fun _ => 0) (v.mat i)
  comul_mat i j := by
    rcases i with i | i <;> rcases j with j | j <;>
      simp [Fintype.sum_sum_type, u.comul_mat, v.comul_mat]
  star_mul_mat i j := by
    rcases i with i | i <;> rcases j with j | j <;>
      simp [Fintype.sum_sum_type, u.star_mul_mat, v.star_mul_mat]
  mat_mul_star i j := by
    rcases i with i | i <;> rcases j with j | j <;>
      simp [Fintype.sum_sum_type, u.mat_mul_star, v.mat_mul_star]

theorem character_sum {ι κ : Type w} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (u : UnitaryCorep R A ι) (v : UnitaryCorep R A κ) :
    (u.sum v).character = u.character + v.character := by
  simp [Corep.character, sum, Fintype.sum_sum_type]

/-- The corepresentation of dimension `0`. -/
def zero : UnitaryCorep R A PEmpty.{w + 1} where
  mat i := i.elim
  comul_mat i := i.elim
  star_mul_mat i := i.elim
  mat_mul_star i := i.elim

end UnitaryCorep

namespace PositiveHaarAlgebra

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {R : Type*} [CommRing R] [StarRing R] [Algebra K R] [RealPart K R] [IsDomain R]
variable {A : Type u} [Ring A] [StarRing A] [Bialgebra R A] [StarModule R A]
variable {B : Type u'} [Ring B] [StarRing B] [Bialgebra R B] [StarModule R B]
variable (G : PositiveHaarAlgebra.{u, v, w} K R A) (H : PositiveHaarAlgebra.{u', v', w'} K R B)

/-- The sums of irreducible characters. -/
def chars : AddSubmonoid A := AddSubmonoid.closure (Set.range G.chi)

theorem chi_mem (a : G.Irr) : G.chi a ∈ G.chars := AddSubmonoid.subset_closure ⟨a, rfl⟩

theorem character_mem {ι : Type w} [Fintype ι] [DecidableEq ι] (u : Corep R A ι) :
    u.character ∈ G.chars := by
  rw [G.character_eq, HaarAlgebra.comb_apply]
  refine AddSubmonoid.sum_mem _ fun a _ => ?_
  obtain ⟨n, hn⟩ := G.exists_mult_eq_natCast u a
  have : G.multF u a = n := hn
  simp only [this]
  rw [Nat.cast_smul_eq_nsmul]
  exact AddSubmonoid.nsmul_mem _ (G.chi_mem a) n

/-- **The fusion semiring** `R⁺(A)`: the characters of the finite-dimensional corepresentations. -/
def fusion : Subsemiring A where
  __ := G.chars
  one_mem' := by
    have := G.chi_mem G.triv
    rwa [G.chi_triv] at this
  mul_mem' {x y} hx hy := by
    change x ∈ G.chars at hx
    change y ∈ G.chars at hy
    change x * y ∈ G.chars
    induction hx using AddSubmonoid.closure_induction with
    | mem x hx =>
      obtain ⟨a, rfl⟩ := hx
      induction hy using AddSubmonoid.closure_induction with
      | mem y hy =>
        obtain ⟨b, rfl⟩ := hy
        have := G.character_mem ((G.irr a).toCorep.tensor (G.irr b).toCorep)
        rwa [Corep.character_tensor] at this
      | zero => rw [mul_zero]; exact G.chars.zero_mem
      | add y z _ _ hy hz => rw [mul_add]; exact G.chars.add_mem hy hz
    | zero => rw [zero_mul]; exact G.chars.zero_mem
    | add x z _ _ hx hz => rw [add_mul]; exact G.chars.add_mem hx hz

/-- The star of a corepresentation: the conjugate. -/
def conj {ι : Type w} [Fintype ι] (u : Corep R A ι) : Corep R A ι where
  mat i j := star (u.mat i j)
  comul_mat i j := G.comul_star _ _ _ _ (u.comul_mat i j)

theorem star_mem {x : A} (hx : x ∈ G.fusion) : star x ∈ G.fusion := by
  change x ∈ G.chars at hx
  change star x ∈ G.chars
  induction hx using AddSubmonoid.closure_induction with
  | mem x hx =>
    obtain ⟨a, rfl⟩ := hx
    have := G.character_mem (G.conj (G.irr a).toCorep)
    have e : (G.conj (G.irr a).toCorep).character = star (G.chi a) := (star_sum _ _).symm
    rwa [e] at this
  | zero => rw [star_zero]; exact G.chars.zero_mem
  | add x z _ _ hx hz => rw [star_add]; exact G.chars.add_mem hx hz

/-- Every element of the fusion semiring is the character of a unitary corepresentation. -/
theorem exists_corep {x : A} (hx : x ∈ G.fusion) : ∃ (ι : Type w) (_ : Fintype ι)
    (_ : DecidableEq ι) (u : UnitaryCorep R A ι), u.character = x := by
  change x ∈ G.chars at hx
  induction hx using AddSubmonoid.closure_induction with
  | mem x hx =>
    obtain ⟨a, rfl⟩ := hx
    exact ⟨_, _, _, G.irr a, rfl⟩
  | zero => exact ⟨PEmpty, _, _, UnitaryCorep.zero, by simp [Corep.character]⟩
  | add x z _ _ hx hz =>
    obtain ⟨ι, i1, i2, u, rfl⟩ := hx
    obtain ⟨κ, j1, j2, v, rfl⟩ := hz
    exact ⟨_, _, _, u.sum v, UnitaryCorep.character_sum u v⟩

omit [IsDomain R] in
theorem re_chi (a b : G.Irr) : G.re (G.chi a) (G.chi b) = if a = b then 1 else 0 := by
  rw [re, G.haar_character]; split_ifs
  · exact RealPart.re_one
  · exact map_zero _

omit [IsDomain R] in
theorem re_chi_nonneg (a : G.Irr) {x : A} (hx : x ∈ G.chars) : 0 ≤ G.re (G.chi a) x := by
  induction hx using AddSubmonoid.closure_induction with
  | mem x hx => obtain ⟨b, rfl⟩ := hx; rw [re_chi]; split_ifs; exacts [zero_le_one, le_rfl]
  | zero => simp [re]
  | add x z _ _ hx hz => rw [re_add_right]; exact add_nonneg hx hz

omit [IsDomain R] in
theorem eq_zero_or {x : A} (hx : x ∈ G.chars) : x = 0 ∨ ∃ a, ∃ y ∈ G.chars, x = G.chi a + y := by
  induction hx using AddSubmonoid.closure_induction with
  | mem x hx => obtain ⟨b, rfl⟩ := hx; exact .inr ⟨b, 0, G.chars.zero_mem, (add_zero _).symm⟩
  | zero => exact .inl rfl
  | add x z _ hz' hx hz =>
    rcases hx with rfl | ⟨a, y, hy, rfl⟩
    · rwa [zero_add]
    · exact .inr ⟨a, y + z, G.chars.add_mem hy hz', add_assoc _ _ _⟩

omit [IsDomain R] in
/-- An irreducible character is not a sum of two nonzero characters. -/
theorem chi_atom (a : G.Irr) {x y : A} (hx : x ∈ G.chars) (hy : y ∈ G.chars)
    (h : G.chi a = x + y) : x = 0 ∨ y = 0 := by
  rcases G.eq_zero_or hx with h1 | ⟨b, x', hx', rfl⟩
  · exact .inl h1
  rcases G.eq_zero_or hy with h1 | ⟨c, y', hy', rfl⟩
  · exact .inr h1
  exfalso
  have key : ∀ d, (if d = a then (1 : K) else 0) = (if d = b then 1 else 0) +
      G.re (G.chi d) x' + ((if d = c then 1 else 0) + G.re (G.chi d) y') := fun d => by
    rw [← re_chi, h, re_add_right, re_add_right, re_add_right, re_chi, re_chi]
  have h1 := key b
  have h2 := key c
  have h3 := G.re_chi_nonneg b hx'
  have h4 := G.re_chi_nonneg b hy'
  have h5 := G.re_chi_nonneg c hx'
  have h6 := G.re_chi_nonneg c hy'
  have h01 : (0 : K) < 1 := one_pos
  have hc : (0 : K) ≤ if b = c then 1 else 0 := by split_ifs; exacts [zero_le_one, le_rfl]
  have hb : (0 : K) ≤ if c = b then 1 else 0 := by split_ifs; exacts [zero_le_one, le_rfl]
  by_cases e1 : b = a
  · by_cases e2 : c = a
    · subst e1; subst e2
      simp only [if_true] at h1
      linarith
    · simp only [if_neg e2, if_true] at h2; linarith
  · simp only [if_neg e1, if_true] at h1; linarith

variable {G H}

/-- An additive bijection of the fusion semirings permutes the irreducible characters. -/
theorem exists_chi (f : G.fusion ≃+ H.fusion) (a : G.Irr) :
    ∃ b, (f ⟨G.chi a, G.chi_mem a⟩ : B) = H.chi b := by
  set p : H.fusion := f ⟨G.chi a, G.chi_mem a⟩ with hp
  have hne : (p : B) ≠ 0 := fun h => by
    have h1 : p = 0 := Subtype.ext h
    rw [hp, map_eq_zero_iff _ f.injective] at h1
    have h2 := G.re_chi a a
    rw [show G.chi a = 0 from congrArg Subtype.val h1] at h2
    simp [re] at h2
  rcases H.eq_zero_or p.2 with h | ⟨b, y, hy, h⟩
  · exact absurd h hne
  refine ⟨b, ?_⟩
  have h1 : p = (⟨H.chi b, H.chi_mem b⟩ : H.fusion) + ⟨y, hy⟩ := Subtype.ext h
  have h2 := congrArg f.symm h1
  rw [hp, f.symm_apply_apply, map_add] at h2
  rcases G.chi_atom a (f.symm _).2 (f.symm _).2 (congrArg Subtype.val h2) with h3 | h3
  · have h4 : (⟨H.chi b, H.chi_mem b⟩ : H.fusion) = 0 :=
      (map_eq_zero_iff _ f.symm.injective).1 (Subtype.ext h3)
    have h5 := H.re_chi b b
    rw [show H.chi b = 0 from congrArg Subtype.val h4] at h5
    simp [re] at h5
  · have h4 : (⟨y, hy⟩ : H.fusion) = 0 := (map_eq_zero_iff _ f.symm.injective).1 (Subtype.ext h3)
    rw [h, show y = 0 from congrArg Subtype.val h4, add_zero]

variable (G) in
/-- The involution of the fusion semiring. -/
def starEquiv : G.fusion ≃+ G.fusion where
  toFun x := ⟨star x, G.star_mem x.2⟩
  invFun x := ⟨star x, G.star_mem x.2⟩
  left_inv x := Subtype.ext (star_star _)
  right_inv x := Subtype.ext (star_star _)
  map_add' x y := Subtype.ext (star_add _ _)

variable (f : G.fusion ≃+* H.fusion)

omit [IsDomain R] in
theorem haar_mem (a : G.Irr) : G.haar (G.chi a) = if a = G.triv then 1 else 0 := by
  have := G.haar_character G.triv a
  rw [G.chi_triv, star_one, one_mul] at this
  rw [this]; simp only [eq_comm]

/-- An isomorphism of the fusion semirings respects the Haar functional. -/
theorem haar_map (x : G.fusion) : H.haar (f x) = G.haar x := by
  obtain ⟨x, hx⟩ := x
  change x ∈ G.chars at hx
  induction hx using AddSubmonoid.closure_induction with
  | mem x hx =>
    obtain ⟨a, rfl⟩ := hx
    obtain ⟨b, hb⟩ := exists_chi f.toAddEquiv a
    have hb' : (f ⟨G.chi a, G.chi_mem a⟩ : B) = H.chi b := hb
    rw [hb', haar_mem, haar_mem]
    have : a = G.triv ↔ b = H.triv := by
      have inj : ∀ {c d : G.Irr}, G.chi c = G.chi d → c = d := fun {c d} h => by
        by_contra h1
        have h2 := G.re_chi c d
        rw [← h, re_chi, if_pos rfl, if_neg h1] at h2; exact one_ne_zero h2
      have inj' : ∀ {c d : H.Irr}, H.chi c = H.chi d → c = d := fun {c d} h => by
        by_contra h1
        have h2 := H.re_chi c d
        rw [← h, re_chi, if_pos rfl, if_neg h1] at h2; exact one_ne_zero h2
      constructor
      · rintro rfl
        have h1 : (⟨G.chi G.triv, G.chi_mem _⟩ : G.fusion) = 1 := Subtype.ext G.chi_triv
        rw [h1, map_one] at hb'
        exact inj' (hb'.symm.trans H.chi_triv.symm)
      · rintro rfl
        rw [H.chi_triv] at hb'
        have h1 : f ⟨G.chi a, G.chi_mem a⟩ = 1 := Subtype.ext hb'
        rw [map_eq_one_iff _ f.injective] at h1
        exact inj ((congrArg Subtype.val h1).trans G.chi_triv.symm)
    simp only [this]
  | zero =>
    have : (⟨0, G.chars.zero_mem⟩ : G.fusion) = 0 := rfl
    rw [this, map_zero]; simp
  | add x z hx hz h1 h2 =>
    have : (⟨x + z, G.chars.add_mem hx hz⟩ : G.fusion) = ⟨x, hx⟩ + ⟨z, hz⟩ := rfl
    rw [this, map_add]
    change H.haar ((f ⟨x, hx⟩ : B) + (f ⟨z, hz⟩ : B)) = G.haar (x + z)
    rw [map_add, map_add, h1, h2]

/-- An isomorphism of the fusion semirings respects the involution. -/
theorem star_map (x : G.fusion) : (f ⟨star x, G.star_mem x.2⟩ : B) = star (f x : B) := by
  obtain ⟨x, hx⟩ := x
  change x ∈ G.chars at hx
  induction hx using AddSubmonoid.closure_induction with
  | mem x hx =>
    obtain ⟨a, rfl⟩ := hx
    obtain ⟨b, hb⟩ := exists_chi G.starEquiv a
    have hb1 : star (G.chi a) = G.chi b := hb
    obtain ⟨a', ha'⟩ := exists_chi f.toAddEquiv a
    have ha1 : (f ⟨G.chi a, G.chi_mem a⟩ : B) = H.chi a' := ha'
    obtain ⟨b', hb'⟩ := exists_chi f.toAddEquiv b
    have hb2 : (f ⟨G.chi b, G.chi_mem b⟩ : B) = H.chi b' := hb'
    obtain ⟨c, hc⟩ := exists_chi H.starEquiv b'
    have hc1 : star (H.chi b') = H.chi c := hc
    have h1 := haar_map f (⟨G.chi b, G.chi_mem b⟩ * ⟨G.chi a, G.chi_mem a⟩)
    rw [map_mul] at h1
    change H.haar ((f ⟨G.chi b, G.chi_mem b⟩ : B) * (f ⟨G.chi a, G.chi_mem a⟩ : B)) =
      G.haar (G.chi b * G.chi a) at h1
    rw [ha1, hb2, ← hb1, G.haar_character, if_pos rfl, ← star_star (H.chi b'), hc1,
      H.haar_character] at h1
    have h2 : c = a' := by
      by_contra h2; rw [if_neg h2] at h1; exact zero_ne_one h1
    have h3 : (⟨star (G.chi a), G.star_mem (G.chi_mem a)⟩ : G.fusion) = ⟨G.chi b, G.chi_mem b⟩ :=
      Subtype.ext hb1
    change (f ⟨star (G.chi a), _⟩ : B) = star (f ⟨G.chi a, G.chi_mem a⟩ : B)
    rw [h3, hb2, ha1, ← h2, ← hc1, star_star]
  | zero =>
    have h1 : (⟨star 0, G.star_mem G.chars.zero_mem⟩ : G.fusion) = 0 := Subtype.ext (star_zero _)
    have h2 : (⟨0, G.chars.zero_mem⟩ : G.fusion) = 0 := rfl
    change (f ⟨star 0, _⟩ : B) = star (f ⟨0, _⟩ : B)
    rw [h1, h2, map_zero]; exact (star_zero _).symm
  | add x z hx hz h1 h2 =>
    have e1 : (⟨x + z, G.chars.add_mem hx hz⟩ : G.fusion) = ⟨x, hx⟩ + ⟨z, hz⟩ := rfl
    have e2 : (⟨star (x + z), G.star_mem (G.chars.add_mem hx hz)⟩ : G.fusion) =
        ⟨star x, G.star_mem hx⟩ + ⟨star z, G.star_mem hz⟩ := Subtype.ext (star_add _ _)
    change (f ⟨star (x + z), _⟩ : B) = star (f ⟨x + z, _⟩ : B)
    refine (congrArg (fun p => (f p : B)) e2).trans ?_
    refine Eq.trans ?_ (congrArg (fun p => star (f p : B)) e1).symm
    simp only [map_add]
    change (f _ : B) + (f _ : B) = star ((f _ : B) + (f _ : B))
    rw [star_add]; exact congrArg₂ _ h1 h2

end PositiveHaarAlgebra

end MathlibExt
