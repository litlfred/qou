import QOU.Transcendental.MathlibExt.TypeThree.CyclicFlow
import QOU.Transcendental.MathlibExt.Tauberian.PrimePairs
import QOU.Transcendental.MathlibExt.BostConnes.Factor

/-!
# The factor of the Bost–Connes system for `β ≤ 1` has type `III₁`

`φ` is a KMS_β state of the C*-algebra of the Hecke algebra, `0 < β ≤ 1`, and `(π, ω)` its cyclic representation. The
main step is `exists_eigen`: for a nonzero projection `e` in `π(A)''` that the modular flow fixes, and for `r > 0`,
`ε > 0`, the corner `e π(A)'' e` has a nonzero eigenvector of the modular flow with a frequency within `ε` of `-β r`.

The eigenvector is `e μ_q μ_p* Q e` for primes `p`, `q` with `log q - log p` near `r` and a fixed element `Q`. If all of
these vanished, `norm_sq_le` would bound `‖e ω‖`. The projection `e` is approximated at `ω` by `π(y)`, where `y` is a
combination of finitely many monomials `μ_a e(γ) μ_b*`. It commutes with `μ_p` for all large primes `p ≡ 1 mod N`, where
`N` depends on the finitely many `γ`. The pairs of primes come from `Tauberian.exists_prime_pairs`, and here
`β ≤ 1` is used.
-/

set_option autoImplicit false

namespace TypeThree

open BostConnes Enveloping Env Complex Filter Topology
open scoped InnerProductSpace

variable {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}
  {hb : ∀ a : H, IsBdd a} {σ : ℝ → Env hb →⋆ₐ[ℂ] Env hb} {β : ℝ} {φ : Env hb →L[ℂ] ℂ}
  {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
  {π : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K)} {ω : K}

/-- A relation `φ (m x) = c φ (x m)` passes to `π(A)''`. -/
theorem eig_of {A : Type*} [CStarAlgebra A] {π : A →⋆ₐ[ℂ] (K →L[ℂ] K)} {φ : A →L[ℂ] ℂ}
    (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ) {m : A} {c : ℝ} (h : ∀ x, φ (m * x) = c * φ (x * m)) :
    Eig (gen π).toStarSubalgebra ω c (π m) :=
  ⟨map_mem_gen m, fun X hX => by
    have h1 := weak_ext π (mem_gen.1 hX) (star (π m) ω) ω ω (π m ω) c fun a => by
      rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_left]
      have h2 := h a
      rw [hω, hω, map_mul, map_mul] at h2
      exact h2
    rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_left] at h1
    exact h1⟩

section eigen

variable (hσ : IsEvolution hb μ e σ) (hβ : 0 < β) (hk : IsKMSFor σ β φ)
include hσ

include hβ hk

