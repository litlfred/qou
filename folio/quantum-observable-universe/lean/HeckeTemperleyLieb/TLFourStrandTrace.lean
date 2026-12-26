import HeckeTemperleyLieb.TLPositiveTrace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module

/-!
# The Markov trace on four strands as a sum of characters

Over every commutative ring, with loop value `δ` (here `TLFin K δ n` is the Temperley–Lieb algebra
on `n + 1` strands):

* `exists_words_two`: every element on three strands is a combination of the words
  `1, e₀, e₁, e₀e₁, e₁e₀`;
* `planeRep`: representations on `K × K` in which every generator acts as one of `planeE₀`,
  `planeE₁`; `rep₃` on three strands and `rep₄` on four, with `e₀` and `e₂` acting in the same way;
* `spaceRep`: the representation on `K × K × K` on four strands;
* `four_strand_trace`: `δ⁴ τ(x) = (δ⁴ − 3δ² + 1) ε(x) + (δ² − 1) tr (spaceRep x) + tr (rep₄ x)` for
  the Markov trace `τ` and the augmentation `ε`.
-/

namespace QOU.MathlibExt.TemperleyLiebMarkov

open QOU.MathlibExt.TemperleyLieb

variable {K : Type*} [CommRing K] {δ : K}

/-! ## Words -/

theorem exists_smul_one_zero (x : TLFin K δ 0) : ∃ a : K, x = a • 1 :=
  ⟨augmentation K δ adjFin x, by
    have h := mul_eq_aug_smul (p := (1 : TLFin K δ 0)) (fun i => i.elim0) x
    rwa [one_mul] at h⟩

theorem exists_words_one (x : TLFin K δ 1) : ∃ a b : K, x = a • 1 + b • e K δ adjFin 0 := by
  refine tau_mem_jones 0 (fun x => ∃ a b : K, x = a • 1 + b • e K δ adjFin 0) ?_ ?_ ?_ ?_ x
  · rintro _ _ ⟨a, b, rfl⟩ ⟨c, d, rfl⟩; exact ⟨a + c, b + d, by module⟩
  · rintro r _ ⟨a, b, rfl⟩; exact ⟨r * a, r * b, by module⟩
  · intro x; obtain ⟨a, rfl⟩ := exists_smul_one_zero x; exact ⟨a, 0, by simp⟩
  · intro x y
    obtain ⟨a, rfl⟩ := exists_smul_one_zero x; obtain ⟨b, rfl⟩ := exists_smul_one_zero y
    refine ⟨0, b * a, ?_⟩
    rw [map_smul, map_smul, map_one, smul_mul_assoc, one_mul, mul_smul_comm, mul_one, smul_smul, zero_smul]
    exact (zero_add _).symm

/-- The words on three strands. -/
noncomputable def word (δ : K) : Fin 5 → TLFin K δ 2 :=
  ![1, e K δ adjFin 0, e K δ adjFin 1, e K δ adjFin 0 * e K δ adjFin 1, e K δ adjFin 1 * e K δ adjFin 0]

theorem exists_words_two (x : TLFin K δ 2) : ∃ c : Fin 5 → K, x = ∑ i, c i • word δ i := by
  have h010 : e K δ (adjFin (n := 2)) 0 * e K δ adjFin 1 * e K δ adjFin 0 = e K δ adjFin 0 := e_adjacent (Or.inl rfl)
  refine tau_mem_jones 1 (fun x => ∃ c : Fin 5 → K, x = ∑ i, c i • word δ i) ?_ ?_ ?_ ?_ x
  · rintro _ _ ⟨c, rfl⟩ ⟨d, rfl⟩; exact ⟨c + d, by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]⟩
  · rintro r _ ⟨c, rfl⟩; exact ⟨r • c, by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, Finset.smul_sum]⟩
  · intro x; obtain ⟨a, b, rfl⟩ := exists_words_one x
    refine ⟨![a, b, 0, 0, 0], ?_⟩
    simp only [Fin.sum_univ_five, word, map_add, map_smul, map_one, incl_e]
    simp
  · intro x y
    obtain ⟨a, b, rfl⟩ := exists_words_one x; obtain ⟨c, d, rfl⟩ := exists_words_one y
    refine ⟨![0, b * d, a * c, b * c, a * d], ?_⟩
    simp only [Fin.sum_univ_five, word, map_add, map_smul, map_one, incl_e]
    change (a • 1 + b • e K δ (adjFin (n := 2)) 0) * e K δ adjFin 1 * (c • 1 + d • e K δ adjFin 0) = _
    simp [add_mul, mul_add, h010]
    module

