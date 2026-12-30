/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import CompactQuantumMetrics.OqSU2PBW
import Mathlib.Tactic
import Mathlib.Algebra.Algebra.Operations
import CompactQuantumMetrics.OqSU2ModularNakayama

/-!
# The quantum Hopf fibration `O_q(SU(2)) → S²_q` is strongly `ℤ`-graded

Owner, 2026-12-07: *"Does podles sphere help?"*, *"Lean prove connection. Apply"*. Audit:
`docs/audits/2026-12-07-podles-bring-galois-connection.md` §3.

The right `U(1)` coaction on `O_q(SU(2))` is the `ℤ`-grading in which `α, γ` have weight `+1`
and `β, δ` weight `−1` (`wt`). The degree-0 part is the standard Podleś sphere `S²_q`.
By Ulbrich's theorem (cited: K.-H. Ulbrich, *Vollgraduierte Algebren*, Abh. Math. Sem. Hamburg
51 (1981) 136; S. Montgomery, *Hopf Algebras and Their Actions on Rings*, CBMS 82, Thm 8.1.7), a
`G`-graded algebra is a `k[G]`-Hopf–Galois extension of its degree-0 part **iff** it is strongly
graded, `A_g A_h = A_{g+h}`. For `G = ℤ`, `k[ℤ] = O(U(1))`. This file proves the strong grading.

## Results

* `strongly_graded_of_one_le` (any additive group `G`, any `R`-algebra `A`): if a family of
  submodules `F : G → Submodule R A` satisfies `F g * F h ≤ F (g + h)` and `1 ≤ F (−g) * F g`
  for every `g`, then `F g * F h = F (g + h)`.
* `one_le_of_unit_step` (`G = ℤ`): the hypothesis for all `n` follows from `n = ±1`.
* `wtSpan_mul_le`: the weight spans of `O_q(SU(2))` multiply as a grading.
* `translation_plus`, `translation_minus`: the explicit translation elements
  `1 = α δ − q γ β ∈ F₁ F₋₁` and `1 = δ α − q⁻¹ β γ ∈ F₋₁ F₁`, from the two quantum
  determinant relations and `β γ = γ β`.
* `oqSU2_strongly_graded`: `F m * F n = F (m + n)` for all `m n : ℤ`, at every unit `q` over
  every commutative ring.
* `cayley_obstruction_in_podles`: `β γ` has weight 0, so the stage-2 obstruction of
  `FormalProjectiveCayleyTower` (`circle_relation`, `cayley_commutator`) lies in the Podleś
  sphere.

Scope: the Hopf–Galois statement itself is Ulbrich's theorem, cited, not re-proved; what is
formalised is its hypothesis. The weight spans are not shown to be independent (the relations are
homogeneous, standard); independence is not used. Ring arithmetic only; no measured value.
-/

namespace QOU.QuantumGroup.PodlesStrongGrading

open scoped Pointwise

section Abstract

variable {R A : Type*} [CommSemiring R] [Semiring A] [Algebra R A]

/-- A family of submodules with `1 ≤ F (−g) F g` for every `g` is strongly graded. -/
theorem strongly_graded_of_one_le {G : Type*} [AddGroup G] (F : G → Submodule R A)
    (hmul : ∀ g h, F g * F h ≤ F (g + h)) (hone : ∀ g, 1 ≤ F (-g) * F g) (g h : G) :
    F g * F h = F (g + h) := by
  refine le_antisymm (hmul g h) ?_
  calc F (g + h) = F (g + h) * 1 := (mul_one _).symm
    _ ≤ F (g + h) * (F (-h) * F h) := mul_le_mul' le_rfl (hone h)
    _ = F (g + h) * F (-h) * F h := (mul_assoc _ _ _).symm
    _ ≤ F (g + h + -h) * F h := mul_le_mul' (hmul _ _) le_rfl
    _ = F g * F h := by rw [add_neg_cancel_right]

