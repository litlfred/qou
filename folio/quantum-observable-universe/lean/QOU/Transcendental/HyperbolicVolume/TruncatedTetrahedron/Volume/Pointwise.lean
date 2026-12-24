import QOU.Core.HyperbolicVolume.TruncatedChain
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry

/-!
# The truncated tetrahedron as a sum of signed cones

Let `K₀, …, K₃` be a basis of `ℝ × ℂ × ℝ`, the vertices of a tetrahedron, and `u i j = K i + s i j • K j`
a point of the edge from `i` to `j`. Off a set of volume zero, twice the signed indicator function of
the tetrahedron without its nearer corners, minus the indicator functions of the four prisms between
the nearer and the farther corners, is a sum of signed cones with one vertex anywhere and the other
three among the `u i j`. The vertices `K i` themselves do not occur in the sum.

Archimedean step: T3 ae_surface_coneSign
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- The point `K i + s i j • K j` of the edge from `i` to `j`. -/
noncomputable def edgePt (K : Fin 4 → ℝ × ℂ × ℝ) (s : Fin 4 → Fin 4 → ℝ) (x : Fin 4 × Fin 4) : ℝ × ℂ × ℝ :=
  K x.1 + s x.1 x.2 • K x.2

/-- Four vectors in a hyperplane `d4 A B C = 0` have determinant zero. -/
theorem det4_eq_zero_of_plane {A B C D : ℝ × ℂ × ℝ} (h : d4 A B C D ≠ 0)
    {X : Fin 4 → ℝ × ℂ × ℝ} (hX : ∀ i, d4 A B C (X i) = 0) : det4 X = 0 := by
  by_contra hne
  obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero hne D
  refine h ?_
  have e : ∀ Y, d4 A B C Y = lin ![d4 A B C (1, 0, 0), d4 A B C (0, 1, 0),
      d4 A B C (0, Complex.I, 0), d4 A B C (0, 0, 1)] Y := by
    intro Y
    simp only [lin, d4, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im, Complex.I_re, Complex.I_im]
    ring
  rw [← hc, e, lin_sum]
  exact Finset.sum_eq_zero fun i _ => by rw [← e, hX, mul_zero]

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

/-- The vertices and the points of the edges. -/
noncomputable def pts (K : Fin 4 → ℝ × ℂ × ℝ) (s : Fin 4 → Fin 4 → ℝ) : Pt → ℝ × ℂ × ℝ :=
  Sum.elim K (edgePt K s)

/-- The signed cone with the first vertex `q`. -/
noncomputable def apex (K : Fin 4 → ℝ × ℂ × ℝ) (s : Fin 4 → Fin 4 → ℝ) (q : ℝ × ℂ × ℝ) (p : H3)
    (a b c : Pt) : ℝ := coneSign ![q, pts K s a, pts K s b, pts K s c] p

theorem apex_swap (p : H3) (a b c : Pt) : apex K s q p a c b = -apex K s q p a b c := by
  have e : ![q, pts K s a, pts K s c, pts K s b] =
      ![q, pts K s a, pts K s b, pts K s c] ∘ Equiv.swap 2 3 := by
    funext i; fin_cases i <;> rfl
  simp only [apex, e, coneSign_swap _ (show (2 : Fin 4) ≠ 3 by decide)]

