/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Zorn
import Mathlib.Tactic

/-!
# Completeness of the bounded observational predicate calculus

Formulas are built from uninterpreted atomic observations `a : 𝔸`, `⊥`, implication, and a
quantifier over the points of a finite admissible stage `adm`. `Derives adm Γ φ` is natural
deduction from an arbitrary set `Γ` of hypotheses: the rules for `⇒`, proof by contradiction, and
the introduction and elimination rules of the bounded quantifier. No rule refers to truth values.

* `derives_iff_entails`: `Γ ⊢ φ` exactly when every valuation of the atoms that makes `Γ` true makes
  `φ` true. This is Gödel's completeness theorem for the bounded calculus, for arbitrary `Γ`.
* `entails_compact`: a consequence of `Γ` is a consequence of a finite part of `Γ`.
* `not_derives_bot_iff`: `Γ` is consistent exactly when it has a model.
* `derives_comap_iff`: pulling the quantifiers back along a map of stages with
  `π (adm') = adm` is a conservative extension.
-/

set_option autoImplicit false

namespace QOU.Information.BoundedCompleteness

universe u v w

/-- Formulas over atoms `𝔸` with quantifiers over points of `S`. -/
inductive Form (𝔸 : Type u) (S : Type v) : Type (max u v)
  | atom (a : 𝔸) : Form 𝔸 S
  | bot : Form 𝔸 S
  | imp (φ ψ : Form 𝔸 S) : Form 𝔸 S
  | all (body : S → Form 𝔸 S) : Form 𝔸 S

namespace Form

