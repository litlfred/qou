import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
# Backing for `prop:chirality-dual-space-derivation`

* **Crossing minus inverse is `h`.** In any `R`-algebra `A`, a generator `σ` with the
  Hecke relation `(σ − q)(σ + q⁻¹) = 0` is a unit with `σ − σ⁻¹ = h·1`, `h = q − q⁻¹`.
  In the symmetric channel `σ ↦ q`, so `τ_sym(σ) − τ_sym(σ⁻¹) = q − q⁻¹ = h`, and a
  crossing of sign `s` has factor `1 + s·h = 1 + s·[τ_sym(σ) − τ_sym(σ⁻¹)]`.
* `a(β) = ∏_c (1 + sign(c)·h)` is multiplicative under concatenation, equals `1` at
  `q = 1`, and `a(β) = 1 + w_pn(β)·h + h²·r` for some `r` (the `O(h²)` statement, as
  divisibility by `h²` in the ground ring).

Ground ring: any `CommRing R`, `q : Rˣ`.
-/

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/chirality-dual-space-derivation.md

namespace QOU.MassTheory.Backing.ChiralityDualSpaceDerivation

variable {R : Type*} [CommRing R]

/-- Hecke amplitude `h = q − q⁻¹`. -/
def hA (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- Sign `±1` of a crossing, as an integer. -/
inductive Sign | pos | neg
  deriving DecidableEq

/-- `sign(c) ∈ {+1, −1}`. -/
def Sign.val : Sign → ℤ
  | .pos => 1
  | .neg => -1

/-- Symmetric-channel value of a crossing: `σ ↦ q`, `σ⁻¹ ↦ q⁻¹`. -/
def tauSym (q : Rˣ) : Sign → R
  | .pos => q
  | .neg => ((q⁻¹ : Rˣ) : R)

/-- Per-crossing factor `1 + sign(c)·h`. -/
def factor (q : Rˣ) (c : Sign) : R := 1 + (c.val : R) * hA q

/-- `a(β) = ∏_{pn crossings} (1 + sign(c)·h)`. -/
def chirality (q : Rˣ) (β : List Sign) : R := (β.map (factor q)).prod

/-- pn writhe `w_pn(β) = Σ_c sign(c)`. -/
def writhe (β : List Sign) : ℤ := (β.map Sign.val).sum

/-- **Algebra identity**: a Hecke generator `σ` (`(σ − q)(σ + q⁻¹) = 0`) in an
`R`-algebra is invertible with inverse `σ − h`, i.e. `σ − σ⁻¹ = h·1`. -/
theorem hecke_sub_inv {A : Type*} [Ring A] [Algebra R A] (q : Rˣ) (σ : A)
    (hecke : (σ - algebraMap R A q) * (σ + algebraMap R A ((q⁻¹ : Rˣ) : R)) = 0) :
    σ * (σ - algebraMap R A (hA q)) = 1 ∧ (σ - algebraMap R A (hA q)) * σ = 1 := by
  have hq : algebraMap R A (q : R) * algebraMap R A ((q⁻¹ : Rˣ) : R) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  have hc : Commute σ (algebraMap R A (q : R)) := Algebra.commute_algebraMap_right _ _
  have hc' : Commute σ (algebraMap R A ((q⁻¹ : Rˣ) : R)) :=
    Algebra.commute_algebraMap_right _ _
  have e : σ * (σ - algebraMap R A (hA q))
      = (σ - algebraMap R A q) * (σ + algebraMap R A ((q⁻¹ : Rˣ) : R))
        + algebraMap R A (q : R) * algebraMap R A ((q⁻¹ : Rˣ) : R) := by
    simp only [hA, map_sub, mul_sub, sub_mul, mul_add]
    rw [hc'.eq, hc.eq]
    abel
  refine ⟨by rw [e, hecke, hq, zero_add], ?_⟩
  have : Commute σ (σ - algebraMap R A (hA q)) :=
    (Commute.refl σ).sub_right (Algebra.commute_algebraMap_right _ _)
  rw [← this.eq, e, hecke, hq, zero_add]

/-- Symmetric-channel trace difference of a crossing of sign `s` is `s·h`. -/
theorem tauSym_diff (q : Rˣ) :
    tauSym q .pos - tauSym q .neg = hA q ∧ tauSym q .neg - tauSym q .pos = -hA q := by
  constructor <;> simp [tauSym, hA]

/-- Displayed identity: `1 + sign(c)·h = 1 + sign(c)·[τ_sym(σ) − τ_sym(σ⁻¹)]`. -/
theorem factor_eq_tauSym (q : Rˣ) (c : Sign) :
    factor q c = 1 + (c.val : R) * (tauSym q .pos - tauSym q .neg) := by
  rw [(tauSym_diff q).1]; rfl

theorem chirality_append (q : Rˣ) (β β' : List Sign) :
    chirality q (β ++ β') = chirality q β * chirality q β' := by
  simp [chirality, List.map_append, List.prod_append]

theorem chirality_at_one (β : List Sign) : chirality (1 : Rˣ) β = 1 := by
  have h0 : hA (1 : Rˣ) = (0 : R) := by simp [hA]
  induction β with
  | nil => simp [chirality]
  | cons c cs ih =>
    simp only [chirality, List.map_cons, List.prod_cons] at ih ⊢
    rw [ih, factor, h0]; ring

theorem chirality_first_order (q : Rˣ) (β : List Sign) :
    ∃ r : R, chirality q β = 1 + (writhe β : R) * hA q + hA q ^ 2 * r := by
  induction β with
  | nil => exact ⟨0, by simp [chirality, writhe]⟩
  | cons c cs ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨r + (c.val : R) * (writhe cs : R) + (c.val : R) * hA q * r, ?_⟩
    simp only [chirality, List.map_cons, List.prod_cons, writhe, List.sum_cons] at hr ⊢
    rw [hr, factor]; push_cast; ring

/-- **`prop:chirality-dual-space-derivation`.** Per-crossing identity, multiplicativity,
value `1` at `q = 1`, and `a(β) = 1 + w_pn(β)·h + O(h²)`. -/
theorem chirality_dual_space_derivation (q : Rˣ) :
    (∀ c : Sign, factor q c = 1 + (c.val : R) * (tauSym q .pos - tauSym q .neg)) ∧
    (∀ β β' : List Sign, chirality q (β ++ β') = chirality q β * chirality q β') ∧
    (∀ β : List Sign, chirality (1 : Rˣ) β = 1) ∧
    (∀ β : List Sign, ∃ r : R, chirality q β = 1 + (writhe β : R) * hA q + hA q ^ 2 * r) :=
  ⟨factor_eq_tauSym q, chirality_append q, chirality_at_one,
    chirality_first_order q⟩

end QOU.MassTheory.Backing.ChiralityDualSpaceDerivation
