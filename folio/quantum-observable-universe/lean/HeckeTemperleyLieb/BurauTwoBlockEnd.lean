import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Pi
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic
import HeckeTemperleyLieb.BraidGroup

/-!
# The `[2, 1]` block of `H₃(q)` as endomorphisms of `R²`

Over any commutative ring `R` with elements `q, qi`, the two endomorphisms of `R² = Fin 2 → R`

* `gen0 : (v₀, v₁) ↦ (q v₀ − qi v₁, −qi v₁)`,
* `gen1 : (v₀, v₁) ↦ (−qi v₀, −q v₀ + q v₁)`

satisfy the Hecke quadratic relation `x² = (q − qi) x + (q qi)·1` (`gen0_quad`, `gen1_quad`) and
the braid relation (`gen_braid`). They are the reduced Burau operators at `t = q²`, multiplied
by `−q⁻¹` so that their eigenvalues are `q` and `−qi`. When `q qi = 1` each is a unit with
inverse `genᵢ − (q − qi)`, and `σᵢ ↦ genᵢ` defines `burauEnd q : B₃ →* (End R²)ˣ`.

`burauEnd_natural`: a ring map `f : R → S` commutes with `burauEnd`, applied coordinatewise.
This is what lets a statement over `ℤ[q, q⁻¹]` be specialised at `q = i`.

The operators are written by their action on vectors, with no basis-indexed matrix.

-- Ref: [birman1974] J. S. Birman, Braids, Links, and Mapping Class Groups (Burau
--      representation)
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.BurauTwoBlockEnd

open QOU.MathlibExt.Braid

variable {R : Type*} [CommRing R]

/-- `σ₁` on the block `[2, 1]`. -/
def gen0 (q qi : R) : Module.End R (Fin 2 → R) where
  toFun v := ![q * v 0 - qi * v 1, -qi * v 1]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r v := by ext i; fin_cases i <;> simp <;> ring

/-- `σ₂` on the block `[2, 1]`. -/
def gen1 (q qi : R) : Module.End R (Fin 2 → R) where
  toFun v := ![-qi * v 0, -q * v 0 + q * v 1]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r v := by ext i; fin_cases i <;> simp <;> ring

@[simp] theorem gen0_apply (q qi : R) (v : Fin 2 → R) :
    gen0 q qi v = ![q * v 0 - qi * v 1, -qi * v 1] := rfl

@[simp] theorem gen1_apply (q qi : R) (v : Fin 2 → R) :
    gen1 q qi v = ![-qi * v 0, -q * v 0 + q * v 1] := rfl

/-- The generators, indexed by `Fin 2`. -/
def gen (q qi : R) : Fin 2 → Module.End R (Fin 2 → R)
  | 0 => gen0 q qi
  | 1 => gen1 q qi

theorem gen0_quad (q qi : R) :
    gen0 q qi * gen0 q qi = (q - qi) • gen0 q qi + (q * qi) • 1 := by
  ext v i; fin_cases i <;> simp <;> ring

theorem gen1_quad (q qi : R) :
    gen1 q qi * gen1 q qi = (q - qi) • gen1 q qi + (q * qi) • 1 := by
  ext v i; fin_cases i <;> simp <;> ring

theorem gen_quad (q qi : R) (i : Fin 2) :
    gen q qi i * gen q qi i = (q - qi) • gen q qi i + (q * qi) • 1 := by
  fin_cases i
  · exact gen0_quad q qi
  · exact gen1_quad q qi

theorem gen_braid (q qi : R) :
    gen0 q qi * gen1 q qi * gen0 q qi = gen1 q qi * gen0 q qi * gen1 q qi := by
  ext v i; fin_cases i <;> simp <;> ring

/-! ## Units and the braid group -/

/-- `σᵢ` as a unit, when `q qi = 1`; its inverse is `σᵢ − (q − qi)`. -/
def genUnit (q : Rˣ) (i : Fin 2) : (Module.End R (Fin 2 → R))ˣ where
  val := gen (q : R) ((q⁻¹ : Rˣ) : R) i
  inv := gen (q : R) ((q⁻¹ : Rˣ) : R) i - ((q : R) - ((q⁻¹ : Rˣ) : R)) • 1
  val_inv := by
    rw [mul_sub, mul_smul_comm, mul_one, gen_quad, Units.mul_inv, one_smul]; abel
  inv_val := by
    rw [sub_mul, smul_mul_assoc, one_mul, gen_quad, Units.mul_inv, one_smul]; abel

