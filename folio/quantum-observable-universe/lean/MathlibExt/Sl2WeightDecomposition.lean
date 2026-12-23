import MathlibExt.Sl2Classification
import Mathlib.LinearAlgebra.Eigenspace.Basic

/-!
# The weight decomposition of a finite-dimensional `𝔰𝔩₂`-module

Let `K` be a field of characteristic zero. On every finite-dimensional `𝔰𝔩₂`-module over `K`, the operator `h` is
diagonalisable and its eigenvalues are integers (`iSup_weight_eq_top`). `K` need not be algebraically closed.

*Proof.* Let `S` be the sum of the eigenspaces of `h` for integers. It is stable, so if `S ≠ W` the quotient `W/S` has a
highest-weight vector of some weight `N ∈ ℕ` (`exists_highest_weight`). Lift it to `u ∉ S`. Then `e u ∈ S`, and after a
correction in `S`, `s = (h − N) u` has weight `N`. It follows that `e u` has weight `N + 2` and `e s = 0`. A polynomial in
the Casimir kills `e u` and multiplies `s` by a scalar `c ≠ 0`, because the Casimir separates the weight `N` from the
weights `N + 2, N + 4, …` (`exists_killer`). It carries `u` to a vector `x` with `e x = 0` and `(h − N) x = c s`. Now
`0 = e^M f^M x = M! ∏_{i<M} (h − i) x` for large `M`, and this forces `c s = 0` (`eq_zero_of_hPoly`). So `u` is an
eigenvector of `h`, and `u ∈ S`: a contradiction. ∎

-- Ref: [kassel1995] Kassel, "Quantum Groups", Thm V.4.4, V.4.6.
-/

set_option autoImplicit false

namespace Sl2Mod

namespace Rep

variable {K : Type*} [Field K] {W : Type*} [AddCommGroup W] [Module K W] (ρ : Rep K W)

/-- The quotient by a stable subspace. -/
def quot (S : Submodule K W) (hS : ρ.Stable S) : Rep K (W ⧸ S) where
  e := S.mapQ S ρ.e fun x hx => (hS x hx).1
  f := S.mapQ S ρ.f fun x hx => (hS x hx).2.1
  h := S.mapQ S ρ.h fun x hx => (hS x hx).2.2
  ef := Submodule.linearMap_qext _ (LinearMap.ext fun x => congrArg S.mkQ (LinearMap.congr_fun ρ.ef x))
  he := Submodule.linearMap_qext _ (LinearMap.ext fun x => congrArg S.mkQ (LinearMap.congr_fun ρ.he x))
  hf := Submodule.linearMap_qext _ (LinearMap.ext fun x => congrArg S.mkQ (LinearMap.congr_fun ρ.hf x))

/-- The Casimir `4 f e + h² + 2 h`. -/
def casimir : Module.End K W := (4 : K) • (ρ.f * ρ.e) + ρ.h * ρ.h + (2 : K) • ρ.h

theorem casimir_h (x : W) : ρ.casimir (ρ.h x) = ρ.h (ρ.casimir x) := by
  change (4 : K) • ρ.f (ρ.e (ρ.h x)) + ρ.h (ρ.h (ρ.h x)) + (2 : K) • ρ.h (ρ.h x) =
    ρ.h ((4 : K) • ρ.f (ρ.e x) + ρ.h (ρ.h x) + (2 : K) • ρ.h x)
  rw [map_add, map_add, map_smul, map_smul, ρ.hf_apply, ρ.he_apply, map_add, map_smul]
  module

theorem casimir_e (x : W) : ρ.casimir (ρ.e x) = ρ.e (ρ.casimir x) := by
  change (4 : K) • ρ.f (ρ.e (ρ.e x)) + ρ.h (ρ.h (ρ.e x)) + (2 : K) • ρ.h (ρ.e x) =
    ρ.e ((4 : K) • ρ.f (ρ.e x) + ρ.h (ρ.h x) + (2 : K) • ρ.h x)
  have e1 : ∀ y, ρ.e (ρ.h y) = ρ.h (ρ.e y) - (2 : K) • ρ.e y := fun y => by rw [ρ.he_apply]; abel
  rw [map_add, map_add, map_smul, map_smul, ρ.ef_apply, e1, e1, map_sub, map_smul]
  module

