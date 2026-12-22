/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NucleonSpectralVariety
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# The block trace is the iterated two-row branching of nucleon characters

Bean `qou-3egm` (block `prop:nucleon-block-spectral-coordinates`, item 3). The block trace
`T_λ(k) = Σ_S M(j, |S|) ∏_{a ∈ S} tr(B_a^k) ∏_{a ∉ S} u_a^k` is a definition in the block. What
makes it the trace of `x^k` on the two-row Specht module `S^λ` is the restriction of `S^λ` from
`H_{3(a+1)}(q)` to `H_{3a}(q) ⊗ H_3(q)`, one nucleon at a time. This file proves that branching
rule in the two-strand-state model and derives the block formula from it; what remains cited is
the identification of the model's two-row characters with Specht-module traces.

**The branching rule (`TwoRowNucleonBranching`).** The character `χ_a(J)` of the nested two-row
block of twice-spin `J` after `a` nucleons obeys `χ_{a+1} = t_a · step1(χ_a) + p_a · step3(χ_a)`,
with `t_a = tr(B_a^k)` and `p_a = u_a^k`: only the nucleon types `(3)` and `(2,1)` occur, and they
act as Clebsch–Gordan steps with spin `3/2` and spin `1/2`.

**Proved here, over any commutative ring.**

* `coup_perm`: the Clebsch–Gordan multiplicity `coup l` does not depend on the order of the
  nucleon spins (`step1` and `step3` commute, since `step3 = step1³ − 2·step1`).
