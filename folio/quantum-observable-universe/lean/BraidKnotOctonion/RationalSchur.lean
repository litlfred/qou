import BraidKnotOctonion.BrokenRimHook
import Mathlib.RingTheory.Localization.Away.Basic

/-!
# Rational Schur functions and broken rim hooks

Let `x₁, …, x_N` be units of a commutative ring and let `γ₀ ≤ … ≤ γ_{N−1}` be integers, positive or
negative (a *staircase*). The rational Schur function is `s_γ(x) = (x₁ ⋯ x_N)^e s_{γ − e}(x)` for any lower bound `e` of `γ`
(`ratSchur_eq`). It is the character of the irreducible rational representation of `GL_N` with the
highest weight `γ`.

* `ratSchur_inv`: `s_γ(x⁻¹) = s_{γ*}(x)`, where `γ*` is `γ` rotated by a half turn.
* `ramPoly_mul_ratSchur`: `P_k(x) s_γ(x) = ∑_δ wt(δ/γ) s_δ(x)`; broken rim hooks are added.
* `ramPoly_inv_mul_ratSchur`: `P_k(x⁻¹) s_γ(x) = ∑_δ wt(γ/δ) s_δ(x)`; broken rim hooks are removed.

The two rules together are Corollary 3.4 of Halverson, `corollary_3_4`. Identities that need the
cancellation of the Vandermonde product are proved in the ring of Laurent polynomials over the integers.

-- Ref: [halverson1995] T. Halverson, *A q-rational Murnaghan–Nakayama rule*, J. Combin. Theory Ser. A
-- 71 (1995), 1–18, Corollary 3.4.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.BrokenRimHook

open Finset QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk QOU.SchurWeyl.HeckeFrobenius

variable {R : Type*} [CommRing R] {N : ℕ}

/-! ## Laurent alternants -/

/-- The alternant with integer exponents. -/
def altZ (x : Fin N → Rˣ) (ε : Fin N → ℤ) : R :=
  ∑ σ : Equiv.Perm (Fin N), ((Equiv.Perm.sign σ : ℤ) : R) * ∏ j, ((x (σ j) ^ ε j : Rˣ) : R)

theorem altZ_natCast (x : Fin N → Rˣ) (α : Fin N → ℕ) :
    altZ x (fun j => α j) = alt (fun i => (x i : R)) α := by
  rw [alt_eq_sum, altZ]
  simp only [zpow_natCast, Units.val_pow_eq_pow_val]

theorem altZ_inv (x : Fin N → Rˣ) (ε : Fin N → ℤ) : altZ x⁻¹ ε = altZ x (-ε) := by
  simp only [altZ, Pi.inv_apply, Pi.neg_apply, inv_zpow, zpow_neg]

theorem altZ_add_const (x : Fin N → Rˣ) (ε : Fin N → ℤ) (c : ℤ) :
    altZ x (fun j => ε j + c) = (((∏ i, x i) ^ c : Rˣ) : R) * altZ x ε := by
  rw [altZ, altZ, mul_sum]
  refine sum_congr rfl fun σ _ => ?_
  have h : ∏ j, ((x (σ j) ^ (ε j + c) : Rˣ) : R)
      = (((∏ i, x i) ^ c : Rˣ) : R) * ∏ j, ((x (σ j) ^ ε j : Rˣ) : R) := by
    rw [← Units.coe_prod, ← Units.coe_prod, ← Units.val_mul]
    congr 1
    rw [← Equiv.prod_comp σ x, ← prod_zpow, ← prod_mul_distrib]
    exact prod_congr rfl fun j _ => by rw [zpow_add, mul_comm]
  rw [h]; ring

