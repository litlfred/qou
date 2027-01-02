import MathlibExt.StrandsSplit
import MathlibExt.ExteriorStatesOfASum
import Mathlib.Dynamics.PeriodicPts.Defs

/-!
# How two strands of degrees `k` and `l` can meet

`C` is a braided monoidal category, linear over a commutative ring `R`. The strands `V` and `W` meet by a
scalar `r`: their double braiding is `r • 𝟙`. This holds for independent strands that have only scalar
endomorphisms (`StrandsSplit.Separated.meets_by_scalar`).

* `meet_pow`: if `k` copies of `V` have a volume form, `r ^ k` is `1` on `W`.
* `meet_gcd`: if also `l` copies of `W` have one, `r ^ gcd k l` is `1` on `V ⊗ W`.
* `transparent_of_coprime`: strands of coprime degrees do not see each other.
* `meet_det`: if the top power of `V` meets `W` by `s`, then `r ^ k` is `s` there.
* `meet_with_lines`: the meeting of `V ⊗ Lᵐ` and `W ⊗ Lⁿ`.
* `Separated.meets_by_root`: independent strands of degrees `k` and `l` with trivial determinants meet by
  a scalar `r` with `r ^ gcd k l = 1` on `V ⊗ W`, and are independent sectors if `k` and `l` are coprime.

No number is inverted, and `r` is not assumed to be a unit.
-/

set_option autoImplicit false

namespace MathlibExt.StrandsSplit

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre
open MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- If `r ^ k` and `r ^ l` fix `x`, so does `r ^ gcd k l`. -/
theorem pow_gcd_smul {M : Type*} [AddCommGroup M] [Module R M] {r : R} {x : M} {k l : ℕ}
    (hk : r ^ k • x = x) (hl : r ^ l • x = x) : r ^ Nat.gcd k l • x = x := by
  have a : Function.IsPeriodicPt (r • · : M → M) k x := by
    rw [Function.IsPeriodicPt, Function.IsFixedPt, smul_iterate]; exact hk
  have b : Function.IsPeriodicPt (r • · : M → M) l x := by
    rw [Function.IsPeriodicPt, Function.IsFixedPt, smul_iterate]; exact hl
  have c := a.gcd b
  rw [Function.IsPeriodicPt, Function.IsFixedPt, smul_iterate] at c
  exact c