theorem casimir_highest {w : W} {μ : K} (he : ρ.e w = 0) (hh : ρ.h w = μ • w) :
    ρ.casimir w = (μ * μ + 2 * μ) • w := by
  change (4 : K) • ρ.f (ρ.e w) + ρ.h (ρ.h w) + (2 : K) • ρ.h w = _
  rw [he, map_zero, hh, map_smul, hh]
  module

/-- `S`: the sum of the eigenspaces of `h` for integer eigenvalues. -/
def intSpan : Submodule K W := ⨆ μ : ℤ, Module.End.eigenspace ρ.h (μ : K)

theorem mem_intSpan {x : W} {μ : ℤ} (h : ρ.h x = (μ : K) • x) : x ∈ ρ.intSpan :=
  Submodule.mem_iSup_of_mem μ (Module.End.mem_eigenspace_iff.2 h)

theorem e_weight {x : W} {μ : K} (h : ρ.h x = μ • x) : ρ.h (ρ.e x) = (μ + 2) • ρ.e x := by
  rw [ρ.he_apply, h, map_smul]; module

theorem f_weight {x : W} {μ : K} (h : ρ.h x = μ • x) : ρ.h (ρ.f x) = (μ - 2) • ρ.f x := by
  rw [ρ.hf_apply, h, map_smul]; module

theorem stable_intSpan : ρ.Stable ρ.intSpan := fun x hx => by
  refine Submodule.iSup_induction (fun μ : ℤ => Module.End.eigenspace ρ.h (μ : K))
    (motive := fun x => ρ.e x ∈ ρ.intSpan ∧ ρ.f x ∈ ρ.intSpan ∧ ρ.h x ∈ ρ.intSpan) hx (fun μ y hy => ?_) ?_
    fun y z hy hz => ?_
  · have h := Module.End.mem_eigenspace_iff.1 hy
    refine ⟨ρ.mem_intSpan (μ := μ + 2) ?_, ρ.mem_intSpan (μ := μ - 2) ?_, ?_⟩
    · rw [ρ.e_weight h]; push_cast; rfl
    · rw [ρ.f_weight h]; push_cast; rfl
    · rw [h]; exact Submodule.smul_mem _ _ (ρ.mem_intSpan h)
  · simp only [map_zero, Submodule.zero_mem, and_self]
  · simp only [map_add]
    exact ⟨Submodule.add_mem _ hy.1 hz.1, Submodule.add_mem _ hy.2.1 hz.2.1, Submodule.add_mem _ hy.2.2 hz.2.2⟩

section Char0

variable [CharZero K]

/-- On `S`, every vector is `s + (h − N) z` with `s` of weight `N`. -/
theorem exists_correction (N : ℤ) {y : W} (hy : y ∈ ρ.intSpan) :
    ∃ z ∈ ρ.intSpan, ∃ s, ρ.h s = (N : K) • s ∧ y = s + (ρ.h z - (N : K) • z) := by
  refine Submodule.iSup_induction (fun μ : ℤ => Module.End.eigenspace ρ.h (μ : K))
    (motive := fun y => ∃ z ∈ ρ.intSpan, ∃ s, ρ.h s = (N : K) • s ∧ y = s + (ρ.h z - (N : K) • z)) hy
    (fun μ y hy => ?_) ⟨0, Submodule.zero_mem _, 0, by simp, by simp⟩ ?_
  · have h := Module.End.mem_eigenspace_iff.1 hy
    by_cases hμ : μ = N
    · subst hμ; exact ⟨0, Submodule.zero_mem _, y, h, by simp⟩
    · have hne : (μ : K) - N ≠ 0 := sub_ne_zero.2 fun e => hμ (Int.cast_injective e)
      refine ⟨((μ : K) - N)⁻¹ • y, Submodule.smul_mem _ _ (ρ.mem_intSpan h), 0, by simp, ?_⟩
      rw [zero_add, map_smul, h, smul_comm (N : K), ← smul_sub, ← sub_smul, smul_smul, inv_mul_cancel₀ hne, one_smul]
  · rintro y y' ⟨z, hz, s, hs, rfl⟩ ⟨z', hz', s', hs', rfl⟩
    exact ⟨z + z', Submodule.add_mem _ hz hz', s + s', by rw [map_add, hs, hs', smul_add],
      by rw [map_add, smul_add]; abel⟩

