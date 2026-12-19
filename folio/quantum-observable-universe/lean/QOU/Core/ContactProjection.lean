import QOU.Core.QExtDerivUniversal

/-!
# QOU.ContactProjection — the contact projection `π_V = Θ_A ∧ ι_ξ`, categorically

Serves `prop:categorical-q-ext-deriv-exists`, `prop:categorical-q-ext-deriv-unique`
and the clause of `def:categorical-reeb` that the normalisation `Θ_A(ξ) = 1`
makes `π_V` idempotent.

`QOU.QExtDeriv` proves the universal property of `d_q` for an arbitrary
idempotent `π_V`. Here `π_V` is built from contact data and its idempotency is
proved, so the two propositions need no idempotency hypothesis.

In an `R`-linear preadditive category take an object `Y` (the forms) and two
endomorphisms: the contraction `ι = ι_ξ` and the wedge `θ = Θ_A ∧ ·`. They obey

* `ι ∘ ι = 0`, and
* the Cartan relation `ι ∘ θ + θ ∘ ι = 1`,

which is the graded Leibniz rule of `ι_ξ` on `Θ_A ∧ ·`,
`ι_ξ(Θ_A ∧ β) = Θ_A(ξ) β − Θ_A ∧ ι_ξ β`, with the normalisation `Θ_A(ξ) = 1`.
Then `π_V = θ ∘ ι` is idempotent and `π_H = 1 − π_V = ι ∘ θ`.

Lean's `≫` is diagrammatic, so the paper's `θ ∘ ι` ("contract, then wedge") is
`ι ≫ θ` here. Ring-first: `R` is any commutative ring and nothing is divided.

The exterior algebra `Λ_R(M)` with Mathlib's contraction satisfies both
relations when `ξ(Θ) = 1` (`MathlibExt.ContactProjection.iota_iota`,
`MathlibExt.ContactProjection.iota_mulLeft_add`); the block file of
`prop:categorical-q-ext-deriv-exists` instantiates this file there.
-/

open CategoryTheory

namespace QOU.ContactProjection

universe u v w

variable {C : Type u} [Category.{v} C] [Preadditive C] {Y : C}

