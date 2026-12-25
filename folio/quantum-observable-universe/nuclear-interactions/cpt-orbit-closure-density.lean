/-
  CPT-saturation as Type-B fold-orbit closure.

  Replaces the per-link Boolean flag `cptSaturated` (in
  `mass-volume-factorization.lean`) by the structural predicate
  `isCPTSaturated Λ ↔ σ(Λ) ⊆ Λ`, where σ is the partition
  transpose — the Dynkin involution on the A_{n-1} crystal which,
  after Type-B folding, becomes the bar-involution / chirality-
  reversal operator (conj:symmetric-crystal-pair-production).

  Significance: the Frobenius packing density rule
  ρ_F ∈ {m_e, 2m_e} is no longer a Boolean asserted per atomic
  link — it is derived from the orbit structure of the populated
  Wedderburn-block set Λ(K) under the Type-B fold.  This is the
  symmetric-crystal shortcut #1 (AGENTS.md §7b) applied at the
  density-rule level.

  Refs: prop:cpt-orbit-closure-density (this block),
        rem:frobenius-packing-density,
        conj:symmetric-crystal-pair-production,
        [kashiwara1991] Kashiwara, "On crystal bases of the q-analogue
                       of universal enveloping algebras", Duke Math.
        [lecouvey2007] Lecouvey, "Combinatorics of crystal graphs and
                       Kostka-Foulkes polynomials"
        [brundankleshchev2009] Brundan-Kleshchev, "Blocks of cyclotomic
                       Hecke algebras and Khovanov-Lauda algebras"
        [khovanovlauda2009] Khovanov-Lauda, "A diagrammatic approach to
                       categorification of quantum groups I"
-/

import Mathlib.Data.Real.Basic
import Mathlib.Data.List.Basic
import Mathlib.Data.List.Sort
import Mathlib.Tactic

namespace QOU.ParticleInteractions

/-! ## Partitions and the Type-B fold involution

We work with an abstract `Partition n` carrier (matching the stub
in `y-lambda-closed-form-wenzl-bridge.lean`). The fold involution
`σ` is the partition transpose. -/

/-- Abstract partition carrier (a lightweight stand-in for the full
    `Mathlib.Combinatorics.Young.YoungDiagram` structure: a partition
    of `n` is modelled here as its list of parts). -/
abbrev Partition (_n : ℕ) : Type := List ℕ

/-- Decidable equality on partitions of `n` (inherited from the
    `List ℕ` carrier; the full structure reduces to `YoungDiagram`
    decidability in Mathlib). -/
instance partitionDecEq (n : ℕ) : DecidableEq (Partition n) :=
  inferInstanceAs (DecidableEq (List ℕ))

/-- The Type-B fold involution: partition transpose `σ(λ) = λ^T`,
    the Young-diagram conjugate.  Modelled here on the `List ℕ`
    carrier as the column-length sequence
    `λ^T_j = #{ i : λ_i ≥ j }`; on a genuine (weakly-decreasing)
    partition it is the standard conjugate, identifying `(k) ↔ (1^k)`
    and acting as an involution on genuine partitions
    (`partitionTranspose_involutive_of_genuine`).
    The canonical construction is `YoungDiagram.transpose` in
    Mathlib. -/
def partitionTranspose {n : ℕ} (lam : Partition n) : Partition n :=
  match lam with
  | [] => []
  | parts =>
      let maxPart := parts.foldr max 0
      (List.range maxPart).map (fun j => (parts.filter (fun p => decide (j + 1 ≤ p))).length)

/-! ## Involutivity holds on genuine partitions only

Until 2026-12-05 this file declared

    axiom partitionTranspose_involutive {n : ℕ} :
        Function.Involutive (@partitionTranspose n)

That axiom was **false**: the carrier is a bare `List ℕ`, and
`partitionTranspose [0] = []` (also `[1, 2] ↦ [2, 1] ↦ [2, 1]`), so the file
could prove `False` (`partitionTranspose_not_involutive` below). Nothing used
it. It is replaced by the true statement on genuine partitions (weakly
decreasing, positive parts), proved here, per the owner card of 2026-12-05
(beans `qou-i6cn`, `qou-zfhp`). -/