omit [StarModule ℚ H] in
theorem mon_eigen {a b : ℕ} (ha : 0 < a) (hb' : 0 < b) (γ : QmodZ) (x : Env hb) :
    φ (ι hb (mon μ e a b γ) * x) =
      (Real.exp (-(Real.log (a / b) * β)) : ℝ) * φ (x * ι hb (mon μ e a b γ)) :=
  hk.eigen hβ (hσ.mon · a b ha hb' γ) x

/-- The state is invariant. -/
theorem state_inv (B : HeckeBasis μ e) (t : ℝ) (x : Env hb) : φ (σ t x) = φ x := by
  have h1 : φ.comp (hσ.clm t) = φ := ext_mon hb B fun a b ha hb' γ => by
    show φ (σ t _) = _
    rw [hσ.mon t a b ha hb', map_smul, smul_eq_mul]
    have h2 := mon_eigen hσ hβ hk ha hb' γ 1
    rw [mul_one, one_mul] at h2
    by_cases h3 : φ (ι hb (mon μ e a b γ)) = 0
    · rw [h3, mul_zero]
    · have h4 : (Real.exp (-(Real.log (a / b) * β)) : ℂ) = 1 := by
        have h5 : (1 - (Real.exp (-(Real.log (a / b) * β)) : ℂ)) * φ (ι hb (mon μ e a b γ)) = 0 := by
          rw [sub_mul, one_mul, ← h2, sub_self]
        exact (sub_eq_zero.1 ((mul_eq_zero.1 h5).resolve_right h3)).symm
      have h5 : Real.exp (-(Real.log (a / b) * β)) = 1 := by exact_mod_cast h4
      rw [Real.exp_eq_one_iff, neg_eq_zero] at h5
      rw [(mul_eq_zero.1 h5).resolve_right hβ.ne', ofReal_zero, zero_mul, zero_mul, Complex.exp_zero, one_mul]
  exact DFunLike.congr_fun h1 x

/-- **`ω` is separating.** -/
theorem separating (B : HeckeBasis μ e) (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ) (hd : Dense (Set.range fun x => π x ω))
    {X : K →L[ℂ] K} (hX : X ∈ gen π) (h0 : X ω = 0) : X = 0 := by
  have hc : Continuous π := AddMonoidHomClass.continuous_of_bound π 1 fun y => by
    rw [one_mul]; exact NonUnitalStarAlgHom.norm_apply_le π y
  let L : Env hb →ₗ[ℂ] K := (X : K →ₗ[ℂ] K).comp (orbitMap π ω)
  have hL : ∀ x, L x = X (π x ω) := fun _ => rfl
  have h1 : ∀ x, x ∈ LinearMap.ker L := mem_of_mon B (LinearMap.ker L)
    (isClosed_eq (X.continuous.comp ((ContinuousLinearMap.apply ℂ K ω).continuous.comp hc)) continuous_const)
    fun a b ha hb' γ => by
      have h2 := eig_of (π := π) hω (mon_eigen hσ hβ hk ha hb' γ)
      set m := π (ι hb (mon μ e a b γ)) with hm
      have h3 := (h2.adj (Real.exp_pos _).ne').2 (star X * X * m)
        (mul_mem (mul_mem (star_mem (show X ∈ (gen π).toStarSubalgebra from hX)) hX) h2.1)
      have h4 := norm_sq_apply (X * m) ω
      rw [star_mul, show star m * star X * (X * m) = star m * (star X * X * m) by simp only [mul_assoc], h3] at h4
      have h5 : ⟪ω, (star X * X * m * star m) ω⟫_ℂ = 0 := by
        have h6 : (star X * X * m * star m) ω = star X (X (m (star m ω))) := rfl
        rw [h6, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right, h0, inner_zero_left]
      rw [h5, mul_zero] at h4
      have h7 : ‖(X * m) ω‖ ^ 2 = 0 := by exact_mod_cast h4
      rw [LinearMap.mem_ker, hL]
      exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h7)
  refine ContinuousLinearMap.ext fun v => ?_
  exact congrFun (Continuous.ext_on hd X.continuous continuous_const (by rintro _ ⟨x, rfl⟩; exact h1 x)) v

end eigen

section commute

variable (B : HeckeBasis μ e)
include B

theorem mon_prime (p : ℕ) : mon μ e p 1 0 = μ p := by
  rw [mon, B.rel.mu_one, star_one, B.rel.e_zero, mul_one, mul_one]

/-- `μ_n` and `μ_m` commute. -/
theorem mu_commute {n m : ℕ} (hn : 0 < n) (hm : 0 < m) : Commute (μ n) (μ m) := by
  show μ n * μ m = μ m * μ n
  rw [← B.rel.mul n m hn hm, ← B.rel.mul m n hm hn, mul_comm]

/-- `μ_n` commutes with a monomial `μ_a e(γ) μ_b*` if `n` is coprime to `a`, `b` and `n γ = γ`. -/
theorem mu_commute_mon {n a b : ℕ} (hn : 0 < n) (ha : 0 < a) (hb' : 0 < b) (h1 : n.Coprime a) (h2 : n.Coprime b)
    {γ : QmodZ} (hγ : n • γ = γ) : Commute (μ n) (mon μ e a b γ) ∧ Commute (star (μ n)) (mon μ e a b γ) := by
  have e1 : Commute (μ n) (e γ) := by
    show μ n * e γ = e γ * μ n
    rw [B.rel.e_mu n γ hn, hγ]
  have hγ' : n • (-γ) = -γ := by rw [smul_neg, hγ]
  have e2 : Commute (star (μ n)) (e γ) := by
    have h3 : Commute (μ n) (e (-γ)) := by
      show μ n * e (-γ) = e (-γ) * μ n
      rw [B.rel.e_mu n _ hn, hγ']
    have h4 := h3.star_star
    rwa [B.rel.e_star, neg_neg] at h4
  have e3 : Commute (star (μ n)) (μ a) := (B.rel.commute_coprime a n ha hn h1.symm).symm
  exact ⟨((mu_commute B hn ha).mul_right e1).mul_right (B.rel.commute_coprime n b hn hb' h2),
    (e3.mul_right e2).mul_right (mu_commute B hn hb').star_star⟩

/-- The elements that commute with `μ_p` and `μ_p*` for all large primes `p ≡ 1` modulo a suitable `N`. -/
def tame (hb : ∀ a : H, IsBdd a) (μ : ℕ → H) : Submodule ℂ (Env hb) where
  carrier := {x | ∃ N : ℕ, 0 < N ∧ ∃ m : ℕ, ∀ p : ℕ, p.Prime → (p : ZMod N) = 1 → m < p →
    Commute (ι hb (μ p)) x ∧ Commute (ι hb (star (μ p))) x}
  zero_mem' := ⟨1, one_pos, 0, fun _ _ _ _ => ⟨Commute.zero_right _, Commute.zero_right _⟩⟩
  add_mem' := by
    rintro x y ⟨N, hN, m, h⟩ ⟨N', hN', m', h'⟩
    refine ⟨N * N', Nat.mul_pos hN hN', max m m', fun p hp h1 h2 => ?_⟩
    have e1 : (p : ZMod N) = 1 := by
      have := congrArg (ZMod.castHom (Dvd.intro N' rfl) (ZMod N)) h1
      rwa [map_natCast, map_one] at this
    have e2 : (p : ZMod N') = 1 := by
      have := congrArg (ZMod.castHom (Dvd.intro_left N rfl) (ZMod N')) h1
      rwa [map_natCast, map_one] at this
    have h3 := h p hp e1 ((le_max_left _ _).trans_lt h2)
    have h4 := h' p hp e2 ((le_max_right _ _).trans_lt h2)
    exact ⟨h3.1.add_right h4.1, h3.2.add_right h4.2⟩
  smul_mem' := by
    rintro c x ⟨N, hN, m, h⟩
    exact ⟨N, hN, m, fun p hp h1 h2 => ⟨(h p hp h1 h2).1.smul_right c, (h p hp h1 h2).2.smul_right c⟩⟩

theorem mon_mem_tame {a b : ℕ} (ha : 0 < a) (hb' : 0 < b) (γ : QmodZ) : ι hb (mon μ e a b γ) ∈ tame hb μ := by
  obtain ⟨N, hN, hNγ⟩ : ∃ N : ℕ, 0 < N ∧ N • γ = 0 := by
    obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective γ
    refine ⟨q.den, q.den_pos, ?_⟩
    rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff]
    exact ⟨q.num, by simp⟩
  refine ⟨N, hN, a * b, fun p hp h1 h2 => ?_⟩
  have h3 : a < p := (Nat.le_mul_of_pos_right a hb').trans_lt h2
  have h4 : b < p := (Nat.le_mul_of_pos_left b ha).trans_lt h2
  have h5 : p • γ = γ := by
    have h6 : N ∣ p - 1 := (Nat.modEq_iff_dvd' hp.one_lt.le).1
      (((ZMod.natCast_eq_natCast_iff p 1 N).1 (by rw [h1, Nat.cast_one])).symm)
    obtain ⟨c, hc⟩ := h6
    have h7 : p = N * c + 1 := by have := hp.one_lt; omega
    rw [h7, add_smul, one_smul, mul_comm, mul_smul, hNγ, smul_zero, zero_add]
  obtain ⟨c1, c2⟩ := mu_commute_mon B hp.pos ha hb' (hp.coprime_iff_not_dvd.2 (Nat.not_dvd_of_pos_of_lt ha h3))
    (hp.coprime_iff_not_dvd.2 (Nat.not_dvd_of_pos_of_lt hb' h4)) h5
  exact ⟨c1.map (ι hb), c2.map (ι hb)⟩

theorem dense_tame (x : Env hb) : x ∈ closure (tame hb μ : Set (Env hb)) :=
  mem_of_mon B (tame hb μ).topologicalClosure (Submodule.isClosed_topologicalClosure _)
    (fun _ _ ha hb' γ => subset_closure (mon_mem_tame B ha hb' γ)) x

end commute

end TypeThree