/-- The contact projection `π_V = θ ∘ ι` ("contract along `ξ`, then wedge with
`Θ_A`"), written diagrammatically. -/
def piV (ι θ : Y ⟶ Y) : Y ⟶ Y := ι ≫ θ

variable {ι θ : Y ⟶ Y}

/-- **`π_V` is idempotent**: `π_V ∘ π_V = θ (ι θ) ι = θ (1 − θ ι) ι = θ ι`, using
the Cartan relation and `ι ∘ ι = 0`. -/
theorem piV_idem (hsq : ι ≫ ι = 0) (hC : ι ≫ θ + θ ≫ ι = 𝟙 Y) :
    piV ι θ ≫ piV ι θ = piV ι θ := by
  have hθι : θ ≫ ι = 𝟙 Y - ι ≫ θ := by rw [← hC]; abel
  calc piV ι θ ≫ piV ι θ = ι ≫ (θ ≫ ι) ≫ θ := by simp [piV, Category.assoc]
    _ = ι ≫ θ - ι ≫ ι ≫ θ ≫ θ := by
        rw [hθι]; simp [Preadditive.sub_comp, Preadditive.comp_sub, Category.assoc]
    _ = piV ι θ := by simp [piV, reassoc_of% hsq]

/-- `π_H = 1 − π_V` is `ι ∘ θ` (diagrammatically `θ ≫ ι`). -/
theorem horiz_piV (hC : ι ≫ θ + θ ≫ ι = 𝟙 Y) : QExtDeriv.horiz (piV ι θ) = θ ≫ ι := by
  rw [QExtDeriv.horiz, piV, ← hC]; abel

/-- Horizontal forms are killed by the contraction: `ι ∘ π_H = 0`. -/
theorem horiz_comp_iota (hsq : ι ≫ ι = 0) (hC : ι ≫ θ + θ ≫ ι = 𝟙 Y) :
    QExtDeriv.horiz (piV ι θ) ≫ ι = 0 := by
  rw [horiz_piV hC, Category.assoc, hsq, Limits.comp_zero]

variable {R : Type w} [CommRing R] [Linear R C] {X : C}

/-- **Existence, contact case** (`prop:categorical-q-ext-deriv-exists`): for any
`d : X → Y`, the morphism `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d` with
`π_V = Θ_A ∧ ι_ξ` satisfies `π_H ∘ d_q = q⁻¹ π_H ∘ d` and
`π_V ∘ d_q = π_V ∘ d`. Only `ι_ξ² = 0` and the Cartan relation are assumed. -/
theorem contact_dq_conditions (hsq : ι ≫ ι = 0) (hC : ι ≫ θ + θ ≫ ι = 𝟙 Y)
    (d : X ⟶ Y) (qinv : R) :
    QExtDeriv.dq qinv d (piV ι θ) ≫ QExtDeriv.horiz (piV ι θ) =
        qinv • (d ≫ QExtDeriv.horiz (piV ι θ)) ∧
      QExtDeriv.dq qinv d (piV ι θ) ≫ piV ι θ = d ≫ piV ι θ :=
  QExtDeriv.dq_conditions (piV_idem hsq hC)

/-- **Uniqueness, contact case** (`prop:categorical-q-ext-deriv-unique`): for any
`d : X → Y`, `d_q` is the only morphism `D` with `π_H ∘ D = q⁻¹ π_H ∘ d` and
`π_V ∘ D = π_V ∘ d`, for `π_V = Θ_A ∧ ι_ξ`. -/
theorem contact_existsUnique_dq (hsq : ι ≫ ι = 0) (hC : ι ≫ θ + θ ≫ ι = 𝟙 Y)
    (d : X ⟶ Y) (qinv : R) :
    ∃! D : X ⟶ Y,
      D ≫ QExtDeriv.horiz (piV ι θ) = qinv • (d ≫ QExtDeriv.horiz (piV ι θ)) ∧
        D ≫ piV ι θ = d ≫ piV ι θ :=
  QExtDeriv.existsUnique_dq (piV_idem hsq hC)

/-- **`prop:categorical-q-ext-deriv-exists`, both parts.** (i) For every
`d : X → Y` and idempotent `π_V`, `d_q` satisfies `π_H ∘ d_q = q⁻¹ π_H ∘ d` and
`π_V ∘ d_q = π_V ∘ d`. (ii) The contact case: for a contraction `ι` and wedge `θ`
with `ι ∘ ι = 0` and the Cartan relation, `π_V = θ ∘ ι` is idempotent, so (i)
holds for it with no idempotency hypothesis. -/
theorem q_ext_deriv_exists :
    (∀ (d : X ⟶ Y) (πV : Y ⟶ Y), πV ≫ πV = πV → ∀ qinv : R,
      QExtDeriv.dq qinv d πV ≫ QExtDeriv.horiz πV = qinv • (d ≫ QExtDeriv.horiz πV) ∧
        QExtDeriv.dq qinv d πV ≫ πV = d ≫ πV) ∧
    (∀ ι θ : Y ⟶ Y, ι ≫ ι = 0 → ι ≫ θ + θ ≫ ι = 𝟙 Y →
      piV ι θ ≫ piV ι θ = piV ι θ ∧
        ∀ (d : X ⟶ Y) (qinv : R),
          QExtDeriv.dq qinv d (piV ι θ) ≫ QExtDeriv.horiz (piV ι θ) =
              qinv • (d ≫ QExtDeriv.horiz (piV ι θ)) ∧
            QExtDeriv.dq qinv d (piV ι θ) ≫ piV ι θ = d ≫ piV ι θ) :=
  ⟨fun _ _ h _ => QExtDeriv.dq_conditions h,
   fun _ _ hsq hC => ⟨piV_idem hsq hC, fun d qinv => contact_dq_conditions hsq hC d qinv⟩⟩

/-- **`prop:categorical-q-ext-deriv-unique`, both parts.** (i) For every
`d : X → Y` and idempotent `π_V`, `d_q` is the unique `D` with
`π_H ∘ D = q⁻¹ π_H ∘ d` and `π_V ∘ D = π_V ∘ d`. (ii) The contact case: for `ι`, `θ`
with `ι ∘ ι = 0` and the Cartan relation, `π_V = θ ∘ ι` is idempotent and (i)
holds for it with no idempotency hypothesis. -/
theorem q_ext_deriv_unique :
    (∀ (d : X ⟶ Y) (πV : Y ⟶ Y), πV ≫ πV = πV → ∀ qinv : R,
      ∃! D : X ⟶ Y, D ≫ QExtDeriv.horiz πV = qinv • (d ≫ QExtDeriv.horiz πV) ∧
        D ≫ πV = d ≫ πV) ∧
    (∀ ι θ : Y ⟶ Y, ι ≫ ι = 0 → ι ≫ θ + θ ≫ ι = 𝟙 Y →
      piV ι θ ≫ piV ι θ = piV ι θ ∧
        ∀ (d : X ⟶ Y) (qinv : R),
          ∃! D : X ⟶ Y,
            D ≫ QExtDeriv.horiz (piV ι θ) = qinv • (d ≫ QExtDeriv.horiz (piV ι θ)) ∧
              D ≫ piV ι θ = d ≫ piV ι θ) :=
  ⟨fun _ _ h _ => QExtDeriv.existsUnique_dq h,
   fun _ _ hsq hC => ⟨piV_idem hsq hC, fun d qinv => contact_existsUnique_dq hsq hC d qinv⟩⟩

end QOU.ContactProjection