theorem altZ_perm (x : Fin N → Rˣ) (ε : Fin N → ℤ) (τ : Equiv.Perm (Fin N)) :
    altZ x (ε ∘ τ) = ((Equiv.Perm.sign τ : ℤ) : R) * altZ x ε := by
  rw [altZ, altZ, mul_sum]
  refine Fintype.sum_equiv (Equiv.mulRight τ⁻¹) _ _ fun σ => ?_
  have h1 : ((Equiv.Perm.sign τ : ℤ) : R) * ((Equiv.Perm.sign τ : ℤ) : R) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one, Int.cast_one]
  have h2 : ∏ j, ((x (σ j) ^ (ε ∘ τ) j : Rˣ) : R)
      = ∏ j, ((x ((σ * τ⁻¹) j) ^ ε j : Rˣ) : R) := by
    rw [← Equiv.prod_comp τ fun j => ((x ((σ * τ⁻¹) j) ^ ε j : Rˣ) : R)]
    simp
  rw [h2, Equiv.coe_mulRight, map_mul, Equiv.Perm.sign_inv, Units.val_mul, Int.cast_mul]
  linear_combination (-((Equiv.Perm.sign σ : ℤ) : R) * ∏ j, ((x ((σ * τ⁻¹) j) ^ ε j : Rˣ) : R)) * h1

/-! ## Rational Schur functions -/

/-- The smallest entry of an increasing sequence. -/
def low (γ : Fin N → ℤ) : ℤ := if h : 0 < N then γ ⟨0, h⟩ else 0

theorem low_le {γ : Fin N → ℤ} (hγ : Monotone γ) (j : Fin N) : low γ ≤ γ j := by
  have h : 0 < N := lt_of_le_of_lt (Nat.zero_le _) j.2
  rw [low, dif_pos h]; exact hγ (Nat.zero_le _)

/-- The rational Schur function of a staircase. -/
def ratSchur (γ : Fin N → ℤ) (x : Fin N → Rˣ) : R :=
  (((∏ i, x i) ^ low γ : Rˣ) : R) * schur N (parts (low γ) γ) fun i => (x i : R)

/-- The staircase after a half turn. -/
def rot (γ : Fin N → ℤ) : Fin N → ℤ := fun j => -γ j.rev

theorem rot_monotone {γ : Fin N → ℤ} (hγ : Monotone γ) : Monotone (rot γ) := fun _ _ hij =>
  neg_le_neg (hγ (Fin.rev_le_rev.mpr hij))

theorem rot_rot (γ : Fin N → ℤ) : rot (rot γ) = γ := funext fun j => by
  rw [rot, rot, neg_neg, Fin.rev_rev]

theorem map_ratSchur {S : Type*} [CommRing S] (f : R →+* S) (γ : Fin N → ℤ) (x : Fin N → Rˣ) :
    ratSchur γ (fun i => Units.map f.toMonoidHom (x i)) = f (ratSchur γ x) := by
  rw [ratSchur, ratSchur, map_mul, ← map_schur, ← map_prod, ← map_zpow]; rfl

/-- The bialternant formula. -/
theorem alt_mul_schur_parts {e : ℤ} {γ : Fin N → ℤ} (he : ∀ j, e ≤ γ j) (hγ : Monotone γ) (x : Fin N → Rˣ) :
    altZ x (fun j => (j : ℕ)) * ((((∏ i, x i) ^ e : Rˣ) : R) * schur N (parts e γ) fun i => (x i : R))
      = altZ x fun j => γ j + (j : ℕ) := by
  have h1 : (fun j => γ j + ((j : ℕ) : ℤ)) = fun j => ((coord e γ j : ℕ) : ℤ) + e := funext fun j => by
    rw [coord_eq he]; ring
  have h2 : altZ x (fun j => ((j : ℕ) : ℤ)) = alt (fun i => (x i : R)) (stair N) := altZ_natCast x (stair N)
  rw [h2, h1, altZ_add_const, altZ_natCast, alt_coord hγ]; ring

section Universal

/-- The ring of Laurent polynomials over the integers. -/
abbrev Laurent (N : ℕ) : Type := Localization.Away (∏ i : Fin N, (MvPolynomial.X i : MvPolynomial (Fin N) ℤ))

theorem prod_X_ne_zero (N : ℕ) : (∏ i : Fin N, (MvPolynomial.X i : MvPolynomial (Fin N) ℤ)) ≠ 0 :=
  prod_ne_zero_iff.mpr fun i _ => MvPolynomial.X_ne_zero i

theorem isDomain_laurent (N : ℕ) : IsDomain (Laurent N) :=
  IsLocalization.isDomain_localization (powers_le_nonZeroDivisors_of_noZeroDivisors (prod_X_ne_zero N))

