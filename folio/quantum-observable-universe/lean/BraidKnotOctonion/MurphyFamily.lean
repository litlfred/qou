import BraidKnotOctonion.MurphyContentWords
import BraidKnotOctonion.MurphyStable
import HeckeTemperleyLieb.RowsOrder

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The simple modules of all Hecke algebras `H_n(q)` form a labelled family

Over a field with `q ≠ 0`, the labels at level `n` are the restricted partitions of `n`, and the
module with the label `λ` is `D^λ` (for `n = 0` the trivial module of the ground field).
`isFamily`: these modules form a `ModularBranching.Family`, for a set of eigenvalues and a
nilpotency bound that are large enough for the levels `n ≤ B`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyContents

open ModularBranching MisraMiwa MisraMiwa.Rows
open QOU.Hecke.IwahoriHecke QOU.Hecke QOU.Hecke.SymmetricCoxeter
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.MurphyCellular QOU.BraidKnot.MurphyGram QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.MurphySandwich

universe u

variable {k : Type u} [Field k]

/-- The labels at level `n`: the restricted partitions of `n`. -/
def Idx (q : k) : ℕ → Type
  | 0 => Unit
  | n + 1 => {p : Nat.Partition (n + 1) // MurphyRestricted.Restricted q p}

noncomputable instance (q : k) : ∀ n, Fintype (Idx q n)
  | 0 => inferInstanceAs (Fintype Unit)
  | n + 1 => Fintype.ofFinite {p : Nat.Partition (n + 1) // MurphyRestricted.Restricted q p}

/-- The row lengths of a label. -/
def rowsOf {q : k} : ∀ {n : ℕ}, Idx q n → Rows
  | 0, _ => Rows.empty
  | _ + 1, p => ofDiagram (QOU.Mathlib.partitionShape p.1)

theorem rowsOf_injective {q : k} : ∀ {n : ℕ}, Function.Injective (rowsOf (q := q) (n := n))
  | 0 => fun _ _ _ => rfl
  | _ + 1 => fun _ _ h => Subtype.ext
      (QOU.Mathlib.partitionShape_injective (equivDiagram.symm.injective h))

noncomputable instance (q : k) (n : ℕ) : LinearOrder (Idx q n) :=
  LinearOrder.lift' (fun μ => toLex (rowsOf μ).len) fun _ _ h =>
    rowsOf_injective (Rows.ext fun j => congrFun (toLex.injective h) j)

theorem card_rowsOf {q : k} : ∀ {n : ℕ} (μ : Idx q n), (rowsOf μ).card = n
  | 0, _ => card_empty
  | _ + 1, p => (card_ofDiagram _).trans (shape p.1).2

theorem exists_rowsOf {q : k} {e : ℕ} (he : MurphyRestricted.IsQChar q e) :
    ∀ {n : ℕ} {l : Rows}, l.card = n → Rows.Restricted e l → ∃ μ : Idx q n, rowsOf μ = l
  | 0, _, h, _ => ⟨(), (eq_empty_of_card h).symm⟩
  | n + 1, l, h, hr => by
    obtain ⟨p, hp⟩ := QOU.Mathlib.exists_partitionShape_eq l.diagram h
    have h1 : ofDiagram (QOU.Mathlib.partitionShape p) = l := by rw [hp, ofDiagram_diagram]
    refine ⟨⟨p, (MurphyRestricted.restricted_iff_reach he p).2 ?_⟩, h1⟩
    rw [Rows.reach_iff he.ne_one]
    exact h1 ▸ hr

theorem restricted_rowsOf {q : k} {e : ℕ} (he : MurphyRestricted.IsQChar q e) :
    ∀ {n : ℕ} (μ : Idx q n), Rows.Restricted e (rowsOf μ)
  | 0, _ => restricted_empty
  | _ + 1, p => (Rows.reach_iff he.ne_one).1 ((MurphyRestricted.restricted_iff_reach he p.1).1 p.2)

section Mod

variable (q : k) [Invertible q]

/-- The simple module with the label `μ`. -/
def Dm : ∀ n, Idx q n → Type u
  | 0, _ => k
  | _ + 1, p => simpleHead k q p.1

noncomputable instance : ∀ n μ, AddCommGroup (Dm q n μ)
  | 0, _ => inferInstanceAs (AddCommGroup k)
  | _ + 1, p => inferInstanceAs (AddCommGroup (simpleHead k q p.1))

noncomputable instance : ∀ n μ, Module k (Dm q n μ)
  | 0, _ => inferInstanceAs (Module k k)
  | _ + 1, p => inferInstanceAs (Module k (simpleHead k q p.1))

noncomputable instance : ∀ n μ, FiniteDimensional k (Dm q n μ)
  | 0, _ => inferInstanceAs (FiniteDimensional k k)
  | _ + 1, p => inferInstanceAs (FiniteDimensional k (simpleHead k q p.1))

/-- The generators. -/
noncomputable def Tm : ∀ n μ, ℕ → Module.End k (Dm q n μ)
  | 0, _ => 0
  | n + 1, p => TT k q n (simpleHead k q p.1)

/-- The Jucys–Murphy elements. -/
noncomputable def Xm : ∀ n μ, ℕ → Module.End k (Dm q n μ)
  | 0, _ => 0
  | n + 1, p => LL k q n (simpleHead k q p.1)

/-- The eigenvalues for the levels `n ≤ B`. -/
noncomputable def Sm [DecidableEq k] (B : ℕ) : Finset k :=
  (Finset.Icc (-(B : ℤ)) B).image fun z => qInt q (⅟q) z

variable {q}

theorem isAffine_Dm : ∀ n μ, IsAffine q n (Tm q n μ) (Xm q n μ)
  | 0, _ => by constructor <;> intros <;> omega
  | _ + 1, p => isAffine (simpleHead k q p.1)

variable [DecidableEq k]

theorem cont_mem {B n : ℕ} (hn : n + 1 ≤ B) (p : Nat.Partition (n + 1))
    (s : QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)) {l : ℕ} (hl : l < n + 1) :
    cont k q p s l ∈ Sm q B := by
  have hcard : (QOU.Mathlib.partitionShape p).cells.card = n + 1 := (shape p).2
  obtain ⟨c, hc, h2⟩ := s.bijOn.surjOn (show l + 1 ∈ Set.Icc 1 _ from ⟨by omega, by omega⟩)
  have hc' : c ∈ QOU.Mathlib.partitionShape p := (YoungDiagram.mem_cells _).1 hc
  have h3 : s.entry c.1 c.2 = l + 1 := h2
  have h4 := cont_eq (K := k) (q := q) p s hc'
  rw [h3, Nat.add_sub_cancel] at h4
  have h5 := QOU.Mathlib.natAbs_content_lt hc'
  exact Finset.mem_image.2 ⟨_, Finset.mem_Icc.2 ⟨by omega, by omega⟩, h4.symm⟩

theorem good_cell {B N n : ℕ} (hn : n + 1 ≤ B) (hN : ∀ n < B, ∀ (p : Nat.Partition (n + 1)) s,
    (permCoxeterSystem n).length (dS p s) < N) (p : Nat.Partition (n + 1)) :
    Good (Sm q B) N (LL k q n (cellModule k q p)) (n + 1) :=
  good_cellModule p (fun s _ hl => cont_mem hn p s hl) (hN n hn p)

theorem exists_length_bound (B : ℕ) : ∃ N₀, ∀ N ≥ N₀, ∀ n < B, ∀ (p : Nat.Partition (n + 1)) s,
    (permCoxeterSystem n).length (dS p s) < N := by
  induction B with
  | zero => exact ⟨0, fun _ _ n hn => absurd hn (Nat.not_lt_zero n)⟩
  | succ B ih =>
    obtain ⟨N₀, h⟩ := ih
    let f : (Σ p : Nat.Partition (B + 1),
      QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)) → ℕ :=
      fun x => (permCoxeterSystem B).length (dS x.1 x.2)
    refine ⟨max N₀ (Finset.univ.sup f + 1), fun N hN n hn p s => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hn with h1 | rfl
    · exact h N (le_trans (le_max_left _ _) hN) n h1 p s
    · have h2 : f ⟨p, s⟩ ≤ _ := Finset.le_sup (Finset.mem_univ _)
      have h3 := le_trans (le_max_right N₀ _) hN
      exact lt_of_lt_of_le (Nat.lt_succ_of_le h2) h3

