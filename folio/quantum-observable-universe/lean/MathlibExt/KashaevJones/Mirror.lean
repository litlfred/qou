import MathlibExt.KashaevJones.OpenInvariant

/-!
# The mirror image of an enhanced Yang–Baxter operator

If `(R, μ, α, β)` is an enhanced Yang–Baxter operator, then so is `(R⁻¹, μ, α⁻¹, β)`. Its open invariant of a braid is the open invariant of `(R, μ, α, β)` of the
braid with every crossing changed.

* `Enhanced.mirror`, `Enhanced.mirror_openInv`.
-/

set_option autoImplicit false

namespace MathlibExt.KashaevJones

open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]

namespace Enhanced

variable (S : Enhanced R ι)

/-- **The mirror image** of an enhanced Yang–Baxter operator. -/
noncomputable def mirror : Enhanced R ι where
  br := S.br⁻¹
  mu := S.mu
  al := S.al⁻¹
  be := S.be
  yb := by
    have h := S.yb
    have key : ∀ a b : (Op R ((ι × ι) × ι))ˣ, a.1 * b.1 * a.1 = b.1 * a.1 * b.1 → (a⁻¹).1 * (b⁻¹).1 * (a⁻¹).1 = (b⁻¹).1 * (a⁻¹).1 * (b⁻¹).1 := by
      intro a b e
      have e' : a * b * a = b * a * b := Units.ext e
      have := congrArg (fun u => (u⁻¹).1) e'
      simpa only [mul_inv_rev, Units.val_mul, mul_assoc] using this
    exact key (Units.map (ampL (R := R) (J := ι × ι) (K := ι)).toMonoidHom S.br) (Units.map (last2 (R := R) (J := ι) (K := ι)).toMonoidHom S.br) h
  comm := ((show Commute (ampL S.mu * ampR S.mu) S.br.1 from S.comm).units_inv_right).eq
  pos := S.neg
  neg := by rw [inv_inv, inv_inv]; exact S.pos

/-- **The open invariant of the mirror image** is the open invariant of the braid with every crossing changed. -/
theorem mirror_openInv {n : ℕ} (M : BraidGroup n →* BraidGroup n) (hM : ∀ i, M (σ i) = (σ i)⁻¹) (b : BraidGroup n) :
    S.mirror.openInv n b = S.openInv n (M b) := by
  have h : S.mirror.rep n b = S.rep n (M b) ∧ writhe n (M b) = -writhe n b := by
    let T : Subgroup (BraidGroup n) :=
      { carrier := {b | S.mirror.rep n b = S.rep n (M b) ∧ writhe n (M b) = -writhe n b}
        one_mem' := by simp [writhe]
        mul_mem' := fun {a b} ha hb => by
          refine ⟨by rw [map_mul, map_mul, map_mul, ha.1, hb.1], ?_⟩
          rw [map_mul, writhe_mul, writhe_mul, ha.2, hb.2]; ring
        inv_mem' := fun {a} ha => by
          refine ⟨by rw [map_inv, map_inv, map_inv, ha.1], ?_⟩
          rw [map_inv, writhe_inv, writhe_inv, ha.2] }
    have htop : T = ⊤ := by
      refine eq_top_iff.2 ((PresentedGroup.closure_range_of _).ge.trans ((Subgroup.closure_le _).2 ?_))
      rintro _ ⟨i, rfl⟩
      refine ⟨?_, ?_⟩
      · change S.mirror.rep n (σ i) = S.rep n (M (σ i))
        have g : ∀ m j, gen (S.br⁻¹) m j = (gen S.br m j)⁻¹ := by
          intro m
          induction m with
          | zero => exact fun _ => inv_one.symm
          | succ m ih =>
            intro j
            rcases m with _ | m
            · exact inv_one.symm
            · rw [gen, gen]
              split_ifs
              · exact map_inv _ _
              · rw [ih]; exact map_inv _ _
        rw [hM, map_inv, rep, rep, braidRep_σ, braidRep_σ]
        exact g _ _
      · change writhe n (M (σ i)) = -writhe n (σ i)
        rw [hM, writhe_inv]
    have : b ∈ T := by rw [htop]; trivial
    exact this
  rw [openInv, openInv, h.1, h.2]
  change (((S.al⁻¹) ^ (-writhe n b) * S.be ^ (-((n : ℤ) + 1)) : Rˣ) : R) • _ = _
  rw [inv_zpow', neg_neg]
  rfl

end Enhanced

end MathlibExt.KashaevJones
