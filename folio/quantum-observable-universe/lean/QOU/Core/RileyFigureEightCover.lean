import Mathlib.Algebra.Quaternion
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import QOU.Core.RileyKnotGroups
import QOU.Core.RileyPairAlgebra
import QOU.Core.SignTwistCosets

/-!
# The congruence cover of `4₁` behind `Vol(M_V) = 2 · Vol(4₁)` (basis-free, cache-clean)

Exact group theory over the Eisenstein integers `ℤ[ω]` (`EisensteinRing ℤ`, `ω² = -1 - ω`), for
the cover argument `4 · Vol(4₁) = Vol(N) = 2 · Vol(M_V)` (`M_V = m203`, `N = L10n46`).
Self-contained (no uncached `Mathlib.Algebra.QuadraticAlgebra`), ring-level throughout (zero
`Matrix`, zero `Module.End`, zero `Field`, zero `ℝ`).

* `EisensteinRing R`: self-contained commutative ring `R[ω]/(ω² + ω + 1)` over any `[CommRing R]`.
* `SQ = unitary ℍ[Eis, 0, 1, −ω]`: basis-free `SL(2, ℤ[ω])` carrying the universal Riley pair.
* `Γ₀ = Γ₁ ∩ B(1 − ω)` has index `4` in `Γ₁` (`index_four`); `τE` normalizes `Γ₀` (`conj_mem_Γ₀`);
  `±τE ∉ Γ₁` (`τE_not_mem`, via 320-element closure mod 4); `Γ₀'` has index `2` in `ΓV`
  (`index_two`) and excludes `-1` (`neg_one_not_mem_Γ₀'`).
* `Transfer` (`rileyCoord`, `rileyEntry`, `rileyEntry_det`, `rileyEntry_mul`,
  `rileyEntry_injective`, `rileyEntry_holE`): Riley's four coordinates of `u ∈ SQ`, read along
  any ring map `ι : Eis →+* K`; they multiply as a `2 × 2` array, have determinant `nrd u = 1`,
  determine `u` when `ι` is injective, and send Riley's meridians to `[[1, 1], [0, 1]]`,
  `[[1, 0], [ι c, 1]]`.

-- Ref: [riley1975]; [thurston1978] Ch. 4
-/

set_option autoImplicit false

/-- The Eisenstein ring `R[ω]/(ω² + ω + 1)` over any commutative ring `R`, defined directly
without importing uncached `Mathlib.Algebra.QuadraticAlgebra`. -/
@[ext]
structure EisensteinRing (R : Type*) where
  re : R
  im : R
deriving DecidableEq

namespace EisensteinRing

variable {R : Type*}

instance [Countable R] : Countable (EisensteinRing R) :=
  Function.Injective.countable (f := fun z : EisensteinRing R => (z.re, z.im)) fun _ _ h =>
    EisensteinRing.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

section CommRing

variable [CommRing R]

instance : Zero (EisensteinRing R) := ⟨⟨0, 0⟩⟩
instance : One (EisensteinRing R) := ⟨⟨1, 0⟩⟩
instance : Add (EisensteinRing R) := ⟨fun x y => ⟨x.re + y.re, x.im + y.im⟩⟩
instance : Neg (EisensteinRing R) := ⟨fun x => ⟨-x.re, -x.im⟩⟩
instance : Sub (EisensteinRing R) := ⟨fun x y => ⟨x.re - y.re, x.im - y.im⟩⟩
instance : Mul (EisensteinRing R) :=
  ⟨fun x y => ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re - x.im * y.im⟩⟩

@[simp] theorem zero_re : (0 : EisensteinRing R).re = 0 := rfl
@[simp] theorem zero_im : (0 : EisensteinRing R).im = 0 := rfl
@[simp] theorem one_re : (1 : EisensteinRing R).re = 1 := rfl
@[simp] theorem one_im : (1 : EisensteinRing R).im = 0 := rfl
@[simp] theorem add_re (x y : EisensteinRing R) : (x + y).re = x.re + y.re := rfl
@[simp] theorem add_im (x y : EisensteinRing R) : (x + y).im = x.im + y.im := rfl
@[simp] theorem neg_re (x : EisensteinRing R) : (-x).re = -x.re := rfl
@[simp] theorem neg_im (x : EisensteinRing R) : (-x).im = -x.im := rfl
@[simp] theorem sub_re (x y : EisensteinRing R) : (x - y).re = x.re - y.re := rfl
@[simp] theorem sub_im (x y : EisensteinRing R) : (x - y).im = x.im - y.im := rfl
@[simp] theorem mul_re (x y : EisensteinRing R) : (x * y).re = x.re * y.re - x.im * y.im := rfl
@[simp] theorem mul_im (x y : EisensteinRing R) :
    (x * y).im = x.re * y.im + x.im * y.re - x.im * y.im := rfl

instance : CommRing (EisensteinRing R) where
  add_assoc a b c := by ext <;> simp <;> ring
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  mul_comm a b := by ext <;> simp <;> ring
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]

end CommRing

end EisensteinRing

namespace QOU.Core.RileyFigureEightCover

open QOU.Core.RileyKnotGroups QOU.Core.RileyPairAlgebra Quaternion

/-- The Eisenstein integers `ℤ[ω]`, `ω² = −1 − ω`. -/
abbrev Eis := EisensteinRing ℤ

/-- `ω = (0, 1)`. -/
def ωE : Eis := ⟨0, 1⟩

theorem ωE_sq : ωE ^ 2 + ωE + 1 = 0 := by
  rw [pow_two]; ext <;> rfl

/-- The Riley parameter `c = −ω`; `c² − c + 1 = 0`. -/
abbrev cE : Eis := -ωE

theorem cE_sq : cE ^ 2 - cE + 1 = 0 := by
  rw [pow_two]; ext <;> rfl

