import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic

/-!
# Kirby moves and the signature `b₊`, `b₋`, basis-free

Bean `rtkb` (RT-3), companion of `KirbyLinkingMatrix`. The Reshetikhin–Turaev surgery sum is
normalised by `κ^{-σ(L)}`, where `σ = b₊ − b₋` is the signature of the linking form
(Reshetikhin–Turaev 1991, §3; Turaev 1994, II.2). This file tracks `b₊` and `b₋` through the two
Kirby moves, with no basis.

Let `K` be a linearly ordered field and `V` a finite-dimensional `K`-module. For a function
`Q : V → K` (the quadratic form `v ↦ ⟨v, v⟩` of the linking form, in the use), the
**positive index** `posIndex Q` is the largest dimension of a subspace on which `Q` is positive
off `0`. This is Sylvester's characterisation of `b₊` (Sylvester 1852; Lam 2005, Ch. II,
§4); `negIndex Q = posIndex (−Q)` is `b₋`.

* `K2` handle slide: the new linking form is the old one pulled back along a linear automorphism of
  the lattice (`KirbyLinkingMatrix.handleSlide`, congruence by a transvection). `posIndex_comp`
  and `negIndex_comp`: precomposing with any linear automorphism keeps `b₊` and `b₋`.
* `K1` blow-up: the new linking form is the orthogonal sum with the line `(ε)`
  (`KirbyLinkingMatrix.blowUp`), i.e. `Q'(v, t) = Q v + ε t²` on `V × K`.
  `posIndex_blowUp`: `b₊` grows by `1` exactly when `0 < ε`; `negIndex_blowUp`: `b₋` grows by
  `1` exactly when `ε < 0`. So `σ` changes by the sign of the blow-up, the change `κ^{-σ}` absorbs.

