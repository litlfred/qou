/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Alt
import MathlibExt.Smearing.StraightFamily
import MathlibExt.SimplexLift
import MathlibExt.StraightDegree.Geometry
import MathlibExt.LocalClassExtension

/-!
# Cusp tuples and singular simplices of a quotient

Let `p : Y → M` be a covering whose fibres are the orbits of `Γ`, with straight simplices in `Y`, and
let `K ⊆ M` be a set whose complement is covered by horoballs `U c` (`Cusps.Quot`). A tuple of points
of `Y` gives the image in `M` of the straight simplex on it (`str`), and a singular simplex of `M`
gives the cusps of the vertices of a lift to `Y` (`back`). Both maps respect boundaries up to
translates, and going there and back is `κ` up to translates. A simplex in the complement of `K` lifts
into one horoball, so all its vertices give the same cusp.

Hence, if the chain of `M` given by a chain `y` of tuples is a boundary modulo simplices off `K`, then
`κ y` is zero up to boundaries, translates and signed permutations (`Quot.push_mem_bd`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp Set MathlibExt.OrbitChains MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.Smearing MathlibExt.StraightDegree MathlibExt.LocalHomology
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality

variable {R : Type} [CommRing R] {Γ S Y M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ Y]
  [TopologicalSpace Y] [TopologicalSpace M]

/-- The quotient `p : Y → M` by `Γ`, with straight simplices `st`, horoballs `U c` that cover the part
off `K`, and smaller horoballs `H.B c` that stay off `K`. -/
structure Cusps.Quot (H : Cusps Γ S Y) (st : Straight Γ Y) (p : C(Y, M)) (K : Set M)
    (U : S → Set Y) : Prop where
  cov : IsCoveringMap p
  surj : Function.Surjective p
  inv : ∀ (g : Γ) y, p (g • y) = p y
  deck : ∀ y y', p y = p y' → ∃ (g : Γ) (f : Y ≃ₜ Y), (∀ z, f z = g • z) ∧ g • y = y'
  isOpen : ∀ c, IsOpen (U c)
  κ_U : ∀ c, ∀ y ∈ U c, H.κ y = c
  cover : ∀ y, p y ∉ K → ∃ c, y ∈ U c
  off : ∀ c, ∀ y ∈ H.B c, p y ∉ K
  conv : ∀ c (n : ℕ) (v : Fin (n + 1) → Y), (∀ i, v i ∈ H.B c) → ∀ t, st.S n v t ∈ H.B c

variable (R) in
/-- The chain of `M` of a chain of tuples. -/
def str (st : Straight Γ Y) (p : C(Y, M)) (n : ℕ) : C R Y (n + 1) →ₗ[R] SC (singular M) R n :=
  lmapDomain R R fun v => p.comp (st.S n v)

theorem str_single (st : Straight Γ Y) (p : C(Y, M)) {n : ℕ} (v : Fin (n + 1) → Y) (a : R) :
    str R st p n (single v a) = single (α := (singular M).S n) (p.comp (st.S n v)) a :=
  Finsupp.mapDomain_single

theorem sbd_str (st : Straight Γ Y) (p : C(Y, M)) {n : ℕ} (c : C R Y (n + 2)) :
    sbd n (str R st p (n + 1) c) = str R st p n (d R Y (n + 1) c) := by
  suffices h : sbd n ∘ₗ str R st p (n + 1) = str R st p n ∘ₗ d R Y (n + 1) from
    LinearMap.congr_fun h c
  refine chain_ext fun v => ?_
  simp only [LinearMap.comp_apply, str_single, d_single, dS, map_sum, map_smul]
  refine (sbd_single _ _).trans (Finset.sum_congr rfl fun i _ => ?_)
  congr 2
  exact ContinuousMap.ext fun t => congrArg p (st.face n i v t)

namespace Cusps.Quot

variable {H : Cusps Γ S Y} {st : Straight Γ Y} {p : C(Y, M)} {K : Set M} {U : S → Set Y}
  (Q : H.Quot st p K U)

include Q

theorem str_mem {n : ℕ} {c : C R Y (n + 1)} (hc : c ∈ trans R Y Γ (n + 1) ⊔ H.on R (n + 1)) :
    str R st p n c ∈ (onSetCpx R (inS Kᶜ)).N n := by
  have h1 : trans R Y Γ (n + 1) ≤ ((onSetCpx R (inS Kᶜ)).N n).comap (str R st p n) :=
    trans_le_comap _ _ fun s g => by
      have : p.comp (st.S n (g • s)) = p.comp (st.S n s) := ContinuousMap.ext fun t =>
        (congrArg p (st.smul n g s t)).trans (Q.inv g _)
      rw [str_single, str_single, this, sub_self]; exact Submodule.zero_mem _
  have h2 : H.on R (n + 1) ≤ ((onSetCpx R (inS Kᶜ)).N n).comap (str R st p n) := fun c hc =>
    mem_of_single (str R st p n) ((onSetCpx R (inS Kᶜ)).N n) (fun s hs => by
      obtain ⟨a, hs⟩ := hs
      rw [str_single]
      have h3 : ∀ x ∈ range (p.comp (st.S n s)), x ∈ Kᶜ := by
        rintro _ ⟨t, rfl⟩
        exact Q.off a _ (Q.conv a n s hs t)
      exact SmallSingularChains.single_mem_Csm (V := inS (Kᶜ : Set M)) ⟨(), h3⟩) hc
  exact sup_le h1 h2 hc

/-- Two lifts of a simplex differ by an element of `Γ`. -/
theorem exists_smul {n : ℕ} {τ τ' : C(Δ n, Y)} (h : p.comp τ = p.comp τ') :
    ∃ g : Γ, ∀ t, τ' t = g • τ t := by
  obtain ⟨g, f, hf, hg⟩ := Q.deck (τ (vert n 0)) (τ' (vert n 0)) (DFunLike.congr_fun h _)
  have e : (f : C(Y, Y)).comp τ = τ' := lift_unique Q.cov (t := vert n 0)
    ((ContinuousMap.ext fun t => by
      show p (f (τ t)) = p (τ t)
      rw [hf, Q.inv]).trans h) ((hf _).trans hg)
  exact ⟨g, fun t => by rw [← e]; exact hf _⟩

/-- A simplex over the complement of `K` lies in one horoball. -/
theorem exists_cusp {n : ℕ} (τ : C(Δ n, Y)) (h : ∀ t, p (τ t) ∉ K) : ∃ c, ∀ t, H.κ (τ t) = c := by
  obtain ⟨c, hc⟩ := Q.cover _ (h (vert n 0))
  have hcl : IsClopen (τ ⁻¹' U c) := by
    refine ⟨isOpen_compl_iff.1 ?_, (Q.isOpen c).preimage τ.continuous⟩
    have : (τ ⁻¹' U c)ᶜ = ⋃ a : {a : S // a ≠ c}, τ ⁻¹' U a := by
      ext t
      simp only [mem_compl_iff, mem_preimage, mem_iUnion]
      refine ⟨fun ht => ?_, fun ⟨a, ha⟩ hn => a.2 ((Q.κ_U _ _ ha).symm.trans (Q.κ_U _ _ hn))⟩
      obtain ⟨a, ha⟩ := Q.cover _ (h t)
      exact ⟨⟨a, fun e => ht (e ▸ ha)⟩, ha⟩
    rw [this]
    exact isOpen_iUnion fun a => (Q.isOpen a).preimage τ.continuous
  exact ⟨c, fun t => Q.κ_U c _ (hcl.eq_univ ⟨vert n 0, hc⟩ ▸ mem_univ t : t ∈ τ ⁻¹' U c)⟩

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
variable (R) in
include Q in
/-- **Back to the cusps.** Every singular simplex of `M` gives a tuple of cusps, the cusps of the vertices of a
lift. On straight chains this is `κ` up to translates, it sends boundaries to boundaries, and it
sends simplices off `K` to tuples with a repeated cusp. -/
theorem exists_back (n : ℕ) : ∃ v : C(Δ (n + 1), M) → Fin (n + 2) → S,
    let bk : SC (singular M) R (n + 1) →ₗ[R] C R S (n + 2) := lmapDomain R R v
    (∀ y, bk (str R st p (n + 1) y) - push R H.κ (n + 2) y ∈ rel R Γ S (n + 2)) ∧
      (∀ t, bk (sbd (n + 1) t) ∈ bd R Γ S (n + 2)) ∧
      ∀ u ∈ (onSetCpx R (inS Kᶜ)).N (n + 1), bk u ∈ rel R Γ S (n + 2) := by
  choose l hl using fun (n : ℕ) (σ : C(Δ n, M)) => LinearSimplices.exists_lift Q.cov Q.surj σ
  let v : ∀ n, C(Δ n, M) → Fin (n + 1) → S := fun n σ => H.κ ∘ vts (l n σ)
  let bk : ∀ n, SC (singular M) R n →ₗ[R] C R S (n + 1) := fun n => lmapDomain R R (v n)
  have hbk : ∀ n (σ : C(Δ n, M)), bk n (single (α := (singular M).S n) σ 1) = single (v n σ) 1 :=
    fun n σ => Finsupp.mapDomain_single
  have hv : ∀ n (τ : C(Δ n, Y)), ∃ g : Γ, v n (p.comp τ) = g • (H.κ ∘ vts τ) := fun n τ => by
    obtain ⟨g, hg⟩ := Q.exists_smul (hl n (p.comp τ)).symm
    exact ⟨g, funext fun i => (congrArg H.κ (hg _)).trans (H.κ_smul g _)⟩
  refine ⟨v (n + 1), fun y => ?_, fun t => ?_, fun u hu => ?_⟩
  · show bk (n + 1) (str R st p (n + 1) y) - push R H.κ (n + 2) y ∈ rel R Γ S (n + 2)
    let f := bk (n + 1) ∘ₗ str R st p (n + 1) - push R H.κ (n + 2)
    have : f y ∈ rel R Γ S (n + 2) := mem_of_single (P := Set.univ) f _ (fun s _ => by
      obtain ⟨g, hg⟩ := hv (n + 1) (st.S (n + 1) s)
      have e : vts (st.S (n + 1) s) = s := funext fun i => st.vertex _ _ i
      have := smul_mem_rel (R := R) (H.κ ∘ s) g
      rw [e] at hg
      rw [LinearMap.sub_apply, LinearMap.comp_apply, str_single, hbk, push_single, hg]
      exact this) (by simp)
    exact this
  · show bk (n + 1) (sbd (n + 1) t) ∈ bd R Γ S (n + 2)
    let f : SC (singular M) R (n + 2) →ₗ[R] C R S (n + 2) := bk (n + 1) ∘ₗ sbd (n + 1)
    suffices h : ∀ σ : C(Δ (n + 2), M), f (single (α := (singular M).S (n + 2)) σ 1) ∈
        bd R Γ S (n + 2) by
      have : f t ∈ bd R Γ S (n + 2) := by
        rw [← Finsupp.sum_single t, Finsupp.sum, map_sum]
        refine Submodule.sum_mem _ fun σ _ => ?_
        rw [← smul_single_one, map_smul]
        exact Submodule.smul_mem _ _ (h σ)
      exact this
    intro σ
    have e : f (single (α := (singular M).S (n + 2)) σ 1) - dS R (v (n + 2) σ) ∈
        rel R Γ S (n + 2) := by
      show bk (n + 1) (sbd (n + 1) (single _ 1)) - _ ∈ _
      rw [sbd_single, map_sum, dS, ← Finset.sum_sub_distrib]
      refine Submodule.sum_mem _ fun i _ => ?_
      rw [map_smul, ← smul_sub]
      refine Submodule.smul_mem _ _ ?_
      obtain ⟨g, hg⟩ := hv (n + 1) ((l (n + 2) σ).comp (linC (fv (n + 1) i)))
      have e1 : p.comp ((l (n + 2) σ).comp (linC (fv (n + 1) i))) =
          (singular M).act (fv (n + 1) i) σ := by
        rw [← ContinuousMap.comp_assoc, hl]; rfl
      have e2 : H.κ ∘ vts ((l (n + 2) σ).comp (linC (fv (n + 1) i))) =
          v (n + 2) σ ∘ i.succAbove := funext fun k =>
        congrArg H.κ (vts_act (l (n + 2) σ) (fv (n + 1) i) k)
      rw [e1, e2] at hg
      rw [hbk, hg]
      exact smul_mem_rel _ g
    have := Submodule.add_mem _ (rel_le_bd _ e) (d_mem_bd (R := R) (G := Γ) (single (v (n + 2) σ) 1))
    rwa [d_single, sub_add_cancel] at this
  · show bk (n + 1) u ∈ rel R Γ S (n + 2)
    rw [← Finsupp.sum_single u, Finsupp.sum, map_sum]
    refine Submodule.sum_mem _ fun σ hσ => ?_
    rw [← smul_single_one, map_smul, hbk]
    refine Submodule.smul_mem _ _ (single_mem_rel fun hi => ?_)
    obtain ⟨_, h⟩ := (mem_supported R _).1 hu hσ
    obtain ⟨c, hc⟩ := Q.exists_cusp (l (n + 1) σ) fun t => by
      rw [show p (l (n + 1) σ t) = (show C(Δ (n + 1), M) from σ) t from
        DFunLike.congr_fun (hl (n + 1) σ) t]
      exact h ⟨t, rfl⟩
    exact zero_ne_one (hi ((hc (vert _ 0)).trans (hc (vert _ 1)).symm))

include Q in
/-- If a chain of tuples of points gives a boundary modulo simplices off `K`, its cusps give a boundary. -/
theorem push_mem_bd {n : ℕ} {y : C R Y (n + 2)} (t : SC (singular M) R (n + 2))
    (ht : str R st p (n + 1) y - sbd (n + 1) t ∈ (onSetCpx R (inS Kᶜ)).N (n + 1)) :
    push R H.κ (n + 2) y ∈ bd R Γ S (n + 2) := by
  obtain ⟨v, h1, h2, h3⟩ := Q.exists_back R n
  have := Submodule.sub_mem _ (Submodule.add_mem _ (rel_le_bd _ (h3 _ ht)) (h2 t))
    (rel_le_bd _ (h1 y))
  rwa [map_sub, sub_add_cancel, sub_sub_cancel] at this

end Cusps.Quot

end MathlibExt.CuspChains
