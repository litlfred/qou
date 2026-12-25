import MathlibExt.QuantumCasimir.FiniteType
import MathlibExt.QuantumCasimir.Simplicity
import MathlibExt.QuantumCasimir.TraceCasimir
import MathlibExt.QuantumTensorRule
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Highest-weight modules of a semisimple Lie algebra are simple

Let `k` be a field of characteristic `0` and `a` a Cartan matrix of finite type.

**Theorem** (`isSimple_classical`). A highest-weight module over `k` of the Lie algebra `𝔤` of `a`, with
finitely many weights, is simple.

*Proof.* The module `M` has finite dimension. Its trace is a positive trace, so `End M` has a Casimir
element `C` for the trace form (`MathlibExt/QuantumCasimir/TraceCasimir.lean`), which kills every vector
that is killed by all `E_i`. Put `m_i = 2 τ(E_i F_i)`, a natural number. It is `0` only if `F_i = 0`, and
`m_i a_{ji} = m_j a_{ij}` by invariance. A multiple `Y` of `C` then satisfies `[Y, F_i] = e_i F_i H_i`
with positive integers `e_i` that symmetrise `a`, and `isSimple_of_casimir` applies. ∎

This is the step in Weyl's theorem that needs the Casimir element. No Killing form is computed.

-- Ref: [humphreys1972introduction] Humphreys, "Introduction to Lie Algebras", §6.2–6.3, §22.1
-/

namespace QuantumWeight

universe u

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

section Dual

variable {k : Type*} [Field k] {𝓔 : Type*} [AddCommGroup 𝓔] [Module k 𝓔] [FiniteDimensional k 𝓔]

/-- Two subspaces that a bilinear form pairs without radical have dual bases. -/
lemma exists_dual_family (B : 𝓔 →ₗ[k] 𝓔 →ₗ[k] k) (X Y : Submodule k 𝓔)
    (hX : ∀ x ∈ X, (∀ y ∈ Y, B x y = 0) → x = 0) (hY : ∀ y ∈ Y, (∀ x ∈ X, B x y = 0) → y = 0) :
    ∃ (n : ℕ) (x y : Fin n → 𝓔), (∀ j, x j ∈ X) ∧ (∀ j, y j ∈ Y) ∧
      (∀ z ∈ X, z = ∑ j, B z (y j) • x j) ∧ ∀ z ∈ Y, z = ∑ j, B (x j) z • y j := by
  let f : X →ₗ[k] Module.Dual k Y := (B.domRestrict₁₂ X Y)
  let g : Y →ₗ[k] Module.Dual k X := (B.flip.domRestrict₁₂ Y X)
  have hf : Function.Injective f := (injective_iff_map_eq_zero f).mpr fun x hx =>
    Subtype.ext (hX x x.2 fun y hy => LinearMap.congr_fun hx ⟨y, hy⟩)
  have hg : Function.Injective g := (injective_iff_map_eq_zero g).mpr fun y hy =>
    Subtype.ext (hY y y.2 fun x hx => LinearMap.congr_fun hy ⟨x, hx⟩)
  have h1 := LinearMap.finrank_le_finrank_of_injective hf
  have h2 := LinearMap.finrank_le_finrank_of_injective hg
  rw [Subspace.dual_finrank_eq] at h1 h2
  have hgs : Function.Surjective g := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (by rw [Subspace.dual_finrank_eq]; omega)).mp hg
  let b := Module.finBasis k X
  choose y hy using fun j => hgs (b.coord j)
  have hby : ∀ (z : X) j, B z (y j) = b.repr z j := fun z j => LinearMap.congr_fun (hy j) z
  refine ⟨_, fun j => b j, fun j => y j, fun j => (b j).2, fun j => (y j).2, fun z hz => ?_,
    fun z hz => ?_⟩
  · have h3 := congrArg Subtype.val (b.sum_repr ⟨z, hz⟩)
    simp only [Submodule.coe_sum, Submodule.coe_smul] at h3
    exact h3.symm.trans (Finset.sum_congr rfl fun j _ => by rw [← hby])
  · refine sub_eq_zero.mp (hY _ (Y.sub_mem hz (Y.sum_mem fun j _ => Y.smul_mem _ (y j).2))
      fun x hx => ?_)
    have h3 := congrArg Subtype.val (b.sum_repr ⟨x, hx⟩)
    simp only [Submodule.coe_sum, Submodule.coe_smul] at h3
    rw [map_sub, map_sum, sub_eq_zero]
    conv_lhs => rw [← h3]
    rw [map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_smul, LinearMap.smul_apply, map_smul, smul_eq_mul, smul_eq_mul, hby ⟨x, hx⟩, mul_comm]

