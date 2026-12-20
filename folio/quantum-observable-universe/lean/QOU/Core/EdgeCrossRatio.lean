/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.EdgeWedge

/-!
# QOU.Core.EdgeCrossRatio — the dihedral angle at an edge, as a cross-ratio

For four ideal points `W a, W b, W k, W l` (vectors in `ℂ²`), the **edge quantity**

  `Q = [a k] [b l] ([a l] [b k])^*`,  `[x y] = x₁ y₂ − x₂ y₁`,

is invariant under `SL(2, ℂ)`, gets a positive factor `∏ |κ|²` when the vectors are
rescaled, and is unchanged by the Klein relabellings `(a b k l) ↦ (b a l k), (k l a b)`.
When the edge `a b` is normalised to `∞ = [1 : 0]`, `0 = [0 : 1]`, it is
`|μ ν|² · pos(W l) · pos(W k)^*`, where `pos u = u₁ u₂^*` is `|u₂|²` times the point
`u₁ / u₂ ∈ ℂ`: its argument is the angle at `0` from the direction of `W k` to that of
`W l`, which is the dihedral angle of the tetrahedron at the edge.

In the same normalised position the two faces through the edge have side functions
`± 4 |μν|⁴ Im(ū ℓ) Im(·)`: face `l` is the vertical half-plane `Im(ū z) > 0` and face `k`
is `Im(ℓ̄ z) < 0`, with `u = pos(W k)`, `ℓ = pos(W l)` (`side_norm_l`, `side_norm_k`).
Ring-first, over `ℂ`; this feeds the edge step of Poincaré's polyhedron theorem.

-- Ref: [ratcliffe] §6.4–6.5 (dihedral angles); [thurston1978] Ch. 4 (edge invariants z)
-/

namespace QOU.Core.EdgeCrossRatio

open QOU.Core.IdealFaceForm QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare
open QOU.Core.GeodesicHermitianForm QOU.Core.IdealTetSideForms QOU.Core.EdgeWedge Quaternion

/-- **The edge quantity** of the edge `a b`, seen from `k` to `l`. -/
def edgeQ (W : Fin 4 → ℂ × ℂ) (a b k l : Fin 4) : ℂ :=
  br (W a) (W k) * br (W b) (W l) * star (br (W a) (W l) * br (W b) (W k))

/-- The scaled boundary position `u₁ u₂^*` (`= |u₂|² · u₁/u₂`). -/
def pos (u : ℂ × ℂ) : ℂ := u.1 * star u.2

theorem edgeQ_linSL (g : SL2C) (W : Fin 4 → ℂ × ℂ) (a b k l : Fin 4) :
    edgeQ (fun m => linSL g (W m)) a b k l = edgeQ W a b k l := by
  simp only [edgeQ, linSL, br_lin, linSL_det, one_mul]

