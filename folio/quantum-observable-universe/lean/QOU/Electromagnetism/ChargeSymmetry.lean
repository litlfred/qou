import QOU.Electromagnetism.GenericChargeVertex
import QOU.PreTranscription.T0RingFree

/-!
# The charge symmetry as the stabiliser of the vacuum, and observation as conjugation

A tensor automorphism `g` of a transcription acts on one weight by a unit `t` and on the charge line by a unit `z`, so on a state of charge
`x = (x₁, x₂)` by `t ^ x₁ * z ^ x₂`. The charge symmetry is what fixes the vacuum. It is not the photon, which is the class of the element
`1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`; conjugation by the charge symmetry leaves that element alone, as it does every process.

* `one_parameter`: for a vacuum charge `h` with coprime entries the pairs `(t, z)` that fix the vacuum are one parameter `s`.
* `acts_by_det`: on a state `x` this parameter acts by `s ^ det (h, x)`.
* `det_matter`: on matter the determinant counts the upper letters of `V` minus a third of the strands `W`.
* `quantum_stabiliser`: for `1 - q` a unit the stabiliser in the quantum group has nothing else. `classical_extra`: at `q = 1` it has.
* `fixes_iff_natural`, `natural_comp`, `natural_tensor`: fixing the vacuum is the same as being natural for it as a new process.
* `lens_process`, `lens_through_vacuum`, `lens_bent`, `lens_charge`, `lens_tangent`: conjugation leaves processes alone, cuts nothing, is the
  action on the bent strand, sees the change of charge, and is the commutator to first order.
* `clock_tensor_iff`, `line_turn_moves_vacuum`: no turn of the clock and no turn of the line is a charge symmetry.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory
open QOU.Electromagnetism.GenericChargeVertex

namespace QOU.Electromagnetism.ChargeSymmetry

section Torus

variable {U : Type*} [CommGroup U]

/-- **One weight and one line leave one parameter.** The pairs `(t, z)` that act as `1` on the vacuum's charge `h` are `(s ^ (-h₂), s ^ h₁)` for
exactly one `s`, if the entries of `h` are coprime. -/
theorem one_parameter (h : ℤ × ℤ) (hc : IsCoprime h.1 h.2) (t z : U) :
    t ^ h.1 * z ^ h.2 = 1 ↔ ∃! s : U, t = s ^ (-h.2) ∧ z = s ^ h.1 := by
  obtain ⟨a, b, hab⟩ := hc
  constructor
  · intro e
    have e1 : t ^ h.1 = z ^ (-h.2) := by rw [zpow_neg]; exact eq_inv_of_mul_eq_one_left e
    have e2 : z ^ h.2 = t ^ (-h.1) := by rw [zpow_neg]; exact eq_inv_of_mul_eq_one_right e
    refine ⟨z ^ a * t ^ (-b), ⟨?_, ?_⟩, ?_⟩
    · calc t = (t ^ h.1) ^ a * t ^ (b * h.2) := by rw [← zpow_mul, ← zpow_add, mul_comm h.1, hab, zpow_one]
        _ = _ := by rw [e1, mul_zpow, ← zpow_mul, ← zpow_mul, ← zpow_mul]; congr 2 <;> ring
    · calc z = z ^ (a * h.1) * (z ^ h.2) ^ b := by rw [← zpow_mul, ← zpow_add, mul_comm h.2, hab, zpow_one]
        _ = _ := by rw [e2, mul_zpow, ← zpow_mul, ← zpow_mul, ← zpow_mul]; congr 2; ring
    · rintro s ⟨rfl, rfl⟩
      rw [← zpow_mul, ← zpow_mul, ← zpow_add, show h.1 * a + -h.2 * -b = 1 by linear_combination hab, zpow_one]
  · rintro ⟨s, ⟨rfl, rfl⟩, -⟩
    rw [← zpow_mul, ← zpow_mul, ← zpow_add, show -h.2 * h.1 + h.1 * h.2 = 0 by ring, zpow_zero]

/-- **The charge symmetry acts on a state by the determinant with the vacuum's charge.** -/
theorem acts_by_det (h x : ℤ × ℤ) (s : U) : (s ^ (-h.2)) ^ x.1 * (s ^ h.1) ^ x.2 = s ^ detCharge h x := by
  rw [← zpow_mul, ← zpow_mul, ← zpow_add, detCharge]; congr 1; ring

