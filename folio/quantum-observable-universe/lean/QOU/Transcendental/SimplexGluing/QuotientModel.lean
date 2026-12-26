import Mathlib.Topology.Separation.Regular

/-!
# SimplexGluing: two quotients of compact spaces with a common parametrisation

* `exists_quotient_homeo`: let `κ` and `ρ` be equivalence relations on compact Hausdorff spaces `V` and `W`, and let
  `ρ` be closed. Let `π : Q → V` and `ψ : Q → W` be continuous maps from a compact space. If `π` is onto, `ψ` meets
  every class of `ρ`, and `π q`, `π q'` are related by `κ` exactly when `ψ q`, `ψ q'` are related by `ρ`, then the
  two quotients are homeomorphic.

Archimedean step: T3 `exists_quotient_homeo`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **Two quotients with a common parametrisation.** -/
theorem exists_quotient_homeo {Q V W : Type*} [TopologicalSpace Q] [CompactSpace Q] [TopologicalSpace V] [T2Space V]
    [TopologicalSpace W] [CompactSpace W] [T2Space W] (κ : Setoid V) (ρ : Setoid W)
    (hρ : IsClosed {p : W × W | ρ p.1 p.2}) {π : Q → V} {ψ : Q → W} (cπ : Continuous π) (cψ : Continuous ψ)
    (sπ : ∀ v, ∃ q, π q = v) (sψ : ∀ w, ∃ q, ρ (ψ q) w) (h : ∀ q q', κ (π q) (π q') ↔ ρ (ψ q) (ψ q')) :
    ∃ e : Quotient κ ≃ Quotient ρ, Continuous e ∧ Continuous e.symm ∧
      ∀ q, e (Quotient.mk κ (π q)) = Quotient.mk ρ (ψ q) := by
  -- The second quotient is Hausdorff.
  have t2 : T2Space (Quotient ρ) := by
    refine ⟨fun a b hab => ?_⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep a
    obtain ⟨y, rfl⟩ := Quotient.exists_rep b
    have hxy : ¬ρ x y := fun h => hab (Quotient.sound h)
    have cl : ∀ x, IsClosed {w | ρ x w} := fun x => hρ.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨U, V, hU, hV, xU, yV, d⟩ := normal_separation (cl x) (cl y) (disjoint_left.2 fun w h1 h2 =>
      hxy (ρ.trans' h1 (ρ.symm' h2)))
    -- The classes inside an open set form an open set.
    have op : ∀ U : Set W, IsOpen U → IsOpen {a : Quotient ρ | ∀ w, Quotient.mk ρ w = a → w ∈ U} := fun U hU => by
      have : IsClosed (Prod.fst '' ({p : W × W | ρ p.1 p.2} ∩ Prod.snd ⁻¹' Uᶜ)) :=
        ((hρ.inter (hU.isClosed_compl.preimage continuous_snd)).isCompact.image continuous_fst).isClosed
      refine isOpen_coinduced.2 ?_
      convert this.isOpen_compl using 1
      ext w
      constructor
      · rintro h ⟨⟨w', w''⟩, ⟨h1, h2⟩, rfl⟩
        exact h2 (h w'' (Quotient.sound (ρ.symm' h1)))
      · intro h w' e
        by_contra hw
        exact h ⟨(w, w'), ⟨ρ.symm' (Quotient.exact e), hw⟩, rfl⟩
    exact ⟨_, _, op U hU, op V hV, fun w e => xU (ρ.symm' (Quotient.exact e)),
      fun w e => yV (ρ.symm' (Quotient.exact e)), disjoint_left.2 fun a h1 h2 => by
        obtain ⟨w, rfl⟩ := Quotient.exists_rep a
        exact disjoint_left.1 d (h1 w rfl) (h2 w rfl)⟩
  have qπ : IsQuotientMap π := cπ.isClosedMap.isQuotientMap cπ sπ
  choose g hg using sπ
  let F : Quotient κ → Quotient ρ := Quotient.lift (fun v => Quotient.mk ρ (ψ (g v))) fun v v' e =>
    Quotient.sound ((h _ _).1 (by rw [hg, hg]; exact e))
  have hF : ∀ q, F (Quotient.mk κ (π q)) = Quotient.mk ρ (ψ q) := fun q =>
    Quotient.sound ((h _ _).1 (by rw [hg]))
  have cF : Continuous F := continuous_quot_lift _ (qπ.continuous_iff.2 (by
    have : (fun v => Quotient.mk ρ (ψ (g v))) ∘ π = fun q => Quotient.mk ρ (ψ q) := funext hF
    rw [this]
    exact continuous_quot_mk.comp cψ))
  have bF : Function.Bijective F := by
    constructor
    · intro a b hab
      obtain ⟨v, rfl⟩ := Quotient.exists_rep a
      obtain ⟨v', rfl⟩ := Quotient.exists_rep b
      rw [← hg v, ← hg v', hF, hF] at hab
      rw [← hg v, ← hg v']
      exact Quotient.sound ((h _ _).2 (Quotient.exact hab))
    · intro b
      obtain ⟨w, rfl⟩ := Quotient.exists_rep b
      obtain ⟨q, hq⟩ := sψ w
      exact ⟨Quotient.mk κ (π q), (hF q).trans (Quotient.sound hq)⟩
  have cV : CompactSpace V := ⟨by rw [← qπ.surjective.range_eq]; exact isCompact_range cπ⟩
  refine ⟨Equiv.ofBijective F bF, cF, continuous_iff_isClosed.2 fun s hs => ?_, hF⟩
  convert cF.isClosedMap s hs using 1
  ext b
  constructor
  · intro hb
    exact ⟨_, hb, (Equiv.ofBijective F bF).apply_symm_apply b⟩
  · rintro ⟨a, ha, rfl⟩
    change (Equiv.ofBijective F bF).symm (Equiv.ofBijective F bF a) ∈ s
    rwa [Equiv.symm_apply_apply]

end QOU.Core.SimplexGluing