end Dual

namespace QPre

variable {A : Type*} [CommRing A] {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔]

lemma nm_eq_zero (ρ : QPre (1 : Aˣ) a d 𝓔) {N : ℕ}
    (hN : ∀ w : List I, N ≤ w.length → ∀ μ, ρ.P μ = 0 ∨ ρ.P (μ + rt a w) = 0) {β : I → ℤ}
    (hβ : β ∉ (Finset.range N).biUnion fun n => (WordForm.words I n).image (rt a)) :
    ∀ x ∈ ρ.nm β, x = 0 := by
  have h : ρ.nm β = ⊥ := by
    rw [nm, Submodule.span_eq_bot]
    rintro _ ⟨w, hw, rfl⟩
    have hl : N ≤ w.length := by
      by_contra hl
      exact hβ (Finset.mem_biUnion.mpr ⟨w.length, Finset.mem_range.mpr (by omega),
        Finset.mem_image.mpr ⟨w, WordForm.mem_words.mpr rfl, hw⟩⟩)
    refine ρ.ext_P fun μ => ?_
    rw [zero_mul]
    rcases hN w hl (μ - rt a w) with h | h
    · rw [ρ.fb_P, h, zero_mul]
    · rw [sub_add_cancel] at h; rw [h, mul_zero]
  exact fun x hx => (Submodule.mem_bot A).mp (h ▸ hx)

end QPre

namespace QWt

variable {k : Type u} [Field k] [CharZero k] {M : Type u} [AddCommGroup M] [Module k M]

omit [CharZero k] in
/-- The trace of a finite-dimensional module is a positive trace. -/
lemma posTrace [FiniteDimensional k M] (ρ : QWt (1 : kˣ) a d (Module.End k M)) :
    ρ.toPre.PosTrace (LinearMap.trace k M) where
  comm := LinearMap.trace_mul_comm k
  pos μ := by
    refine ⟨_, trace_P ρ μ, fun h => ?_⟩
    exact LinearMap.range_eq_bot.mp (Submodule.finrank_eq_zero.mp h)

