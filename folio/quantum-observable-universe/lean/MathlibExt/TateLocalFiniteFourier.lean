import Mathlib.NumberTheory.GaussSum
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# Tate's local functional equations at the finite places, by finite Fourier analysis

Tate's thesis (Tate 1950; printed in Cassels–Fröhlich 1967) proves the functional equation `ξ(s) = ξ(1 − s)` as Poisson
summation on the adeles `𝔸 = ℝ × ∏'_p ℚ_p`. It factors into one local functional equation per
place: `Z(f̂_v, 1 − s)/L_v(1 − s) = γ_v(s)·Z(f_v, s)/L_v(s)`. This file proves the
finite-place factors by finite character sums. Nothing here is analytic.

* **Finite Fourier on `ℤ/N`** (`fourier`, `fourier_ind`): the transform of a subgroup
  indicator is `|H|·1_{H^⊥}`. With a primitive character, `|H|·|H^⊥| = N`
  (`card_mul_card_annihilator`).
* **The lattice family is self-dual** (`annihilator_lattice`, `pow_mul_eq_zero_iff`,
  `fourier_ind_lattice`, `card_lattice_mul_card_lattice`): on `ℤ/p^n`,
  `(p^a)^⊥ = (p^{n−a})`. Normalised by `1/p^n` this is `(1_{p^a ℤ_p})^ = p^{−a} 1_{p^{−a} ℤ_p}`;
  at `a = 0`, `1_{ℤ_p}` is self-dual.
* **The unramified local zeta integral is rational in `T = p^{−s}`** (`layerSum_mul_one_sub`):
  `Z(1_{p^a ℤ_p}) = Σ_{k ≥ a} T^k = T^a/(1 − T) = T^a·L_p(s)`.
* **The local functional equation** (`local_functional_equation`,
  `local_functional_equation_sum`): `s ↦ 1 − s` is `T ↦ (pT)^{−1}` (`dualVar`); the Fourier
  factor `p^{−a}` exactly cancels `(pT)^a`, so `γ_p = 1` for every `ℤ_p^×`-invariant
  Schwartz–Bruhat function. An identity over any commutative ring in which `p`, `T`, `1 − T`
  and `1 − pT` are units (`Ring.inverse` for the Euler factor).
* **A ramified quadratic place** (`ramified_epsilon_sq`): the `ε`-factor is a normalised Gauss
  sum `G` with `G² = χ(−1)·p` (Mathlib `gaussSum_sq`).

**Where analysis remains.** Only the real place: the Gaussian `e^{−πx²}` is self-dual under the
real Fourier transform, which gives `θ(1/x) = √x·θ(x)` and the factor `Γ_ℝ(s)`. No inverse limit
over the levels `ℤ/N` reaches it.

Sorry-free, axiom-free, no analysis; importable without `QOU.Transcendental`.
-/

namespace TateLocal

open Finset AddChar

section Orthogonality

variable {G R : Type*} [AddCommGroup G] [Fintype G] [CommRing R] [IsDomain R]

theorem sum_subgroup (H : AddSubgroup G) [DecidablePred (· ∈ H)] [DecidableEq R]
    (χ : AddChar G R) :
    ∑ x ∈ univ.filter (· ∈ H), χ x =
      if ∀ x ∈ H, χ x = 1 then (Fintype.card H : R) else 0 := by
  rw [Finset.sum_subtype (p := (· ∈ H)) _ (by simp)]
  have := AddChar.sum_eq_ite (χ.compAddMonoidHom H.subtype)
  simp only [compAddMonoidHom_apply, AddSubgroup.coe_subtype] at this
  rw [this]
  congr 1
  apply propext
  constructor
  · intro h x hx
    have := congrArg (fun φ : AddChar H R => φ ⟨x, hx⟩) h
    simpa using this
  · intro h
    ext ⟨x, hx⟩
    simpa using h x hx

end Orthogonality

section Fourier

set_option linter.unusedSectionVars false

variable {N : ℕ} [NeZero N] {R : Type*} [CommRing R] [IsDomain R]