/-- For `ℤ`, the translation condition at `±1` gives it at every `n`. -/
theorem one_le_of_unit_step (F : ℤ → Submodule R A) (hmul : ∀ m n, F m * F n ≤ F (m + n))
    (hp : 1 ≤ F 1 * F (-1)) (hm : 1 ≤ F (-1) * F 1) : ∀ n : ℤ, 1 ≤ F (-n) * F n := by
  -- the two one-sided chains, by induction on `k : ℕ`
  have up : ∀ k : ℕ, 1 ≤ F (-(k : ℤ)) * F k := by
    intro k
    induction k with
    | zero =>
      calc (1 : Submodule R A) = 1 * 1 := (mul_one 1).symm
        _ ≤ (F (-1) * F 1) * (F (-1) * F 1) := mul_le_mul' hm hm
        _ ≤ F 0 * F 0 := by
          refine mul_le_mul' ?_ ?_ <;> exact (hmul _ _).trans (by norm_num)
        _ = F (-((0 : ℕ) : ℤ)) * F ((0 : ℕ) : ℤ) := by norm_num
    | succ k ih =>
      calc (1 : Submodule R A) ≤ F (-1) * F 1 := hm
        _ = F (-1) * 1 * F 1 := by rw [mul_one]
        _ ≤ F (-1) * (F (-(k : ℤ)) * F k) * F 1 := mul_le_mul' (mul_le_mul' le_rfl ih) le_rfl
        _ = (F (-1) * F (-(k : ℤ))) * (F k * F 1) := by simp only [mul_assoc]
        _ ≤ F (-1 + -(k : ℤ)) * F ((k : ℤ) + 1) := mul_le_mul' (hmul _ _) (hmul _ _)
        _ = F (-((k + 1 : ℕ) : ℤ)) * F ((k + 1 : ℕ) : ℤ) := by push_cast; ring_nf
  have down : ∀ k : ℕ, 1 ≤ F (k : ℤ) * F (-(k : ℤ)) := by
    intro k
    induction k with
    | zero => simpa using up 0
    | succ k ih =>
      calc (1 : Submodule R A) ≤ F 1 * F (-1) := hp
        _ = F 1 * 1 * F (-1) := by rw [mul_one]
        _ ≤ F 1 * (F (k : ℤ) * F (-(k : ℤ))) * F (-1) :=
          mul_le_mul' (mul_le_mul' le_rfl ih) le_rfl
        _ = (F 1 * F (k : ℤ)) * (F (-(k : ℤ)) * F (-1)) := by simp only [mul_assoc]
        _ ≤ F (1 + (k : ℤ)) * F (-(k : ℤ) + -1) := mul_le_mul' (hmul _ _) (hmul _ _)
        _ = F ((k + 1 : ℕ) : ℤ) * F (-((k + 1 : ℕ) : ℤ)) := by push_cast; ring_nf
  intro n
  obtain ⟨k, rfl | rfl⟩ := Int.eq_nat_or_neg n
  · exact up k
  · simpa using down k

end Abstract

section OqSU2

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `U(1)` weights of the generators `α, β, γ, δ`: the right action of `diag(t, t⁻¹)`. -/
def wt : Fin 4 → ℤ := ![1, -1, 1, -1]

/-- Weight of a word in the generators. -/
def wordWt (l : List (Fin 4)) : ℤ := (l.map wt).sum

/-- The monomial of a word. -/
noncomputable def mono (l : List (Fin 4)) : OqSU2 R q := (l.map (gen q)).prod

/-- The weight-`n` span: `R`-span of the monomials of weight `n`. -/
noncomputable def F (n : ℤ) : Submodule R (OqSU2 R q) :=
  Submodule.span R {x | ∃ l, wordWt l = n ∧ mono q l = x}

/-- The weight spans multiply as a grading. -/
theorem wtSpan_mul_le (m n : ℤ) : F (R := R) q m * F q n ≤ F q (m + n) := by
  rw [F, F, Submodule.span_mul_span]
  apply Submodule.span_mono
  rintro _ ⟨x, ⟨l, hl, rfl⟩, y, ⟨l', hl', rfl⟩, rfl⟩
  exact ⟨l ++ l', by rw [← hl, ← hl']; simp [wordWt], by simp [mono]⟩

