import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.Tactic.LinearCombination

/-!
# The characters of the symmetric group

Content block `thm:pontryagin-dual-coxeter-character`. Let `n ≥ 2`, and let `K` be an integral domain with `-1 ≠ 1`. The abelianisation of
`S_n` and the group of homomorphisms from it to `Kˣ` both have order two. Each is isomorphic to `ℤˣ = {1, -1}` in exactly one way.
The non-trivial character is the sign.

The commutator subgroup is the kernel of the sign for every `n`: a 3-cycle is conjugate to its square, so it is a commutator, and the
3-cycles generate the alternating group. A character takes one value on all transpositions, because they are conjugate. The square
of this value is `1`, so in a domain it is `1` or `-1`.
-/

set_option autoImplicit false

namespace MathlibExt.SymmetricSignCharacter

open Equiv Equiv.Perm Subgroup

variable {α : Type*} [Fintype α] [DecidableEq α]

theorem commutator_perm : commutator (Perm α) = alternatingGroup α := by
  apply le_antisymm
  · rw [commutator_eq_closure, closure_le]
    rintro _ ⟨p, q, rfl⟩
    simp only [SetLike.mem_coe, mem_alternatingGroup, commutatorElement_def, map_mul, map_inv, Int.units_inv_eq_self]
    rw [mul_assoc]; exact Int.units_mul_self _
  · rw [← closure_three_cycles_eq_alternating, commutator_eq_closure]
    refine closure_mono fun g hg => mem_commutatorSet_of_isConj_sq _ ?_
    rw [isConj_iff_cycleType_eq, sq, show g.cycleType = {3} from hg, show (g * g).cycleType = {3} from IsThreeCycle.isThreeCycle_sq hg]

