import MathlibExt.HasseDavenportRootOfUnity
import MathlibExt.FrobeniusAddChar

/-!
# The Hasse–Davenport product formula, exactly, in odd characteristic

`hasseDavenport_local`: in a local domain of characteristic `0` and residue characteristic `p` odd,
containing a primitive `(q-1)`-th root of unity, with `ψ` primitive and fixed by Frobenius,
`∏_{j<n} g(χ ρ^j) = χ(n)^{-n} g(χ^n) ∏_{0<j<n} g(ρ^j)`.

Write the characters as powers of the inverse Teichmüller character `τ`; reindex so that
`ρ = τ^K` with `nK = q - 1` and `χ = τ^c` with `c < K`. The two sides then differ by a factor `ε`
with `red ε = 1` lying in the field of the values of `τ` (`exists_red_eq_one`), and `ε` is a root of
unity (`exists_pow_eq_pow_hasseDavenport`), so `ε = 1` (`eq_one_of_red_eq_one`).
-/

set_option autoImplicit false
open Finset

namespace HasseDavenport

section Reindex
variable {G R : Type*} [Monoid G] [CommMonoid R]

theorem prod_range_eq_prod_zmod {n : ℕ} [NeZero n] (h : ZMod n → R) :
    ∏ j ∈ range n, h (j : ZMod n) = ∏ x : ZMod n, h x := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by have := NeZero.pos n; omega⟩
  rw [← Fin.prod_univ_eq_prod_range (fun i => h (i : ZMod (n + 1)))]
  exact Fintype.prod_congr _ _ fun i => congrArg h (ZMod.natCast_zmod_val (n := n + 1) i)

/-- Replacing `σ` by `σ^e`, `e` prime to the order, permutes `σ^0, …, σ^{n-1}`. -/
theorem prod_pow_pow_of_coprime {σ : G} {n e : ℕ} (hn : 0 < n) (hσ : σ ^ n = 1) (he : e.Coprime n)
    (H : G → R) : ∏ j ∈ range n, H ((σ ^ e) ^ j) = ∏ j ∈ range n, H (σ ^ j) := by
  haveI : NeZero n := ⟨hn.ne'⟩
  set h : ZMod n → R := fun x => H (σ ^ x.val)
  have hk : ∀ k : ℕ, H (σ ^ k) = h k := fun k => by
    simp only [h, ZMod.val_natCast]; rw [← pow_eq_pow_mod k hσ]
  have e1 : ∀ j ∈ range n, H ((σ ^ e) ^ j) = h ((j : ZMod n) * (e : ZMod n)) := fun j _ => by
    rw [← pow_mul, mul_comm, hk, Nat.cast_mul]
  rw [prod_congr rfl e1, prod_congr rfl fun j _ => hk j,
    prod_range_eq_prod_zmod (fun x => h (x * (e : ZMod n))), prod_range_eq_prod_zmod h]
  exact Fintype.prod_equiv (Units.mulRight (ZMod.unitOfCoprime e he)) _ _ fun x => rfl

/-- Shifting the exponent permutes `σ^0, …, σ^{n-1}`. -/
theorem prod_pow_add {σ : G} {n : ℕ} (hn : 0 < n) (hσ : σ ^ n = 1) (l : ℕ) (H : G → R) :
    ∏ j ∈ range n, H (σ ^ (j + l)) = ∏ j ∈ range n, H (σ ^ j) := by
  haveI : NeZero n := ⟨hn.ne'⟩
  set h : ZMod n → R := fun x => H (σ ^ x.val)
  have hk : ∀ k : ℕ, H (σ ^ k) = h k := fun k => by
    simp only [h, ZMod.val_natCast]; rw [← pow_eq_pow_mod k hσ]
  have e1 : ∀ j ∈ range n, H (σ ^ (j + l)) = h ((j : ZMod n) + (l : ZMod n)) := fun j _ => by
    rw [hk, Nat.cast_add]
  rw [prod_congr rfl e1, prod_congr rfl fun j _ => hk j,
    prod_range_eq_prod_zmod (fun x => h (x + (l : ZMod n))), prod_range_eq_prod_zmod h]
  exact Fintype.prod_equiv (Equiv.addRight (l : ZMod n)) _ _ fun x => rfl

