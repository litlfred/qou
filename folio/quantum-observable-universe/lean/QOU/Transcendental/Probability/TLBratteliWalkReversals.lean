import QOU.Core.TLBratteliWalkWeights
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.Probability.Martingale.BorelCantelli

/-!
# The Temperley–Lieb Bratteli walk reverses infinitely often almost surely

`prop:tl-bratteli-walk`, item 4 (bean `qou-lkpr`).  The walk lives on the vertices `n ∈ ℕ` of the
two-row Bratteli diagram (`n = 2·spin`).  From `n` it moves to `n + 1` with weight
`p_up(n) = B(n+2)/([2] B(n+1))` and to `n − 1` with weight `p_down(n) = B(n)/([2] B(n+1))`, where
`B = bal [2]` are the balanced `q`-integers of `QOU.Core.QStepIdentities` at real `q > 1`.
The path measure is the Ionescu-Tulcea trajectory measure `Kernel.traj` of these transition
kernels, started at the empty vertex `0`.

Archimedean step: T3 `tl_bratteli_walk_reverses_infinitely_often`, bundled with the algebraic items
as `tl_bratteli_walk_statement` (the path measure on `ℕ^ℕ`
given by the Ionescu-Tulcea theorem, and Lévy's conditional second Borel–Cantelli lemma
`MeasureTheory.ae_mem_limsup_atTop_iff` applied to the uniform bound `p_down_ge`).

-- Ref: [mathlib2020] The mathlib Community, CPP 2020.
-- Ref: [leitner2026] quantum-observable-universe/stochastic-mechanics/tl-bratteli-walk.md
-/

namespace QOU.Core.QStepIdentities.BratteliProcess

open MeasureTheory ProbabilityTheory Filter Finset Preorder
open scoped ENNReal Topology

variable {q : ℝ}

/-- One step of the walk from vertex `n`: down to `n − 1` with weight `dn`, up to `n + 1` with
    weight `1 − dn`. -/
noncomputable def stepMeasure (q : ℝ) (n : ℕ) : Measure ℕ :=
  ENNReal.ofReal (dn q n) • Measure.dirac (n - 1) +
    ENNReal.ofReal (1 - dn q n) • Measure.dirac (n + 1)

