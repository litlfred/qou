import CompactQuantumMetrics.OqSLColumn
import CompactQuantumMetrics.OqSLStrandSector

/-!
# The simple comodules of `O_q(SL_n)`

`K` is a field (`IsField K`), no `q`-integer `1 + q² + ⋯ + q^(2(m-1))`, `m ≥ 1`, is zero (`QIntNeZero`), and `n = N + 1`. The field need not be
algebraically closed. A channel of shape `ν` is a primitive idempotent of `V^{⊗m}` whose weighted trace is the Schur polynomial of `ν`
(`IsChannel`), with `m` the number of cells of `ν`.

* `exists_isChannel`: every shape with at most `n` rows has a channel, over every commutative ring in which the `q`-integers up to `m` are units.
* `IsChannel.isSimpleStable`: the image of a channel is a simple comodule.
* `IsChannel.iso`: two channels of the same shape are isomorphic.
* `exists_simple_list`: **the list of simple comodules.** There is one channel for each shape with fewer than `n` rows, and every simple comodule,
  of any dimension a priori, is isomorphic to the image of exactly one of them.

A shape with `n` rows loses its full columns by the column rule. Two shapes with fewer than `n` rows give different comodules: the restriction to
the torus shows that the numbers of cells agree modulo `n`, full columns make them equal, and then the weighted traces agree, so the
Schur polynomials do.
-/

set_option autoImplicit false

universe v

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open DualQuasiBialgebra (Coaction Functional)
open Finset Function SchurWeyl Braiding.JimboCoproduct MathlibExt.SymmetricCasimir MathlibExt.HopfIntegral
open SchurWeyl.HeckeSpecialization SchurWeyl.CharTableRing SchurWeyl.HeckeTensorFrobenius
open QOU.Mathlib (StandardYoungTableau partitionShape)
open QOU.Mathlib.RSSYTSchur (bsum)

/-! ### Isomorphic images -/

section ImageIso

variable {K H V V' V'' : Type*} [CommRing K] [AddCommGroup H] [Module K H] [Coalgebra K H] [AddCommGroup V] [Module K V] [AddCommGroup V']
  [Module K V'] [AddCommGroup V''] [Module K V''] {A : Coaction K H V} {B : Coaction K H V'} {C : Coaction K H V''}
  {P : V →ₗ[K] V} {Q : V' →ₗ[K] V'} {S : V'' →ₗ[K] V''}

theorem ImageIso.symm (h : ImageIso A B P Q) : ImageIso B A Q P := by
  obtain ⟨f, g, hf, hg, h1, h2⟩ := h
  exact ⟨g, f, hg, hf, h2, h1⟩