/-- The split quaternion algebra `ℍ[ℤ[ω], 0, 1, −ω]` (isomorphic to `M₂(ℤ[ω])`). -/
abbrev QE := ℍ[Eis, 0, 1, cE]

instance : DecidableEq QE := fun a b =>
  decidable_of_iff (a.re = b.re ∧ a.imI = b.imI ∧ a.imJ = b.imJ ∧ a.imK = b.imK)
    (by rw [QuaternionAlgebra.ext_iff])

instance : Countable QE := (QuaternionAlgebra.equivTuple (0 : Eis) 1 cE).injective.countable

/-- **`SL(2, ℤ[ω])` without a basis**: the quaternions of reduced norm `1`. -/
abbrev SQ := unitary QE

theorem nrd_SQ (u : SQ) : nrd (u : QE) = 1 := (mem_unitary_iff _).1 u.2

theorem coe_inv_SQ (u : SQ) : ((u⁻¹ : SQ) : QE) = star (u : QE) := rfl

/-- Riley's holonomy of `4₁` over `ℤ[ω]`. -/
def holE : figureEightKnotGroup →* SQ := holonomyU cE_sq

/-- Riley's group over `ℤ[ω]`. -/
def Γ₁ : Subgroup SQ := holE.range

/-! ## Words -/

/-- Letters `x, y, x⁻¹, y⁻¹`. -/
def letterG : Fin 4 → figureEightKnotGroup :=
  ![PresentedGroup.of 0, PresentedGroup.of 1, (PresentedGroup.of 0)⁻¹, (PresentedGroup.of 1)⁻¹]

def wordG (l : List (Fin 4)) : figureEightKnotGroup := (l.map letterG).prod

/-- The letters as quaternions: `1 + k`, `1 + j − k`, `1 − k`, `1 − j + k`. -/
def letterQ : Fin 4 → QE := ![⟨1, 0, 0, 1⟩, ⟨1, 0, 1, -1⟩, ⟨1, 0, 0, -1⟩, ⟨1, 0, -1, 1⟩]

def wordQ (l : List (Fin 4)) : QE := (l.map letterQ).prod

theorem coe_holE_of0 : ((holE (PresentedGroup.of 0) : SQ) : QE) = letterQ 0 := by
  rw [holE, holonomyU_of0]; ext <;> simp [xS, model, letterQ]

theorem coe_holE_of1 : ((holE (PresentedGroup.of 1) : SQ) : QE) = letterQ 1 := by
  rw [holE, holonomyU_of1]; ext <;> simp [yS, model, letterQ]

theorem holE_letter (a : Fin 4) : ((holE (letterG a) : SQ) : QE) = letterQ a := by
  fin_cases a
  · exact coe_holE_of0
  · exact coe_holE_of1
  · show ((holE (PresentedGroup.of 0)⁻¹ : SQ) : QE) = _
    rw [map_inv, coe_inv_SQ, coe_holE_of0]; ext <;> simp [letterQ]
  · show ((holE (PresentedGroup.of 1)⁻¹ : SQ) : QE) = _
    rw [map_inv, coe_inv_SQ, coe_holE_of1]; ext <;> simp [letterQ]

theorem holE_wordG (l : List (Fin 4)) : ((holE (wordG l) : SQ) : QE) = wordQ l := by
  induction l with
  | nil => simp [wordG, wordQ]
  | cons a l ih =>
    simp only [wordG, wordQ, List.map_cons, List.prod_cons, map_mul,
      Submonoid.coe_mul] at ih ⊢
    rw [holE_letter, ih]

/-- Inverse word. -/
def invL (l : List (Fin 4)) : List (Fin 4) := (l.map ![2, 3, 0, 1]).reverse

theorem letterG_swap (a : Fin 4) : letterG (![2, 3, 0, 1] a) = (letterG a)⁻¹ := by
  fin_cases a <;> simp [letterG]

theorem wordG_invL (l : List (Fin 4)) : wordG (invL l) = (wordG l)⁻¹ := by
  induction l with
  | nil => simp [wordG, invL]
  | cons a l ih =>
    simp only [invL, wordG, List.map_cons, List.reverse_cons, List.map_append, List.prod_append,
      List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one] at ih ⊢
    rw [ih, letterG_swap, _root_.mul_inv_rev]

theorem wordG_append (l m : List (Fin 4)) : wordG (l ++ m) = wordG l * wordG m := by
  simp [wordG]

/-! ## The congruence subgroup `Γ₀` -/

/-- Reduction `ℤ[ω] → ℤ[ω]/(1 − ω) = 𝔽₃`, `ω ↦ 1`. -/
def redπ : Eis →+* ZMod 3 where
  toFun z := (z.re : ZMod 3) + z.im
  map_one' := rfl
  map_mul' x y := by
    rcases x with ⟨a, b⟩; rcases y with ⟨c, d⟩
    change ((((a * c - b * d : ℤ) : ZMod 3) + ((a * d + b * c - b * d : ℤ) : ZMod 3))) = _
    push_cast
    have h3 : (3 : ZMod 3) = 0 := rfl
    linear_combination (-(b : ZMod 3) * d) * h3
  map_zero' := rfl
  map_add' x y := by simp; ring

theorem redπ_cE : redπ cE = -1 := rfl

/-- `nrd q = re (re + imI) − c imJ (imJ + imK)`, reduced mod `π`. -/
theorem redπ_nrd (q : QE) : redπ (nrd q) =
    redπ q.re * redπ (q.re + q.imI) + redπ q.imJ * redπ (q.imJ + q.imK) := by
  rw [nrd_apply]; simp only [map_add, map_sub, map_mul, redπ_cE]; ring

