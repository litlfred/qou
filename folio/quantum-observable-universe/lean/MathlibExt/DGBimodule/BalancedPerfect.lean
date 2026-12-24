import MathlibExt.DGBimodule.BaseParts
import MathlibExt.DGBimodule.FiniteHomotopy
import MathlibExt.DGBimodule.FlatTail
import MathlibExt.DGBimodule.PartialResolution

/-!
# A balanced dualizing complex is perfect over the base ring in each degree

`L` is a connected graded algebra over a commutative ring `R`, left noetherian, whose parts are projective `R`-modules. Then
every balanced dualizing complex `X` over `L` is isomorphic, in the derived category of graded bimodules, to a complex that is
perfect over `R` in each degree. Hence `X` is rigid.

Let `I` be the injective resolution of `X`. The parts of `I` are injective `R`-modules (`injective_part`), and injective
`R`-modules have flat dimension at most some `m` (`exists_good`). Take a quasi-isomorphism `F → Y` onto a truncation of `I`, with
`F` projective above a degree `q` that is lower than all degrees of `Y` by more than `m`. The cocycles of `F` of degree `q + 1`
are then flat, and they replace the terms of `F` of degree at most `q`. The result is bounded, its cohomology is finitely
generated over `R` in each degree, and all its terms are projective except for a flat one in the lowest degree. Such a complex is
perfect (`isPerfect_of_flat`).
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- The parts of a truncation. -/
theorem good_trunc {h : IsInternal 𝓛} {hn : ∀ n < 0, 𝓛 n = ⊥} {I : Bi 𝓛} {e : ℤ} {m : ℕ} {i : ℤ × ℤ} (hI : Good R m (I.gr i)) :
    Good R m ((trunc h hn I e).gr i) := by
  by_cases he : e ≤ i.2
  · exact hI.of_retract (((⨆ i, truncGr I e i).subtype ∘ₗ ((trunc h hn I e).gr i).subtype).codRestrict (I.gr i) fun x =>
      truncGr_le I e i x.2) (((I.gr i).subtype.codRestrict (⨆ i, truncGr I e i) fun x =>
        Submodule.mem_iSup_of_mem i (mem_truncGr he x.2)).codRestrict ((trunc h hn I e).gr i) fun x => mem_truncGr he x.2)
      fun x => rfl
  · have : (trunc h hn I e).gr i = ⊥ := by
      rw [eq_bot_iff]
      exact fun x hx => (Submodule.mem_bot R).2 (trunc_low (p := i.1) (g := i.2) (by omega) hx)
    rw [this]; exact good_of_flat m