variable {𝔸 : Type u} {S : Type v} {S' : Type w}

/-- Negation. -/
def neg (φ : Form 𝔸 S) : Form 𝔸 S := imp φ bot

/-- Truth of a formula under a valuation of the atoms, quantifiers ranging over `adm`. -/
def Holds (adm : Finset S) (v : 𝔸 → Prop) : Form 𝔸 S → Prop
  | atom a => v a
  | bot => False
  | imp φ ψ => φ.Holds adm v → ψ.Holds adm v
  | all body => ∀ t ∈ adm, (body t).Holds adm v

/-- Pull the quantifiers back along a map of stages. -/
def comap (π : S' → S) : Form 𝔸 S → Form 𝔸 S'
  | atom a => atom a
  | bot => bot
  | imp φ ψ => imp (φ.comap π) (ψ.comap π)
  | all body => all fun t => (body (π t)).comap π

theorem holds_comap [DecidableEq S] {π : S' → S} {adm' : Finset S'} {adm : Finset S}
    (h : adm'.image π = adm) (v : 𝔸 → Prop) (φ : Form 𝔸 S) :
    (φ.comap π).Holds adm' v ↔ φ.Holds adm v := by
  subst h
  induction φ with
  | atom a => exact Iff.rfl
  | bot => exact Iff.rfl
  | imp φ ψ ih₁ ih₂ => exact imp_congr ih₁ ih₂
  | all body ih =>
    simp only [comap, Holds, Finset.forall_mem_image]
    exact forall₂_congr fun t _ => ih (π t)

end Form

open Form

variable {𝔸 : Type u} {S : Type v} {S' : Type w}

/-- **Natural deduction for the bounded calculus.** -/
inductive Derives (adm : Finset S) : Set (Form 𝔸 S) → Form 𝔸 S → Prop
  | hyp {Γ : Set (Form 𝔸 S)} {φ : Form 𝔸 S} (h : φ ∈ Γ) : Derives adm Γ φ
  | imp_intro {Γ : Set (Form 𝔸 S)} {φ ψ : Form 𝔸 S} (h : Derives adm (insert φ Γ) ψ) :
      Derives adm Γ (imp φ ψ)
  | imp_elim {Γ : Set (Form 𝔸 S)} {φ ψ : Form 𝔸 S} (h : Derives adm Γ (imp φ ψ))
      (h' : Derives adm Γ φ) : Derives adm Γ ψ
  | by_contra {Γ : Set (Form 𝔸 S)} {φ : Form 𝔸 S} (h : Derives adm (insert φ.neg Γ) bot) :
      Derives adm Γ φ
  | all_intro {Γ : Set (Form 𝔸 S)} {body : S → Form 𝔸 S}
      (h : ∀ t ∈ adm, Derives adm Γ (body t)) : Derives adm Γ (all body)
  | all_elim {Γ : Set (Form 𝔸 S)} {body : S → Form 𝔸 S} {t : S} (ht : t ∈ adm)
      (h : Derives adm Γ (all body)) : Derives adm Γ (body t)

/-- Semantic consequence over the stage `adm`. -/
def Entails (adm : Finset S) (Γ : Set (Form 𝔸 S)) (φ : Form 𝔸 S) : Prop :=
  ∀ v : 𝔸 → Prop, (∀ γ ∈ Γ, γ.Holds adm v) → φ.Holds adm v

variable {adm : Finset S} {Γ Δ : Set (Form 𝔸 S)} {φ ψ : Form 𝔸 S}

theorem Derives.mono (h : Derives adm Γ φ) : ∀ {Δ : Set (Form 𝔸 S)}, Γ ⊆ Δ → Derives adm Δ φ := by
  induction h with
  | hyp h => exact fun hs => .hyp (hs h)
  | imp_intro _ ih => exact fun hs => .imp_intro (ih (Set.insert_subset_insert hs))
  | imp_elim _ _ ih ih' => exact fun hs => .imp_elim (ih hs) (ih' hs)
  | by_contra _ ih => exact fun hs => .by_contra (ih (Set.insert_subset_insert hs))
  | all_intro _ ih => exact fun hs => .all_intro fun t ht => ih t ht hs
  | all_elim ht _ ih => exact fun hs => .all_elim ht (ih hs)

/-- **Soundness.** -/
theorem Derives.sound (h : Derives adm Γ φ) : Entails adm Γ φ := by
  induction h with
  | hyp h => exact fun v hv => hv _ h
  | imp_intro _ ih =>
    exact fun v hv hφ => ih v fun γ hγ => hγ.elim (fun e => e ▸ hφ) (hv γ)
  | imp_elim _ _ ih ih' => exact fun v hv => ih v hv (ih' v hv)
  | by_contra _ ih =>
    exact fun v hv => Classical.byContradiction fun hφ =>
      ih v fun γ hγ => hγ.elim (fun e => e ▸ hφ) (hv γ)
  | all_intro _ ih => exact fun v hv t ht => ih t ht v hv
  | all_elim ht _ ih => exact fun v hv => ih v hv _ ht

/-- A derivation uses finitely many hypotheses. -/
theorem Derives.exists_finite (h : Derives adm Γ φ) :
    ∃ Δ : Set (Form 𝔸 S), Δ.Finite ∧ Δ ⊆ Γ ∧ Derives adm Δ φ := by
  have discharge {Γ : Set (Form 𝔸 S)} {χ ρ : Form 𝔸 S}
      (ih : ∃ Δ : Set (Form 𝔸 S), Δ.Finite ∧ Δ ⊆ insert χ Γ ∧ Derives adm Δ ρ) :
      ∃ Δ : Set (Form 𝔸 S), Δ.Finite ∧ Δ ⊆ Γ ∧ Derives adm (insert χ Δ) ρ := by
    obtain ⟨Δ, hf, hs, hd⟩ := ih
    refine ⟨Δ \ {χ}, hf.diff, fun x hx => (hs hx.1).resolve_left hx.2, hd.mono fun x hx => ?_⟩
    by_cases e : x = χ
    · exact Or.inl e
    · exact Or.inr ⟨hx, e⟩
  induction h with
  | @hyp _ φ h =>
    exact ⟨{φ}, Set.finite_singleton _, Set.singleton_subset_iff.2 h, .hyp rfl⟩
  | imp_intro _ ih =>
    obtain ⟨Δ, hf, hs, hd⟩ := discharge ih
    exact ⟨Δ, hf, hs, .imp_intro hd⟩
  | imp_elim _ _ ih ih' =>
    obtain ⟨Δ, hf, hs, hd⟩ := ih
    obtain ⟨Δ', hf', hs', hd'⟩ := ih'
    exact ⟨Δ ∪ Δ', hf.union hf', Set.union_subset hs hs',
      .imp_elim (hd.mono Set.subset_union_left) (hd'.mono Set.subset_union_right)⟩
  | by_contra _ ih =>
    obtain ⟨Δ, hf, hs, hd⟩ := discharge ih
    exact ⟨Δ, hf, hs, .by_contra hd⟩
  | all_intro _ ih =>
    choose! D hf hs hd using ih
    exact ⟨⋃ t ∈ adm, D t, adm.finite_toSet.biUnion hf, Set.iUnion₂_subset hs,
      .all_intro fun t ht => (hd t ht).mono (Set.subset_biUnion_of_mem (u := D) ht)⟩
  | all_elim ht _ ih =>
    obtain ⟨Δ, hf, hs, hd⟩ := ih
    exact ⟨Δ, hf, hs, .all_elim ht hd⟩

/-- `Γ` derives no contradiction. -/
def Consistent (adm : Finset S) (Γ : Set (Form 𝔸 S)) : Prop := ¬ Derives adm Γ bot

/-- **Lindenbaum's lemma.** A consistent set lies in a maximal consistent set. -/
theorem exists_maximal (h : Consistent adm Γ) :
    ∃ M, Γ ⊆ M ∧ Maximal (Consistent adm) M := by
  refine zorn_subset_nonempty {Δ | Consistent adm Δ} (fun c hc hchain hne => ?_) Γ h
  refine ⟨⋃₀ c, fun hbot => ?_, fun s hs => Set.subset_sUnion_of_mem hs⟩
  obtain ⟨Δ, hf, hs, hd⟩ := hbot.exists_finite
  obtain ⟨M, hM, hΔM⟩ := hchain.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hne hf hs
  exact hc hM (hd.mono hΔM)

section Maximal

variable {M : Set (Form 𝔸 S)} (hM : Maximal (Consistent adm) M)
include hM

theorem mem_of_derives (h : Derives adm M φ) : φ ∈ M := by
  refine hM.2 (y := insert φ M) (fun hbot => hM.1 ?_) (Set.subset_insert _ _) (Or.inl rfl)
  exact .imp_elim (.imp_intro hbot) h

theorem mem_or_neg_mem (φ : Form 𝔸 S) : φ ∈ M ∨ φ.neg ∈ M := by
  by_cases h : Derives adm (insert φ M) bot
  · exact .inr (mem_of_derives hM (.imp_intro h))
  · exact .inl (hM.2 h (Set.subset_insert _ _) (Or.inl rfl))

/-- **Truth lemma.** A maximal consistent set consists of the formulas true under its atoms. -/
theorem holds_iff_mem (φ : Form 𝔸 S) : φ.Holds adm (fun a => atom a ∈ M) ↔ φ ∈ M := by
  induction φ with
  | atom a => exact Iff.rfl
  | bot => exact ⟨False.elim, fun h => hM.1 (.hyp h)⟩
  | imp φ ψ ih₁ ih₂ =>
    refine ⟨fun h => ?_, fun h hφ => ih₂.2 (mem_of_derives hM (.imp_elim (.hyp h)
      (.hyp (ih₁.1 hφ))))⟩
    rcases mem_or_neg_mem hM φ with hφ | hφ
    · exact mem_of_derives hM (.imp_intro (.hyp (Or.inr (ih₂.1 (h (ih₁.2 hφ))))))
    · refine mem_of_derives hM (.imp_intro (.by_contra ?_))
      exact .imp_elim (.hyp (Or.inr (Or.inr hφ))) (.hyp (Or.inr (Or.inl rfl)))
  | all body ih =>
    exact ⟨fun h => mem_of_derives hM (.all_intro fun t ht => .hyp ((ih t).1 (h t ht))),
      fun h t ht => (ih t).2 (mem_of_derives hM (.all_elim ht (.hyp h)))⟩

end Maximal

/-- **Completeness** (Gödel 1930, for the bounded calculus and arbitrary hypotheses). Syntactic
derivability is semantic consequence. -/
theorem derives_iff_entails : Derives adm Γ φ ↔ Entails adm Γ φ := by
  refine ⟨Derives.sound, fun h => Classical.byContradiction fun hn => ?_⟩
  obtain ⟨M, hΓ, hM⟩ := exists_maximal (Γ := insert φ.neg Γ) fun hb => hn (.by_contra hb)
  have hv := h (fun a => atom a ∈ M) fun γ hγ => (holds_iff_mem hM γ).2 (hΓ (Or.inr hγ))
  exact hM.1 (.imp_elim (.hyp (hΓ (Or.inl rfl))) (.hyp ((holds_iff_mem hM φ).1 hv)))

/-- A set of formulas is consistent exactly when it has a model. -/
theorem not_derives_bot_iff :
    ¬ Derives adm Γ bot ↔ ∃ v : 𝔸 → Prop, ∀ γ ∈ Γ, γ.Holds adm v := by
  rw [derives_iff_entails]
  simp only [Entails, Holds, not_forall]
  exact exists_congr fun v => by simp

/-- **Compactness.** -/
theorem entails_compact (h : Entails adm Γ φ) :
    ∃ Δ : Set (Form 𝔸 S), Δ.Finite ∧ Δ ⊆ Γ ∧ Entails adm Δ φ := by
  obtain ⟨Δ, hf, hs, hd⟩ := (derives_iff_entails.2 h).exists_finite
  exact ⟨Δ, hf, hs, hd.sound⟩

/-- **Conservative extension.** If `π` maps the finer stage onto the coarser one, a formula is
derivable at the coarser stage exactly when its pullback is derivable at the finer one. -/
theorem derives_comap_iff [DecidableEq S] {π : S' → S} {adm' : Finset S'}
    (h : adm'.image π = adm) :
    Derives adm' (Form.comap π '' Γ) (φ.comap π) ↔ Derives adm Γ φ := by
  simp only [derives_iff_entails, Entails, Set.forall_mem_image, holds_comap h]

end QOU.Information.BoundedCompleteness