theorem isUnit_X (i : Fin N) : IsUnit (algebraMap (MvPolynomial (Fin N) ℤ) (Laurent N) (MvPolynomial.X i)) := by
  have h : IsUnit (algebraMap (MvPolynomial (Fin N) ℤ) (Laurent N) (∏ i : Fin N, MvPolynomial.X i)) :=
    IsLocalization.Away.algebraMap_isUnit _
  rw [map_prod] at h
  exact isUnit_of_dvd_unit (dvd_prod_of_mem
    (fun i => algebraMap (MvPolynomial (Fin N) ℤ) (Laurent N) (MvPolynomial.X i)) (mem_univ i)) h

/-- The variables. -/
noncomputable def var (N : ℕ) (i : Fin N) : (Laurent N)ˣ := (isUnit_X i).unit

theorem altZ_var_ne_zero (N : ℕ) : altZ (var N) (fun j => ((j : ℕ) : ℤ)) ≠ 0 := by
  haveI := isDomain_laurent N
  rw [show altZ (var N) (fun j => ((j : ℕ) : ℤ)) = alt (fun i => (var N i : Laurent N)) (stair N) from
    altZ_natCast _ _]
  refine alt_stair_ne_zero_of_injective fun i j h => ?_
  have h1 : Function.Injective (algebraMap (MvPolynomial (Fin N) ℤ) (Laurent N)) :=
    IsLocalization.injective _ (powers_le_nonZeroDivisors_of_noZeroDivisors (prod_X_ne_zero N))
  exact MvPolynomial.X_injective (h1 h)

/-- Units of a ring are values of the variables. -/
theorem exists_hom (x : Fin N → Rˣ) :
    ∃ f : Laurent N →+* R, (fun i => Units.map f.toMonoidHom (var N i)) = x := by
  let g : MvPolynomial (Fin N) ℤ →+* R := MvPolynomial.eval₂Hom (Int.castRingHom R) fun i => (x i : R)
  have hg : ∀ i, g (MvPolynomial.X i) = x i := fun i => MvPolynomial.eval₂Hom_X' _ _ _
  have hu : IsUnit (g (∏ i, MvPolynomial.X i)) := by
    rw [map_prod]; simp only [hg, ← Units.coe_prod]; exact Units.isUnit _
  refine ⟨IsLocalization.Away.lift _ hu, funext fun i => Units.ext ?_⟩
  exact (IsLocalization.Away.lift_eq _ hu _).trans (hg i)

end Universal

/-- Any lower bound can be used in the definition of the rational Schur function. -/
theorem ratSchur_eq {e : ℤ} {γ : Fin N → ℤ} (he : ∀ j, e ≤ γ j) (hγ : Monotone γ) (x : Fin N → Rˣ) :
    ratSchur γ x = (((∏ i, x i) ^ e : Rˣ) : R) * schur N (parts e γ) fun i => (x i : R) := by
  haveI := isDomain_laurent N
  obtain ⟨f, rfl⟩ := exists_hom x
  have h : ratSchur γ (var N)
      = (((∏ i, var N i) ^ e : (Laurent N)ˣ) : Laurent N) * schur N (parts e γ) fun i => (var N i : Laurent N) :=
    mul_left_cancel₀ (altZ_var_ne_zero N)
      ((alt_mul_schur_parts (low_le hγ) hγ _).trans (alt_mul_schur_parts he hγ _).symm)
  rw [map_ratSchur, h, map_mul, ← map_schur, ← map_prod, ← map_zpow]; rfl

theorem altZ_mul_ratSchur {γ : Fin N → ℤ} (hγ : Monotone γ) (x : Fin N → Rˣ) :
    altZ x (fun j => (j : ℕ)) * ratSchur γ x = altZ x fun j => γ j + (j : ℕ) :=
  alt_mul_schur_parts (low_le hγ) hγ x

/-- For a partition the rational Schur function is the Schur polynomial. -/
theorem ratSchur_natCast (ν : Fin N → ℕ) (hν : Monotone ν) (x : Fin N → Rˣ) :
    ratSchur (fun j => ν j) x = schur N ν fun i => (x i : R) := by
  rw [ratSchur_eq (e := 0) (fun j => Int.natCast_nonneg _) (fun i j h => Int.ofNat_le.mpr (hν h)), zpow_zero,
    Units.val_one, one_mul]
  congr 1