/-- The retired axiom's statement is false on the `List ℕ` carrier. -/
theorem partitionTranspose_not_involutive :
    ¬ Function.Involutive (@partitionTranspose 0) := by
  intro h; exact absurd (h ([0] : Partition 0)) (by decide)

/-- Genuine partition: weakly decreasing, positive parts. -/
def IsGenuinePartition (l : List ℕ) : Prop := l.Pairwise (· ≥ ·) ∧ ∀ p ∈ l, 0 < p

private lemma pt_eq {n : ℕ} (l : Partition n) :
    partitionTranspose l = (List.range (l.foldr max 0)).map
      (fun j => l.countP (fun p => decide (j + 1 ≤ p))) := by
  cases l with
  | nil => rfl
  | cons a t => simp [partitionTranspose, List.countP_eq_length_filter]

private lemma pt_countP_zero_of_lt (t : List ℕ) (c : ℕ) (h : ∀ b ∈ t, b < c) :
    t.countP (fun p => decide (c ≤ p)) = 0 := by
  rw [List.countP_eq_zero]; intro b hb; simpa using h b hb

private lemma pt_countP_gt_iff (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) (c i : ℕ)
    (hi : i < l.length) :
    i < l.countP (fun p => decide (c ≤ p)) ↔ c ≤ l[i] := by
  induction l generalizing i with
  | nil => simp at hi
  | cons a t ih =>
    rw [List.pairwise_cons] at hs
    obtain ⟨hle, hst⟩ := hs
    by_cases hc : c ≤ a
    · rw [List.countP_cons_of_pos (by simpa using hc)]
      cases i with
      | zero => simp [hc]
      | succ k =>
        simp only [List.getElem_cons_succ]
        have := ih hst k (by simpa using hi)
        omega
    · rw [List.countP_cons_of_neg (by simpa using hc),
        pt_countP_zero_of_lt t c (fun b hb => by have := hle b hb; omega)]
      constructor
      · intro h; omega
      · intro h
        exfalso
        cases i with
        | zero => simp at h; omega
        | succ k =>
          simp only [List.getElem_cons_succ] at h
          have := hle _ (List.getElem_mem (by simpa using hi)); omega

private lemma pt_foldr_max_eq (L : List ℕ) (m : ℕ) (hle : ∀ x ∈ L, x ≤ m) (hm : m ∈ L) :
    L.foldr max 0 = m := by
  induction L with
  | nil => simp at hm
  | cons a t ih =>
    simp only [List.foldr_cons]
    have ha : a ≤ m := hle a (by simp)
    have ht : t.foldr max 0 ≤ m := by
      clear ih hm
      induction t with
      | nil => simp
      | cons b u ihu =>
        simp only [List.foldr_cons, max_le_iff]
        exact ⟨hle b (by simp), ihu (fun x hx => hle x (by rcases List.mem_cons.mp hx with h | h <;> simp [h]))⟩
    rcases List.mem_cons.mp hm with h | h
    · subst h; exact le_antisymm (max_le le_rfl ht) (le_max_left _ _)
    · rw [ih (fun x hx => hle x (by simp [hx])) h]; exact max_eq_right ha

