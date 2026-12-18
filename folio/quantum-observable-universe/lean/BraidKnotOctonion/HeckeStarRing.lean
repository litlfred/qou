import HeckeTemperleyLieb.TwMul
import HeckeTemperleyLieb.PermLength

/-!
# The cellular anti-involution of `H_n(q)` over any commutative ring: `T_w* = T_{w⁻¹}`

Bean `qou-4lft`, on the Murphy-basis route of bean `qou-phir` (issue #13014). Mathas' Lemma
3.14 gets its left-hand half from its right-hand half by the anti-involution `*` that fixes
every generator. The corpus has that anti-involution as `HeckeMurphyYoung.antiAutTw`, but only
over a field, because `HeckeMurphyYoung` is stated over a field throughout. Lean here is ring
first, so this file builds `*` again, directly on the presentation, over any `CommRing`.

* `starHom`: the algebra map `H → Hᵐᵒᵖ` sending `σ_i` to `σ_i`. Each defining relation of `H`
  reads the same backwards (the quadratic one has one letter, the braid relation is a
  palindrome, the commutation relation is symmetric), so the map is well defined.
* `hstar_Tw`: `T_w* = T_{w⁻¹}`. By induction on `ℓ(w)`: peel a left descent `w = s·v` with
  `ℓ(w) = ℓ(v) + 1`, so `T_w = T_v T_s`; then `T_w* = T_s T_{v⁻¹} = T_{v⁻¹ s} = T_{w⁻¹}`, the
  last step because `ℓ(v⁻¹ s) = ℓ(w) = ℓ(v⁻¹) + 1`.
* `hstar_hstar`: `*` is an involution. Both sides are linear and agree on the `T_w`, which span.

-- Ref: [mathas1999] Mathas (1999), §1, the anti-isomorphism `*` with `T_w* = T_{w⁻¹}`
-/

namespace QOU.BraidKnot.HeckeStarRing

open MulOpposite
open QOU.Hecke.TwBasis QOU.Hecke.SymmetricCoxeter
open QOU.Hecke.IwahoriHecke (σ σ_quadratic σ_braid σ_commute)

variable (K : Type*) [CommRing K] (q : K) (n : ℕ)

/-- **The anti-involution fixing the generators**, as an algebra map into the opposite
algebra. -/
noncomputable def starHom :
    QOU.Hecke.IwahoriHecke K q n →ₐ[K] (QOU.Hecke.IwahoriHecke K q n)ᵐᵒᵖ :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (fun i => op (σ K q n i)), by
    intro x y hr
    cases hr with
    | quadratic i =>
        simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
        rw [← op_mul, σ_quadratic]
        simp only [op_add, op_smul, op_one]
    | braid i hi =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        rw [← op_mul, ← op_mul, ← op_mul, ← op_mul, ← mul_assoc, ← mul_assoc, σ_braid]
    | commute i j h =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        rw [← op_mul, ← op_mul, σ_commute K q n i j h]⟩

/-- **`x ↦ x*`**, read back in `H`. -/
noncomputable def hstar (x : QOU.Hecke.IwahoriHecke K q n) : QOU.Hecke.IwahoriHecke K q n :=
  unop (starHom K q n x)

variable {K q n}

theorem hstar_mul (x y : QOU.Hecke.IwahoriHecke K q n) :
    hstar K q n (x * y) = hstar K q n y * hstar K q n x := by
  simp [hstar, map_mul]

theorem hstar_add (x y : QOU.Hecke.IwahoriHecke K q n) :
    hstar K q n (x + y) = hstar K q n x + hstar K q n y := by
  simp [hstar, map_add]

theorem hstar_sub (x y : QOU.Hecke.IwahoriHecke K q n) :
    hstar K q n (x - y) = hstar K q n x - hstar K q n y := by
  simp [hstar, map_sub]

theorem hstar_smul (r : K) (x : QOU.Hecke.IwahoriHecke K q n) :
    hstar K q n (r • x) = r • hstar K q n x := by
  simp [hstar, map_smul]

theorem hstar_one : hstar K q n 1 = 1 := by
  simp [hstar, map_one]

theorem hstar_zero : hstar K q n 0 = 0 := by
  simp [hstar, map_zero]

theorem hstar_sum {ι : Type*} (s : Finset ι) (f : ι → QOU.Hecke.IwahoriHecke K q n) :
    hstar K q n (∑ i ∈ s, f i) = ∑ i ∈ s, hstar K q n (f i) := by
  simp [hstar, map_sum]

theorem hstar_σ (i : Fin n) : hstar K q n (σ K q n i) = σ K q n i := by
  show unop (starHom K q n (RingQuot.mkAlgHom K _ (FreeAlgebra.ι K i))) = _
  unfold starHom
  erw [RingQuot.liftAlgHom_mkAlgHom_apply]
  simp

/-- **`T_w* = T_{w⁻¹}`**, over any commutative ring. -/
theorem hstar_Tw (w : Equiv.Perm (Fin (n + 1))) :
    hstar K q n (Tw K q n w) = Tw K q n w⁻¹ := by
  induction hlw : (permCoxeterSystem n).length w using Nat.strong_induction_on generalizing w with
  | _ m ih =>
    by_cases hw : w = 1
    · subst hw; rw [Tw_one, hstar_one, inv_one, Tw_one]
    obtain ⟨i, hi⟩ := (permCoxeterSystem n).exists_leftDescent_of_ne_one hw
    rw [(permCoxeterSystem n).isLeftDescent_iff] at hi
    set s := (permCoxeterSystem n).simple i with hs
    set v := s * w with hv
    have hsw : s * v = w := by rw [hv, ← mul_assoc, (permCoxeterSystem n).simple_mul_simple_self, one_mul]
    have hsinv : s⁻¹ = s := (permCoxeterSystem n).inv_simple i
    have hlen_s : (permCoxeterSystem n).length s = 1 := (permCoxeterSystem n).length_simple i
    have hlv : (permCoxeterSystem n).length v + 1 = (permCoxeterSystem n).length w := hi
    have hsT : Tw K q n s = σ K q n i := by
      rw [hs, QOU.Hecke.Inversions.permCox_simple, QOU.Hecke.Inversions.s_eq_swap]
      have h1 := σ_mul_Tw_of_lt K q n i 1 (by simp)
      simpa using h1.symm
    -- `T_w = T_v T_s`
    have hTw : Tw K q n w = Tw K q n v * Tw K q n s := by
      rw [Tw_mul_Tw K q n v s (by rw [hsw, hlen_s]; omega), hsw]
    -- `T_s T_{v⁻¹} = T_{w⁻¹}`
    have hwinv : v⁻¹ * s = w⁻¹ := by
      rw [hv, mul_inv_rev, hsinv, mul_assoc, hs, (permCoxeterSystem n).simple_mul_simple_self,
        mul_one]
    have hlen2 : (permCoxeterSystem n).length (v⁻¹ * s) = (permCoxeterSystem n).length v⁻¹ + (permCoxeterSystem n).length s := by
      rw [hwinv, (permCoxeterSystem n).length_inv, (permCoxeterSystem n).length_inv, hlen_s]; omega
    rw [hTw, hstar_mul, hsT, hstar_σ, ← hsT, ih ((permCoxeterSystem n).length v) (by omega) v rfl,
      Tw_mul_Tw K q n s v⁻¹ hlen2, hwinv]

/-- **`*` is an involution.** It is linear and squares to the identity on the `T_w`, which
span `H`. -/
theorem hstar_hstar (x : QOU.Hecke.IwahoriHecke K q n) : hstar K q n (hstar K q n x) = x := by
  have hx : x ∈ Submodule.span K (Set.range (Tw K q n)) := by
    have h := (basisTwOfField K q n).span_eq
    rw [coe_basisTwOfField] at h
    rw [h]; trivial
  induction hx using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨w, rfl⟩ := hy
      rw [hstar_Tw, hstar_Tw, inv_inv]
  | zero => rw [hstar_zero, hstar_zero]
  | add a b _ _ ha hb => rw [hstar_add, hstar_add, ha, hb]
  | smul t a _ ha => rw [hstar_smul, hstar_smul, ha]

end QOU.BraidKnot.HeckeStarRing