theorem edgeQ_smul (κ : Fin 4 → ℂ) (W : Fin 4 → ℂ × ℂ) (a b k l : Fin 4) :
    edgeQ (fun m => κ m • W m) a b k l =
      ((Complex.normSq (κ a) * Complex.normSq (κ b) * Complex.normSq (κ k) *
        Complex.normSq (κ l) : ℝ) : ℂ) * edgeQ W a b k l := by
  simp only [edgeQ, br_smul_left, br_smul_right, star_mul']
  push_cast
  rw [← mul_star_eq, ← mul_star_eq, ← mul_star_eq, ← mul_star_eq]
  ring

theorem edgeQ_swap_pairs (W : Fin 4 → ℂ × ℂ) (a b k l : Fin 4) :
    edgeQ W b a l k = edgeQ W a b k l := by
  simp only [edgeQ, star_mul']; ring

theorem edgeQ_swap_edges (W : Fin 4 → ℂ × ℂ) (a b k l : Fin 4) :
    edgeQ W k l a b = edgeQ W a b k l := by
  simp only [edgeQ, br_swap (W k) (W a), br_swap (W l) (W b), br_swap (W k) (W b),
    br_swap (W l) (W a), star_mul', star_neg]
  ring

/-- **In normalised position** (`W a = μ ∞`, `W b = ν 0`) the edge quantity is
`|μ ν|² pos(W l) pos(W k)^*`. -/
theorem edgeQ_norm {W : Fin 4 → ℂ × ℂ} {a b k l : Fin 4} {μ ν : ℂ}
    (ha : W a = μ • ((1 : ℂ), (0 : ℂ))) (hb : W b = ν • ((0 : ℂ), (1 : ℂ))) :
    edgeQ W a b k l =
      ((Complex.normSq μ * Complex.normSq ν : ℝ) : ℂ) * (pos (W l) * star (pos (W k))) := by
  simp only [edgeQ, pos, ha, hb, br, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero, star_mul',
    star_sub, star_star, star_zero]
  push_cast
  rw [← mul_star_eq, ← mul_star_eq]
  ring

/-- **The orientation in normalised position**:
`orient(μ∞, ν0, u, v) = |μ ν|² (pos(u)^* pos(v) − pos(u) pos(v)^*)`. -/
theorem orient4_norm (μ ν : ℂ) (u v : ℂ × ℂ) :
    orient4 ![μ • ((1 : ℂ), (0 : ℂ)), ν • ((0 : ℂ), (1 : ℂ)), u, v] =
      ((Complex.normSq μ * Complex.normSq ν : ℝ) : ℂ) *
        (star (pos u) * pos v - pos u * star (pos v)) := by
  obtain ⟨u1, u2⟩ := u
  obtain ⟨v1, v2⟩ := v
  change faceForm (ν • ((0 : ℂ), (1 : ℂ))) (u1, u2) (v1, v2) (μ • ((1 : ℂ), (0 : ℂ))) = _
  simp only [faceForm, faceT, br, pos, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero,
    star_mul', star_sub, star_star, star_zero]
  push_cast
  rw [← mul_star_eq, ← mul_star_eq]
  ring

/-- The side function is unchanged by relabelling the vertices. -/
theorem side_comp_perm (W : Fin 4 → ℂ × ℂ) (σ : Equiv.Perm (Fin 4)) (j : Fin 4) (x : ℂ × ℂ) :
    side (W ∘ σ) j x = side W (σ j) x := by
  have hupd : Function.update (W ∘ σ) j x = Function.update W (σ j) x ∘ σ := by
    funext m
    by_cases hm : m = j
    · subst hm; simp
    · have : σ m ≠ σ j := fun h => hm (σ.injective h)
      simp [Function.update_of_ne hm, Function.update_of_ne this]
  simp only [side, hupd, orient4_perm, ← mul_smul_comm, smul_mul_assoc, smul_smul]
  rw [← Units.val_mul, Int.units_mul_self]
  simp

/-- A relabelled vertex family, written out. -/
theorem comp_perm_eq (W : Fin 4 → ℂ × ℂ) (σ : Equiv.Perm (Fin 4)) :
    W ∘ σ = ![W (σ 0), W (σ 1), W (σ 2), W (σ 3)] := by
  funext m
  fin_cases m <;> rfl

/-- `pos u^* pos v − pos u pos v^*` is `2 i Im(pos u^* pos v)`. -/
theorem sub_star_eq_im (u v : ℂ × ℂ) :
    star (pos u) * pos v - pos u * star (pos v) =
      ((2 * (star (pos u) * pos v).im : ℝ) : ℂ) * Complex.I := by
  apply Complex.ext <;> simp [pos, Complex.mul_re, Complex.mul_im] <;> ring

/-- **The face through the edge and `u`**, in normalised position: its side function is
`4 |μν|⁴ Im(ū v) Im(ū x)` (with `u, v, x` read through `pos`). -/
theorem side_norm_three (μ ν : ℂ) (u v x : ℂ × ℂ) :
    side ![μ • ((1 : ℂ), (0 : ℂ)), ν • ((0 : ℂ), (1 : ℂ)), u, v] 3 x =
      ((4 * (Complex.normSq μ * Complex.normSq ν) ^ 2 * (star (pos u) * pos v).im *
        (star (pos u) * pos x).im : ℝ) : ℂ) := by
  have hupd : Function.update ![μ • ((1 : ℂ), (0 : ℂ)), ν • ((0 : ℂ), (1 : ℂ)), u, v] 3 x =
      ![μ • ((1 : ℂ), (0 : ℂ)), ν • ((0 : ℂ), (1 : ℂ)), u, x] := by
    funext m
    fin_cases m <;> rfl
  rw [side, hupd, orient4_norm, orient4_norm, sub_star_eq_im, sub_star_eq_im]
  push_cast
  ring_nf
  rw [Complex.I_sq]
  ring

/-- **The face through the edge and `v`**, in normalised position: its side function is
`−4 |μν|⁴ Im(ū v) Im(v̄ x)`. -/
theorem side_norm_two (μ ν : ℂ) (u v x : ℂ × ℂ) :
    side ![μ • ((1 : ℂ), (0 : ℂ)), ν • ((0 : ℂ), (1 : ℂ)), u, v] 2 x =
      ((-(4 * (Complex.normSq μ * Complex.normSq ν) ^ 2 * (star (pos u) * pos v).im *
        (star (pos v) * pos x).im) : ℝ) : ℂ) := by
  have hupd : Function.update ![μ • ((1 : ℂ), (0 : ℂ)), ν • ((0 : ℂ), (1 : ℂ)), u, v] 2 x =
      ![μ • ((1 : ℂ), (0 : ℂ)), ν • ((0 : ℂ), (1 : ℂ)), x, v] := by
    funext m
    fin_cases m <;> rfl
  have hswap : (star (pos x) * pos v).im = -(star (pos v) * pos x).im := by
    simp [pos, Complex.mul_im]; ring
  rw [side, hupd, orient4_norm, orient4_norm, sub_star_eq_im, sub_star_eq_im, hswap]
  push_cast
  ring_nf
  rw [Complex.I_sq]
  ring

/-- A form with `A = D = 0` evaluated on `H³` is its boundary value at `(z, 1)`. -/
theorem eval_emb_eq_qb (H : HermForm ℝ) (hβ : Horiz H.β) (hA : H.A = 0) (hD : H.D = 0)
    (p : Fin 3 → ℝ) : H.eval (emb p) = qb H ((⟨p 0, p 1⟩ : ℂ), (1 : ℂ)) := by
  rw [eval_emb_of_A_D H hβ hA hD]
  obtain ⟨A, β, D⟩ := H
  obtain ⟨β0, β1, β2, β3⟩ := β
  simp only [Horiz] at hβ
  obtain ⟨rfl, rfl⟩ := hβ
  simp only at hA hD
  subst hA hD
  simp only [qb, HermForm.evalPair, re_mul, imI_mul, imJ_mul, imK_mul, re_star, imI_star,
    imJ_star, imK_star, cq_re, cq_imI, cq_imJ, cq_imK, map_one, Quaternion.re_one,
    Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one]
  ring

/-- **The tetrahedron near its edge, in normalised position.** Relabel the vertices by an
even `σ` so that the edge is `σ 0 = μ ∞`, `σ 1 = ν 0`, and let `u = pos(W (σ 2))`,
`v = pos(W (σ 3))`. If the tetrahedron is positively oriented and its face forms have
boundary values positive multiples of the side functions, then `Im(ū v) > 0` (the turn from
`u` to `v` is less than `π`), the face `σ 3` is `Im(ū z) > 0`, the face `σ 2` is
`Im(v̄ z) < 0`, and the two other faces are positive along the edge. -/
theorem edgeFaces_norm {W : Fin 4 → ℂ × ℂ} {σ : Equiv.Perm (Fin 4)}
    (hσ : Equiv.Perm.sign σ = 1) {μ ν : ℂ} (hμ : μ ≠ 0) (hν : ν ≠ 0)
    (ha : W (σ 0) = μ • ((1 : ℂ), (0 : ℂ))) (hb : W (σ 1) = ν • ((0 : ℂ), (1 : ℂ)))
    {o : ℝ} (ho : 0 < o) (hor : orient4 W = (o : ℂ) * Complex.I)
    {H : Fin 4 → HermForm ℝ} (hβ : ∀ m, Horiz (H m).β) {c : Fin 4 → ℝ} (hc : ∀ m, 0 < c m)
    (hrel : ∀ m x, (c m : ℂ) * ((qb (H m) x : ℝ) : ℂ) = side W m x) :
    0 < (star (pos (W (σ 2))) * pos (W (σ 3))).im ∧
    (∃ c' : ℝ, 0 < c' ∧ ∀ p : Fin 3 → ℝ, c (σ 3) * (H (σ 3)).eval (emb p) =
      c' * (star (pos (W (σ 2))) * (⟨p 0, p 1⟩ : ℂ)).im) ∧
    (∃ c' : ℝ, 0 < c' ∧ ∀ p : Fin 3 → ℝ, c (σ 2) * (H (σ 2)).eval (emb p) =
      -(c' * (star (pos (W (σ 3))) * (⟨p 0, p 1⟩ : ℂ)).im)) ∧
    ∀ t₀ : ℝ, t₀ ≠ 0 → 0 < (H (σ 0)).A * t₀ ^ 2 + (H (σ 0)).D ∧
      0 < (H (σ 1)).A * t₀ ^ 2 + (H (σ 1)).D := by
  have hV : W ∘ σ = ![μ • ((1 : ℂ), (0 : ℂ)), ν • ((0 : ℂ), (1 : ℂ)), W (σ 2), W (σ 3)] := by
    rw [comp_perm_eq, ha, hb]
  set N := Complex.normSq μ * Complex.normSq ν with hN
  have hNpos : 0 < N := mul_pos (Complex.normSq_pos.mpr hμ) (Complex.normSq_pos.mpr hν)
  set im := (star (pos (W (σ 2))) * pos (W (σ 3))).im with him
  -- the orientation reads `Im(ū v)`
  have hoV : orient4 (W ∘ σ) = orient4 W := by rw [orient4_perm, hσ]; simp
  rw [hV, orient4_norm, sub_star_eq_im, hor] at hoV
  have hoeq : o = N * (2 * im) := by
    have h : ((N * (2 * im) : ℝ) : ℂ) * Complex.I = (o : ℂ) * Complex.I := by
      rw [← hoV, hN, him]; push_cast; ring
    exact (Complex.ofReal_injective (mul_right_cancel₀ Complex.I_ne_zero h)).symm
  have himpos : 0 < im := by
    by_contra hc'; push_neg at hc'; nlinarith
  have ho0 : o ≠ 0 := ho.ne'
  -- the two faces through the edge have `A = D = 0`
  have h03 : σ 0 ≠ σ 3 := fun h => by simpa using σ.injective h
  have h13 : σ 1 ≠ σ 3 := fun h => by simpa using σ.injective h
  have h02 : σ 0 ≠ σ 2 := fun h => by simpa using σ.injective h
  have h12 : σ 1 ≠ σ 2 := fun h => by simpa using σ.injective h
  have h01 : σ 0 ≠ σ 1 := fun h => by simpa using σ.injective h
  have hside : ∀ j x, side W (σ j) x = side (W ∘ σ) j x := fun j x =>
    (side_comp_perm W σ j x).symm
  have hz : ∀ p : Fin 3 → ℝ, pos (((⟨p 0, p 1⟩ : ℂ)), (1 : ℂ)) = ⟨p 0, p 1⟩ := fun p => by
    simp [pos]
  refine ⟨himpos, ⟨4 * N ^ 2 * im, by positivity, fun p => ?_⟩,
    ⟨4 * N ^ 2 * im, by positivity, fun p => ?_⟩, fun t₀ ht => ⟨?_, ?_⟩⟩
  · have hA := edgeFace_A (hβ _) (hc _) (hrel (σ 3)) h03 ha hμ
    have hD := edgeFace_D (hβ _) (hc _) (hrel (σ 3)) h13 hb hν
    rw [eval_emb_eq_qb _ (hβ _) hA hD]
    have h := hrel (σ 3) ((⟨p 0, p 1⟩ : ℂ), (1 : ℂ))
    rw [hside, hV, side_norm_three, hz] at h
    rw [hN, him]
    exact_mod_cast h
  · have hA := edgeFace_A (hβ _) (hc _) (hrel (σ 2)) h02 ha hμ
    have hD := edgeFace_D (hβ _) (hc _) (hrel (σ 2)) h12 hb hν
    rw [eval_emb_eq_qb _ (hβ _) hA hD]
    have h := hrel (σ 2) ((⟨p 0, p 1⟩ : ℂ), (1 : ℂ))
    rw [hside, hV, side_norm_two, hz] at h
    rw [hN, him]
    exact_mod_cast h
  · have hA := farFace_A_pos (hβ _) (hc _) (hrel (σ 0)) hor ho0 ha
    have hD := edgeFace_D (hβ _) (hc _) (hrel (σ 0)) h01.symm hb hν
    rw [hD]
    have : 0 < t₀ ^ 2 := by positivity
    nlinarith
  · have hA := edgeFace_A (hβ _) (hc _) (hrel (σ 1)) h01 ha hμ
    have hD := farFace_D_pos (hβ _) (hc _) (hrel (σ 1)) hor ho0 hb
    rw [hA]
    linarith

end QOU.Core.EdgeCrossRatio