/-- **A balanced dualizing complex is perfect over the base ring in each degree**, up to isomorphism in the derived category. -/
theorem IsBalancedDualizing.exists_perfect [IsNoetherianRing L] (h : IsConn 𝓛) (hp : ∀ n, Module.Projective R (𝓛 n)) {X : Bi 𝓛}
    (hX : IsBalancedDualizing h.graded X) : ∃ F, IsPerfect F ∧ BiCpx.QIso F X := by
  obtain ⟨⟨hfg, -, -⟩, I, hI, hΓ, -⟩ := hX
  haveI := h.noetherian
  have hf := finite_part h
  have hin := h.graded.internal
  obtain ⟨m, hm⟩ := exists_good h hp hI.bounded hI.left hΓ
  obtain ⟨e, he⟩ := (IsFinCoh.of_fgLeft h.graded h.nonneg hf hI.bounded (FGLeft.of_qiso hI.qiso hfg)).low
  let Y := trunc hin h.nonneg I e
  have hYX : BiCpx.QIso Y X := (BiCpx.QIso.of_quasiIso _ (truncHom_isQuasiIso (hL := hin) (hn := h.nonneg) he)).trans hI.qiso.symm
  have hYg : ∀ p g, Good R m (Y.gr (p, g)) := fun p g => by
    haveI := injective_part h.graded hp hI.left p g
    exact good_trunc (hm _)
  have hYb : Y.Bounded := trunc_bounded hI.bounded
  obtain ⟨N, hN⟩ := hYb
  have hYl : ∀ p g, g < e → Y.gr (p, g) = ⊥ := fun p g hg => by
    rw [eq_bot_iff]
    exact fun x hx => (Submodule.mem_bot R).2 (trunc_low hg hx)
  have hY1 : ∀ p g, N < p → Y.gr (p, g) = ⊥ := fun p g hp => hN p g (lt_of_lt_of_le hp (le_abs_self p))
  have hY2 : ∀ p g, p < -N → Y.gr (p, g) = ⊥ := fun p g hp => hN p g (lt_of_lt_of_le (by omega) (neg_le_abs p))
  obtain ⟨q, hq⟩ : ∃ q : ℤ, q = -N - m - 2 := ⟨_, rfl⟩
  obtain ⟨F, f, f1, ⟨n, hn⟩, f3, f4, f5⟩ := exists_partial_resolution h.graded h.nonneg hp (N - q).toNat Y ⟨N, hN⟩ hY1 hYl
  have f5' : ∀ p g, q < p → Module.Projective R (F.gr (p, g)) := fun p g hqp => f5 p g (by omega)
  have hprod : ∀ p g, q ≤ p → Good R m ((cone f).gr (p, g)) := fun p g hqp => by
    haveI := f5' (p + 1) g (by omega)
    exact good_prod (good_of_flat m) (hYg p g)
  have hflat : ∀ p g, q ≤ p → p < -N → Module.Flat R ((cone f).gr (p, g)) := fun p g hqp hpN => by
    haveI := f5' (p + 1) g (by omega)
    refine Good.flat (good_prod (p := F.gr (p + 1, g)) (q := Y.gr (p, g)) (good_of_flat 0) ?_)
    rw [hY2 p g hpN]; exact good_of_flat 0
  have hz : ∀ g, Good R 0 (cyc F (q + 1, g)) := fun g => by
    refine good_cyc_of_cone (f := f) (hY2 _ _ (by omega)) (good_cocycles (m := m) (a := -N) (b := N)
      (cone_exact f1) (fun p hpN => ?_) (fun p => hprod p g) (fun p => hflat p g) (by omega))
    change (F.gr (p + 1, g)).prod (Y.gr (p, g)) = ⊥
    rw [f3 _ _ (by omega), hY1 _ _ hpN, Submodule.prod_bot]
  obtain ⟨φ, hφ⟩ := exists_tail (h := hin) (q := q) f1 fun p g hpq => hY2 p g (by omega)
  have hTX : BiCpx.QIso (tailCpx hin F q) X := (BiCpx.QIso.of_quasiIso _ hφ).trans hYX
  have hTb : (tailCpx hin F q).Bounded := ⟨|n| + 1, fun p g hpn => by
    have h1 := le_abs_self n
    have h2 := abs_add_le (p + 1) (-1)
    rw [add_neg_cancel_right, abs_neg, abs_one] at h2
    exact tail_bot_of (hn _ _ (by omega)) (hn _ _ (by omega))⟩
  refine ⟨_, isPerfect_of_flat hTb ⟨e, fun p g hg => tail_bot_of (f4 _ _ hg) (f4 _ _ hg)⟩ (fun p g => ?_)
    (IsFinCoh.of_fgLeft h.graded h.nonneg hf hTb (FGLeft.of_qiso hTX.symm hfg)).finite, hTX⟩
  obtain hpq | rfl | hpq := lt_trichotomy p q
  · exact Or.inl (projective_bot (tail_bot (i := (p, g)) hpq))
  · haveI := f5' (p + 1) g (by omega)
    exact Or.inr ⟨tail_bot (i := (p - 1, g)) (by change p - 1 < p; omega), (tail_flat (hz g)).flat, tail_projective (by omega)⟩
  · haveI := f5' p g hpq
    exact Or.inl (tail_projective hpq)

/-- **A balanced dualizing complex is a rigid dualizing complex**, over every commutative base ring. -/
theorem IsBalancedDualizing.isRigidDualizing [IsNoetherianRing L] (h : IsConn 𝓛) (hp : ∀ n, Module.Projective R (𝓛 n)) {X : Bi 𝓛}
    (hX : IsBalancedDualizing h.graded X) : IsRigidDualizing h.graded X := by
  obtain ⟨F, hF, hFX⟩ := hX.exists_perfect h hp
  exact ⟨hX.1, hX.isRigid h hp hF hFX⟩

end MathlibExt.DGBimodule
