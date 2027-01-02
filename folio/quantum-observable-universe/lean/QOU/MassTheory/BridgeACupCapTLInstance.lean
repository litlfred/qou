import QOU.MassTheory.BridgeACupCapTL
import HeckeTemperleyLieb.TLRectBraided

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The cup-cap TL theorem applied to the Temperley–Lieb category

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §2e (bean `qou-xp08`).

`BridgeACupCapTL.loopValue_cupCap` assumes a `K`-linear braided category, a self-dual object `V`
with loop value `η ≫ ε = d • 𝟙`, a Kauffman-form braiding `β_{V,V} = a + b e` with `b` a unit,
and that `Eᵢ − Eᵢ₊₁` is faithful on scalars. All of these hold in the Temperley–Lieb category
`TLCat K δ` (`HeckeTemperleyLieb.TLRect*`) with the Kauffman braiding `kaufBraided A hδ`,
`δ = −(A² + A⁻²)`, at the one-strand object, over any commutative ring:

* `tl_loop`: `η ≫ ε = δ • 𝟙` (a closed loop);
* `tl_cupCap`: the cup-cap `ε ≫ η` is the generator `U₀` on two strands;
* `tl_skein`: `β_{1,1} = A • 1 + A⁻¹ • e` (the definition of the Kauffman crossing);
* `tl_faithful`: `k • (E₀ − E₁) = 0 → k = 0` on three strands (`E₀`, `E₁` are distinct diagrams);
* `tl_loopValue`: so `loopValue_cupCap` applies, and returns `d = q + t` with `q = −A²`,
  `t = −A⁻²`, which is the Kauffman loop value `δ = −(A² + A⁻²)` it started from.

So the hypotheses of `loopValue_cupCap` are consistent and met by the TL category itself.
No measured value; `K` any commutative ring; no field, no fraction.

-- Ref: [kauffman1987] State models and the Jones polynomial.
-/

namespace QOU.MassTheory.BridgeACupCapTLInstance

open CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.TLRect
open QOU.MassTheory.BridgeAHeckeTypeFromFusion QOU.MassTheory.BridgeAHeckeNStrand
  QOU.MassTheory.BridgeACupCapTL

variable {K : Type} [CommRing K] {δ : K}

/-- The loop: cup then cap on one strand is `δ` times the identity of the unit. -/
theorem tl_loop :
    η_ (obj δ 1) (obj δ 1) ≫ ε_ (obj δ 1) (obj δ 1) = δ • 𝟙 (𝟙_ (TLCat K δ)) :=
  cupH_capH 0

/-- The cup-cap `ε ≫ η` on two strands is the generator `U₀`. -/
theorem tl_cupCap : cupCap (obj δ 1) = Uh (δ := δ) 2 0 (by omega) := by
  show capH (δ := δ) 0 ≫ cupH 0 = _
  rw [capH_cupH, toEnd_e]
  rfl

/-- On three strands the first cup-cap is `U₀` and the second is `U₁`. -/
theorem tl_E0 :
    cupCapNE (obj δ 1) 1 0 = End.of (Uh (δ := δ) 3 0 (by omega)) := by
  refine congrArg End.of (?_ : cupCapN (obj δ 1) 1 0 = _)
  show (α_ (obj δ 1) (obj δ 1) (obj δ 1)).inv ≫ cupCap (obj δ 1) ▷ obj δ 1 ≫
    (α_ (obj δ 1) (obj δ 1) (obj δ 1)).hom = _
  rw [assoc_one_inv, assoc_one_hom, tl_cupCap, ← Uh_succ (N := 2) (i := 0) (by omega)]
  erw [Category.id_comp, Category.comp_id]

theorem tl_E1 :
    cupCapNE (obj δ 1) 1 1 = End.of (Uh (δ := δ) 3 1 (by omega)) := by
  refine congrArg End.of (?_ : cupCapN (obj δ 1) 1 1 = _)
  show obj δ 1 ◁ cupCap (obj δ 1) = _
  rw [Uh_eq_wl 1]
  rfl