* `branching_eq_blockSum`, `branching_eq_blockTrace`: any characters obeying the branching rule
  are the block's formula, `Σ_S coup(pattern A |S|)(J) · ∏_{a ∈ S} t_a · ∏_{a ∉ S} p_a`, the
  multiplicity being the spin-`J/2` coupling count of `|S|` spins `1/2` and `A − |S|` spins `3/2`.
  (`coup_eq_M_le_three` identifies `coup (pattern A r)` with the block's `M(j, r)` for `A ≤ 3`.)
* `twoRowNucleonBranching_wChar`: **the branching rule holds** in the two-strand-state model.
  There each nucleon is a kernel `K_a` on the `2³` states of its strands, the nucleus is the
  tensor-product kernel (`tensK`; `kprod_tensK` shows the kernel of `x^k` is `⊗ x_a^k`), and the
  two-row character is the difference of weight-space traces `χ(J) = W(J) − W(J + 2)`. The only
  hypothesis is that each nucleon's weight traces are symmetric under `m ↦ −m`, which every Hecke
  element satisfies (`QOU.Nuclear.HeckeWeightTraceMirror.jimbo_weight_trace_mirror_q`).
  Here `p_a` is the trace on weight `3` (the state `↑↑↑`, type `(3)`) and `t_a` is the trace on
  weight `1` minus that on weight `3`.
* `wChar_eq_blockTrace`: hence the block formula holds for these characters, with no cited input.

**The one cited identification.** That `W(J) − W(J + 2)` is the trace on the two-row Specht module
`S^λ`, `J = λ₁ − λ₂`, is quantum Schur–Weyl duality for `q` not a root of unity (Jimbo 1986): the
weight-`J` space is the sum of the `U_q(sl₂)` irreducibles of highest weight `≥ J`, each tensored
with its Specht module. Its formalisation is tracked separately (`qou-qy9v`).

Generic `[CommRing R]` (§7c). No `sorry`.
-/

namespace QOU.Nuclear.NucleonSpectralVariety

/-! ## The coupling count does not depend on the order of the spins -/

theorem step1_sub (f g : ℕ → ℤ) (J : ℕ) :
    step1 (fun J => f J - g J) J = step1 f J - step1 g J := by
  unfold step1; split_ifs <;> ring

theorem step1_two_mul (f : ℕ → ℤ) (J : ℕ) :
    step1 (fun J => 2 * f J) J = 2 * step1 f J := by
  unfold step1; split_ifs <;> ring

theorem step1_congr {f g : ℕ → ℤ} (h : ∀ J, f J = g J) (J : ℕ) : step1 f J = step1 g J := by
  rw [show f = g from funext h]

/-- `step1` and `step3` commute. -/
theorem step1_step3 (f : ℕ → ℤ) (J : ℕ) : step1 (step3 f) J = step3 (step1 f) J := by
  have h : ∀ J, step3 f J = step1 (step1 (step1 f)) J - 2 * step1 f J := fun _ => rfl
  rw [step1_congr h, step1_sub, step1_two_mul]
  rfl

theorem coup_cons_cons (s t : ℕ) (l : List ℕ) : coup (s :: t :: l) = coup (t :: s :: l) := by
  funext J
  simp only [coup]
  by_cases hs : s = 1 <;> by_cases ht : t = 1 <;> simp only [hs, ht, if_true, if_false]
  · exact step1_step3 _ J
  · exact (step1_step3 _ J).symm

/-- **The coupling count is symmetric in the spins.** -/
theorem coup_perm {l l' : List ℕ} (h : l.Perm l') : coup l = coup l' := by
  induction h with
  | nil => rfl
  | cons s _ ih => funext J; simp only [coup, ih]
  | swap s t l => exact coup_cons_cons t s l
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem pattern_succ_one (A r : ℕ) (hr : r ≤ A) :
    (1 :: pattern A r).Perm (pattern (A + 1) (r + 1)) := by
  unfold pattern
  rw [show A + 1 - (r + 1) = A - r by omega, List.replicate_succ]
  rfl

theorem pattern_succ_three (A r : ℕ) (hr : r ≤ A) :
    (3 :: pattern A r).Perm (pattern (A + 1) r) := by
  unfold pattern
  rw [show A + 1 - r = (A - r) + 1 by omega, List.replicate_succ]
  exact List.perm_middle.symm

/-! ## The branching recursion over a commutative ring -/

variable {R : Type*} [CommRing R]

/-- Tensoring with spin 1/2 on `R`-valued multiplicity vectors. -/
def step1R (f : ℕ → R) (J : ℕ) : R := (if 1 ≤ J then f (J - 1) else 0) + f (J + 1)

/-- Tensoring with spin 3/2 on `R`-valued multiplicity vectors. -/
def step3R (f : ℕ → R) (J : ℕ) : R := step1R (step1R (step1R f)) J - 2 * step1R f J

/-- **Cited hypothesis: two-row branching, one nucleon at a time.** `χ a J` is the character, at
`x₁ ⋯ x_a` (to the power `k`), of the two-row block of twice-spin `J` of `H_{3a}(q)`; `t a` and `p a`
are the p21 and p3 traces of the next nucleon. See the module docstring for the citation. -/
structure TwoRowNucleonBranching (χ : ℕ → ℕ → R) (t p : ℕ → R) : Prop where
  zero : ∀ J, χ 0 J = if J = 0 then 1 else 0
  succ : ∀ a J, χ (a + 1) J = t a * step1R (χ a) J + p a * step3R (χ a) J

theorem step1R_cast (g : ℕ → ℤ) (J : ℕ) :
    step1R (fun J => (g J : R)) J = (step1 g J : R) := by
  unfold step1R step1; split_ifs <;> push_cast <;> ring

theorem step3R_cast (g : ℕ → ℤ) (J : ℕ) :
    step3R (fun J => (g J : R)) J = (step3 g J : R) := by
  have h1 : ∀ J, step1R (fun J => (g J : R)) J = ((step1 g J : ℤ) : R) := step1R_cast g
  have e1 : step1R (fun J => (g J : R)) = fun J => ((step1 g J : ℤ) : R) := funext h1
  have e2 : step1R (step1R (fun J => (g J : R))) = fun J => ((step1 (step1 g) J : ℤ) : R) := by
    rw [e1]; exact funext (step1R_cast _)
  unfold step3R step3
  rw [e2, step1R_cast, e1]; push_cast; ring

theorem step1R_sum {ι : Type*} (s : Finset ι) (F : ι → ℕ → R) (J : ℕ) :
    step1R (fun J => ∑ i ∈ s, F i J) J = ∑ i ∈ s, step1R (F i) J := by
  unfold step1R; split_ifs <;> simp [Finset.sum_add_distrib]

theorem step1R_smul (c : R) (F : ℕ → R) (J : ℕ) :
    step1R (fun J => F J * c) J = step1R F J * c := by
  unfold step1R; split_ifs <;> ring

theorem step3R_sum {ι : Type*} (s : Finset ι) (F : ι → ℕ → R) (J : ℕ) :
    step3R (fun J => ∑ i ∈ s, F i J) J = ∑ i ∈ s, step3R (F i) J := by
  have e1 : step1R (fun J => ∑ i ∈ s, F i J) = fun J => ∑ i ∈ s, step1R (F i) J :=
    funext (step1R_sum s F)
  have e2 : step1R (step1R (fun J => ∑ i ∈ s, F i J))
      = fun J => ∑ i ∈ s, step1R (step1R (F i)) J := by
    rw [e1]; exact funext (step1R_sum s _)
  unfold step3R
  rw [e2, step1R_sum, e1, Finset.mul_sum, ← Finset.sum_sub_distrib]

theorem step3R_smul (c : R) (F : ℕ → R) (J : ℕ) :
    step3R (fun J => F J * c) J = step3R F J * c := by
  have e1 : step1R (fun J => F J * c) = fun J => step1R F J * c := funext (step1R_smul c F)
  have e2 : step1R (step1R (fun J => F J * c)) = fun J => step1R (step1R F) J * c := by
    rw [e1]; exact funext (step1R_smul c _)
  unfold step3R
  rw [e2, step1R_smul, e1]; ring

/-- The recursion has a solution for every choice of nucleon traces, so the hypothesis is not
vacuous; its content is that the Specht-module character is this solution. -/
def branchChar (t p : ℕ → R) : ℕ → ℕ → R
  | 0 => fun J => if J = 0 then 1 else 0
  | (a + 1) => fun J => t a * step1R (branchChar t p a) J + p a * step3R (branchChar t p a) J

theorem twoRowNucleonBranching_branchChar (t p : ℕ → R) :
    TwoRowNucleonBranching (branchChar t p) t p :=
  ⟨fun _ => rfl, fun _ _ => rfl⟩

/-- Number of p21 nucleons in a type pattern (`true` = p21). -/
def nOnes {A : ℕ} (c : Fin A → Bool) : ℕ := ∑ a, if c a then 1 else 0

/-- Weight of a type pattern: `t a` for a p21 nucleon, `p a` for a p3 nucleon. -/
def patWeight {A : ℕ} (t p : ℕ → R) (c : Fin A → Bool) : R :=
  ∏ a, if c a then t a else p a

theorem nOnes_le {A : ℕ} (c : Fin A → Bool) : nOnes c ≤ A := by
  unfold nOnes
  calc ∑ a, (if c a then 1 else 0) ≤ ∑ _a : Fin A, 1 :=
        Finset.sum_le_sum (fun a _ => by split_ifs <;> omega)
    _ = A := by simp

/-- **The branching recursion produces the coupling-count sum over type patterns.** -/
theorem branching_eq_blockSum {χ : ℕ → ℕ → R} {t p : ℕ → R}
    (hB : TwoRowNucleonBranching χ t p) (A J : ℕ) :
    χ A J = ∑ c : Fin A → Bool, (coup (pattern A (nOnes c)) J : R) * patWeight t p c := by
  induction A generalizing J with
  | zero =>
    rw [hB.zero]
    simp [nOnes, patWeight, pattern, coup]
  | succ A ih =>
    have hχ : χ A = fun J => ∑ c : Fin A → Bool,
        (coup (pattern A (nOnes c)) J : R) * patWeight t p c := funext ih
    rw [hB.succ, hχ, step1R_sum, step3R_sum]
    -- right-hand side: split the last nucleon
    rw [← (Fin.snocEquiv (fun _ => Bool)).sum_comp, Fintype.sum_prod_type]
    simp only [Fintype.univ_bool, Finset.sum_insert (by decide : true ∉ ({false} : Finset Bool)),
      Finset.sum_singleton]
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun c _ => ?_)
    have hn1 : nOnes ((Fin.snocEquiv fun _ => Bool) (true, c)) = nOnes c + 1 := by
      unfold nOnes; rw [Fin.sum_univ_castSucc]; simp only [Fin.snocEquiv, Equiv.coe_fn_mk,
        Fin.snoc_castSucc, Fin.snoc_last, if_true]
    have hn0 : nOnes ((Fin.snocEquiv fun _ => Bool) (false, c)) = nOnes c := by
      unfold nOnes; rw [Fin.sum_univ_castSucc]; simp only [Fin.snocEquiv, Equiv.coe_fn_mk,
        Fin.snoc_castSucc, Fin.snoc_last, Bool.false_eq_true, if_false, add_zero]
    have hw1 : patWeight t p ((Fin.snocEquiv fun _ => Bool) (true, c)) = patWeight t p c * t A := by
      simp [patWeight, Fin.snocEquiv, Fin.prod_univ_castSucc]
    have hw0 : patWeight t p ((Fin.snocEquiv fun _ => Bool) (false, c)) = patWeight t p c * p A := by
      simp [patWeight, Fin.snocEquiv, Fin.prod_univ_castSucc]
    rw [hn1, hn0, hw1, hw0]
    have hle := nOnes_le c
    rw [← coup_perm (pattern_succ_one A _ hle), ← coup_perm (pattern_succ_three A _ hle)]
    simp only [coup, if_true, show (3 : ℕ) ≠ 1 by decide, if_false]
    rw [step1R_smul, step3R_smul, step1R_cast, step3R_cast]
    ring

