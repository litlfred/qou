import MathlibExt.DualQuasiBialgebra.ComoduleCategory
import MathlibExt.ForceDegree
import Mathlib.Data.ZMod.Basic

/-!
# Every root of unity of order `gcd k l` occurs as a meeting of two lines

Here `k` and `l` are numbers of copies that become trivial, not degrees of exterior powers: the two objects are
lines. `StrandsSplit.meet_gcd` needs only such trivial copies (volume forms), and bounds the meeting by
`r ^ gcd k l = 1`. Every unit `r` of a commutative ring with this property occurs. The category is that of modules
graded by `ℤ/k × ℤ/l`, the comodules over the group algebra, and the crossing is a pairing of the two cyclic groups.

* `exists_pairing`: a pairing of `ℤ/k` and `ℤ/l` with the value `r` on the generators.
* `every_root_occurs`: `k` copies of the line of degree `(1, 0)` are trivial, `l` copies of the line of degree
  `(0, 1)` are trivial, and the double braiding of the two lines is `r`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra

namespace MathlibExt.StrandsSplit

open MathlibExt.ForceOfAStrand

universe u

/-- A pairing of `ℤ/k` and `ℤ/l` takes any value `r` with `r ^ gcd k l = 1` on the two generators. -/
theorem exists_pairing {A : Type*} [CommGroup A] {k l : ℕ} {r : A} (h : r ^ Nat.gcd k l = 1) :
    ∃ χ : ZMod k →+ ZMod l →+ Additive A, χ 1 1 = Additive.ofMul r := by
  have hk : r ^ k = 1 := by obtain ⟨a, ha⟩ := Nat.gcd_dvd_left k l; rw [ha, pow_mul, h, one_pow]
  have hl : r ^ l = 1 := by obtain ⟨a, ha⟩ := Nat.gcd_dvd_right k l; rw [ha, pow_mul, h, one_pow]
  let ψ : ZMod l →+ Additive A := ZMod.lift l ⟨zmultiplesHom _ (Additive.ofMul r), by
    rw [zmultiplesHom_apply, natCast_zsmul, ← ofMul_pow, hl, ofMul_one]⟩
  have ψ1 : ψ 1 = Additive.ofMul r := by
    have := ZMod.lift_coe l ⟨zmultiplesHom _ (Additive.ofMul r), by
      rw [zmultiplesHom_apply, natCast_zsmul, ← ofMul_pow, hl, ofMul_one]⟩ 1
    simpa using this
  have kψ : zmultiplesHom (ZMod l →+ Additive A) ψ k = 0 := by
    rw [zmultiplesHom_apply, natCast_zsmul]
    ext x
    obtain ⟨n, rfl⟩ := ZMod.intCast_surjective x
    have : ((n : ZMod l)) = n • (1 : ZMod l) := by simp
    rw [AddMonoidHom.nsmul_apply, this, map_zsmul, ψ1, ← natCast_zsmul, smul_comm, natCast_zsmul, ← ofMul_pow, hk,
      ofMul_one, smul_zero, AddMonoidHom.zero_apply]
  refine ⟨ZMod.lift k ⟨_, kψ⟩, ?_⟩
  have := ZMod.lift_coe k ⟨_, kψ⟩ 1
  rw [Int.cast_one] at this
  rw [this, zmultiplesHom_apply, one_zsmul, ψ1]

variable {R : Type u} [CommRing R] {G : Type} [CommMonoid G]

/-- The constant cocycle. -/
abbrev one₃ (R : Type u) [CommRing R] (G : Type) [CommMonoid G] : UnitCocycle₃ G R :=
  .ofCochain ⟨fun _ _ => 1, fun _ => rfl, fun _ => rfl⟩

theorem one₃_apply (x y z : G) : one₃ R G x y z = 1 := by
  change UnitCochain.assoc _ x y z = 1
  simp [UnitCochain.assoc]

/-- A crossing of graded modules from a pairing. -/
def pairing (χ : G →* G →* Rˣ) : QuasiBicharacter (one₃ R G) where
  toFun x y := χ x y
  mul_left x y z := by
    rw [map_mul, MonoidHom.mul_apply]
    exact ((congrArg _ (by simp [one₃_apply])).trans (_root_.mul_one _)).symm
  mul_right x y z := by
    rw [map_mul, mul_comm (χ x y)]
    exact ((congrArg _ (by simp [one₃_apply])).trans (_root_.mul_one _)).symm

/-- The coaction `a ↦ a ⊗ g` on a line. -/
noncomputable def lineCoaction (R : Type u) [CommRing R] (g : G) : Coaction R (MonoidAlgebra R G) R where
  ρ := (TensorProduct.mk R R (MonoidAlgebra R G)).flip (δ R g)
  coassoc a := by
    change a ⊗ₜ[R] (δ R g ⊗ₜ[R] δ R g) = a ⊗ₜ[R] Coalgebra.comul (R := R) (δ R g)
    rw [(groupLike_δ g).1]
  rid_counit a := by
    change Coalgebra.counit (R := R) (δ R g) • a = a
    rw [(groupLike_δ g).2, one_smul]

/-- The line of degree `g`. -/
noncomputable def line (g : G) : Comod (ofGroupCocycle (one₃ R G)) := ⟨R, lineCoaction R g⟩

