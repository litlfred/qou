import HeckeTemperleyLieb.StrandSkein
import BraidKnotOctonion.BMWAlgebra

/-!
# The Birman–Murakami–Wenzl algebra acts on the tensor powers of a self-dual object

Bean `qou-kzjb`. `isBMWRep_strand`: let `X` be its own dual in a braided monoidal category linear over a
commutative ring `K`, with `η ≫ β = r η` for a unit `r`, `β − β⁻¹ = z − z e` and `η ≫ ε = δ`. Then the
crossings `β_i` and the maps `e_i` on `X^{⊗(n+1)}` satisfy all relations of the
Birman–Murakami–Wenzl algebra, for every `n`.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.

-- Ref: [birmanwenzl1989] Trans. Amer. Math. Soc. 313 (1989) 249–273
-/

set_option autoImplicit false

universe v u

namespace QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

open CategoryTheory MonoidalCategory QOU.KohnoBCD

variable {K : Type*} [CommRing K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]
  (X : C) [ExactPairing X X] [BraidedCategory C]

/-- The crossings `β_i` on `X^{⊗(n+1)}`. -/
def crossing (X : C) (n : ℕ) (i : Fin n) : End (strandPow X (n + 1)) :=
  End.of (strand (β_ X X).hom n i)

/-- The maps `e_i` on `X^{⊗(n+1)}`: the cap on the strands `i`, `i + 1`, followed by the cup. -/
def capCupAt (X : C) [ExactPairing X X] (n : ℕ) (i : Fin n) : End (strandPow X (n + 1)) :=
  End.of (strand (capCup X) n i)

/-- **The tensor powers of a self-dual object with a skein relation carry representations of the
Birman–Murakami–Wenzl algebras.** -/
theorem isBMWRep_strand {r : Kˣ} {z δ : K} (hr : η_ X X ≫ (β_ X X).hom = (r : K) • η_ X X)
    (hδ : η_ X X ≫ ε_ X X = δ • 𝟙 (𝟙_ C))
    (hz : (β_ X X).hom - (β_ X X).inv = z • 𝟙 (X ⊗ X) - z • capCup X) (n : ℕ) :
    IsBMWRep (K := K) (A := End (strandPow X (n + 1))) n z r ((r⁻¹ : Kˣ) : K) δ
      (crossing X n) (capCupAt X n) where
  tt_far i j h := End.ext (strand_comm _ _ n i j h).symm
  te_far i j h := End.ext (strand_comm _ _ n i j h).symm
  et_far i j h := End.ext (strand_comm _ _ n i j h).symm
  ee_far i j h := End.ext (strand_comm _ _ n i j h).symm
  braid i j h := by
    have := cross_braid X n i j h
    simp only [cross_hom_eq_strand] at this
    exact End.ext (by simp only [End.mul_asHom]; exact this)
  skein i := by
    have e : (β_ X X).hom ≫ (β_ X X).hom =
        𝟙 (X ⊗ X) + z • (β_ X X).hom + (-(z * r)) • capCup X := by
      have := congrArg (· ≫ (β_ X X).hom) hz
      simp only [Preadditive.sub_comp, Iso.inv_hom_id, Linear.smul_comp, Category.id_comp,
        capCup_braiding X hr, smul_smul] at this
      rw [neg_smul, sub_eq_iff_eq_add.1 this]; abel
    refine End.ext ((strand_comp _ _ n i).trans ?_)
    rw [e, strand_add, strand_add, strand_id, strand_smul, strand_smul, neg_smul, ← sub_eq_add_neg]
    rfl
  te i := End.ext ((strand_comp _ _ n i).trans (by rw [capCup_braiding X hr, strand_smul]; rfl))
  et i := End.ext ((strand_comp _ _ n i).trans (by rw [braiding_capCup X hr, strand_smul]; rfl))
  ee i := End.ext ((strand_comp _ _ n i).trans (by
    have : capCup X ≫ capCup X = δ • capCup X := by
      simp only [capCup, Category.assoc]
      rw [← Category.assoc (η_ X X), hδ, Linear.smul_comp, Category.id_comp, Linear.comp_smul]
    rw [this, strand_smul]; rfl))
  eee i j h := End.ext (capCup_capCup X h).1
  eee' i j h := End.ext (capCup_capCup X h).2
  tte i j h := End.ext (capCup_cross_cross X h).1
  tte' i j h := End.ext (capCup_cross_cross X h).2
  ett i j h := by
    have := (cross_cross_capCup X h).1
    exact End.ext this
  ett' i j h := by
    have := (cross_cross_capCup X h).2
    exact End.ext this
  ete i j h := End.ext (strand_ete X hr h).1
  ete' i j h := End.ext (strand_ete X hr h).2

end QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