/-- Two isomorphisms onto `ℤˣ` agree. -/
theorem equiv_units_unique {G : Type*} [Mul G] (e e' : G ≃* ℤˣ) : e' = e := by
  ext g
  have h : ∀ f : G ≃* ℤˣ, f g = 1 ↔ g * g = g := fun f => by
    rw [← f.injective.eq_iff, map_mul, mul_eq_left]
  rcases Int.units_eq_one_or (e g) with h1 | h1 <;> rcases Int.units_eq_one_or (e' g) with h2 | h2
  · rw [h1, h2]
  · have := (h e').2 ((h e).1 h1); rw [this, h1]
  · have := (h e).2 ((h e').1 h2); rw [this, h2]
  · rw [h1, h2]

variable {K : Type*} [CommRing K]

variable (K) in
/-- The inclusion of `{1, -1}` in the units of `K`. -/
def unitsSign : ℤˣ →* Kˣ := Units.map (Int.castRingHom K).toMonoidHom

theorem character_perm [IsDomain K] {x y : α} (hxy : x ≠ y) (χ : Perm α →* Kˣ) : χ = 1 ∨ χ = (unitsSign K).comp sign := by
  have hc : ∀ σ : Perm α, σ.IsSwap → χ σ = χ (swap x y) := by
    rintro σ ⟨a, b, hab, rfl⟩
    exact isConj_iff_eq.mp (χ.map_isConj (isConj_swap hab hxy))
  have hsq : ((χ (swap x y) : Kˣ) : K) * (χ (swap x y) : K) = 1 := by
    rw [← Units.val_mul, ← map_mul, swap_mul_self, map_one, Units.val_one]
  rcases mul_self_eq_one_iff.mp hsq with h | h
  · refine Or.inl (MonoidHom.eq_of_eqOn_dense (closure_isSwap (α := α)) fun σ hσ => ?_)
    rw [hc σ hσ]; exact Units.ext (by simpa using h)
  · refine Or.inr (MonoidHom.eq_of_eqOn_dense (closure_isSwap (α := α)) fun σ hσ => ?_)
    rw [hc σ hσ]
    obtain ⟨a, b, hab, rfl⟩ := hσ
    apply Units.ext
    simp [unitsSign, sign_swap hab, h]

/-- **`thm:pontryagin-dual-coxeter-character`, every item.** Let `n ≥ 2` and let `K` be an integral domain with `-1 ≠ 1`, for instance the
complex numbers.
1. There is exactly one isomorphism from the abelianisation of `S_n` to `{1, -1}`. It sends the class of `g` to the sign of `g`.
2. There is exactly one isomorphism from the group of characters `S_n^ab → Kˣ` to `{1, -1}`. It sends the sign character to `-1`.
3. Every character is trivial or the sign character, and the sign character is not trivial.
4. There is exactly one isomorphism from the abelianisation to its character group. -/
theorem pontryagin_dual_coxeter_character_every_item [IsDomain K] (h2 : (-1 : K) ≠ 1) (n : ℕ) (hn : 2 ≤ n) :
    ∃ s : Abelianization (Perm (Fin n)) →* Kˣ, (∀ g, s (Abelianization.of g) = unitsSign K (sign g)) ∧
      (∃! e : Abelianization (Perm (Fin n)) ≃* ℤˣ, ∀ g, e (Abelianization.of g) = sign g) ∧
      (∀ e e' : Abelianization (Perm (Fin n)) ≃* ℤˣ, e = e') ∧
      (∃! d : (Abelianization (Perm (Fin n)) →* Kˣ) ≃* ℤˣ, d s = -1) ∧
      (∀ d d' : (Abelianization (Perm (Fin n)) →* Kˣ) ≃* ℤˣ, d = d') ∧
      (∀ χ : Abelianization (Perm (Fin n)) →* Kˣ, χ = 1 ∨ χ = s) ∧ s ≠ 1 ∧
      ∃ f : Abelianization (Perm (Fin n)) ≃* (Abelianization (Perm (Fin n)) →* Kˣ), (∀ g, f (Abelianization.of g) = 1 ↔ sign g = 1) ∧
        ∀ f' : Abelianization (Perm (Fin n)) ≃* (Abelianization (Perm (Fin n)) →* Kˣ), f' = f := by
  haveI : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.mpr hn
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Fin n)
  let e : Abelianization (Perm (Fin n)) ≃* ℤˣ := (QuotientGroup.quotientMulEquivOfEq (commutator_perm (α := Fin n))).trans
    (QuotientGroup.quotientKerEquivOfSurjective sign (sign_surjective (Fin n)))
  have he : ∀ g, e (Abelianization.of g) = sign g := fun g => rfl
  let s : Abelianization (Perm (Fin n)) →* Kˣ := (unitsSign K).comp e.toMonoidHom
  have hs : ∀ g, s (Abelianization.of g) = unitsSign K (sign g) := fun g => rfl
  have hall : ∀ χ : Abelianization (Perm (Fin n)) →* Kˣ, χ = 1 ∨ χ = s := fun χ => by
    rcases character_perm hxy (χ.comp Abelianization.of) with h | h
    · exact Or.inl (Abelianization.hom_ext _ _ (by rw [h]; rfl))
    · exact Or.inr (Abelianization.hom_ext _ _ (by rw [h]; rfl))
  have hs1 : s ≠ 1 := fun h => h2 (by
    have := congrArg (fun χ : Abelianization (Perm (Fin n)) →* Kˣ => ((χ (Abelianization.of (swap x y)) : Kˣ) : K)) h
    simpa [hs, unitsSign, sign_swap hxy] using this)
  have hss : s * s = 1 := by
    refine Abelianization.hom_ext _ _ (MonoidHom.ext fun g => Units.ext ?_)
    change (((s (Abelianization.of g)) * s (Abelianization.of g) : Kˣ) : K) = 1
    rw [hs, ← map_mul, Int.units_mul_self, map_one, Units.val_one]
  let p : ℤˣ →* (Abelianization (Perm (Fin n)) →* Kˣ) :=
    { toFun := fun u => if u = 1 then 1 else s
      map_one' := if_pos rfl
      map_mul' := fun u v => by
        rcases Int.units_eq_one_or u with rfl | rfl <;> rcases Int.units_eq_one_or v with rfl | rfl <;> simp [hss] }
  have hp : p (-1) = s := show (if (-1 : ℤˣ) = 1 then 1 else s) = s from if_neg (by decide)
  have hb : Function.Bijective p := by
    constructor
    · refine (injective_iff_map_eq_one p).2 fun u hu => ?_
      rcases Int.units_eq_one_or u with rfl | rfl
      · rfl
      · exact absurd (hp.symm.trans hu) hs1
    · intro χ
      rcases hall χ with rfl | rfl
      · exact ⟨1, map_one p⟩
      · exact ⟨-1, hp⟩
  let d := (MulEquiv.ofBijective p hb).symm
  have hd : d s = -1 := (MulEquiv.symm_apply_eq _).2 hp.symm
  refine ⟨s, hs, ⟨e, he, fun e' _ => equiv_units_unique e e'⟩, fun a b => equiv_units_unique b a,
    ⟨d, hd, fun d' _ => equiv_units_unique d d'⟩,
    fun a b => equiv_units_unique b a, hall, hs1, e.trans d.symm, fun g => ?_, fun f => ?_⟩
  · change p (e (Abelianization.of g)) = 1 ↔ _
    rw [he]
    rcases Int.units_eq_one_or (sign g) with h | h <;> rw [h]
    · exact iff_of_true (map_one p) rfl
    · rw [hp]; exact iff_of_false hs1 (by decide)
  · have := equiv_units_unique e (f.trans d)
    ext1 z; rw [← this]; simp

end MathlibExt.SymmetricSignCharacter
