import QOU.Core.IdealGluingCycles
import QOU.Core.RileyFigureEightCover

/-!
# `M_V = m203` glued from four regular ideal tetrahedra, with face pairings generating `ΓV`

Exact data over the Eisenstein integers `ℤ[ω]` for Poincaré's polyhedron theorem applied to the
group `ΓV ≤ SQ` of `QOU.Core.RileyFigureEightCover` (the sign-twisted extension of the
index-four congruence subgroup `Γ₀ ≤ Γ₁ = ⟨x, y⟩` by `τ`).

**The domain.** `Γ₀` has the eight tiles `gᵢ · T_k` (`i < 4` cosets, `k < 2` Riley
tetrahedra `T₁ = (∞, 1, 0, −ω)`, `T₂ = (∞, ω, −1, 0)`) as a fundamental domain, and `τ` permutes
their `Γ₀`-classes in pairs. One tile from each pair gives four regular ideal tetrahedra, each a
translate of `T₁` or `T₂` by an Eisenstein integer, forming a fan of four triangles about
`−1 − ω` seen from `∞`:

* `vlV i`: the vertex vectors (`(1, 0)` for `∞`, `(z, 1)` for `z ∈ ℤ[ω]`);
* `vlGluing`: which face is glued to which, and how the vertices match (four edges of degree
  six, two cusps);
* `pairQ i k ∈ SQ`: the face pairings, exact unimodular quaternions.

**What is proved here** (all by finite computation over `ℤ[ω]`):

* `pairQ_partner`: paired faces have inverse pairings;
* `vlHol`: each of the eight oriented edge cycles has period six and holonomy `1`;
* `vlFace`, `vlCusp`: each pairing carries the vertices of its face to the matched vertices
  (with explicit scalars), and the cusp potential `vlPsi` satisfies `c² ψ(target) = ψ(source)`;
* `pairQ_mem`: every pairing lies in `ΓV`, written as `±hol(w) · (−τ)^ε` with `hol(w) ∈ Γ₀`;
* `vl_pairs`: **the pairings generate exactly `ΓV`**, and each pairing is a product of closed
  developing paths from tetrahedron `0`. The proof is Schreier's argument by hand: the sixteen
  Schreier generators `rᵢ s r_{tab i s}⁻¹` of `Γ₀` and `−τ` are, up to sign, holonomies of
  explicit closed paths of face crossings (`schPath`, `tauPath`); `−1 ∉ ΓV` removes the sign.

The archimedean half (angles `π/3`, positions of the vertices, the instance of the polyhedron
theorem) is `QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterPoincare`.

