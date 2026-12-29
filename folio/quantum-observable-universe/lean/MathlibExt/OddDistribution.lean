import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Nat.ChineseRemainder
import Mathlib.Data.Rat.Floor
import Mathlib.Data.ZMod.Units
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.NumberTheory.DirichletCharacter.Basic
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# Odd distributions on `ℤ/N`

A function `g` on `ℤ/N` with values in a `ℚ`-vector space is a distribution when
`Σ_{p y = p x} g(y) = g(p x)` for every prime `p ∣ N`. The first Bernoulli function
`B₁(r/N) = r/N - 1/2` (and `0` at `r = 0`) is an odd distribution, and every odd distribution is a
combination of its translates `r ↦ B₁(t r)`, `t` a unit (Yamamoto, Kubert). The statement is used in
dual form (`sum_smul_eq_zero`): a weight `f` with `Σ_r f(r) B₁(t r) = 0` for every unit `t` satisfies
`Σ_r f(r) g(r) = 0` for every odd distribution `g`.

The proof splits a distribution into its components under the characters `χ` of `(ℤ/N)ˣ`. An even
component of an odd distribution is `0`. A component is determined by its value at `1/f`, where `f`
is the conductor of `χ` (`eq_zero_of_conductor`), so it is proportional to the component of `B₁` as
soon as the latter is nonzero there. That value is a nonzero multiple of the Bernoulli number of the
primitive character (`component_bernoulliOne`). Its nonvanishing is `L(1, χ) ≠ 0`, an analytic input
that enters as the hypothesis `hB`.

Refs: K. Yamamoto, *The gap group of multiplicative relationships of Gaussian sums* (1975);
D. Kubert, *The universal ordinary distribution*, Bull. Soc. Math. France 107 (1979) 179–202;
N. Koblitz, A. Ogus, appendix to P. Deligne, *Valeurs de fonctions L et périodes d'intégrales*,
Proc. Sympos. Pure Math. 33 (1979), part 2, 343–346.
-/

set_option autoImplicit false
open Finset

namespace OddDistribution

/-- `g` satisfies the distribution relations of prime step at level `N`:
`Σ_{p y = p x} g(y) = g(p x)` for every prime `p ∣ N`. -/
def IsDistribution {N : ℕ} [NeZero N] {W : Type*} [AddCommMonoid W] (g : ZMod N → W) : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ N → ∀ x : ZMod N,
    ∑ y ∈ univ.filter (fun y => (p : ZMod N) * y = p * x), g y = g (p * x)

section
variable {R : Type*} [CommMonoidWithZero R] {N : ℕ} [NeZero N]

/-- A unit mod `N` that is `1` mod `M`. -/
theorem unitsMap_eq_one_iff {M : ℕ} (hM : M ∣ N) (u : (ZMod N)ˣ) :
    ZMod.unitsMap hM u = 1 ↔ ((u : ZMod N).val : ZMod M) = 1 := by
  rw [Units.ext_iff, ZMod.unitsMap_val, Units.val_one, ZMod.natCast_val]

/-- **The conductor divides every level through which the character factors.** -/
theorem conductor_dvd {χ : DirichletCharacter R N} {M : ℕ} (h : χ.FactorsThrough M) :
    χ.conductor ∣ M := by
  have hc := χ.factorsThrough_conductor
  set f := χ.conductor
  have hf0 : f ≠ 0 := χ.conductor_ne_zero
  have hg : χ.FactorsThrough (Nat.gcd M f) := by
    have hd : Nat.gcd M f ∣ N := (Nat.gcd_dvd_right _ _).trans hc.dvd
    rw [DirichletCharacter.factorsThrough_iff_ker_unitsMap hd]
    intro u hu
    rw [MonoidHom.mem_ker, unitsMap_eq_one_iff] at hu
    have h1 : 1 ≡ (u : ZMod N).val [MOD Nat.gcd M f] := by
      rw [← ZMod.natCast_eq_natCast_iff]; simpa using hu.symm
    obtain ⟨k, hk1, hk2⟩ := Nat.chineseRemainder' h1
    have c1 : k.Coprime M := by
      rw [Nat.coprime_iff_gcd_eq_one, hk1.gcd_eq, Nat.gcd_one_left]
    have c2 : k.Coprime f := by
      rw [Nat.coprime_iff_gcd_eq_one, hk2.gcd_eq]
      exact Nat.Coprime.coprime_dvd_right hc.dvd (ZMod.val_coe_unit_coprime u)
    have hl : Nat.lcm M f ∣ N := Nat.lcm_dvd h.dvd hc.dvd
    have c3 : k.Coprime (Nat.lcm M f) :=
      Nat.Coprime.coprime_dvd_right (Nat.lcm_dvd_mul M f) (c1.mul_right c2)
    obtain ⟨v, hv⟩ := ZMod.unitsMap_surjective hl (ZMod.unitOfCoprime k c3)
    have hvl : ((v : ZMod N).val : ZMod (Nat.lcm M f)) = k := by
      have := congrArg Units.val hv
      rwa [ZMod.unitsMap_val, ZMod.coe_unitOfCoprime, ← ZMod.natCast_val] at this
    have hvk : (v : ZMod N).val ≡ k [MOD Nat.lcm M f] := (ZMod.natCast_eq_natCast_iff _ _ _).mp hvl
    have hvM : ZMod.unitsMap h.dvd v = 1 := by
      rw [unitsMap_eq_one_iff, ← Nat.cast_one, ZMod.natCast_eq_natCast_iff]
      exact (hvk.of_dvd (Nat.dvd_lcm_left _ _)).trans hk1
    have hvf : ZMod.unitsMap hc.dvd (v⁻¹ * u) = 1 := by
      rw [map_mul, map_inv, inv_mul_eq_one, Units.ext_iff, ZMod.unitsMap_val, ZMod.unitsMap_val,
        ← ZMod.natCast_val, ← ZMod.natCast_val, ZMod.natCast_eq_natCast_iff]
      exact (hvk.of_dvd (Nat.dvd_lcm_right _ _)).trans hk2
    have e1 := (DirichletCharacter.factorsThrough_iff_ker_unitsMap h.dvd).mp h hvM
    have e2 := (DirichletCharacter.factorsThrough_iff_ker_unitsMap hc.dvd).mp hc hvf
    have := mul_mem e1 e2
    rwa [mul_inv_cancel_left] at this
  have hle : f ≤ Nat.gcd M f := Nat.sInf_le hg
  have : Nat.gcd M f = f := le_antisymm (Nat.le_of_dvd (Nat.pos_of_ne_zero hf0)
    (Nat.gcd_dvd_right _ _)) hle
  exact this ▸ Nat.gcd_dvd_left M f
