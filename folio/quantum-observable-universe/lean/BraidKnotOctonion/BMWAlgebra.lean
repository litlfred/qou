import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra

/-!
# The Birman–Murakami–Wenzl algebra

`BMW K m z r r' δ` is the algebra over a commutative ring `K` with generators `t_i`, `e_i`,
`0 ≤ i < m` (so on `m + 1` strands), and the relations `BMWRel`. The parameters `z`, `r`, `r'`, `δ`
are arbitrary elements of `K`. In the usual presentation `z = q - q⁻¹`, `r' = r⁻¹` and
`z δ = z + r⁻¹ - r`; these are needed for the algebra to be the expected one, not for its
definition.

* `BMW.T`, `BMW.E`: the generators.
* `IsBMWRep`: elements of an algebra that satisfy the relations.
* `BMW.lift`: the resulting algebra homomorphism, with its values and its uniqueness.

-- Ref: [wenzl1990] "Quantum groups and subfactors of type B, C, and D"
-/

namespace QOU.KohnoBCD

/-- The relations between elements `t_i`, `e_i` (`i < m`) of an algebra. -/
structure IsBMWRep {K A : Type*} [CommRing K] [Ring A] [Algebra K A] (m : ℕ) (z r r' δ : K)
    (t e : Fin m → A) : Prop where
  tt_far : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → t i * t j = t j * t i
  te_far : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → t i * e j = e j * t i
  et_far : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → e i * t j = t j * e i
  ee_far : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → e i * e j = e j * e i
  braid : ∀ i j : Fin m, (i : ℕ) + 1 = j → t i * t j * t i = t j * t i * t j
  skein : ∀ i, t i * t i = 1 + z • t i - (z * r) • e i
  te : ∀ i, t i * e i = r • e i
  et : ∀ i, e i * t i = r • e i
  ee : ∀ i, e i * e i = δ • e i
  eee : ∀ i j : Fin m, (i : ℕ) + 1 = j → e i * e j * e i = e i
  eee' : ∀ i j : Fin m, (i : ℕ) + 1 = j → e j * e i * e j = e j
  tte : ∀ i j : Fin m, (i : ℕ) + 1 = j → t i * t j * e i = e j * e i
  tte' : ∀ i j : Fin m, (i : ℕ) + 1 = j → t j * t i * e j = e i * e j
  ett : ∀ i j : Fin m, (i : ℕ) + 1 = j → e i * t j * t i = e i * e j
  ett' : ∀ i j : Fin m, (i : ℕ) + 1 = j → e j * t i * t j = e j * e i
  ete : ∀ i j : Fin m, (i : ℕ) + 1 = j → e i * t j * e i = r' • e i
  ete' : ∀ i j : Fin m, (i : ℕ) + 1 = j → e j * t i * e j = r' • e j

namespace BMW

variable {K : Type*} [CommRing K] {m : ℕ}

/-- The free generator `t_i`. -/
abbrev ft (i : Fin m) : FreeAlgebra K (Fin m ⊕ Fin m) := FreeAlgebra.ι K (Sum.inl i)
/-- The free generator `e_i`. -/
abbrev fe (i : Fin m) : FreeAlgebra K (Fin m ⊕ Fin m) := FreeAlgebra.ι K (Sum.inr i)

/-- The defining relations, in the order of `IsBMWRep`. -/
inductive Rel (m : ℕ) (z r r' δ : K) :
    FreeAlgebra K (Fin m ⊕ Fin m) → FreeAlgebra K (Fin m ⊕ Fin m) → Prop
  | tt_far (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) : Rel m z r r' δ (ft i * ft j) (ft j * ft i)
  | te_far (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) : Rel m z r r' δ (ft i * fe j) (fe j * ft i)
  | et_far (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) : Rel m z r r' δ (fe i * ft j) (ft j * fe i)
  | ee_far (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) : Rel m z r r' δ (fe i * fe j) (fe j * fe i)
  | braid (i j : Fin m) (h : (i : ℕ) + 1 = j) :
      Rel m z r r' δ (ft i * ft j * ft i) (ft j * ft i * ft j)
  | skein (i : Fin m) : Rel m z r r' δ (ft i * ft i) (1 + z • ft i - (z * r) • fe i)
  | te (i : Fin m) : Rel m z r r' δ (ft i * fe i) (r • fe i)
  | et (i : Fin m) : Rel m z r r' δ (fe i * ft i) (r • fe i)
  | ee (i : Fin m) : Rel m z r r' δ (fe i * fe i) (δ • fe i)
  | eee (i j : Fin m) (h : (i : ℕ) + 1 = j) : Rel m z r r' δ (fe i * fe j * fe i) (fe i)
  | eee' (i j : Fin m) (h : (i : ℕ) + 1 = j) : Rel m z r r' δ (fe j * fe i * fe j) (fe j)
  | tte (i j : Fin m) (h : (i : ℕ) + 1 = j) : Rel m z r r' δ (ft i * ft j * fe i) (fe j * fe i)
  | tte' (i j : Fin m) (h : (i : ℕ) + 1 = j) : Rel m z r r' δ (ft j * ft i * fe j) (fe i * fe j)
  | ett (i j : Fin m) (h : (i : ℕ) + 1 = j) : Rel m z r r' δ (fe i * ft j * ft i) (fe i * fe j)
  | ett' (i j : Fin m) (h : (i : ℕ) + 1 = j) : Rel m z r r' δ (fe j * ft i * ft j) (fe j * fe i)
  | ete (i j : Fin m) (h : (i : ℕ) + 1 = j) : Rel m z r r' δ (fe i * ft j * fe i) (r' • fe i)
  | ete' (i j : Fin m) (h : (i : ℕ) + 1 = j) : Rel m z r r' δ (fe j * ft i * fe j) (r' • fe j)

end BMW

/-- **The Birman–Murakami–Wenzl algebra** on `m + 1` strands. -/
def BMW {K : Type*} [CommRing K] (m : ℕ) (z r r' δ : K) : Type _ := RingQuot (BMW.Rel m z r r' δ)

namespace BMW

variable {K : Type*} [CommRing K] {m : ℕ} {z r r' δ : K}

instance : Ring (BMW m z r r' δ) := inferInstanceAs (Ring (RingQuot (Rel m z r r' δ)))
instance : Algebra K (BMW m z r r' δ) := inferInstanceAs (Algebra K (RingQuot (Rel m z r r' δ)))