theorem unit_Sm {B : ℕ} : ∀ c ∈ Sm q B, 1 + (q - 1) * c ≠ 0 := by
  intro c hc
  obtain ⟨z, -, rfl⟩ := Finset.mem_image.1 hc
  exact (isUnit_one_add_mul_qInt (invOf_mul_self q) z).ne_zero

theorem adm_Sm {B : ℕ} (c : k) (hc : c ∈ Sm q B) : Adm (Sm q B) q c :=
  ⟨(unit_Sm c hc).isUnit, Separated.sep c hc⟩

omit [DecidableEq k] in
/-- A line is the image of the module at level `0`. -/
theorem exists_line {M : Type*} [AddCommGroup M] [Module k M] {T x : ℕ → Module.End k M}
    {L : Submodule k M} (h : Simp 0 T x L) :
    ∃ f : k →ₗ[k] M, Function.Injective f ∧ LinearMap.range f = L := by
  obtain ⟨v, hv, h0⟩ := L.exists_mem_ne_zero_of_ne_bot h.ne_bot
  refine ⟨LinearMap.toSpanSingleton k M v, smul_left_injective k h0, ?_⟩
  rw [LinearMap.range_toSpanSingleton]
  refine h.eq _ ((Submodule.span_singleton_le_iff_mem _ _).2 hv)
    ⟨fun j hj => absurd hj (Nat.not_lt_zero _), fun l hl => absurd hl (Nat.not_lt_zero _)⟩ ?_
  rwa [Ne, Submodule.span_singleton_eq_bot]

