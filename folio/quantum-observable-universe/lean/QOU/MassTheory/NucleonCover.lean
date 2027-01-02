/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.MassTheory.CanonicalNuclearWordComponents
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.LinearCombination

/-!
# The double cover branched over a nucleon link has a non-abelian fundamental group

Let `L` be the closure of a braid on three strands. A *core colouring* of `L` in a group `Γ` gives
an element of `Γ` to each arc, so that at a crossing with overstrand `x` the understrand changes
from `y` to `x y⁻¹ x`. The quotients `x⁻¹ y` of the colours of two arcs then give a homomorphism to
`Γ` from the fundamental group of the double cover of the 3-sphere branched over `L`.

`nucleon_coloring`: for both nucleons and both branches there is a core colouring in which two such
quotients do not commute. So the fundamental group of the cover is not abelian, and one element
does not generate it.

**Why.** Three of the four blocks have such a colouring by permutations of five or six points. For
the proton block on the `σ⁻¹` branch the colours are words in two letters `u` and `v`. One relation
between them involves only `u` and `v²`, the others only `v` and `u²`. Each kind holds for a pair of
linear maps of the plane. The group is glued from these two groups along the free abelian group on
`u²` and `v²`. Both groups embed in the amalgam, so `u` and `v²` do not commute there.

-- Ref: [wada1992] M. Wada, *Group invariants of links*, Topology 31 (1992), 399-406.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.MassTheory.NucleonCover

open QOU.MassTheory.CanonicalNuclearWordComponents

/-! ### Core colourings -/

/-- One letter of a braid word on three strands acts on the colours of the strands: a crossing of
the first two strands for the generator `0` and of the last two otherwise, positive for `true`. -/
def crossing {Γ : Type} [Group Γ] (t : Γ × Γ × Γ) : ℕ × Bool → Γ × Γ × Γ
  | (0, true) => (t.1 * t.2.1⁻¹ * t.1, t.1, t.2.2)
  | (0, false) => (t.2.1, t.2.1 * t.1⁻¹ * t.2.1, t.2.2)
  | (_ + 1, true) => (t.1, t.2.1 * t.2.2⁻¹ * t.2.1, t.2.1)
  | (_ + 1, false) => (t.1, t.2.2, t.2.2 * t.2.1⁻¹ * t.2.2)

/-- The colours of the strands at the top come back at the bottom. -/
def IsColoring {Γ : Type} [Group Γ] (w : List (ℕ × Bool)) (t : Γ × Γ × Γ) : Prop :=
  w.foldl crossing t = t

/-- The closure of `w` has a core colouring in some group for which the quotients of the first
colour by the two others do not commute. -/
def HasNonabelianColoring (w : List (ℕ × Bool)) : Prop :=
  ∃ (Γ : Type) (_ : Group Γ) (t : Γ × Γ × Γ), IsColoring w t ∧
    t.1⁻¹ * t.2.1 * (t.1⁻¹ * t.2.2) ≠ t.1⁻¹ * t.2.2 * (t.1⁻¹ * t.2.1)

/-- The letters of a nucleon block, with the averaged ones resolved to the sign `a`. -/
def blockLetters (a : Bool) (f : Flavour) : List (ℕ × Bool) :=
  (block f).map fun x => (x.1, match x.2 with | .pos => true | .neg => false | .avg => a)

instance {n : ℕ} (w : List (ℕ × Bool))
    (t : Equiv.Perm (Fin n) × Equiv.Perm (Fin n) × Equiv.Perm (Fin n)) :
    Decidable (IsColoring w t) := inferInstanceAs (Decidable (_ = _))

/-! ### Three blocks: permutations -/