variable (m z r r' δ) in
/-- The quotient map from the free algebra. -/
def mk : FreeAlgebra K (Fin m ⊕ Fin m) →ₐ[K] BMW m z r r' δ := RingQuot.mkAlgHom K _

/-- The generator `t_i`. -/
def T (i : Fin m) : BMW m z r r' δ := mk m z r r' δ (ft i)
/-- The generator `e_i`. -/
def E (i : Fin m) : BMW m z r r' δ := mk m z r r' δ (fe i)

lemma mk_rel {x y : FreeAlgebra K (Fin m ⊕ Fin m)} (h : Rel m z r r' δ x y) :
    mk m z r r' δ x = mk m z r r' δ y := RingQuot.mkAlgHom_rel K h

/-- The generators satisfy the relations. -/
theorem isBMWRep : IsBMWRep m z r r' δ (T : Fin m → BMW m z r r' δ) E := by
  constructor <;> intros <;> simp only [T, E, ← map_mul, ← map_smul, ← map_one (mk m z r r' δ),
    ← map_add, ← map_sub] <;> apply mk_rel <;>
    first
    | constructor <;> assumption
    | (apply Rel.eee'; assumption)
    | (apply Rel.tte'; assumption)
    | (apply Rel.ett'; assumption)
    | (apply Rel.ete'; assumption)

variable {A : Type*} [Ring A] [Algebra K A] {t e : Fin m → A}

/-- **The universal property**: elements satisfying the relations give an algebra homomorphism. -/
def lift (h : IsBMWRep m z r r' δ t e) : BMW m z r r' δ →ₐ[K] A :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (Sum.elim t e), fun x y hxy => by
    induction hxy <;> simp only [map_mul, map_add, map_sub, map_smul, map_one,
      FreeAlgebra.lift_ι_apply, Sum.elim_inl, Sum.elim_inr]
    case tt_far i j hij => exact h.tt_far i j hij
    case te_far i j hij => exact h.te_far i j hij
    case et_far i j hij => exact h.et_far i j hij
    case ee_far i j hij => exact h.ee_far i j hij
    case braid i j hij => exact h.braid i j hij
    case skein i => exact h.skein i
    case te i => exact h.te i
    case et i => exact h.et i
    case ee i => exact h.ee i
    case eee i j hij => exact h.eee i j hij
    case eee' i j hij => exact h.eee' i j hij
    case tte i j hij => exact h.tte i j hij
    case tte' i j hij => exact h.tte' i j hij
    case ett i j hij => exact h.ett i j hij
    case ett' i j hij => exact h.ett' i j hij
    case ete i j hij => exact h.ete i j hij
    case ete' i j hij => exact h.ete' i j hij⟩

theorem lift_T (h : IsBMWRep m z r r' δ t e) (i : Fin m) : lift h (T i) = t i := by
  refine (RingQuot.liftAlgHom_mkAlgHom_apply K _ _ _).trans ?_
  rw [FreeAlgebra.lift_ι_apply, Sum.elim_inl]

theorem lift_E (h : IsBMWRep m z r r' δ t e) (i : Fin m) : lift h (E i) = e i := by
  refine (RingQuot.liftAlgHom_mkAlgHom_apply K _ _ _).trans ?_
  rw [FreeAlgebra.lift_ι_apply, Sum.elim_inr]

/-- Homomorphisms out of the algebra agree when they agree on the generators. -/
theorem hom_ext {f g : BMW m z r r' δ →ₐ[K] A} (hT : ∀ i, f (T i) = g (T i))
    (hE : ∀ i, f (E i) = g (E i)) : f = g := by
  refine RingQuot.ringQuot_ext' (S := K) f g (FreeAlgebra.hom_ext (funext fun i => ?_))
  cases i with
  | inl i => exact hT i
  | inr i => exact hE i

end BMW

end QOU.KohnoBCD