/-- On `S`, the generalised eigenvectors of `h` are eigenvectors. -/
theorem weight_of_sq {c : ℤ} {y : W} (hy : y ∈ ρ.intSpan)
    (h2 : ρ.h (ρ.h y - (c : K) • y) = (c : K) • (ρ.h y - (c : K) • y)) : ρ.h y = (c : K) • y := by
  obtain ⟨s, hs, t, ht, rfl⟩ : ∃ s, ρ.h s = (c : K) • s ∧
      ∃ t ∈ ⨆ μ : ℤ, ⨆ _ : μ ≠ c, Module.End.genEigenspace ρ.h (μ : K) 2, y = s + t := by
    refine Submodule.iSup_induction (fun μ : ℤ => Module.End.eigenspace ρ.h (μ : K))
      (motive := fun y => ∃ s, ρ.h s = (c : K) • s ∧
        ∃ t ∈ ⨆ μ : ℤ, ⨆ _ : μ ≠ c, Module.End.genEigenspace ρ.h (μ : K) 2, y = s + t) hy
      (fun μ y hy => ?_) ⟨0, by simp, 0, Submodule.zero_mem _, by simp⟩ ?_
    · by_cases hμ : μ = c
      · subst hμ; exact ⟨y, Module.End.mem_eigenspace_iff.1 hy, 0, Submodule.zero_mem _, (add_zero y).symm⟩
      · exact ⟨0, by simp, y, Submodule.mem_iSup_of_mem μ (Submodule.mem_iSup_of_mem hμ
          ((Module.End.genEigenspace ρ.h (μ : K)).monotone (by norm_num : (1 : ℕ∞) ≤ 2) hy)), (zero_add y).symm⟩
    · rintro y y' ⟨s, hs, t, ht, rfl⟩ ⟨s', hs', t', ht', rfl⟩
      exact ⟨s + s', by rw [map_add, hs, hs', smul_add], t + t', Submodule.add_mem _ ht ht', by abel⟩
  have hind : iSupIndep fun μ : ℤ => Module.End.genEigenspace ρ.h (μ : K) 2 :=
    (ρ.h.independent_genEigenspace 2).comp Int.cast_injective
  have ht2 : t ∈ Module.End.genEigenspace ρ.h (c : K) 2 := by
    refine Module.End.mem_genEigenspace_nat (k := 2) |>.2 ?_
    rw [LinearMap.mem_ker, pow_two]
    change ρ.h (ρ.h t - (c : K) • t) - (c : K) • (ρ.h t - (c : K) • t) = 0
    rw [map_add, hs, smul_add, add_sub_add_left_eq_sub] at h2
    rw [h2, sub_self]
  have h0 : t = 0 := Submodule.disjoint_def.1 (hind c) t ht2 ht
  rw [h0, add_zero, hs]

