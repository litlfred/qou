import BraidKnotOctonion.SlNFramingColourFactor

/-!
# The `𝔰𝔩_N` framing and the one-gluon colour factors: every item in one statement

`slN_framing_every_item` states all five items of `prop:sl-n-color-framing`, `N = m + 1`: the two
channels of `V ⊗ V`, the values of the Casimir operator and of the rescaled braiding on them, the
equation `c_A = -2 c_S`, and the scalar of the pure braid of `V` around `Λ^N_q V`.

-- Ref: [kassel1995] Kassel, *Quantum Groups*, ch. VIII (Jimbo R-matrix)
-/

set_option autoImplicit false

namespace QOU.Braiding.SlNFraming

open QOU.OrientedSkein.GLn TensorProduct QOU.SchurWeyl.HeckeInclusion

universe u

/-- **`prop:sl-n-color-framing`, every item.** The braiding `S` is `σ`, the vectors `chan q (i, j)` are
the spanning vectors of the two channels, `½ Σ leib (gT a b) ∘ leib (gT b a)` is the Casimir operator of
`𝔰𝔩_N` on `V ⊗ V` in the normalisation `tr (T^a T^b) = ½ δ^{ab}`, and `C_F = ½ (N - 1/N)`. -/
theorem slN_framing_every_item {R : Type u} [CommRing R] (q : Rˣ) (m : ℕ) :
    -- item 1: the two channels
    (IsUnit ((q : R) + ↑q⁻¹) →
      (∃ B : Module.Basis (Fin (m + 1) × Fin (m + 1)) R (XX R (m + 1)), ⇑B = chan (q : R)) ∧
      LinearMap.ker ((S (n := m + 1) (q : R) (↑q⁻¹ : R)).hom - (q : R) • LinearMap.id)
        = Submodule.span R (chan (q : R) '' {p | p.1 ≤ p.2}) ∧
      LinearMap.ker ((S (n := m + 1) (q : R) (↑q⁻¹ : R)).hom - (-(↑q⁻¹ : R)) • LinearMap.id)
        = Submodule.span R (chan (q : R) '' {p | p.2 < p.1}) ∧
      IsCompl (Submodule.span R (chan (q : R) '' {p : Fin (m + 1) × Fin (m + 1) | p.1 ≤ p.2}))
        (Submodule.span R (chan (q : R) '' {p | p.2 < p.1}))) ∧
    -- items 2 and 4: the colour factors
    (∀ ν half cS cA CF : R, ((m + 1 : ℕ) : R) * ν = 1 → 2 * half = 1 → 2 * cS = 1 - ν →
      2 * cA = -1 - ν → 2 * CF = ((m + 1 : ℕ) : R) - ν →
      (half • ∑ a : Fin (m + 1), ∑ b, gT ν a b ∘ₗ gT ν b a = CF • LinearMap.id) ∧
      (∀ i j : Fin (m + 1), (half • ∑ a : Fin (m + 1), ∑ b, leib (gT ν a b) ∘ₗ leib (gT ν b a)
          - (2 * CF) • LinearMap.id : XX R (m + 1) →ₗ[R] XX R (m + 1)) (chan (1 : R) (i, j))
        = (if i ≤ j then 2 * cS else 2 * cA) • chan (1 : R) (i, j)) ∧
      (cA = -2 * cS ↔ ((m + 1 : ℕ) : R) = 3)) ∧
    -- item 3: the rescaled braiding
    (∀ x : Rˣ, (x : R) ^ (m + 1) = q → ∀ i j : Fin (m + 1),
      ((↑x⁻¹ : R) • (S (n := m + 1) (q : R) (↑q⁻¹ : R)).hom) (chan (q : R) (i, j))
        = (if i ≤ j then (x : R) ^ m else -(↑x⁻¹ : R) ^ (m + 2)) • chan (q : R) (i, j)) ∧
    -- item 5: the pure braid of `V` around `Λ^N V`
    (∀ c r : R, (∀ v : P R (m + 1) (m + 2),
        ((crossing (n := m + 1) (q : R) (↑q⁻¹ : R) q.mul_inv).heckeAction (m + 1)
          (around (fun i => c • sg (q : R) (↑q⁻¹ : R) (m + 1) i) (m + 1))).asHom.hom
        (((crossing (n := m + 1) (q : R) (↑q⁻¹ : R) q.mul_inv).heckeAction (m + 1)
          (heckeIncl R (q : R) (↑q⁻¹ : R) m (antisymm (q : R) (↑q⁻¹ : R) m))).asHom.hom v)
        = r • ((crossing (n := m + 1) (q : R) (↑q⁻¹ : R) q.mul_inv).heckeAction (m + 1)
          (heckeIncl R (q : R) (↑q⁻¹ : R) m (antisymm (q : R) (↑q⁻¹ : R) m))).asHom.hom v) ↔
      r = c ^ (2 * (m + 1)) * (q : R) ^ 2) ∧
    ∀ [LinearOrder R] [IsStrictOrderedRing R] (c x : R), 0 < c → 0 < x → x ^ (m + 1) = q →
      ((∀ v : P R (m + 1) (m + 2),
        ((crossing (n := m + 1) (q : R) (↑q⁻¹ : R) q.mul_inv).heckeAction (m + 1)
          (around (fun i => c • sg (q : R) (↑q⁻¹ : R) (m + 1) i) (m + 1))).asHom.hom
        (((crossing (n := m + 1) (q : R) (↑q⁻¹ : R) q.mul_inv).heckeAction (m + 1)
          (heckeIncl R (q : R) (↑q⁻¹ : R) m (antisymm (q : R) (↑q⁻¹ : R) m))).asHom.hom v)
        = ((crossing (n := m + 1) (q : R) (↑q⁻¹ : R) q.mul_inv).heckeAction (m + 1)
          (heckeIncl R (q : R) (↑q⁻¹ : R) m (antisymm (q : R) (↑q⁻¹ : R) m))).asHom.hom v) ↔ c * x = 1) := by
  refine ⟨fun hu => ?_, fun ν half cS cA CF hν h2 hS hA hF => ?_, fun x hx i j => ?_,
    fun c r => monodromy_eq_iff q.mul_inv m c r,
    fun c x hc hx hq => forced_framing_eq_inv q.mul_inv m hc hx hq⟩
  · obtain ⟨⟨B, hB⟩, k1, k2⟩ := channels (n := m + 1) q.mul_inv hu
    refine ⟨⟨B, hB⟩, k1, k2, ?_⟩
    rw [← hB]
    have hc : {p : Fin (m + 1) × Fin (m + 1) | p.2 < p.1} = {p | p.1 ≤ p.2}ᶜ := by
      ext p; simp
    rw [hc]
    refine ⟨?_, ?_⟩
    · exact B.linearIndependent.disjoint_span_image disjoint_compl_right
    · rw [codisjoint_iff, ← Submodule.span_union, ← Set.image_union, Set.union_compl_self,
        Set.image_univ, B.span_eq]
  · -- with `q = 1`, `x = 1` the general theorem gives the Casimir values
    obtain ⟨-, a2, a3, a4, -, -, a7⟩ := slN_colour_framing (R := R) (q := 1) (qi := 1) (c := 1) (x := 1)
      (one_mul 1) m hν (one_pow _) (one_mul 1)
    refine ⟨?_, fun i j => ?_, ?_⟩
    · rw [a3, smul_smul]; congr 1
      linear_combination -half * hF + CF * h2
    · rw [a4, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.add_apply, LinearMap.smul_apply,
        LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.id_apply, a2, smul_add, smul_smul,
        smul_smul, smul_smul, hF]
      have e1 : half * (2 * (((m + 1 : ℕ) : R) - ν)) = ((m + 1 : ℕ) : R) - ν := by
        linear_combination (((m + 1 : ℕ) : R) - ν) * h2
      rw [e1, add_sub_cancel_left]
      congr 1
      split_ifs
      · linear_combination (1 - ν) * h2 - hS
      · linear_combination (-1 - ν) * h2 - hA
    · rw [← a7, ← hS, ← hA]
      constructor
      · rintro rfl; ring
      · intro h; linear_combination half * h - (cA + 2 * cS) * h2
  · have hc : (↑x⁻¹ : R) * x = 1 := x.inv_mul
    have hcq : (↑x⁻¹ : R) * q = (x : R) ^ m := by
      rw [← hx, pow_succ]; linear_combination (x : R) ^ m * hc
    have hqi : (↑x⁻¹ : R) * ↑q⁻¹ = (↑x⁻¹ : R) ^ (m + 2) := by
      have h1 : (↑q⁻¹ : R) = (↑x⁻¹ : R) ^ (m + 1) := by
        have h2 : (↑x⁻¹ : R) ^ (m + 1) * (q : R) = 1 := by rw [← hx, ← mul_pow, hc, one_pow]
        linear_combination (↑x⁻¹ : R) ^ (m + 1) * q.mul_inv - (↑q⁻¹ : R) * h2
      rw [h1]; ring
    rw [LinearMap.smul_apply]
    split_ifs with hij
    · rw [chan_sym (q : R) _ q.mul_inv i j hij, smul_smul, hcq]
    · rw [chan_anti (q : R) _ q.mul_inv i j (not_le.mp hij), smul_smul, mul_neg, hqi]

end QOU.Braiding.SlNFraming