theorem covariant_mul (g h : G) :
    (tens (ofGroupCocycle (one₃ R G)) (lineCoaction R g) (lineCoaction R h)).Covariant (lineCoaction R (g * h))
      (TensorProduct.lid R R).toLinearMap (CoalgHom.id R (MonoidAlgebra R G)) := fun t => by
  induction t with
  | add a b ha hb => rw [map_add, map_add, map_add, map_add, ha, hb]
  | tmul a b =>
    change (a • b) ⊗ₜ[R] δ R (g * h) = (a • b) ⊗ₜ[R] groupMul R G (δ R g ⊗ₜ δ R h)
    rw [groupMul_δ]

/-- Degrees multiply. -/
noncomputable def lineTensor (g h : G) : line (R := R) g ⊗ line h ≅ line (g * h) :=
  Comod.isoMk (TensorProduct.lid R R) (covariant_mul g h)

theorem covariant_one : (lineCoaction R (1 : G)).Covariant (unitCoaction (ofGroupCocycle (one₃ R G)))
    (LinearEquiv.refl R R).toLinearMap (CoalgHom.id R (MonoidAlgebra R G)) := fun _ => rfl

/-- The line of degree `1` is the unit. -/
noncomputable def lineOne : line (R := R) (1 : G) ≅ 𝟙_ (Comod (ofGroupCocycle (one₃ R G))) :=
  Comod.isoMk (LinearEquiv.refl R R) covariant_one

/-- `n` copies of a line. -/
noncomputable def lineCopies (g : G) : ∀ n : ℕ,
    copies (line (R := R) g) n ≅ line (g ^ n)
  | 0 => lineOne.symm ≪≫ eqToIso (by rw [pow_zero])
  | n + 1 => whiskerLeftIso _ (lineCopies g n) ≪≫ lineTensor g _ ≪≫ eqToIso (by rw [pow_succ'])

/-- Two lines cross by the value of the pairing. -/
theorem braid_line (χ : G →* G →* Rˣ) (g h : G) (a b : R) :
    braidEquiv (lineCoaction R g) (lineCoaction R h) (quasitriangularOfGroup (pairing χ)) (a ⊗ₜ[R] b) =
      (χ g h : R) • (b ⊗ₜ[R] a) := by
  change TensorProduct.comm R R R ((units₂ (pairing χ).toFun).1 (δ R g ⊗ₜ δ R h) • (a ⊗ₜ[R] b)) = _
  rw [units₂_δ, map_smul]
  rfl

/-- **Every root occurs.** For a unit `r` with `r ^ gcd k l = 1` there are a braiding of the graded modules and
lines `V`, `W` with `k`, respectively `l`, copies trivial, whose double braiding is multiplication by `r`. -/
theorem every_root_occurs {k l : ℕ} {r : Rˣ} (h : r ^ Nat.gcd k l = 1) :
    ∃ (χ : Multiplicative (ZMod k × ZMod l) →* Multiplicative (ZMod k × ZMod l) →* Rˣ)
      (V W : Comod (ofGroupCocycle (one₃ R (Multiplicative (ZMod k × ZMod l))))),
      Nonempty (copies V k ≅ 𝟙_ _) ∧ Nonempty (copies W l ≅ 𝟙_ _) ∧
        letI := Comod.braided (quasitriangularOfGroup (pairing χ))
        ∀ t, ((β_ V W).hom ≫ (β_ W V).hom).lin t = (r : R) • t := by
  obtain ⟨p, hp⟩ := exists_pairing h
  let χ : Multiplicative (ZMod k × ZMod l) →* Multiplicative (ZMod k × ZMod l) →* Rˣ :=
    MonoidHom.mk' (fun x => MonoidHom.mk' (fun y => (p x.toAdd.1 y.toAdd.2).toMul) fun y z => by
      change (p _ (_ + _)).toMul = _; rw [map_add]; rfl) fun x y => by
        ext z; change ((p (_ + _) _).toMul : R) = _; rw [map_add]; rfl
  have t : ∀ {n : ℕ} {g : Multiplicative (ZMod k × ZMod l)}, g ^ n = 1 →
      Nonempty (copies (line (R := R) g) n ≅ 𝟙_ _) := fun {n g} e =>
    ⟨lineCopies g n ≪≫ eqToIso (by rw [e]) ≪≫ lineOne⟩
  refine ⟨χ, line (.ofAdd (1, 0)), line (.ofAdd (0, 1)), t ?_, t ?_, fun x => ?_⟩
  · rw [← ofAdd_nsmul]; simp
  · rw [← ofAdd_nsmul]; simp
  · have a : χ (.ofAdd (1, 0)) (.ofAdd (0, 1)) = r := congrArg Additive.toMul hp
    have b : χ (.ofAdd (0, 1)) (.ofAdd (1, 0)) = 1 := by
      change (p 0 0).toMul = 1; rw [map_zero]; rfl
    have e : ∀ x : R ⊗[R] R, braidEquiv (lineCoaction R (.ofAdd (0, 1))) (lineCoaction R (.ofAdd (1, 0)))
        (quasitriangularOfGroup (pairing χ)) (braidEquiv (lineCoaction R (.ofAdd (1, 0)))
          (lineCoaction R (.ofAdd (0, 1))) (quasitriangularOfGroup (pairing χ)) x) = (r : R) • x := fun x => by
      induction x with
      | add x y hx hy => rw [map_add, map_add, hx, hy, smul_add]
      | tmul x y => rw [braid_line, map_smul, braid_line, a, b, Units.val_one, one_smul]
    exact e x

end MathlibExt.StrandsSplit
