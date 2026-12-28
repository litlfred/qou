import BraidKnotOctonion.MurphyFamily
import Mathlib.LinearAlgebra.Eigenspace.Basic

/-!
# The modular branching rule for the Hecke algebras of type `A`

Let `k` be a field, `q ≠ 0` an element with quantum characteristic `e`, and `D^λ` the simple modules
of the algebras `H_n(q)`, labelled by the restricted partitions. Let `i` be a residue modulo `e`,
and `c = [z]` the quantum integer of an integer `z` of residue `i`.

* `branching`: if `μ` arises from `κ` by adding the good node of residue `i`, `κ = ẽ_i μ`, then the
  generalised `c`-eigenspace of the last Jucys–Murphy element on `D^μ` contains `D^κ`, and `D^κ` is
  its only simple submodule for the algebra on one strand less;
* `branching_zero`: if `μ` has no good removable node of residue `i`, this eigenspace is `0`.

So the restriction functor for the residue `i` acts on the labels of the simple modules by the
signature rule: the graph of socles of restrictions is the crystal of restricted partitions.
`modular_branching_rule` states this together with the labels, the quantum integers and the
simplicity of the modules.

-- Ref: [kleshchev2005linear] A. Kleshchev, Linear and Projective Representations of Symmetric
--   Groups, Theorems 11.2.7 and 11.2.8
-- Ref: [grojnowski1999affine] I. Grojnowski, Theorem 14.3
-- Ref: [ariki2007finite] S. Ariki, Theorem 3.31
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyContents

open ModularBranching MisraMiwa MisraMiwa.Rows
open QOU.Hecke.IwahoriHecke QOU.Hecke QOU.Hecke.SymmetricCoxeter
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.MurphyCellular QOU.BraidKnot.MurphyGram QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.MurphySandwich
open QOU.BraidKnot.PartitionLexWellFounded (lexGtOn)
open MurphyRestricted (IsQChar)

universe u

variable {k : Type u} [Field k] [DecidableEq k] {q : k} [Invertible q] {e B N : ℕ}

theorem mult_level_zero (μ : Idx q 0) (w : ℕ → k) :
    Family.mult (Sm q B) N (Xm q) 0 μ w = 1 := by
  show len ((⊤ : Submodule k k).map (1 : Module.End k k)) = 1
  rw [show (1 : Module.End k k) = LinearMap.id from rfl, Submodule.map_id, len_field]

/-- `β` is at least the bead diagram of `ν`. -/
def Le (l : Rows) (β : ℤ → Bool) : Prop := l.maya.bead = β ∨ LowerB l.maya.bead β

theorem le_of_not_lexGt {n : ℕ} {ν p : Nat.Partition (n + 1)}
    (h : ¬ lexGtOn (n + 1) (shape ν) (shape p)) :
    Le (ofDiagram (QOU.Mathlib.partitionShape ν))
      (ofDiagram (QOU.Mathlib.partitionShape p)).maya.bead := by
  rcases lexGt_trichotomy (QOU.Mathlib.partitionShape ν) (QOU.Mathlib.partitionShape p) with
    h1 | h1 | ⟨j, h1, h2⟩
  · exact absurd h1 h
  · exact .inl (by rw [h1])
  · exact .inr (lowerB_of_lt (j := j) (fun s hs => (h1 s hs).symm) h2)

/-- `f` is the combination with the coefficients `d` of the multiplicity functions of the simple
modules at level `n`, and its leading term has the bead diagram `β`. -/
def Expands (q : k) [Invertible q] (B N n : ℕ) (β : ℤ → Bool) (f : (ℕ → ℤ) → ℤ)
    (d : Idx q n → ℤ) : Prop :=
  (∀ z : ℕ → ℤ, f z = ∑ ν, d ν * Family.mult (Sm q B) N (Xm q) n ν fun l => qInt q (⅟q) (z l)) ∧
    (∀ ν, d ν ≠ 0 → Le (rowsOf ν) β) ∧ ∀ ν, (rowsOf ν).maya.bead = β → d ν = 1

