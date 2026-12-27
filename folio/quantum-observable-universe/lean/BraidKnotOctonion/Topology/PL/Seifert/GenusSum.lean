/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneSum
import BraidKnotOctonion.Topology.PL.Seifert.Parity
import BraidKnotOctonion.Topology.PL.Seifert.Disc

set_option autoImplicit false

/-!
# The genus of a connected sum, and knots of genus one

* `IsConnectedSum.card` : if `K` is a knot and `K = K₁ # K₂`, then `K₁` and `K₂` are knots,
* `seifertGenus_add_le` : **`g(K₁) + g(K₂) ≤ g(K₁ # K₂)`,**
* `IsPrimeKnot` : a knot that is not trivial and is not a sum of two knots that are not trivial,
* `isPrimeKnot_of_genus_one` : **every knot of genus one is prime.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling PolygonalLink

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {p q : Fin 3 → ℝ} {K K₁ K₂ L M M₁ M₂ : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- A link whose directed edges form one loop is a knot. -/
lemma knot_of_isLoop {F : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hF : (F : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) = L.dedges) (h : IsLoop F) : L.k = 1 := by
  have m : ∀ {x}, x ∈ F ↔ x ∈ L.dedges := fun {x} => by rw [← hF]; exact mem_coe.symm
  have one : ∀ i j : Fin L.k, i = j := fun i j => by
    have hfin : {x | x ∈ F ∧ x ∈ (L.comp i).dedges}.Finite := F.finite_toSet.subset fun x hx => hx.1
    have mE : ∀ {x}, x ∈ hfin.toFinset ↔ x ∈ F ∧ x ∈ (L.comp i).dedges := fun {x} => hfin.mem_toFinset
    have hE : hfin.toFinset = F := h.conn _ (fun x hx => (mE.1 hx).1) ⟨((L.comp i).v 0, (L.comp i).v ((L.comp i).next 0)), mE.2 ⟨m.2 ⟨i, 0, rfl⟩, 0, rfl⟩⟩
      fun a b d h1 h2 => by
        obtain ⟨-, l, e⟩ := mE.1 h1
        obtain rfl : (L.comp i).v ((L.comp i).next l) = b := (congrArg Prod.snd e).symm
        refine mE.2 ⟨h2, (L.comp i).next l, Prod.ext rfl ?_⟩
        exact dedges_fst_unique (m.1 h2) ⟨i, (L.comp i).next l, rfl⟩
    have h1 : ((L.comp j).v 0, (L.comp j).v ((L.comp j).next 0)) ∈ hfin.toFinset := by rw [hE]; exact m.2 ⟨j, 0, rfl⟩
    obtain ⟨-, l, e⟩ := mE.1 h1
    by_contra hij
    have e' : (L.comp i).v l = (L.comp j).v 0 := (congrArg Prod.fst e).symm
    exact Set.disjoint_left.1 (L.disjoint hij) (Set.mem_iUnion.2 ⟨l, left_mem_segment ℝ _ _⟩) (e' ▸ Set.mem_iUnion.2 ⟨0, left_mem_segment ℝ _ _⟩)
  obtain ⟨x, hx⟩ := h.nonempty
  obtain ⟨i, -⟩ := m.1 hx
  have h2 : ¬ 1 < L.k := fun h => absurd (congrArg Fin.val (one ⟨0, by omega⟩ ⟨1, h⟩)) (by simp)
  have := i.2; omega

/-- A knot `M` with the edges `A ∪ B` and a link `N` with the edges `A` and one more: if some edge of `B` is not in `A`, then `N` is a knot. -/
lemma knot_of_part {N : PolygonalLink ℝ (Fin 3 → ℝ)} {A B : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {e f : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (hM : M.k = 1)
    (h : M.dedges = A ∪ B) (hN : N.dedges = insert e A) (hf : f ∈ B) (hfA : f ∉ A) : N.k = 1 := by
  have hF : (M.dedges_finite.toFinset : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) = M.dedges := M.dedges_finite.coe_toFinset
  have hF' : (N.dedges_finite.toFinset : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) = N.dedges := N.dedges_finite.coe_toFinset
  have m : ∀ {x}, x ∈ N.dedges_finite.toFinset ↔ x ∈ N.dedges := fun {x} => N.dedges_finite.mem_toFinset
  have loop : ∀ {x}, x ∈ N.dedges_finite.toFinset → ∃ C ⊆ N.dedges_finite.toFinset, x ∈ C ∧ IsLoop C := fun {x} hx =>
    exists_loop (fun h h' => dedges_fst_unique (m.1 h) (m.1 h')) (fun h h' => dedges_snd_unique (m.1 h) (m.1 h')) (fun {a b} h => by
      obtain ⟨i, j, e⟩ := m.1 h
      obtain rfl : (N.comp i).v ((N.comp i).next j) = b := (congrArg Prod.snd e).symm
      exact ⟨_, m.2 ⟨i, _, rfl⟩⟩) hx
  obtain ⟨C, hC, he, hl⟩ := loop (m.2 (hN ▸ Set.mem_insert e A))
  suffices hCF : C = N.dedges_finite.toFinset from knot_of_isLoop hF' (hCF ▸ hl)
  refine hC.antisymm fun x hx => ?_
  obtain ⟨D, hD, hxD, hl'⟩ := loop hx
  by_cases heD : e ∈ D
  · rw [hl.eq_of_common (fun h h' => dedges_fst_unique (m.1 h) (m.1 h')) hl' hC hD (mem_image_of_mem _ he) (mem_image_of_mem _ heD)]; exact hxD
  exfalso
  have hDA : ∀ y ∈ D, y ∈ A := fun y hy => ((hN ▸ m.1 (hD hy) : y ∈ insert e A)).resolve_left fun h => heD (h ▸ hy)
  have hDM : ∀ y ∈ D, y ∈ M.dedges := fun y hy => h ▸ Or.inl (hDA y hy)
  have hall := (isLoop_of_knot hM hF).conn D (fun y hy => M.dedges_finite.mem_toFinset.2 (hDM y hy)) ⟨x, hxD⟩ fun a b d h1 h2 => by
    obtain ⟨d', hd⟩ := hl'.next h1
    rwa [dedges_fst_unique (M.dedges_finite.mem_toFinset.1 h2) (hDM _ hd)]
  exact hfA (hDA f (hall ▸ M.dedges_finite.mem_toFinset.2 (h ▸ Or.inr hf)))

/-- **The two parts of a knot are knots.** -/
theorem SplitAt.knots (h : SplitAt φ c p q M M₁ M₂) (hM : M.k = 1) : M₁.k = 1 ∧ M₂.k = 1 := by
  obtain ⟨x, y, A, B, U, e, e₁, e₂, -, -⟩ := h.exists_upper
  have hxA : (x, p) ∉ A := fun h => absurd (U.low _ h).1 (not_le.2 U.hx)
  refine ⟨knot_of_part hM e e₁ U.hxB hxA, ?_⟩
  obtain ⟨d, hd⟩ : ∃ d, (p, d) ∈ M₁.dedges := by
    obtain ⟨i, j, h⟩ : (q, p) ∈ M₁.dedges := e₁ ▸ Set.mem_insert _ _
    obtain rfl : (M₁.comp i).v ((M₁.comp i).next j) = p := (congrArg Prod.snd h).symm
    exact ⟨_, i, _, rfl⟩
  have hdA : (p, d) ∈ A := ((e₁ ▸ hd : (p, d) ∈ insert (q, p) A)).resolve_left fun h => U.hne (congrArg Prod.fst h)
  exact knot_of_part hM (e.trans (Set.union_comm _ _)) e₂ hdA fun h => U.hne (congrArg Prod.fst (U.fst _ h U.hp))

/-- **If a connected sum is a knot, then both summands are knots.** -/
theorem IsConnectedSum.card (h : IsConnectedSum K K₁ K₂) (hK : K.k = 1) : K₁.k = 1 ∧ K₂.k = 1 := by
  obtain ⟨M, M₁, M₂, h0, h1, h2, φ, c, p, q, h3⟩ := h
  have h4 : SplitAt φ c p q M M₁ M₂ := h3
  rw [h1.card_eq, h2.card_eq]
  exact h4.knots (h0.card_eq ▸ hK)

/-- A connected surface with one boundary curve has a genus. -/
theorem SeifertSurface.Connected.exists_genus {S : SeifertSurface L} (hc : S.Connected) (hL : L.k = 1) : ∃ g : ℕ, S.HasGenus g ∧ S.euler = 1 - 2 * g := by
  obtain ⟨χ, h1, h2⟩ := eul_mod_four S.triangles.injective S.triangles.coh S.fanOn_triangles (isLoop_of_knot hL S.bd_triangles)
  rw [S.eul_triangles] at h1
  obtain rfl : S.euler = χ := by linarith
  have h3 := hc.euler_le_one (dedges_nonempty hL)
  obtain ⟨k, hk⟩ := h2
  refine ⟨(-k).toNat, ⟨hc, ?_⟩, ?_⟩
  · rw [hL]; push_cast; omega
  · omega

/-- **Every connected surface of a connected sum of genus `g` gives surfaces of the summands with `g₁ + g₂ ≤ g`.** -/
theorem IsConnectedSum.exists_genera (h : IsConnectedSum K K₁ K₂) (hK : K.k = 1) (hKL : DeltaEquiv K L) {S : SeifertSurface L} {g : ℕ}
    (hS : S.HasGenus g) : ∃ (R₁ R₂ : PolygonalLink ℝ (Fin 3 → ℝ)) (S₁ : SeifertSurface R₁) (S₂ : SeifertSurface R₂) (g₁ g₂ : ℕ),
      DeltaEquiv K₁ R₁ ∧ DeltaEquiv K₂ R₂ ∧ S₁.HasGenus g₁ ∧ S₂.HasGenus g₂ ∧ g₁ + g₂ ≤ g := by
  obtain ⟨M, M₁, M₂, h0, h1, h2, φ, c, p, q, h3⟩ := h
  have h4 : SplitAt φ c p q M M₁ M₂ := h3
  have hL : L.k = 1 := hKL.card_eq ▸ hK
  obtain ⟨k₁, k₂⟩ := h4.knots (h0.card_eq ▸ hK)
  obtain ⟨K₀, S', hsub, hs, hc, he⟩ := SeifertSurface.exists_of_deltaEquiv hS.1 (dedges_nonempty hL) ((hKL.symm _ _).trans _ _ _ h0)
  obtain ⟨R₁, R₂, S₁, S₂, r₁, r₂, c₁, c₂, hle⟩ := h4.exists_surfaces k₁ k₂ hsub S' hs hc
  obtain ⟨g₁, s₁, e₁⟩ := c₁.exists_genus (r₁.card_eq ▸ k₁)
  obtain ⟨g₂, s₂, e₂⟩ := c₂.exists_genus (r₂.card_eq ▸ k₂)
  refine ⟨R₁, R₂, S₁, S₂, g₁, g₂, h1.trans _ _ _ r₁, h2.trans _ _ _ r₂, s₁, s₂, ?_⟩
  have := hS.2
  rw [hL] at this
  rw [he, this, e₁, e₂] at hle
  push_cast at hle; omega

/-- **The genus of a connected sum is at least the sum of the genera**, for a knot that bounds a connected surface. -/
theorem seifertGenus_add_le (h : IsConnectedSum K K₁ K₂) (hK : K.k = 1)
    (hex : ∃ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L) (g : ℕ), DeltaEquiv K L ∧ S.HasGenus g) :
    seifertGenus K₁ + seifertGenus K₂ ≤ seifertGenus K := by
  obtain ⟨L, S, g, h1, h2⟩ := hex
  have hne : {g | ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L'), DeltaEquiv K L' ∧ S.HasGenus g}.Nonempty := ⟨g, L, S, h1, h2⟩
  obtain ⟨N, T, h3, h4⟩ := Nat.sInf_mem hne
  obtain ⟨R₁, R₂, S₁, S₂, g₁, g₂, r₁, r₂, s₁, s₂, hle⟩ := h.exists_genera hK h3 h4
  exact (Nat.add_le_add (seifertGenus_le r₁ S₁ s₁) (seifertGenus_le r₂ S₂ s₂)).trans hle

/-- **A prime knot**: it is not trivial, and in each decomposition as a connected sum one of the summands is trivial. -/
def IsPrimeKnot (K : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  K.k = 1 ∧ ¬DeltaEquiv unknot K ∧ ∀ K₁ K₂, IsConnectedSum K K₁ K₂ → DeltaEquiv unknot K₁ ∨ DeltaEquiv unknot K₂

/-- Primeness depends on the type only. -/
theorem IsPrimeKnot.congr (h : IsPrimeKnot K) (e : DeltaEquiv K L) : IsPrimeKnot L :=
  ⟨e.card_eq ▸ h.1, fun h' => h.2.1 (h'.trans _ _ _ (e.symm _ _)),
    fun K₁ K₂ hs => h.2.2 K₁ K₂ (hs.congr (e.symm _ _) (.refl _) (.refl _))⟩

/-- **Every knot of genus one is prime.** -/
theorem isPrimeKnot_of_genus_one (hK : K.k = 1) (hg : seifertGenus K = 1) : IsPrimeKnot K := by
  have hne : {g | ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L'), DeltaEquiv K L' ∧ S.HasGenus g}.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    rw [seifertGenus, h, Nat.sInf_empty] at hg
    exact absurd hg (by norm_num)
  obtain ⟨N, T, h3, h4⟩ := Nat.sInf_mem hne
  change T.HasGenus (seifertGenus K) at h4
  refine ⟨hK, fun h => ?_, fun K₁ K₂ h => ?_⟩
  · have := (seifertGenus_eq_zero_iff hK ⟨N, T, _, h3, h4⟩).2 h
    omega
  · obtain ⟨R₁, R₂, S₁, S₂, g₁, g₂, r₁, r₂, s₁, s₂, hle⟩ := h.exists_genera hK h3 h4
    obtain ⟨k₁, k₂⟩ := h.card hK
    rcases Nat.eq_zero_or_pos g₁ with rfl | h1
    · exact Or.inl (deltaEquiv_unknot_of_hasGenus_zero k₁ r₁ s₁)
    · obtain rfl : g₂ = 0 := by omega
      exact Or.inr (deltaEquiv_unknot_of_hasGenus_zero k₂ r₂ s₂)

end QOU.MathlibExt.PL