/-- The proton block on the `σ` branch: permutations of five points. -/
theorem proton : HasNonabelianColoring (blockLetters true .proton) :=
  ⟨Equiv.Perm (Fin 5), inferInstance, (1, ⟨![0, 2, 3, 4, 1], ![0, 4, 1, 2, 3], by decide, by decide⟩,
    ⟨![1, 4, 3, 2, 0], ![4, 0, 3, 2, 1], by decide, by decide⟩), by decide +kernel, by decide +kernel⟩

/-- The neutron block on the `σ` branch: permutations of six points. -/
theorem neutron : HasNonabelianColoring (blockLetters true .neutron) :=
  ⟨Equiv.Perm (Fin 6), inferInstance, (1, ⟨![1, 2, 3, 4, 0, 5], ![4, 0, 1, 2, 3, 5], by decide, by decide⟩,
    ⟨![0, 1, 5, 3, 2, 4], ![0, 1, 4, 3, 5, 2], by decide, by decide⟩), by decide +kernel, by decide +kernel⟩

/-- The neutron block on the `σ⁻¹` branch: permutations of five points. -/
theorem neutronInv : HasNonabelianColoring (blockLetters false .neutron) :=
  ⟨Equiv.Perm (Fin 5), inferInstance, (1, ⟨![1, 2, 3, 4, 0], ![4, 0, 1, 2, 3], by decide, by decide⟩,
    ⟨![0, 1, 3, 4, 2], ![0, 1, 4, 2, 3], by decide, by decide⟩), by decide +kernel, by decide +kernel⟩

/-! ### The proton block on the `σ⁻¹` branch: two groups of linear maps -/

/-- The linear map of the plane with rows `(a, b)` and `(c, d)`; `e` is the inverse of its
determinant. -/
def lin (a b c d e : ℚ) (h : (a * d - b * c) * e = 1) : Equiv.Perm (ℚ × ℚ) where
  toFun x := (a * x.1 + b * x.2, c * x.1 + d * x.2)
  invFun x := (e * (d * x.1 - b * x.2), e * (a * x.2 - c * x.1))
  left_inv x := Prod.ext (by linear_combination x.1 * h) (by linear_combination x.2 * h)
  right_inv x := Prod.ext (by linear_combination x.1 * h) (by linear_combination x.2 * h)

/-- `v` in the first group. -/
def v₁ : Equiv.Perm (ℚ × ℚ) := lin (-2) 4 (-2) 2 (1 / 4) (by norm_num)
/-- `u²` in the first group. It fixes `(1, 2)` and doubles `(1, 1)`. -/
def m₁ : Equiv.Perm (ℚ × ℚ) := lin 3 (-1) 2 0 (1 / 2) (by norm_num)
/-- `v²` in the first group. -/
def h₁ : Equiv.Perm (ℚ × ℚ) := lin (-4) 0 0 (-4) (1 / 16) (by norm_num)
/-- `u` in the second group. -/
def u₂ : Equiv.Perm (ℚ × ℚ) := lin 0 (-4) 16 0 (1 / 64) (by norm_num)
/-- `u²` in the second group. -/
def m₂ : Equiv.Perm (ℚ × ℚ) := lin (-64) 0 0 (-64) (1 / 4096) (by norm_num)
/-- `v²` in the second group. It fixes `(0, 1)` and divides `(3, 4)` by four. -/
def h₂ : Equiv.Perm (ℚ × ℚ) := lin (1 / 4) 0 (-1) 1 4 (by norm_num)

/-- A map that scales a line by `r` has powers that scale it by the powers of `r`. -/
theorem zpow_line {g : Equiv.Perm (ℚ × ℚ)} {r : ℚ} (hr : r ≠ 0) {x : ℚ × ℚ}
    (h : ∀ c : ℚ, g (c • x) = (r * c) • x) (n : ℤ) (c : ℚ) : (g ^ n) (c • x) = (r ^ n * c) • x := by
  induction n generalizing c with
  | zero => simp
  | succ n ih => rw [zpow_add_one, Equiv.Perm.mul_apply, h, ih, zpow_add_one₀ hr, mul_assoc]
  | pred n ih =>
    have : g⁻¹ (c • x) = (r⁻¹ * c) • x := by
      rw [Equiv.Perm.inv_eq_iff_eq, h, mul_inv_cancel_left₀ hr]
    rw [zpow_sub_one, Equiv.Perm.mul_apply, this, ih, zpow_sub_one₀ hr, mul_assoc]