Scope: the identification of `posIndex` with the number of positive entries of a diagonalisation
(the counting half of Sylvester's law) is not proved here and is not used.
`RTKirbyInvariance` for arbitrary surgery links (bean `rttg`) is not touched.

-- Ref: [sylvester1852] J. J. Sylvester, Phil. Mag. 4 (1852) 138–142, https://doi.org/10.1080/14786445208647087
-- Ref: [lam2005] T. Y. Lam, Introduction to Quadratic Forms over Fields, AMS GSM 67, 2005, Ch. II
-- Ref: [reshetikhinturaev1991] N. Reshetikhin, V. Turaev, Invent. Math. 103 (1991) 547–597, https://doi.org/10.1007/BF01239527
-/

set_option linter.unusedSectionVars false

namespace QOU.BraidKnot.Kirby.Signature

open Module

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- `W` is a positive subspace for `Q`: `Q` is positive on `W` off `0`. -/
def IsPos {U : Type*} [AddCommGroup U] [Module K U] (Q : U → K) (W : Submodule K U) : Prop :=
  ∀ v ∈ W, v ≠ 0 → 0 < Q v

/-- The **positive index** `b₊`: the largest dimension of a positive subspace. -/
noncomputable def posIndex (Q : V → K) : ℕ :=
  sSup {n | ∃ W : Submodule K V, IsPos Q W ∧ finrank K W = n}

/-- The **negative index** `b₋ = posIndex (−Q)`. -/
noncomputable def negIndex (Q : V → K) : ℕ := posIndex (-Q)

lemma bdd (Q : V → K) : BddAbove {n | ∃ W : Submodule K V, IsPos Q W ∧ finrank K W = n} := by
  refine ⟨finrank K V, ?_⟩
  rintro n ⟨W, -, rfl⟩
  exact Submodule.finrank_le W

lemma nonempty (Q : V → K) : {n | ∃ W : Submodule K V, IsPos Q W ∧ finrank K W = n}.Nonempty :=
  ⟨0, ⊥, fun _ hv hv0 => absurd ((Submodule.mem_bot K).1 hv) hv0, finrank_bot K _⟩

lemma le_posIndex {Q : V → K} {W : Submodule K V} (hW : IsPos Q W) : finrank K W ≤ posIndex Q :=
  le_csSup (bdd Q) ⟨W, hW, rfl⟩

lemma posIndex_le {Q : V → K} {n : ℕ} (h : ∀ W : Submodule K V, IsPos Q W → finrank K W ≤ n) :
    posIndex Q ≤ n :=
  csSup_le (nonempty Q) (by rintro m ⟨W, hW, rfl⟩; exact h W hW)

lemma exists_posIndex (Q : V → K) : ∃ W : Submodule K V, IsPos Q W ∧ finrank K W = posIndex Q :=
  Nat.sSup_mem (nonempty Q) (bdd Q)

/-! ### Linear automorphisms (`K2` handle slide) -/

lemma posIndex_comp_le (Q : V → K) (e : V ≃ₗ[K] V) : posIndex (Q ∘ e) ≤ posIndex Q := by
  apply posIndex_le
  intro W hW
  have hmap : IsPos Q (W.map (e : V →ₗ[K] V)) := by
    rintro u ⟨w, hw, rfl⟩ hu0
    have hw0 : w ≠ 0 := by rintro rfl; exact hu0 (map_zero _)
    exact hW w hw hw0
  calc finrank K W = finrank K (W.map (e : V →ₗ[K] V)) := (LinearEquiv.finrank_map_eq e W).symm
    _ ≤ posIndex Q := le_posIndex hmap

/-- `b₊` is unchanged by precomposition with a linear automorphism. -/
theorem posIndex_comp (Q : V → K) (e : V ≃ₗ[K] V) : posIndex (Q ∘ e) = posIndex Q := by
  refine le_antisymm (posIndex_comp_le Q e) ?_
  have h := posIndex_comp_le (Q ∘ e) e.symm
  have : (Q ∘ e) ∘ e.symm = Q := by ext v; simp
  rwa [this] at h

/-- `b₋` is unchanged by precomposition with a linear automorphism. -/
theorem negIndex_comp (Q : V → K) (e : V ≃ₗ[K] V) : negIndex (Q ∘ e) = negIndex Q := by
  unfold negIndex
  rw [← posIndex_comp (-Q) e]
  rfl

/-! ### Orthogonal sum with a line (`K1` blow-up) -/

section BlowUp

variable (Q : V → K) (ε : K)

/-- The blown-up form `Q'(v, t) = Q v + ε t²` on `V × K`. -/
def blowUp (x : V × K) : K := Q x.1 + ε * x.2 ^ 2

lemma blowUp_neg : -blowUp Q ε = blowUp (-Q) (-ε) := by
  ext x; simp [blowUp]; ring

/-- Upper bound: a positive subspace of the blow-up loses at most the new coordinate. -/
lemma finrank_le_of_isPos_blowUp (hQ0 : Q 0 = 0) {W : Submodule K (V × K)}
    (hW : IsPos (blowUp Q ε) W) : finrank K W ≤ posIndex Q + if 0 < ε then 1 else 0 := by
  split_ifs with he
  · -- the part of `W` with zero new coordinate embeds positively
    let N := LinearMap.ker (LinearMap.snd K V K)
    let W' := W ⊓ N
    let g : W' →ₗ[K] V := LinearMap.fst K V K ∘ₗ W'.subtype
    have hg : Function.Injective g := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      have h2 : x.1.2 = 0 := (Submodule.mem_inf.1 x.2).2
      exact Subtype.ext (Prod.ext hx h2)
    have hpos : IsPos Q (LinearMap.range g) := by
      rintro u ⟨x, rfl⟩ hu
      have hx0 : x.1 ≠ 0 := by intro h; apply hu; simp [g, h]
      have h2 : x.1.2 = 0 := (Submodule.mem_inf.1 x.2).2
      have := hW _ (Submodule.mem_inf.1 x.2).1 hx0
      simpa [blowUp, h2, g] using this
    have hk : finrank K W' ≤ posIndex Q := by
      rw [← LinearMap.finrank_range_of_inj hg]; exact le_posIndex hpos
    have hsurj : LinearMap.range (LinearMap.snd K V K) = ⊤ :=
      LinearMap.range_eq_top.2 fun t => ⟨(0, t), rfl⟩
    have hN := LinearMap.finrank_range_add_finrank_ker (LinearMap.snd K V K)
    rw [hsurj, finrank_top, Module.finrank_self] at hN
    change 1 + finrank K N = finrank K (V × K) at hN
    have hsi := Submodule.finrank_sup_add_finrank_inf_eq W N
    have hle : finrank K ↥(W ⊔ N) ≤ finrank K (V × K) := Submodule.finrank_le _
    change finrank K ↥(W ⊔ N) + finrank K W' = _ at hsi
    omega
  · -- the projection to `V` is injective and positive
    have he' : ε ≤ 0 := not_lt.1 he
    let g : W →ₗ[K] V := LinearMap.fst K V K ∘ₗ W.subtype
    have hq : ∀ x : W, blowUp Q ε x.1 ≤ Q (g x) := by
      intro x
      have : ε * x.1.2 ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg he' (sq_nonneg _)
      change Q x.1.1 + ε * x.1.2 ^ 2 ≤ Q x.1.1
      linarith
    have hg : Function.Injective g := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      by_contra hne
      have hx0 : x.1 ≠ 0 := fun h => hne (Subtype.ext h)
      have := (hW _ x.2 hx0).trans_le (hq x)
      rw [hx, hQ0] at this
      exact lt_irrefl _ this
    have hpos : IsPos Q (LinearMap.range g) := by
      rintro u ⟨x, rfl⟩ hu
      have hx0 : x.1 ≠ 0 := by intro h; apply hu; simp [g, h]
      exact (hW _ x.2 hx0).trans_le (hq x)
    rw [← LinearMap.finrank_range_of_inj hg, add_zero]; exact le_posIndex hpos

/-- Lower bound: a positive subspace of `Q` extends, and gains the new coordinate if `0 < ε`. -/
lemma le_posIndex_blowUp (hQ0 : Q 0 = 0) :
    posIndex Q + (if 0 < ε then 1 else 0) ≤ posIndex (blowUp Q ε) := by
  obtain ⟨W, hW, hWr⟩ := exists_posIndex Q
  let W1 := W.map (LinearMap.inl K V K)
  have hW1r : finrank K W1 = finrank K W :=
    (Submodule.equivMapOfInjective _ LinearMap.inl_injective W).finrank_eq.symm
  split_ifs with he
  · let es : V × K := (0, 1)
    have hes : es ≠ 0 := by simp [es]
    have hdisj : W1 ⊓ (K ∙ es) = ⊥ := by
      rw [eq_bot_iff]
      rintro v ⟨⟨u, -, rfl⟩, hv⟩
      obtain ⟨t, ht⟩ := Submodule.mem_span_singleton.1 hv
      have h1 := congrArg Prod.fst ht
      have h2 := congrArg Prod.snd ht
      simp [es] at h1 h2
      rw [Submodule.mem_bot, ← ht, h2, zero_smul]
    have hpos : IsPos (blowUp Q ε) (W1 ⊔ (K ∙ es)) := by
      intro v hv hv0
      obtain ⟨y, ⟨u, hu, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.1 hv
      obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.1 hz
      have hv' : LinearMap.inl K V K u + t • es = (u, t) := by simp [es]
      rw [hv'] at hv0 ⊢
      simp only [blowUp]
      by_cases hu0 : u = 0
      · subst hu0
        have ht : t ≠ 0 := by rintro rfl; exact hv0 rfl
        rw [hQ0, zero_add]
        exact mul_pos he (lt_of_le_of_ne (sq_nonneg t) (Ne.symm (pow_ne_zero 2 ht)))
      · have := hW u hu hu0
        nlinarith [sq_nonneg t]
    have hfin := Submodule.finrank_sup_add_finrank_inf_eq W1 (K ∙ es)
    rw [hdisj, finrank_bot, add_zero, finrank_span_singleton hes, hW1r, hWr] at hfin
    rw [← hfin]; exact le_posIndex hpos
  · have hpos : IsPos (blowUp Q ε) W1 := by
      rintro v ⟨u, hu, rfl⟩ hv0
      have hu0 : u ≠ 0 := by rintro rfl; exact hv0 (map_zero _)
      simpa [blowUp] using hW u hu hu0
    rw [add_zero, ← hWr, ← hW1r]; exact le_posIndex hpos

/-- **`K1` blow-up on `b₊`**: the orthogonal sum with `(ε)` adds `1` to `b₊` exactly when
`0 < ε`. (`Q 0 = 0` holds for every quadratic form.) -/
theorem posIndex_blowUp (hQ0 : Q 0 = 0) :
    posIndex (blowUp Q ε) = posIndex Q + if 0 < ε then 1 else 0 := by
  refine le_antisymm ?_ (le_posIndex_blowUp Q ε hQ0)
  obtain ⟨W, hW, hWr⟩ := exists_posIndex (blowUp Q ε)
  rw [← hWr]; exact finrank_le_of_isPos_blowUp Q ε hQ0 hW

/-- **`K1` blow-up on `b₋`**: the orthogonal sum with `(ε)` adds `1` to `b₋` exactly when
`ε < 0`. -/
theorem negIndex_blowUp (hQ0 : Q 0 = 0) :
    negIndex (blowUp Q ε) = negIndex Q + if ε < 0 then 1 else 0 := by
  unfold negIndex
  have h0 : (-Q) 0 = 0 := by simp [hQ0]
  simp only [blowUp_neg, posIndex_blowUp (-Q) (-ε) h0, neg_pos]

end BlowUp

end QOU.BraidKnot.Kirby.Signature