end Torus

/-- **Charge counts letters.** A matter state with `i` strands `W` and `j` strands `V`, `m` of them on the upper letter, has weight `2 m - j` and
line charge `k (3 j - 2 i)`. With the vacuum `(-1, 3 k)` its determinant is `-2 k (3 m - i)`. -/
theorem det_matter (k i j m : ℤ) : detCharge (-1, 3 * k) (2 * m - j, k * (3 * j - 2 * i)) = -(2 * k) * (3 * m - i) := by
  rw [detCharge]; ring

section Quantum

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **For `1 - q` a unit nothing but the charge symmetry fixes the vacuum.** Let `a, b, c, d` satisfy the relations of the quantum group of `V` used here and let `w`, the
action on the line, commute with `c`. If the lower letter times the line is fixed, `b w = 0` and `d w = 1`, and `1 - q` is a unit, then `b = c = 0` and `a = w`. -/
theorem quantum_stabiliser (q : R) (hq : IsUnit (1 - q)) (a b c d w : A) (hac : a * c = q • (c * a)) (hdet : a * d - q • (b * c) = 1)
    (hw : w * c = c * w) (hwd : w * d = 1) (hb : b * w = 0) (hd : d * w = 1) : b = 0 ∧ c = 0 ∧ a = w := by
  have b0 : b = 0 := by rw [← mul_one b, ← hwd, ← mul_assoc, hb, zero_mul]
  have aw : a = w := by
    rw [b0, zero_mul, smul_zero, sub_zero] at hdet
    rw [← mul_one a, ← hd, ← mul_assoc, hdet, one_mul]
  refine ⟨b0, ?_, aw⟩
  have h1 : (1 - q) • (c * w) = 0 := by
    rw [aw, hw] at hac
    rw [sub_smul, one_smul, sub_eq_zero]
    exact hac
  have h2 : c * w = 0 := by
    obtain ⟨v, hv⟩ := hq
    rw [← one_smul R (c * w), ← v.inv_mul, mul_smul, hv, h1, smul_zero]
  rw [← mul_one c, ← hwd, ← mul_assoc, h2, zero_mul]

/-- **At `q = 1` more is left**: every `c` occurs in a solution of the same relations. -/
theorem classical_extra (c : A) : ∃ a b d w : A, a * c = (1 : R) • (c * a) ∧ a * d - (1 : R) • (b * c) = 1 ∧ w * c = c * w ∧ w * d = 1 ∧
    b * w = 0 ∧ d * w = 1 := ⟨1, 0, 1, 1, by simp⟩

end Quantum

universe v v' u u'

section Lens

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {D : Type u'} [Category.{v'} D] [MonoidalCategory D]

/-- **Fixing the vacuum is being natural for it.** A tensor automorphism fixes `h : τ(1) ⟶ τ(H)` exactly if it commutes with `h` as with a process. -/
theorem fixes_iff_natural (τ : C ⥤ D) [τ.Monoidal] (g : τ ≅ τ) [NatTrans.IsMonoidal g.hom] {H : C} (h : τ.obj (𝟙_ C) ⟶ τ.obj H) :
    h ≫ g.hom.app H = h ↔ h ≫ g.hom.app H = g.hom.app (𝟙_ C) ≫ h := by
  rw [(QOU.PreTranscription.T0RingFree.monoidalAut_app_unit_eq_id τ g).1, Category.id_comp]