/-- Two commuting maps give a homomorphism from the free abelian group of rank two. -/
def pair (m h : Equiv.Perm (ℚ × ℚ)) (c : Commute m h) :
    Multiplicative (ℤ × ℤ) →* Equiv.Perm (ℚ × ℚ) where
  toFun p := m ^ p.toAdd.1 * h ^ p.toAdd.2
  map_one' := by simp
  map_mul' p q := by
    simp only [toAdd_mul, Prod.fst_add, Prod.snd_add, zpow_add]
    exact ((c.symm.zpow_zpow _ _).mul_mul_mul_comm _ _).symm

/-- On a common line of eigenvectors the homomorphism is the product of powers of the
eigenvalues. -/
theorem pair_line {m h : Equiv.Perm (ℚ × ℚ)} (c : Commute m h) {r s : ℚ} (hr : r ≠ 0)
    (hs : s ≠ 0) {x : ℚ × ℚ} (hx : x ≠ 0) (mx : ∀ c : ℚ, m (c • x) = (r * c) • x)
    (sx : ∀ c : ℚ, h (c • x) = (s * c) • x) {p : Multiplicative (ℤ × ℤ)} (hp : pair m h c p = 1) :
    r ^ p.toAdd.1 * s ^ p.toAdd.2 = 1 := by
  have h1 : (m ^ p.toAdd.1 * h ^ p.toAdd.2) ((1 : ℚ) • x) = (1 : ℚ) • x := by
    rw [show m ^ p.toAdd.1 * h ^ p.toAdd.2 = 1 from hp]; rfl
  rw [Equiv.Perm.mul_apply, zpow_line hs sx, zpow_line hr mx, mul_one] at h1
  exact smul_left_injective ℚ hx h1

theorem exponent_eq_zero {r : ℚ} (h1 : |r| ≠ 1) {n : ℤ} (h : r ^ n = 1) : n = 0 := by
  have := congrArg abs h
  rw [abs_zpow, abs_one] at this
  exact (zpow_eq_one_iff_right₀ (abs_nonneg r) h1).1 this

theorem commute₁ : Commute m₁ h₁ := by
  ext x <;> simp [m₁, h₁, lin] <;> ring

theorem commute₂ : Commute m₂ h₂ := by
  ext x <;> simp [m₂, h₂, lin] <;> ring

theorem injective₁ : Function.Injective (pair m₁ h₁ commute₁) := by
  refine (injective_iff_map_eq_one _).2 fun p hp => ?_
  have h1 := pair_line commute₁ (r := 1) (s := -4) (x := (1, 2)) (by norm_num) (by norm_num)
    (by simp) (fun c => by ext <;> simp [m₁, lin] <;> ring)
    (fun c => by ext <;> simp [h₁, lin]; ring) hp
  have h2 := pair_line commute₁ (r := 2) (s := -4) (x := (1, 1)) (by norm_num) (by norm_num)
    (by simp) (fun c => by ext <;> simp [m₁, lin]; ring)
    (fun c => by ext <;> simp [h₁, lin]) hp
  rw [one_zpow, one_mul] at h1
  rw [h1, mul_one] at h2
  exact Prod.ext (exponent_eq_zero (by norm_num) h2)
    (exponent_eq_zero (by norm_num) h1)