/-- **A polynomial in the Casimir** that kills `v`, of weight `N + 2j`, `j ≥ 1`, but not the highest weight `N`. -/
theorem exists_killer (N : ℕ) : ∀ (n j : ℕ) (v : W), 1 ≤ j → ρ.h v = ((N + 2 * j : ℕ) : K) • v → (ρ.e ^ n) v = 0 →
    ∃ T : Module.End K W, (∀ x, T (ρ.e x) = ρ.e (T x)) ∧ (∀ x, T (ρ.h x) = ρ.h (T x)) ∧ T v = 0 ∧
      ∃ c : K, c ≠ 0 ∧ ∀ s, ρ.e s = 0 → ρ.h s = (N : K) • s → T s = c • s
  | 0, _, v, _, _, h0 => ⟨1, fun _ => rfl, fun _ => rfl, h0, 1, one_ne_zero, fun s _ _ => (one_smul K s).symm⟩
  | n + 1, j, v, hj, hv, h0 => by
    obtain ⟨T, he, hh, hTv, c, hc, hTs⟩ := exists_killer N n (j + 1) (ρ.e v) (by omega)
      (by rw [ρ.e_weight hv]; push_cast; ring_nf) (by rw [← Module.End.mul_apply, ← pow_succ]; exact h0)
    let c' : K := ((N + 2 * j : ℕ) : K) * ((N + 2 * j : ℕ) : K) + 2 * ((N + 2 * j : ℕ) : K)
    have hne : ((N : K) * N + 2 * N) - c' ≠ 0 := by
      have : c' - ((N : K) * N + 2 * N) = ((4 * j * (N + j + 1) : ℕ) : K) := by
        change ((N + 2 * j : ℕ) : K) * _ + _ - _ = _
        push_cast; ring
      rw [← neg_sub, this, neg_ne_zero, Nat.cast_ne_zero]
      positivity
    refine ⟨(ρ.casimir - c' • 1) * T, fun x => ?_, fun x => ?_, ?_, ((N : K) * N + 2 * N - c') * c, mul_ne_zero hne hc,
      fun s hs hs' => ?_⟩
    · change ρ.casimir (T (ρ.e x)) - c' • T (ρ.e x) = ρ.e (ρ.casimir (T x) - c' • T x)
      rw [he, casimir_e, map_sub, map_smul]
    · change ρ.casimir (T (ρ.h x)) - c' • T (ρ.h x) = ρ.h (ρ.casimir (T x) - c' • T x)
      rw [hh, casimir_h, map_sub, map_smul]
    · change ρ.casimir (T v) - c' • T v = 0
      rw [ρ.casimir_highest (μ := ((N + 2 * j : ℕ) : K)) (by rw [← he, hTv]) (by rw [← hh, hv, map_smul]), sub_self]
    · change ρ.casimir (T s) - c' • T s = _
      rw [hTs s hs hs', map_smul, ρ.casimir_highest hs hs']
      module

omit [CharZero K] in
theorem hPoly_weight {s : W} {N : K} (h : ρ.h s = N • s) : ∀ r, ρ.hPoly r s = (∏ i ∈ Finset.range r, (N - i)) • s
  | 0 => by simp [hPoly]
  | r + 1 => by
    rw [hPoly, Module.End.mul_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply, h, ← sub_smul,
      map_smul, hPoly_weight h r, smul_smul, Finset.prod_range_succ, mul_comm]

/-- If `(h − N) x = s` has weight `N` and `∏_{i<r} (h − i) x = 0`, then `s = 0`. -/
theorem eq_zero_of_hPoly {N : ℕ} : ∀ (r : ℕ) (x s : W), ρ.h x = (N : K) • x + s → ρ.h s = (N : K) • s →
    ρ.hPoly r x = 0 → s = 0
  | 0, x, s, hx, _, h0 => by
    have : x = 0 := h0
    rwa [this, map_zero, smul_zero, zero_add, eq_comm] at hx
  | r + 1, x, s, hx, hs, h0 => by
    rw [hPoly, Module.End.mul_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply] at h0
    by_cases hr : r = N
    · subst hr
      rw [hx, add_sub_cancel_left, ρ.hPoly_weight hs] at h0
      refine (smul_eq_zero.1 h0).resolve_left (Finset.prod_ne_zero_iff.2 fun i hi => sub_ne_zero.2 fun e => ?_)
      exact (Finset.mem_range.1 hi).ne' (Nat.cast_injective e)
    · have hne : (N : K) - r ≠ 0 := sub_ne_zero.2 fun e => hr (Nat.cast_injective e).symm
      have h1 := eq_zero_of_hPoly r (ρ.h x - (r : K) • x) (((N : K) - r) • s) (by
        rw [map_sub, map_smul, hx, map_add, map_smul, hx, hs]; module) (by rw [map_smul, hs, smul_comm]) h0
      exact (smul_eq_zero.1 h1).resolve_left hne