theorem d4_edgePt (A B C : ℝ × ℂ × ℝ) (a b : Fin 4) :
    d4 A B C (edgePt K s (a, b)) = d4 A B C (K a) + s a b * d4 A B C (K b) := by
  simp only [d4, edgePt, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

theorem apex_line (p : H3) (i j : Fin 4) :
    apex K s q p (.inl i) (.inr (i, j)) (.inr (j, i)) = 0 ∧
      apex K s q p (.inl i) (.inr (j, i)) (.inl j) = 0 := by
  constructor <;>
  · refine coneSign_eq_zero ?_ p
    simp only [det4, d4, pts, Sum.elim_inl, Sum.elim_inr, edgePt, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
      Prod.smul_snd, smul_eq_mul, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
    ring

theorem d4_ne_zero (hK : det4 K ≠ 0) {i j k : Fin 4} (h1 : i ≠ j) (h2 : i ≠ k) (h3 : j ≠ k) :
    ∃ l, d4 (K i) (K j) (K k) (K l) ≠ 0 := by
  by_contra h
  push_neg at h
  refine hK ?_
  obtain ⟨l, h4, h5, h6⟩ := (by decide : ∀ i j k : Fin 4, ∃ l, i ≠ l ∧ j ≠ l ∧ k ≠ l) i j k
  have hinj : Function.Injective ![i, j, k, l] := by
    intro a b hab
    fin_cases a <;> fin_cases b <;> simp_all
  have := det4_perm K (Equiv.ofBijective _ (Finite.injective_iff_bijective.1 hinj))
  rw [show det4 (K ∘ Equiv.ofBijective _ (Finite.injective_iff_bijective.1 hinj)) = 0 from h l] at this
  rcases Int.units_eq_one_or (Equiv.Perm.sign (Equiv.ofBijective _
    (Finite.injective_iff_bijective.1 hinj))) with h | h <;> rw [h] at this <;>
    simpa using this.symm

/-- Four points in a face: the cones over them cancel. -/
theorem apex_flat {p : H3} (hp : ∀ a b c d : Pt, coneSign ![pts K s a, pts K s b, pts K s c,
      pts K s d] p = bd (apex K s q p) a b c d) {i j k l : Fin 4}
    (h : d4 (K i) (K j) (K k) (K l) ≠ 0) :
    ∀ a ∈ {x | d4 (K i) (K j) (K k) (pts K s x) = 0},
    ∀ b ∈ {x | d4 (K i) (K j) (K k) (pts K s x) = 0},
    ∀ c ∈ {x | d4 (K i) (K j) (K k) (pts K s x) = 0},
    ∀ d ∈ {x | d4 (K i) (K j) (K k) (pts K s x) = 0},
      apex K s q p b c d - apex K s q p a c d + apex K s q p a b d - apex K s q p a b c = 0 := by
  intro a ha b hb c hc d hd
  refine (hp a b c d).symm.trans (coneSign_eq_zero (det4_eq_zero_of_plane h fun m => ?_) p)
  fin_cases m
  exacts [ha, hb, hc, hd]

theorem ae_bd (hs : ∀ i j, 0 < s i j) (hy : ∀ i, 0 < lin y (K i)) (hq : 0 < lin y q) :
    ∀ᵐ p ∂H3.vol, ∀ a b c d : Pt, coneSign ![pts K s a, pts K s b, pts K s c, pts K s d] p =
      bd (apex K s q p) a b c d := by
  have hW : ∀ k : Option Pt, 0 < lin y (k.elim q (pts K s)) := by
    rintro (_ | i | x)
    · exact hq
    · exact hy i
    · simp only [Option.elim, pts, Sum.elim_inr, edgePt, lin_add, lin_smul]
      exact add_pos (hy _) (mul_pos (hs _ _) (hy _))
  filter_upwards [ae_coneSign_cocycle hW] with p hp a b c d
  have := hp none (some a) (some b) (some c) (some d)
  simp only [Option.elim] at this
  simp only [bd, apex]
  linarith

/-- **The surface sum of the signed cones.** -/
theorem ae_surface_coneSign (hK : det4 K ≠ 0) (hs : ∀ i j, 0 < s i j)
    (hy : ∀ i, 0 < lin y (K i)) (hq : 0 < lin y q) : ∀ᵐ p ∂H3.vol,
    2 * (coneSign K p -
        (coneSign ![K 0, edgePt K s (0, 1), edgePt K s (0, 2), edgePt K s (0, 3)] p +
        coneSign ![K 1, edgePt K s (1, 0), edgePt K s (1, 3), edgePt K s (1, 2)] p +
        coneSign ![K 2, edgePt K s (2, 3), edgePt K s (2, 0), edgePt K s (2, 1)] p +
        coneSign ![K 3, edgePt K s (3, 2), edgePt K s (3, 1), edgePt K s (3, 0)] p)) -
      ((coneSign ![K 0, edgePt K s (1, 0), edgePt K s (2, 0), edgePt K s (3, 0)] p -
          coneSign ![K 0, edgePt K s (0, 1), edgePt K s (0, 2), edgePt K s (0, 3)] p) +
        (coneSign ![K 1, edgePt K s (0, 1), edgePt K s (3, 1), edgePt K s (2, 1)] p -
          coneSign ![K 1, edgePt K s (1, 0), edgePt K s (1, 3), edgePt K s (1, 2)] p) +
        (coneSign ![K 2, edgePt K s (3, 2), edgePt K s (0, 2), edgePt K s (1, 2)] p -
          coneSign ![K 2, edgePt K s (2, 3), edgePt K s (2, 0), edgePt K s (2, 1)] p) +
        (coneSign ![K 3, edgePt K s (2, 3), edgePt K s (1, 3), edgePt K s (0, 3)] p -
          coneSign ![K 3, edgePt K s (3, 2), edgePt K s (3, 1), edgePt K s (3, 0)] p)) =
      surface (fun a b c => coneSign ![q, edgePt K s a, edgePt K s b, edgePt K s c] p) ∧
    coneSign K p -
        (coneSign ![K 0, edgePt K s (0, 1), edgePt K s (0, 2), edgePt K s (0, 3)] p +
        coneSign ![K 1, edgePt K s (1, 0), edgePt K s (1, 3), edgePt K s (1, 2)] p +
        coneSign ![K 2, edgePt K s (2, 3), edgePt K s (2, 0), edgePt K s (2, 1)] p +
        coneSign ![K 3, edgePt K s (3, 2), edgePt K s (3, 1), edgePt K s (3, 0)] p) =
      outer (fun a b c => coneSign ![q, edgePt K s a, edgePt K s b, edgePt K s c] p) := by
  filter_upwards [ae_bd hs hy hq] with p hp
  have hV : ∀ i j k, d4 (K i) (K j) (K k) (K i) = 0 ∧ d4 (K i) (K j) (K k) (K j) = 0 ∧
      d4 (K i) (K j) (K k) (K k) = 0 := fun i j k => by
    refine ⟨?_, ?_, ?_⟩ <;> (unfold d4; ring)
  have hE : ∀ i j k a b, d4 (K i) (K j) (K k) (K a) = 0 → d4 (K i) (K j) (K k) (K b) = 0 →
      d4 (K i) (K j) (K k) (edgePt K s (a, b)) = 0 := fun i j k a b h h' => by
    rw [d4_edgePt, h, h']; ring
  have hhex : ∀ i j k : Fin 4, i ≠ j → i ≠ k → j ≠ k → hexagon (apex K s q p) (.inr (i, j))
      (.inr (j, i)) (.inr (j, k)) (.inr (k, j)) (.inr (k, i)) (.inr (i, k)) =
        apex K s q p (.inl i) (.inl j) (.inl k) - apex K s q p (.inl i) (.inr (i, j)) (.inr (i, k)) -
          apex K s q p (.inl j) (.inr (j, k)) (.inr (j, i)) -
          apex K s q p (.inl k) (.inr (k, i)) (.inr (k, j)) := fun i j k h1 h2 h3 => by
      obtain ⟨l, h⟩ := d4_ne_zero hK h1 h2 h3
      obtain ⟨v1, v2, v3⟩ := hV i j k
      exact hexagon_eq (apex_swap p) (apex_flat hp h) v1 v2 v3 (hE _ _ _ _ _ v1 v2)
        (hE _ _ _ _ _ v2 v1) (hE _ _ _ _ _ v2 v3) (hE _ _ _ _ _ v3 v2) (hE _ _ _ _ _ v3 v1)
        (hE _ _ _ _ _ v1 v3) (apex_line p i j).1 (apex_line p i j).2 (apex_line p i k).1
        (apex_line p i k).2 (apex_line p j k).1 (apex_line p j k).2
  have key' := outer_eq hhex (apex_swap p)
  have key := surface_eq hhex (fun i j k h1 h2 h3 => by
      obtain ⟨l, h⟩ := d4_ne_zero hK h1 h2 h3
      obtain ⟨v1, v2, v3⟩ := hV i j k
      exact quad_eq (apex_swap p) (apex_flat hp h) v1 (hE _ _ _ _ _ v1 v2)
        (hE _ _ _ _ _ v2 v1) (hE _ _ _ _ _ v3 v1) (hE _ _ _ _ _ v1 v3) (apex_line p i j).1
        (apex_line p i k).1) (apex_swap p)
  simp only [← hp] at key key'
  have hK4 : coneSign K p =
      coneSign ![pts K s (.inl 0), pts K s (.inl 1), pts K s (.inl 2), pts K s (.inl 3)] p := by
    congr 1; funext i; fin_cases i <;> rfl
  rw [hK4]
  exact ⟨key, key'⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