/-- Coordinates of a product mod `π`: the row `(imJ, re)` and the corner `re + imI`. -/
theorem redπ_imJ_mul (a b : QE) : redπ (a * b).imJ =
    redπ a.re * redπ b.imJ + redπ a.imJ * redπ (b.re + b.imI) := by
  simp only [QuaternionAlgebra.imJ_mul, map_add, map_sub, map_mul]; simp; ring

theorem redπ_re_mul (a b : QE) : redπ (a * b).re =
    redπ a.re * redπ b.re - redπ a.imJ * redπ (b.imJ + b.imK) := by
  simp only [QuaternionAlgebra.re_mul, map_add, map_sub, map_mul]; simp [redπ_cE]; ring

theorem redπ_reI_mul (a b : QE) : redπ ((a * b).re + (a * b).imI) =
    redπ (a.re + a.imI) * redπ (b.re + b.imI) - redπ (a.imJ + a.imK) * redπ b.imJ := by
  simp only [QuaternionAlgebra.re_mul, QuaternionAlgebra.imI_mul, map_add, map_sub, map_mul]
  simp [redπ_cE]; ring

/-- The congruence Borel subgroup `B(π) = {u : n u n ≡ 0 mod 1 − ω}`, i.e. `imJ ≡ 0`
(`model_corner`; `c = −ω` is a unit). -/
def Bπ : Subgroup SQ where
  carrier := {u | redπ (u : QE).imJ = 0}
  one_mem' := by simp
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq, Submonoid.coe_mul] at *
    rw [redπ_imJ_mul, ha, hb]; ring
  inv_mem' {a} ha := by
    simp only [Set.mem_setOf_eq, coe_inv_SQ, QuaternionAlgebra.imJ_star, map_neg] at *
    rw [ha, neg_zero]

/-- **`Γ₀ = Γ₁ ∩ B(π)`**, `π₁` of the irregular `4`-fold cover `N` of `S³ ∖ 4₁`. -/
def Γ₀ : Subgroup SQ := Γ₁ ⊓ Bπ

/-- Right-coset representatives `1, y⁻¹, y, y⁻¹x⁻¹`. -/
def repL : Fin 4 → List (Fin 4) := ![[], [3], [1], [3, 2]]

def g₁ (i : Fin 4) : Γ₁ := ⟨holE (wordG (repL i)), _, rfl⟩

/-- The row `(imJ, re)` of each representative, mod `π`. -/
def repRow : Fin 4 → ZMod 3 × ZMod 3 := ![(0, 1), (2, 1), (1, 1), (2, 0)]

theorem g₁_row (i : Fin 4) :
    (redπ ((g₁ i : SQ) : QE).imJ, redπ ((g₁ i : SQ) : QE).re) = repRow i := by
  simp only [g₁, holE_wordG]
  fin_cases i <;> decide

theorem mul_inv_imJ (γ g : SQ) :
    ((γ * g⁻¹ : SQ) : QE).imJ = (γ : QE).imJ * (g : QE).re - (γ : QE).re * (g : QE).imJ := by
  simp only [Submonoid.coe_mul, coe_inv_SQ, QuaternionAlgebra.imJ_mul,
    QuaternionAlgebra.re_star, QuaternionAlgebra.imI_star, QuaternionAlgebra.imJ_star,
    QuaternionAlgebra.imK_star]
  ring

theorem row_ne_zero (γ : SQ) : (redπ (γ : QE).imJ, redπ (γ : QE).re) ≠ (0, 0) := by
  intro h
  simp only [Prod.mk.injEq] at h
  have hd := congrArg redπ (nrd_SQ γ)
  rw [redπ_nrd, h.1, h.2, map_one] at hd
  simp at hd

/-- The coset of a nonzero row. -/
def rowIdx (u v : ZMod 3) : Fin 4 :=
  if v = 0 then 3 else if u = 0 then 0 else if u = v then 2 else 1

theorem rowIdx_spec : ∀ u v : ZMod 3, (u, v) ≠ (0, 0) →
    u * (repRow (rowIdx u v)).2 - v * (repRow (rowIdx u v)).1 = 0 ∧
    ∀ i, u * (repRow i).2 - v * (repRow i).1 = 0 → i = rowIdx u v := by decide

theorem mem_Γ₀_iff (γ : Γ₁) (i : Fin 4) : (γ : SQ) * ((g₁ i : SQ))⁻¹ ∈ Γ₀ ↔
    redπ ((γ : SQ) : QE).imJ * (repRow i).2 - redπ ((γ : SQ) : QE).re * (repRow i).1 = 0 := by
  have hr := g₁_row i
  rw [Prod.ext_iff] at hr
  simp only at hr
  constructor
  · rintro ⟨-, h⟩
    change redπ _ = 0 at h
    rwa [mul_inv_imJ, map_sub, map_mul, map_mul, hr.1, hr.2] at h
  · intro h
    refine ⟨Γ₁.mul_mem γ.2 (Γ₁.inv_mem (g₁ i).2), ?_⟩
    change redπ _ = 0
    rwa [mul_inv_imJ, map_sub, map_mul, map_mul, hr.1, hr.2]

/-- **`Γ₀` has index `4` in `Γ₁`**, with representatives `1, y⁻¹, y, y⁻¹x⁻¹`. -/
theorem index_four : ∀ γ : Γ₁, ∃! i, (γ : SQ) * ((g₁ i : SQ))⁻¹ ∈ Γ₀ := by
  intro γ
  obtain ⟨h1, h2⟩ := rowIdx_spec _ _ (row_ne_zero γ)
  exact ⟨_, (mem_Γ₀_iff γ _).2 h1, fun j hj => h2 j ((mem_Γ₀_iff γ j).1 hj)⟩

/-! ## The normalizing element `τ` -/

/-- `τ = 2ω + (−2 − 4ω) i + (−2 − ω) j`; under `QE ≅ M₂(ℤ[ω])` it is
`[[−2−2ω, −2−ω], [−1+ω, 2ω]]`. -/
def τQ : QE := ⟨⟨0, 2⟩, ⟨-2, -4⟩, ⟨-2, -1⟩, 0⟩