/-- **The block's formula.** Under the cited two-row branching, the twice-spin-`J` character after
`A` nucleons is the block trace, summed over the set `S` of p21 nucleons with the coupling count of
`|S|` spins `1/2` and `A − |S|` spins `3/2`. -/
theorem branching_eq_blockTrace {χ : ℕ → ℕ → R} {t p : ℕ → R}
    (hB : TwoRowNucleonBranching χ t p) (A J : ℕ) :
    χ A J = ∑ S : Finset (Fin A), (coup (pattern A S.card) J : R) *
      (∏ a ∈ S, t a) * ∏ a ∈ Sᶜ, p a := by
  rw [branching_eq_blockSum hB]
  symm
  refine Fintype.sum_bijective (fun S : Finset (Fin A) => fun a => decide (a ∈ S)) ?_ _ _ ?_
  · refine ⟨fun S S' h => ?_, fun c => ⟨Finset.univ.filter (fun a => c a = true), ?_⟩⟩
    · ext a; simpa using congrFun h a
    · funext a; simp
  · intro S
    have hn : nOnes (fun a => decide (a ∈ S)) = S.card := by
      unfold nOnes; simp
    have hw : patWeight t p (fun a => decide (a ∈ S)) = (∏ a ∈ S, t a) * ∏ a ∈ Sᶜ, p a := by
      unfold patWeight
      simp only [decide_eq_true_eq]
      rw [Finset.prod_ite]
      congr 1 <;> congr 1 <;> ext a <;> simp
    rw [hn, hw, mul_assoc]