/-! ## Representations -/

/-- Operators on `K × K`. -/
abbrev PlaneOp (K : Type*) [CommRing K] := Module.End K (K × K)

/-- The first generator on `K × K`. -/
def planeE₀ (δ : K) : Module.End K (K × K) where
  toFun v := (δ * v.1 + v.2, 0)
  map_add' v w := by ext <;> simp; ring
  map_smul' r v := by ext <;> simp; ring

/-- The second generator on `K × K`. -/
def planeE₁ (δ : K) : Module.End K (K × K) where
  toFun v := (0, v.1 + δ * v.2)
  map_add' v w := by ext <;> simp; ring
  map_smul' r v := by ext <;> simp; ring

theorem planeE₀_apply (v : K × K) : planeE₀ δ v = (δ * v.1 + v.2, 0) := rfl
theorem planeE₁_apply (v : K × K) : planeE₁ δ v = (0, v.1 + δ * v.2) := rfl

/-- The representation on `K × K` on three strands. -/
noncomputable def rep₃ (δ : K) : TLFin K δ 2 →ₐ[K] Module.End K (K × K) :=
  lift K δ adjFin ![planeE₀ δ, planeE₁ δ]
    (fun i => by
      fin_cases i <;> refine LinearMap.ext fun v => ?_ <;>
        simp [planeE₀_apply, planeE₁_apply, Module.algebraMap_end_apply])
    (fun i j h => by
      fin_cases i <;> fin_cases j <;> first | (exfalso; revert h; decide) | skip
      all_goals
        refine LinearMap.ext fun v => ?_
        simp [planeE₀_apply, planeE₁_apply])
    (fun i j h => by fin_cases i <;> fin_cases j <;> first | rfl | (exfalso; revert h; decide))

/-- The representation on `K × K` on four strands: `e₂` acts as `e₀`. -/
noncomputable def rep₄ (δ : K) : TLFin K δ 3 →ₐ[K] Module.End K (K × K) :=
  lift K δ adjFin ![planeE₀ δ, planeE₁ δ, planeE₀ δ]
    (fun i => by
      fin_cases i <;> refine LinearMap.ext fun v => ?_ <;>
        simp [planeE₀_apply, planeE₁_apply, Module.algebraMap_end_apply])
    (fun i j h => by
      fin_cases i <;> fin_cases j <;> first | (exfalso; revert h; decide) | skip
      all_goals
        refine LinearMap.ext fun v => ?_
        simp [planeE₀_apply, planeE₁_apply])
    (fun i j h => by fin_cases i <;> fin_cases j <;> first | rfl | (exfalso; revert h; decide))

@[simp] theorem rep₃_zero : rep₃ δ (e K δ adjFin 0) = planeE₀ δ := lift_e _ _ _ _ _ _ _ _
@[simp] theorem rep₃_one : rep₃ δ (e K δ adjFin 1) = planeE₁ δ := lift_e _ _ _ _ _ _ _ _
@[simp] theorem rep₄_zero : rep₄ δ (e K δ adjFin 0) = planeE₀ δ := lift_e _ _ _ _ _ _ _ _
@[simp] theorem rep₄_one : rep₄ δ (e K δ adjFin 1) = planeE₁ δ := lift_e _ _ _ _ _ _ _ _
@[simp] theorem rep₄_two : rep₄ δ (e K δ adjFin 2) = planeE₀ δ := lift_e _ _ _ _ _ _ _ _