theorem gen_mem (i : Fin 4) : gen (R := R) q i ∈ F q (wt i) :=
  Submodule.subset_span ⟨[i], by simp [wordWt], by simp [mono]⟩

theorem alpha_mem : α (R := R) q ∈ F q 1 := gen_mem q 0
theorem beta_mem : β (R := R) q ∈ F q (-1) := gen_mem q 1
theorem gamma_mem : γ (R := R) q ∈ F q 1 := gen_mem q 2
theorem delta_mem : δ (R := R) q ∈ F q (-1) := gen_mem q 3

/-- Translation element of weight `+1`: `1 = α δ − q γ β`. -/
theorem translation_plus : α (R := R) q * δ q - (q : R) • (γ q * β q) = 1 := by
  rw [← rel_bg]; exact rel_det_left q

/-- Translation element of weight `−1`: `1 = δ α − q⁻¹ β γ`. -/
theorem translation_minus :
    δ (R := R) q * α q - (((q⁻¹ : Rˣ) : R)) • (β q * γ q) = 1 := rel_det_right q

theorem one_le_plus : 1 ≤ F (R := R) q 1 * F q (-1) := by
  rw [Submodule.one_le, ← translation_plus]
  exact Submodule.sub_mem _ (Submodule.mul_mem_mul (alpha_mem q) (delta_mem q))
    (Submodule.smul_mem _ _ (Submodule.mul_mem_mul (gamma_mem q) (beta_mem q)))

theorem one_le_minus : 1 ≤ F (R := R) q (-1) * F q 1 := by
  rw [Submodule.one_le, ← translation_minus]
  exact Submodule.sub_mem _ (Submodule.mul_mem_mul (delta_mem q) (alpha_mem q))
    (Submodule.smul_mem _ _ (Submodule.mul_mem_mul (beta_mem q) (gamma_mem q)))

/-- **`O_q(SU(2))` is strongly `ℤ`-graded** over the Podleś sphere `F 0`, at every unit `q`. -/
theorem oqSU2_strongly_graded (m n : ℤ) : F (R := R) q m * F q n = F q (m + n) :=
  strongly_graded_of_one_le (F q) (wtSpan_mul_le q)
    (one_le_of_unit_step (F q) (wtSpan_mul_le q) (one_le_plus q) (one_le_minus q)) m n

/-- `β γ` has weight 0: the stage-2 Cayley obstruction is a function on the Podleś sphere. -/
theorem cayley_obstruction_in_podles : β (R := R) q * γ q ∈ F q 0 := by
  have := Submodule.mul_mem_mul (beta_mem (R := R) q) (gamma_mem q)
  simpa using wtSpan_mul_le q (-1) 1 this

/-! ### The weight-zero part is generated by `αβ`, `βγ`, `γδ` -/

/-- Weight of a basis monomial. -/
def pwt (i : MonoIdx) : ℤ := i.1 - i.2.1 + i.2.2

theorem monoRep_gen_supported (i : Fin 4) (j : MonoIdx) :
    monoRep (R := R) q (gen q i) (Finsupp.single j 1) ∈
      Finsupp.supported R R {k : MonoIdx | pwt k = wt i + pwt j} := by
  obtain ⟨a, b, c⟩ := j
  have key : ∀ (r : R) (k : MonoIdx), pwt k = wt i + pwt (a, b, c) →
      r • (Finsupp.single k 1 : MonoMod R) ∈
        Finsupp.supported R R {k : MonoIdx | pwt k = wt i + pwt (a, b, c)} := fun r k hk =>
    Submodule.smul_mem _ _ (Finsupp.single_mem_supported R _ hk)
  have key1 : ∀ k : MonoIdx, pwt k = wt i + pwt (a, b, c) →
      (Finsupp.single k 1 : MonoMod R) ∈
        Finsupp.supported R R {k : MonoIdx | pwt k = wt i + pwt (a, b, c)} := fun k hk =>
    Finsupp.single_mem_supported R _ hk
  fin_cases i
  · change monoRep q (α q) (eb R a b c) ∈ _
    rw [monoRep_alpha, mA_e]
    split_ifs
    · exact key1 _ (by simp [pwt, wt]; ring)
    · exact Submodule.add_mem _ (key1 _ (by simp [pwt, wt]; ring))
        (key _ _ (by simp [pwt, wt]; ring))
  · change monoRep q (β q) (eb R a b c) ∈ _
    rw [monoRep_beta, mB_e]
    exact key _ _ (by simp [pwt, wt]; ring)
  · change monoRep q (γ q) (eb R a b c) ∈ _
    rw [monoRep_gamma, mG_e]
    exact key _ _ (by simp [pwt, wt]; ring)
  · change monoRep q (δ q) (eb R a b c) ∈ _
    rw [monoRep_delta, mD_e]
    split_ifs
    · exact key1 _ (by simp [pwt, wt]; ring)
    · exact Submodule.add_mem _ (key1 _ (by simp [pwt, wt]; ring))
        (key _ _ (by simp [pwt, wt]; ring))