/-- `τ` has reduced norm `1`. -/
def τE : SQ := ⟨τQ, (mem_unitary_iff _).2 (by rw [nrd_apply]; decide)⟩

theorem conj_eq (l w : List (Fin 4)) (h : τQ * wordQ l * star τQ = wordQ w) :
    τE * holE (wordG l) * τE⁻¹ = holE (wordG w) := by
  apply Subtype.ext
  simp only [Submonoid.coe_mul, holE_wordG, coe_inv_SQ]
  exact h

theorem mem_Γ₀_of_word (w : List (Fin 4)) (hb : redπ (wordQ w).imJ = 0) : holE (wordG w) ∈ Γ₀ :=
  ⟨⟨_, rfl⟩, show redπ ((holE (wordG w) : SQ) : QE).imJ = 0 by rw [holE_wordG]; exact hb⟩

/-- Coset transition: `tab i s` is the coset of `r_i · s`. -/
def tab : Fin 4 → Fin 4 → Fin 4 := ![![0, 2, 0, 1], ![2, 0, 3, 2], ![3, 1, 1, 0], ![1, 3, 2, 3]]

/-- `τ (r_i s r_{tab i s}⁻¹) τ⁻¹` as a word (exact over `ℤ[ω]`). -/
def convW : Fin 4 → Fin 4 → List (Fin 4) := ![![[1, 2, 2, 1, 0, 0, 3], [], [1, 2, 2, 3, 0, 0, 3], []], ![[1, 2, 2, 1, 2, 1, 2, 3, 0, 0, 3], [], [], [1, 2, 2, 1, 2, 2, 2, 3, 0, 0, 3]], ![[1, 2, 2, 1, 0, 1, 2, 0, 1, 2, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 0, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 0, 3, 0, 3, 0, 0, 3], []], ![[], [1, 2, 1, 2, 3, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 2, 2, 0, 3, 2, 0, 3, 2, 3, 0, 0, 3], [1, 2, 2, 1, 2, 2, 1, 0, 3, 0, 3]]]

set_option maxHeartbeats 0 in
/-- **Finite check (exact over `ℤ[ω]`):** the `16` conjugated Schreier generators. -/
theorem conv_facts : ∀ i s : Fin 4,
    τQ * wordQ (repL i ++ [s] ++ invL (repL (tab i s))) * star τQ = wordQ (convW i s) ∧
    redπ (wordQ (convW i s)).imJ = 0 := by decide +kernel

/-- Rows `(imJ, re)` transform by the letters (mod `π`). -/
def rowAct (s : Fin 4) (u v : ZMod 3) : ZMod 3 × ZMod 3 :=
  (v * redπ (letterQ s).imJ + u * redπ ((letterQ s).re + (letterQ s).imI),
    v * redπ (letterQ s).re - u * redπ ((letterQ s).imJ + (letterQ s).imK))

theorem rowAct_tab : ∀ (s : Fin 4) (u v : ZMod 3), (u, v) ≠ (0, 0) →
    rowIdx (rowAct s u v).1 (rowAct s u v).2 = tab (rowIdx u v) s := by decide

def cIdx (γ : SQ) : Fin 4 := rowIdx (redπ (γ : QE).imJ) (redπ (γ : QE).re)

theorem cIdx_mul (γ : SQ) (s : Fin 4) : cIdx (γ * holE (letterG s)) = tab (cIdx γ) s := by
  have h := rowAct_tab s _ _ (row_ne_zero γ)
  unfold cIdx
  rw [← h]
  simp only [Submonoid.coe_mul, holE_letter, rowAct, redπ_imJ_mul, redπ_re_mul]

theorem g₁_coe (i : Fin 4) : (g₁ i : SQ) = holE (wordG (repL i)) := rfl

/-- **Schreier's argument, by hand:** `τ (γ r_{c(γ)}⁻¹) τ⁻¹ ∈ Γ₀` for all `γ = hol(g)`. -/
theorem conj_norm (g : figureEightKnotGroup) :
    τE * (holE g * ((g₁ (cIdx (holE g)) : SQ))⁻¹) * τE⁻¹ ∈ Γ₀ := by
  have key : ∀ (x : figureEightKnotGroup) (s : Fin 4),
      τE * (holE x * ((g₁ (cIdx (holE x)) : SQ))⁻¹) * τE⁻¹ ∈ Γ₀ →
      τE * (holE (x * letterG s) * ((g₁ (cIdx (holE (x * letterG s))) : SQ))⁻¹) * τE⁻¹ ∈ Γ₀ := by
    intro x s hx
    rw [map_mul, cIdx_mul]
    set i := cIdx (holE x)
    have hf := conv_facts i s
    have hc := conj_eq _ _ hf.1
    have hm := mem_Γ₀_of_word _ hf.2
    rw [← hc] at hm
    have hw : holE (wordG (repL i ++ [s] ++ invL (repL (tab i s)))) =
        (g₁ i : SQ) * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹ := by
      rw [wordG_append, wordG_append, wordG_invL, map_mul, map_mul, map_inv]
      simp [wordG, g₁_coe]
    rw [hw] at hm
    have e : τE * (holE x * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹) * τE⁻¹ =
        (τE * (holE x * ((g₁ i : SQ))⁻¹) * τE⁻¹) *
        (τE * ((g₁ i : SQ) * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹) * τE⁻¹) := by
      group
    rw [e]
    exact Γ₀.mul_mem hx hm
  have hS : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → figureEightKnotGroup)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hS using Subgroup.closure_induction_right with
  | one =>
    have : cIdx (holE 1) = 0 := by
      rw [map_one]; unfold cIdx
      simp [OneMemClass.coe_one, QuaternionAlgebra.imJ_one, QuaternionAlgebra.re_one, rowIdx]
    rw [this]
    simp only [map_one, g₁_coe, repL]
    simp [wordG]
  | mul_right x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    have ha : PresentedGroup.of a = letterG ⟨a, by omega⟩ := by fin_cases a <;> rfl
    rw [ha]; exact key x _ ih
  | mul_inv_cancel x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    have ha : (PresentedGroup.of a)⁻¹ = letterG ⟨a + 2, by omega⟩ := by fin_cases a <;> rfl
    rw [ha]; exact key x _ ih