theorem stepMeasure_apply (q : ℝ) (n : ℕ) (s : Set ℕ) :
    stepMeasure q n s = ENNReal.ofReal (dn q n) * s.indicator 1 (n - 1) +
      ENNReal.ofReal (1 - dn q n) * s.indicator 1 (n + 1) := by
  simp [stepMeasure, Measure.dirac_apply' _ (Set.to_countable s).measurableSet]

/-- The transition kernels of the walk: the next vertex depends on the current one only. -/
noncomputable def walkKernel (q : ℝ) (k : ℕ) : Kernel (Π _ : Iic k, ℕ) ℕ :=
  Kernel.ofFunOfCountable (fun x => stepMeasure q (x ⟨k, mem_Iic.2 le_rfl⟩))

theorem walkKernel_apply (q : ℝ) (k : ℕ) (x : Π _ : Iic k, ℕ) :
    walkKernel q k x = stepMeasure q (x ⟨k, mem_Iic.2 le_rfl⟩) := rfl

instance (k : ℕ) : IsMarkovKernel (walkKernel q k) := by
  refine ⟨fun x => ⟨?_⟩⟩
  rw [walkKernel_apply, stepMeasure_apply]
  simp only [Set.indicator_univ, Pi.one_apply, mul_one]
  rw [← ENNReal.ofReal_add (dn_nonneg _) (by linarith [dn_le_one (q := q) (x ⟨k, mem_Iic.2 le_rfl⟩)]),
    add_sub_cancel, ENNReal.ofReal_one]

/-- The law of the walk on paths `ℕ → ℕ`, started at the vertex `0`
    (Ionescu-Tulcea trajectory measure). -/
noncomputable def walkMeasure (q : ℝ) : Measure (ℕ → ℕ) :=
  Kernel.traj (X := fun _ : ℕ => ℕ) (walkKernel q) 0 (fun _ => 0)

theorem measurableSet_of_countable {k : ℕ} (T : Set (Π _ : Iic k, ℕ)) : MeasurableSet T :=
  (Set.to_countable T).measurableSet

/-- **One-step law.**  Given the path up to time `k`, the pair (position at `k`, position at
    `k + 1`) is distributed as (current vertex, one step of the walk). -/
theorem traj_step (k : ℕ) (x : Π _ : Iic k, ℕ) (S : Set (ℕ × ℕ)) :
    Kernel.traj (X := fun _ : ℕ => ℕ) (walkKernel q) k x {y | (y k, y (k + 1)) ∈ S} =
      stepMeasure q (x ⟨k, mem_Iic.2 le_rfl⟩) {m | (x ⟨k, mem_Iic.2 le_rfl⟩, m) ∈ S} := by
  set T : Set (Π _ : Iic (k + 1), ℕ) :=
    {z | (z ⟨k, mem_Iic.2 (Nat.le_succ k)⟩, z ⟨k + 1, mem_Iic.2 le_rfl⟩) ∈ S}
  have hset : {y : ℕ → ℕ | (y k, y (k + 1)) ∈ S} = Preorder.frestrictLe (k + 1) ⁻¹' T := rfl
  rw [hset, ← Measure.map_apply (Preorder.measurable_frestrictLe _) (measurableSet_of_countable T),
    ← Kernel.map_apply _ (Preorder.measurable_frestrictLe _), Kernel.traj_map_frestrictLe,
    Kernel.partialTraj_succ_self, Kernel.map_apply' _ (measurable_IicProdIoc (X := fun _ : ℕ => ℕ)) _
      (measurableSet_of_countable T),
    Kernel.prod_apply, Kernel.id_apply, Measure.dirac_prod,
    Measure.map_apply measurable_prodMk_left ((measurable_IicProdIoc (X := fun _ : ℕ => ℕ)) (measurableSet_of_countable T)),
    Kernel.map_apply' _ (MeasurableEquiv.piSingleton (X := fun _ : ℕ => ℕ) k).measurable _
      (Set.to_countable _).measurableSet, walkKernel_apply]
  congr 1
  ext m
  simp [T, IicProdIoc, MeasurableEquiv.piSingleton]

/-- The step at time `k` goes down. -/
theorem traj_down (k : ℕ) (x : Π _ : Iic k, ℕ) :
    (Kernel.traj (X := fun _ : ℕ => ℕ) (walkKernel q) k x).real {y | y (k + 1) + 1 = y k} =
      dn q (x ⟨k, mem_Iic.2 le_rfl⟩) := by
  have h := traj_step (q := q) k x {p | p.2 + 1 = p.1}
  simp only [Set.mem_setOf_eq] at h
  rw [Measure.real, h, stepMeasure_apply]
  rcases Nat.eq_zero_or_pos (x ⟨k, mem_Iic.2 le_rfl⟩) with h0 | h0
  · rw [h0]; simp [dn_zero]
  · have h1 : x ⟨k, mem_Iic.2 le_rfl⟩ - 1 + 1 = x ⟨k, mem_Iic.2 le_rfl⟩ := by omega
    have h2 : ¬ (x ⟨k, mem_Iic.2 le_rfl⟩ + 1 + 1 = x ⟨k, mem_Iic.2 le_rfl⟩) := by omega
    simp [Set.indicator, h1, h2, ENNReal.toReal_ofReal (dn_nonneg _)]

/-- From the vertex `0` the walk goes up to `1` almost surely. -/
theorem walkMeasure_up_from_zero (k : ℕ) :
    walkMeasure q {y | y k = 0 ∧ y (k + 1) ≠ 1} = 0 := by
  have hmeas : MeasurableSet {y : ℕ → ℕ | y k = 0 ∧ y (k + 1) ≠ 1} := by
    have : {y : ℕ → ℕ | y k = 0 ∧ y (k + 1) ≠ 1} =
        (fun y : ℕ → ℕ => (y k, y (k + 1))) ⁻¹' {p : ℕ × ℕ | p.1 = 0 ∧ p.2 ≠ 1} := rfl
    rw [this]
    exact ((measurable_pi_apply k).prodMk (measurable_pi_apply (k + 1)))
      ((Set.to_countable _).measurableSet)
  rw [walkMeasure, ← Kernel.traj_comp_partialTraj (Nat.zero_le k), Kernel.comp_apply' _ _ _ hmeas]
  refine lintegral_eq_zero_of_ae_eq_zero (Filter.Eventually.of_forall fun z => ?_)
  have h := traj_step (q := q) k z {p | p.1 = 0 ∧ p.2 ≠ 1}
  simp only [Set.mem_setOf_eq] at h
  simp only [Pi.zero_apply]
  rw [h, stepMeasure_apply]
  by_cases h0 : z ⟨k, mem_Iic.2 le_rfl⟩ = 0
  · simp [h0, dn_zero]
  · simp [h0]

/-- Down step at time `n − 1 → n` (none at `n = 0`). -/
def downAt (n : ℕ) : Set (ℕ → ℕ) := {y | 1 ≤ n ∧ y n + 1 = y (n - 1)}

theorem measurableSet_downAt (n : ℕ) :
    MeasurableSet[Filtration.piLE (X := fun _ : ℕ => ℕ) n] (downAt n) := by
  rw [Filtration.piLE_eq_comap_frestrictLe]
  refine ⟨{z | 1 ≤ n ∧ z ⟨n, mem_Iic.2 le_rfl⟩ + 1 = z ⟨n - 1, mem_Iic.2 (Nat.sub_le n 1)⟩},
    (Set.to_countable _).measurableSet, rfl⟩

/-- **Item 4 of `prop:tl-bratteli-walk`.**  For real `q > 1`, almost every path of the
    Temperley–Lieb Bratteli walk (transition weights `p_up`, `p_down`, started at `0`) makes
    infinitely many down steps. -/
theorem tl_bratteli_walk_reverses_infinitely_often (hq : 1 < q) :
    (∀ k (x : Π _ : Iic k, ℕ), walkKernel q k x =
      ENNReal.ofReal (pDown q (x ⟨k, mem_Iic.2 le_rfl⟩)) •
          Measure.dirac (x ⟨k, mem_Iic.2 le_rfl⟩ - 1) +
        ENNReal.ofReal (pUp q (x ⟨k, mem_Iic.2 le_rfl⟩)) •
          Measure.dirac (x ⟨k, mem_Iic.2 le_rfl⟩ + 1)) ∧
    IsProbabilityMeasure (walkMeasure q) ∧
    ∀ᵐ ω ∂(walkMeasure q), ∀ N, ∃ n ≥ N, ω (n + 1) + 1 = ω n := by
  refine ⟨fun k x => by rw [walkKernel_apply, stepMeasure, one_sub_dn_eq hq, dn_eq hq],
    by unfold walkMeasure; infer_instance, ?_⟩
  haveI : IsProbabilityMeasure (walkMeasure q) := by unfold walkMeasure; infer_instance
  set c : ℝ := 1 / (q + q⁻¹) ^ 2
  have hc : 0 < c := by have : 0 < q := by linarith
                        positivity
  -- Lévy's conditional Borel–Cantelli lemma
  have hlevy := ae_mem_limsup_atTop_iff (ℱ := Filtration.piLE (X := fun _ : ℕ => ℕ)) (walkMeasure q)
    measurableSet_downAt
  -- the conditional probability of a down step is `dn` of the current vertex
  have hcond : ∀ k, (walkMeasure q)[(downAt (k + 1)).indicator (1 : (ℕ → ℕ) → ℝ) |
      Filtration.piLE k] =ᵐ[walkMeasure q] fun ω => dn q (ω k) := by
    intro k
    unfold walkMeasure
    have hint : Integrable ((downAt (k + 1)).indicator (1 : (ℕ → ℕ) → ℝ))
        (Kernel.traj (X := fun _ : ℕ => ℕ) (walkKernel q) 0 (fun _ => 0)) :=
      (integrable_const 1).indicator ((Filtration.piLE (X := fun _ : ℕ => ℕ)).le _ _
        (measurableSet_downAt (k + 1)))
    filter_upwards [Kernel.condExp_traj (Nat.zero_le k) hint] with ω hω
    rw [hω, integral_indicator_one ((Filtration.piLE (X := fun _ : ℕ => ℕ)).le _ _
      (measurableSet_downAt (k + 1)))]
    have hset : downAt (k + 1) = {y : ℕ → ℕ | y (k + 1) + 1 = y k} := by
      ext y; simp [downAt]
    rw [hset, traj_down]
    rfl
  have hcond_all := ae_all_iff.2 hcond
  have hup := ae_all_iff.2 fun k => measure_eq_zero_iff_ae_notMem.1 (walkMeasure_up_from_zero (q := q) k)
  filter_upwards [hlevy, hcond_all, hup] with ω hlev hcd hu
  -- the conditional sum diverges
  have hpair : ∀ j, c ≤ dn q (ω (2 * j)) + dn q (ω (2 * j + 1)) := by
    intro j
    have h0 := dn_nonneg (q := q) (ω (2 * j))
    have h1 := dn_nonneg (q := q) (ω (2 * j + 1))
    by_cases hz : ω (2 * j) = 0
    · have h2 : ω (2 * j + 1) = 1 := by
        by_contra hne; exact hu (2 * j) ⟨hz, hne⟩
      have := pDown_ge hq (n := ω (2 * j + 1)) (by omega)
      rw [← dn_eq hq] at this
      linarith
    · have := pDown_ge hq (n := ω (2 * j)) (by omega)
      rw [← dn_eq hq] at this
      linarith
  have hsum : ∀ n : ℕ, (n : ℝ) * c ≤ ∑ k ∈ Finset.range (2 * n), dn q (ω k) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ]
      have := hpair n
      push_cast
      linarith
  have htend : Tendsto (fun n => ∑ k ∈ Finset.range n,
      ((walkMeasure q)[(downAt (k + 1)).indicator (1 : (ℕ → ℕ) → ℝ) | Filtration.piLE k]) ω)
      atTop atTop := by
    simp_rw [hcd]
    refine tendsto_atTop_atTop.2 fun b => ?_
    obtain ⟨n, hn⟩ := exists_nat_ge (b / c)
    refine ⟨2 * n, fun m hm => ?_⟩
    have hmono : ∑ k ∈ Finset.range (2 * n), dn q (ω k) ≤ ∑ k ∈ Finset.range m, dn q (ω k) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_subset_range.2 hm)
        (fun k _ _ => dn_nonneg _)
    have := hsum n
    have hb : b ≤ n * c := by rwa [div_le_iff₀ hc] at hn
    linarith
  have hmem := hlev.2 htend
  intro N
  simp only [limsup_eq_iInf_iSup_of_nat, Set.iInf_eq_iInter, Set.iSup_eq_iUnion, Set.mem_iInter,
    Set.mem_iUnion] at hmem
  obtain ⟨m, hmN, hm⟩ := hmem (N + 1)
  obtain ⟨h1, h2⟩ := hm
  refine ⟨m - 1, by omega, ?_⟩
  rw [show m - 1 + 1 = m by omega]
  exact h2