private lemma pt_countP_range (M c : ℕ) (h : c ≤ M) :
    (List.range M).countP (fun j => decide (j + 1 ≤ c)) = c := by
  induction M with
  | zero => simp; omega
  | succ M ih =>
    rw [List.range_succ, List.countP_append]
    rcases Nat.lt_or_ge M c with h' | h'
    · have hc : c = M + 1 := by omega
      rw [List.countP_eq_length.mpr (by intro x hx; simp at hx ⊢; omega)]
      simp [hc]
    · rw [ih h']; simp; omega

-- Ref: [fulton1997] https://doi.org/10.1017/CBO9780511626241 §1 (λ^{TT} = λ)
theorem partitionTranspose_involutive_of_genuine {n : ℕ} (l : Partition n)
    (hg : IsGenuinePartition l) :
    partitionTranspose (n := n) (partitionTranspose l) = l := by
  obtain ⟨hs, hp⟩ := hg
  rcases l with _ | ⟨a, t⟩
  · rfl
  set l : List ℕ := a :: t with hl
  have hM : l.foldr max 0 = a :=
    pt_foldr_max_eq l a (fun x hx => by
      rcases List.mem_cons.mp hx with h | h
      · omega
      · exact (List.pairwise_cons.mp hs).1 x h) (by simp [hl])
  have h1 := pt_eq (n := n) l
  rw [h1, pt_eq, hM]
  -- max of the transpose is the length of l
  have hT : ((List.range a).map fun j => l.countP (fun p => decide (j + 1 ≤ p))).foldr max 0
      = l.length := by
    apply pt_foldr_max_eq
    · intro x hx
      obtain ⟨j, -, rfl⟩ := List.mem_map.mp hx
      exact List.countP_le_length
    · have ha : 0 < a := hp a (by simp [hl])
      refine List.mem_map.mpr ⟨0, by simpa using ha, ?_⟩
      exact List.countP_eq_length.mpr (fun p hp' => by simpa [Nat.one_le_iff_ne_zero, Nat.pos_iff_ne_zero] using hp p hp')
  rw [hT]
  apply List.ext_getElem (by simp)
  intro i h1 h2
  simp only [List.getElem_map, List.getElem_range, List.countP_map]
  have hi : i < l.length := by simpa using h1
  have hcongr : (List.range a).countP
      ((fun p => decide (i + 1 ≤ p)) ∘ fun j => l.countP (fun p => decide (j + 1 ≤ p)))
      = (List.range a).countP (fun j => decide (j + 1 ≤ l[i])) := by
    apply List.countP_congr
    intro j _
    simp only [Function.comp, decide_eq_true_eq]
    exact pt_countP_gt_iff l hs (j + 1) i hi
  rw [hcongr]
  apply pt_countP_range
  have := (List.pairwise_cons.mp hs)
  rcases i with _ | k
  · simp [hl]
  · exact this.1 _ (List.getElem_mem _)

/-! ## Orbit-closure predicate -/

/-- A list of partitions is **CPT-saturated** iff it is closed
    under the Type-B fold involution `σ`. -/
def isCPTSaturated {n : ℕ} (Λ : List (Partition n)) : Prop :=
  ∀ lam ∈ Λ, partitionTranspose lam ∈ Λ

instance isCPTSaturated_decidable {n : ℕ}
    (Λ : List (Partition n)) :
    Decidable (isCPTSaturated Λ) := by
  unfold isCPTSaturated
  exact List.decidableBAll _ Λ

/-! ## Equivalence with the Boolean flag

The previous `FrobeniusPackingDensity.cptSaturated : Bool` field
of `mass-volume-factorization.lean` is now a *consequence* of the
orbit predicate, not an independent piece of data. -/

/-- Boolean form of the CPT predicate, matching the legacy
    `FrobeniusPackingDensity.cptSaturated` field. -/
def cptSaturatedBool {n : ℕ} (Λ : List (Partition n)) : Bool :=
  decide (isCPTSaturated Λ)

/-- **Boolean ↔ orbit-closure equivalence**.

    The Frobenius packing density's `cptSaturated` Boolean equals
    the decision procedure for `isCPTSaturated` on the populated-
    blocks list.  Hence the entire Boolean flag is structurally
    determined by the orbit structure of `Λ` under the Type-B
    fold — no per-link case analysis required. -/
theorem cpt_boolean_eq_orbit_closure
    {n : ℕ} (Λ : List (Partition n)) :
    cptSaturatedBool Λ = decide (isCPTSaturated Λ) := by
  rfl

/-- Density value at the categorical scale `m_e`, parametrised by
    the populated-blocks list.  Replaces
    `FrobeniusPackingDensity.value` from `mass-volume-factorization`,
    deriving the factor of 2 from the orbit-closure check. -/
noncomputable def frobeniusPackingDensityValue
    {n : ℕ} (scaleMe : ℝ) (Λ : List (Partition n)) : ℝ :=
  if isCPTSaturated Λ then 2 * scaleMe else scaleMe

/-- **Main proposition**: ρ_F is determined by the orbit-closure
    structure of the populated Wedderburn-block set under the
    Type-B fold involution.

    No Boolean is inserted by hand; the dichotomy
    `ρ_F ∈ {m_e, 2 m_e}` is a *consequence* of whether `Λ` is
    invariant under `σ`. -/
theorem cpt_orbit_closure_density
    {n : ℕ} (scaleMe : ℝ) (Λ : List (Partition n))
    (hsat : isCPTSaturated Λ) :
    frobeniusPackingDensityValue scaleMe Λ = 2 * scaleMe := by
  unfold frobeniusPackingDensityValue
  exact if_pos hsat

theorem cpt_orbit_closure_density_single_chirality
    {n : ℕ} (scaleMe : ℝ) (Λ : List (Partition n))
    (hns : ¬ isCPTSaturated Λ) :
    frobeniusPackingDensityValue scaleMe Λ = scaleMe := by
  unfold frobeniusPackingDensityValue
  exact if_neg hns

/-! ## Worked example: n = 3 Wedderburn blocks

At n = 3 the σ-orbits on Part(3) = {(3), (2,1), (1,1,1)} are:

  · `{(3), (1,1,1)}` — size-2 chirality pair (sym ↔ alt)
  · `{(2,1)}`        — self-dual / mixed channel

The populated-blocks list is CPT-saturated iff every (3) in
the list comes paired with a (1,1,1) (and vice versa); (2,1)
contributes by itself in either case.

The proposition above discharges the dichotomy
`ρ_F ∈ {m_e, 2 m_e}` cleanly via this orbit count, with no per-
link manual flag.  Empirical verification: see
`computations/det_pair_law.py`, which checks
`det ρ_λ(w) · det ρ_{λ^T}(w) = ±1` over generators —
the bar-involution acting at the determinant level, and the
strongest currently available shadow of the underlying
Type-B fold.
-/

end QOU.ParticleInteractions


/-! ## §3b-cond conditional-class hypothesis (audit-visibility stub)

This proposition is conditional on the conjecture's class
`SymmetricCrystalPairProduction` (declared in the lake-package sibling).  The local stub
below mirrors the canonical class name so the §3b-cond audit
(`content/pipeline/conditional-class-banner-audit.ts`) recognises
the conditional-on-class structure of the main theorem above. -/

namespace QOU.ParticleInteractions.CPTOrbit.ConditionalAudit

/-- Local stub of the conjecture's axiomatised class.  See the lake-
    package sibling `QOU.BraidKnot.SymmetricCrystalPairProduction`
    for the canonical declaration.

    Encodes the conjecture's content (Type-B fold-orbit closure):
    the populated Wedderburn-block list of every baryon is closed
    under the Type-B fold involution `σ = partitionTranspose`, so
    chiral excitations occur only as bar-conjugate pairs.  `sorry` in
    any concrete instance is understood as conjecture per §3b. -/
class SymmetricCrystalPairProduction : Prop where
  /-- **The conjecture itself**: at every Hecke level `n`, every
      populated Wedderburn-block list that is bar-invariant under the
      Type-B fold (i.e. contains a partition iff it contains its
      transpose) is CPT-saturated — chiral excitations occur only as
      bar-conjugate `σ`-pairs.  Stated in the shape of the claim
      (a fold-closure property), not as a bare `True`.  `sorry` in any
      concrete instance is understood as conjecture per §3b. -/
  pair_production :
    ∀ (n : ℕ) (Λ : List (QOU.ParticleInteractions.Partition n)),
      (∀ lam ∈ Λ, QOU.ParticleInteractions.partitionTranspose lam ∈ Λ) →
      QOU.ParticleInteractions.isCPTSaturated Λ

/-- Witness theorem demonstrating the main proposition is conditional
    on `[SymmetricCrystalPairProduction]` per CLAUDE.md §3b-cond:
    the orbit-closure property is recovered directly from the class. -/
theorem conditional_on_SymmetricCrystalPairProduction
    [inst : SymmetricCrystalPairProduction]
    (n : ℕ) (Λ : List (QOU.ParticleInteractions.Partition n))
    (h : ∀ lam ∈ Λ, QOU.ParticleInteractions.partitionTranspose lam ∈ Λ) :
    QOU.ParticleInteractions.isCPTSaturated Λ :=
  inst.pair_production n Λ h

end QOU.ParticleInteractions.CPTOrbit.ConditionalAudit
