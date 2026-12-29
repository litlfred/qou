/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.PathAssembly
import Mathlib.Topology.LocallyConstant.Basic
import BraidKnotOctonion.Topology.PL.Markov.Rotate
import BraidKnotOctonion.Topology.PL.Braiding.AngularRelabel

set_option autoImplicit false

/-!
# The class of the data does not depend on scale, start and labels

The data `D p k` of an angular closed braid give a class of closed braids of words (`LocClass`). The class
stays the same

* along a path of data of closed braids whose half-planes also move (`locClass_path`);
* when the data on each half-plane are multiplied by a positive number (`locClass_scale`);
* when the half-planes are counted from another one (`locClass_rotV`);
* when the strands get other labels (`locClass_relabel`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AngRead QOU.LinkCarrier Topology

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D D₀ D₁ : Fin (m + 1) → ℕ → ℝ × ℝ}
  {β β' : BraidClosure}

/-- **Along a straight path of data of closed braids the class does not change**, also when the
half-planes move. -/
theorem locClass_path (hMV : MoveVertexAll)
    (hA : ∀ s ∈ Icc (0 : ℝ) 1, ∃ d, AngData M σ d (fun q j => (1 - s) • D₀ q j + s • D₁ q j))
    (h₀ : LocClass M σ D₀ β) (h₁ : LocClass M σ D₁ β') : β = β' := by
  have hM : 3 ≤ M := (hA 0 ⟨le_rfl, zero_le_one⟩).choose_spec.three
  set mix : ℝ → Fin (m + 1) → ℕ → ℝ × ℝ := fun s q j => (1 - s) • D₀ q j + s • D₁ q j with hmix
  have hc : ∀ s : Icc (0 : ℝ) 1, ∃ β, LocClass M σ (mix s) β := fun s =>
    let ⟨d, hd⟩ := hA s s.2
    box_class (hMV m M σ d) hd
  choose f hf using hc
  have hlc : IsLocallyConstant f := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro s
    obtain ⟨ε, hε, H⟩ := hf s
    have hev := near_of_continuous (x₀ := s) (f := fun s' : Icc (0 : ℝ) 1 => AngData.coords M (mix s'))
      (P := fun y => dist y (AngData.coords M (mix s)) < ε / 2)
      (by simp only [hmix, coords_mix]; fun_prop) (Metric.ball_mem_nhds _ (half_pos hε))
    filter_upwards [hev] with s' hs'
    obtain ⟨ε', hε', H'⟩ := hf s'
    obtain ⟨x, hx, hx', hG⟩ := exists_general_common (σ := σ) hM hε hε' fun c => by
      have := (dist_pi_lt_iff (half_pos hε)).1 hs' c
      rwa [Real.dist_eq] at this
    exact (H' x hx' hG).unique (H x hx hG)
  haveI : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  have e := hlc.apply_eq_of_isPreconnected isPreconnected_univ (x := ⟨0, le_rfl, zero_le_one⟩)
    (y := ⟨1, zero_le_one, le_rfl⟩) (mem_univ _) (mem_univ _)
  have e0 : mix 0 = D₀ := by funext q j; simp [hmix]
  have e1 : mix 1 = D₁ := by funext q j; simp [hmix]
  have k0 := hf ⟨0, le_rfl, zero_le_one⟩
  have k1 := hf ⟨1, zero_le_one, le_rfl⟩
  simp only [e0, e1] at k0 k1
  rw [locClass_unique hM h₀ k0, e, locClass_unique hM h₁ k1]

/-! ## Data that agree on all half-planes -/

lemma angData_congr {d' : ℕ → ℝ × ℝ} {D' : Fin (m + 1) → ℕ → ℝ × ℝ} (h : AngData M σ d D)
    (hd : ∀ k, k < M → d' k = d k) (hD : ∀ p k, k < M → D' p k = D p k) : AngData M σ d' D' := by
  have hM := h.three
  have nd : ∀ k, k < M → angDirNext M d' k = angDirNext M d k := fun k hk => by
    unfold angDirNext; split_ifs with h1
    · exact hd _ h1
    · exact hd _ (by omega)
  have nD : ∀ p k, k < M → angDataNext M σ D' p k = angDataNext M σ D p k := fun p k hk =>
    next_congr hD p hk
  exact
    { three := hM
      pos := fun p k hk => by rw [hD p k hk]; exact h.pos p k hk
      det := fun k hk => by rw [hd k hk, nd k hk]; exact h.det k hk
      sec := fun k k' hk hk' α β α' β' h1 h2 h3 h4 e => by
        rw [hd k hk, hd k' hk', nd k hk, nd k' hk'] at e
        exact h.sec k k' hk hk' α β α' β' h1 h2 h3 h4 e
      slab := fun k hk t ht p p' e => by
        rw [hD p k hk, hD p' k hk, nD p k hk, nD p' k hk] at e
        exact h.slab k hk t ht p p' e }

lemma coords_congr {D' : Fin (m + 1) → ℕ → ℝ × ℝ} (hD : ∀ p k, k < M → D' p k = D p k) :
    AngData.coords M D' = AngData.coords M D := by
  funext v; unfold AngData.coords; rw [hD _ _ v.1.2.2]

lemma locClass_congr {D' : Fin (m + 1) → ℕ → ℝ × ℝ} (hD : ∀ p k, k < M → D' p k = D p k)
    (h : LocClass M σ D β) : LocClass M σ D' β := by
  unfold LocClass; rw [coords_congr hD]; exact h

/-! ## Scaling -/

/-- **Scaling the data on the half-planes.** -/
theorem AngData.scale (h : AngData M σ d D) {c : ℕ → ℝ} (hc : ∀ k, k < M → 0 < c k) :
    AngData M σ (fun k => c k • d k) (scaleD c D) := by
  have hM := h.three
  have hn : ∀ k, k < M → 0 < cNext M c k := fun k hk => by
    unfold cNext; split_ifs with h1
    · exact hc _ h1
    · exact hc _ (by omega)
  have nd : ∀ k, angDirNext M (fun k => c k • d k) k = cNext M c k • angDirNext M d k := fun k => by
    unfold angDirNext cNext; split_ifs <;> rfl
  exact
    { three := hM
      pos := fun p k hk => mul_pos (hc k hk) (h.pos p k hk)
      det := fun k hk => by
        rw [nd, det2_smul_left, det2_smul_right]
        exact mul_pos (hc k hk) (mul_pos (hn k hk) (h.det k hk))
      sec := fun k k' hk hk' α β α' β' h1 h2 h3 h4 e => by
        rw [nd, nd] at e
        simp only [smul_smul] at e
        exact h.sec k k' hk hk' _ _ _ _ (mul_pos h1 (hc k hk)) (mul_nonneg h2 (hn k hk).le)
          (mul_pos h3 (hc k' hk')) (mul_nonneg h4 (hn k' hk').le) e
      slab := fun k hk t ht p p' e => by
        rw [next_scale, next_scale] at e
        have a := hc k hk
        have b := hn k hk
        have w : 0 < (1 - t) * c k + t * cNext M c k := by
          rcases ht.1.eq_or_lt with h0 | h0
          · rw [← h0]; simpa using a
          · have := mul_pos h0 b; have := mul_nonneg (sub_nonneg.2 ht.2) a.le; linarith
        have key : ∀ p, (1 - t) • scaleD c D p k + t • (cNext M c k • angDataNext M σ D p k) =
            ((1 - t) * c k + t * cNext M c k) •
              ((1 - t * cNext M c k / ((1 - t) * c k + t * cNext M c k)) • D p k +
                (t * cNext M c k / ((1 - t) * c k + t * cNext M c k)) • angDataNext M σ D p k) := by
          intro p
          have e1 : ((1 - t) * c k + t * cNext M c k) *
              (t * cNext M c k / ((1 - t) * c k + t * cNext M c k)) = t * cNext M c k :=
            mul_div_cancel₀ _ w.ne'
          rw [smul_add, smul_smul, smul_smul, mul_sub, e1, mul_one, add_sub_cancel_right]
          simp only [scaleD, smul_smul, e1]
        rw [key, key] at e
        refine h.slab k hk _ ⟨div_nonneg (mul_nonneg ht.1 b.le) w.le, ?_⟩ p p'
          (smul_right_injective _ w.ne' e)
        rw [div_le_one w]
        have := mul_nonneg (sub_nonneg.2 ht.2) a.le; linarith }

/-- **The class does not depend on the scale.** -/
theorem locClass_scale (hMV : MoveVertexAll) (h : AngData M σ d D) {c : ℕ → ℝ}
    (hc : ∀ k, k < M → 0 < c k) (h₀ : LocClass M σ D β) (h₁ : LocClass M σ (scaleD c D) β') :
    β = β' := by
  refine locClass_path hMV (fun s hs => ?_) h₀ h₁
  refine ⟨_, angData_congr (h.scale (c := fun k => (1 - s) + s * c k) fun k hk => ?_)
    (fun _ _ => rfl) fun p k _ => ?_⟩
  · rcases hs.1.eq_or_lt with h0 | h0
    · rw [← h0]; simp
    · have := mul_pos h0 (hc k hk); linarith [hs.2]
  · simp only [scaleD]; module

/-! ## Counting from another half-plane -/

lemma InGeneral.rotV {j : ℕ} (hj : j < M) (h : InGeneral M σ D) : InGeneral M σ (Bridge.rotV M j σ D) where
  start k hk p q hpq := by
    rw [rot_data, rot_data]
    exact h.start _ (AngRead.sh_lt hj hk) _ _ fun e => hpq ((AngRead.tw M j σ k).injective e)
  height k hk p q hpq := by
    rw [rot_data, rot_data, rot_next hj p hk, rot_next hj q hk]
    exact h.height _ (AngRead.sh_lt hj hk) _ _ fun e => hpq ((AngRead.tw M j σ k).injective e)
  pairs k hk p q p' q' h1 h2 h3 h4 := by
    rw [rot_data, rot_data, rot_data, rot_data, rot_next hj p hk, rot_next hj q hk,
      rot_next hj p' hk, rot_next hj q' hk]
    exact h.pairs _ (AngRead.sh_lt hj hk) _ _ _ _
      (fun e => h1 ((AngRead.tw M j σ k).injective e)) (fun e => h2 ((AngRead.tw M j σ k).injective e))
      (fun e => h3 ((AngRead.tw M j σ k).injective e)) (fun e => h4 ((AngRead.tw M j σ k).injective e))

/-- Cutting the sectors and counting from another half-plane commute. -/
lemma cutDat_rotV {j N : ℕ} {c : ℕ → ℝ} (hN : 1 ≤ N) (hj : j < M) (p : Fin (m + 1)) {k : ℕ}
    (hk : k < M * N) :
    cutDat M N c σ (Bridge.rotV M j σ D) p k = Bridge.rotV (M * N) (N * j) σ (cutDat M N c σ D) p k := by
  have hi : k / N < M := part_sector hk
  have hkk := Nat.div_add_mod k N
  have hr : k % N < N := Nat.mod_lt _ (by omega)
  have key : ∀ i, (N * i + k % N) / N = i ∧ (N * i + k % N) % N = k % N := fun i => by
    rw [Nat.mul_add_div (by omega), Nat.div_eq_of_lt hr, Nat.add_zero, Nat.mul_add_mod, Nat.mod_mod]
    exact ⟨rfl, rfl⟩
  have hle : ∀ i, N * i + k % N < M * N ↔ i < M := fun i => by
    constructor
    · intro h; have := part_sector h; rwa [(key i).1] at this
    · intro h
      have : N * (i + 1) ≤ N * M := Nat.mul_le_mul_left _ h
      rw [Nat.mul_comm M N]; rw [Nat.mul_add] at this; omega
  have e : k + N * j = N * (k / N + j) + k % N := by rw [Nat.mul_add]; omega
  unfold cutDat secAt
  rw [rot_data, rot_next hj p hi]
  unfold Bridge.rotV AngRead.tw AngRead.sh
  rw [e]
  simp only [hle]
  split_ifs with h1
  · rw [(key _).1, (key _).2]; rfl
  · have e2 : N * (k / N + j) + k % N - M * N = N * (k / N + j - M) + k % N := by
      rw [Nat.mul_sub, Nat.mul_comm M N]
      have : N * M ≤ N * (k / N + j) := Nat.mul_le_mul_left _ (by omega)
      omega
    rw [e2, (key _).1, (key _).2]

lemma ClassIs.rotV {j : ℕ} (hj : j < M) (h : ClassIs M σ D β) : ClassIs M σ (Bridge.rotV M j σ D) β := by
  obtain ⟨N, c, hc, hG, rfl⟩ := h
  have hN := hc.one
  have hj' : N * j < M * N := by rw [Nat.mul_comm M N]; exact Nat.mul_lt_mul_of_pos_left hj (by omega)
  have hG' := generic_rotV hj' hG
  have hD := fun p k (hk : k < M * N) => cutDat_rotV (D := D) (σ := σ) (c := c) hN hj p hk
  refine ⟨N, c, hc, generic_congr hD hG', ?_⟩
  rw [word_congr hD hG', word_rotV hj' hG, close_wordBraid_rotate, ← word_split hj'.le]

lemma InGeneral.congr {D' : Fin (m + 1) → ℕ → ℝ × ℝ} (hD : ∀ p k, k < M → D' p k = D p k)
    (h : InGeneral M σ D) : InGeneral M σ D' := by
  have n : ∀ p k, k < M → angDataNext M σ D' p k = angDataNext M σ D p k := fun p k hk =>
    next_congr hD p hk
  exact ⟨fun k hk p q hpq => by rw [hD p k hk, hD q k hk]; exact h.start k hk p q hpq,
    fun k hk p q hpq => by rw [hD p k hk, hD q k hk, n p k hk, n q k hk]; exact h.height k hk p q hpq,
    fun k hk p q p' q' a b c d => by
      rw [hD p k hk, hD q k hk, n p k hk, n q k hk, hD p' k hk, hD q' k hk, n p' k hk, n q' k hk]
      exact h.pairs k hk p q p' q' a b c d⟩

lemma ClassIs.congr {D' : Fin (m + 1) → ℕ → ℝ × ℝ} (hD : ∀ p k, k < M → D' p k = D p k)
    (h : ClassIs M σ D β) : ClassIs M σ D' β := by
  obtain ⟨N, c, hc, hG, hw⟩ := h
  have ec : ∀ p k, k < M * N → cutDat M N c σ D' p k = cutDat M N c σ D p k := fun p k hk => by
    unfold cutDat secAt
    rw [hD p _ (part_sector hk), next_congr hD p (part_sector hk)]
  exact ⟨N, c, hc, generic_congr ec hG, by rw [word_congr ec hG, hw]⟩

/-- The class of transformed data, when the transformation keeps small changes small, general position
and closed braids. -/
lemma locClass_of_map {σ' : Equiv.Perm (Fin (m + 1))} {D' : Fin (m + 1) → ℕ → ℝ × ℝ} (hM : 3 ≤ M)
    (T : (Fin (m + 1) → ℕ → ℝ × ℝ) → Fin (m + 1) → ℕ → ℝ × ℝ)
    (hT : ∀ x : Coord m M → ℝ, ∀ ε, x ∈ Path.Box (AngData.coords M D) ε →
      AngData.coords M (T (dataOf x)) ∈ Path.Box (AngData.coords M D') ε)
    (hG : ∀ E, InGeneral M σ E → InGeneral M σ' (T E))
    (hC : ∀ E γ, ClassIs M σ E γ → ClassIs M σ' (T E) γ)
    (h₀ : LocClass M σ D β) (h₁ : LocClass M σ' D' β') : β = β' := by
  obtain ⟨ε, hε, H⟩ := h₀
  obtain ⟨ε', hε', H'⟩ := h₁
  obtain ⟨x, hx, hg⟩ := exists_general (σ := σ) hM (AngData.coords M D) (lt_min hε hε')
  have h1 := H x (fun c => (hx c).trans_le (min_le_left _ _)) hg
  have e : ∀ p k, k < M → dataOf (AngData.coords M (T (dataOf x))) p k = T (dataOf x) p k :=
    fun p k hk => AngData.dataOf_coords _ p hk
  exact ((hC _ _ h1).congr e).unique
    (H' _ (hT x ε' fun c => (hx c).trans_le (min_le_right _ _)) ((hG _ hg).congr e))

/-- **The class does not depend on the first half-plane.** -/
theorem locClass_rotV (hM : 3 ≤ M) {j : ℕ} (hj : j < M) (h₀ : LocClass M σ D β)
    (h₁ : LocClass M σ (Bridge.rotV M j σ D) β') : β = β' := by
  refine locClass_of_map hM (Bridge.rotV M j σ) (fun x ε hx c => ?_) (fun E h => h.rotV hj)
    (fun E γ h => h.rotV hj) h₀ h₁
  have hk := AngRead.sh_lt hj c.1.2.2
  have := hx ((AngRead.tw M j σ c.1.2 c.1.1, ⟨_, hk⟩), c.2)
  unfold AngData.coords at this ⊢
  rw [rot_data, rot_data]
  simp only [dataOf, hk, dif_pos]
  rcases hc : c.2 with _ | _ <;> simp only [hc] at this ⊢ <;> exact this

/-! ## Labels -/

lemma InGeneral.relabel (τ : Equiv.Perm (Fin (m + 1))) (h : InGeneral M σ D) :
    InGeneral M (τ.symm * σ * τ) (fun p k => D (τ p) k) where
  start k hk p q hpq := h.start k hk _ _ fun e => hpq (τ.injective e)
  height k hk p q hpq := by
    rw [next_relabel, next_relabel]; exact h.height k hk _ _ fun e => hpq (τ.injective e)
  pairs k hk p q p' q' h1 h2 h3 h4 := by
    simp only [next_relabel]
    exact h.pairs k hk _ _ _ _ (fun e => h1 (τ.injective e)) (fun e => h2 (τ.injective e))
      (fun e => h3 (τ.injective e)) (fun e => h4 (τ.injective e))

lemma ClassIs.relabel (τ : Equiv.Perm (Fin (m + 1))) (h : ClassIs M σ D β) :
    ClassIs M (τ.symm * σ * τ) (fun p k => D (τ p) k) β := by
  obtain ⟨N, c, hc, hG, rfl⟩ := h
  have e : cutDat M N c (τ.symm * σ * τ) (fun p k => D (τ p) k) = fun p k => cutDat M N c σ D (τ p) k := by
    funext p k; unfold cutDat secAt; rw [next_relabel]
  exact ⟨N, c, hc, by rw [e]; exact generic_relabel τ hG, by rw [e, word_relabel τ hG]⟩

/-- **The class does not depend on the labels of the strands.** -/
theorem locClass_relabel (hM : 3 ≤ M) (τ : Equiv.Perm (Fin (m + 1))) (h₀ : LocClass M σ D β)
    (h₁ : LocClass M (τ.symm * σ * τ) (fun p k => D (τ p) k) β') : β = β' := by
  refine locClass_of_map hM (fun D p k => D (τ p) k) (fun x ε hx c => ?_) (fun E h => h.relabel τ)
    (fun E γ h => h.relabel τ) h₀ h₁
  have := hx ((τ c.1.1, c.1.2), c.2)
  unfold AngData.coords at this ⊢
  simp only [dataOf, c.1.2.2, dif_pos]
  rcases hc : c.2 with _ | _ <;> simp only [hc] at this ⊢ <;> exact this

end QOU.MathlibExt.PL
