import MathlibExt.BraidBlocks
import Mathlib.Data.Real.Archimedean

/-!
# The simplicial volume of a closed braid is additive over blocks

Archimedean step: T3 linkVol_join

`linkVol B` is the infimum of the ℓ¹ norm over the real representatives of the volume class of the
closure of `B`. The two inequalities between representatives are proved over any linearly ordered
commutative ring in `MathlibExt.LinkVolumeClass`; here the infimum is taken over the reals, once.

For a hyperbolic link a meridian fixes one cusp of the universal cover, which places the vertices of
the simplices at the cusps. The hyperbolic volume then takes the value `Vol` on the volume class
[Inoue and Kabaya, arXiv:1012.2923, Theorem 7.5], and the ideal simplicial volume of the complement
is `Vol / v₃`, with `v₃` the volume of the regular ideal tetrahedron [Frigerio and Moraschini,
arXiv:1802.05223, Corollary 5]. That `linkVol` is this number is not formalised and not used here.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass MathlibExt.BraidBlocks
open GromovNorm (l1 l1_nonneg)

/-- The simplicial volume of the closure of a braid word. -/
def linkVol (B : Block) : ℝ :=
  ⨅ c : {c : OrbitChains.C ℝ (mer B.N B.w).Pts 4 // IsRep B.N B.w c}, l1 c.1

/-- **Additivity across one crossing.** The simplicial volume of the closed strand is zero, and that
of two blocks joined by one crossing is the sum of the simplicial volumes of the blocks. -/
theorem linkVol_join : linkVol strand = 0 ∧
    ∀ B ε B', linkVol (B.join ε B') = linkVol B + linkVol B' := by
  have hb : ∀ B : Block, BddBelow (Set.range
      fun c : {c : OrbitChains.C ℝ (mer B.N B.w).Pts 4 // IsRep B.N B.w c} => l1 c.1) :=
    fun B => ⟨0, by rintro _ ⟨c, rfl⟩; exact l1_nonneg _⟩
  have hn : ∀ B : Block,
      Nonempty {c : OrbitChains.C ℝ (mer B.N B.w).Pts 4 // IsRep B.N B.w c} :=
    fun B => ⟨⟨volChain ℝ B.N B.w, by rw [IsRep, sub_self]; exact Submodule.zero_mem _⟩⟩
  have h0 : ∀ B, 0 ≤ linkVol B := fun B => Real.iInf_nonneg fun c => l1_nonneg _
  refine ⟨le_antisymm ?_ (h0 _), fun B ε B' => le_antisymm ?_ ?_⟩
  · refine (ciInf_le (hb strand) ⟨0, ?_⟩).trans (by simp [l1])
    have : volChain ℝ strand.N strand.w = 0 := rfl
    rw [IsRep, this, sub_self]; exact Submodule.zero_mem _
  · haveI := hn B; haveI := hn B'
    have h1 : ∀ (a : {c : OrbitChains.C ℝ (mer B.N B.w).Pts 4 // IsRep B.N B.w c})
        (b : {c : OrbitChains.C ℝ (mer B'.N B'.w).Pts 4 // IsRep B'.N B'.w c}),
        linkVol (B.join ε B') - l1 b.1 ≤ l1 a.1 := fun a b => by
      obtain ⟨c, hc, hl⟩ := exists_rep_join B.valid B'.valid ε a.2 b.2
      exact sub_le_iff_le_add.2 ((ciInf_le (hb (B.join ε B')) ⟨c, hc⟩).trans hl)
    have h2 : linkVol (B.join ε B') - linkVol B ≤ linkVol B' :=
      le_ciInf fun b => sub_le_comm.1 (le_ciInf fun a => h1 a b)
    exact sub_le_iff_le_add'.1 h2
  · haveI := hn (B.join ε B')
    refine le_ciInf fun c => ?_
    obtain ⟨a, b, ha, hb', hl⟩ := exists_rep_split B.valid B'.valid ε c.2
    exact (add_le_add (ciInf_le (hb B) ⟨a, ha⟩) (ciInf_le (hb B') ⟨b, hb'⟩)).trans hl

end MathlibExt.LinkVolume