/-! ## The branching rule for weight-space characters

In the two-strand-state model every nucleon element acts on the `2³` states of its three strands,
preserving the weight (number of up states minus down states). Write `W m` for the trace of the
nucleus element on the weight-`m` states. The two-row character of twice-spin `J` is
`χ J = W J − W (J + 2)`. Adding a nucleon whose weight traces are `p` on weights `±3` and
`p + t` on weights `±1` changes `W` to
`W' m = p · (W (m − 3) + W (m + 3)) + (p + t) · (W (m − 1) + W (m + 1))`.
Below, this gives exactly the Clebsch–Gordan recursion of `TwoRowNucleonBranching`, provided `W`
is symmetric under `m ↦ −m`. -/

/-- The two-row character of twice-spin `J` from the weight traces. -/
def wChar (W : ℤ → R) (J : ℕ) : R := W J - W (J + 2)

/-- Adding one nucleon with weight traces `p` (weights `±3`) and `p + t` (weights `±1`). -/
def wStep (t p : R) (W : ℤ → R) (m : ℤ) : R :=
  p * (W (m - 3) + W (m + 3)) + (p + t) * (W (m - 1) + W (m + 1))

theorem wStep_symm {t p : R} {W : ℤ → R} (hW : ∀ m, W (-m) = W m) (m : ℤ) :
    wStep t p W (-m) = wStep t p W m := by
  unfold wStep
  rw [show -m - 3 = -(m + 3) by ring, show -m + 3 = -(m - 3) by ring,
    show -m - 1 = -(m + 1) by ring, show -m + 1 = -(m - 1) by ring, hW, hW, hW, hW]
  ring