/-- **`τ` normalizes `Γ₀`.** -/
theorem conj_mem_Γ₀ {γ : SQ} (hγ : γ ∈ Γ₀) : τE * γ * τE⁻¹ ∈ Γ₀ := by
  obtain ⟨⟨g, rfl⟩, hb⟩ := hγ
  have hc : cIdx (holE g) = 0 := by
    have hb' : redπ ((holE g : SQ) : QE).imJ = 0 := hb
    have hne := row_ne_zero (holE g)
    unfold cIdx
    rw [hb'] at hne ⊢
    generalize redπ ((holE g : SQ) : QE).re = v at hne ⊢
    revert v; decide
  have := conj_norm g
  rw [hc] at this
  simpa [g₁_coe, repL, wordG] using this

/-! ## `τ²` -/

def w₂ : List (Fin 4) := [1, 2, 2, 1, 0, 3, 3, 0]

theorem τE_sq : τE * τE = -holE (wordG w₂) := by
  apply Subtype.ext
  rw [Submonoid.coe_mul, Unitary.coe_neg, holE_wordG]
  decide +kernel

theorem w₂_mem : holE (wordG w₂) ∈ Γ₀ := mem_Γ₀_of_word _ (by decide +kernel)

/-! ## `±τ ∉ Γ₁` (mod `4`) -/

/-- `ℤ[ω]/4`. -/
abbrev E4 := EisensteinRing (ZMod 4)

/-- Reduction mod `4`. -/
def red4 : Eis →+* E4 where
  toFun z := ⟨z.re, z.im⟩
  map_one' := rfl
  map_mul' x y := by
    rcases x with ⟨a, b⟩; rcases y with ⟨c, d⟩
    ext <;> simp [EisensteinRing.mul_re, EisensteinRing.mul_im]
  map_zero' := rfl
  map_add' x y := by
    rcases x with ⟨a, b⟩; rcases y with ⟨c, d⟩
    ext <;> simp

/-- The split quaternion algebra over `ℤ[ω]/4`. -/
abbrev Q4 := ℍ[E4, 0, 1, red4 cE]

/-- Reduction mod `4` of quaternions. -/
def redQ4 : QE →+* Q4 := mapQ red4 cE

/-- A quaternion over `ℤ[ω]/4` as a number in base `4` (eight digits). -/
def enc (q : Q4) : ℕ :=
  q.re.re.val + 4 * q.re.im.val + 16 * q.imI.re.val + 64 * q.imI.im.val +
    256 * q.imJ.re.val + 1024 * q.imJ.im.val + 4096 * q.imK.re.val + 16384 * q.imK.im.val

def dg (c k : ℕ) : ZMod 4 := ((c / 4 ^ k % 4 : ℕ) : ZMod 4)

def dec (c : ℕ) : Q4 := ⟨⟨dg c 0, dg c 1⟩, ⟨dg c 2, dg c 3⟩, ⟨dg c 4, dg c 5⟩, ⟨dg c 6, dg c 7⟩⟩

theorem dec_enc (q : Q4) : dec (enc q) = q := by
  have := q.re.re.val_lt; have := q.re.im.val_lt; have := q.imI.re.val_lt
  have := q.imI.im.val_lt; have := q.imJ.re.val_lt; have := q.imJ.im.val_lt
  have := q.imK.re.val_lt; have := q.imK.im.val_lt
  have d0 : enc q / 4 ^ 0 % 4 = q.re.re.val := by unfold enc; norm_num; omega
  have d1 : enc q / 4 ^ 1 % 4 = q.re.im.val := by unfold enc; norm_num; omega
  have d2 : enc q / 4 ^ 2 % 4 = q.imI.re.val := by unfold enc; norm_num; omega
  have d3 : enc q / 4 ^ 3 % 4 = q.imI.im.val := by unfold enc; norm_num; omega
  have d4 : enc q / 4 ^ 4 % 4 = q.imJ.re.val := by unfold enc; norm_num; omega
  have d5 : enc q / 4 ^ 5 % 4 = q.imJ.im.val := by unfold enc; norm_num; omega
  have d6 : enc q / 4 ^ 6 % 4 = q.imK.re.val := by unfold enc; norm_num; omega
  have d7 : enc q / 4 ^ 7 % 4 = q.imK.im.val := by unfold enc; norm_num; omega
  ext <;> simp only [dec, dg, d0, d1, d2, d3, d4, d5, d6, d7, ZMod.natCast_zmod_val]

/-- The `320` elements of the image of `Γ₁` in the norm-one group of `Q4`, encoded by `enc`. -/
def L4c : List ℕ := [1, 4097, 12545, 12289, 4865, 8193, 449, 9025, 333, 8705, 8645, 8513, 961, 9157, 845, 4481, 13185, 53517, 12929, 29061, 29445, 54157, 4489, 32269, 54413, 12937, 4745, 54789, 31877, 29069, 4737, 53509, 54149, 29453, 13193, 54405, 32261, 31885, 54797, 41421, 513, 33093, 33605, 41933, 41289, 3709, 42205, 33289, 41481, 9941, 35957, 33737, 9429, 36469, 3197, 42717, 35337, 43017, 3792, 43981, 44666, 9330, 34008, 43849, 35273, 35785, 43337, 9842, 35653, 34520, 3280, 44154, 33225, 44765, 1149, 34421, 11477, 41801, 33909, 11989, 44253, 1661, 42106, 35141, 1232, 36568, 11890, 36056, 43469, 11378, 42618, 1744, 12553, 57005, 29741, 30373, 56357, 4873, 29733, 56997, 56365, 30381, 6697, 14505, 3584, 31661, 3754, 1154, 1064, 15145, 6441, 7081, 14761, 1538, 56101, 1704, 3200, 3114, 1162, 55717, 1056, 3592, 3746, 3208, 31021, 3106, 1546, 1696, 6699, 14891, 14499, 6307, 56999, 3744, 15147, 7075, 1066, 29735, 1698, 3112, 31655, 4105, 56111, 55727, 31015, 56103, 12297, 31663, 31023, 55719, 30383, 1058, 3752, 56367, 3104, 1706, 14889, 6313, 56109, 3594, 1160, 31653, 1544, 3210, 31013, 1152, 3586, 55725, 3202, 1536, 29743, 6443, 14755, 57007, 56359, 30375, 43529, 34825, 3696, 2893, 44762, 9426, 33912, 9938, 11205, 34424, 3184, 44250, 42202, 10693, 1136, 36472, 11986, 35960, 2381, 11474, 42714, 1648, 35339, 43531, 10243, 2051, 3799, 43979, 2883, 42103, 43847, 40969, 35791, 35279, 43335, 3015, 32777, 11087, 10575, 2503, 9855, 36063, 9343, 35147, 10691, 36575, 3287, 42615, 41419, 33611, 33099, 41931, 11203, 2371, 41287, 44663, 33291, 40971, 10755, 34015, 34527, 44151, 3009, 10561, 11073, 1239, 11391, 2497, 11903, 1751, 33231, 35659, 43467, 33743, 41799, 32263, 7083, 15139, 54407, 54799, 31887, 54415, 14763, 6435, 32271, 31879, 54791, 4491, 13195, 12555, 4875, 53511, 12939, 4107, 6691, 7073, 14753, 15137, 6433, 29071, 29455, 54151, 14507, 29063, 6315, 53519, 54159, 29447, 14883, 4483, 12931, 4739, 12299, 6689, 14881, 14497, 6305, 4747, 13187, 455, 41483, 32779, 2563, 8527, 9039, 967, 43019, 34827, 323, 8707, 515, 10753, 2561, 2049, 10241, 9155, 8643, 835, 8195, 12547, 4867, 4099, 12291, 3]

set_option maxHeartbeats 0 in
/-- **Finite check:** the code list contains `1` and is closed under right multiplication by
the four letters (mod `4`). -/
theorem L4c_closed : enc 1 ∈ L4c ∧
    ∀ s : Fin 4, ∀ c ∈ L4c, enc (dec c * redQ4 (letterQ s)) ∈ L4c := by decide +kernel

set_option maxHeartbeats 0 in
theorem τE_not_L4c : enc (redQ4 τQ) ∉ L4c ∧ enc (redQ4 (-τQ)) ∉ L4c := by decide +kernel

/-- **The image of `Γ₁` mod `4` has `320` elements, listed in `L4c`.** -/
theorem holE_mem_L4c (g : figureEightKnotGroup) : enc (redQ4 ((holE g : SQ) : QE)) ∈ L4c := by
  have hS : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → figureEightKnotGroup)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  have step : ∀ (x : figureEightKnotGroup) (s : Fin 4), enc (redQ4 ((holE x : SQ) : QE)) ∈ L4c →
      enc (redQ4 ((holE (x * letterG s) : SQ) : QE)) ∈ L4c := by
    intro x s hx
    rw [map_mul, Submonoid.coe_mul, map_mul, holE_letter, ← dec_enc (redQ4 ((holE x : SQ) : QE))]
    exact L4c_closed.2 s _ hx
  induction hS using Subgroup.closure_induction_right with
  | one =>
    rw [map_one, OneMemClass.coe_one, map_one]
    exact L4c_closed.1
  | mul_right x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    fin_cases a
    · exact step x 0 ih
    · exact step x 1 ih
  | mul_inv_cancel x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    fin_cases a
    · exact step x 2 ih
    · exact step x 3 ih

