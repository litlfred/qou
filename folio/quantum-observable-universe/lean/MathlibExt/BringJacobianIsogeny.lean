import MathlibExt.BringPolarizationForm
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.LinearCombination

/-!
# The Jacobian of Bring's curve is isogenous to `E⁴`, with kernel `(ℤ/5)³`

Bring's period matrix is `τ C` with `C = 5 − e eᵀ`, `e = (1, −1, −1, 1)` ([riera-rodriguez-1992];
`BringPolarizationForm.polC_eq`). As a group its Jacobian is `V / (ℤ⁴ + τ C ℤ⁴)`, and with
`E = K / (ℤ + ℤτ)` the coordinates give a map onto `E⁴`. This file computes the kernel. Nothing
here uses `ℂ`: `K` is a commutative ring and `τ ∈ K` is such that `1, τ` are independent over `ℤ`.

The statements are proved in every genus `g = k + 1`, for `P = N − e eᵀ` with `N = g + 1` and a
vector of signs `e`:

* `mem_range_pol`: `y` is in the image of `P` exactly when all `eᵢ yᵢ` agree modulo `N`;
* `cokerEquiv`: `ℤ^g / P ℤ^g ≃ (ℤ/N)^(g−1)`;
* `toPower_surjective`, `kerEquiv`, `card_ker`: the map `V / (ℤ^g + τ P ℤ^g) → E^g` is onto, with
  kernel `(ℤ/N)^(g−1)`, of order `N^(g−1)`;
* `bring_jacobian_isogeny`: for Bring's curve (`g = 4`, `N = 5`) the kernel is `(ℤ/5)³`, of order
  `125`.

The curve `E` has period `τ`, so this is the isogeny `Jac ~ E⁴` up to the choice of `E` in its
isogeny class. Not formalised: that the Jacobian of the curve is the quotient by the period
lattice (Abel–Jacobi), and the complex structure of the map, which is induced by the identity
of `V`.

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, Pacific J.
--   Math. 154 (1992) 179–200.
-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new (2024), §2.2.
-/

set_option autoImplicit false

namespace BringJacobianIsogeny

open Finset

variable {k : ℕ}

/-! ## The integer form `P = N − e eᵀ` and its cokernel -/

/-- `P x = N x − (e·x) e`, with `N = k + 2`, on `ℤ^(k+1)`. -/
def pol (e : Fin (k + 1) → ℤ) : (Fin (k + 1) → ℤ) →+ (Fin (k + 1) → ℤ) where
  toFun x i := (k + 2) * x i - (∑ j, e j * x j) * e i
  map_zero' := by funext i; simp
  map_add' x y := by
    funext i
    simp only [Pi.add_apply, mul_add, sum_add_distrib]
    ring

theorem pol_apply (e x : Fin (k + 1) → ℤ) (i : Fin (k + 1)) :
    pol e x i = (k + 2) * x i - (∑ j, e j * x j) * e i := rfl

/-- The differences `eᵢ₊₁ yᵢ₊₁ − e₀ y₀` modulo `N`. -/
def diffs (e : Fin (k + 1) → ℤ) : (Fin (k + 1) → ℤ) →+ (Fin k → ZMod (k + 2)) where
  toFun y i := ((e i.succ * y i.succ - e 0 * y 0 : ℤ) : ZMod (k + 2))
  map_zero' := by funext i; simp
  map_add' x y := by
    funext i
    simp only [Pi.add_apply, mul_add]
    push_cast
    ring

theorem diffs_eq_zero_iff (e y : Fin (k + 1) → ℤ) :
    diffs e y = 0 ↔ ∀ i, ((k : ℤ) + 2) ∣ e i * y i - e 0 * y 0 := by
  have h : ∀ z : ℤ, ((z : ℤ) : ZMod (k + 2)) = 0 ↔ ((k : ℤ) + 2) ∣ z := fun z => by
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; rfl
  constructor
  · intro hy i
    refine Fin.cases (by simp) (fun j => ?_) i
    exact (h _).1 (congrFun hy j)
  · intro hy
    funext j
    exact (h _).2 (hy j.succ)