/-- `V` goes around `n` copies of `W` by the `n`-th power of the scalar. -/
theorem meet_copies {V W : C} {r : R} (h : doubleBraiding V W = r • 𝟙 _) (n : ℕ) :
    doubleBraiding V (copies W n) = r ^ n • 𝟙 _ := by
  induction n with
  | zero => simpa using doubleBraiding_unit V
  | succ n ih => rw [pow_succ']; exact scalar_tensor h ih

/-- **One volume form**: the phase counts modulo the degree of `V`. -/
theorem meet_pow {V W : C} {r : R} (h : doubleBraiding V W = r • 𝟙 _) {k : ℕ}
    (π : copies V k ⟶ 𝟙_ C) [Epi (W ◁ π)] : r ^ k • 𝟙 W = 𝟙 W :=
  scalar_of_volume (meet_copies (doubleBraiding_symm_scalar h) k) π

/-- **Two volume forms**: the phase counts modulo the greatest common divisor of the degrees. -/
theorem meet_gcd {V W : C} {r : R} (h : doubleBraiding V W = r • 𝟙 _) {k l : ℕ}
    (π : copies V k ⟶ 𝟙_ C) (ρ : copies W l ⟶ 𝟙_ C) [Epi (W ◁ π)] [Epi (V ◁ ρ)] :
    r ^ Nat.gcd k l • 𝟙 (V ⊗ W) = 𝟙 _ := by
  refine pow_gcd_smul ?_ ?_
  · simpa [MonoidalLinear.whiskerLeft_smul] using congrArg (V ◁ ·) (meet_pow h π)
  · simpa [MonoidalLinear.smul_whiskerRight] using
      congrArg (· ▷ W) (meet_pow (doubleBraiding_symm_scalar h) ρ)

/-- **Coprime degrees do not see each other.** -/
theorem transparent_of_coprime {V W : C} {r : R} (h : doubleBraiding V W = r • 𝟙 _) {k l : ℕ}
    (hkl : Nat.Coprime k l) (π : copies V k ⟶ 𝟙_ C) (ρ : copies W l ⟶ 𝟙_ C) [Epi (W ◁ π)]
    [Epi (V ◁ ρ)] : Transparent V W := by
  have e := meet_gcd h π ρ
  rw [hkl, pow_one] at e
  exact h.trans e

/-- **A determinant that is not trivial**: if `V^k` maps onto `L` and `W` meets `L` by `s`, then
`r ^ k` is `s` on `W ⊗ L`. -/
theorem meet_det {V W L : C} {r s : R} (h : doubleBraiding V W = r • 𝟙 _) {k : ℕ}
    (π : copies V k ⟶ L) [Epi (W ◁ π)] (hs : doubleBraiding W L = s • 𝟙 _) :
    r ^ k • 𝟙 (W ⊗ L) = s • 𝟙 _ := by
  have n := doubleBraiding_natural (𝟙 W) π
  rw [id_tensorHom, hs, meet_copies (doubleBraiding_symm_scalar h) k] at n
  rw [← cancel_epi (W ◁ π)]
  simpa using n.symm

/-- **Lines attached.** Let `L` meet itself by `z`, `W` by `s` and `V` by `t`. Then `V` with `m` copies of
`L` meets `W` with `n` copies of `L` by `r * t ^ n * (s ^ m * z ^ (m * n))`. -/
theorem meet_with_lines {V W L : C} {r s t z : R} (h : doubleBraiding V W = r • 𝟙 _)
    (hs : doubleBraiding L W = s • 𝟙 _) (ht : doubleBraiding V L = t • 𝟙 _)
    (hz : doubleBraiding L L = z • 𝟙 _) (m n : ℕ) :
    doubleBraiding (V ⊗ copies L m) (W ⊗ copies L n)
      = (r * t ^ n * (s ^ m * z ^ (m * n))) • 𝟙 _ := by
  have a : doubleBraiding (W ⊗ copies L n) V = (r * t ^ n) • 𝟙 _ :=
    doubleBraiding_symm_scalar (scalar_tensor h (meet_copies ht n))
  have b : doubleBraiding (copies L m) (W ⊗ copies L n) = (s ^ m * z ^ (m * n)) • 𝟙 _ :=
    scalar_tensor (doubleBraiding_symm_scalar (meet_copies (doubleBraiding_symm_scalar hs) m))
      (line_pair_scalar hz m n)
  exact doubleBraiding_symm_scalar (scalar_tensor a (doubleBraiding_symm_scalar b))

/-- A trivial determinant is a volume form, and it stays an epimorphism next to an object with a dual. -/
theorem _root_.MathlibExt.ForceOfAStrand.HasTrivialDet.volume {c : R} {V : C} {k : ℕ}
    (h : HasTrivialDet c V k) {W D : C} [ExactPairing W D] :
    ∃ π : copies V k ⟶ 𝟙_ C, Epi (W ◁ π) := by
  obtain ⟨E, ⟨i⟩⟩ := h.det
  let _ : ExactPairing D W := exactPairing_swap W D
  have : Epi (W ◁ E.π) := ⟨fun f g e => cancel_quotient_right (D := D) E e⟩
  exact ⟨E.π ≫ i.hom, by rw [MonoidalCategory.whiskerLeft_comp]; infer_instance⟩

/-- **Independent strands of degrees `k` and `l` meet by a root of unity of order `gcd k l`.** For coprime
degrees the sectors are independent: no object of one acts on an object of the other. -/
theorem Separated.meets_by_root [Limits.HasBinaryBiproducts C] {V V' W W' : C} [ExactPairing V V']
    [ExactPairing W W'] (h : Separated R (fun A => A = V ∨ A = V') (fun A => A = W ∨ A = W'))
    (e : ∀ f : V ⟶ V, ∃ r : R, f = r • 𝟙 V) (e' : ∀ f : W ⟶ W, ∃ r : R, f = r • 𝟙 W)
    {c c' : R} {k l : ℕ} (hV : HasTrivialDet c V k) (hW : HasTrivialDet c' W l) :
    (∃ r : R, doubleBraiding V W = r • 𝟙 _ ∧ r ^ Nat.gcd k l • 𝟙 (V ⊗ W) = 𝟙 _) ∧
      (Nat.Coprime k l → Independent V V' W W') := by
  obtain ⟨r, hr⟩ := h.meets_by_scalar R dualClosed_pair dualClosed_pair
    (.gen (.inl rfl)) (.gen (.inl rfl)) e e'
  obtain ⟨π, _⟩ := hV.volume (W := W) (D := W')
  obtain ⟨ρ, _⟩ := hW.volume (W := V) (D := V')
  exact ⟨⟨r, hr, meet_gcd hr π ρ⟩, fun hkl => independent_iff.2 ⟨transparent_of_coprime hr hkl π ρ,
    fun a b => h.vacuum_only R (inSector_iff.1 a) (inSector_iff.1 b)⟩⟩

/-- **Degrees two and three**, the instance `doubleBraiding_eq_id_of_volume_forms`. -/
theorem transparent_two_three {V W : C} {r : R} (h : doubleBraiding V W = r • 𝟙 _)
    (π : copies V 2 ⟶ 𝟙_ C) (ρ : copies W 3 ⟶ 𝟙_ C) [Epi (W ◁ π)] [Epi (V ◁ ρ)] :
    Transparent V W :=
  transparent_of_coprime h (by decide) π ρ

end MathlibExt.StrandsSplit