/-- The generators on `K × K × K`. -/
def spaceE (δ : K) : Fin 3 → Module.End K (K × K × K) := ![
  { toFun := fun v => (δ * v.1 + v.2.1, 0, 0)
    map_add' := fun v w => by ext <;> simp; ring
    map_smul' := fun r v => by ext <;> simp; ring },
  { toFun := fun v => (0, v.1 + δ * v.2.1 + v.2.2, 0)
    map_add' := fun v w => by ext <;> simp; ring
    map_smul' := fun r v => by ext <;> simp; ring },
  { toFun := fun v => (0, 0, v.2.1 + δ * v.2.2)
    map_add' := fun v w => by ext <;> simp; ring
    map_smul' := fun r v => by ext <;> simp; ring }]

theorem spaceE_zero (v : K × K × K) : spaceE δ 0 v = (δ * v.1 + v.2.1, 0, 0) := rfl
theorem spaceE_one (v : K × K × K) : spaceE δ 1 v = (0, v.1 + δ * v.2.1 + v.2.2, 0) := rfl
theorem spaceE_two (v : K × K × K) : spaceE δ 2 v = (0, 0, v.2.1 + δ * v.2.2) := rfl

/-- The representation on `K × K × K` on four strands. -/
noncomputable def spaceRep (δ : K) : TLFin K δ 3 →ₐ[K] Module.End K (K × K × K) :=
  lift K δ adjFin (spaceE δ)
    (fun i => by
      fin_cases i <;> refine LinearMap.ext fun v => ?_ <;>
        simp [spaceE_zero, spaceE_one, spaceE_two, Module.algebraMap_end_apply])
    (fun i j h => by
      fin_cases i <;> fin_cases j <;> first | (exfalso; revert h; decide) | skip
      all_goals
        refine LinearMap.ext fun v => ?_
        simp [spaceE_zero, spaceE_one, spaceE_two])
    (fun i j h => by
      fin_cases i <;> fin_cases j <;> first | rfl | (exfalso; revert h; decide) | skip
      all_goals
        refine LinearMap.ext fun v => ?_
        simp [spaceE_zero, spaceE_two])

@[simp] theorem spaceRep_e (i : Fin 3) : spaceRep δ (e K δ adjFin i) = spaceE δ i := lift_e _ _ _ _ _ _ _ _

/-! ## Traces -/

/-- The trace of an operator on `K × K`. -/
def planeTr (f : Module.End K (K × K)) : K := (f (1, 0)).1 + (f (0, 1)).2

/-- The trace of an operator on `K × K × K`. -/
def spaceTr (f : Module.End K (K × K × K)) : K := (f (1, 0, 0)).1 + (f (0, 1, 0)).2.1 + (f (0, 0, 1)).2.2

theorem plane_apply (f : Module.End K (K × K)) (v : K × K) : f v = v.1 • f (1, 0) + v.2 • f (0, 1) := by
  rw [← map_smul, ← map_smul, ← map_add]; congr 1; ext <;> simp

theorem space_apply (f : Module.End K (K × K × K)) (v : K × K × K) :
    f v = v.1 • f (1, 0, 0) + v.2.1 • f (0, 1, 0) + v.2.2 • f (0, 0, 1) := by
  rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]; congr 1; ext <;> simp

theorem planeTr_mul_comm (f g : Module.End K (K × K)) : planeTr (f * g) = planeTr (g * f) := by
  simp only [planeTr, Module.End.mul_apply]
  rw [plane_apply f (g (1, 0)), plane_apply f (g (0, 1)), plane_apply g (f (1, 0)), plane_apply g (f (0, 1))]
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

theorem spaceTr_mul_comm (f g : Module.End K (K × K × K)) : spaceTr (f * g) = spaceTr (g * f) := by
  simp only [spaceTr, Module.End.mul_apply]
  rw [space_apply f (g (1, 0, 0)), space_apply f (g (0, 1, 0)), space_apply f (g (0, 0, 1)),
    space_apply g (f (1, 0, 0)), space_apply g (f (0, 1, 0)), space_apply g (f (0, 0, 1))]
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

section Apply

variable {M : Type*} [AddCommGroup M] [Module K M] (f g : Module.End K M) (r : K) (v : M)

theorem mul_apply_op : (f * g) v = f (g v) := rfl
theorem one_apply_op : (1 : Module.End K M) v = v := rfl
theorem add_apply_op : (f + g) v = f v + g v := rfl
theorem sub_apply_op : (f - g) v = f v - g v := rfl
theorem neg_apply_op : (-f) v = -f v := rfl
theorem smul_apply_op : (r • f) v = r • f v := rfl

variable {f g} in
theorem op_ext (h : ∀ v, f v = g v) : f = g := LinearMap.ext h

end Apply

/-- The sum of characters which is the Markov trace on four strands. -/
noncomputable def charSum (δ : K) (x : TLFin K δ 3) : K :=
  (δ ^ 4 - 3 * δ ^ 2 + 1) * augmentation K δ adjFin x + (δ ^ 2 - 1) * spaceTr (spaceRep δ x) + planeTr (rep₄ δ x)

theorem charSum_add (x y : TLFin K δ 3) : charSum δ (x + y) = charSum δ x + charSum δ y := by
  simp only [charSum, map_add, spaceTr, planeTr, LinearMap.add_apply, Prod.fst_add, Prod.snd_add]; ring

theorem charSum_smul (r : K) (x : TLFin K δ 3) : charSum δ (r • x) = r * charSum δ x := by
  simp only [charSum, map_smul, spaceTr, planeTr, LinearMap.smul_apply, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

theorem charSum_mul_comm (x y : TLFin K δ 3) : charSum δ (x * y) = charSum δ (y * x) := by
  simp only [charSum, map_mul, spaceTr_mul_comm (spaceRep δ x), planeTr_mul_comm (rep₄ δ x),
    mul_comm (augmentation K δ adjFin x)]

/-- **The Markov trace on four strands is a sum of characters.** -/
theorem four_strand_trace {ε : K} (T : MarkovTower δ ε) (hε : δ * ε = 1) (x : TLFin K δ 3) :
    δ ^ 4 * T.τ 3 x = charSum δ x := by
  have hc (y : TLFin K δ 2) (P : TLFin K δ 2 → Prop) (hadd : ∀ a b, P a → P b → P (a + b))
      (hsmul : ∀ (r : K) a, P a → P (r • a)) (hw : ∀ i, P (word δ i)) : P y := by
    obtain ⟨c, rfl⟩ := exists_words_two y
    simp only [Fin.sum_univ_five]
    exact hadd _ _ (hadd _ _ (hadd _ _ (hadd _ _ (hsmul _ _ (hw 0)) (hsmul _ _ (hw 1))) (hsmul _ _ (hw 2)))
      (hsmul _ _ (hw 3))) (hsmul _ _ (hw 4))
  -- the values of the trace on the words
  have t0 : T.τ 1 (e K δ adjFin 0) = ε := by
    have h := T.tr_markov 0 1
    rw [map_one, one_mul, T.tr_one, mul_one] at h; exact h
  have h1 (n : ℕ) : T.τ n 1 = 1 := tau_one' T n
  have w1 : T.τ 2 (e K δ adjFin 0) = ε := by
    have h := T.tr_incl 1 (e K δ adjFin 0)
    rw [incl_e, t0] at h; exact h
  have w2 : T.τ 2 (e K δ adjFin 1) = ε := by
    have h := T.tr_markov 1 1
    rw [map_one, one_mul, h1, mul_one] at h; exact h
  have w3 : T.τ 2 (e K δ adjFin 0 * e K δ adjFin 1) = ε * ε := by
    have h := T.tr_markov 1 (e K δ adjFin 0)
    rw [incl_e, t0] at h; exact h
  have w4 : T.τ 2 (e K δ adjFin 1 * e K δ adjFin 0) = ε * ε := by rw [T.tr_comm, w3]
  have he2 : (Fin.last 2 : Fin 3) = 2 := rfl
  have hi0 : incl δ 2 (e K δ adjFin 0) = e K δ adjFin 0 := incl_e _ _ _
  have hi1 : incl δ 2 (e K δ adjFin 1) = e K δ adjFin 1 := incl_e _ _ _
  have e1 : δ ^ 2 * ε = δ := by linear_combination δ * hε
  have hmark (y : TLFin K δ 2) : δ ^ 4 * T.τ 3 (incl δ 2 y * e K δ adjFin (Fin.last 2))
      = charSum δ (incl δ 2 y * e K δ adjFin (Fin.last 2)) := by
    refine hc y (fun y => δ ^ 4 * T.τ 3 (incl δ 2 y * e K δ adjFin (Fin.last 2))
      = charSum δ (incl δ 2 y * e K δ adjFin (Fin.last 2))) (fun a b ha hb => ?_) (fun r a ha => ?_) fun i => ?_ <;> beta_reduce at *
    · rw [map_add, add_mul, map_add, charSum_add, mul_add, ha, hb]
    · rw [map_smul, smul_mul_assoc, map_smul, charSum_smul, smul_eq_mul, mul_left_comm, ha]
    · rw [T.tr_markov, he2]
      fin_cases i <;> simp [word, charSum, hi0, hi1, h1, w1, w2, w3, w4, spaceTr, planeTr, spaceE_zero, spaceE_one,
        spaceE_two, planeE₀_apply, planeE₁_apply]
      · linear_combination δ ^ 3 * hε
      · linear_combination (δ ^ 3 * ε + δ ^ 2) * hε
      · linear_combination (δ ^ 3 * ε + δ ^ 2) * hε
      · linear_combination (δ ^ 3 * ε ^ 2 + δ ^ 2 * ε + δ) * hε
      · linear_combination (δ ^ 3 * ε ^ 2 + δ ^ 2 * ε + δ) * hε
  refine tau_mem_jones 2 (fun x => δ ^ 4 * T.τ 3 x = charSum δ x) (fun a b ha hb => ?_) (fun r a ha => ?_)
    (fun y => ?_) (fun a b => ?_) x <;> beta_reduce at *
  · rw [map_add, charSum_add, mul_add, ha, hb]
  · rw [map_smul, charSum_smul, smul_eq_mul, mul_left_comm, ha]
  · refine hc y (fun y => δ ^ 4 * T.τ 3 (incl δ 2 y) = charSum δ (incl δ 2 y)) (fun a b ha hb => ?_)
      (fun r a ha => ?_) fun i => ?_ <;> beta_reduce at *
    · rw [map_add, map_add, charSum_add, mul_add, ha, hb]
    · rw [map_smul, map_smul, charSum_smul, smul_eq_mul, mul_left_comm, ha]
    · rw [T.tr_incl]
      fin_cases i <;> simp [word, charSum, hi0, hi1, h1, w1, w2, w3, w4, spaceTr, planeTr, spaceE_zero, spaceE_one,
        planeE₀_apply, planeE₁_apply]
      · ring
      · linear_combination δ ^ 3 * hε
      · linear_combination δ ^ 3 * hε
      · linear_combination (δ ^ 3 * ε + δ ^ 2) * hε
      · linear_combination (δ ^ 3 * ε + δ ^ 2) * hε
  · rw [T.tr_comm, ← mul_assoc, ← map_mul, hmark, map_mul, mul_assoc, ← charSum_mul_comm]

end QOU.MathlibExt.TemperleyLiebMarkov