/-- **Inverse variables.** -/
theorem ratSchur_inv {γ : Fin N → ℤ} (hγ : Monotone γ) (x : Fin N → Rˣ) :
    ratSchur γ x⁻¹ = ratSchur (rot γ) x := by
  haveI := isDomain_laurent N
  have key : ∀ {δ : Fin N → ℤ}, altZ (var N)⁻¹ (fun j => δ j + (j : ℕ))
      = ((Equiv.Perm.sign (Fin.revPerm : Equiv.Perm (Fin N)) : ℤ) : Laurent N) *
        ((((∏ i, var N i) ^ (-((N : ℤ) - 1)) : (Laurent N)ˣ) : Laurent N) *
          altZ (var N) fun j => rot δ j + (j : ℕ)) := fun {δ} => by
    rw [altZ_inv, ← altZ_add_const, ← altZ_perm]
    congr 1
    funext j
    have h1 : ((j.rev : Fin N) : ℕ) = N - (j + 1) := Fin.val_rev j
    have h2 : (((j.rev : Fin N) : ℕ) : ℤ) = N - 1 - (j : ℕ) := by omega
    simp only [Pi.neg_apply, Function.comp_apply, Fin.revPerm_apply, rot, Fin.rev_rev, h2]
    ring
  have h0 := key (δ := 0)
  have hr : rot (0 : Fin N → ℤ) = 0 := funext fun j => neg_zero
  simp only [hr, Pi.zero_apply, zero_add] at h0
  have h : ratSchur γ (var N)⁻¹ = ratSchur (rot γ) (var N) := by
    have hne : altZ (var N)⁻¹ (fun j => ((j : ℕ) : ℤ)) ≠ 0 := by
      rw [h0]
      refine mul_ne_zero ?_ (mul_ne_zero (Units.ne_zero _) (altZ_var_ne_zero N))
      rcases Int.units_eq_one_or (Equiv.Perm.sign (Fin.revPerm : Equiv.Perm (Fin N))) with h | h <;>
        rw [h] <;> simp
    refine mul_left_cancel₀ hne ?_
    rw [altZ_mul_ratSchur hγ, key, h0, ← altZ_mul_ratSchur (rot_monotone hγ)]; ring
  obtain ⟨f, rfl⟩ := exists_hom x
  have hi : (fun i => Units.map f.toMonoidHom (var N i))⁻¹
      = fun i => Units.map f.toMonoidHom ((var N)⁻¹ i) := funext fun i => (map_inv _ _).symm
  rw [hi, map_ratSchur, map_ratSchur, h]

/-! ## The rule for staircases -/

/-- **Broken rim hooks are added.** -/
theorem ramPoly_mul_ratSchur (a b : R) (x : Fin N → Rˣ) {γ : Fin N → ℤ} (hγ : Monotone γ) (k : ℕ) :
    ramPoly a b (k + 1) (fun i => (x i : R)) * ratSchur γ x
      = ∑ δ ∈ hooks γ (k + 1), weight a b γ δ * ratSchur δ x := by
  rw [ratSchur, mul_left_comm, ramPoly_mul_schur a b _ (low_le hγ) hγ, mul_sum]
  refine sum_congr rfl fun δ hδ => ?_
  obtain ⟨h1, h2, -⟩ := mem_hooks.mp hδ
  rw [ratSchur_eq (fun j => (low_le hγ j).trans (h2.1 j)) h1]; ring

/-- The staircases `δ` such that `γ/δ` is a broken rim hook with `k` boxes. -/
def coHooks (γ : Fin N → ℤ) (k : ℕ) : Finset (Fin N → ℤ) :=
  (Fintype.piFinset fun j => Icc (γ j - k) (γ j)).filter fun δ => γ ∈ hooks δ k ∧ ∀ i j, i ≤ j → δ i ≤ δ j