/-- `E₀ − E₁` is faithful on scalars: evaluate at the diagram `U₀`. -/
theorem tl_faithful (k : K) :
    k • (cupCapNE (obj δ 1) 1 0 - cupCapNE (obj δ 1) 1 (0 + 1)) = 0 → k = 0 := by
  intro h
  rw [tl_E0, tl_E1] at h
  have h0 := congrFun (congrArg End.asHom h) (U 3 0 (by omega))
  have hne : U 3 0 (by omega) ≠ U 3 1 (by omega) := fun he => by
    have := congrArg (fun d => d.w) he
    revert this; decide
  change k * ((dg (δ := δ) (U 3 0 (by omega))) (U 3 0 (by omega)) -
    (dg (δ := δ) (U 3 1 (by omega))) (U 3 0 (by omega))) = 0 at h0
  rw [dg_apply, dg_apply, if_pos rfl, if_neg hne, sub_zero, mul_one] at h0
  exact h0

section Braided

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

/-- The Kauffman braiding is of Kauffman form `β = A • 1 + A⁻¹ • e` on one strand over one. -/
theorem tl_skein :
    letI := kaufBraided A hδ
    braidEnd (obj δ 1) = (A : K) • 1 + ((A⁻¹ : Kˣ) : K) • cupCapE (obj δ 1) := by
  letI := kaufBraided A hδ
  show End.of (β_ (obj δ 1) (obj δ 1)).hom = _
  rw [kaufBraided_one_one, kauf,
    show cupCapE (obj δ 1) = End.of (Uh (δ := δ) 2 0 (by omega)) from congrArg End.of tl_cupCap]
  rfl

/-- **The hypotheses of `loopValue_cupCap` hold in the TL category**, and it returns the
Kauffman loop value: with `a = A`, `b = A⁻¹`, `d = δ = q + t`, `q = −A²`, `t = −A⁻²`. -/
theorem tl_loopValue (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    letI := kaufBraided A hδ
    ∃ ha : IsUnit (A : K), (-(A : K) * ↑(A⁻¹)⁻¹) * (-((A⁻¹ : Kˣ) : K) * ↑ha.unit⁻¹) = 1 ∧
      δ = -(A : K) * ↑(A⁻¹)⁻¹ + -((A⁻¹ : Kˣ) : K) * ↑ha.unit⁻¹ ∧
      ∀ E : End (tpow (obj δ 1) 2),
        (A : K) • (1 : End (tpow (obj δ 1) 2)) + ((A⁻¹ : Kˣ) : K) • E =
          (-((A⁻¹ : Kˣ) : K)) • ((-(A : K) * ↑(A⁻¹)⁻¹) • 1 - E) := by
  letI := kaufBraided A hδ
  exact loopValue_cupCap (obj δ 1) δ (A : K) A⁻¹ tl_loop (tl_skein A hδ) 1 0 le_rfl tl_faithful

/-- Read off: `q = −A²`, `t = −A⁻²`, and the forced loop value is `δ = −(A² + A⁻²)`. -/
theorem tl_loopValue_eq : -(A : K) * ↑(A⁻¹)⁻¹ = -(A : K) ^ 2 := by
  rw [inv_inv]; ring

end Braided

/-- Non-vacuity over `ℚ` at `A = 2`: every hypothesis of `loopValue_cupCap` is discharged, with
`δ = −(2² + 2⁻²)`. -/
example : ∃ ha : IsUnit (2 : ℚ), (-(2 : ℚ) * 2) * (-(1 / 2 : ℚ) * ↑ha.unit⁻¹) = 1 := by
  obtain ⟨ha, h1, -, -⟩ := tl_loopValue (K := ℚ) (Units.mk0 (2 : ℚ) two_ne_zero) rfl
  refine ⟨ha, ?_⟩
  simpa using h1

end QOU.MassTheory.BridgeACupCapTLInstance