end Reindex

section Core
open IsLocalRing
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {O : Type*} [CommRing O] [IsDomain O]
  [IsLocalRing O] {ι : F →+* ResidueField O} {τ : MulChar F O}

omit [IsLocalRing O] in
/-- A Gauss sum of a nontrivial character with a primitive `ψ` does not vanish in characteristic `0`. -/
theorem gaussSum_ne_zero [CharZero O] {χ : MulChar F O} (hχ : χ ≠ 1) {ψ : AddChar F O}
    (hψ : ψ.IsPrimitive) : gaussSum χ ψ ≠ 0 := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  intro h
  have h1 := gaussSum_mul_gaussSum_eq_card hχ hψ
  rw [h, zero_mul] at h1
  exact (Nat.cast_ne_zero.2 Fintype.card_ne_zero) h1.symm

/-- **The core case.** `ρ = τ^K` with `nK = q - 1` and `χ = τ^c` with `c < K`, `p` odd. -/
theorem hasseDavenport_core (H : Stickelberger.InverseTeichmuller (residue O) ι τ) [CharZero O]
    (p : ℕ) [hp : Fact p.Prime] (hp2 : p ≠ 2) [CharP F p] {f : ℕ} (hf : Fintype.card F = p ^ f)
    {g : Fˣ} (hg : ∀ x, x ∈ Subgroup.zpowers g) (hτg : IsPrimitiveRoot (τ g) (Fintype.card F - 1))
    {ψ : AddChar F O} (hψ : ψ.IsPrimitive) (hfrob : ∀ x, ψ (x ^ p) = ψ x) {n K : ℕ}
    (hnK : n * K + 1 = Fintype.card F) (hn : 0 < n) {c : ℕ} (hc : c < K) (hcn : (τ ^ c) ^ n ≠ 1) :
    ∏ j ∈ range n, gaussSum (τ ^ (c + j * K)) ψ =
      (τ ^ c)⁻¹ (n : F) ^ n *
        (gaussSum (τ ^ (n * c)) ψ * ∏ j ∈ range (n - 1), gaussSum (τ ^ ((j + 1) * K)) ψ) := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  haveI : CharP (ResidueField O) p := (RingHom.charP_iff_charP ι p).1 inferInstance
  obtain ⟨ε, hred, hmem, hL⟩ := exists_red_eq_one H p hf hψ hfrob hnK hn hc
  set N := Fintype.card F - 1 with hN
  have h1q := Fintype.one_lt_card (α := F)
  have hNpos : 0 < N := by omega
  -- `τ` has order `N`
  have hτN : orderOf τ = N := by
    rw [hτg.eq_orderOf]
    refine orderOf_eq_orderOf_iff.2 fun k => ⟨fun h => ?_, fun h => ?_⟩
    · have := congrArg (fun χ : MulChar F O => χ g) h
      simpa [MulChar.pow_apply_coe] using this
    · exact mulChar_eq_of_apply_generator hg (by rw [MulChar.pow_apply_coe, h,
        MulChar.one_apply_coe])
  have hfin : IsOfFinOrder τ := isOfFinOrder_iff_pow_eq_one.2 ⟨N, hNpos, hτN ▸ pow_orderOf_eq_one τ⟩
  have hK0 : 0 < K := by omega
  have hρ : orderOf (τ ^ K) = n := by
    rw [hfin.orderOf_pow, hτN, show N = n * K by omega, Nat.gcd_mul_left_left,
      Nat.mul_div_cancel _ hK0]
  have hc0 : c ≠ 0 := by rintro rfl; exact hcn (by rw [pow_zero, one_pow])
  have hχρ : ∀ j < n, τ ^ c * (τ ^ K) ^ j ≠ 1 := fun j hj => by
    rw [← pow_mul, ← pow_add]
    refine pow_ne_one_of_lt_orderOf (by omega) ?_
    rw [hτN]
    have : (j + 1) * K ≤ n * K := Nat.mul_le_mul_right K (by omega)
    rw [add_mul, one_mul] at this
    rw [mul_comm K j]
    omega
  -- `ε` is a root of unity
  obtain ⟨m, hm, hpow⟩ := exists_pow_eq_pow_hasseDavenport (D := O) p hf hτg hψ (τ ^ c) hρ hχρ
  have e1 : ∀ j, τ ^ c * (τ ^ K) ^ j = τ ^ (c + j * K) := fun j => by
    rw [← pow_mul, ← pow_add, mul_comm K j]
  have e2 : (τ ^ c) ^ n = τ ^ (n * c) := by rw [← pow_mul, mul_comm]
  have e3 : ∀ j, (τ ^ K) ^ (j + 1) = τ ^ ((j + 1) * K) := fun j => by rw [← pow_mul, mul_comm]
  simp only [e1, e2, e3] at hpow
  set X := gaussSum (τ ^ (n * c)) ψ * ∏ j ∈ range (n - 1), gaussSum (τ ^ ((j + 1) * K)) ψ with hX
  set u := (τ ^ c)⁻¹ (n : F) ^ n with hu
  have hX0 : X ≠ 0 := by
    refine mul_ne_zero (gaussSum_ne_zero (by rwa [← e2]) hψ) (prod_ne_zero_iff.2 fun j hj => ?_)
    refine gaussSum_ne_zero ?_ hψ
    rw [← e3]
    refine pow_ne_one_of_lt_orderOf (Nat.succ_ne_zero j) ?_
    rw [hρ]; rw [mem_range] at hj; omega
  have hεu : (ε * u) ^ m = 1 := by
    rw [hL, mul_pow, mul_pow] at hpow
    refine mul_right_cancel₀ (pow_ne_zero m hX0) ?_
    rw [one_mul, mul_pow, mul_assoc]
    exact hpow
  have hnF : (n : F) ≠ 0 := by
    intro h
    have hpn : p ∣ n := (CharP.cast_eq_zero_iff F p n).1 h
    have hpq : p ∣ Fintype.card F := by
      rw [hf]; exact dvd_pow_self p (by rintro rfl; rw [pow_zero] at hf; omega)
    rw [← hnK] at hpq
    exact hp.out.one_lt.ne' (Nat.dvd_one.1 ((Nat.dvd_add_right (dvd_mul_of_dvd_left hpn K)).1 hpq))
  have huN : u ^ N = 1 := by
    have h2 := Stickelberger.mulChar_pow_card_sub_one ((τ ^ c)⁻¹)
    have h3 := congrArg (fun χ : MulChar F O => χ (Units.mk0 (n : F) hnF)) h2
    simp only at h3
    rw [MulChar.pow_apply_coe, MulChar.one_apply_coe, Units.val_mk0] at h3
    rw [hu, ← pow_mul, mul_comm, pow_mul, h3, one_pow]
  have hεM : ε ^ (m * N) = 1 := by
    have : (ε * u) ^ (m * N) = 1 := by rw [pow_mul, hεu, one_pow]
    rwa [mul_pow, pow_mul' u, huN, one_pow, mul_one] at this
  have hpN : ¬ p ∣ N := by
    intro h
    have hpq : p ∣ Fintype.card F := by
      rw [hf]; exact dvd_pow_self p (by rintro rfl; rw [pow_zero] at hf; omega)
    have := Nat.dvd_sub hpq h
    rw [hN, Nat.sub_sub_self h1q.le] at this
    exact hp.out.one_lt.ne' (Nat.dvd_one.1 this)
  have hε1 : ε = 1 := eq_one_of_red_eq_one H p hp2 hg hτg hpN hmem hred
    (Nat.mul_pos hm hNpos) hεM
  rw [hL, hε1, one_mul]

end Core

end HasseDavenport