theorem injective₂ : Function.Injective (pair m₂ h₂ commute₂) := by
  refine (injective_iff_map_eq_one _).2 fun p hp => ?_
  have h1 := pair_line commute₂ (r := -64) (s := 1) (x := (0, 1)) (by norm_num) (by norm_num)
    (by simp) (fun c => by ext <;> simp [m₂, lin])
    (fun c => by ext <;> simp [h₂, lin]) hp
  have h2 := pair_line commute₂ (r := -64) (s := 1 / 4) (x := (3, 4)) (by norm_num) (by norm_num)
    (by simp) (fun c => by ext <;> simp [m₂, lin] <;> ring)
    (fun c => by ext <;> simp [h₂, lin] <;> ring) hp
  rw [one_zpow, mul_one] at h1
  rw [h1, one_mul] at h2
  exact Prod.ext (exponent_eq_zero (by norm_num) h1)
    (exponent_eq_zero (by norm_num) h2)

/-! ### The proton block on the `σ⁻¹` branch: the amalgam -/

/-- The two homomorphisms from the free abelian group on `u²` and `v²`. -/
def φ : Bool → Multiplicative (ℤ × ℤ) →* Equiv.Perm (ℚ × ℚ)
  | false => pair m₁ h₁ commute₁
  | true => pair m₂ h₂ commute₂

/-- The amalgam of the two groups. -/
abbrev Amalgam : Type := Monoid.PushoutI φ

/-- The map of a factor into the amalgam. -/
def ι (i : Bool) : Equiv.Perm (ℚ × ℚ) →* Amalgam := Monoid.PushoutI.of (φ := φ) i

theorem ι_injective (i : Bool) : Function.Injective (ι i) :=
  Monoid.PushoutI.of_injective (φ := φ)
    (fun i => by cases i; exacts [injective₁, injective₂]) i

theorem glue (p : Multiplicative (ℤ × ℤ)) : ι false (φ false p) = ι true (φ true p) :=
  (Monoid.PushoutI.of_apply_eq_base φ false p).trans
    (Monoid.PushoutI.of_apply_eq_base φ true p).symm

/-- `u` in the amalgam. -/
def u : Amalgam := ι true u₂
/-- `v` in the amalgam. -/
def v : Amalgam := ι false v₁

theorem uu : u * u = ι false m₁ := by
  have h := glue (Multiplicative.ofAdd (1, 0))
  have h1 : φ false (Multiplicative.ofAdd (1, 0)) = m₁ := by simp [φ, pair]
  have h2 : φ true (Multiplicative.ofAdd (1, 0)) = m₂ := by simp [φ, pair]
  rw [h1, h2] at h
  rw [h, u, ← map_mul]
  congr 1
  ext x <;> simp [u₂, m₂, lin] <;> ring

theorem vv : v * v = ι true h₂ := by
  have h := glue (Multiplicative.ofAdd (0, 1))
  have h1 : φ false (Multiplicative.ofAdd (0, 1)) = h₁ := by simp [φ, pair]
  have h2 : φ true (Multiplicative.ofAdd (0, 1)) = h₂ := by simp [φ, pair]
  rw [h1, h2] at h
  rw [← h, v, ← map_mul]
  congr 1
  ext x <;> simp [v₁, h₁, lin] <;> ring

/-- The relation that involves only `u` and `v²`. -/
theorem rel₁ : (v * v) * u * (v * v) = u * (v * v)⁻¹ * u⁻¹ := by
  rw [vv, u]
  simp only [← map_mul, ← map_inv]
  congr 1
  rw [eq_mul_inv_iff_mul_eq, eq_mul_inv_iff_mul_eq]
  ext x <;> simp [u₂, h₂, lin] <;> ring

/-- A relation that involves only `v` and `u²`. -/
theorem rel₂ : v * (u * u)⁻¹ * v * (u * u)⁻¹ * v⁻¹ = (u * u) * v⁻¹ * (u * u) := by
  rw [uu, v]
  simp only [← map_mul, ← map_inv]
  congr 1
  ext x <;> simp [v₁, m₁, lin, Equiv.Perm.inv_def] <;> ring