/-- **`τ ∉ Γ₁` and `-τ ∉ Γ₁`.** -/
theorem τE_not_mem : τE ∉ Γ₁ ∧ -τE ∉ Γ₁ := by
  constructor
  · rintro ⟨g, hg⟩
    have := holE_mem_L4c g
    rw [hg] at this
    exact τE_not_L4c.1 this
  · rintro ⟨g, hg⟩
    have := holE_mem_L4c g
    rw [hg, Unitary.coe_neg] at this
    exact τE_not_L4c.2 this

/-! ## The sign twist: the congruence subgroup `Γ₁(π)` -/

/-- `Γ₁(π) = {u : u ≡ [[1, *], [0, 1]] mod 1 − ω}`, i.e. `imJ ≡ 0` and `re + imI ≡ 1`; it does
not contain `-1`. -/
def Γ₁π : Subgroup SQ where
  carrier := {u | redπ (u : QE).imJ = 0 ∧ redπ ((u : QE).re + (u : QE).imI) = 1}
  one_mem' := by simp
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq, Submonoid.coe_mul] at *
    rw [redπ_imJ_mul, redπ_reI_mul, ha.1, ha.2, hb.1, hb.2]
    constructor <;> ring
  inv_mem' {a} ha := by
    simp only [Set.mem_setOf_eq] at *
    obtain ⟨h1, h2⟩ := ha
    have hd := congrArg redπ (nrd_SQ a)
    rw [redπ_nrd, h1, h2, map_one] at hd
    refine ⟨?_, ?_⟩
    · rw [coe_inv_SQ, QuaternionAlgebra.imJ_star, map_neg, h1, neg_zero]
    · rw [coe_inv_SQ, QuaternionAlgebra.re_star, QuaternionAlgebra.imI_star, one_mul,
        add_neg_cancel_right]
      linear_combination hd

