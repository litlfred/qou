import QOU.Core.GluingLanes
import QOU.Transcendental.HyperbolicVolume.Angled.Converse
import QOU.Transcendental.HyperbolicVolume.Angled.FacePairing
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeRoot

/-!
# Face pairings from the edge and completeness equations

If the shape parameters solve the edge equations and the completeness equations, then the faces have
pairings in `SL(2, ℂ)` that match the tetrahedra and have holonomy `1` around every edge.

Horospheres exist by the completeness equations. Scale the vector of every ideal vertex by a square
root of the size of its horosphere; then the face pairings preserve these vectors up to sign, and
`exists_signed_pairing` corrects the signs.

Archimedean step: T3 exists_isPairing
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing

/-- **The edge and completeness equations give face pairings with trivial edge holonomy.** -/
theorem exists_isPairing {n : ℕ} {G : Gluing n} (h : G.WellFormed) (hr : NoReversedEdge G)
    {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p) (hE : EdgeEquations G (shape p))
    (hH : CompletenessEquations G (shape p)) : ∃ M, IsPairing G p M := by
  obtain ⟨M, hM, hV⟩ := exists_facePairing h hp
  choose c c0 hc using hV
  obtain ⟨q, q2, q3, qe⟩ := exists_shapeRoot hp hE
  let V : Fin n → Fin 4 → Fin 2 → ℂ := fun i m => stdVertexOf 1 0 (p (i, 0)) (p (i, 2)) m
  have hc' : ∀ i k m (hm : m ≠ k), (M i k).1.mulVec (V i m) =
    c i k m hm • V (G.partner i k).1 (G.perm i k m) := hc
  let D : PlacedIdealGluing n :=
    { toGluing := G
      g := fun _ => 1
      t := fun _ => 0
      α := fun i => p (i, 0)
      β := fun i => p (i, 1)
      γ := fun i => p (i, 2)
      pair := M
      V := V }
  have hD : D.angleOf = p := by
    ext ⟨i, c⟩
    fin_cases c <;> rfl
  have hsum : ∀ i, p (i, 0) + p (i, 1) + p (i, 2) = Real.pi := fun i => by
    rw [← hp.tet i, Fin.sum_univ_three]
  obtain ⟨ψ, ψ0, hψ⟩ := exists_horospheres D h (fun i c => by rw [hD]; exact hp.pos i c) hsum
    (fun i m => ⟨1, one_ne_zero, (one_smul _ _).symm⟩)
    (fun i k m hm => ⟨_, hc' i k m hm⟩) (by rwa [hD])
  have r0 : ∀ i m, ∃ r : ℂˣ, (r : ℂ) ^ 2 = ψ i m := fun i m => by
    obtain ⟨r, hr⟩ := IsAlgClosed.exists_pow_nat_eq (ψ i m) two_pos
    exact ⟨Units.mk0 r fun e => ψ0 i m (by rw [← hr, e, zero_pow two_ne_zero]), hr⟩
  choose r hr2 using r0
  have hB := fun i => shape_bracket (p := p) (i := i) (hp.pos i) (hsum i) 1 0
  let U : Fin n → Fin 4 → Fin 2 → ℂ := fun i m => ((r i m)⁻¹ : ℂˣ) • V i m
  have hUV : ∀ i k l, U i k 0 * U i l 1 - U i k 1 * U i l 0 =
      ((r i k)⁻¹ : ℂˣ) * ((r i l)⁻¹ : ℂˣ) * bracket (V i k) (V i l) := fun i k l => by
    simp only [U, Pi.smul_apply, Units.smul_def, smul_eq_mul, bracket]
    ring
  have hU0 : ∀ i k l, k ≠ l → U i k 0 * U i l 1 - U i k 1 * U i l 0 ≠ 0 := fun i k l hkl => by
    rw [hUV]
    exact mul_ne_zero (mul_ne_zero (Units.ne_zero _) (Units.ne_zero _)) ((hB i).1 k l hkl)
  let lam : Fin n → Fin 4 → Fin 4 → ℂˣ := fun i k l =>
    if hkl : k ≠ l then Units.mk0 _ (hU0 i k l hkl) else 1
  have hlam : ∀ i k l, k ≠ l → (lam i k l : ℂ) = U i k 0 * U i l 1 - U i k 1 * U i l 0 :=
    fun i k l hkl => by simp only [lam, dif_pos hkl, Units.val_mk0]
  let e : Fin n → Fin 4 → Fin 4 → ℂˣ := fun i k m => if hm : m ≠ k then
    Units.mk0 (c i k m hm) (c0 i k m hm) * r (G.partner i k).1 (G.perm i k m) * (r i m)⁻¹ else 1
  have he : ∀ i k m (hm : m ≠ k), e i k m = Units.mk0 (c i k m hm) (c0 i k m hm) *
      r (G.partner i k).1 (G.perm i k m) * (r i m)⁻¹ := fun i k m hm => dif_pos hm
  have he2 : ∀ i k m, m ≠ k → e i k m * e i k m = 1 := fun i k m hm => by
    have := hψ i k m _ hm (hc' i k m hm)
    change _ * ψ (G.partner i k).1 (G.perm i k m) = _ at this
    rw [← hr2, ← hr2] at this
    have : (Units.mk0 (c i k m hm) (c0 i k m hm) * r (G.partner i k).1 (G.perm i k m)) *
        (Units.mk0 (c i k m hm) (c0 i k m hm) * r (G.partner i k).1 (G.perm i k m)) =
          r i m * r i m := by
      ext
      push_cast
      rw [Units.val_mk0]
      linear_combination this
    rw [he i k m hm, mul_mul_mul_comm, this, ← mul_inv, mul_inv_cancel]
  have hMU : ∀ i k m, m ≠ k → (M i k).1.mulVec (U i m) =
      (e i k m : ℂ) • U (G.partner i k).1 (G.perm i k m) := fun i k m hm => by
    simp only [U, Units.smul_def]
    rw [mulVec_smul', hc' i k m hm, he i k m hm, smul_smul, smul_smul]
    congr 1
    push_cast
    rw [Units.val_mk0]
    field_simp
  have hq : ∀ i k l, k ≠ l → lam i l (rotFace k l) * lam i k (rotFace l k) =
      q (i, edgeLabel k l) * q (i, edgeLabel k l) *
        (lam i k (rotFace k l) * lam i l (rotFace l k)) := fun i k l hkl => by
    obtain ⟨h1, h2, h3, h4, h5, -, -, -, h6, h7, -, h8, -⟩ := rotFace_table k l hkl
    have := (hB i).2 (rotFace k l) k h1
    rw [h6, h7, h8, ← q2] at this
    change _ * (bracket (V i _) (V i _) * bracket (V i _) (V i _)) =
      -(bracket (V i _) (V i _) * bracket (V i _) (V i _)) at this
    ext
    push_cast
    rw [hlam _ _ _ h2.symm, hlam _ _ _ h3.symm, hlam _ _ _ h1.symm, hlam _ _ _ h4.symm, hUV, hUV,
      hUV, hUV]
    simp only [bracket] at this ⊢
    linear_combination ((r i l)⁻¹ : ℂˣ) * ((r i (rotFace k l))⁻¹ : ℂˣ) * ((r i k)⁻¹ : ℂˣ) *
      ((r i (rotFace l k))⁻¹ : ℂˣ) * this
  -- square roots of the areas of a face
  have s0 : ∀ f : Fin n × Fin 4, ∃ s : ℂˣ, ∀ l, f.2 ≠ l → s * s = lam f.1 l (rotFace f.2 l) *
      lam f.1 (rotFace f.2 l) (rotFace l f.2) * lam f.1 (rotFace l f.2) l := fun ⟨i, k⟩ => by
    have three : ∀ k : Fin 4, ∃ l, k ≠ l ∧ ∀ l', k ≠ l' →
        (l' = l ∧ rotFace k l' = rotFace k l ∧ rotFace l' k = rotFace l k) ∨
        (l' = rotFace k l ∧ rotFace k l' = rotFace l k ∧ rotFace l' k = l) ∨
        (l' = rotFace l k ∧ rotFace k l' = l ∧ rotFace l' k = rotFace k l) := by decide
    obtain ⟨l, hkl, hl⟩ := three k
    obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq ((lam i l (rotFace k l) *
      lam i (rotFace k l) (rotFace l k) * lam i (rotFace l k) l : ℂˣ) : ℂ) two_pos
    have s1 : s ≠ 0 := fun e => Units.ne_zero _ (hs.symm.trans (by rw [e, zero_pow two_ne_zero]))
    have s2 : Units.mk0 s s1 * Units.mk0 s s1 = lam i l (rotFace k l) *
        lam i (rotFace k l) (rotFace l k) * lam i (rotFace l k) l := by
      ext
      rw [← hs, sq]
      rfl
    refine ⟨Units.mk0 s s1, fun l' hl' => ?_⟩
    rw [s2]
    rcases hl l' hl' with ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩
    · simp only [e2, e3]
      rw [e1]
    · simp only [e2, e3]
      rw [e1, mul_assoc, mul_comm]
    · simp only [e2, e3]
      rw [e1, mul_assoc, mul_comm, mul_assoc, mul_comm]
  choose s hs using s0
  obtain ⟨x, x1, x2⟩ := exists_signed_pairing h hr hlam hM he2 hMU
    (I := Units.mk0 Complex.I Complex.I_ne_zero) (Units.ext Complex.I_mul_I)
    (fun i => Units.ext (q3 i)) hq qe (fun i k l hkl => hs (i, k) l hkl)
  refine ⟨fun i k => signScalar ℂ (x (i, k)) * M i k, fun i k => ?_, fun i k m hm => ?_, x2⟩
  · change signScalar ℂ (x (G.partner i k)) * M (G.partner i k).1 (G.partner i k).2 = _
    rw [x1, hM, mul_inv_rev, signScalar_inv, signScalar_comm]
  · refine ⟨((x (i, k) : ℤ) : ℂ) * c i k m hm, ?_⟩
    rw [mul_mulVec, hc i k m hm, signScalar_mulVec, smul_smul]

end QOU.HyperbolicVolume.Angled