/-- **`prop:tl-bratteli-walk`, items 1–4** (resolving declaration) at real `q > 1`: the
    deterministic items 1–3 and the uniform bound are `tl_bratteli_walk`; the almost-sure
    recurrence of down steps of item 4 is `tl_bratteli_walk_reverses_infinitely_often`. -/
theorem tl_bratteli_walk_statement (hq : 1 < q) :
    ((∀ n, bal (q + q⁻¹) (n + 2) + bal (q + q⁻¹) n = (q + q⁻¹) * bal (q + q⁻¹) (n + 1)) ∧
    (bal (q + q⁻¹) 2 = q + q⁻¹ ∧ bal (q + q⁻¹) 3 = (q + q⁻¹) ^ 2 - 1) ∧
    (∀ n, (q - q⁻¹) * bal (q + q⁻¹) n = q ^ n - q⁻¹ ^ n) ∧
    (∀ n, 1 ≤ n →
      0 ≤ 1 / (1 + q ^ 2) - bal (q + q⁻¹) n / ((q + q⁻¹) * bal (q + q⁻¹) (n + 1)) ∧
      1 / (1 + q ^ 2) - bal (q + q⁻¹) n / ((q + q⁻¹) * bal (q + q⁻¹) (n + 1)) ≤
        ((q ^ n)⁻¹) ^ 2) ∧
    (∀ n, 1 / (q + q⁻¹) ^ 2 ≤
      bal (q + q⁻¹) (n + 1) / ((q + q⁻¹) * bal (q + q⁻¹) (n + 2))) ∧
    1 ^ 2 + 2 ^ 2 = catalan 3) ∧
    (∀ k (x : Π _ : Iic k, ℕ), walkKernel q k x =
      ENNReal.ofReal (pDown q (x ⟨k, mem_Iic.2 le_rfl⟩)) •
          Measure.dirac (x ⟨k, mem_Iic.2 le_rfl⟩ - 1) +
        ENNReal.ofReal (pUp q (x ⟨k, mem_Iic.2 le_rfl⟩)) •
          Measure.dirac (x ⟨k, mem_Iic.2 le_rfl⟩ + 1)) ∧
    IsProbabilityMeasure (walkMeasure q) ∧
    ∀ᵐ ω ∂(walkMeasure q), ∀ N, ∃ n ≥ N, ω (n + 1) + 1 = ω n :=
  ⟨tl_bratteli_walk hq, tl_bratteli_walk_reverses_infinitely_often hq⟩

end QOU.Core.QStepIdentities.BratteliProcess