variable (he : IsQChar q e) (hN : ∀ n < B, ∀ (p : Nat.Partition (n + 1)) s,
  (permCoxeterSystem n).length (dS p s) < N) {W : Finset ℤ} (hW : ∀ x : ℤ, x.natAbs < B → x ∈ W)

include he hN hW

/-- The content words of a bead diagram are a combination of multiplicity functions. -/
theorem exists_expands_words {n : ℕ} (hn : n ≤ B) (β : ℤ → Bool) :
    ∃ d, Expands q B N n β (fun z => words W n β fun l => (z l : ZMod e)) d := by
  by_cases h : ∃ l : Rows, l.maya.bead = β ∧ l.card = n
  · obtain ⟨l, rfl, hl⟩ := h
    cases n with
    | zero =>
      obtain rfl := eq_empty_of_card hl
      refine ⟨fun _ => 1, fun z => ?_, fun ν _ => .inl rfl, fun _ _ => rfl⟩
      simp only [mult_level_zero]
      rw [words, bead_empty, Set.indicator_of_mem (Set.mem_singleton _)]
      rfl
    | succ n =>
      obtain ⟨p, hp⟩ := QOU.Mathlib.exists_partitionShape_eq l.diagram hl
      have h1 : ofDiagram (QOU.Mathlib.partitionShape p) = l := by rw [hp, ofDiagram_diagram]
      subst h1
      have hG := good_cell (q := q) hn hN p
      obtain ⟨d, h2, h3, h4⟩ := cell_decomposition p hG
      refine ⟨fun ν => d ν.1, fun z => ?_, fun ν hν => ?_, fun ν hν => ?_⟩
      · dsimp only
        have h0 := chS_cellModule_words he p (fun s _ hl => cont_mem hn p s hl) hG
          (fun x hx => hW x (by omega)) z
        rw [len_field, Nat.cast_one, mul_one] at h0
        rw [← h0]
        have h5 := h2 fun l => qInt q (⅟q) (z l)
        rw [show chS (Sm q B) N (LL k q n (cellModule k q p)) (n + 1)
          (fun l => qInt q (⅟q) (z l)) ⊤ = _ from h5, Nat.cast_sum]
        symm
        refine Fintype.sum_of_injective (fun ν : Idx q (n + 1) => ν.1) Subtype.val_injective _ _
          (fun ν hν => ?_) fun ν => ?_
        · have : d ν = 0 := by
            by_contra h6
            exact hν ⟨⟨ν, (h3 ν h6).1⟩, rfl⟩
          rw [this, zero_mul, Nat.cast_zero]
        · rw [Nat.cast_mul]; rfl
      · exact le_of_not_lexGt (h3 ν.1 (Nat.cast_ne_zero.1 hν)).2
      · have h5 : ν.1 = p := QOU.Mathlib.partitionShape_injective
          (equivDiagram.symm.injective (maya_injective (Maya.ext (congrFun hν))))
        show ((d ν.1 : ℕ) : ℤ) = 1
        rw [h5, h4 (h5 ▸ ν.2)]; rfl
  · refine ⟨fun _ => 0, fun z => ?_, fun _ h1 => absurd rfl h1, fun ν hν => ?_⟩
    · simp only [zero_mul, Finset.sum_const_zero]
      by_contra h1
      exact h (exists_rows_of_words n h1)
    · exact absurd ⟨_, hν, card_rowsOf ν⟩ h