/-- **The image of `P`**: `y = P x` for some `x` exactly when all `eᵢ yᵢ` agree modulo `N`. -/
theorem mem_range_pol {e : Fin (k + 1) → ℤ} (he : ∀ i, e i * e i = 1) (y : Fin (k + 1) → ℤ) :
    y ∈ (pol e).range ↔ diffs e y = 0 := by
  rw [diffs_eq_zero_iff]
  constructor
  · rintro ⟨x, rfl⟩ i
    refine ⟨e i * x i - e 0 * x 0, ?_⟩
    rw [pol_apply, pol_apply]
    linear_combination (-(∑ j, e j * x j)) * he i + (∑ j, e j * x j) * he 0
  · intro h
    have hs : ((k : ℤ) + 2) ∣ (∑ j, e j * y j) + e 0 * y 0 := by
      have h1 : ((k : ℤ) + 2) ∣ ∑ j, (e j * y j - e 0 * y 0) := dvd_sum fun j _ => h j
      rw [sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at h1
      have h2 := dvd_add h1 (Dvd.intro (e 0 * y 0) rfl)
      refine h2.trans (dvd_of_eq ?_)
      push_cast; ring
    have hx : ∀ i, ((k : ℤ) + 2) ∣ y i + (∑ j, e j * y j) * e i := fun i => by
      have h1 := (dvd_add hs (h i)).mul_left (e i)
      refine h1.trans (dvd_of_eq ?_)
      linear_combination y i * he i
    choose x hx using hx
    have hsum : ∑ j, e j * x j = ∑ j, e j * y j := by
      have h1 : ((k : ℤ) + 2) * ∑ j, e j * x j = (k + 2) * ∑ j, e j * y j := by
        calc ((k : ℤ) + 2) * ∑ j, e j * x j
            = ∑ j, (e j * y j + ∑ i, e i * y i) := by
              rw [mul_sum]
              refine sum_congr rfl fun j _ => ?_
              linear_combination (-e j) * hx j + (∑ i, e i * y i) * he j
          _ = _ := by
              rw [sum_add_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
              push_cast; ring
      exact mul_left_cancel₀ (by positivity) h1
    refine ⟨x, funext fun i => ?_⟩
    rw [pol_apply, hsum]
    linear_combination -hx i

theorem diffs_surjective {e : Fin (k + 1) → ℤ} (he : ∀ i, e i * e i = 1) :
    Function.Surjective (diffs e) := fun t => by
  choose z hz using fun i => ZMod.intCast_surjective (t i)
  refine ⟨Fin.cons 0 fun i => e i.succ * z i, funext fun i => ?_⟩
  show ((e i.succ * (e i.succ * z i) - e 0 * 0 : ℤ) : ZMod (k + 2)) = t i
  rw [← mul_assoc, he, one_mul, mul_zero, sub_zero, hz]

theorem ker_diffs {e : Fin (k + 1) → ℤ} (he : ∀ i, e i * e i = 1) :
    (diffs e).ker = (pol e).range := by
  ext y; rw [AddMonoidHom.mem_ker, mem_range_pol he]

/-- **The cokernel of `P`** is `(ℤ/N)^k`. -/
noncomputable def cokerEquiv {e : Fin (k + 1) → ℤ} (he : ∀ i, e i * e i = 1) :
    (Fin (k + 1) → ℤ) ⧸ (pol e).range ≃+ (Fin k → ZMod (k + 2)) :=
  (QuotientAddGroup.quotientAddEquivOfEq (ker_diffs he).symm).trans
    (QuotientAddGroup.quotientKerEquivOfSurjective _ (diffs_surjective he))

/-! ## The map from the Jacobian to the power of the elliptic curve -/

section Torus

variable {K : Type*} [CommRing K] (τ : K)

/-- The period lattice `ℤ + ℤτ` of `E`. -/
def ellLattice : AddSubgroup K where
  carrier := {x | ∃ a b : ℤ, x = a + b * τ}
  zero_mem' := ⟨0, 0, by simp⟩
  add_mem' := by
    rintro _ _ ⟨a, b, rfl⟩ ⟨c, d, rfl⟩
    exact ⟨a + c, b + d, by push_cast; ring⟩
  neg_mem' := by
    rintro _ ⟨a, b, rfl⟩
    exact ⟨-a, -b, by push_cast; ring⟩

/-- The period lattice `ℤ^g + τ P ℤ^g` of the period matrix `τ P`. -/
def jacLattice (e : Fin (k + 1) → ℤ) : AddSubgroup (Fin (k + 1) → K) where
  carrier := {v | ∃ m n : Fin (k + 1) → ℤ, ∀ i, v i = m i + (pol e n i : ℤ) * τ}
  zero_mem' := ⟨0, 0, by simp⟩
  add_mem' := by
    rintro _ _ ⟨a, b, h⟩ ⟨c, d, h'⟩
    refine ⟨a + c, b + d, fun i => ?_⟩
    rw [Pi.add_apply, h, h', map_add, Pi.add_apply, Pi.add_apply]
    push_cast; ring
  neg_mem' := by
    rintro _ ⟨a, b, h⟩
    refine ⟨-a, -b, fun i => ?_⟩
    rw [Pi.neg_apply, h, map_neg, Pi.neg_apply, Pi.neg_apply]
    push_cast; ring

/-- The coordinate projections `V → E^g`. -/
def coords : (Fin (k + 1) → K) →+ (Fin (k + 1) → K ⧸ ellLattice τ) where
  toFun v i := (v i : K ⧸ ellLattice τ)
  map_zero' := rfl
  map_add' _ _ := rfl

theorem coords_eq_zero_iff (v : Fin (k + 1) → K) :
    coords τ v = 0 ↔ ∀ i, v i ∈ ellLattice τ := by
  rw [funext_iff]
  exact forall_congr' fun i => QuotientAddGroup.eq_zero_iff (v i)

/-- The map `V / (ℤ^g + τ P ℤ^g) → E^g` induced by the identity of `V`. -/
def toPower (e : Fin (k + 1) → ℤ) :
    (Fin (k + 1) → K) ⧸ jacLattice τ e →+ (Fin (k + 1) → K ⧸ ellLattice τ) :=
  QuotientAddGroup.lift _ (coords τ) (by
    rintro v ⟨m, n, h⟩
    exact (coords_eq_zero_iff τ v).2 fun i => ⟨m i, pol e n i, h i⟩)

theorem toPower_mk (e : Fin (k + 1) → ℤ) (v : Fin (k + 1) → K) :
    toPower τ e (v : (Fin (k + 1) → K) ⧸ jacLattice τ e) = coords τ v := rfl

theorem toPower_surjective (e : Fin (k + 1) → ℤ) : Function.Surjective (toPower τ e) := fun t => by
  choose v hv using fun i => QuotientAddGroup.mk_surjective (t i)
  exact ⟨(v : (Fin (k + 1) → K) ⧸ jacLattice τ e), funext hv⟩

/-- The class of `τ n` in the kernel of `toPower`. -/
def kerMap (e : Fin (k + 1) → ℤ) : (Fin (k + 1) → ℤ) →+ (toPower τ e).ker where
  toFun n := ⟨((fun i => (n i : K) * τ : Fin (k + 1) → K) : (Fin (k + 1) → K) ⧸ jacLattice τ e), by
    rw [AddMonoidHom.mem_ker, toPower_mk, coords_eq_zero_iff]
    exact fun i => ⟨0, n i, by simp⟩⟩
  map_zero' := by
    refine Subtype.ext ?_
    refine (QuotientAddGroup.eq_zero_iff _).2 ⟨0, 0, fun i => by simp⟩
  map_add' m n := by
    refine Subtype.ext ?_
    refine congrArg (QuotientAddGroup.mk' (jacLattice τ e)) (funext fun i => ?_)
    show ((m i + n i : ℤ) : K) * τ = (m i : K) * τ + (n i : K) * τ
    push_cast; ring

theorem kerMap_surjective (e : Fin (k + 1) → ℤ) : Function.Surjective (kerMap τ e) := by
  rintro ⟨x, hx⟩
  obtain ⟨v, rfl⟩ := QuotientAddGroup.mk_surjective x
  choose a b h using (coords_eq_zero_iff τ v).1 hx
  refine ⟨b, Subtype.ext (QuotientAddGroup.eq.2 ⟨a, 0, fun i => ?_⟩)⟩
  show -((b i : K) * τ) + v i = _
  rw [h i, map_zero, Pi.zero_apply]
  push_cast; ring

variable {τ}

theorem ker_kerMap (hτ : ∀ a b : ℤ, (a : K) + b * τ = 0 → a = 0 ∧ b = 0)
    (e : Fin (k + 1) → ℤ) : (kerMap τ e).ker = (pol e).range := by
  ext n
  rw [AddMonoidHom.mem_ker, Subtype.ext_iff]
  refine (QuotientAddGroup.eq_zero_iff _).trans ⟨?_, ?_⟩
  · rintro ⟨m, l, h⟩
    refine ⟨l, funext fun i => ?_⟩
    have := (hτ (m i) (pol e l i - n i) (by push_cast; linear_combination -(h i))).2
    omega
  · rintro ⟨l, rfl⟩
    exact ⟨0, l, fun i => by simp⟩

/-- **The kernel of `Jac → E^g`** is `(ℤ/N)^k`, for `g = k + 1` and `N = k + 2`. -/
noncomputable def kerEquiv (hτ : ∀ a b : ℤ, (a : K) + b * τ = 0 → a = 0 ∧ b = 0)
    {e : Fin (k + 1) → ℤ} (he : ∀ i, e i * e i = 1) :
    (toPower τ e).ker ≃+ (Fin k → ZMod (k + 2)) :=
  (QuotientAddGroup.quotientKerEquivOfSurjective _ (kerMap_surjective τ e)).symm.trans
    ((QuotientAddGroup.quotientAddEquivOfEq (ker_kerMap hτ e)).trans (cokerEquiv he))

theorem card_ker (hτ : ∀ a b : ℤ, (a : K) + b * τ = 0 → a = 0 ∧ b = 0)
    {e : Fin (k + 1) → ℤ} (he : ∀ i, e i * e i = 1) :
    Nat.card (toPower τ e).ker = (k + 2) ^ k := by
  rw [Nat.card_congr (kerEquiv hτ he).toEquiv, Nat.card_fun, Nat.card_zmod, Nat.card_fin]

/-! ## Bring's curve -/

/-- The signs `(1, −1, −1, 1)` of Bring's period matrix. -/
def bringSigns : Fin 4 → ℤ := ![1, -1, -1, 1]

/-- `pol` at Bring's signs is the form `C` of `BringPolarizationForm`. -/
theorem pol_bringSigns (x : Fin 4 → ℤ) :
    pol (k := 3) bringSigns x = BringPolarizationForm.polC x := by
  rw [BringPolarizationForm.polC_eq]
  funext i
  have h : ∑ j : Fin (3 + 1), bringSigns j * x j =
      BringPolarizationForm.dot4 BringPolarizationForm.eOne x := Fin.sum_univ_four _
  rw [pol_apply, h]
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, nsmul_eq_mul]
  norm_num [bringSigns, BringPolarizationForm.eOne]

/-- **`Jac(Bring) ~ E⁴`**: the map onto `E⁴` is surjective with kernel `(ℤ/5)³`, of order `125`. -/
theorem bring_jacobian_isogeny (hτ : ∀ a b : ℤ, (a : K) + b * τ = 0 → a = 0 ∧ b = 0) :
    Function.Surjective (toPower (k := 3) τ bringSigns) ∧
      Nonempty ((toPower (k := 3) τ bringSigns).ker ≃+ (Fin 3 → ZMod 5)) ∧
      Nat.card (toPower (k := 3) τ bringSigns).ker = 125 := by
  have he : ∀ i, bringSigns i * bringSigns i = 1 := by decide
  exact ⟨toPower_surjective τ _, ⟨kerEquiv hτ he⟩, by rw [card_ker hτ he]; norm_num⟩

/-- The independence hypothesis holds in a ring as small as `ℤ × ℤ`, at `τ = (0, 1)`. -/
example : ∀ a b : ℤ, (a : ℤ × ℤ) + b * ((0, 1) : ℤ × ℤ) = 0 → a = 0 ∧ b = 0 := fun a b h => by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp at h1 h2
  omega

end Torus

end BringJacobianIsogeny