theorem monoRep_gen_maps (i : Fin 4) (n : ℤ) {w : MonoMod R}
    (hw : w ∈ Finsupp.supported R R {k : MonoIdx | pwt k = n}) :
    monoRep q (gen q i) w ∈ Finsupp.supported R R {k : MonoIdx | pwt k = wt i + n} := by
  rw [Finsupp.supported_eq_span_single] at hw
  induction hw using Submodule.span_induction with
  | mem y hy => obtain ⟨j, hj, rfl⟩ := hy; subst hj; exact monoRep_gen_supported q i j
  | zero => simp
  | add y z _ _ hy hz => rw [map_add]; exact Submodule.add_mem _ hy hz
  | smul r y _ hy => rw [map_smul]; exact Submodule.smul_mem _ _ hy

theorem monoRep_mono_supported (l : List (Fin 4)) :
    monoRep (R := R) q (mono q l) (eb R 0 0 0) ∈
      Finsupp.supported R R {k : MonoIdx | pwt k = wordWt l} := by
  induction l with
  | nil => simpa [mono, wordWt] using Finsupp.single_mem_supported R (1 : R) (by simp [pwt])
  | cons i l ih =>
    have hm : mono (R := R) q (i :: l) = gen q i * mono q l := by simp [mono]
    have hw : wordWt (i :: l) = wt i + wordWt l := by simp [wordWt]
    rw [hm, map_mul, hw]
    exact monoRep_gen_maps q i _ ih

/-- An element of weight `0` is a combination of basis monomials of weight `0`. -/
theorem weightZero_le_span :
    F (R := R) q 0 ≤ Submodule.span R (pbwMono q '' {k : MonoIdx | pwt k = 0}) := by
  refine Submodule.span_le.mpr ?_
  rintro _ ⟨l, hl, rfl⟩
  have h := monoRep_mono_supported (R := R) q l
  rw [hl, ← pbwEquiv_apply, Finsupp.supported_eq_span_single] at h
  have h2 := Submodule.mem_map_of_mem (f := (pbwEquiv (R := R) q).symm.toLinearMap) h
  rw [Submodule.map_span, ← Set.image_comp] at h2
  have hc : (⇑(pbwEquiv (R := R) q).symm.toLinearMap ∘ fun k : MonoIdx => Finsupp.single k (1 : R)) =
      pbwMono q := by
    funext k
    simp [pbwEquiv]
  rw [hc] at h2
  simpa using h2

theorem alpha_beta_pow_mem {S : Subalgebra R (OqSU2 R q)} (h : α q * β q ∈ S) (n : ℕ) :
    α q ^ n * β q ^ n ∈ S := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e : α (R := R) q ^ (n + 1) * β q ^ (n + 1) =
        ((q : R) ^ n) • ((α q ^ n * β q ^ n) * (α q * β q)) := by
      rw [pow_succ, pow_succ, mul_assoc, ← mul_assoc (α q) (β q ^ n),
        skew_pow_right (rel_ab q) n]
      simp only [smul_mul_assoc, mul_smul_comm, mul_assoc]
    rw [e]; exact S.smul_mem (S.mul_mem ih h) _