omit [MonoidalCategory D] in
/-- What commutes with `g` is closed under composition. -/
theorem natural_comp {X Y Z : D} {gX : X ⟶ X} {gY : Y ⟶ Y} {gZ : Z ⟶ Z} {f : X ⟶ Y} {f' : Y ⟶ Z} (hf : f ≫ gY = gX ≫ f)
    (hf' : f' ≫ gZ = gY ≫ f') : (f ≫ f') ≫ gZ = gX ≫ f ≫ f' := by
  rw [Category.assoc, hf', ← Category.assoc, hf, Category.assoc]

/-- What commutes with `g` is closed under placing side by side. -/
theorem natural_tensor {X Y X' Y' : D} {gX : X ⟶ X} {gY : Y ⟶ Y} {gX' : X' ⟶ X'} {gY' : Y' ⟶ Y'} {f : X ⟶ Y} {f' : X' ⟶ Y'}
    (hf : f ≫ gY = gX ≫ f) (hf' : f' ≫ gY' = gX' ≫ f') : (f ⊗ₘ f') ≫ (gY ⊗ₘ gY') = (gX ⊗ₘ gX') ≫ (f ⊗ₘ f') := by
  rw [tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, hf, hf']

omit [MonoidalCategory C] [MonoidalCategory D] in
/-- **The lens does not change a process of the universe.** -/
theorem lens_process (τ : C ⥤ D) (g : τ ≅ τ) {X Y : C} (f : X ⟶ Y) : g.inv.app X ≫ τ.map f ≫ g.hom.app Y = τ.map f := by
  rw [g.hom.naturality, ← Category.assoc, g.inv_hom_id_app, Category.id_comp]

omit [MonoidalCategory D] in
/-- **The lens cuts no strand**: the image passes through the vacuum, or any object `Z`, exactly if the operator did. -/
theorem lens_through_vacuum {X Y Z : D} (a : X ≅ X) (c : Y ≅ Y) (f : X ⟶ Y) :
    (∃ (i : X ⟶ Z) (j : Z ⟶ Y), a.inv ≫ f ≫ c.hom = i ≫ j) ↔ ∃ (i : X ⟶ Z) (j : Z ⟶ Y), f = i ≫ j := by
  constructor
  · rintro ⟨i, j, e⟩
    refine ⟨a.hom ≫ i, j ≫ c.inv, ?_⟩
    rw [Category.assoc, ← Category.assoc i, ← e]; simp
  · rintro ⟨i, j, rfl⟩
    exact ⟨a.inv ≫ i, j ≫ c.hom, by simp⟩

/-- **Bending the strand.** If the cup is fixed by `a` on the strand and `b` on its dual, as for every tensor automorphism, then acting on the bent operator
by `c ⊗ b` is bending the conjugated operator. -/
theorem lens_bent {X Xd Y : D} (a : X ≅ X) (b : Xd ⟶ Xd) (c : Y ⟶ Y) (cup : 𝟙_ D ⟶ X ⊗ Xd) (hcup : cup ≫ (a.hom ⊗ₘ b) = cup) (f : X ⟶ Y) :
    (cup ≫ f ▷ Xd) ≫ (c ⊗ₘ b) = cup ≫ (a.inv ≫ f ≫ c) ▷ Xd := by
  conv_rhs => rw [← hcup]
  rw [Category.assoc, Category.assoc, ← tensorHom_id, ← tensorHom_id, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom]
  simp

/-- The cup of a process fixes itself in this sense. -/
theorem cup_fixed (τ : C ⥤ D) [τ.Monoidal] (g : τ ≅ τ) [NatTrans.IsMonoidal g.hom] {X Xd : C} (cup : 𝟙_ C ⟶ X ⊗ Xd) :
    (Functor.LaxMonoidal.ε τ ≫ τ.map cup ≫ Functor.OplaxMonoidal.δ τ X Xd) ≫ (g.hom.app X ⊗ₘ g.hom.app Xd) =
      Functor.LaxMonoidal.ε τ ≫ τ.map cup ≫ Functor.OplaxMonoidal.δ τ X Xd := by
  have h1 : Functor.OplaxMonoidal.δ τ X Xd ≫ (g.hom.app X ⊗ₘ g.hom.app Xd) = g.hom.app (X ⊗ Xd) ≫ Functor.OplaxMonoidal.δ τ X Xd := by
    rw [← cancel_epi (Functor.LaxMonoidal.μ τ X Xd), ← Category.assoc, Functor.Monoidal.μ_δ, Category.id_comp, ← Category.assoc,
      NatTrans.IsMonoidal.tensor, Category.assoc, Functor.Monoidal.μ_δ, Category.comp_id]
  rw [Category.assoc, Category.assoc, h1, ← Category.assoc (τ.map cup), g.hom.naturality, Category.assoc,
    (QOU.PreTranscription.T0RingFree.monoidalAut_app_unit_eq_id τ g).1, Category.id_comp]

end Lens

/-- **The lens sees the change of charge.** Let `U` act on the states `M` and `N`, and let `gM` and `f` commute with this action. If `gM` takes `v` to
`s ^ m` times `v` and `gN` takes `f v` to `s ^ n` times `f v`, for `gN` commuting too, the conjugated operator takes `v` to `s ^ (n - m)` times `f v`. -/
theorem lens_charge {U M N : Type*} [CommGroup U] [MulAction U M] [MulAction U N] (gM : M ≃ M) (gN : N → N) (f : M → N)
    (hM : ∀ (u : U) x, gM (u • x) = u • gM x) (hN : ∀ (u : U) x, gN (u • x) = u • gN x) (hU : ∀ (u : U) x, f (u • x) = u • f x)
    (s : U) (m n : ℤ) (v : M) (hv : gM v = s ^ m • v) (hf : gN (f v) = s ^ n • f v) : gN (f (gM.symm v)) = s ^ (n - m) • f v := by
  have h : gM.symm v = s ^ (-m) • v := by
    rw [Equiv.symm_apply_eq, hM, hv, smul_smul, ← zpow_add, neg_add_cancel, zpow_zero, one_smul]
  rw [h, hU, hN, hf, smul_smul, ← zpow_add, neg_add_eq_sub]

/-- **The tangent of the lens is the commutator.** -/
theorem lens_tangent {A : Type*} [Ring A] (ε D f : A) (h2 : ε * ε = 0) (hD : ε * D = D * ε) (hf : ε * f = f * ε) :
    (1 + ε * D) * f * (1 - ε * D) = f + ε * (D * f - f * D) ∧ (1 + ε * D) * (1 - ε * D) = 1 := by
  have k : ∀ x y : A, ε * x * (ε * y) = ε * ε * (x * y) + ε * (x * ε - ε * x) * y := fun x y => by noncomm_ring
  have e1 : ε * D * (ε * D) = 0 := by rw [k, h2, hD]; simp
  have e2 : ε * (D * f) * (ε * D) = 0 := by
    have e : D * f * ε = ε * (D * f) := by rw [mul_assoc, ← hf, ← mul_assoc, ← hD, mul_assoc]
    rw [k, h2, e]; simp
  constructor
  · calc (1 + ε * D) * f * (1 - ε * D) = f + ε * (D * f) - f * ε * D - ε * (D * f) * (ε * D) := by noncomm_ring
      _ = _ := by rw [e2, ← hf]; noncomm_ring
  · calc (1 + ε * D) * (1 - ε * D) = 1 - ε * D * (ε * D) := by noncomm_ring
      _ = 1 := by rw [e1, sub_zero]

section Clock

/-- **The clock is not a tensor automorphism.** By the balancing law the time of a pair is the meeting `m` of the two after their own times. It is the product
of the two times exactly if the meeting takes no time. -/
theorem clock_tensor_iff {D : Type u'} [Category.{v'} D] [MonoidalCategory D] {X Y : D} (tX : X ≅ X) (tY : Y ≅ Y) (t : X ⊗ Y ⟶ X ⊗ Y) (m : X ⊗ Y ⟶ X ⊗ Y)
    (h : t = (tX.hom ⊗ₘ tY.hom) ≫ m) : t = (tX.hom ⊗ₘ tY.hom) ↔ m = 𝟙 _ := by
  subst h
  constructor
  · intro e
    have : (tX.inv ⊗ₘ tY.inv) ≫ (tX.hom ⊗ₘ tY.hom) ≫ m = (tX.inv ⊗ₘ tY.inv) ≫ (tX.hom ⊗ₘ tY.hom) := by rw [e]
    simpa using this
  · rintro rfl; simp

/-- **No turn of the line fixes the vacuum.** `n` turns of `L` go around the line charge `c` by `u ^ (2 n c)` and around the strand by a root `l` with
`l ^ 2 = 1`. If `u` has infinite order and `c ≠ 0`, the vacuum is fixed only for `n = 0`. -/
theorem line_turn_moves_vacuum {U : Type*} [CommGroup U] (u l : U) (hu : ∀ m : ℤ, u ^ m = 1 → m = 0) (hl : l ^ (2 : ℤ) = 1) (n c : ℤ) (hc : c ≠ 0)
    (h : l ^ n * u ^ (2 * n * c) = 1) : n = 0 := by
  have h2 : u ^ (4 * n * c) = 1 := by
    have := congrArg (· ^ (2 : ℤ)) h
    simp only [mul_zpow, one_zpow] at this
    rw [← zpow_mul, mul_comm n, zpow_mul, hl, one_zpow, one_mul, ← zpow_mul] at this
    rw [← this]; congr 1; ring
  have := hu _ h2
  simpa [hc] using this

end Clock

end QOU.Electromagnetism.ChargeSymmetry