theorem neg_one_not_mem_Γ₁π : (-1 : SQ) ∉ Γ₁π := by
  rintro ⟨-, h⟩
  revert h
  rw [Unitary.coe_neg, OneMemClass.coe_one]
  decide

/-! ## The sign twist and its index-two extension

The group theory is `QOU.Core.SignTwistCosets`, for any group with a central involution; here
`z = -1` in the norm-one group `SQ`, `H = Γ₀`, `P = Γ₁(π)` and `t = τ`. -/

theorem neg_one_comm (g : SQ) : g * (-1) = -1 * g := by rw [mul_neg_one, neg_one_mul]

theorem neg_one_sq : (-1 : SQ) * (-1) = 1 := by rw [neg_one_mul, neg_neg]

/-- `±Γ₀`. -/
def Γ₀pm : Subgroup SQ := SignTwistCosets.pm (-1) neg_one_comm neg_one_sq Γ₀

/-- **The sign-twisted cover group `Γ₀' = ±Γ₀ ∩ Γ₁(π)`.** -/
def Γ₀' : Subgroup SQ := SignTwistCosets.twist (-1) neg_one_comm neg_one_sq Γ₀ Γ₁π

theorem τE_sq_mem : τE * τE ∈ Γ₀pm := Or.inr (by rw [τE_sq, neg_one_mul, neg_neg]; exact w₂_mem)

theorem τE_not_mem_Γ₀pm : τE ∉ Γ₀pm := by
  rintro (h | h)
  · exact τE_not_mem.1 h.1
  · rw [neg_one_mul] at h
    exact τE_not_mem.2 h.1

/-- **The lift of `π₁(M_V)`:** `ΓV = Γ₁(π) ∩ (±Γ₀ ∪ τ(±Γ₀))`. -/
def ΓV : Subgroup SQ :=
  SignTwistCosets.V (-1) neg_one_comm neg_one_sq Γ₀ τE Γ₁π (fun _ h => conj_mem_Γ₀ h) τE_sq_mem

theorem negτE_mem_Γ₁π : -τE ∈ Γ₁π := by
  refine ⟨?_, ?_⟩ <;> rw [Unitary.coe_neg] <;> decide

theorem negτE_mem : -τE ∈ ΓV := by
  refine ⟨negτE_mem_Γ₁π, Or.inr ?_⟩
  rw [mul_neg, inv_mul_cancel]
  exact Or.inr (by rw [neg_one_mul, neg_neg]; exact Γ₀.one_mem)

/-- Right-coset representatives `1, -τ` of `Γ₀'` in `ΓV`. -/
def g₂ : Fin 2 → ΓV := ![1, ⟨-τE, negτE_mem⟩]

theorem Γ₀'_le_ΓV : Γ₀' ≤ ΓV := SignTwistCosets.twist_le_V _ _ _

/-- **`Γ₀'` has index `2` in `ΓV`.** -/
theorem index_two : ∀ γ : ΓV, ∃! i, (γ : SQ) * ((g₂ i : SQ))⁻¹ ∈ Γ₀' := by
  intro γ
  have hg : SignTwistCosets.reps (-1) τE = fun i => (g₂ i : SQ) := by
    funext i; fin_cases i <;> simp [g₂, SignTwistCosets.reps]
  have := SignTwistCosets.index_two (fun _ h => conj_mem_Γ₀ h) τE_sq_mem
    (by rw [neg_one_mul]; exact negτE_mem_Γ₁π) τE_not_mem_Γ₀pm (γ : SQ) γ.2
  rw [hg] at this
  exact this

/-- `Γ₀'` and `Γ₀` agree up to sign. -/
theorem Γ₀'_pm (g : SQ) (h : g ∈ Γ₀') : g ∈ Γ₀ ∨ -g ∈ Γ₀ := by
  simpa [neg_one_mul] using SignTwistCosets.twist_pm h

/-- Every `g ∈ Γ₀` has upper-left entry `±1 mod π`, so `g` or `-g` lies in `Γ₁(π)`. -/
theorem Γ₀_split (g : SQ) (h : g ∈ Γ₀) : g ∈ Γ₁π ∨ -1 * g ∈ Γ₁π := by
  have hb : redπ (g : QE).imJ = 0 := h.2
  have hd := congrArg redπ (nrd_SQ g)
  rw [redπ_nrd, hb, map_one] at hd
  have hu : redπ ((g : QE).re + (g : QE).imI) = 1 ∨ redπ ((g : QE).re + (g : QE).imI) = -1 := by
    generalize redπ ((g : QE).re + (g : QE).imI) = a at hd ⊢
    generalize redπ (g : QE).re = b at hd
    generalize redπ ((g : QE).imJ + (g : QE).imK) = d at hd
    revert a b d; decide
  rcases hu with hu | hu
  · exact Or.inl ⟨hb, hu⟩
  · refine Or.inr ⟨?_, ?_⟩
    · rw [neg_one_mul, Unitary.coe_neg, QuaternionAlgebra.imJ_neg, map_neg, hb, neg_zero]
    · rw [neg_one_mul, Unitary.coe_neg, QuaternionAlgebra.re_neg, QuaternionAlgebra.imI_neg,
        ← neg_add, map_neg, hu, neg_neg]

theorem Γ₀_pm' (g : SQ) (h : g ∈ Γ₀) : g ∈ Γ₀' ∨ -g ∈ Γ₀' := by
  rcases SignTwistCosets.pm_twist Γ₀_split h with h' | h'
  · exact Or.inl h'
  · right; rw [← neg_one_mul]; exact h'