theorem ImageIso.trans (hP : P ∘ₗ P = P) (hS : S ∘ₗ S = S) (h : ImageIso A B P Q) (h' : ImageIso B C Q S) : ImageIso A C P S := by
  obtain ⟨f, g, hf, hg, h1, h2⟩ := h
  obtain ⟨f', g', hf', hg', h3, h4⟩ := h'
  refine ⟨f' ∘ₗ f, g ∘ₗ g', hf'.comp hf, hg.comp hg', ?_, ?_⟩
  · calc (g ∘ₗ g') ∘ₗ f' ∘ₗ f = g ∘ₗ (g' ∘ₗ f') ∘ₗ f := rfl
      _ = (g ∘ₗ f) ∘ₗ (g ∘ₗ f) := by rw [h3, ← h2]; rfl
      _ = P := by rw [h1, hP]
  · calc (f' ∘ₗ f) ∘ₗ g ∘ₗ g' = f' ∘ₗ (f ∘ₗ g) ∘ₗ g' := rfl
      _ = (f' ∘ₗ g') ∘ₗ (f' ∘ₗ g') := by rw [h2, ← h3]; rfl
      _ = S := by rw [h4, hS]

theorem stable_range {f : V →ₗ[K] V'} (hf : IsHom A B f) : Stable B (LinearMap.range f) := by
  rintro u _ ⟨v, rfl⟩
  exact ⟨A.act u v, hf.act u v⟩

theorem stable_ker {f : V →ₗ[K] V'} (hf : IsHom A B f) : Stable A (LinearMap.ker f) := fun u v hv => by
  rw [LinearMap.mem_ker, hf.act, LinearMap.mem_ker.1 hv, map_zero]

/-- A homomorphism from a simple image to a simple comodule that is not zero is an isomorphism. -/
theorem imageIso_of_ne_zero (hQ : IsHom B B Q) (hQQ : Q ∘ₗ Q = Q) (hS : IsSimpleStable B (LinearMap.range Q)) (hA : IsSimpleStable A ⊤)
    {f : V' →ₗ[K] V} (hf : IsHom B A f) (h0 : f ∘ₗ Q ≠ 0) : ImageIso A B .id Q := by
  have hf' := hf.comp hQ
  have hr : LinearMap.range (f ∘ₗ Q) = ⊤ :=
    (hA.eq_bot_or_eq _ le_top (stable_range hf')).resolve_left fun h => h0 (LinearMap.range_eq_bot.1 h)
  have hQx : ∀ x ∈ LinearMap.range Q, Q x = x := by rintro _ ⟨y, rfl⟩; exact LinearMap.congr_fun hQQ y
  have hk : LinearMap.range Q ⊓ LinearMap.ker (f ∘ₗ Q) = ⊥ := by
    refine (hS.eq_bot_or_eq _ inf_le_left fun u w hw => ⟨hS.stable u w hw.1, stable_ker hf' u w hw.2⟩).resolve_right fun h => h0 ?_
    refine LinearMap.ext fun x => ?_
    have h1 : Q x ∈ LinearMap.ker (f ∘ₗ Q) := (h.symm ▸ LinearMap.mem_range_self Q x : Q x ∈ LinearMap.range Q ⊓ LinearMap.ker (f ∘ₗ Q)).2
    have h2 : f (Q (Q x)) = 0 := h1
    rwa [hQx _ (LinearMap.mem_range_self Q x)] at h2
  let r : LinearMap.range Q →ₗ[K] V := (f ∘ₗ Q) ∘ₗ (LinearMap.range Q).subtype
  have hinj : Injective r := (injective_iff_map_eq_zero r).2 fun x hx => Subtype.ext (by
    have h1 : (x : V') ∈ LinearMap.range Q ⊓ LinearMap.ker (f ∘ₗ Q) := ⟨x.2, hx⟩
    rw [hk] at h1; exact h1)
  have hsur : Surjective r := fun v => by
    obtain ⟨x, hx⟩ := LinearMap.range_eq_top.1 hr v
    refine ⟨⟨Q x, LinearMap.mem_range_self Q x⟩, ?_⟩
    change f (Q (Q x)) = v
    rw [hQx _ (LinearMap.mem_range_self Q x)]; exact hx
  let e := LinearEquiv.ofBijective r ⟨hinj, hsur⟩
  let g : V →ₗ[K] V' := (LinearMap.range Q).subtype ∘ₗ e.symm.toLinearMap
  have hg : ∀ x, g (f (Q x)) = Q x := fun x => by
    have h1 : f (Q x) = e ⟨Q x, LinearMap.mem_range_self Q x⟩ := by
      change f (Q x) = f (Q (Q x))
      rw [hQx _ (LinearMap.mem_range_self Q x)]
    change (e.symm (f (Q x)) : V') = Q x
    rw [h1, LinearEquiv.symm_apply_apply]
  have hgf : g ∘ₗ (f ∘ₗ Q) = Q := LinearMap.ext hg
  refine ⟨g, f ∘ₗ Q, fun v => ?_, hf', LinearMap.ext fun v => ?_, hgf⟩
  · obtain ⟨x, rfl⟩ := LinearMap.range_eq_top.1 hr v
    have h1 := hf' x
    rw [← h1, ← LinearMap.comp_apply, ← LinearMap.rTensor_comp, hgf]
    exact (hQ x).trans (congrArg _ (hg x).symm)
  · obtain ⟨x, rfl⟩ := LinearMap.range_eq_top.1 hr v
    change f (Q (g (f (Q x)))) = f (Q x)
    rw [hg, hQx _ (LinearMap.mem_range_self Q x)]

/-- The image of an idempotent whose only endomorphisms are the scalars is simple, over a field and with an integral. -/
theorem isSimpleStable_range {K H V : Type*} [CommRing K] [Ring H] [HopfAlgebra K H] [AddCommGroup V] [Module K V] {φ : H →ₗ[K] K}
    (hK : IsField K) (hφ : IsIntegral φ) {A : Coaction K H V} {P : V →ₗ[K] V} (hP : IsHom A A P) (hPP : P ∘ₗ P = P) (h0 : P ≠ 0)
    (hs : ∀ Q : V →ₗ[K] V, IsHom A A Q → ∃ c : K, P ∘ₗ Q ∘ₗ P = c • P) : IsSimpleStable A (LinearMap.range P) := by
  refine ⟨stable_range hP, fun h1 => h0 (LinearMap.range_eq_bot.1 h1), fun W hW hst => ?_⟩
  have hf := free_of_isField hK H
  have h1 := isSemisimpleModule_of_isField hK V
  have h2 := isSemisimpleModule A hφ.one hφ.left
  let W' : Submodule (Functional K H) (Rational A) := { W with smul_mem' := hst }
  obtain ⟨π, hπ⟩ := IsSemisimpleModule.extension_property W'.subtype (Submodule.subtype_injective _) .id
  let Q : V →ₗ[K] V := toLin (A := A) (B := A) (W'.subtype ∘ₗ π)
  have hQ : IsHom A A Q := isHom_toLin _
  have hQW : ∀ x, Q x ∈ W := fun x => (π x).2
  have hQw : ∀ w ∈ W, Q w = w := fun w hw => congrArg Subtype.val (LinearMap.congr_fun hπ ⟨w, hw⟩)
  have hPr : ∀ x ∈ LinearMap.range P, P x = x := by rintro _ ⟨y, rfl⟩; exact LinearMap.congr_fun hPP y
  obtain ⟨c, hc⟩ := hs Q hQ
  refine or_iff_not_imp_left.2 fun hW0 => le_antisymm hW ?_
  obtain ⟨w, hw, hw0⟩ := W.ne_bot_iff.1 hW0
  have hw1 : w = c • w := by
    have h3 := LinearMap.congr_fun hc w
    change P (Q (P w)) = c • P w at h3
    rwa [hPr w (hW hw), hQw w hw, hPr w (hW hw)] at h3
  have hc1 : c = 1 := by
    by_contra hne
    obtain ⟨b, hb⟩ := hK.mul_inv_cancel (sub_ne_zero.2 hne)
    refine hw0 ?_
    rw [← one_smul K w, ← hb, mul_comm, mul_smul, sub_smul, one_smul, ← hw1, sub_self, smul_zero]
  rintro _ ⟨y, rfl⟩
  have h3 := LinearMap.congr_fun hc y
  rw [hc1, one_smul] at h3
  change P (Q (P y)) = P y at h3
  rw [← h3, hPr _ (hW (hQW _))]
  exact hQW _

/-- A simple comodule receives a homomorphism that is not zero from a member of a family whose entries span the Hopf algebra. -/
theorem exists_isHom_ne_zero {K H V Λ : Type*} [CommRing K] [Ring H] [HopfAlgebra K H] [AddCommGroup V] [Module K V] {φ : H →ₗ[K] K}
    {ι : Λ → Type*} [∀ a, Fintype (ι a)] [∀ a, DecidableEq (ι a)] (T : ∀ a, Corep K H (ι a)) (hK : IsField K) (hφ : IsIntegral φ)
    (hT : Submodule.span K {x | ∃ a i j, x = (T a).t i j} = ⊤) {A : Coaction K H V} (hA : IsSimpleStable A ⊤) :
    ∃ (a : Λ) (f : (ι a → K) →ₗ[K] V), IsHom (T a).coaction A f ∧ f ≠ 0 := by
  have hf := free_of_isField hK H
  obtain ⟨a, f, hf0, -⟩ := exists_hom_ne_zero T hK hφ hT A ⊤ fun h0 => hA.ne_bot (SetLike.ext fun x => SetLike.ext_iff.1 h0 x)
  exact ⟨a, toLin f, isHom_toLin f, fun h0 => hf0 (LinearMap.ext fun x => LinearMap.congr_fun h0 x)⟩

end ImageIso

variable {n m M N : ℕ} {R : Type*} [CommRing R] {q : Rˣ}

/-! ### Shapes -/

theorem eq_of_rowLen {μ ν : YoungDiagram} (hμ : μ.rowLen n = 0) (hν : ν.rowLen n = 0) (h : ∀ i < n, μ.rowLen i = ν.rowLen i) : μ = ν := by
  refine YoungDiagram.ext (Finset.ext fun ⟨i, j⟩ => ?_)
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen, YoungDiagram.mem_iff_lt_rowLen]
  rcases lt_or_ge i n with hi | hi
  · rw [h i hi]
  · have h1 := μ.rowLen_anti _ _ hi
    have h2 := ν.rowLen_anti _ _ hi
    omega

/-- A shape with `N + 1` rows without its first column. -/
theorem exists_remove_column {ν : YoungDiagram} (h0 : ν.rowLen (N + 1) = 0) (h : ν.rowLen N ≠ 0) :
    ∃ μ : YoungDiagram, μ.rowLen (N + 1) = 0 ∧ ∀ i < N + 1, ν.rowLen i = μ.rowLen i + 1 := by
  let μ : YoungDiagram := ⟨{c ∈ ν.cells | c.2 + 1 < ν.rowLen c.1}, fun c d hdc hc => by
    simp only [coe_filter, YoungDiagram.mem_cells, Set.mem_ofPred_eq] at hc ⊢
    have h1 : d.1 ≤ c.1 := hdc.1
    have h2 : d.2 ≤ c.2 := hdc.2
    have h3 := ν.rowLen_anti _ _ h1
    exact ⟨ν.up_left_mem h1 h2 hc.1, by omega⟩⟩
  have hm : ∀ i j, (i, j) ∈ μ ↔ j + 1 < ν.rowLen i := fun i j => by
    change (i, j) ∈ filter _ _ ↔ _
    simp only [mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
    omega
  have hr : ∀ i, μ.rowLen i = ν.rowLen i - 1 := fun i => eq_of_forall_lt_iff fun j => by
    rw [← YoungDiagram.mem_iff_lt_rowLen, hm]; omega
  refine ⟨μ, by rw [hr, h0], fun i hi => ?_⟩
  have := ν.rowLen_anti _ _ (Nat.le_of_lt_succ hi)
  rw [hr]; omega

theorem bsum_injective [Nontrivial R] {μ ν : YoungDiagram} (hμ : μ.rowLen n = 0)
    (h : bsum μ n (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) = bsum ν n MvPolynomial.X) : μ = ν := by
  by_contra hne
  have h1 := coeff_eq_zero_of_sum (R := R) (n := n) {μ, ν} id injective_id (fun k => if k = μ then 1 else -1) (by
    rw [sum_pair hne, ite_eq_left rfl, ite_eq_right (Ne.symm hne), id, id, h, map_one, map_neg, map_one]; ring) (mem_insert_self μ _) hμ
  rw [ite_eq_left rfl] at h1
  exact one_ne_zero h1

/-! ### Channels -/

theorem exists_isChannel (h : ∀ M, QUnits q M) {ν : YoungDiagram} (hν : ν.rowLen n = 0) (hm : ν.card = m) :
    ∃ P : Op R n m, IsChannel q ν P := by
  cases m with
  | zero =>
    have h1 : ν = ⊥ := YoungDiagram.ext (card_eq_zero.1 hm)
    exact ⟨1, h1 ▸ isChannel_one q n⟩
  | succ M =>
    obtain ⟨k, rfl⟩ := QOU.Mathlib.exists_partitionShape_eq ν hm
    obtain ⟨e, he⟩ := (h M).exists_spl
    obtain ⟨t⟩ : Nonempty (StandardYoungTableau (partitionShape k)) := inferInstance
    exact ⟨_, isChannel_tau (h M) he hν t⟩

theorem IsChannel.ne_zero [Nontrivial R] {ν : YoungDiagram} {P : Op R n m} (hP : IsChannel q ν P) : P ≠ 0 := by
  rintro rfl
  have h1 := hP.trace
  rw [map_zero] at h1
  refine one_ne_zero (α := R) (coeff_eq_zero_of_sum (n := n) {ν} id injective_id (fun _ => 1) ?_ (mem_singleton_self ν) hP.rows)
  rw [sum_singleton, map_one, one_mul, id, ← h1]
  exact map_zero (wtrₗ _)

theorem IsChannel.isHom {ν : YoungDiagram} {P : Op R n m} (hP : IsChannel q ν P) :
    IsHom (strandPow q n m).coaction (strandPow q n m).coaction P := isHom_of_mem_BB hP.mem

theorem IsChannel.iso [IsLocalRing R] (h : ∀ M, QUnits q M) {ν : YoungDiagram} {P P' : Op R (N + 1) m} (hP : IsChannel q ν P)
    (hP' : IsChannel q ν P') : ImageIso (strandPow q (N + 1) m).coaction (strandPow q (N + 1) m).coaction P P' := by
  obtain ⟨l, h0, hl⟩ := exists_add_column ν hP.rows
  obtain rfl := hP.card
  obtain ⟨e, he⟩ := (h (ν.card + N)).exists_spl
  obtain ⟨s⟩ : Nonempty (StandardYoungTableau (partitionShape l)) := inferInstance
  exact (hP.column_iso (h _) h0 hl he s).trans hP.idem hP'.idem (hP'.column_iso (h _) h0 hl he s).symm

/-- The column rule for all channels. -/
theorem IsChannel.iso_add [IsLocalRing R] (h : ∀ M, QUnits q M) {μ ν : YoungDiagram} {P : Op R (N + 1) m} {P' : Op R (N + 1) (m + (N + 1))}
    (hP : IsChannel q μ P) (hP' : IsChannel q ν P') (hr : ∀ i < N + 1, ν.rowLen i = μ.rowLen i + 1) :
    ImageIso (strandPow q (N + 1) m).coaction (strandPow q (N + 1) (m + (N + 1))).coaction P P' := by
  obtain ⟨l, rfl⟩ := QOU.Mathlib.exists_partitionShape_eq ν hP'.card
  obtain ⟨e, he⟩ := (h (m + N)).exists_spl
  obtain ⟨s⟩ : Nonempty (StandardYoungTableau (partitionShape l)) := inferInstance
  exact (hP.column_iso (h _) hP'.rows hr he s).trans hP.idem hP'.idem ((isChannel_tau (h (m + N)) he hP'.rows s).iso h hP')

theorem IsChannel.exists_add [IsLocalRing R] (h : ∀ M, QUnits q M) {ν : YoungDiagram} {P : Op R (N + 1) m} (hP : IsChannel q ν P) :
    ∀ j : ℕ, ∃ (m' : ℕ) (ν' : YoungDiagram) (P' : Op R (N + 1) m'), m' = m + (N + 1) * j ∧ IsChannel q ν' P' ∧
      ImageIso (strandPow q (N + 1) m).coaction (strandPow q (N + 1) m').coaction P P' ∧ ∀ i < N + 1, ν'.rowLen i = ν.rowLen i + j
  | 0 => ⟨m, ν, P, by simp, hP, hP.iso h hP, fun _ _ => rfl⟩
  | j + 1 => by
    obtain ⟨m', ν', P', h1, h2, h3, h4⟩ := IsChannel.exists_add h hP j
    obtain ⟨l, h5, h6⟩ := exists_add_column ν' h2.rows
    obtain ⟨P'', h7⟩ := exists_isChannel (m := m' + (N + 1)) h h5 (by
      rw [← h2.card]; exact QOU.Mathlib.partitionShape_card l)
    exact ⟨_, _, P'', by rw [h1]; ring, h7, h3.trans hP.idem h7.idem (h2.iso_add h h7 h6), fun i hi => by rw [h6 i hi, h4 i hi]; ring⟩

/-! ### Different shapes -/

theorem wtr_bc_comm (q : Rˣ) {S : Type*} [CommRing S] (φ : R →+* S) (x : Fin n → S) : ∀ {m : ℕ} {X Y : Op R n m}, X ∈ BB n q m → Y ∈ BB n q m →
    wtr x (bc φ (X * Y)) = wtr x (bc φ (Y * X))
  | 0, X, Y, _, _ => by
    simp only [wtr, ker_bc, ker_mul, Fintype.sum_unique, mul_comm]
  | M + 1, X, Y, hX, hY => by
    rw [← range_tau] at hX hY
    obtain ⟨a, rfl⟩ := hX
    obtain ⟨b, rfl⟩ := hY
    change wtr x (bc φ (tau n q M a * tau n q M b)) = wtr x (bc φ (tau n q M b * tau n q M a))
    rw [← map_mul, ← map_mul, tau_map, tau_map, map_mul, map_mul]
    exact wtr_tau_cyclic (Units.map φ.toMonoidHom q) x _ _

/-- Isomorphic channels in one tensor power have the same shape. -/
theorem IsChannel.shape_eq [Nontrivial R] {μ ν : YoungDiagram} {P Q : Op R n m} (hP : IsChannel q μ P) (hQ : IsChannel q ν Q)
    (h : ImageIso (strandPow q n m).coaction (strandPow q n m).coaction P Q) : μ = ν := by
  obtain ⟨f, g, hf, hg, h1, h2⟩ := h
  refine bsum_injective (R := R) hP.rows ?_
  rw [← hP.trace, ← hQ.trace, ← h1, ← h2]
  exact wtr_bc_comm q _ _ (isHom_iff_mem_crossings.1 hg) (isHom_iff_mem_crossings.1 hf)

/-- The restriction of a strand product to a circle in the torus. -/
theorem torusRestrict_strandProd (ρ : Fin n → ℤ) (hρ : ∑ i, ρ i = 0) (c d : W n m) :
    torusRestrict R q ρ hρ (strandProd R q c d) = if c = d then AddMonoidAlgebra.single (∑ k, ρ (c k)) 1 else 0 := by
  rw [strandProd, map_list_prod, List.map_ofFn]
  simp only [comp_def, torusRestrict_slx]
  split_ifs with h
  · subst h
    simp only [ite_true]
    rw [prod_ofFn_single]
    congr 1
    simp
  · obtain ⟨k, hk⟩ := Function.ne_iff.1 h
    exact List.prod_eq_zero (List.mem_ofFn.2 ⟨k, by rw [ite_eq_right hk]⟩)

/-- A homomorphism between tensor powers that is not zero preserves the number of strands modulo `n`. -/
theorem exists_card_eq {m' : ℕ} {f : (W n m → R) →ₗ[R] (W n m' → R)}
    (hf : IsHom (strandPow q n m).coaction (strandPow q n m').coaction f) (h0 : f ≠ 0) : ∃ a b : ℕ, m + n * a = m' + n * b := by
  obtain ⟨d, c, hdc⟩ : ∃ d c, f (Pi.single d 1) c ≠ 0 := by
    by_contra hc
    push Not at hc
    exact h0 (ext_entries fun c d => hc d c)
  have key : ∀ ρ : Fin n → ℤ, ∑ i, ρ i = 0 → ∑ k, ρ (d k) = ∑ k, ρ (c k) := fun ρ hρ => by
    have h1 := congrArg (torusRestrict R q ρ hρ) ((Corep.isHom_iff _ _ _).1 hf c d)
    change torusRestrict R q ρ hρ (∑ e, f (Pi.single e 1) c • strandProd R q e d) =
      torusRestrict R q ρ hρ (∑ e, f (Pi.single d 1) e • strandProd R q c e) at h1
    simp only [map_sum, map_smul, torusRestrict_strandProd, smul_ite, smul_zero, sum_ite_eq, sum_ite_eq', mem_univ, ite_true,
      AddMonoidAlgebra.smul_single, smul_eq_mul, mul_one] at h1
    exact (AddMonoidAlgebra.single_left_inj hdc).1 h1
  have hcnt : ∀ {l : ℕ} (w : W n l), ∑ i, #{k | w k = i} = l := fun {l} w => by
    rw [← card_eq_sum_card_fiberwise (fun _ _ => mem_univ _), card_univ, Fintype.card_fin]
  cases n with
  | zero =>
    have h1 := hcnt c
    have h2 := hcnt d
    simp only [univ_eq_empty, sum_empty] at h1 h2
    exact ⟨0, 0, by omega⟩
  | succ N =>
    have h1 : ∀ {l : ℕ} (w : W (N + 1) l) (i : Fin (N + 1)), ∑ k, (Pi.single i (1 : ℤ) - Pi.single 0 1 : Fin (N + 1) → ℤ) (w k) =
        (#{k | w k = i} : ℤ) - #{k | w k = 0} := fun w i => by
      simp only [Pi.sub_apply, Pi.single_apply, sum_sub_distrib, sum_boole]
    have h2 : ∀ i, (#{k | d k = i} : ℤ) - #{k | d k = 0} = #{k | c k = i} - #{k | c k = 0} := fun i => by
      rw [← h1, ← h1]
      exact key _ (by simp [sum_sub_distrib])
    have h3 := sum_congr rfl fun i (_ : i ∈ univ) => h2 i
    have h4 : ∀ {l : ℕ} (w : W (N + 1) l), ∑ i, (#{k | w k = i} : ℤ) = l := fun w => by rw [← Nat.cast_sum, hcnt]
    rw [sum_sub_distrib, sum_sub_distrib, h4, h4] at h3
    simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at h3
    exact ⟨#{k | c k = 0}, #{k | d k = 0}, by zify; push_cast at h3; linear_combination h3⟩

theorem IsChannel.shape_eq_of_le [IsLocalRing R] (h : ∀ M, QUnits q M) {m' : ℕ} {μ ν : YoungDiagram} {P : Op R (N + 1) m} {Q : Op R (N + 1) m'}
    (hP : IsChannel q μ P) (hQ : IsChannel q ν Q) (hμ : μ.rowLen N = 0) (hν : ν.rowLen N = 0) (hm : m ≤ m')
    (hi : ImageIso (strandPow q (N + 1) m).coaction (strandPow q (N + 1) m').coaction P Q) : μ = ν := by
  obtain ⟨j, hj⟩ : ∃ j, m' = m + (N + 1) * j := by
    obtain ⟨f, g, hf, -, h1, -⟩ := id hi
    obtain ⟨a, b, hab⟩ := exists_card_eq hf fun h0 => hP.ne_zero (by rw [← h1, h0, LinearMap.comp_zero])
    have h2 : a = b + (a - b) := by
      have h3 : b ≤ a := by
        by_contra h4
        have := Nat.mul_lt_mul_of_pos_left (not_le.1 h4) (Nat.succ_pos N)
        rw [Nat.succ_eq_add_one] at this
        omega
      omega
    refine ⟨a - b, ?_⟩
    rw [h2, mul_add] at hab
    omega
  obtain ⟨m'', μ', P', h1, h2, h3, h4⟩ := hP.exists_add h j
  obtain rfl := h1.trans hj.symm
  have h5 := h2.shape_eq hQ ((h3.symm.trans h2.idem hQ.idem hi))
  have h6 := h4 N N.lt_succ_self
  rw [h5, hμ, hν] at h6
  refine eq_of_rowLen hP.rows hQ.rows fun i hi => ?_
  rw [← h5, h4 i hi]; omega

/-! ### Over a field -/

section IsField

variable {K : Type*} [CommRing K] {q : Kˣ}

theorem _root_.QOU.AlgebraicSubstrate.OqMat.QIntNeZero.qUnits (hK : IsField K) (h : QIntNeZero q) (M : ℕ) : QUnits q M := fun k h2 _ => by
  obtain ⟨b, hb⟩ := hK.mul_inv_cancel (h k (one_le_two.trans h2))
  exact IsUnit.of_mul_eq_one b hb

theorem isLocalRing_of_isField (hK : IsField K) : IsLocalRing K :=
  let _ := hK.toField
  inferInstance

/-- **The image of a channel is a simple comodule.** -/
theorem IsChannel.isSimpleStable (hK : IsField K) (h : QIntNeZero q) {ν : YoungDiagram} {P : Op K (N + 1) m} (hP : IsChannel q ν P) :
    IsSimpleStable (strandPow q (N + 1) m).coaction (LinearMap.range P) := by
  have := isLocalRing_of_isField hK
  obtain ⟨φ, hφ, -⟩ := existsUnique_isIntegral hK h (Nat.succ_pos N)
  exact isSimpleStable_range hK hφ hP.isHom hP.idem hP.ne_zero fun Q hQ => hP.scalar Q (isHom_iff_mem_crossings.1 hQ)

/-- Every channel is isomorphic to one whose shape has fewer than `N + 1` rows. -/
theorem IsChannel.exists_reduced (hK : IsField K) (h : QIntNeZero q) : ∀ (m : ℕ) {ν : YoungDiagram} {P : Op K (N + 1) m}, IsChannel q ν P →
    ∃ μ : YoungDiagram, μ.rowLen N = 0 ∧ ∃ Q : Op K (N + 1) μ.card, IsChannel q μ Q ∧
      ImageIso (strandPow q (N + 1) m).coaction (strandPow q (N + 1) μ.card).coaction P Q := by
  have := isLocalRing_of_isField hK
  have hq := h.qUnits hK
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro ν P hP
    by_cases h0 : ν.rowLen N = 0
    · obtain rfl := hP.card
      exact ⟨ν, h0, P, hP, hP.iso hq hP⟩
    · obtain ⟨μ, h1, h2⟩ := exists_remove_column hP.rows h0
      have h3 := card_of_rows hP.rows h1 h2
      obtain ⟨Q, hQ⟩ := exists_isChannel (m := μ.card) hq h1 rfl
      obtain ⟨κ, h4, Q', hQ', h5⟩ := ih μ.card (by rw [← hP.card, h3]; omega) hQ
      obtain rfl : m = μ.card + (N + 1) := hP.card.symm.trans h3
      exact ⟨κ, h4, Q', hQ', (hQ.iso_add hq hP h2).symm.trans hP.idem hQ'.idem h5⟩

/-- A homomorphism from a tensor power that is not zero does not vanish on some channel. -/
theorem exists_isChannel_comp_ne_zero {V : Type v} [AddCommGroup V] [Module K V] (hq : ∀ M, QUnits q M) {f : (W n m → K) →ₗ[K] V} (h0 : f ≠ 0) :
    ∃ (ν : YoungDiagram) (P : Op K n m), IsChannel q ν P ∧ f ∘ₗ P ≠ 0 := by
  cases m with
  | zero => exact ⟨⊥, 1, isChannel_one q n, h0⟩
  | succ M =>
    obtain ⟨e, he⟩ := (hq M).exists_spl
    by_contra hc
    push Not at hc
    have h1 : ∀ l s, f ∘ₗ tau n q M (unit e l s s) = 0 := fun l s => by
      by_cases hr : (partitionShape l).rowLen n = 0
      · exact hc _ _ (isChannel_tau (hq M) he hr s)
      · rw [tau_unit_eq_zero (hq M) he (YoungDiagram.mem_iff_lt_colLen.1 (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero hr))) s s,
          LinearMap.comp_zero]
    refine h0 (LinearMap.ext fun x => ?_)
    have h2 : (∑ l, ∑ s, tau n q M (unit e l s s)) = 1 := by simp only [← map_sum]; rw [sum_unit, map_one]
    have h3 := LinearMap.congr_fun h2 x
    simp only [LinearMap.sum_apply, Module.End.one_apply] at h3
    rw [← h3, LinearMap.zero_apply]
    simp only [map_sum]
    exact sum_eq_zero fun l _ => sum_eq_zero fun s _ => LinearMap.congr_fun (h1 l s) x

/-- **The list of simple comodules of `O_q(SL_{N+1})`.** Each shape with at most `N` rows has a channel, the image of the channel is simple, and
every simple comodule is isomorphic to the image of exactly one of these channels. -/
theorem exists_simple_list (hK : IsField K) (h : QIntNeZero q) (N : ℕ) : ∃ P : ∀ ν : YoungDiagram, Op K (N + 1) ν.card,
    (∀ ν, ν.rowLen N = 0 → IsChannel q ν (P ν) ∧ IsSimpleStable (strandPow q (N + 1) ν.card).coaction (LinearMap.range (P ν))) ∧
    ∀ {V : Type v} [AddCommGroup V] [Module K V] (A : Coaction K (OqSL K q (N + 1)) V), IsSimpleStable A ⊤ →
      ∃! ν : YoungDiagram, ν.rowLen N = 0 ∧ ImageIso A (strandPow q (N + 1) ν.card).coaction .id (P ν) := by
  have := isLocalRing_of_isField hK
  have hq := h.qUnits hK
  have hr : ∀ ν : YoungDiagram, ν.rowLen N = 0 → ν.rowLen (N + 1) = 0 := fun ν h0 => by
    have := ν.rowLen_anti _ _ N.le_succ
    rw [h0] at this; exact Nat.le_zero.1 this
  choose P hP using fun (ν : YoungDiagram) (h0 : ν.rowLen N = 0) => exists_isChannel (R := K) (q := q) hq (hr ν h0) rfl
  let P' : ∀ ν : YoungDiagram, Op K (N + 1) ν.card := fun ν => if h0 : ν.rowLen N = 0 then P ν h0 else 0
  have hP' : ∀ ν, ν.rowLen N = 0 → IsChannel q ν (P' ν) := fun ν h0 => by simp only [P', h0, dite_true]; exact hP ν h0
  refine ⟨P', fun ν h0 => ⟨hP' ν h0, (hP' ν h0).isSimpleStable hK h⟩, fun {V} _ _ A hA => ?_⟩
  obtain ⟨φ, hφ, -⟩ := existsUnique_isIntegral hK h (Nat.succ_pos N)
  obtain ⟨m, f, hf, hf0⟩ := exists_isHom_ne_zero (strandPow q (N + 1)) hK hφ span_strandPow hA
  obtain ⟨κ, Q, hQ, hQ0⟩ := exists_isChannel_comp_ne_zero hq hf0
  have h1 := imageIso_of_ne_zero hQ.isHom hQ.idem (hQ.isSimpleStable hK h) hA hf hQ0
  obtain ⟨ν, hν, Q', hQ', h2⟩ := hQ.exists_reduced hK h
  refine ⟨ν, ⟨hν, (h1.trans rfl hQ'.idem h2).trans rfl (hP' ν hν).idem (hQ'.iso hq (hP' ν hν))⟩, fun μ hμ => ?_⟩
  have h3 := (h1.trans rfl hQ'.idem h2).symm.trans hQ'.idem (hP' μ hμ.1).idem hμ.2
  rcases le_total ν.card μ.card with hle | hle
  · exact (hQ'.shape_eq_of_le hq (hP' μ hμ.1) hν hμ.1 hle h3).symm
  · exact (hP' μ hμ.1).shape_eq_of_le hq hQ' hμ.1 hν hle h3.symm

/-- The list of the simple objects of the category of comodules. -/
theorem exists_simple_object_list {K : Type v} [CommRing K] {q : Kˣ} (hK : IsField K) (h : QIntNeZero q) (N : ℕ) :
    ∃ P : ∀ ν : YoungDiagram, Op K (N + 1) ν.card,
      (∀ ν, ν.rowLen N = 0 → IsChannel q ν (P ν) ∧ IsSimpleStable (strandPow q (N + 1) ν.card).coaction (LinearMap.range (P ν))) ∧
      ∀ X : SLCat K q (N + 1), CategoryTheory.Simple X →
        ∃! ν : YoungDiagram, ν.rowLen N = 0 ∧ ImageIso X.coaction (strandPow q (N + 1) ν.card).coaction .id (P ν) := by
  obtain ⟨P, h1, h2⟩ := exists_simple_list hK h N
  exact ⟨P, h1, fun X hX => h2 X.coaction (@isSimpleStable_of_simple K (OqSL K q (N + 1)) _ _ _ hK X hX)⟩

end IsField

end QOU.AlgebraicSubstrate.OqMat.WordTower