-- Ref: [thurston1978] Ch. 4 (ideal triangulations); [ratcliffe] §11.2 (Poincaré's theorem)
-/

set_option autoImplicit false

namespace QOU.Core.RileyMappingTorusLetterGluing

open QOU.Core.RileyFigureEightCover QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.RileyKnotGroups QOU.Core.RileyPairAlgebra Quaternion

/-! ## The gluing -/

def vlPartner : Fin 4 → Fin 4 → Fin 4 × Fin 4 := ![![(3, 0), (1, 2), (1, 3), (3, 1)], ![(2, 0), (2, 3), (0, 1), (0, 2)], ![(1, 0), (3, 2), (3, 3), (1, 1)], ![(0, 0), (0, 3), (2, 1), (2, 2)]]
def vlPerm : Fin 4 → Fin 4 → Fin 4 → Fin 4 := ![![![0, 1, 3, 2], ![0, 2, 1, 3], ![0, 1, 3, 2], ![0, 3, 2, 1]], ![![0, 2, 1, 3], ![0, 3, 2, 1], ![0, 2, 1, 3], ![0, 1, 3, 2]], ![![0, 2, 1, 3], ![0, 2, 1, 3], ![0, 1, 3, 2], ![0, 3, 2, 1]], ![![0, 1, 3, 2], ![0, 3, 2, 1], ![0, 2, 1, 3], ![0, 1, 3, 2]]]

/-- **The face pairing of `m203`** on four tetrahedra (computed from the tiling; checked below). -/
def vlGluing : Gluing 4 where
  partner := vlPartner
  perm := vlPerm

theorem vlGluing_wellFormed : vlGluing.WellFormed := by decide

/-- One flag from each of the eight oriented edge cycles. -/
def vlReps : Fin 8 → Flag 4 := ![(0, 0, 1), (0, 0, 2), (0, 1, 0), (0, 1, 2), (0, 1, 3), (0, 2, 0), (0, 2, 1), (0, 2, 3)]

theorem vlGluing_cover : ∀ φ : Flag 4, φ.2.1 ≠ φ.2.2 →
    ∃ r : Fin 8, ∃ m : Fin 6, vlGluing.next^[m] (vlReps r) = φ := by decide

theorem vlGluing_period : ∀ r : Fin 8, vlGluing.next^[6] (vlReps r) = vlReps r := by decide

theorem vlGluing_minimal : ∀ r : Fin 8, ∀ m : Fin 6, 0 < (m : ℕ) →
    vlGluing.next^[m] (vlReps r) ≠ vlReps r := by decide

/-! ## Vertices, pairings, scalars, cusp potential -/

/-- The vertex vectors: `(1, 0)` is `∞`, `(z, 1)` is `z`. -/
def vlV : Fin 4 → Fin 4 → Eis × Eis := ![![(1, 0), (⟨0, 0⟩, 1), (⟨-1, 0⟩, 1), (⟨-1, -1⟩, 1)], ![(1, 0), (⟨-1, 0⟩, 1), (⟨-2, -1⟩, 1), (⟨-1, -1⟩, 1)], ![(1, 0), (⟨-1, -1⟩, 1), (⟨-2, -1⟩, 1), (⟨-2, -2⟩, 1)], ![(1, 0), (⟨-1, -1⟩, 1), (⟨-2, -2⟩, 1), (⟨-1, -2⟩, 1)]]

/-- The face pairings, as quaternions `⟨re, imI, imJ, imK⟩` (Riley matrix
`[[re + imI, imJ + imK], [−ω imJ, re]]`). -/
def pairLit : Fin 4 → Fin 4 → QE := ![![⟨⟨-1, -1⟩, ⟨2, 4⟩, ⟨-1, -2⟩, ⟨1, 3⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨-1, 0⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨-1, -2⟩⟩], ![⟨⟨-2, 0⟩, ⟨5, 1⟩, ⟨-2, -1⟩, ⟨6, 4⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩⟩], ![⟨⟨3, 1⟩, ⟨-5, -1⟩, ⟨2, 1⟩, ⟨-6, -4⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩⟩], ![⟨⟨1, 3⟩, ⟨-2, -4⟩, ⟨1, 2⟩, ⟨-1, -3⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨1, 2⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨-1, 0⟩⟩, ⟨⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩⟩]]

theorem pairLit_nrd : ∀ i k, nrd (pairLit i k) = 1 := by
  intro i k; fin_cases i <;> fin_cases k <;> (rw [nrd_apply]; decide)

/-- **The face pairings** in `SQ`. -/
def pairQ (i k : Fin 4) : SQ := ⟨pairLit i k, (mem_unitary_iff _).2 (pairLit_nrd i k)⟩

/-- The pairing of a face, as a function of the face. -/
abbrev pairFQ : Fin 4 × Fin 4 → SQ := fun x => pairQ x.1 x.2

/-- The scalars: `pairQ i k · V i m = vlScal i k m · V (partner) (perm m)`. -/
def vlScal : Fin 4 → Fin 4 → Fin 4 → Eis := ![![![⟨0, 0⟩, ⟨-1, -1⟩, ⟨1, 0⟩, ⟨0, 1⟩], ![⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]], ![![⟨0, 0⟩, ⟨-1, -1⟩, ⟨1, 0⟩, ⟨0, 1⟩], ![⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]], ![![⟨0, 0⟩, ⟨1, 0⟩, ⟨0, 1⟩, ⟨-1, -1⟩], ![⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]], ![![⟨0, 0⟩, ⟨0, 1⟩, ⟨-1, -1⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨0, 0⟩]]]

/-- The cusp potential (two cusps; values `1`, `ω²`). -/
def vlPsi : Fin 4 → Fin 4 → Eis := ![![⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩, ⟨-1, -1⟩], ![⟨1, 0⟩, ⟨1, 0⟩, ⟨-1, -1⟩, ⟨-1, -1⟩], ![⟨1, 0⟩, ⟨-1, -1⟩, ⟨-1, -1⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨-1, -1⟩, ⟨1, 0⟩, ⟨1, 0⟩]]

/-- The action of a quaternion on a column vector, through the Riley matrix
`[[re + imI, imJ + imK], [cE imJ, re]]`. -/
def actQ (q : QE) (v : Eis × Eis) : Eis × Eis :=
  ((q.re + q.imI) * v.1 + (q.imJ + q.imK) * v.2, cE * q.imJ * v.1 + q.re * v.2)

/-- Paired faces carry inverse pairings. -/
theorem pairQ_partner : ∀ i k,
    pairQ (vlGluing.partner i k).1 (vlGluing.partner i k).2 = (pairQ i k)⁻¹ := by decide +kernel

/-- **The eight edge cycles close up with holonomy `1`.** -/
theorem vlHol : ∀ r : Fin 8, cycleHol vlGluing pairFQ (vlReps r) 6 = 1 := by decide +kernel

/-- **Each pairing carries the vertices of its face to the matched vertices.** -/
theorem vlFace : ∀ i k m, m ≠ k →
    actQ (pairLit i k) (vlV i m) =
      (vlScal i k m * (vlV (vlGluing.partner i k).1 (vlGluing.perm i k m)).1,
        vlScal i k m * (vlV (vlGluing.partner i k).1 (vlGluing.perm i k m)).2) := by
  decide +kernel

/-- **The cusp potential**: `c² ψ(target) = ψ(source)` on every face crossing. -/
theorem vlCusp : ∀ i k m, m ≠ k →
    vlScal i k m ^ 2 * vlPsi (vlGluing.partner i k).1 (vlGluing.perm i k m) = vlPsi i m := by
  decide +kernel

theorem vlPsi_ne_zero : ∀ i m, vlPsi i m ≠ 0 := by decide

/-- The cusp potential takes values in the cube roots of unity. -/
theorem vlPsi_cube : ∀ i m, vlPsi i m ^ 3 = 1 := by decide +kernel

/-! ## The pairings lie in `ΓV` -/

def memNeg : Fin 4 → Fin 4 → Bool := ![![true, false, false, true], ![false, false, false, false], ![true, false, false, false], ![true, false, false, false]]
def memWord : Fin 4 → Fin 4 → List (Fin 4) := ![![[3, 2, 1, 0, 3, 2, 1], [], [0], [2, 1, 2, 3, 0, 0, 0, 3]], ![[2, 3, 3, 0, 0, 0, 3], [], [], [2]], ![[2, 3, 0, 0, 0, 0, 3], [2], [], []], ![[3, 0, 1, 2, 3, 0, 1], [3, 0, 1, 2, 3, 0, 0, 3], [0], []]]
def memTau : Fin 4 → Fin 4 → Bool := ![![false, false, false, true], ![true, false, false, false], ![true, false, false, false], ![false, true, false, false]]

/-- `±1` in `SQ`. -/
def sgnS (b : Bool) : SQ := if b then -1 else 1

/-- `−τ` or `1` in `SQ`. -/
def tauS (b : Bool) : SQ := if b then -τE else 1

theorem coe_sgnS (b : Bool) : ((sgnS b : SQ) : QE) = if b then -1 else 1 := by
  cases b <;> simp [sgnS, unitary.coe_neg]

theorem coe_tauS (b : Bool) : ((tauS b : SQ) : QE) = if b then -τQ else 1 := by
  cases b <;> simp [tauS, τE, unitary.coe_neg]

set_option maxHeartbeats 0 in
theorem mem_facts : ∀ i k,
    star (pairLit i k) = (if memNeg i k then -1 else 1) * wordQ (memWord i k) *
        (if memTau i k then -τQ else 1) ∧
      redπ (wordQ (memWord i k)).imJ = 0 ∧
      redπ (((if memNeg i k then -1 else 1) * wordQ (memWord i k)).imJ) = 0 ∧
      redπ (((if memNeg i k then -1 else 1) * wordQ (memWord i k)).re +
        ((if memNeg i k then -1 else 1) * wordQ (memWord i k)).imI) = 1 := by decide +kernel

/-- **Every pairing lies in `ΓV`.** -/
theorem pairQ_mem (i k : Fin 4) : pairQ i k ∈ ΓV := by
  obtain ⟨h1, h2, h3, h4⟩ := mem_facts i k
  have he : (pairQ i k)⁻¹ =
      sgnS (memNeg i k) * holE (wordG (memWord i k)) * tauS (memTau i k) := by
    apply Subtype.ext
    rw [coe_inv_SQ, Submonoid.coe_mul, Submonoid.coe_mul, coe_sgnS, holE_wordG, coe_tauS]
    exact h1
  have hw : holE (wordG (memWord i k)) ∈ Γ₀ := mem_Γ₀_of_word _ h2
  have hc : ((sgnS (memNeg i k) * holE (wordG (memWord i k)) : SQ) : QE) =
      (if memNeg i k then -1 else 1) * wordQ (memWord i k) := by
    rw [Submonoid.coe_mul, coe_sgnS, holE_wordG]
  have hs : sgnS (memNeg i k) * holE (wordG (memWord i k)) ∈ Γ₀' := by
    refine ⟨?_, ?_, ?_⟩
    · cases hb : memNeg i k
      · left; simpa [sgnS, hb] using hw
      · right; simpa [sgnS, hb, neg_one_mul] using hw
    · show redπ (((sgnS (memNeg i k) * holE (wordG (memWord i k)) : SQ) : QE)).imJ = 0
      rw [hc]; exact h3
    · show redπ ((((sgnS (memNeg i k) * holE (wordG (memWord i k)) : SQ) : QE)).re +
        (((sgnS (memNeg i k) * holE (wordG (memWord i k)) : SQ) : QE)).imI) = 1
      rw [hc]; exact h4
  have ht : tauS (memTau i k) ∈ ΓV := by
    cases memTau i k
    · exact ΓV.one_mem
    · exact negτE_mem
  have := ΓV.inv_mem (he ▸ ΓV.mul_mem (Γ₀'_le_ΓV hs) ht)
  rwa [inv_inv] at this

/-! ## Closed developing paths -/

/-- Follow the face crossings `ks` from tetrahedron `i` with holonomy `h`. -/
def walkFrom : Fin 4 → SQ → List (Fin 4) → Fin 4 × SQ
  | i, h, [] => (i, h)
  | i, h, k :: ks => walkFrom (vlGluing.partner i k).1 (h * (pairQ i k)⁻¹) ks

theorem reach_walk {i : Fin 4} {h : SQ} (hr : Reach vlGluing pairQ 0 i h) (ks : List (Fin 4)) :
    Reach vlGluing pairQ 0 (walkFrom i h ks).1 (walkFrom i h ks).2 := by
  induction ks generalizing i h with
  | nil => exact hr
  | cons k ks ih => exact ih (Reach.step k hr)

def schPath : Fin 4 → Fin 4 → List (Fin 4) := ![![[2, 2], [], [1, 3], []], ![[2, 0, 1, 1], [], [], [0, 3, 3, 0, 1, 1]], ![[2, 2, 3, 0, 2, 2, 3, 0], [3, 2, 0, 1, 2, 0], [3, 2, 0, 3], []], ![[], [0, 2, 2, 0], [0, 1, 1, 0, 3, 0, 1, 1], [0, 3, 1, 0]]]
def schNeg : Fin 4 → Fin 4 → Bool := ![![false, false, false, false], ![true, false, false, false], ![true, false, true, false], ![false, false, true, false]]
def tauPath : List (Fin 4) := [3, 2, 0, 3, 0, 1]

set_option maxHeartbeats 0 in
/-- **Finite check (exact over `ℤ[ω]`):** the sixteen Schreier generators of `Γ₀` are, up to
sign, holonomies of closed developing paths. -/
theorem sch_facts : ∀ i s : Fin 4,
    (walkFrom 0 1 (schPath i s)).1 = 0 ∧
      (((walkFrom 0 1 (schPath i s)).2 : SQ) : QE) =
        (if schNeg i s then -1 else 1) * wordQ (repL i ++ [s] ++ invL (repL (tab i s))) := by
  decide +kernel

theorem tau_facts : (walkFrom 0 1 tauPath).1 = 0 ∧
    (((walkFrom 0 1 tauPath).2 : SQ) : QE) = -τQ := by decide +kernel

/-- The closed developing paths from tetrahedron `0`. -/
def loopsV : Subgroup SQ := Subgroup.closure {h | Reach vlGluing pairQ 0 0 h}

/-- `±` the closed developing paths. -/
def loopsVpm : Subgroup SQ := SignTwistCosets.pm (-1) RileyFigureEightCover.neg_one_comm RileyFigureEightCover.neg_one_sq loopsV

/-- **Schreier's argument, by hand:** `γ r_{c(γ)}⁻¹` is a closed-path holonomy up to sign. -/
theorem sch_norm (g : figureEightKnotGroup) :
    holE g * ((g₁ (cIdx (holE g)) : SQ))⁻¹ ∈ loopsVpm := by
  have key : ∀ (x : figureEightKnotGroup) (s : Fin 4),
      holE x * ((g₁ (cIdx (holE x)) : SQ))⁻¹ ∈ loopsVpm →
      holE (x * letterG s) * ((g₁ (cIdx (holE (x * letterG s))) : SQ))⁻¹ ∈ loopsVpm := by
    intro x s hx
    rw [map_mul, cIdx_mul]
    set i := cIdx (holE x)
    obtain ⟨h0, h1⟩ := sch_facts i s
    have hr := reach_walk (Reach.base (G := vlGluing) (pair := pairQ) (i₀ := 0)) (schPath i s)
    rw [h0] at hr
    have hmem : (walkFrom 0 1 (schPath i s)).2 ∈ loopsV := Subgroup.subset_closure hr
    have hw : holE (wordG (repL i ++ [s] ++ invL (repL (tab i s)))) =
        (g₁ i : SQ) * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹ := by
      rw [wordG_append, wordG_append, wordG_invL, map_mul, map_mul, map_inv]
      simp [wordG, g₁_coe]
    have he : (walkFrom 0 1 (schPath i s)).2 =
        sgnS (schNeg i s) * holE (wordG (repL i ++ [s] ++ invL (repL (tab i s)))) := by
      apply Subtype.ext
      rw [Submonoid.coe_mul, coe_sgnS, holE_wordG]
      exact h1
    have hs : (g₁ i : SQ) * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹ ∈ loopsVpm := by
      rw [← hw]
      rw [he] at hmem
      cases hb : schNeg i s
      · exact Or.inl (by simpa [sgnS, hb] using hmem)
      · exact Or.inr (by simpa [sgnS, hb, neg_one_mul] using hmem)
    have e : holE x * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹ =
        (holE x * ((g₁ i : SQ))⁻¹) *
          ((g₁ i : SQ) * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹) := by
      group
    rw [e]
    exact loopsVpm.mul_mem hx hs
  have hS : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → figureEightKnotGroup)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hS using Subgroup.closure_induction_right with
  | one =>
    have : cIdx (holE 1) = 0 := by
      rw [map_one]; unfold cIdx
      simp [OneMemClass.coe_one, QuaternionAlgebra.imJ_one, QuaternionAlgebra.re_one, rowIdx]
    rw [this]
    simp only [map_one, g₁_coe, repL]
    simp [wordG]
  | mul_right x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    have ha : PresentedGroup.of a = letterG ⟨a, by omega⟩ := by fin_cases a <;> rfl
    rw [ha]; exact key x _ ih
  | mul_inv_cancel x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    have ha : (PresentedGroup.of a)⁻¹ = letterG ⟨a + 2, by omega⟩ := by fin_cases a <;> rfl
    rw [ha]; exact key x _ ih

/-- **The pairings generate exactly `ΓV`**, and each is a product of closed developing paths
from tetrahedron `0`. -/
theorem vl_pairs :
    Subgroup.closure (Set.range fun x : Fin 4 × Fin 4 => pairQ x.1 x.2) = ΓV ∧
      ∀ i k, pairQ i k ∈ loopsV := by
  have hle : Subgroup.closure (Set.range fun x : Fin 4 × Fin 4 => pairQ x.1 x.2) ≤ ΓV :=
    (Subgroup.closure_le _).2 (by rintro _ ⟨⟨i, k⟩, rfl⟩; exact pairQ_mem i k)
  have hK : loopsV ≤ ΓV := (closure_reach_le pairQ 0).trans hle
  -- `Γ₀ ⊆ ±loops`
  have h0 : ∀ g ∈ Γ₀, g ∈ loopsVpm := by
    rintro _ ⟨⟨g, rfl⟩, hb⟩
    have hc : cIdx (holE g) = 0 := by
      have hb' : redπ ((holE g : SQ) : QE).imJ = 0 := hb
      have hne := row_ne_zero (holE g)
      unfold cIdx
      rw [hb'] at hne ⊢
      generalize redπ ((holE g : SQ) : QE).re = v at hne ⊢
      revert v; decide
    have := sch_norm g
    rw [hc] at this
    simpa [g₁_coe, repL, wordG] using this
  -- `−1 ∉ ΓV`
  have hn : (-1 : SQ) ∉ ΓV := fun h => neg_one_not_mem_Γ₁π h.1
  -- `Γ₀' ≤ loops`
  have h0' : Γ₀' ≤ loopsV := by
    intro g hg
    have hgV := Γ₀'_le_ΓV hg
    have e1 : (-g) * g⁻¹ = (-1 : SQ) := by rw [neg_mul, mul_inv_cancel]
    have bad : ∀ a ∈ loopsV, a = -g → False := by
      intro a ha hag
      apply hn
      rw [← e1, ← hag]
      have h2 : a ∈ ΓV := hK ha
      have h3 : g⁻¹ ∈ ΓV := inv_mem hgV
      exact mul_mem h2 h3
    rcases Γ₀'_pm g hg with h | h
    · rcases h0 g h with h' | h'
      · exact h'
      · exact (bad _ h' (by rw [neg_one_mul])).elim
    · rcases h0 _ h with h' | h'
      · exact (bad _ h' rfl).elim
      · simpa [neg_one_mul] using h'
  -- `−τ ∈ loops`
  have hτ : -τE ∈ loopsV := by
    have hr := reach_walk (Reach.base (G := vlGluing) (pair := pairQ) (i₀ := 0)) tauPath
    rw [tau_facts.1] at hr
    have he : (walkFrom 0 1 tauPath).2 = -τE :=
      Subtype.ext (by rw [unitary.coe_neg]; exact tau_facts.2)
    exact he ▸ Subgroup.subset_closure hr
  have hV : ΓV ≤ loopsV := by
    intro γ hγ
    obtain ⟨i, hi, -⟩ := index_two ⟨γ, hγ⟩
    have hg : ((g₂ i : ΓV) : SQ) ∈ loopsV := by
      fin_cases i
      · exact one_mem _
      · exact hτ
    have := mul_mem (h0' hi) hg
    simpa using this
  exact ⟨le_antisymm hle (hV.trans (closure_reach_le pairQ 0)), fun i k => hV (pairQ_mem i k)⟩

/-- Developing paths transport along a group homomorphism. -/
theorem reach_map {H : Type*} [Group H] (f : SQ →* H) {i : Fin 4} {h : SQ}
    (hr : Reach vlGluing pairQ 0 i h) : Reach vlGluing (fun i k => f (pairQ i k)) 0 i (f h) := by
  induction hr with
  | base => rw [map_one]; exact Reach.base
  | step k _ ih => rw [map_mul, map_inv]; exact Reach.step k ih

end QOU.Core.RileyMappingTorusLetterGluing