/-- **`h` is diagonalisable with integer eigenvalues** on every finite-dimensional `𝔰𝔩₂`-module. -/
theorem iSup_weight_eq_top [FiniteDimensional K W] : ⨆ μ : ℤ, Module.End.eigenspace ρ.h (μ : K) = ⊤ := by
  change ρ.intSpan = ⊤
  by_contra hS
  have hnt : Nontrivial (W ⧸ ρ.intSpan) := Submodule.Quotient.nontrivial_of_lt_top _ (lt_top_iff_ne_top.2 hS)
  obtain ⟨wb, N, hw0, hwe, hwh⟩ := (ρ.quot _ ρ.stable_intSpan).exists_highest_weight
  obtain ⟨u₀, rfl⟩ := ρ.intSpan.mkQ_surjective wb
  have hu₀ : u₀ ∉ ρ.intSpan := fun h => hw0 ((Submodule.Quotient.mk_eq_zero _).2 h)
  have heu₀ : ρ.e u₀ ∈ ρ.intSpan := (Submodule.Quotient.mk_eq_zero _).1 hwe
  have hhu₀ : ρ.h u₀ - (N : K) • u₀ ∈ ρ.intSpan := (Submodule.Quotient.eq _).1 hwh
  -- correct the lift
  obtain ⟨z, hz, s, hs, hzs⟩ := ρ.exists_correction N hhu₀
  rw [Int.cast_natCast] at hs hzs
  let u := u₀ - z
  have hu : u ∉ ρ.intSpan := fun h => hu₀ (by simpa [u] using Submodule.add_mem _ h hz)
  have heu : ρ.e u ∈ ρ.intSpan := by
    rw [map_sub]; exact Submodule.sub_mem _ heu₀ (ρ.stable_intSpan z hz).1
  have hhu : ρ.h u = (N : K) • u + s := by
    change ρ.h (u₀ - z) = (N : K) • (u₀ - z) + s
    rw [map_sub, smul_sub]
    linear_combination (norm := module) hzs
  -- `e u` has weight `N + 2` and `e s = 0`
  have h1 : ρ.h (ρ.e u) - ((N : K) + 2) • ρ.e u = ρ.e s := by
    rw [ρ.he_apply, hhu, map_add, map_smul]; module
  have h2 : ρ.h (ρ.e u) = ((N + 2 : ℤ) : K) • ρ.e u := by
    refine ρ.weight_of_sq heu ?_
    push_cast
    rw [h1, ρ.e_weight hs]
  have hes : ρ.e s = 0 := by rw [← h1, h2]; push_cast; exact sub_self _
  -- kill `e u`
  obtain ⟨n, hn⟩ := ρ.isNilpotent_e
  obtain ⟨T, hTe, hTh, hTv, c, hc, hTs⟩ := ρ.exists_killer N n 1 (ρ.e u) le_rfl
    (by rw [h2]; push_cast; ring_nf) (by rw [hn]; rfl)
  obtain ⟨M, hM⟩ := ρ.isNilpotent_f
  have h3 := ρ.e_pow_f_pow M (T u) (by rw [← hTe, hTv])
  rw [hM, LinearMap.zero_apply, map_zero, eq_comm, smul_eq_zero] at h3
  have h4 := ρ.eq_zero_of_hPoly M (T u) (c • s) (by rw [← hTh, hhu, map_add, map_smul, hTs s hes hs])
    (by rw [map_smul, hs, smul_comm]) (h3.resolve_left (Nat.cast_ne_zero.2 M.factorial_ne_zero))
  rw [(smul_eq_zero.1 h4).resolve_left hc, add_zero] at hhu
  exact hu (ρ.mem_intSpan (μ := N) (by rw [hhu, Int.cast_natCast]))

end Char0

end Rep

end Sl2Mod
