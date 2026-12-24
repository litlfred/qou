/-
  `0 < vol m` for a realised manifold — the field `HyperbolicVolumeBridge` declined to
  assume, now DERIVED.

  Bean `qou-0ag0`; the payoff of `Archimedean/BlochWignerPositive.lean`.

  ═══ WHAT THIS SETTLES ═══

  `MathlibExt/ManifoldVolumeBridge.lean` records positivity as the second thing it does not
  prove, and deliberately does not carry it as a class field:

      "So it is left open rather than assumed as a further class field, which would have
       been the easy and dishonest move."

  That judgement is vindicated rather than overturned.  The class was right not to assume
  it, and the corpus can now prove it: `BlochWignerPositive.volume_pos` gives every ideal
  tetrahedron a strictly positive volume, a triangulation's volume is the sum over its
  tetrahedra, and the bridge transports that to the manifold.

  ═══ THE NONEMPTINESS HYPOTHESIS IS REAL, NOT DECORATION ═══

  `0 < n` cannot be dropped.  `IdealTriangulation 0` is a legitimate inhabitant — an empty
  family `Fin 0 → IdealTetrahedron` — and its volume is the empty sum, `0`.  So a bridge
  instance admitting an empty realising triangulation genuinely has a manifold of volume
  zero, and no strengthening of the tetrahedron result can rule that out.  This is the same
  species of degenerate model the class's own `realisable` field exists to exclude, one
  level down: there the danger was `Realises := fun _ _ => False`, here it is `Realises`
  holding only of the empty triangulation.

  -- Ref: [thurston1978] Ch. 4, §§4.1–4.4 and Ch. 7, §§7.1–7.2 — held copy, library/thurston
  -- Ref: [futer-gueritaud-angled] Def 2.4, Prop 2.5 (gluing equations give the hyperbolic metric); Thm 1.2 (complete structure = critical point of volume on angle structures) — held copy
  -- Ref: [neumann-zagier1985] §2
-/
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive
import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumeBridge

namespace QOU.MathlibExt.ManifoldVolumePositive

/-! Archimedean step: T3 `triangulation_volume_pos`. The remaining 3 statement(s) of this file are one per module in the `ManifoldVolumePositive/` chain; import `QOU.Transcendental.BraidKnotOctonion.ManifoldVolumePositive.VolPosOfRealisesPrime` for all of them. -/

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint

/-- **A nonempty ideal triangulation has strictly positive volume.**

Each tetrahedron contributes strictly positively (`BlochWignerPositive.volume_pos`), and
`0 < n` makes the index set nonempty — without which the sum is empty and the volume is
`0`. -/
theorem triangulation_volume_pos {n : ℕ} (hn : 0 < n) (T : IdealTriangulation n) :
    0 < T.volume := by
  rw [IdealTriangulation.volume_def]
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  exact Finset.sum_pos (fun i _ => BlochWignerPositive.volume_pos (T.tet i))
    Finset.univ_nonempty


end QOU.MathlibExt.ManifoldVolumePositive
