import MathlibExt.HasseDavenportProductProof

/-!
# The Hasse–Davenport ratio is `1` modulo `p`

In the setting of `Stickelberger.InverseTeichmuller` (`red : O → κ`, `red (τ x) = ι(x)⁻¹`, `τ` of order
`q - 1 = nK`), with `ψ` primitive and fixed by Frobenius and `c < K`,
`∏_{j<n} g(τ^{c+jK}) = ε · τ^{-c}(n)^n · g(τ^{nc}) ∏_{0<j<n} g(τ^{jK})` with `red ε = 1`
(`exists_red_eq_one`). Each Gauss sum is `g(τ)^{s} w` with `red w · ∏ (digit)! = (-1)^{s+1}`
(`InverseTeichmuller.gaussSum_pow_eq_mul`); the powers of `g(τ)` agree by
`HasseDavenport.digitSum_hasseDavenport` and the digit factorials by
`HasseDavenport.digitFactorial_hasseDavenport`.
-/

set_option autoImplicit false
open Finset

namespace HasseDavenport

variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {O : Type*} [CommRing O] [IsDomain O]
  {κ : Type*} [CommRing κ] [IsDomain κ]
  {red : O →+* κ} {ι : F →+* κ} {τ : MulChar F O}

theorem exists_red_eq_one (H : Stickelberger.InverseTeichmuller red ι τ) (p : ℕ) [hp : Fact p.Prime]
    [CharP F p] {f : ℕ} (hf : Fintype.card F = p ^ f) {ψ : AddChar F O} (hψ : ψ.IsPrimitive)
    (hfrob : ∀ x, ψ (x ^ p) = ψ x) {n K : ℕ} (hnK : n * K + 1 = Fintype.card F) (hn : 0 < n)
    {c : ℕ} (hc : c < K) :
    ∃ ε : O, red ε = 1 ∧ ε ∈ Stickelberger.ratClosure τ ∧ ∏ j ∈ range n, gaussSum (τ ^ (c + j * K)) ψ =
      ε * ((τ ^ c)⁻¹ (n : F) ^ n *
        (gaussSum (τ ^ (n * c)) ψ * ∏ j ∈ range (n - 1), gaussSum (τ ^ ((j + 1) * K)) ψ)) := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  haveI : CharP κ p := (RingHom.charP_iff_charP ι p).1 inferInstance
  have hnK' : n * K + 1 = p ^ f := hf ▸ hnK
  choose! w hwu hw1 hw2 hw3 using fun a (ha : a < Fintype.card F - 1) =>
    H.gaussSum_pow_eq_mul (κ := κ) p hψ hfrob a ha
  have hb1 : ∀ j ∈ range n, c + j * K < Fintype.card F - 1 := fun j hj => by
    rw [mem_range] at hj
    have : (j + 1) * K ≤ n * K := Nat.mul_le_mul_right K (by omega)
    rw [add_mul, one_mul] at this
    omega
  have hb2 : n * c < Fintype.card F - 1 := by
    have : n * c < n * K := by nlinarith
    omega
  have hb3 : ∀ j ∈ range (n - 1), (j + 1) * K < Fintype.card F - 1 := fun j hj => by
    rw [mem_range] at hj
    have : (j + 1) * K < n * K := by
      have h1 : j + 1 < n := by omega
      have h2 : 0 < K := by omega
      nlinarith
    omega
  set s := fun a => (Nat.digits p a).sum with hs
  set g := gaussSum τ ψ
  -- `n` is a unit of `F`
  have hpn : ¬ p ∣ n := by
    intro h
    have h1 : p ∣ p ^ f := by
      rcases f with _ | f
      · rw [pow_zero] at hnK'
        have : 1 ≤ n * K := Nat.one_le_iff_ne_zero.2 (Nat.mul_ne_zero hn.ne' (by omega))
        omega
      · exact dvd_pow_self p (Nat.succ_ne_zero f)
    rw [← hnK'] at h1
    exact hp.out.one_lt.ne' (Nat.dvd_one.1 ((Nat.dvd_add_right (dvd_mul_of_dvd_left h K)).1 h1))
  have hnF : (n : F) ≠ 0 := fun h => hpn ((CharP.cast_eq_zero_iff F p n).1 h)
  have hredχ : red ((τ ^ c)⁻¹ (n : F)) = (n : κ) ^ c := by
    have hu : (n : F)⁻¹ = ((Units.mk0 _ (inv_ne_zero hnF) : Fˣ) : F) := rfl
    rw [MulChar.inv_apply', hu, MulChar.pow_apply_coe, map_pow, ← hu]
    have h1 := H.red_apply (n : F)⁻¹ (inv_ne_zero hnF)
    have h2 : ι (n : F)⁻¹ * ι (n : F) = 1 := by rw [← map_mul, inv_mul_cancel₀ hnF, map_one]
    have : red (τ (n : F)⁻¹) = n := by
      calc red (τ (n : F)⁻¹) = red (τ (n : F)⁻¹) * (ι (n : F)⁻¹ * ι n) := by rw [h2, mul_one]
        _ = ι n := by rw [← mul_assoc, h1, one_mul]
        _ = n := map_natCast ι n
    rw [this]
  -- the unit `U` on the right
  set U := w (n * c) * (∏ j ∈ range (n - 1), w ((j + 1) * K)) * (τ ^ c)⁻¹ (n : F) ^ n with hU
  have hnκ : (n : κ) ≠ 0 := by
    rw [← map_natCast ι]; exact (map_ne_zero ι).2 hnF
  have hDne : ∀ a, a < Fintype.card F - 1 → red (w a) ≠ 0 := fun a ha h => by
    have := hw2 a ha
    rw [h, zero_mul] at this
    exact (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero)) this.symm
  have hredU : red U = red (w (n * c)) * (∏ j ∈ range (n - 1), red (w ((j + 1) * K))) *
      (n : κ) ^ (c * n) := by
    rw [hU, map_mul, map_mul, map_prod, map_pow, hredχ, ← pow_mul]
  have hUu : IsUnit U := H.isUnit_of_red_ne_zero U (by
    rw [hredU]
    refine mul_ne_zero (mul_ne_zero (hDne _ hb2) ?_) (pow_ne_zero _ hnκ)
    exact prod_ne_zero_iff.2 fun j hj => hDne _ (hb3 j hj))
  have hprod : ∀ (t : Finset ℕ) (h : ℕ → ℕ), (∀ j ∈ t, h j < Fintype.card F - 1) →
      ∏ j ∈ t, w (h j) ∈ Stickelberger.ratClosure τ := fun t h ht =>
    prod_induction _ (· ∈ Stickelberger.ratClosure τ) (fun _ _ => Stickelberger.mul_mem_ratClosure)
      (Stickelberger.one_mem_ratClosure τ) fun j hj => hw3 _ (ht j hj)
  have hUmem : U ∈ Stickelberger.ratClosure τ := by
    refine Stickelberger.mul_mem_ratClosure (Stickelberger.mul_mem_ratClosure (hw3 _ hb2)
      (hprod _ _ hb3)) ?_
    have hu : (n : F)⁻¹ = ((Units.mk0 _ (inv_ne_zero hnF) : Fˣ) : F) := rfl
    rw [MulChar.inv_apply']
    refine Stickelberger.mem_ratClosure_of_mem (Subring.pow_mem _ ?_ _)
    exact Stickelberger.pow_apply_mem_closure τ c _
  refine ⟨(∏ j ∈ range n, w (c + j * K)) * ↑hUu.unit⁻¹, ?_,
    Stickelberger.mul_mem_ratClosure (hprod _ _ hb1) (Stickelberger.inv_mem_ratClosure hUu hUmem),
    ?_⟩
  · -- `red ε = 1`
    have hdig := congrArg (ZMod.castHom (dvd_refl p) κ)
      (digitFactorial_hasseDavenport p hnK' hn hc)
    simp only [map_mul, map_prod, map_pow, map_natCast] at hdig
    have hL : (∏ j ∈ range n, red (w (c + j * K))) *
        ∏ j ∈ range n, (Stickelberger.digitFactorial p (c + j * K) : κ) =
        (-1) ^ ∑ j ∈ range n, (s (c + j * K) + 1) := by
      rw [← prod_mul_distrib, ← prod_pow_eq_pow_sum]
      exact prod_congr rfl fun j hj => hw2 _ (hb1 j hj)
    have hR : (red (w (n * c)) * (Stickelberger.digitFactorial p (n * c) : κ)) *
        ((∏ j ∈ range (n - 1), red (w ((j + 1) * K))) *
          ∏ j ∈ range (n - 1), (Stickelberger.digitFactorial p ((j + 1) * K) : κ)) =
        (-1) ^ (s (n * c) + 1) * (-1) ^ ∑ j ∈ range (n - 1), (s ((j + 1) * K) + 1) := by
      rw [← prod_mul_distrib, ← prod_pow_eq_pow_sum, hw2 _ hb2]
      exact congrArg _ (prod_congr rfl fun j hj => hw2 _ (hb3 j hj))
    have hsign : ∑ j ∈ range n, (s (c + j * K) + 1) =
        (s (n * c) + 1) + ∑ j ∈ range (n - 1), (s ((j + 1) * K) + 1) := by
      have := digitSum_hasseDavenport p hnK' hn hc
      rw [sum_add_distrib, sum_add_distrib, sum_const, sum_const, card_range, card_range,
        smul_eq_mul, smul_eq_mul, mul_one, mul_one]
      simp only [hs]
      omega
    rw [hsign, pow_add, ← hR] at hL
    have hP : ∏ j ∈ range n, (Stickelberger.digitFactorial p (c + j * K) : κ) ≠ 0 := by
      intro h0
      rw [h0, mul_zero, hR] at hL
      exact mul_ne_zero (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero))
        (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero)) hL.symm
    have key : (∏ j ∈ range n, red (w (c + j * K))) = red U := by
      apply mul_right_cancel₀ hP
      rw [hL, hredU]
      linear_combination (red (w (n * c)) * ∏ j ∈ range (n - 1), red (w ((j + 1) * K))) * hdig
    rw [map_mul, map_prod, key, ← map_mul, IsUnit.mul_val_inv, map_one]
  · -- the factorisation
    have hLf : ∏ j ∈ range n, gaussSum (τ ^ (c + j * K)) ψ =
        g ^ (∑ j ∈ range n, s (c + j * K)) * ∏ j ∈ range n, w (c + j * K) := by
      rw [← prod_pow_eq_pow_sum, ← prod_mul_distrib]
      exact prod_congr rfl fun j hj => hw1 _ (hb1 j hj)
    have hRf : ∏ j ∈ range (n - 1), gaussSum (τ ^ ((j + 1) * K)) ψ =
        g ^ (∑ j ∈ range (n - 1), s ((j + 1) * K)) * ∏ j ∈ range (n - 1), w ((j + 1) * K) := by
      rw [← prod_pow_eq_pow_sum, ← prod_mul_distrib]
      exact prod_congr rfl fun j hj => hw1 _ (hb3 j hj)
    have hsum : ∑ j ∈ range n, s (c + j * K) =
        s (n * c) + ∑ j ∈ range (n - 1), s ((j + 1) * K) := digitSum_hasseDavenport p hnK' hn hc
    rw [hLf, hRf, hw1 _ hb2, hsum, pow_add]
    have hinv : (↑hUu.unit⁻¹ : O) * (w (n * c) * (∏ j ∈ range (n - 1), w ((j + 1) * K)) *
        (τ ^ c)⁻¹ (n : F) ^ n) = 1 := IsUnit.val_inv_mul hUu
    linear_combination (-(g ^ s (n * c) * g ^ (∑ j ∈ range (n - 1), s ((j + 1) * K)) *
      ∏ j ∈ range n, w (c + j * K))) * hinv

end HasseDavenport