end

/-- A sum whose terms are `0` or `c` is a multiple of `c`. -/
theorem sum_eq_nsmul {ι W : Type*} [DecidableEq ι] [AddCommMonoid W] {g : ι → W} {c : W}
    {s : Finset ι} (h : ∀ y ∈ s, g y = 0 ∨ g y = c) : ∃ k : ℕ, ∑ y ∈ s, g y = k • c := by
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert a s ha ih =>
    obtain ⟨k, hk⟩ := ih fun y hy => h y (mem_insert_of_mem hy)
    rw [sum_insert ha, hk]
    rcases h a (mem_insert_self a s) with h | h
    · exact ⟨k, by rw [h, zero_add]⟩
    · exact ⟨k + 1, by rw [h, succ_nsmul, add_comm]⟩

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R] {N : ℕ} [NeZero N]

/-- **An equivariant distribution is determined by its value at `1/f`**, `f` the conductor. -/
theorem eq_zero_of_conductor {χ : DirichletCharacter R N} {g : ZMod N → R}
    (hg : ∀ (u : (ZMod N)ˣ) (r : ZMod N), g (u * r) = χ u * g r) (hd : IsDistribution g)
    (h0 : g ((N / χ.conductor : ℕ) : ZMod N) = 0) (r : ZMod N) : g r = 0 := by
  have hN : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  -- it is enough to treat the divisors
  have key : ∀ M : ℕ, M ∣ N → g ((N / M : ℕ) : ZMod N) = 0 := by
    intro M
    induction M using Nat.strong_induction_on with
    | _ M ih =>
    intro hM
    have hM0 : 0 < M := Nat.pos_of_dvd_of_pos hM hN
    by_cases hf : χ.FactorsThrough M
    swap
    · rw [DirichletCharacter.factorsThrough_iff_ker_unitsMap hM, SetLike.not_le_iff_exists] at hf
      obtain ⟨u, hu, hχ⟩ := hf
      rw [MonoidHom.mem_ker, unitsMap_eq_one_iff] at hu
      have hu' : (u : ZMod N) * ((N / M : ℕ) : ZMod N) = ((N / M : ℕ) : ZMod N) := by
        have h1 : (u : ZMod N).val ≡ 1 [MOD M] := by
          rw [← ZMod.natCast_eq_natCast_iff]; simpa using hu
        have h2 := h1.mul_right' (N / M)
        rw [Nat.mul_div_cancel' hM, one_mul] at h2
        have h3 := (ZMod.natCast_eq_natCast_iff _ _ N).mpr h2
        simpa using h3
      have h4 := hg u ((N / M : ℕ) : ZMod N)
      rw [hu'] at h4
      have h5 : χ u ≠ 1 := fun h => hχ (by
        rw [MonoidHom.mem_ker, Units.ext_iff, MulChar.coe_toUnitHom, Units.val_one]; exact h)
      have h6 : (1 - χ u) * g ((N / M : ℕ) : ZMod N) = 0 := by linear_combination h4
      exact (mul_eq_zero.mp h6).resolve_left (sub_ne_zero.mpr h5.symm)
    · have hfM := conductor_dvd hf
      obtain ⟨c, hc⟩ := hfM
      by_cases hc1 : c = 1
      · rw [hc, hc1, mul_one]; exact h0
      obtain ⟨p, hp, hpc⟩ := Nat.exists_prime_and_dvd hc1
      have hpM : p ∣ M := hc ▸ hpc.mul_left _
      have hMp : χ.conductor ∣ M / p := by
        obtain ⟨e, rfl⟩ := hpc
        rw [hc, ← mul_assoc, mul_comm _ p, mul_assoc, Nat.mul_div_cancel_left _ hp.pos]
        exact Dvd.intro _ rfl
      have hMpN : M / p ∣ N := (Nat.div_dvd_of_dvd hpM).trans hM
      have hlt : M / p < M := Nat.div_lt_self hM0 hp.one_lt
      set d : ℕ := N / M
      have hNM : N = M * d := (Nat.mul_div_cancel' hM).symm
      have hpd : p * d = N / (M / p) := by
        obtain ⟨e, he⟩ := hpM
        have he0 : 0 < e := Nat.pos_of_ne_zero (by rintro rfl; simp [he] at hM0)
        rw [he, Nat.mul_div_cancel_left _ hp.pos]
        refine (Nat.div_eq_of_eq_mul_right he0 ?_).symm
        rw [hNM, he]; ring
      have hrel := hd p hp (hpM.trans hM) (d : ZMod N)
      have hz : g ((p : ZMod N) * d) = 0 := by
        have := ih _ hlt hMpN; rw [← hpd] at this; simpa using this
      rw [hz] at hrel
      -- every term of the fibre is `0` or `g d`
      have hterm : ∀ y ∈ univ.filter (fun y : ZMod N => (p : ZMod N) * y = p * d),
          g y = 0 ∨ g y = g d := by
        intro y hy
        rw [mem_filter] at hy
        refine or_iff_not_imp_left.mpr fun h => ?_
        obtain ⟨d', hd', u, hu, rfl⟩ := y.eq_unit_mul_divisor
        lift u to (ZMod N)ˣ using hu
        obtain ⟨M', hM'⟩ := hd'
        have hM'N : M' ∣ N := Dvd.intro_left _ hM'.symm
        have hM'0 : 0 < M' := Nat.pos_of_dvd_of_pos hM'N hN
        have hd'e : d' = N / M' := (Nat.div_eq_of_eq_mul_left hM'0 hM').symm
        -- the order of `y` divides `M`
        have hMd : (M : ZMod N) * d' = 0 := by
          obtain ⟨e, he⟩ := hpM
          have h1 : (M : ZMod N) * (u * d') = 0 := by
            rw [he]; push_cast
            calc (p : ZMod N) * e * (u * d') = e * (p * (u * d')) := by ring
              _ = e * (p * d) := by rw [hy.2]
              _ = ((M * d : ℕ) : ZMod N) := by rw [he]; push_cast; ring
              _ = 0 := by rw [← hNM, ZMod.natCast_self]
          calc (M : ZMod N) * d' = (u⁻¹ : (ZMod N)ˣ) * ((M : ZMod N) * (u * d')) := by
                rw [mul_left_comm (M : ZMod N), Units.inv_mul_cancel_left]
            _ = 0 := by rw [h1, mul_zero]
        have hMM : M' ∣ M := by
          have h1 : N ∣ M * d' := by
            rw [← ZMod.natCast_eq_zero_iff]; push_cast; exact hMd
          have hd'0 : 0 < d' := Nat.pos_of_ne_zero (by rintro rfl; simp at hM'; omega)
          rw [hM', mul_comm d' M'] at h1
          exact Nat.dvd_of_mul_dvd_mul_right hd'0 h1
        rcases (Nat.le_of_dvd hM0 hMM).lt_or_eq with hlt' | heq
        · exfalso; apply h
          rw [hg, hd'e, ih _ hlt' hM'N, mul_zero]
        · have hdd : d' = d := by rw [hd'e, heq]
          rw [hdd, hg]
          have hu1 : ZMod.unitsMap hMpN u = 1 := by
            rw [unitsMap_eq_one_iff, ← Nat.cast_one, ZMod.natCast_eq_natCast_iff]
            have h1 : (((p * d) * (u : ZMod N).val : ℕ) : ZMod N) = ((p * d) * 1 : ℕ) := by
              push_cast; rw [hdd] at hy
              rw [ZMod.natCast_val, ZMod.cast_id]
              linear_combination hy.2
            have h2 := (ZMod.natCast_eq_natCast_iff _ _ _).mp h1
            have h3 : N = p * d * (M / p) := by
              rw [hpd, Nat.div_mul_cancel hMpN]
            have h2 := h2.of_dvd (dvd_of_eq h3.symm)
            exact Nat.ModEq.mul_left_cancel' (by rw [hpd]; exact
              (Nat.div_pos (Nat.le_of_dvd hN hMpN) (Nat.div_pos (Nat.le_of_dvd hM0 hpM) hp.pos)).ne') h2
          have h2 := (DirichletCharacter.factorsThrough_iff_ker_unitsMap χ.factorsThrough_conductor.dvd).mp
            χ.factorsThrough_conductor (show u ∈ _ from by
              rw [MonoidHom.mem_ker, unitsMap_eq_one_iff, ← Nat.cast_one,
                ZMod.natCast_eq_natCast_iff]
              rw [unitsMap_eq_one_iff, ← Nat.cast_one, ZMod.natCast_eq_natCast_iff] at hu1
              exact hu1.of_dvd hMp)
          have h3 : χ u = 1 := by
            have := congrArg Units.val (MonoidHom.mem_ker.mp h2)
            rwa [MulChar.coe_toUnitHom] at this
          rw [h3, one_mul]
      have hmem : (d : ZMod N) ∈ univ.filter (fun y : ZMod N => (p : ZMod N) * y = p * d) := by simp
      obtain ⟨k, hk⟩ := sum_eq_nsmul (s := (univ.filter (fun y : ZMod N => (p : ZMod N) * y = p * d)).erase
        (d : ZMod N)) fun y hy => hterm y (mem_of_mem_erase hy)
      rw [← add_sum_erase _ _ hmem, hk, nsmul_eq_mul] at hrel
      have h7 : ((k + 1 : ℕ) : R) * g (d : ZMod N) = 0 := by push_cast; linear_combination hrel
      exact (mul_eq_zero.mp h7).resolve_left (Nat.cast_ne_zero.mpr k.succ_ne_zero)
  obtain ⟨d, hdN, u, hu, rfl⟩ := r.eq_unit_mul_divisor
  lift u to (ZMod N)ˣ using hu
  have := key (N / d) (Nat.div_dvd_of_dvd hdN)
  rw [Nat.div_div_self hdN hN.ne'] at this
  rw [hg, this, mul_zero]

end OddDistribution

namespace OddDistribution
variable {N : ℕ} [NeZero N]

/-- The odd Bernoulli distribution `B₁(r/N) = r/N - 1/2` for `0 < r < N`, and `0` at `r = 0`. -/
def bernoulliOne (r : ZMod N) : ℚ := if r = 0 then 0 else (r.val : ℚ) / N - 1 / 2

theorem bernoulliOne_neg (r : ZMod N) : bernoulliOne (-r) = -bernoulliOne r := by
  have hN : (N : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne N)
  by_cases h : r = 0
  · simp [bernoulliOne, h]
  · haveI : NeZero r := ⟨h⟩
    rw [bernoulliOne, bernoulliOne, if_neg (neg_ne_zero.mpr h), if_neg h, ZMod.val_neg_of_ne_zero,
      Nat.cast_sub (ZMod.val_lt r).le, sub_div, div_self hN]
    ring

section
variable {R : Type*} [CommRing R]

/-- The `χ`-component of a function on `ℤ/N`. -/
def component (χ : DirichletCharacter R N) (g : ZMod N → R) (r : ZMod N) : R :=
  ∑ t : (ZMod N)ˣ, χ (t⁻¹ : (ZMod N)ˣ) * g (t * r)

theorem component_mul (χ : DirichletCharacter R N) (g : ZMod N → R) (u : (ZMod N)ˣ)
    (r : ZMod N) : component χ g (u * r) = χ u * component χ g r := by
  rw [component, component, ← Equiv.sum_comp (Equiv.mulRight u) fun t : (ZMod N)ˣ =>
    χ (t⁻¹ : (ZMod N)ˣ) * g (t * r), mul_sum]
  refine sum_congr rfl fun t _ => ?_
  rw [Equiv.coe_mulRight, ← mul_assoc (χ u), ← map_mul, ← Units.val_mul, mul_inv, mul_comm t⁻¹,
    mul_inv_cancel_left, Units.val_mul, mul_assoc]

theorem component_distribution (χ : DirichletCharacter R N) {g : ZMod N → R}
    (hd : IsDistribution g) : IsDistribution (component χ g) := by
  intro p hp hpN x
  simp only [component]
  rw [sum_comm]
  refine sum_congr rfl fun t _ => ?_
  rw [← mul_sum, show (t : ZMod N) * (p * x) = p * (t * x) by ring, ← hd p hp hpN (t * x)]
  congr 1
  refine sum_bij (fun y _ => (t : ZMod N) * y) (fun y hy => ?_) (fun a _ b _ h => ?_)
    (fun y hy => ⟨(t⁻¹ : (ZMod N)ˣ) * y, ?_, ?_⟩) (fun _ _ => rfl)
  · rw [mem_filter] at hy ⊢
    refine ⟨mem_univ _, ?_⟩
    rw [mul_left_comm, hy.2]; ring
  · exact (Units.mul_right_inj t).mp h
  · rw [mem_filter] at hy ⊢
    refine ⟨mem_univ _, ?_⟩
    rw [mul_left_comm, hy.2, mul_left_comm (p : ZMod N), Units.inv_mul_cancel_left]
  · exact Units.mul_inv_cancel_left t y

theorem component_eq_zero_of_even [IsDomain R] [CharZero R] {χ : DirichletCharacter R N}
    (hχ : χ.Even) {g : ZMod N → R} (hg : ∀ r, g (-r) = -g r) (r : ZMod N) :
    component χ g r = 0 := by
  have h1 := component_mul χ g (-1) r
  have h2 : component χ g (((-1 : (ZMod N)ˣ) : ZMod N) * r) = -component χ g r := by
    simp only [component, ← sum_neg_distrib]
    refine sum_congr rfl fun t _ => ?_
    rw [Units.val_neg, Units.val_one, neg_one_mul, mul_neg, hg, mul_neg]
  rw [h2, Units.val_neg, Units.val_one, show χ (-1) = 1 from hχ, one_mul] at h1
  have h3 : (2 : R) * component χ g r = 0 := by linear_combination -h1
  exact (mul_eq_zero.mp h3).resolve_left two_ne_zero

theorem sum_mul_component (f g : ZMod N → R) (χ : DirichletCharacter R N) :
    ∑ r, f r * component χ g r
      = ∑ t : (ZMod N)ˣ, χ (t⁻¹ : (ZMod N)ˣ) * ∑ r, f r * g (t * r) := by
  simp only [component, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
end

/-- The fibre of multiplication by `p` over `p x`, listed by representatives. -/
theorem sum_fibre {W : Type*} [AddCommMonoid W] (g : ZMod N → W) {p m : ℕ} (hN : N = p * m)
    (x : ZMod N) :
    ∑ y ∈ univ.filter (fun y : ZMod N => (p : ZMod N) * y = p * x), g y
      = ∑ k ∈ range p, g ((x.val % m + k * m : ℕ) : ZMod N) := by
  have hN0 : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  have hm : 0 < m := Nat.pos_of_ne_zero (by rintro rfl; simp at hN; omega)
  have hp : 0 < p := Nat.pos_of_ne_zero (by rintro rfl; simp at hN; omega)
  have hlt : ∀ k ∈ range p, x.val % m + k * m < N := fun k hk => by
    have h1 := Nat.mod_lt x.val hm
    have h2 : (k + 1) * m ≤ p * m := Nat.mul_le_mul_right m (mem_range.mp hk)
    refine lt_of_lt_of_eq ?_ hN.symm
    linarith [add_mul k 1 m]
  have hiff : ∀ y : ZMod N, (p : ZMod N) * y = p * x ↔ y.val % m = x.val % m := fun y => by
    have h1 : (p : ZMod N) * y = p * x ↔ ((p * y.val : ℕ) : ZMod N) = ((p * x.val : ℕ) : ZMod N) := by
      push_cast; rw [ZMod.natCast_zmod_val, ZMod.natCast_zmod_val]
    rw [h1, ZMod.natCast_eq_natCast_iff]
    constructor
    · intro h; exact Nat.ModEq.mul_left_cancel' hp.ne' (h.of_dvd (dvd_of_eq hN.symm))
    · intro h; exact (Nat.ModEq.mul_left' p h).of_dvd (dvd_of_eq hN)
  symm
  refine sum_bij (fun k _ => ((x.val % m + k * m : ℕ) : ZMod N)) (fun k hk => ?_)
    (fun a ha b hb h => ?_) (fun y hy => ⟨y.val / m, ?_, ?_⟩) (fun _ _ => rfl)
  · rw [mem_filter, hiff, ZMod.val_natCast_of_lt (hlt k hk), Nat.add_mul_mod_self_right, Nat.mod_mod]
    exact ⟨mem_univ _, rfl⟩
  · have := congrArg ZMod.val h
    rw [ZMod.val_natCast_of_lt (hlt a ha), ZMod.val_natCast_of_lt (hlt b hb)] at this
    exact Nat.eq_of_mul_eq_mul_right hm (add_left_cancel this)
  · rw [mem_range]
    exact Nat.div_lt_of_lt_mul (lt_of_lt_of_eq (ZMod.val_lt y) (hN.trans (mul_comm p m)))
  · rw [mem_filter, hiff] at hy
    change ((x.val % m + y.val / m * m : ℕ) : ZMod N) = y
    rw [← hy.2, mul_comm (y.val / m), Nat.mod_add_div, ZMod.natCast_zmod_val]

/-- The product `p x`, by representatives. -/
theorem val_mul_natCast {p m : ℕ} (hN : N = p * m) (x : ZMod N) :
    ((p : ZMod N) * x).val = p * (x.val % m) := by
  conv_lhs => rw [← ZMod.natCast_zmod_val x, ← Nat.cast_mul, ZMod.val_natCast]
  exact (congrArg (p * x.val % ·) hN).trans (Nat.mul_mod_mul_left _ _ _)

/-- The distribution relations of prime step for `B₁`. -/
theorem bernoulliOne_distribution : IsDistribution (bernoulliOne (N := N)) := by
  rintro p hp ⟨m, hm⟩ x
  have hN0 : (N : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne N)
  have hm0 : 0 < m := Nat.pos_of_ne_zero (by rintro rfl; exact NeZero.ne N (by simpa using hm))
  have hNq : (N : ℚ) = p * m := by rw [hm]; push_cast; rfl
  have hpq : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hp.pos.ne'
  have hmq : (m : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hm0.ne'
  rw [sum_fibre _ hm]
  set a := x.val % m
  have hlt : ∀ k ∈ range p, a + k * m < N := fun k hk => by
    have h1 : a < m := Nat.mod_lt x.val hm0
    have h2 : (k + 1) * m ≤ p * m := Nat.mul_le_mul_right m (mem_range.mp hk)
    refine lt_of_lt_of_eq ?_ hm.symm
    linarith [add_mul k 1 m]
  have hb : ∀ k ∈ range p, a + k * m ≠ 0 →
      bernoulliOne ((a + k * m : ℕ) : ZMod N) = ((a : ℚ) + k * m) / N - 1 / 2 := fun k hk h => by
    rw [bernoulliOne, ZMod.val_natCast_of_lt (hlt k hk), if_neg]
    · push_cast; rfl
    · intro h0
      have := congrArg ZMod.val h0
      rw [ZMod.val_natCast_of_lt (hlt k hk), ZMod.val_zero] at this
      exact h this
  have hg : (∑ k ∈ range p, (k : ℚ)) = p * (p - 1) / 2 := by
    have := Finset.sum_range_id_mul_two p
    have h2 : ((∑ k ∈ range p, k : ℕ) : ℚ) * 2 = p * ((p - 1 : ℕ) : ℚ) := by exact_mod_cast this
    rw [Nat.cast_sum, Nat.cast_sub hp.one_lt.le, Nat.cast_one] at h2
    linear_combination h2 / 2
  have hv := val_mul_natCast hm x
  have e1 : (m : ℚ) * (m : ℚ)⁻¹ = 1 := mul_inv_cancel₀ hmq
  have e2 : (p : ℚ) * (p : ℚ)⁻¹ = 1 := mul_inv_cancel₀ hpq
  by_cases ha : a = 0
  · have h0 : (p : ZMod N) * x = 0 := by
      rw [← ZMod.val_eq_zero, hv, show x.val % m = 0 from ha, mul_zero]
    rw [h0, bernoulliOne, if_pos rfl]
    obtain ⟨q, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, (Nat.succ_pred_eq_of_pos hp.pos).symm⟩
    rw [sum_range_succ'] at hg ⊢
    rw [sum_congr rfl fun k hk => hb (k + 1) (by simpa using hk) (by positivity)]
    simp only [ha, zero_mul, add_zero, Nat.cast_zero, zero_add, bernoulliOne, if_true,
      sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, ← sum_div, ← sum_mul, hNq] at hg ⊢
    rw [hg]; push_cast at e2 ⊢
    rw [div_eq_mul_inv _ (((q : ℚ) + 1) * m), mul_inv]
    linear_combination (q : ℚ) / 2 * (((q : ℚ) + 1) * ((q : ℚ) + 1)⁻¹) * e1 + (q : ℚ) / 2 * e2
  · have h0 : (p : ZMod N) * x ≠ 0 := fun h => by
      rw [← ZMod.val_eq_zero, hv] at h
      exact (Nat.mul_ne_zero hp.pos.ne' ha) h
    rw [sum_congr rfl fun k hk => hb k hk (by omega), bernoulliOne, if_neg h0, hv]
    simp only [sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, ← sum_div, sum_add_distrib,
      ← sum_mul, hNq, hg]
    push_cast
    simp only [div_eq_mul_inv _ ((p : ℚ) * m), mul_inv]
    linear_combination ((p : ℚ) - 1) / 2 * ((p : ℚ) * (p : ℚ)⁻¹) * e1 + ((p : ℚ) - 1) / 2 * e2

/-- **Odd distributions are combinations of the translates of `B₁`**, in dual form: a weight that
kills every translate `r ↦ B₁(t r)` kills every odd distribution. The hypothesis `hB` is the
nonvanishing of `B_{1,χ}`. -/
theorem sum_smul_eq_zero {R : Type*} [CommRing R] [IsDomain R] [CharZero R] [Algebra ℚ R]
    [HasEnoughRootsOfUnity R (Monoid.exponent (ZMod N)ˣ)]
    (hB : ∀ χ : DirichletCharacter R N, χ.Odd →
      component χ (fun r => algebraMap ℚ R (bernoulliOne r)) ((N / χ.conductor : ℕ) : ZMod N) ≠ 0)
    {W : Type*} [AddCommGroup W] [Module ℚ W] {g : ZMod N → W} (hodd : ∀ r, g (-r) = -g r)
    (hd : IsDistribution g) {f : ZMod N → ℚ}
    (hf : ∀ t : (ZMod N)ˣ, ∑ r, f r * bernoulliOne ((t : ZMod N) * r) = 0) :
    ∑ r, f r • g r = 0 := by
  rw [← Module.forall_dual_apply_eq_zero_iff ℚ]
  intro φ
  set G : ZMod N → R := fun r => algebraMap ℚ R (φ (g r))
  set F : ZMod N → R := fun r => algebraMap ℚ R (f r)
  have hGo : ∀ r, G (-r) = -G r := fun r => by simp [G, hodd]
  have hGd : IsDistribution G := fun p hp hpN x => by
    simp only [G]; rw [← hd p hp hpN x, map_sum, map_sum]
  set B : ZMod N → R := fun r => algebraMap ℚ R (bernoulliOne r)
  have hBd : IsDistribution B := fun p hp hpN x => by
    simp only [B]; rw [← bernoulliOne_distribution p hp hpN x, map_sum]
  have h1 : ∀ χ : DirichletCharacter R N, ∑ r, F r * component χ G r = 0 := by
    intro χ
    rcases χ.even_or_odd with he | ho
    · exact sum_eq_zero fun r _ => by rw [component_eq_zero_of_even he hGo, mul_zero]
    set c : ZMod N := ((N / χ.conductor : ℕ) : ZMod N)
    have h2 : ∀ r, component χ B c * component χ G r = component χ G c * component χ B r := by
      intro r
      rw [← sub_eq_zero]
      refine eq_zero_of_conductor (χ := χ) (g := fun r => component χ B c * component χ G r -
        component χ G c * component χ B r) (fun u r => ?_) (fun p hp hpN x => ?_) ?_ r
      · simp only [component_mul]; ring
      · simp only [sum_sub_distrib, ← mul_sum]
        rw [component_distribution χ hGd p hp hpN x, component_distribution χ hBd p hp hpN x]
      · ring
    have h3 : component χ B c * ∑ r, F r * component χ G r = 0 := by
      rw [mul_sum]
      calc _ = component χ G c * ∑ r, F r * component χ B r := by
            rw [mul_sum]
            exact sum_congr rfl fun r _ => by linear_combination F r * h2 r
        _ = 0 := by
            rw [sum_mul_component]
            rw [sum_eq_zero, mul_zero]
            intro t _
            have := hf t
            have h4 : ∑ r, F r * B (t * r) = 0 := by
              simp only [F, B, ← map_mul, ← map_sum, this, map_zero]
            rw [h4, mul_zero]
    exact (mul_eq_zero.mp h3).resolve_left (hB χ ho)
  have h5 : ∀ r, ∑ χ : DirichletCharacter R N, component χ G r = N.totient * G r := by
    intro r
    simp only [component]
    rw [sum_comm]
    simp only [← sum_mul]
    rw [sum_eq_single 1]
    · rw [inv_one, DirichletCharacter.sum_characters_eq]; simp
    · intro t _ ht
      rw [DirichletCharacter.sum_characters_eq, if_neg, zero_mul]
      rw [Units.val_eq_one, inv_eq_one]; exact ht
    · simp
  have h6 : (N.totient : R) * ∑ r, F r * G r = 0 := by
    calc _ = ∑ r, F r * ∑ χ : DirichletCharacter R N, component χ G r := by
          rw [mul_sum]; exact sum_congr rfl fun r _ => by rw [h5]; ring
      _ = ∑ χ : DirichletCharacter R N, ∑ r, F r * component χ G r := by
          simp only [mul_sum]; exact sum_comm
      _ = 0 := sum_eq_zero fun χ _ => h1 χ
  have h7 := (mul_eq_zero.mp h6).resolve_left
    (Nat.cast_ne_zero.mpr (Nat.totient_pos.mpr (Nat.pos_of_ne_zero (NeZero.ne N))).ne')
  simp only [map_sum, map_smul, smul_eq_mul]
  refine (algebraMap ℚ R).injective ?_
  rw [map_zero, map_sum, ← h7]
  exact sum_congr rfl fun r _ => map_mul _ _ _

/-- The inverse of a primitive character is primitive. -/
theorem isPrimitive_inv {R : Type*} [CommRing R] {f : ℕ} [NeZero f] {ψ : DirichletCharacter R f} (hψ : ψ.IsPrimitive) :
    ψ⁻¹.IsPrimitive := by
  have hc := ψ⁻¹.factorsThrough_conductor
  have hdv := hc.dvd
  have h1 : ψ.FactorsThrough ψ⁻¹.conductor := by
    rw [DirichletCharacter.factorsThrough_iff_ker_unitsMap hdv] at hc ⊢
    intro u hu
    have h2 := congrArg Units.val (MonoidHom.mem_ker.mp (hc hu))
    rw [MulChar.coe_toUnitHom, Units.val_one] at h2
    rw [MonoidHom.mem_ker, Units.ext_iff, MulChar.coe_toUnitHom, Units.val_one]
    have h6 : ψ⁻¹ u * ψ u = 1 := by
      rw [← MulChar.mul_apply, inv_mul_cancel, MulChar.one_apply u.isUnit]
    rwa [h2, one_mul] at h6
  have h3 := conductor_dvd h1
  rw [show ψ.conductor = f from hψ] at h3
  exact Nat.dvd_antisymm hdv h3

/-- The inverse of an odd character is odd. -/
theorem odd_inv {R : Type*} [CommRing R] {f : ℕ} {ψ : DirichletCharacter R f} (h : ψ.Odd) :
    ψ⁻¹.Odd := by
  have h5 : ψ (-1) = -1 := h
  have h6 : ψ⁻¹ (-1) * ψ (-1) = 1 := by
    rw [← MulChar.mul_apply, inv_mul_cancel, MulChar.one_apply (IsUnit.neg isUnit_one)]
  rw [h5] at h6
  change ψ⁻¹ (-1) = -1
  linear_combination -h6

omit [NeZero N] in
/-- The primitive character attached to an odd character is odd. -/
theorem odd_primitiveCharacter {R : Type*} [CommRing R] {χ : DirichletCharacter R N}
    (ho : χ.Odd) : χ.primitiveCharacter.Odd := by
  have h1 := congrArg (fun φ : DirichletCharacter R N => φ ((-1 : (ZMod N)ˣ) : ZMod N))
    χ.factorsThrough_conductor.eq_changeLevel
  have h2 : χ ((-1 : (ZMod N)ˣ) : ZMod N) = -1 := by
    have h := ho; unfold DirichletCharacter.Odd at h; simpa using h
  have h3 : (ZMod.cast (((-1 : (ZMod N)ˣ)) : ZMod N) : ZMod χ.conductor) = -1 := by
    simp [ZMod.cast_neg χ.conductor_dvd_level, ZMod.cast_one χ.conductor_dvd_level]
  beta_reduce at h1
  rw [h2, DirichletCharacter.changeLevel_eq_cast_of_dvd, h3] at h1
  exact h1.symm

/-- The component of `B₁` at `1/f`, `f` the conductor, is a multiple of the Bernoulli number
`Σ_j ψ⁻¹(j) B₁(j/f)` of the primitive character `ψ`. -/
theorem component_bernoulliOne {R : Type*} [CommRing R] [Algebra ℚ R] (χ : DirichletCharacter R N)
    [NeZero χ.conductor] :
    component χ (fun r => algebraMap ℚ R (bernoulliOne r)) ((N / χ.conductor : ℕ) : ZMod N)
      = ((univ.filter fun t : (ZMod N)ˣ => ZMod.unitsMap χ.conductor_dvd_level t = 1).card : R)
        * ∑ j, χ.primitiveCharacter⁻¹ j * algebraMap ℚ R (bernoulliOne j) := by
  have hdvd := χ.conductor_dvd_level
  set f := χ.conductor with hf
  set ψ : DirichletCharacter R f := χ.primitiveCharacter
  have hχψ : ∀ t : (ZMod N)ˣ, χ t = ψ (ZMod.unitsMap hdvd t : (ZMod f)ˣ) := fun t => by
    have h1 : χ = DirichletCharacter.changeLevel hdvd ψ :=
      χ.factorsThrough_conductor.eq_changeLevel
    conv_lhs => rw [h1]
    rw [DirichletCharacter.changeLevel_eq_cast_of_dvd, ZMod.unitsMap_val]
  have hB : ∀ t : (ZMod N)ˣ, bernoulliOne ((t : ZMod N) * ((N / f : ℕ) : ZMod N))
      = bernoulliOne ((ZMod.unitsMap hdvd t : (ZMod f)ˣ) : ZMod f) := fun t => by
    obtain ⟨d, hd⟩ := id hdvd
    have hf0 : 0 < f := Nat.pos_of_ne_zero (NeZero.ne f)
    have hd0 : 0 < d := Nat.pos_of_ne_zero (by rintro rfl; exact NeZero.ne N (by simpa using hd))
    have hNf : N / f = d := by rw [Nat.div_eq_of_eq_mul_right hf0 hd]
    have hv : ((t : ZMod N) * ((N / f : ℕ) : ZMod N)).val = d * ((t : ZMod N).val % f) := by
      rw [hNf, mul_comm]
      exact val_mul_natCast (hd.trans (mul_comm f d)) _
    have hv' : ((ZMod.unitsMap hdvd t : (ZMod f)ˣ) : ZMod f).val = (t : ZMod N).val % f := by
      rw [ZMod.unitsMap_val, ← ZMod.natCast_val, ZMod.val_natCast]
    have hz : (t : ZMod N) * ((N / f : ℕ) : ZMod N) = 0
        ↔ ((ZMod.unitsMap hdvd t : (ZMod f)ˣ) : ZMod f) = 0 := by
      rw [← ZMod.val_eq_zero, ← ZMod.val_eq_zero, hv, hv', Nat.mul_eq_zero]
      exact or_iff_right hd0.ne'
    rw [bernoulliOne, bernoulliOne]
    refine if_congr hz rfl ?_
    rw [hv, hv', show (N : ℚ) = f * d by rw [hd]; push_cast; rfl]
    rw [Nat.cast_mul, mul_comm (f : ℚ), mul_div_mul_left _ _ (Nat.cast_ne_zero.mpr hd0.ne')]
  -- push the sum forward to the units mod `f`
  set F : (ZMod f)ˣ → R := fun s => ψ (s⁻¹ : (ZMod f)ˣ) * algebraMap ℚ R (bernoulliOne (s : ZMod f))
  have h1 : component χ (fun r => algebraMap ℚ R (bernoulliOne r)) ((N / f : ℕ) : ZMod N)
      = ∑ t : (ZMod N)ˣ, F (ZMod.unitsMap hdvd t) := by
    refine sum_congr rfl fun t _ => ?_
    beta_reduce
    rw [hχψ, hB, map_inv]
  have hsurj := ZMod.unitsMap_surjective hdvd
  have h2 : ∑ t : (ZMod N)ˣ, F (ZMod.unitsMap hdvd t)
      = ((univ.filter fun t => ZMod.unitsMap hdvd t = 1).card : R) * ∑ s, F s := by
    rw [← sum_fiberwise univ (fun t => ZMod.unitsMap hdvd t), mul_sum]
    refine sum_congr rfl fun s _ => ?_
    rw [sum_congr rfl (g := fun _ => F s) fun t ht => by rw [(mem_filter.mp ht).2], sum_const,
      nsmul_eq_mul]
    congr 2
    exact MonoidHom.card_fiber_eq_of_mem_range _ (hsurj s) (hsurj 1)
  have h3 : ∑ s, F s = ∑ j, ψ⁻¹ j * algebraMap ℚ R (bernoulliOne j) := by
    have h := sum_subset (f := fun j : ZMod f => ψ⁻¹ j * algebraMap ℚ R (bernoulliOne j))
      (subset_univ (univ.map ⟨Units.val, Units.val_injective⟩)) fun j _ hj => by
        beta_reduce
        rw [MulChar.map_nonunit _ fun h => hj ?_, zero_mul]
        exact mem_map.mpr ⟨h.unit, mem_univ _, rfl⟩
    rw [← h, sum_map]
    refine sum_congr rfl fun s _ => ?_
    rw [Function.Embedding.coeFn_mk, MulChar.inv_apply, Ring.inverse_unit]
  rw [h1, h2, h3]

omit [NeZero N] in
/-- The class in `ℤ/N` of an argument `a = r/N`. -/
theorem fract_eq {a : ℚ} {r : ℤ} (ha : a = r / N) (t : ℤ) :
    Int.fract ((t : ℚ) * a) = ((t * r % N : ℤ) : ℚ) / N := by
  rw [ha, mul_div_assoc', ← Int.cast_mul]
  exact Int.fract_div_intCast_eq_div_intCast_mod

theorem val_intCast_div (s : ℤ) : (((s : ZMod N).val : ℚ)) / N = ((s % N : ℤ) : ℚ) / N := by
  rw [← ZMod.val_intCast]; push_cast; rfl

end OddDistribution