/-- The same with lower terms. -/
theorem exists_expands_lead {n : ℕ} (hn : n ≤ B) (β : ℤ → Bool) (L : List (ℤ × (ℤ → Bool)))
    (hL : ∀ b ∈ L, LowerB b.2 β) :
    ∃ d, Expands q B N n β (fun z => words W n β (fun l => (z l : ZMod e))
      + (L.map fun b => b.1 * words W n b.2 fun l => (z l : ZMod e)).sum) d := by
  induction L with
  | nil =>
    obtain ⟨d, h1, h2, h3⟩ := exists_expands_words he hN hW hn β
    exact ⟨d, fun z => by simpa using h1 z, h2, h3⟩
  | cons b L ih =>
    obtain ⟨d, h1, h2, h3⟩ := ih fun b' hb => hL b' (List.mem_cons_of_mem _ hb)
    obtain ⟨d', g1, g2, -⟩ := exists_expands_words he hN hW hn b.2
    have hb := hL b List.mem_cons_self
    have g4 : ∀ ν, d' ν ≠ 0 → LowerB (rowsOf ν).maya.bead β := fun ν hν => by
      rcases g2 ν hν with h | h
      · rw [h]; exact hb
      · exact h.trans hb
    refine ⟨fun ν => d ν + b.1 * d' ν, fun z => ?_, fun ν hν => ?_, fun ν hν => ?_⟩
    · have h4 := h1 z
      have h5 := g1 z
      dsimp only at h4 h5 ⊢
      rw [List.map_cons, List.sum_cons, add_left_comm, h4, h5, Finset.mul_sum,
        ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun ν _ => by ring
    · by_cases h4 : d' ν = 0
      · exact h2 ν fun h5 => hν (by dsimp only; rw [h5, h4]; ring)
      · exact .inr (g4 ν h4)
    · have h4 : d' ν = 0 := by
        by_contra h5
        have := g4 ν h5
        rw [hν] at this
        exact LowerB.irrefl this
      dsimp only
      rw [h3 ν hν, h4]; ring

omit [DecidableEq k] [Invertible q] he hN hW in
theorem le_of_Le {n : ℕ} {ν μ : Idx q n} (h : Le (rowsOf ν) (rowsOf μ).maya.bead) : ν ≤ μ := by
  rcases h with h | h
  · exact (rowsOf_injective (maya_injective (Maya.ext (congrFun h)))).le
  · exact (show toLex (rowsOf ν).len ≤ toLex (rowsOf μ).len from (lt_of_lowerB h).le)

omit he hN hW in
/-- Words of eigenvalues come from words of integers. -/
theorem exists_ints {n : ℕ} {w : ℕ → k} (h : ∀ l < n, w l ∈ Sm q B) :
    ∃ z : ℕ → ℤ, ∀ l < n, w l = qInt q (⅟q) (z l) := by
  have h1 : ∀ l, ∃ z : ℤ, l < n → w l = qInt q (⅟q) z := fun l => by
    by_cases hl : l < n
    · obtain ⟨z, -, hz⟩ := Finset.mem_image.1 (h l hl)
      exact ⟨z, fun _ => hz.symm⟩
    · exact ⟨0, fun h => absurd h hl⟩
  choose z hz using h1
  exact ⟨z, hz⟩

omit he hN hW in
/-- Away from the contents of the boxes that can be added or removed the beads agree. -/
theorem bead_eq_of_card {l : Rows} (hl : l.card ≤ B) {x : ℤ} (hx : B < x.natAbs) :
    l.maya.bead x = l.maya.bead (x + 1) := by
  have key : ∀ l : Rows, l.maya.bead x = false → l.maya.bead (x + 1) = true →
      x.natAbs < l.card := fun l h1 h2 => by
    rw [← ofDiagram_diagram l] at h1 h2
    obtain ⟨c, hc, rfl⟩ := QOU.Mathlib.corner_of_beads h1 h2
    exact QOU.Mathlib.natAbs_content_lt hc.1
  rcases h1 : l.maya.bead x with _ | _ <;> rcases h2 : l.maya.bead (x + 1) with _ | _
  · rfl
  · have := key l h1 h2; omega
  · obtain ⟨M, hM⟩ := Maya.exists_moves h1 h2
    obtain ⟨j, l', -, h3, rfl⟩ := exists_adds hM
    have := key l' hM.h1' hM.h2'
    rw [h3.card] at this
    omega
  · rfl

omit hW in
/-- A word with the letters `c = [z₀]` at the end comes from a word of integers of residue `i`. -/
theorem expands_apply {n m : ℕ} {z₀ : ℤ} (hz₀ : qInt q (⅟q) z₀ ∈ Sm q B)
    {w : ℕ → k} (hw : ∀ l, m ≤ l → l < n → w l = qInt q (⅟q) z₀) :
    (∃ z : ℕ → ℤ, (∀ l < n, w l = qInt q (⅟q) (z l)) ∧
      ∀ l, m ≤ l → l < n → (z l : ZMod e) = z₀) ∨
    ((∀ μ, Family.mult (Sm q B) N (Xm q) n μ w = 0) ∧
      (m ≤ n → ∀ ν, Family.mult (Sm q B) N (Xm q) m ν w = 0)) := by
  have F := isFamily (q := q) hN
  by_cases h : ∀ l < n, w l ∈ Sm q B
  · obtain ⟨z, hz⟩ := exists_ints h
    exact .inl ⟨z, hz, fun l h1 h2 => (qInt_eq_iff_cast he _ _).1 ((hz l h2).symm.trans
        (hw l h1 h2))⟩
  · push_neg at h
    obtain ⟨l, h1, h2⟩ := h
    refine .inr ⟨fun μ => ?_, fun hm ν => ?_⟩
    · by_contra h3; exact h2 (letter_mem h3 l h1)
    · by_contra h3
      refine h2 (letter_mem h3 l ?_)
      by_contra h4
      exact h2 (by rw [hw l (not_lt.1 h4) h1]; exact hz₀)

omit hW in
/-- The data of the label criterion at `μ`: the end of the string through `μ`, and the two
combinations. -/
theorem exists_sig {n : ℕ} (hn : n ≤ B) {z₀ : ℤ} (hz₀ : qInt q (⅟q) z₀ ∈ Sm q B) (μ : Idx q n) :
    ∃ σ : Σ m, Idx q m, σ.1 ≤ n ∧ Chain (z₀ : ZMod e) (rowsOf σ.2) (n - σ.1) (rowsOf μ) ∧
      (¬ ∃ l', Low l' (z₀ : ZMod e) (rowsOf σ.2)) ∧
      ∃ (A : Idx q n → ℤ) (A' : Idx q σ.1 → ℤ), (∀ ν, A ν ≠ 0 → ν ≤ μ) ∧ A' σ.2 ≠ 0 ∧
        (∀ w : ℕ → k, (∀ l, σ.1 ≤ l → l < n → w l = qInt q (⅟q) z₀) →
          ∑ ν, A ν * Family.mult (Sm q B) N (Xm q) n ν w = (n - σ.1).factorial *
            ∑ ν, A' ν * Family.mult (Sm q B) N (Xm q) σ.1 ν w) ∧
        (0 < σ.1 → ∀ w : ℕ → k, (∀ l, σ.1 - 1 ≤ l → l < n → w l = qInt q (⅟q) z₀) →
          ∑ ν, A ν * Family.mult (Sm q B) N (Xm q) n ν w = 0) := by
  have hW : ∀ x : ℤ, x.natAbs < B → x ∈ Finset.Icc (-(B : ℤ)) B := fun x hx =>
    Finset.mem_Icc.2 ⟨by omega, by omega⟩
  obtain ⟨a, l₀, L, L₀, h1, h2, h3, h4, h5, h6⟩ := exists_leading he.ne_one
    (Finset.Icc (-(B : ℤ)) B) (rowsOf μ) (z₀ : ZMod e) fun x hx =>
      bead_eq_of_card ((card_rowsOf μ).le.trans hn) (by
        by_contra h; exact hx (Finset.mem_Icc.2 ⟨by omega, by omega⟩))
  have h7 := h1.card
  rw [card_rowsOf] at h7
  obtain ⟨m, hm⟩ : ∃ m, l₀.card = m := ⟨_, rfl⟩
  rw [hm] at h7
  subst h7
  obtain ⟨κ, rfl⟩ := exists_rowsOf he hm
    ((h1.restricted_iff he.ne_one).2 (restricted_rowsOf he μ))
  obtain ⟨A, a1, a2, -⟩ := exists_expands_lead he hN hW hn _ L h3
  obtain ⟨A', b1, -, b3⟩ := exists_expands_lead he hN hW (show m ≤ B by omega) _ L₀ h4
  refine ⟨⟨m, κ⟩, Nat.le_add_right _ _, by rwa [Nat.add_sub_cancel_left], h2, A, A',
    fun ν hν => le_of_Le (a2 ν hν), by rw [b3 κ rfl]; exact one_ne_zero, fun w hw => ?_,
    fun h0 w hw => ?_⟩
  · dsimp only at hw ⊢
    rw [Nat.add_sub_cancel_left]
    rcases expands_apply he hN hz₀ hw with ⟨z, z1, z2⟩ | ⟨z1, z2⟩
    · have h8 := h5 m (fun l => (z l : ZMod e)) z2
      have h9 := a1 z
      have h10 := b1 z
      dsimp only at h9 h10
      rw [h9, h10] at h8
      rw [Finset.sum_congr rfl fun ν _ => by rw [Family.mult_congr z1], h8]
      congr 1
      exact Finset.sum_congr rfl fun ν _ => by
        rw [Family.mult_congr fun l hl => (z1 l (by omega)).symm]
    · simp only [z1, z2 (Nat.le_add_right _ _), Nat.cast_zero, mul_zero, Finset.sum_const_zero]
  · dsimp only at h0 hw ⊢
    rcases expands_apply he hN hz₀ hw with ⟨z, z1, z2⟩ | ⟨z1, -⟩
    · have h8 := h6 (m - 1) (fun l => (z l : ZMod e)) fun l h8 h9 => z2 l h8 (by omega)
      rw [show m - 1 + (a + 1) = m + a by omega] at h8
      have h9 := a1 z
      dsimp only at h9
      rw [h9] at h8
      rw [Finset.sum_congr rfl fun ν _ => by rw [Family.mult_congr z1], h8]
    · simp only [z1, Nat.cast_zero, mul_zero, Finset.sum_const_zero]

omit hW in
/-- **The top part of `D^μ` for the residue `i` is `D^λ`, with `λ` the start of the `i`-string
through `μ`.** -/
theorem isTopOf {n : ℕ} (hn : n ≤ B) {z₀ : ℤ} (hz₀ : qInt q (⅟q) z₀ ∈ Sm q B) {μ : Idx q n}
    {m a : ℕ} {κ : Idx q m} (h : Chain (z₀ : ZMod e) (rowsOf κ) a (rowsOf μ))
    (h0 : ¬ ∃ l', Low l' (z₀ : ZMod e) (rowsOf κ)) :
    Family.IsTopOf (Sm q B) N (Tm q) (Xm q) (qInt q (⅟q) z₀) n μ m κ := by
  have F := isFamily (q := q) hN
  choose σ s1 s2 s3 A A' s4 s5 s6 s7 using fun μ => exists_sig he hN hn hz₀ (n := n) μ
  have h1 := F.isTopOf_of_leading hn (adm_Sm _ hz₀) σ (fun μ μ' hμ => ?_) s1 A s4 A' s5 s6 s7 μ
  · obtain ⟨-, h3⟩ := h.unique_left he.ne_one h0 (s2 μ) (s3 μ)
    have h4 : (⟨m, κ⟩ : Σ m, Idx q m) = σ μ := by
      have h5 : m = (σ μ).1 := by rw [← card_rowsOf κ, h3, card_rowsOf]
      revert h3 h5
      generalize σ μ = s
      obtain ⟨m', κ'⟩ := s
      intro h3 h5
      change m = m' at h5
      subst h5
      rw [rowsOf_injective h3]
    rw [← h4] at h1
    exact h1
  · have h2 := s2 μ
    have h3 := s2 μ'
    rw [hμ] at h2
    exact rowsOf_injective (h2.unique h3)

omit hN hW in
/-- **The branching rule.** Let `μ` arise from `κ` by adding the good node of residue `i`. The
generalised eigenspace for the content `i` of the last Jucys–Murphy element on `D^μ` contains `D^κ`,
and `D^κ` is its only simple submodule on one strand less. -/
theorem branching {n : ℕ} {z : ℤ} {κ : Idx q n} {μ : Idx q (n + 1)}
    (h : Low (rowsOf κ) (z : ZMod e) (rowsOf μ)) :
    ∃ f : Dm q n κ →ₗ[k] Dm q (n + 1) μ, Function.Injective f ∧
      Eqv n (Tm q n κ) (Xm q n κ) (Tm q (n + 1) μ) (Xm q (n + 1) μ) f ∧
      LinearMap.range f ≤ (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z) ∧
      ∀ V, Simp n (Tm q (n + 1) μ) (Xm q (n + 1) μ) V →
        V ≤ (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z) → V = LinearMap.range f := by
  set B := max (n + 1) z.natAbs with hB
  have hz : qInt q (⅟q) z ∈ Sm q B :=
    Finset.mem_image.2 ⟨z, Finset.mem_Icc.2 ⟨by omega, by omega⟩, rfl⟩
  obtain ⟨N₀, hN₀⟩ := exists_length_bound B
  set N := max N₀ (Module.finrank k (Dm q (n + 1) μ))
  have hN := hN₀ N (le_max_left _ _)
  have F := isFamily (q := q) hN
  obtain ⟨⟨m, ν⟩, h1, h2, h3, -⟩ := exists_sig he hN (show n ≤ B by omega) hz κ
  have t := isTopOf he hN (show n ≤ B by omega) hz h2 h3
  have t' := isTopOf he hN (show n + 1 ≤ B by omega) hz (h2.succ h) h3
  obtain ⟨f, f1, f2, f3, f4⟩ := F.socle_label (show n + 1 ≤ B by omega) (adm_Sm _ hz) t' t
  have key : ∀ v, v ∈ (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z) ↔
      ((Xm q (n + 1) μ n - algebraMap k (Module.End k (Dm q (n + 1) μ)) (qInt q (⅟q) z)) ^ N) v
        = 0 := fun v => by
    rw [Algebra.algebraMap_eq_smul_one]
    refine ⟨fun hv => ?_, fun hv => (Module.End.mem_maxGenEigenspace _ _ _).2 ⟨N, hv⟩⟩
    rw [Module.End.maxGenEigenspace_eq_genEigenspace_finrank,
        Module.End.mem_genEigenspace_nat] at hv
    exact Module.End.pow_map_zero_of_le (le_max_right _ _) hv
  refine ⟨f, f1, f2, ?_, fun V hV hV' => f4 V hV fun v hv => (key v).1 (hV' hv)⟩
  rintro _ ⟨v, rfl⟩
  exact (key _).2 (f3 v)

omit hN hW in
/-- Without a good removable node of residue `i` the generalised eigenspace is `0`. -/
theorem branching_zero {n : ℕ} {z : ℤ} {μ : Idx q (n + 1)}
    (h : ¬ ∃ l, Low l (z : ZMod e) (rowsOf μ)) :
    (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z) = ⊥ := by
  set B := max (n + 1) z.natAbs with hB
  have hz : qInt q (⅟q) z ∈ Sm q B :=
    Finset.mem_image.2 ⟨z, Finset.mem_Icc.2 ⟨by omega, by omega⟩, rfl⟩
  obtain ⟨N, hN₀⟩ := exists_length_bound B
  have hN := hN₀ N le_rfl
  have F := isFamily (q := q) hN
  have t := isTopOf he hN (show n + 1 ≤ B by omega) hz (.zero : Chain (z : ZMod e) (rowsOf μ) 0 _) h
  refine (Submodule.eq_bot_iff _).2 fun v hv => ?_
  obtain ⟨m, hm⟩ := (Module.End.mem_maxGenEigenspace _ _ _).1 hv
  rw [← Algebra.algebraMap_eq_smul_one] at hm
  refine eq_zero_of_word (F.good (n + 1) (by omega) μ) (adm_Sm _ hz).sep (fun w hw => ?_) hm
  refine F.mult_isTopOf_zero (by omega) t (Nat.succ_pos n) fun l h1 h2 => ?_
  rw [show l = n by omega, hw]

omit hN hW in
/-- **`D^κ` lies in the eigenspace of `D^μ` for the residue `i` exactly when `κ = ẽ_i μ`.** -/
theorem branching_iff {n : ℕ} {z : ℤ} {κ : Idx q n} {μ : Idx q (n + 1)} :
    (∃ f : Dm q n κ →ₗ[k] Dm q (n + 1) μ, Function.Injective f ∧
      Eqv n (Tm q n κ) (Xm q n κ) (Tm q (n + 1) μ) (Xm q (n + 1) μ) f ∧
      LinearMap.range f ≤ (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z)) ↔
    Low (rowsOf κ) (z : ZMod e) (rowsOf μ) := by
  refine ⟨fun ⟨f, f1, f2, f3⟩ => ?_, fun h => ?_⟩
  · obtain ⟨N, hN⟩ := exists_length_bound (n + 1)
    have F := isFamily (q := q) (hN N le_rfl)
    have M := F.simp n (Nat.le_succ n) κ
    have h1 : Simp n (Tm q (n + 1) μ) (Xm q (n + 1) μ) (LinearMap.range f) :=
      M.map_top f1 f2
    by_cases h : ∃ l, Low l (z : ZMod e) (rowsOf μ)
    · obtain ⟨l, hl⟩ := h
      have hc : l.card = n := by
        obtain ⟨j, hj, -⟩ := id hl
        have := hj.card
        rw [card_rowsOf] at this
        omega
      obtain ⟨κ', rfl⟩ := exists_rowsOf he hc
        ((hl.restricted_iff he.ne_one).2 (restricted_rowsOf he μ))
      obtain ⟨g, g1, g2, -, g3⟩ := branching he hl
      have h2 := g3 _ h1 f3
      obtain rfl : κ = κ' := F.label n (Nat.le_succ n) κ κ' (exists_eqv_of_range f1 g1 f2 g2 h2)
      exact hl
    · exfalso
      rw [branching_zero he h, le_bot_iff] at f3
      exact h1.ne_bot f3
  · obtain ⟨f, f1, f2, f3, -⟩ := branching he h
    exact ⟨f, f1, f2, f3⟩

omit hN hW in
set_option maxHeartbeats 800000 in
-- the instances of the quotient modules `simpleHead` are unfolded in the statement
/-- **The branching rule for the modules `D^λ` of the algebras `H_{n+1}(q)` and `H_{n+2}(q)`**, for
restricted partitions `r` of `n + 1` and `p` of `n + 2` with `r = ẽ_i p`: `D^r` is the only simple
`H_{n+1}(q)`-submodule of the generalised eigenspace of the last Jucys–Murphy element on `D^p` for
the content `i`. -/
theorem branching_simpleHead {n : ℕ} {z : ℤ} {r : Nat.Partition (n + 1)} {p : Nat.Partition (n + 2)}
    (hr : MurphyRestricted.Restricted q r) (hp : MurphyRestricted.Restricted q p)
    (h : Low (ofDiagram (QOU.Mathlib.partitionShape r)) (z : ZMod e)
      (ofDiagram (QOU.Mathlib.partitionShape p))) :
    ∃ f : simpleHead k q r →ₗ[k] simpleHead k q p, Function.Injective f ∧
      Eqv (n + 1) (TT k q n (simpleHead k q r)) (LL k q n (simpleHead k q r))
        (TT k q (n + 1) (simpleHead k q p)) (LL k q (n + 1) (simpleHead k q p)) f ∧
      LinearMap.range f ≤ (LL k q (n + 1) (simpleHead k q p) (n + 1)).maxGenEigenspace
        (qInt q (⅟q) z) ∧
      ∀ V, Simp (n + 1) (TT k q (n + 1) (simpleHead k q p)) (LL k q (n + 1) (simpleHead k q p)) V →
        V ≤ (LL k q (n + 1) (simpleHead k q p) (n + 1)).maxGenEigenspace (qInt q (⅟q) z) →
        V = LinearMap.range f := by
  let κ : Idx q (n + 1) := ⟨r, hr⟩
  let μ : Idx q (n + 2) := ⟨p, hp⟩
  exact branching (n := n + 1) he (κ := κ) (μ := μ) h

omit he hN hW [DecidableEq k] in
/-- The modules of the family have no proper stable subspaces. -/
theorem simp_Dm : ∀ (n : ℕ) (μ : Idx q n), Simp n (Tm q n μ) (Xm q n μ) ⊤
  | 0, _ => ⟨stab_top, (top_ne_bot : (⊤ : Submodule k k) ≠ ⊥), fun V _ _ hV =>
      (eq_bot_or_eq_top (show Submodule k k from V)).resolve_left hV⟩
  | _ + 1, p => simp_simpleHead p.2

omit hN hW in
/-- **The modular branching rule** over a field with quantum characteristic `e` (`e = 0` stands for
`∞`). The labels at level `n` are the `e`-restricted partitions of `n`, two quantum integers agree
exactly when their arguments are congruent modulo `e`, and the modules are simple.
(1) If `κ` arises from `μ` by removing the good node of residue `i`, the `i`-restriction of `D^μ` has
exactly one simple submodule, and it is isomorphic to `D^κ`. (2) If there is no good node of residue
`i`, the `i`-restriction is `0`. (3) `D^κ` embeds into the `i`-restriction exactly when `κ` arises
from `μ` in this way. -/
theorem modular_branching_rule :
    (∀ (n : ℕ) (l : Rows), l.card = n ∧ Rows.Restricted e l ↔ ∃ μ : Idx q n, rowsOf μ = l) ∧
    (qInt q (⅟q) 0 = 0 ∧ (∀ z : ℤ, qInt q (⅟q) (z + 1) = 1 + q * qInt q (⅟q) z) ∧
      ∀ z z' : ℤ, qInt q (⅟q) z = qInt q (⅟q) z' ↔ (z : ZMod e) = z') ∧
    (∀ (n : ℕ) (μ : Idx q n), Simp n (Tm q n μ) (Xm q n μ) ⊤) ∧
    ∀ (n : ℕ) (z : ℤ) (μ : Idx q (n + 1)),
      (∀ κ : Idx q n, Low (rowsOf κ) (z : ZMod e) (rowsOf μ) →
        ∃ f : Dm q n κ →ₗ[k] Dm q (n + 1) μ, Function.Injective f ∧
          Eqv n (Tm q n κ) (Xm q n κ) (Tm q (n + 1) μ) (Xm q (n + 1) μ) f ∧
          ∀ V, (Simp n (Tm q (n + 1) μ) (Xm q (n + 1) μ) V ∧
            V ≤ (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z)) ↔ V = LinearMap.range f) ∧
      ((¬ ∃ l, Low l (z : ZMod e) (rowsOf μ)) →
        (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z) = ⊥) ∧
      ∀ κ : Idx q n, (∃ f : Dm q n κ →ₗ[k] Dm q (n + 1) μ, Function.Injective f ∧
          Eqv n (Tm q n κ) (Xm q n κ) (Tm q (n + 1) μ) (Xm q (n + 1) μ) f ∧
          LinearMap.range f ≤ (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z)) ↔
        Low (rowsOf κ) (z : ZMod e) (rowsOf μ) := by
  refine ⟨fun n l => ⟨fun h => exists_rowsOf he h.1 h.2, ?_⟩,
    ⟨qInt_zero, qInt_add_one (invOf_mul_self q), qInt_eq_iff_cast he⟩, simp_Dm, fun n z μ =>
    ⟨fun κ h => ?_, branching_zero he, fun κ => branching_iff he⟩⟩
  · rintro ⟨μ, rfl⟩
    exact ⟨card_rowsOf μ, restricted_rowsOf he μ⟩
  · obtain ⟨f, h1, h2, h3, h4⟩ := branching he h
    refine ⟨f, h1, h2, fun V => ⟨fun h => h4 V h.1 h.2, ?_⟩⟩
    rintro rfl
    exact ⟨(simp_Dm n κ).map_top h1 h2, h3⟩

end QOU.BraidKnot.MurphyContents