/-- The finite Fourier transform on `ℤ/N` with respect to an additive character `ψ`:
`f̂(ξ) = Σ_x f(x) ψ(xξ)` (unnormalised counting measure). -/
def fourier (ψ : AddChar (ZMod N) R) (f : ZMod N → R) (ξ : ZMod N) : R :=
  ∑ x, f x * ψ (x * ξ)

/-- The indicator function of a subgroup. -/
def ind (H : AddSubgroup (ZMod N)) [DecidablePred (· ∈ H)] : ZMod N → R :=
  fun x => if x ∈ H then 1 else 0

/-- **The Fourier transform of a subgroup indicator** is `|H|` times the indicator of its
annihilator `H^⊥ = {ξ | ψ(xξ) = 1 for all x ∈ H}`. A finite character-sum identity. -/
theorem fourier_ind [DecidableEq R] (ψ : AddChar (ZMod N) R) (H : AddSubgroup (ZMod N))
    [DecidablePred (· ∈ H)] (ξ : ZMod N) :
    fourier ψ (ind H) ξ =
      if ∀ x ∈ H, ψ (x * ξ) = 1 then (Fintype.card H : R) else 0 := by
  have h := sum_subgroup H (ψ.mulShift ξ)
  simp only [mulShift_apply] at h
  simp only [fourier, ind, ite_mul, one_mul, zero_mul]
  rw [← Finset.sum_filter]
  simp_rw [mul_comm _ ξ]
  exact h

/-- The lattice `p^a ℤ_p` read at level `p^n`: the multiples of `c = p^a` in `ℤ/N`. -/
def lattice (c : ZMod N) : AddSubgroup (ZMod N) := (AddMonoidHom.mulLeft c).range

theorem mem_lattice {c x : ZMod N} : x ∈ lattice c ↔ ∃ y, c * y = x := Iff.rfl

instance instDecidableMemLattice (c : ZMod N) : DecidablePred (· ∈ lattice c) :=
  fun _ => Fintype.decidableExistsFintype

/-- **The annihilator of a lattice, for a primitive character:** `ψ(xξ) = 1` on all
multiples `x` of `c` iff `c ξ = 0`. -/
theorem annihilator_lattice {ψ : AddChar (ZMod N) R} (hψ : ψ.IsPrimitive) (c ξ : ZMod N) :
    (∀ x ∈ lattice c, ψ (x * ξ) = 1) ↔ c * ξ = 0 := by
  constructor
  · intro h
    by_contra hne
    apply hψ hne
    ext y
    simp only [mulShift_apply, AddChar.one_apply]
    have := h (c * y) ⟨y, rfl⟩
    rwa [show c * y * ξ = c * ξ * y by ring] at this
  · rintro h x ⟨y, rfl⟩
    simp only [AddMonoidHom.coe_mulLeft]
    rw [show c * y * ξ = c * ξ * y by ring, h, zero_mul, map_zero_eq_one]