theorem neg_one_not_mem_Γ₀' : (-1 : SQ) ∉ Γ₀' :=
  SignTwistCosets.z_not_mem_twist neg_one_not_mem_Γ₁π

/-! ## Transfer along an injective ring map `ℤ[ω] → K`

Riley's coordinates of a quaternion `q ∈ ℍ[ℤ[ω], 0, 1, c]`: the four entries
`[[re + imI, imJ + imK], [c · imJ, re]]` of its image under Riley's pair
(`i ↦ e₀₀`, `j ↦ e₀₁ + c e₁₀`), read through a ring map `ι : ℤ[ω] → K`. Ring-level: no `Module.End`, no `Matrix`, no field. -/

section Transfer

variable {K : Type*} [CommRing K] (ι : Eis →+* K)

theorem ι_cE_sq : ι cE ^ 2 - ι cE + 1 = 0 := by
  rw [← map_pow, ← map_sub, ← map_one ι, ← map_add, cE_sq, map_zero]

/-- Riley's coordinates of `q` over `ℤ[ω]`. -/
def rileyCoord (q : QE) (i j : Fin 2) : Eis :=
  if i = 0 then (if j = 0 then q.re + q.imI else q.imJ + q.imK)
  else (if j = 0 then cE * q.imJ else q.re)

/-- Riley's coordinates multiply as a `2 × 2` array: the coordinates are a ring map. -/
theorem rileyCoord_mul (a b : QE) (i j : Fin 2) :
    rileyCoord (a * b) i j =
      rileyCoord a i 0 * rileyCoord b 0 j + rileyCoord a i 1 * rileyCoord b 1 j := by
  fin_cases i <;> fin_cases j <;>
    simp [rileyCoord, QuaternionAlgebra.re_mul, QuaternionAlgebra.imI_mul,
      QuaternionAlgebra.imJ_mul, QuaternionAlgebra.imK_mul] <;> ring

/-- The `(i, j)` Riley coordinate of `u ∈ SQ`, read in `K` along `ι`. -/
def rileyEntry (u : SQ) (i j : Fin 2) : K := ι (rileyCoord (u : QE) i j)

/-- **The Riley determinant of `u` is the reduced norm of `u`, which is `1`.** -/
theorem rileyEntry_det (u : SQ) :
    rileyEntry ι u 0 0 * rileyEntry ι u 1 1 - rileyEntry ι u 0 1 * rileyEntry ι u 1 0 = 1 := by
  have h := congrArg ι (nrd_SQ u)
  rw [nrd_apply] at h
  simp only [rileyEntry, rileyCoord, ← map_mul, ← map_sub, ← map_one ι]
  rw [← h]
  congr 1
  simp
  ring

/-- Entries of a product. -/
theorem rileyEntry_mul (a b : SQ) (i j : Fin 2) :
    rileyEntry ι (a * b) i j =
      rileyEntry ι a i 0 * rileyEntry ι b 0 j + rileyEntry ι a i 1 * rileyEntry ι b 1 j := by
  show ι (rileyCoord ((a : QE) * (b : QE)) i j) = _
  rw [rileyCoord_mul, map_add, map_mul, map_mul]
  rfl

theorem rileyEntry_one (i j : Fin 2) : rileyEntry ι 1 i j = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [rileyEntry, rileyCoord]

theorem rileyEntry_neg_one (i j : Fin 2) :
    rileyEntry ι (-1) i j = -(if i = j then 1 else 0) := by
  fin_cases i <;> fin_cases j <;>
    simp [rileyEntry, rileyCoord, Unitary.coe_neg, OneMemClass.coe_one]

/-- The entries determine the element, when `ι` is injective. -/
theorem rileyEntry_injective (hι : Function.Injective ι) {a b : SQ}
    (h : ∀ i j, rileyEntry ι a i j = rileyEntry ι b i j) : a = b := by
  have e00 := h 0 0; have e01 := h 0 1; have e10 := h 1 0; have e11 := h 1 1
  simp only [rileyEntry, rileyCoord, Fin.isValue, if_true, one_ne_zero, if_false]
    at e00 e01 e10 e11
  simp only [map_add, map_mul] at e00 e01 e10 e11
  have hu := mul_one_sub_eq (ι_cE_sq ι)
  have hJ : ι (a : QE).imJ = ι (b : QE).imJ := by
    linear_combination (1 - ι cE) * e10 - (ι (a : QE).imJ - ι (b : QE).imJ) * hu
  apply Subtype.ext
  apply QuaternionAlgebra.ext
  · exact hι e11
  · exact hι (by linear_combination e00 - e11)
  · exact hι hJ
  · exact hι (by linear_combination e01 - hJ)

/-- **Riley's meridians in coordinates:** `x ↦ [[1, 1], [0, 1]]`, `y ↦ [[1, 0], [ι c, 1]]`. -/
theorem rileyEntry_holE :
    (rileyEntry ι (holE (PresentedGroup.of 0)) 0 0 = 1 ∧
      rileyEntry ι (holE (PresentedGroup.of 0)) 0 1 = 1 ∧
      rileyEntry ι (holE (PresentedGroup.of 0)) 1 0 = 0 ∧
      rileyEntry ι (holE (PresentedGroup.of 0)) 1 1 = 1) ∧
    (rileyEntry ι (holE (PresentedGroup.of 1)) 0 0 = 1 ∧
      rileyEntry ι (holE (PresentedGroup.of 1)) 0 1 = 0 ∧
      rileyEntry ι (holE (PresentedGroup.of 1)) 1 0 = ι cE ∧
      rileyEntry ι (holE (PresentedGroup.of 1)) 1 1 = 1) := by
  refine ⟨?_, ?_⟩ <;>
    simp [rileyEntry, rileyCoord, coe_holE_of0, coe_holE_of1, letterQ]

end Transfer

end QOU.Core.RileyFigureEightCover