/-- **The modules `D^λ` form a labelled family.** -/
theorem isFamily {B N : ℕ} (hN : ∀ n < B, ∀ (p : Nat.Partition (n + 1)) s,
    (permCoxeterSystem n).length (dS p s) < N) :
    Family q (Sm q B) N B (Idx q) (Dm q) (Tm q) (Xm q) where
  aff n _ μ := isAffine_Dm n μ
  good n hn μ := by
    cases n with
    | zero => exact ⟨fun i hi => absurd hi (Nat.not_lt_zero i), fun i hi => absurd hi
        (Nat.not_lt_zero i)⟩
    | succ n => exact good_quotient (good_cell hn hN μ.1) (radical k q μ.1)
  simp n _ μ := by
    cases n with
    | zero =>
      refine ⟨stab_top, (top_ne_bot : (⊤ : Submodule k k) ≠ ⊥), fun V _ _ hV => ?_⟩
      exact (eq_bot_or_eq_top (show Submodule k k from V)).resolve_left hV
    | succ n => exact simp_simpleHead μ.2
  label n _ μ ν h := by
    cases n with
    | zero => rfl
    | succ n =>
      obtain ⟨f, hf⟩ := h
      exact Subtype.ext (label_simpleHead μ.2 ν.2
        (exists_equiv_of_gen (q := q) (n := n) (M := simpleHead k q μ.1) (M' := simpleHead k q ν.1)
          f fun j hj => hf.T j (by omega)))
  sub n _ μ m hm L hL := by
    cases m with
    | zero =>
      obtain ⟨f, h1, h2⟩ := exists_line hL
      exact ⟨(), f, h1, ⟨fun j hj => absurd hj (Nat.not_lt_zero _),
        fun l hl => absurd hl (Nat.not_lt_zero _)⟩, h2⟩
    | succ m =>
      cases n with
      | zero => omega
      | succ n =>
        obtain ⟨ν, h1, h2⟩ := exists_simpleHead_of_simp (M := simpleHead k q μ.1) (by omega) hL
        exact ⟨⟨ν, h1⟩, h2⟩
  zero := inferInstanceAs (Subsingleton Unit)
  unit := fun c hc => (unit_Sm c hc).isUnit

end Mod

end QOU.BraidKnot.MurphyContents