theorem mem_coHooks {γ δ : Fin N → ℤ} (hγ : Monotone γ) {k : ℕ} :
    δ ∈ coHooks γ k ↔ Monotone δ ∧ IsBroken δ γ ∧ ∑ j, (γ j - δ j) = k := by
  rw [coHooks, mem_filter, and_iff_right_of_imp]
  · exact ⟨fun h => ⟨fun i j => h.2 i j, (mem_hooks.mp h.1).2⟩,
      fun h => ⟨mem_hooks.mpr ⟨hγ, h.2⟩, fun i j => @h.1 i j⟩⟩
  · rintro ⟨h, -⟩
    have h1 := (mem_filter.mp h).1
    refine Fintype.mem_piFinset.mpr fun j => ?_
    have := mem_Icc.mp (Fintype.mem_piFinset.mp h1 j)
    exact mem_Icc.mpr ⟨by omega, this.1⟩

theorem isBroken_rot {γ δ : Fin N → ℤ} (h : IsBroken γ δ) : IsBroken (rot δ) (rot γ) := by
  refine ⟨fun j => neg_le_neg (h.1 _), fun j hj => ?_⟩
  have h1 : ((⟨j + 1, hj⟩ : Fin N).rev : ℕ) + 1 = (j.rev : ℕ) := by
    rw [Fin.val_rev, Fin.val_rev]; simp only; omega
  have h2 := h.2 (⟨j + 1, hj⟩ : Fin N).rev (by omega)
  have h3 : (⟨((⟨j + 1, hj⟩ : Fin N).rev : ℕ) + 1, by omega⟩ : Fin N) = j.rev := Fin.ext h1
  rw [h3] at h2
  change -γ j.rev ≤ -δ _ + 1
  omega

theorem sum_rot (γ δ : Fin N → ℤ) : ∑ j, (rot γ j - rot δ j) = ∑ j, (δ j - γ j) := by
  rw [← Equiv.sum_comp Fin.revPerm fun j => δ j - γ j]
  exact sum_congr rfl fun j _ => by rw [rot, rot, Fin.revPerm_apply]; ring

/-- The weight does not change under a half turn. -/
theorem weight_rot (a b : R) (γ δ : Fin N → ℤ) : weight a b (rot δ) (rot γ) = weight a b γ δ := by
  have h1 : (rows (rot δ) (rot γ)).card = (rows γ δ).card := by
    refine card_bij (fun j _ => j.rev) (fun j hj => ?_) (fun i _ j _ h => Fin.rev_injective h) fun j hj =>
      ⟨j.rev, ?_, Fin.rev_rev j⟩
    · have := (mem_filter.mp hj).2
      exact mem_filter.mpr ⟨mem_univ _, neg_lt_neg_iff.mp this⟩
    · have := (mem_filter.mp hj).2
      refine mem_filter.mpr ⟨mem_univ _, ?_⟩
      rw [rot, rot, Fin.rev_rev]; exact neg_lt_neg this
  have h2 : (joined (rot δ) (rot γ)).card = (joined γ δ).card := by
    have key : ∀ (j : Fin N) (hj : (j : ℕ) + 1 < N),
        ∃ h : ((⟨j + 1, hj⟩ : Fin N).rev : ℕ) + 1 < N, (⟨_, h⟩ : Fin N) = j.rev := fun j hj => by
      have h1 : ((⟨j + 1, hj⟩ : Fin N).rev : ℕ) + 1 = (j.rev : ℕ) := by
        rw [Fin.val_rev, Fin.val_rev]; simp only; omega
      exact ⟨by omega, Fin.ext h1⟩
    refine card_bij (fun j hj => (⟨j + 1, (mem_filter.mp hj).2.1⟩ : Fin N).rev) (fun j hj => ?_)
      (fun i _ j _ h => ?_) fun i hi => ?_
    · obtain ⟨-, hj1, hj2⟩ := mem_filter.mp hj
      obtain ⟨h, h3⟩ := key j hj1
      refine mem_filter.mpr ⟨mem_univ _, h, ?_⟩
      rw [h3]
      change -γ j.rev = -δ _ + 1 at hj2
      change δ (⟨j + 1, hj1⟩ : Fin N).rev = γ j.rev + 1
      omega
    · have := congrArg Fin.val (Fin.rev_injective h)
      simp only at this
      exact Fin.ext (by omega)
    · obtain ⟨-, hi1, hi2⟩ := mem_filter.mp hi
      obtain ⟨h, h3⟩ := key i hi1
      have h4 : (⟨((⟨i + 1, hi1⟩ : Fin N).rev : ℕ) + 1, h⟩ : Fin N).rev = i := by rw [h3, Fin.rev_rev]
      refine ⟨(⟨i + 1, hi1⟩ : Fin N).rev, mem_filter.mpr ⟨mem_univ _, h, ?_⟩, h4⟩
      rw [rot, rot, h4, Fin.rev_rev]
      omega
  rw [weight, weight, h1, h2, sum_rot]