/-- Another relation that involves only `v` and `u²`. -/
theorem rel₃ : v⁻¹ * (u * u) * v * (u * u) * v⁻¹ * (u * u) * v⁻¹ * (u * u) = 1 := by
  rw [uu, v]
  simp only [← map_mul, ← map_inv]
  rw [← map_one (ι false)]
  congr 1
  ext x <;> simp [v₁, m₁, lin, Equiv.Perm.inv_def] <;> ring

/-- `u` and `v²` do not commute. -/
theorem not_comm : u * (v * v) ≠ (v * v) * u := by
  rw [vv, u, ← map_mul, ← map_mul]
  intro h
  have := congrArg (fun g : Equiv.Perm (ℚ × ℚ) => (g (1, 0)).1) (ι_injective true h)
  norm_num [u₂, h₂, lin] at this

theorem uu_vv : (u * u) * (v * v) = (v * v) * (u * u) := by
  rw [uu, v]
  simp only [← map_mul]
  congr 1
  ext x <;> simp [v₁, m₁, lin] <;> ring

theorem step₁ : u * v⁻¹ * u * (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹)⁻¹ * (u * v⁻¹ * u) = 1 := by
  have h : u * v⁻¹ * u * (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹)⁻¹ * (u * v⁻¹ * u) =
    u * (v⁻¹ * (u * u) * v * (u * u) * v⁻¹ * (u * u) * v⁻¹ * (u * u)) * u⁻¹ := by
    simp [mul_assoc]
  rw [h, rel₃, mul_one, mul_inv_cancel]

theorem step₉ : u * (v * v)⁻¹ * u⁻¹ * (v * v)⁻¹ * (u * (v * v)⁻¹ * u⁻¹) = u := by
  calc _ = (v * v) * u * (v * v) * (v * v)⁻¹ * ((v * v) * u * (v * v)) := by rw [rel₁]
    _ = (v * v) * u * (u * (v * v)⁻¹ * u⁻¹) := by
      rw [← rel₁]; simp [mul_assoc]
    _ = (v * v) * (u * u) * (v * v)⁻¹ * u⁻¹ := by group
    _ = u := by rw [← uu_vv]; group

theorem step₁₁ : u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹ * (u⁻¹ * v⁻¹ * u⁻¹)⁻¹ *
    (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹) = u * v⁻¹ * u := by
  have h : u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹ * (u⁻¹ * v⁻¹ * u⁻¹)⁻¹ *
      (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹) =
    u⁻¹ * (v * (u * u)⁻¹ * v * (u * u)⁻¹ * v⁻¹) * u⁻¹ := by group
  rw [h, rel₂]
  group