theorem delta_gamma_pow_mem {S : Subalgebra R (OqSU2 R q)} (h : γ q * δ q ∈ S) (n : ℕ) :
    δ q ^ n * γ q ^ n ∈ S := by
  have hs : δ (R := R) q * γ q = ((q⁻¹ : Rˣ) : R) • (γ q * δ q) := by
    rw [rel_gd, smul_smul, Units.inv_mul, one_smul]
  induction n with
  | zero => simp
  | succ n ih =>
    have e : δ (R := R) q ^ (n + 1) * γ q ^ (n + 1) =
        (((q⁻¹ : Rˣ) : R) ^ n) • ((δ q ^ n * γ q ^ n) * (δ q * γ q)) := by
      rw [pow_succ, pow_succ, mul_assoc, ← mul_assoc (δ q) (γ q ^ n), skew_pow_right hs n]
      simp only [smul_mul_assoc, mul_smul_comm, mul_assoc]
    rw [e, hs]; exact S.smul_mem (S.mul_mem ih (S.smul_mem h _)) _

/-- **`αβ`, `βγ`, `γδ` generate the elements of weight `0`**, the functions on `O_q(SU(2))/T`. -/
theorem weightZero_eq_adjoin :
    F (R := R) q 0 = Subalgebra.toSubmodule (Algebra.adjoin R {α q * β q, β q * γ q, γ q * δ q}) := by
  apply le_antisymm
  · refine (weightZero_le_span q).trans ?_
    set S := Algebra.adjoin R {α (R := R) q * β q, β q * γ q, γ q * δ q}
    have h1 : α q * β q ∈ S := Algebra.subset_adjoin (by simp)
    have h2 : β q * γ q ∈ S := Algebra.subset_adjoin (by simp)
    have h3 : γ q * δ q ∈ S := Algebra.subset_adjoin (by simp)
    have hbg : ∀ n : ℕ, β (R := R) q ^ n * γ q ^ n ∈ S := fun n => by
      have hc : Commute (β (R := R) q) (γ q) := rel_bg q
      rw [← hc.mul_pow]; exact S.pow_mem h2 n
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨⟨a, b, c⟩, hk, rfl⟩
    simp only [pwt, Set.mem_setOf_eq] at hk
    obtain ⟨n, rfl | rfl⟩ := a.eq_nat_or_neg
    · obtain rfl : b = n + c := by omega
      change pbwMono q ((n : ℤ), n + c, c) ∈ S
      rw [pbwMono_nat, monoA, monoY, pow_add, mul_assoc, ← mul_assoc]
      exact S.mul_mem (alpha_beta_pow_mem q h1 n) (hbg c)
    · obtain rfl : c = n + b := by omega
      change pbwMono q (-(n : ℤ), b, n + b) ∈ S
      have hc : Commute (β (R := R) q ^ b) (γ q ^ n) := Commute.pow_pow (rel_bg q) b n
      rw [pbwMono_neg_nat, monoD, monoY, pow_add, ← mul_assoc (β q ^ b), hc.eq, mul_assoc,
        ← mul_assoc]
      exact S.mul_mem (delta_gamma_pow_mem q h3 n) (hbg b)
  · let S0 : Subalgebra R (OqSU2 R q) :=
      (F q 0).toSubalgebra (Submodule.subset_span ⟨[], by simp [wordWt], by simp [mono]⟩)
        fun x y hx hy => by simpa using wtSpan_mul_le q 0 0 (Submodule.mul_mem_mul hx hy)
    have h : Algebra.adjoin R {α q * β q, β q * γ q, γ q * δ q} ≤ S0 := by
      refine Algebra.adjoin_le ?_
      rintro x (rfl | rfl | rfl)
      · change _ ∈ F q 0; simpa using wtSpan_mul_le q 1 (-1) (Submodule.mul_mem_mul (alpha_mem q) (beta_mem q))
      · change _ ∈ F q 0; simpa using wtSpan_mul_le q (-1) 1 (Submodule.mul_mem_mul (beta_mem q) (gamma_mem q))
      · change _ ∈ F q 0; simpa using wtSpan_mul_le q 1 (-1) (Submodule.mul_mem_mul (gamma_mem q) (delta_mem q))
    exact h

end OqSU2

end QOU.QuantumGroup.PodlesStrongGrading