/-- **Broken rim hooks are removed.** -/
theorem ramPoly_inv_mul_ratSchur (a b : R) (x : Fin N → Rˣ) {γ : Fin N → ℤ} (hγ : Monotone γ) (k : ℕ) :
    ramPoly a b (k + 1) (fun i => ((x i)⁻¹ : Rˣ)) * ratSchur γ x
      = ∑ δ ∈ coHooks γ (k + 1), weight a b δ γ * ratSchur δ x := by
  have h1 : ratSchur γ x = ratSchur (rot γ) x⁻¹ := by rw [ratSchur_inv (rot_monotone hγ), rot_rot]
  have h2 := ramPoly_mul_ratSchur a b x⁻¹ (rot_monotone hγ) k
  rw [h1]
  refine h2.trans (sum_bij' (fun δ _ => rot δ) (fun δ _ => rot δ) (fun δ hδ => ?_) (fun δ hδ => ?_)
    (fun δ _ => rot_rot δ) (fun δ _ => rot_rot δ) fun δ hδ => ?_)
  · obtain ⟨m1, m2, m3⟩ := mem_hooks.mp hδ
    refine (mem_coHooks hγ).mpr ⟨rot_monotone m1, ?_, ?_⟩
    · have := isBroken_rot m2; rwa [rot_rot] at this
    · rw [← m3, ← sum_rot, rot_rot]
  · obtain ⟨m1, m2, m3⟩ := (mem_coHooks hγ).mp hδ
    exact mem_hooks.mpr ⟨rot_monotone m1, isBroken_rot m2, by rw [← m3, sum_rot]⟩
  · obtain ⟨m1, -⟩ := mem_hooks.mp hδ
    rw [ratSchur_inv m1, ← weight_rot a b (rot δ) γ, rot_rot]

/-! ## Halverson's form -/

/-- **Corollary 3.4 of Halverson.** Let `γ` be a staircase and `q` a unit. For `k > 0`,
`p̃_k(x; q) s_γ(x) = ∑_δ wt(δ/γ; q) s_δ(x)`, where `δ/γ` runs over the broken rim hooks with `k` boxes. For
`−k < 0`, where `p̃_{−k}(x; q) = p̃_k(x⁻¹; q⁻¹)`, the sum is over the `δ` such that `γ/δ` is a broken rim
hook with `k` boxes, and `q` is replaced by `q⁻¹` in the weight. In the notation of the source
`p̃_k(x; q)` is `P_k(x; q, 1)`.

Cited result: 1-s2-0-0097316595900136-main#corollary:3.4. -/
theorem corollary_3_4 (q : Rˣ) (x : Fin N → Rˣ) {γ : Fin N → ℤ} (hγ : Monotone γ) (k : ℕ) :
    ramPoly (q : R) 1 (k + 1) (fun i => (x i : R)) * ratSchur γ x
        = ∑ δ ∈ hooks γ (k + 1), weight (q : R) 1 γ δ * ratSchur δ x ∧
      ramPoly ((q⁻¹ : Rˣ) : R) 1 (k + 1) (fun i => ((x i)⁻¹ : Rˣ)) * ratSchur γ x
        = ∑ δ ∈ coHooks γ (k + 1), weight ((q⁻¹ : Rˣ) : R) 1 δ γ * ratSchur δ x :=
  ⟨ramPoly_mul_ratSchur _ _ x hγ k, ramPoly_inv_mul_ratSchur _ _ x hγ k⟩

end QOU.SchurWeyl.BrokenRimHook