/-- The proton block on the `σ⁻¹` branch. -/
theorem protonInv : HasNonabelianColoring (blockLetters false .proton) := by
  let t₀ : Amalgam × Amalgam × Amalgam :=
    (u * v⁻¹ * u, u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹, u)
  refine ⟨Amalgam, inferInstance, t₀, ?_, fun h => ?_⟩
  · have s₁ : crossing t₀ (0, true) = (1, u * v⁻¹ * u, u) :=
      Prod.ext step₁ rfl
    have s₂ : crossing (1, u * v⁻¹ * u, u) (1, false) = (1, u, v) :=
      Prod.ext rfl (Prod.ext rfl (by show u * (u * v⁻¹ * u)⁻¹ * u = v; group))
    have s₃ : crossing (1, u, v) (0, true) = (u⁻¹, 1, v) :=
      Prod.ext (by show 1 * u⁻¹ * 1 = u⁻¹; group) rfl
    have s₄ : crossing (u⁻¹, 1, v) (1, false) = (u⁻¹, v, v * v) :=
      Prod.ext rfl (Prod.ext rfl (by show v * 1⁻¹ * v = v * v; group))
    have s₅ : crossing (u⁻¹, v, v * v) (0, true) = (u⁻¹ * v⁻¹ * u⁻¹, u⁻¹, v * v) := rfl
    have s₆ : crossing (u⁻¹ * v⁻¹ * u⁻¹, u⁻¹, v * v) (1, false) =
        (u⁻¹ * v⁻¹ * u⁻¹, v * v, u * (v * v)⁻¹ * u⁻¹) :=
      Prod.ext rfl (Prod.ext rfl (by
        show v * v * u⁻¹⁻¹ * (v * v) = _; rw [inv_inv, rel₁]))
    have s₈ : ∀ x y z : Amalgam, crossing (crossing (x, y, z) (0, true)) (0, false) = (x, y, z) :=
      fun x y z => Prod.ext rfl (Prod.ext (by
        show x * (x * y⁻¹ * x)⁻¹ * x = y; group) rfl)
    have s₉ : crossing (u⁻¹ * v⁻¹ * u⁻¹, v * v, u * (v * v)⁻¹ * u⁻¹) (1, false) =
        (u⁻¹ * v⁻¹ * u⁻¹, u * (v * v)⁻¹ * u⁻¹, u) :=
      Prod.ext rfl (Prod.ext rfl step₉)
    have s₁₀ : crossing (u⁻¹ * v⁻¹ * u⁻¹, u * (v * v)⁻¹ * u⁻¹, u) (0, true) =
        (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹, u⁻¹ * v⁻¹ * u⁻¹, u) :=
      Prod.ext (by
        show u⁻¹ * v⁻¹ * u⁻¹ * (u * (v * v)⁻¹ * u⁻¹)⁻¹ * (u⁻¹ * v⁻¹ * u⁻¹) = _; group) rfl
    have s₁₁ : crossing (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹, u⁻¹ * v⁻¹ * u⁻¹, u) (0, true) = t₀ :=
      Prod.ext step₁₁ rfl
    simp only [IsColoring, blockLetters, block, List.map_cons, List.map_nil, List.foldl_cons,
      List.foldl_nil]
    rw [s₁, s₂, s₃, s₄, s₅, s₆, s₈, s₉, s₁₀, s₁₁]
  · have h1 : (u * v⁻¹ * u)⁻¹ * (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹) = u * v⁻¹ * u := by
      calc _ = u⁻¹ * (v * (u * u)⁻¹ * v * (u * u)⁻¹ * v⁻¹) * u⁻¹ := by group
        _ = _ := by rw [rel₂]; group
    have h2 : (u * v⁻¹ * u)⁻¹ * u = u⁻¹ * v := by group
    have h3 : u * v⁻¹ * u * (u⁻¹ * v) = u⁻¹ * v * (u * v⁻¹ * u) := by
      have h' : (u * v⁻¹ * u)⁻¹ * (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹) * ((u * v⁻¹ * u)⁻¹ * u) =
          (u * v⁻¹ * u)⁻¹ * u * ((u * v⁻¹ * u)⁻¹ * (u⁻¹ * v * (u * u)⁻¹ * v⁻¹ * u⁻¹)) := h
      rwa [h1, h2] at h'
    have h4 : u * v = v * u := by
      calc u * v = u * (u * v⁻¹ * u * (u⁻¹ * v)) * u⁻¹ * v := by group
        _ = v * u := by rw [h3]; group
    exact not_comm (by rw [← mul_assoc, h4, mul_assoc, h4, mul_assoc])

/-- **The double cover branched over a nucleon link has a non-abelian fundamental group.** For both
nucleons, and for both ways to resolve the averaged letters to one sign, the closure of the nucleon
block has a core colouring for which two quotients of colours do not commute. -/
theorem nucleon_coloring (a : Bool) (f : Flavour) : HasNonabelianColoring (blockLetters a f) := by
  cases a <;> cases f
  exacts [protonInv, neutronInv, proton, neutron]

end QOU.MassTheory.NucleonCover