theorem genUnit_relators (q : Rˣ) :
    ∀ r ∈ braidRelators 2, (FreeGroup.lift (genUnit q)) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · exfalso; have := i.isLt; have := j.isLt; omega
  · have hi : i = 0 := by ext; have := i.isLt; simp at h ⊢; omega
    subst hi
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
    apply Units.ext
    simpa [genUnit, gen] using gen_braid (q : R) ((q⁻¹ : Rˣ) : R)

/-- **The `[2, 1]` Burau representation** `B₃ →* (End R²)ˣ`, `σᵢ ↦ genᵢ`. -/
def burauEnd (q : Rˣ) : BraidGroup 2 →* (Module.End R (Fin 2 → R))ˣ :=
  PresentedGroup.toGroup (genUnit_relators q)

theorem burauEnd_σ (q : Rˣ) (i : Fin 2) : burauEnd q (σ i) = genUnit q i :=
  PresentedGroup.toGroup.of _

/-! ## Naturality under ring maps -/

variable {S : Type*} [CommRing S]

theorem gen_natural (f : R →+* S) (q qi : R) (i : Fin 2) (v : Fin 2 → R) :
    gen (f q) (f qi) i (f ∘ v) = f ∘ gen q qi i v := by
  fin_cases i <;> ext k <;> fin_cases k <;> simp [gen]

/-- **A ring map commutes with the Burau representation**, applied coordinatewise. -/
theorem burauEnd_natural (f : R →+* S) (q : Rˣ) (g : BraidGroup 2) (v : Fin 2 → R) :
    ((burauEnd (Units.map (f : R →* S) q) g : Module.End S (Fin 2 → S))) (f ∘ v)
      = f ∘ ((burauEnd q g : Module.End R (Fin 2 → R)) v) := by
  -- The braids for which this holds for all `v`, together with their inverses, form a
  -- subgroup containing the generators.
  let P : BraidGroup 2 → Prop := fun g => ∀ v : Fin 2 → R,
    ((burauEnd (Units.map (f : R →* S) q) g : Module.End S (Fin 2 → S))) (f ∘ v)
      = f ∘ ((burauEnd q g : Module.End R (Fin 2 → R)) v)
  have hgen : ∀ i, P (σ i) := by
    intro i v
    have hq : (((Units.map (f : R →* S) q)⁻¹ : Sˣ) : S) = f ((q⁻¹ : Rˣ) : R) := by
      rw [← map_inv, Units.coe_map]; rfl
    have hq' : ((Units.map (f : R →* S) q : Sˣ) : S) = f (q : R) := by
      rw [Units.coe_map]; rfl
    rw [burauEnd_σ, burauEnd_σ]
    change gen ((Units.map (f : R →* S) q : Sˣ) : S) (((Units.map (f : R →* S) q)⁻¹ : Sˣ) : S) i
      (f ∘ v) = f ∘ gen (q : R) ((q⁻¹ : Rˣ) : R) i v
    rw [hq, hq']
    exact gen_natural f (q : R) ((q⁻¹ : Rˣ) : R) i v
  have hmul : ∀ g h, P g → P h → P (g * h) := by
    intro g h hg hh v
    simp only [map_mul, Units.val_mul, Module.End.mul_apply]
    rw [hh, hg]
  have hinv : ∀ g, P g → P g⁻¹ := by
    intro g hg v
    have key := hg (((burauEnd q g⁻¹ : Module.End R (Fin 2 → R))) v)
    have h1 : ((burauEnd q g : Module.End R (Fin 2 → R)))
        (((burauEnd q g⁻¹ : Module.End R (Fin 2 → R))) v) = v := by
      rw [← Module.End.mul_apply, ← Units.val_mul, ← map_mul, mul_inv_cancel, map_one,
        Units.val_one, Module.End.one_apply]
    rw [h1] at key
    rw [← key, ← Module.End.mul_apply, ← Units.val_mul, ← map_mul, inv_mul_cancel, map_one,
      Units.val_one, Module.End.one_apply]
  have hall : ∀ g, P g := by
    intro g
    induction g using QuotientGroup.induction_on with
    | H x =>
      induction x using FreeGroup.induction_on with
      | one => intro v; erw [map_one, map_one]; rfl
      | of i => exact hgen i
      | inv_of i hi => exact hinv _ hi
      | mul x y hx hy => exact hmul _ _ hx hy
  exact hall g v

end QOU.HeckeTemperleyLieb.BurauTwoBlockEnd
