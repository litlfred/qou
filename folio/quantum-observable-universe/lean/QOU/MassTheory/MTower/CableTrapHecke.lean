import QOU.MassTheory.MTower.CableTrap
import HeckeTemperleyLieb.HeckeColimitFamilyTrace

/-!
# The cable-closure trap on the corpus Hecke trace

Lead queue item (1) after F8g (owner: *"work on all open prrofs"*). `CableTrap.cable_trap` proved
`τ(x_A y_B R₃₃) = z³ τ(x y Δ₃²)` for any trace with Ocneanu conditional expectations. The corpus
Markov trace `QOU.MathlibExt.OcneanuTrace.MarkovTrace` carries no expectations, only the Markov law
`tr(a · g n) = z · tr(a)` for `a ∈ H n`. This file removes the expectations.

* `SandwichTrace`: a cyclic linear trace with the sandwich rule `τ(a s_k b) = z τ(ab)` for
  `a, b ∈ S k`. No conditional expectation.
* `tau_R`, **`cable_trap_trace`**: the trap identity for every `SandwichTrace`, by the same three
  stabilisations as `CableTrap.E_chain_R`, done inside the trace.
* `ofMarkovTrace`: every corpus `OcneanuTrace.MarkovTrace` is a `SandwichTrace` for the shifted
  generators `s i = g (i − 1)` (1-indexed strands; `S k ≤ H (k − 1)`).
* `heckeGens_ofMarkovTrace`: the shifted generators are Hecke generators when the tower's are.
* **`cable_trap_hecke`**: the identity on the Hecke colimit `HeckeLim K q qi` for the corpus
  trace `ocneanuMarkovTraceAt U hqi`, for **every** Markov trace family `U` at parameter `z`
  (and `q · qi = 1`), with `h = q − qi`. The words are in the corpus generators `gLim 0, gLim 1`
  (cable A) and `gLim 3, gLim 4` (cable B), and `R₃₃` is the corpus word
  `(g₂g₁g₀)(g₃g₂g₁)(g₄g₃g₂)`.

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.CableTrapHecke

open QOU.MTower.CableTrap

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- A Markov trace in sandwich form on the subalgebras `S k = ⟨s 1, …, s (k−1)⟩`. -/
structure SandwichTrace (s : ℕ → A) (z : K) where
  τ : A →ₗ[K] K
  cyc : ∀ a b, τ (a * b) = τ (b * a)
  sandwich : ∀ k a b, a ∈ S (K := K) s k → b ∈ S (K := K) s k →
    τ (a * s k * b) = z * τ (a * b)

section Trace

variable {s : ℕ → A} {h z : K} (G : HeckeGens s h) (M : SandwichTrace s z)

/-- One stabilisation inside the trace: `τ(X (a s_k b)) = z τ(X a b)` for `X, a, b ∈ S k`. -/
theorem stab (k : ℕ) (X a b : A) (hX : X ∈ S (K := K) s k) (ha : a ∈ S (K := K) s k)
    (hb : b ∈ S (K := K) s k) : M.τ (X * (a * s k * b)) = z * M.τ (X * (a * b)) := by
  rw [← mul_assoc, ← mul_assoc, M.sandwich k _ _ ((S s k).mul_mem hX ha) hb, mul_assoc]

include G

theorem word4 : w s [3, 2, 1, 4, 3, 2, 4, 3] = w s [3, 2, 1, 3] * s 4 * w s [3, 2, 3] := by
  wcomm [3, 2, 1, 4, 3] 2 4 [3]
  wbraid' [3, 2, 1] 3 [2, 3]
  rw [← w_single (s := s) 4, ← w_append, ← w_append]; rfl