section Symm
variable {W : ℤ → R} (hW : ∀ m, W (-m) = W m)
include hW

theorem step1R_wChar (J : ℕ) :
    step1R (wChar W) J = W ((J : ℤ) - 1) - W ((J : ℤ) + 3) := by
  unfold step1R wChar
  rcases Nat.eq_zero_or_pos J with rfl | hJ
  · norm_num
    rw [hW]
  · obtain ⟨j, rfl⟩ : ∃ j, J = j + 1 := ⟨J - 1, by omega⟩
    simp only [le_add_iff_nonneg_left, zero_le, if_true, Nat.add_sub_cancel]
    push_cast; ring_nf

theorem step1R_step1R_wChar (J : ℕ) :
    step1R (step1R (wChar W)) J =
      W ((J : ℤ) - 2) - W ((J : ℤ) + 2) + W J - W ((J : ℤ) + 4) := by
  have e : step1R (wChar W) = fun J : ℕ => W ((J : ℤ) - 1) - W ((J : ℤ) + 3) :=
    funext (step1R_wChar hW)
  rw [e]; unfold step1R
  rcases Nat.eq_zero_or_pos J with rfl | hJ
  · norm_num
    rw [hW]; ring
  · obtain ⟨j, rfl⟩ : ∃ j, J = j + 1 := ⟨J - 1, by omega⟩
    simp only [le_add_iff_nonneg_left, zero_le, if_true, Nat.add_sub_cancel]
    push_cast; ring_nf

theorem step3R_wChar (J : ℕ) :
    step3R (wChar W) J = W ((J : ℤ) - 3) - W ((J : ℤ) + 5) := by
  have e : step1R (step1R (wChar W)) = fun J : ℕ =>
      W ((J : ℤ) - 2) - W ((J : ℤ) + 2) + W J - W ((J : ℤ) + 4) :=
    funext (step1R_step1R_wChar hW)
  unfold step3R
  rw [e, step1R_wChar hW]; unfold step1R
  rcases Nat.eq_zero_or_pos J with rfl | hJ
  · norm_num
    rw [hW 3, hW 1]; ring
  · obtain ⟨j, rfl⟩ : ∃ j, J = j + 1 := ⟨J - 1, by omega⟩
    simp only [le_add_iff_nonneg_left, zero_le, if_true, Nat.add_sub_cancel]
    push_cast; ring_nf

/-- **One nucleon of weight-space branching is one Clebsch–Gordan step.** -/
theorem wChar_wStep (t p : R) (J : ℕ) :
    wChar (wStep t p W) J = t * step1R (wChar W) J + p * step3R (wChar W) J := by
  rw [step1R_wChar hW, step3R_wChar hW]
  unfold wChar wStep; ring_nf

end Symm

/-! ## The two-strand-state model of a nucleus

A nucleon's three strands carry `2³` states `x : Fin 3 → Bool`; a nucleon element is a kernel
`K x y` on them. A nucleus of `A` nucleons acts on `Fin A → (Fin 3 → Bool)` by the tensor-product
kernel. The weight of a state is the number of up strands minus the number of down strands. -/

/-- The states of one nucleon's three strands. -/
abbrev NState := Fin 3 → Bool

/-- Weight of a nucleon state. -/
def wt3 (x : NState) : ℤ := ∑ i, if x i then 1 else -1

theorem wt3_mem (x : NState) : wt3 x ∈ ({-3, -1, 1, 3} : Finset ℤ) := by
  revert x; unfold wt3; decide

/-- Trace of a nucleon kernel on the weight-`d` states. -/
def nucTrace (K : NState → NState → R) (d : ℤ) : R :=
  ∑ x, if wt3 x = d then K x x else 0

