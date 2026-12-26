import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `BraidClosureUnknotReal`, step 2 of 4: `strandPoly_deltaEquiv_unknot`

Split from `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`. Names and namespaces are unchanged.

Archimedean step: `strandPoly_deltaEquiv_unknot`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section reduce
variable {m : ℕ} {a : ℝ}

theorem strandPoly_deltaEquiv_unknot (ha : 1 ≤ a) {S : ℕ → ℝ × ℝ} (hS0 : S 0 = (-a, 0))
    (hSy : ∀ k < 2 * m, (S k).1 ≤ -1) :
    DeltaEquiv (PolygonalLink.single _ (strandPoly_isSimple ha hS0 hSy)) unknot := by
  let St : unitInterval → ℕ → ℝ × ℝ := fun t k => (1 - (t : ℝ)) • S k + (t : ℝ) • (-a, 0)
  have hSt0 : ∀ t, St t 0 = (-a, 0) := fun t => by
    simp only [St, hS0]; (ext <;> simp); ring
  have hSty : ∀ t, ∀ k < 2 * m, (St t k).1 ≤ -1 := fun t k hk => by
    obtain ⟨h0, h1⟩ := t.2
    have := hSy k hk
    simp only [St, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    nlinarith
  let V : unitInterval → Fin (2 * m + 2 + 3) → R3 := fun t i => sVert m a (St t) i
  have hV : Continuous V := by
    refine continuous_pi fun i => ?_
    simp only [V, sVert]
    split_ifs
    · refine continuous_pi fun j => ?_
      fin_cases j <;> simp [St] <;> fun_prop
    · exact continuous_const
  have hs : ∀ t, (polyOf ℝ (V t)).IsSimple := fun t => strandPoly_isSimple ha (hSt0 t) (hSty t)
  have hp := single_deltaEquiv_of_path V hV hs 0 1
  have e0 : polyOf ℝ (V 0) = strandPoly m a S := by
    show strandPoly m a (St 0) = strandPoly m a S
    congr 1; funext k; simp [St]
  have e1 : polyOf ℝ (V 1) = strandPoly m a (flatS a) := by
    show strandPoly m a (St 1) = strandPoly m a (flatS a)
    congr 1; funext k; simp [St, flatS, flatSK]
  rw [PolygonalLink.single_congr e0 (hs 0) (strandPoly_isSimple ha hS0 hSy)] at hp
  have hF : (strandPoly m a (flatS a)).IsSimple := e1 ▸ hs 1
  rw [PolygonalLink.single_congr e1 (hs 1) hF] at hp
  have hrot := PolygonalLink.deltaEquiv_single_rotateBy _ hF (2 * m + 1)
  have er : (strandPoly m a (flatS a)).rotateBy (2 * m + 1) =
      Polygon.ofList ℝ ([![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0], ![-a, -a, 0]] ++
        List.ofFn fun j : Fin (2 * m + 1) => flatChain a j) (by simp) := by
    have := Polygon.ofList_rotateBy (𝕜 := ℝ) (List.ofFn (strandPoly m a (flatS a)).v)
      (by simp [strandPoly_n]) (2 * m + 1)
    rw [Polygon.ofList_ofFn] at this
    rw [this]
    exact Polygon.ofList_congr _ (flat_rotate m a)
  have hR : (Polygon.ofList ℝ ([![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0],
      ![-a, -a, 0]] ++ List.ofFn fun j : Fin (2 * m + 1) => flatChain a j) (by simp)).IsSimple :=
    er ▸ (strandPoly m a (flatS a)).isSimple_rotateBy hF (2 * m + 1)
  rw [PolygonalLink.single_congr er _ hR] at hrot
  obtain ⟨hQ, hdrop⟩ := PolygonalLink.deltaEquiv_single_dropChain
    [![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0], ![-a, -a, 0]] (by simp)
    (flatChain a) (2 * m + 1) (fun j hj => by
      have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg _
      have hjr : (j : ℝ) ≤ 2 * m := by exact_mod_cast (by omega : j ≤ 2 * m)
      split_ifs with h0
      · subst h0
        apply mem_segment_of_x <;> simp [flatChain, flatChainK] <;> linarith
      · have hj1 : ((j - 1 : ℕ) : ℝ) = j - 1 := by
          rw [Nat.cast_sub (by omega)]; simp
        apply mem_segment_of_x <;> simp [flatChain, flatChainK, hj1] <;> linarith) hR
  have hrect := rect_deltaEquiv_unknot (x0 := -a) (x1 := (m : ℝ) + a) (y0 := -a) (y1 := a)
    (by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]) (by linarith) hQ
  exact Relation.EqvGen.trans _ _ _ hp (Relation.EqvGen.trans _ _ _ hrot
    (Relation.EqvGen.trans _ _ _ hdrop hrect))

end reduce
end GeomBraid
end QOU.MathlibExt.PL