/-- **Highest-weight modules of `𝔤` are simple in characteristic `0`**, for every Cartan matrix of
finite type. -/
theorem isSimple_classical (h : FinType a d) {ρ : QWt (1 : kˣ) a d (Module.End k M)} {lam : I → ℤ}
    {v : M} (hv : ρ.IsHighest lam v) : ρ.IsSimple := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  haveI : FiniteDimensional k M := hv.finiteDimensional hht
  have hτ := ρ.posTrace
  set τ := LinearMap.trace k M
  obtain ⟨N, hN⟩ := ρ.toPre.exists_weight_bound hht
  obtain ⟨N', hN'⟩ := ρ.toPre.exists_bound hht
  have hrep : ∀ i : I, WordForm.wd k (List.replicate N' i) ∈ WordForm.Len k I N' := fun i => by
    simpa using WordForm.wd_len (A := k) (List.replicate N' i)
  have hF : ∀ i, ρ.toPre.F i ^ N' = 0 := fun i => by
    have h1 := (hN' N' le_rfl _ (hrep i)).1
    rwa [QPre.fw_wd, List.map_replicate, List.prod_replicate] at h1
  have hE : ∀ i, ρ.toPre.E i ^ N' = 0 := fun i => by
    have h1 := (hN' N' le_rfl _ (hrep i)).2
    rwa [QPre.ew_wd, List.reverse_replicate, List.map_replicate, List.prod_replicate] at h1
  have hNf : ∀ w : List I, N ≤ w.length → ∀ μ, ρ.toPre.flip.P μ = 0
      ∨ ρ.toPre.flip.P (μ + rt a w) = 0 := fun w hw μ => by
    rcases hN w hw (-(μ + rt a w)) with h1 | h1
    · exact Or.inr h1
    · refine Or.inl ?_
      rwa [neg_add, neg_add_cancel_right] at h1
  -- the dual bases and the Casimir element
  have hdual := fun β => exists_dual_family ((LinearMap.mul k (Module.End k M)).compr₂ τ)
    (ρ.toPre.nm β) (ρ.toPre.flip.nm β)
    (fun x hx h0 => ρ.toPre.nondeg hτ h.diag h.perm h.exists_pos hE hF hx h0)
    (fun y hy h0 => ρ.toPre.flip.nondeg hτ.flip h.diag h.perm h.exists_pos hF hE hy
      fun x hx => (hτ.comm _ _).trans (h0 x (by
        have e : ρ.toPre.flip.flip.nm β = ρ.toPre.nm β := by
          have e1 : ∀ w, ρ.toPre.flip.flip.fb w = ρ.toPre.fb w := fun w => by
            induction w with
            | nil => rfl
            | cons i w ih =>
              cases w with
              | nil => rfl
              | cons j w => rw [QPre.fb, ih]; rfl
          rw [QPre.nm, QPre.nm]
          congr 1
          exact Set.image_congr fun w _ => e1 w
        rwa [e] at hx)))
  choose n x y hxm hym hrx hry using hdual
  let D : ρ.toPre.DualBases τ := ⟨n, x, y, hxm, hym, hrx, hry⟩
  have hC := fun i => D.tcas_F hτ h.perm (fun β hβ => ρ.toPre.nm_eq_zero hN hβ)
    (fun β hβ => ρ.toPre.flip.nm_eq_zero hNf hβ) i
  have hCv : ∀ w, (∀ i, ρ.E i w = 0) → D.tcas w = 0 := by
    intro w hw
    have h1 : ∀ β, ∀ z ∈ ρ.toPre.flip.nm β, z w = 0 := by
      intro β z hz
      have h2 : ρ.toPre.flip.nm β ≤ LinearMap.ker (LinearMap.applyₗ (R := k) (M₂ := M) w) := by
        rw [QPre.nm, Submodule.span_le]
        rintro _ ⟨u, -, rfl⟩
        change ρ.toPre.flip.fb u w = 0
        induction u with
        | nil => rfl
        | cons i u ih =>
          cases u with
          | nil => exact hw i
          | cons j u =>
            change ρ.E i (ρ.toPre.flip.fb (j :: u) w) - ρ.toPre.flip.fb (j :: u) (ρ.E i w) = 0
            rw [ih, hw, map_zero, map_zero, sub_zero]
      exact h2 hz
    have h3 : D.lay.support ⊆ ((Finset.range N).biUnion fun n =>
        (WordForm.words I n).image (rt a) : Finset (I → ℤ)) := fun β hβ => by
      by_contra h4
      exact hβ (Finset.sum_eq_zero fun j _ => by
        rw [ρ.toPre.nm_eq_zero hN h4 _ (D.x_mem β j), zero_mul])
    rw [QPre.DualBases.tcas, finsum_eq_sum_of_support_subset _ h3, LinearMap.sum_apply]
    refine Finset.sum_eq_zero fun β _ => ?_
    rw [QPre.DualBases.lay, LinearMap.sum_apply]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [Module.End.mul_apply, h1 β _ (D.y_mem β j), map_zero]
  -- the integers `m_i = 2 τ(E_i F_i)` and `e_i`
  choose m hm hm0 using fun i => hτ.EF h.diag i
  have hsym : ∀ i j, (m i : ℤ) * a j i = m j * a i j := fun i j => by
    have h1 := hτ.hh_hh i j
    have h2 := hτ.hh_hh j i
    rw [hτ.comm, h2] at h1
    have h3 : ((m i : ℤ) * a j i : k) = (m j : ℤ) * a i j := by
      push_cast
      rw [← hm, ← hm]
      linear_combination -2 * h1
    exact_mod_cast h3
  let m' : I → ℕ := fun i => if m i = 0 then 1 else m i
  have hm'0 : ∀ i, 0 < m' i := fun i => by
    simp only [m']; split_ifs with h0
    · exact one_pos
    · exact Nat.pos_of_ne_zero h0
  let Λ : ℕ := ∏ i, m' i
  have hΛ0 : 0 < Λ := Finset.prod_pos fun i _ => hm'0 i
  have hdvd : ∀ i, m' i ∣ Λ := fun i => Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
  let e : I → ℕ := fun i => if m i = 0 then d i else 2 * (Λ / m' i)
  have he : ∀ i, m i ≠ 0 → (m i : ℤ) * e i = 2 * Λ := fun i h0 => by
    have h1 : m' i = m i := if_neg h0
    have h2 := Nat.mul_div_cancel' (hdvd i)
    have h3 : e i = 2 * (Λ / m' i) := if_neg h0
    rw [h1] at h2 h3
    have h4 : (m i : ℤ) * ((Λ / m i : ℕ) : ℤ) = Λ := by exact_mod_cast h2
    rw [h3, Nat.cast_mul, Nat.cast_ofNat]
    linear_combination 2 * h4
  have he0 : ∀ i, 0 < e i := fun i => by
    simp only [e]; split_ifs with h0
    · exact h.pos_d i
    · exact Nat.mul_pos two_pos (Nat.div_pos (Nat.le_of_dvd hΛ0 (hdvd i)) (hm'0 i))
  have hes : ∀ i j, (e i : ℤ) * a i j = e j * a j i := fun i j => by
    have h1 := hsym i j
    have hd := h.symm i j
    have hdi : (d i : ℤ) ≠ 0 := by have := h.pos_d i; omega
    have hdj : (d j : ℤ) ≠ 0 := by have := h.pos_d j; omega
    by_cases hi : m i = 0 <;> by_cases hj : m j = 0
    · simp only [e, hi, hj, if_true]; exact hd
    · rw [hi, Nat.cast_zero, zero_mul, eq_comm] at h1
      have h2 := (mul_eq_zero.mp h1).resolve_left (Nat.cast_ne_zero.mpr hj)
      rw [h2, mul_zero, eq_comm] at hd
      rw [h2, (mul_eq_zero.mp hd).resolve_left hdj, mul_zero, mul_zero]
    · rw [hj, Nat.cast_zero, zero_mul] at h1
      have h2 := (mul_eq_zero.mp h1).resolve_left (Nat.cast_ne_zero.mpr hi)
      rw [h2, mul_zero] at hd
      rw [h2, (mul_eq_zero.mp hd).resolve_left hdi, mul_zero, mul_zero]
    · have hi' : (m i : ℤ) ≠ 0 := Nat.cast_ne_zero.mpr hi
      have hj' : (m j : ℤ) ≠ 0 := Nat.cast_ne_zero.mpr hj
      refine mul_left_cancel₀ (mul_ne_zero hi' hj') ?_
      linear_combination (m j * a i j) * he i hi - (m i * a j i) * he j hj - 2 * (Λ : ℤ) * h1
  refine isSimple_of_casimir hht h.diag he0 hes ((Λ : k) • D.tcas)
    (fun w hw => by rw [LinearMap.smul_apply, hCv w hw, smul_zero]) (fun i μ w hw => ?_) hv
  by_cases hi : m i = 0
  · have h1 : ρ.F i = 0 := hm0 i hi
    simp [h1]
  · have h1 := LinearMap.congr_fun (hC i) w
    change τ (ρ.E i * ρ.F i) • (D.tcas (ρ.F i w) - ρ.F i (D.tcas w)) = ρ.F i (ρ.toPre.hh i w) at h1
    have h2 : ρ.toPre.hh i w = ((μ i : ℤ) : k) • w := by
      have h3 := LinearMap.congr_fun (ρ.toPre.hh_P i μ) w
      rw [Module.End.mul_apply, LinearMap.smul_apply] at h3
      change ρ.toPre.hh i (ρ.P μ w) = ((μ i : ℤ) : k) • ρ.P μ w at h3
      rwa [hw] at h3
    rw [h2, map_smul] at h1
    have h4 : (Λ : k) = e i * τ (ρ.E i * ρ.F i) := by
      have h5 : ((m i : ℤ) * e i : k) = 2 * (Λ : k) := by exact_mod_cast he i hi
      push_cast at h5
      rw [← hm i] at h5
      have h6 : (2 : k) * Λ = 2 * (e i * τ (ρ.E i * ρ.F i)) := by
        rw [← h5]; change 2 * τ (ρ.E i * ρ.F i) * _ = _; ring
      exact mul_left_cancel₀ two_ne_zero h6
    rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul, ← sub_eq_iff_eq_add', ← smul_sub, h4,
      mul_smul, h1, smul_smul]
    push_cast; rfl

end QWt

end QuantumWeight