theorem word3 : w s [3, 2, 1, 3, 3, 2, 3] =
    h • (w s [1, 2] * s 3 * w s [2, 1, 2]) + w s [1, 2] * s 3 * w s [2, 1] := by
  have e : w s [3, 2, 1, 3, 3, 2, 3] = h • w s [3, 2, 1, 3, 2, 3] + w s [3, 2, 1, 2, 3] := by
    have : w s [3, 2, 1, 3, 3, 2, 3] = w s [3, 2, 1] * (s 3 * s 3) * w s [2, 3] := by
      simp only [w_cons, w_nil]; noncomm_ring
    rw [this, G.hecke 3 (by norm_num)]
    simp only [w_cons, w_nil, mul_add, add_mul, mul_one, Algebra.mul_smul_comm,
      Algebra.smul_mul_assoc]
    noncomm_ring
  have t1 : w s [3, 2, 1, 3, 2, 3] = w s [1, 2] * s 3 * w s [2, 1, 2] := by
    wbraid' [3, 2, 1] 2 []
    wbraid' [3] 1 [3, 2]
    wcomm [] 3 1 [2, 1, 3, 2]
    wcomm [1, 3, 2] 1 3 [2]
    wbraid' [1] 2 [1, 2]
    rw [← w_single (s := s) 3, ← w_append, ← w_append]; rfl
  have t2 : w s [3, 2, 1, 2, 3] = w s [1, 2] * s 3 * w s [2, 1] := by
    wbraid' [3] 1 [3]
    wcomm [] 3 1 [2, 1, 3]
    wcomm [1, 3, 2] 1 3 []
    wbraid' [1] 2 [1]
    rw [← w_single (s := s) 3, ← w_append, ← w_append]; rfl
  rw [e, t1, t2]

theorem word_delta : h • w s [1, 2, 2, 1, 2] + w s [1, 2, 2, 1] = delta2 s := by
  have hk : h • w s [1, 2, 2, 1, 2] + w s [1, 2, 2, 1] = w s [1, 2, 2, 1, 2, 2] := by
    have : w s [1, 2, 2, 1, 2, 2] = w s [1, 2, 2, 1] * (s 2 * s 2) := by
      simp only [w_cons, w_nil]; noncomm_ring
    rw [this, G.hecke 2 (by norm_num)]
    simp only [w_cons, w_nil, mul_add, mul_one, Algebra.mul_smul_comm]
    noncomm_ring
  rw [hk]
  unfold delta2
  wbraid' [1, 2] 1 [2]

/-- For `X ∈ S₃`: `τ(X R₃₃) = z³ τ(X Δ₃²)`, from the trace axioms alone. -/
theorem tau_R (X : A) (hX : X ∈ S (K := K) s 3) :
    M.τ (X * RD s) = z ^ 3 * M.τ (X * delta2 s) := by
  have h5 : X ∈ S (K := K) s 5 := S_mono (by norm_num) hX
  have h4 : X ∈ S (K := K) s 4 := S_mono (by norm_num) hX
  -- stabilise s₅
  have e5 : RD s = w s [3, 2, 1, 4, 3, 2] * s 5 * w s [4, 3] := by
    unfold RD; rw [← w_single (s := s) 5, ← w_append, ← w_append]; rfl
  rw [e5, stab M 5 X _ _ h5 (w_mem _ (by decide)) (w_mem _ (by decide)), ← w_append]
  simp only [List.cons_append, List.nil_append]
  -- stabilise s₄
  rw [word4 G, stab M 4 X _ _ h4 (w_mem _ (by decide)) (w_mem _ (by decide)), ← w_append]
  simp only [List.cons_append, List.nil_append]
  -- expand s₃s₃ and stabilise s₃ twice
  rw [word3 G, mul_add, map_add, Algebra.mul_smul_comm, map_smul,
    stab M 3 X _ _ hX (w_mem _ (by decide)) (w_mem _ (by decide)),
    stab M 3 X _ _ hX (w_mem _ (by decide)) (w_mem _ (by decide)), ← w_append, ← w_append]
  simp only [List.cons_append, List.nil_append]
  rw [← word_delta G]
  simp only [mul_add, map_add, Algebra.mul_smul_comm, map_smul, smul_eq_mul]
  ring

/-- **The cable-closure trap identity from the trace axioms alone.** -/
theorem cable_trap_trace (x y : List (K × K × ℕ)) (hx : onA x) (hy : onA y) :
    M.τ (affW s 0 x * affW s 3 y * RD s) =
      z ^ 3 * M.τ (affW s 0 x * affW s 0 y * delta2 s) := by
  rw [mul_assoc, ← R_affW G y hy, ← mul_assoc, M.cyc, ← mul_assoc]
  have hyx : affW s 0 y * affW s 0 x ∈ S (K := K) s 3 :=
    (S s 3).mul_mem (affW_mem y hy) (affW_mem x hx)
  rw [tau_R G M _ hyx, mul_assoc, M.cyc, mul_assoc, delta2_affW G y hy, ← mul_assoc]

end Trace

/-! ## The bridge to the corpus Markov trace -/

section Bridge

open QOU.MathlibExt.OcneanuTrace

variable (T : MarkovTrace K A)

/-- The corpus generators, re-indexed from `1`: `s i = g (i − 1)`. -/
def sOf : ℕ → A := fun i => T.g (i - 1)