/-- The tensor-product kernel of a nucleus. -/
def tensK {A : ℕ} (K : Fin A → NState → NState → R) (s s' : Fin A → NState) : R :=
  ∏ a, K a (s a) (s' a)

/-- Kernel product. -/
def kprod {ι : Type*} [Fintype ι] (K L : ι → ι → R) (s s' : ι) : R := ∑ y, K s y * L y s'

/-- The tensor-product kernel is multiplicative: `(⊗ K_a)(⊗ L_a) = ⊗ (K_a L_a)`. So the kernel of
`x^k` for a nucleus element `x = x₁ ⊗ ⋯ ⊗ x_A` is the tensor product of the `x_a^k`. -/
theorem kprod_tensK {A : ℕ} (K L : Fin A → NState → NState → R) (s s' : Fin A → NState) :
    kprod (tensK K) (tensK L) s s' = tensK (fun a => kprod (K a) (L a)) s s' := by
  unfold kprod tensK
  rw [Fintype.prod_sum]
  refine Finset.sum_congr rfl (fun y _ => ?_)
  rw [← Finset.prod_mul_distrib]

/-- Weight of a nucleus state. -/
def wtA {A : ℕ} (s : Fin A → NState) : ℤ := ∑ a, wt3 (s a)

/-- Trace of a nucleus kernel on the weight-`m` states. -/
def wTrace {A : ℕ} (K : Fin A → NState → NState → R) (m : ℤ) : R :=
  ∑ s, if wtA s = m then tensK K s s else 0

theorem wTrace_zero (K : Fin 0 → NState → NState → R) (m : ℤ) :
    wTrace K m = if m = 0 then 1 else 0 := by
  unfold wTrace wtA tensK
  simp only [Finset.univ_eq_empty, Finset.sum_empty, Finset.prod_empty]
  rw [Fintype.sum_unique]; simp [eq_comm]

/-- Adding the last nucleon convolves the weight traces with its own. -/
theorem wTrace_succ {A : ℕ} (K : Fin (A + 1) → NState → NState → R) (m : ℤ) :
    wTrace K m = ∑ d ∈ ({-3, -1, 1, 3} : Finset ℤ),
      nucTrace (K (Fin.last A)) d * wTrace (fun a => K a.castSucc) (m - d) := by
  unfold wTrace
  rw [← (Fin.snocEquiv (fun _ => NState)).sum_comp, Fintype.sum_prod_type]
  have hfib : ∀ x : NState, (∑ s : Fin A → NState,
      if wtA ((Fin.snocEquiv fun _ => NState) (x, s)) = m
        then tensK K ((Fin.snocEquiv fun _ => NState) (x, s))
          ((Fin.snocEquiv fun _ => NState) (x, s)) else 0)
      = K (Fin.last A) x x * ∑ s : Fin A → NState,
          if wtA s = m - wt3 x then tensK (fun a => K a.castSucc) s s else 0 := by
    intro x
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun s _ => ?_)
    have hw : wtA ((Fin.snocEquiv fun _ => NState) (x, s)) = wtA s + wt3 x := by
      simp [wtA, Fin.snocEquiv, Fin.sum_univ_castSucc]
    have ht : tensK K ((Fin.snocEquiv fun _ => NState) (x, s)) ((Fin.snocEquiv fun _ => NState) (x, s))
        = tensK (fun a => K a.castSucc) s s * K (Fin.last A) x x := by
      simp [tensK, Fin.snocEquiv, Fin.prod_univ_castSucc]
    rw [hw, ht]
    by_cases h : wtA s = m - wt3 x
    · rw [if_pos (by omega), if_pos h]; ring
    · rw [if_neg (by omega), if_neg h, mul_zero]
  simp_rw [hfib]
  rw [← Finset.sum_fiberwise_of_maps_to (g := wt3) (t := ({-3, -1, 1, 3} : Finset ℤ))
    (fun x _ => wt3_mem x)]
  refine Finset.sum_congr rfl (fun d _ => ?_)
  unfold nucTrace
  rw [Finset.sum_mul, Finset.sum_filter]
  refine Finset.sum_congr rfl (fun x _ => ?_)
  by_cases h : wt3 x = d
  · rw [if_pos h, if_pos h, h]
  · rw [if_neg h, if_neg h, zero_mul]

/-- In the `wStep` form, given that the last nucleon's weight traces are symmetric. -/
theorem wTrace_succ_wStep {A : ℕ} (K : Fin (A + 1) → NState → NState → R)
    (h3 : nucTrace (K (Fin.last A)) (-3) = nucTrace (K (Fin.last A)) 3)
    (h1 : nucTrace (K (Fin.last A)) (-1) = nucTrace (K (Fin.last A)) 1) (m : ℤ) :
    wTrace K m = wStep (nucTrace (K (Fin.last A)) 1 - nucTrace (K (Fin.last A)) 3)
      (nucTrace (K (Fin.last A)) 3) (wTrace fun a => K a.castSucc) m := by
  rw [wTrace_succ, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_singleton, h3, h1]
  unfold wStep
  rw [show m - -3 = m + 3 by ring, show m - -1 = m + 1 by ring]
  ring

/-- Weight traces of a nucleus are symmetric when each nucleon's are. -/
theorem wTrace_symm {A : ℕ} (K : Fin A → NState → NState → R)
    (h3 : ∀ a, nucTrace (K a) (-3) = nucTrace (K a) 3)
    (h1 : ∀ a, nucTrace (K a) (-1) = nucTrace (K a) 1) (m : ℤ) :
    wTrace K (-m) = wTrace K m := by
  induction A generalizing m with
  | zero => rw [wTrace_zero, wTrace_zero]; simp
  | succ A ih =>
    rw [wTrace_succ_wStep K (h3 _) (h1 _), wTrace_succ_wStep K (h3 _) (h1 _)]
    exact wStep_symm (ih _ (fun a => h3 _) (fun a => h1 _)) m

/-- **The branching rule, proved in the two-strand-state model.** Let `K a` be the kernel of
nucleon `a` (on its three strands), with symmetric weight traces (true for every Hecke element:
`jimbo_weight_trace_mirror_q`). Then the two-row characters `χ_a(J) = W_a(J) − W_a(J + 2)` of the
first `a` nucleons satisfy `TwoRowNucleonBranching`, with `t_a = tr_{weight 1} − tr_{weight 3}` (the
p21 trace) and `p_a = tr_{weight 3}` (the p3 trace). -/
theorem twoRowNucleonBranching_wChar (K : ℕ → NState → NState → R)
    (h3 : ∀ a, nucTrace (K a) (-3) = nucTrace (K a) 3)
    (h1 : ∀ a, nucTrace (K a) (-1) = nucTrace (K a) 1) :
    TwoRowNucleonBranching (fun a J => wChar (wTrace fun i : Fin a => K i) J)
      (fun a => nucTrace (K a) 1 - nucTrace (K a) 3) (fun a => nucTrace (K a) 3) where
  zero J := by
    unfold wChar; rw [wTrace_zero, wTrace_zero]
    rcases Nat.eq_zero_or_pos J with rfl | hJ
    · simp
    · have h1' : ((J : ℤ) + 2) ≠ 0 := by omega
      have h2' : (J : ℤ) ≠ 0 := by omega
      rw [if_neg h1', if_neg h2', if_neg (by omega)]; ring
  succ a J := by
    have hsucc : (wTrace fun i : Fin (a + 1) => K i) = wStep (nucTrace (K a) 1 - nucTrace (K a) 3)
        (nucTrace (K a) 3) (wTrace fun i : Fin a => K i) := by
      funext m
      have := wTrace_succ_wStep (fun i : Fin (a + 1) => K i) (h3 a) (h1 a) m
      simpa using this
    rw [hsucc]
    exact wChar_wStep (wTrace_symm _ (fun i => h3 i) (fun i => h1 i)) _ _ J

/-- **The block trace in the two-strand-state model.** The two-row character of twice-spin `J` of
the nucleus `K 0 ⊗ ⋯ ⊗ K (A − 1)` is the block formula, with the p21 and p3 traces of each nucleon
and the Clebsch–Gordan count `coup`. No hypothesis beyond the weight symmetry of each nucleon. -/
theorem wChar_eq_blockTrace (K : ℕ → NState → NState → R)
    (h3 : ∀ a, nucTrace (K a) (-3) = nucTrace (K a) 3)
    (h1 : ∀ a, nucTrace (K a) (-1) = nucTrace (K a) 1) (A J : ℕ) :
    wChar (wTrace fun i : Fin A => K i) J = ∑ S : Finset (Fin A), (coup (pattern A S.card) J : R) *
      (∏ a ∈ S, (nucTrace (K a) 1 - nucTrace (K a) 3)) * ∏ a ∈ Sᶜ, nucTrace (K a) 3 :=
  branching_eq_blockTrace (twoRowNucleonBranching_wChar K h3 h1) A J

end QOU.Nuclear.NucleonSpectralVariety