/-- **Self-duality of the lattice family `p^a ℤ_p`** at level `p^n`: for `a ≤ n`,
`p^a ξ = 0` in `ℤ/p^n` iff `ξ` is a multiple of `p^{n−a}`. So `(p^a)^⊥ = (p^{n−a})`. -/
theorem pow_mul_eq_zero_iff (p n a : ℕ) [NeZero (p ^ n)] (hp : 0 < p) (ha : a ≤ n)
    (ξ : ZMod (p ^ n)) : (p ^ a : ZMod (p ^ n)) * ξ = 0 ↔ ξ ∈ lattice (p ^ (n - a) : ZMod (p ^ n)) := by
  rw [mem_lattice]
  have hn : p ^ n = p ^ a * p ^ (n - a) := by rw [← pow_add, Nat.add_sub_cancel' ha]
  constructor
  · intro h
    rw [← ZMod.natCast_zmod_val ξ] at h
    have h' : ((p ^ a * ξ.val : ℕ) : ZMod (p ^ n)) = 0 := by push_cast; exact h
    rw [ZMod.natCast_eq_zero_iff] at h'
    have h'' : p ^ a * p ^ (n - a) ∣ p ^ a * ξ.val := hn ▸ h'
    obtain ⟨y, hy⟩ := Nat.dvd_of_mul_dvd_mul_left (pow_pos hp a) h''
    refine ⟨(y : ZMod (p ^ n)), ?_⟩
    rw [← ZMod.natCast_zmod_val ξ, hy]
    push_cast; ring
  · rintro ⟨y, rfl⟩
    rw [← mul_assoc, ← pow_add, Nat.add_sub_cancel' ha]
    have : ((p ^ n : ℕ) : ZMod (p ^ n)) = 0 := ZMod.natCast_self _
    push_cast at this
    rw [this, zero_mul]

/-- **`|H| · |H^⊥| = N`** for a primitive character, from summing `fourier_ind` over `ξ` and
the orthogonality `Σ_ξ ψ(xξ) = N·[x = 0]`. -/
theorem card_mul_card_annihilator [CharZero R] [DecidableEq R] {ψ : AddChar (ZMod N) R}
    (hψ : ψ.IsPrimitive) (H : AddSubgroup (ZMod N)) [DecidablePred (· ∈ H)] :
    Fintype.card H * (univ.filter (fun ξ : ZMod N => ∀ x ∈ H, ψ (x * ξ) = 1)).card = N := by
  have key : ∑ ξ, fourier ψ (ind H) ξ = (N : R) := by
    simp only [fourier]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
    have hs : ∀ x : ZMod N, ∑ ξ : ZMod N, ψ (x * ξ) = if x = 0 then (N : R) else 0 := by
      intro x
      simp_rw [mul_comm x]
      rw [AddChar.sum_mulShift x hψ, ZMod.card]
      split_ifs <;> simp
    simp_rw [hs, mul_ite, mul_zero]
    rw [Finset.sum_ite_eq' univ (0 : ZMod N)]
    simp [ind, H.zero_mem]
  simp_rw [fourier_ind] at key
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul] at key
  rw [mul_comm] at key
  exact_mod_cast key

/-- **The lattice family is self-dual at every level:** with `ψ` primitive on `ℤ/p^n` and
`a ≤ n`, `|p^a ℤ/p^n| · |p^{n−a} ℤ/p^n| = p^n`, and the Fourier transform of `1_{(p^a)}` is
`|(p^a)|·1_{(p^{n−a})}`. Normalised by the counting measure `1/p^n`, this is
`(1_{p^a ℤ_p})^ = p^{−a}·1_{p^{−a} ℤ_p}`; at `a = 0` it says `1_{ℤ_p}` is self-dual. -/
theorem fourier_ind_lattice [DecidableEq R] {p n a : ℕ} [NeZero (p ^ n)] (hp : 0 < p) (ha : a ≤ n)
    {ψ : AddChar (ZMod (p ^ n)) R} (hψ : ψ.IsPrimitive) (ξ : ZMod (p ^ n)) :
    fourier ψ (ind (lattice (p ^ a : ZMod (p ^ n)))) ξ =
      (Fintype.card (lattice (p ^ a : ZMod (p ^ n))) : R) *
        ind (lattice (p ^ (n - a) : ZMod (p ^ n))) ξ := by
  rw [fourier_ind]
  simp only [annihilator_lattice hψ, pow_mul_eq_zero_iff p n a hp ha, ind]
  split_ifs <;> simp

theorem card_lattice_mul_card_lattice [CharZero R] [DecidableEq R] {p n a : ℕ} [NeZero (p ^ n)]
    (hp : 0 < p) (ha : a ≤ n) {ψ : AddChar (ZMod (p ^ n)) R} (hψ : ψ.IsPrimitive) :
    Fintype.card (lattice (p ^ a : ZMod (p ^ n))) *
      Fintype.card (lattice (p ^ (n - a) : ZMod (p ^ n))) = p ^ n := by
  have h := card_mul_card_annihilator hψ (lattice (p ^ a : ZMod (p ^ n)))
  have hf : (univ.filter (fun ξ : ZMod (p ^ n) =>
      ∀ x ∈ lattice (p ^ a : ZMod (p ^ n)), ψ (x * ξ) = 1)) =
      univ.filter (· ∈ lattice (p ^ (n - a) : ZMod (p ^ n))) := by
    ext ξ
    simp only [mem_filter, mem_univ, true_and]
    rw [annihilator_lattice hψ, pow_mul_eq_zero_iff p n a hp ha]
  rw [hf, ← Fintype.card_subtype] at h
  convert h using 3

end Fourier

/-! ## The unramified local zeta integral as a rational function of `T = p^{−s}` -/

section LocalZeta

open PowerSeries

/-- **The layer sum.** `Z(1_{p^a ℤ_p}, s) = Σ_{k ≥ a} T^k` with `T = p^{−s}` (the multiplicative
Haar measure gives each layer `p^k ℤ_p^×` volume `1`). As a formal power series it satisfies
`(1 − T)·Z = T^a`, i.e. `Z = T^a/(1 − T) = T^a · L_p(s)`. -/
theorem layerSum_mul_one_sub (K : Type*) [CommRing K] (a : ℕ) :
    (1 - X) * PowerSeries.mk (fun k => if a ≤ k then (1 : K) else 0) = X ^ a := by
  ext n
  rw [sub_mul, one_mul, map_sub, coeff_X_pow]
  rcases n with _ | n
  · simp only [coeff_mk, coeff_zero_X_mul, sub_zero]
    by_cases h : a = 0
    · simp [h]
    · rw [if_neg (by omega), if_neg (by omega)]
  · rw [coeff_succ_X_mul]
    simp only [coeff_mk]
    by_cases h1 : a ≤ n
    · rw [if_pos (by omega), if_pos h1, if_neg (by omega), sub_self]
    · by_cases h2 : n + 1 = a
      · rw [if_pos (by omega), if_neg h1, if_pos h2, sub_zero]
      · rw [if_neg (by omega), if_neg h1, if_neg h2, sub_zero]

variable {R : Type*} [CommRing R]

/-- The local Euler factor `L_p(s) = (1 − p^{−s})^{−1}` as a function of `T = p^{−s}`, over a
commutative ring (`Ring.inverse`, the inverse wherever `1 − T` is a unit). -/
noncomputable def eulerFactor (T : R) : R := Ring.inverse (1 - T)

/-- The local zeta integral of `1_{p^a ℤ_p}` (`a ∈ ℤ`): `T^a/(1 − T)`, for a unit `T`. -/
noncomputable def latticeZeta (a : ℤ) (T : Rˣ) : R := ((T ^ a : Rˣ) : R) * Ring.inverse (1 - (T : R))

/-- `s ↦ 1 − s` in the variable `T = p^{−s}`: `p^{−(1−s)} = (pT)^{−1}`. -/
def dualVar (p T : Rˣ) : Rˣ := (p * T)⁻¹

/-- `Z(1_{p^a ℤ_p})/L_p = T^a` whenever `1 − T` is a unit. -/
theorem latticeZeta_mul_inverse_eulerFactor (a : ℤ) (T : Rˣ) (hT1 : IsUnit (1 - (T : R))) :
    latticeZeta a T * Ring.inverse (eulerFactor (T : R)) = ((T ^ a : Rˣ) : R) := by
  obtain ⟨v, hv⟩ := hT1
  rw [latticeZeta, eulerFactor, ← hv, Ring.inverse_unit, Ring.inverse_unit, mul_assoc,
    inv_inv, Units.inv_mul, mul_one]

/-- If `1 − u` is a unit then so is `1 − u⁻¹ = −u⁻¹(1 − u)`. -/
theorem isUnit_one_sub_inv (u : Rˣ) (hu : IsUnit (1 - (u : R))) :
    IsUnit (1 - ((u⁻¹ : Rˣ) : R)) := by
  have h : (1 - ((u⁻¹ : Rˣ) : R)) = -((u⁻¹ : Rˣ) : R) * (1 - (u : R)) := by
    linear_combination (-1 : R) * Units.inv_mul u
  rw [h]
  exact ((Units.isUnit u⁻¹).neg).mul hu

/-- **Tate's local functional equation at an unramified prime, for the lattice family.**
The Fourier transform of `1_{p^a ℤ_p}` is `p^{−a}·1_{p^{−a} ℤ_p}` (`fourier_ind_lattice`).
Then `Z(f̂, 1 − s)/L_p(1 − s) = Z(f, s)/L_p(s)` with `γ`-factor `1`, as an identity over any
commutative ring in which `p`, `T`, `1 − T` and `1 − pT` are units (over a field: `p, T ≠ 0`,
`T ≠ 1`, `pT ≠ 1`): both sides equal `T^a`. -/
theorem local_functional_equation (p T : Rˣ) (hT1 : IsUnit (1 - (T : R)))
    (hpT : IsUnit (1 - ((p * T : Rˣ) : R))) (a : ℤ) :
    ((p ^ (-a) : Rˣ) : R) * latticeZeta (-a) (dualVar p T) *
        Ring.inverse (eulerFactor ((dualVar p T : Rˣ) : R)) =
      latticeZeta a T * Ring.inverse (eulerFactor (T : R)) := by
  have hd : IsUnit (1 - ((dualVar p T : Rˣ) : R)) := isUnit_one_sub_inv (p * T) hpT
  rw [mul_assoc, latticeZeta_mul_inverse_eulerFactor _ _ hd,
    latticeZeta_mul_inverse_eulerFactor _ _ hT1, ← Units.val_mul, dualVar, inv_zpow', neg_neg,
    mul_zpow, ← mul_assoc, ← zpow_add, neg_add_cancel, zpow_zero, one_mul]

/-- By linearity the local functional equation holds for every finite combination
`f = Σ_a c_a 1_{p^a ℤ_p}`, i.e. every `ℤ_p^×`-invariant Schwartz–Bruhat function
(`1_{p^a ℤ_p^×} = 1_{p^a ℤ_p} − 1_{p^{a+1} ℤ_p}`). -/
theorem local_functional_equation_sum (p T : Rˣ) (hT1 : IsUnit (1 - (T : R)))
    (hpT : IsUnit (1 - ((p * T : Rˣ) : R))) (s : Finset ℤ) (c : ℤ → R) :
    (∑ a ∈ s, c a * (((p ^ (-a) : Rˣ) : R) * latticeZeta (-a) (dualVar p T))) *
        Ring.inverse (eulerFactor ((dualVar p T : Rˣ) : R)) =
      (∑ a ∈ s, c a * latticeZeta a T) * Ring.inverse (eulerFactor (T : R)) := by
  rw [Finset.sum_mul, Finset.sum_mul]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [mul_assoc (c a), local_functional_equation p T hT1 hpT a, mul_assoc]

end LocalZeta

/-! ## A ramified quadratic place: the `ε`-factor is a normalised Gauss sum -/

section Ramified

/-- **Ramified quadratic local factor.** For a nontrivial quadratic character `χ` of
`(ℤ/p)^×` and a primitive additive character `ψ`, the Gauss sum `G = Σ χ(x)ψ(x)` (which is the
local `ε`-factor up to the normalisation `√p`) satisfies `G² = χ(−1)·p`. So the normalised
`ε = G/√p` has `ε² = χ(−1)`: a root of unity, fixed by finite character sums. This is Mathlib's
`gaussSum_sq`, read at the place `p`. -/
theorem ramified_epsilon_sq {p : ℕ} [Fact p.Prime] {R' : Type*} [CommRing R'] [IsDomain R']
    {χ : MulChar (ZMod p) R'} (hχ₁ : χ ≠ 1) (hχ₂ : χ.IsQuadratic)
    {ψ : AddChar (ZMod p) R'} (hψ : ψ.IsPrimitive) :
    gaussSum χ ψ ^ 2 = χ (-1) * p := by
  rw [gaussSum_sq hχ₁ hχ₂ hψ, ZMod.card]

end Ramified

end TateLocal