theorem S_le_H (k : ℕ) : S (K := K) (sOf T) k ≤ T.H (k - 1) := by
  refine Algebra.adjoin_le ?_
  rintro _ ⟨i, ⟨hi1, hik⟩, rfl⟩
  have hg : T.g (i - 1) ∈ T.H (i - 1 + 1) := T.g_mem (i - 1)
  exact T.H_mono (by omega) hg

/-- **Every corpus Markov trace is a sandwich trace** for the shifted generators. -/
def ofMarkovTrace : SandwichTrace (sOf T) T.z where
  τ := T.tr
  cyc := T.tr_mul_comm
  sandwich k a b ha hb := by
    have ha' := S_le_H T k ha
    have hb' := S_le_H T k hb
    show T.tr (a * T.g (k - 1) * b) = T.z * T.tr (a * b)
    rw [T.tr_mul_comm, ← mul_assoc, T.markov (k - 1) _ ((T.H (k - 1)).mul_mem hb' ha'),
      T.tr_mul_comm]

/-- The shifted generators satisfy the Hecke relations when the tower's do. -/
theorem heckeGens_ofMarkovTrace (h : K) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hfar : ∀ m k, k + 1 < m → T.g m * T.g k = T.g k * T.g m)
    (hbraid : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m) :
    HeckeGens (sOf T) h where
  far i j hi hij := by
    show T.g (i - 1) * T.g (j - 1) = T.g (j - 1) * T.g (i - 1)
    exact (hfar (j - 1) (i - 1) (by omega)).symm
  braid i hi := by
    show T.g (i - 1) * T.g (i + 1 - 1) * T.g (i - 1) =
      T.g (i + 1 - 1) * T.g (i - 1) * T.g (i + 1 - 1)
    have e : i + 1 - 1 = i - 1 + 1 := by omega
    rw [e]
    exact (hbraid (i - 1)).symm
  hecke i _ := hq (i - 1)

end Bridge

/-! ## The identity for the corpus Hecke trace -/

section Hecke

open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl.HeckeColimit
  QOU.SchurWeyl.HeckeColimitFamilyTrace

variable {K : Type*} [CommRing K] {q qi z : K}
  (U : QOU.SchurWeyl.HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)

theorem heckeGens_lim :
    HeckeGens (K := K) (sOf (ocneanuMarkovTraceAt U hqi)) (q - qi) := by
  refine heckeGens_ofMarkovTrace _ (q - qi) (fun m => ?_) (fun m k hk => ?_) (fun m => ?_)
  · show gLim K q qi m * gLim K q qi m = (q - qi) • gLim K q qi m + 1
    rw [gLim_quadratic, hqi, one_smul]
  · exact gLim_far K q qi m k hk
  · exact gLim_braid K q qi m

/-- **The cable-closure trap on the corpus Hecke tower.** For every Markov trace family `U` at
parameter `z` (with `q · qi = 1`), the colimit trace `ocneanuMarkovTraceAt U hqi` satisfies
`tr(x_A y_B R₃₃) = z³ tr(x y Δ₃²)`, for words `x, y` in affine letters on the corpus generators
`gLim 0, gLim 1` (cable B: `gLim 3, gLim 4`). -/
theorem cable_trap_hecke (x y : List (K × K × ℕ)) (hx : onA x) (hy : onA y) :
    (ocneanuMarkovTraceAt U hqi).tr
        (affW (sOf (ocneanuMarkovTraceAt U hqi)) 0 x *
          affW (sOf (ocneanuMarkovTraceAt U hqi)) 3 y * RD (sOf (ocneanuMarkovTraceAt U hqi))) =
      z ^ 3 * (ocneanuMarkovTraceAt U hqi).tr
        (affW (sOf (ocneanuMarkovTraceAt U hqi)) 0 x *
          affW (sOf (ocneanuMarkovTraceAt U hqi)) 0 y *
            delta2 (sOf (ocneanuMarkovTraceAt U hqi))) :=
  cable_trap_trace (heckeGens_lim U hqi) (ofMarkovTrace (ocneanuMarkovTraceAt U hqi)) x y hx hy

/-- The shifted generators are the corpus colimit generators: `s i = gLim (i − 1)`. -/
theorem sOf_lim (i : ℕ) : sOf (ocneanuMarkovTraceAt U hqi) i = gLim K q qi (i - 1) := rfl

end Hecke

end QOU.MTower.CableTrapHecke
