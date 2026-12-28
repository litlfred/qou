import MathlibExt.QuantumCoordinate.FockWord

/-!
# `γ = Φ`: PBW bases and the quantized function algebra

Let `C` be of finite type `A` to `F` (or a sum of these), and let `w`, `w'` be reduced words of the longest element.

* `existsUnique_phi`: there is exactly one linear map `Φ` from the Fock space of `w` to that of `w'` with `Φ|0⟩ = |0⟩` that commutes with the action of every
  matrix coefficient of every integrable module (`IsPhi`);
* `gamma_eq_phi`: **`F_{w'}^b = ∑_a ⟨b|Φ|a⟩ F_w^a`**: the transition matrix `γ` of the two PBW bases of `U_q^-(C)` is the matrix of `Φ`.

This is Theorem 5 of Kuniba, Okado and Yamada for these types. They state it for the positive part; the involution `E_i ↔ F_i`, `K_i ↔ K_i⁻¹` exchanges the
two. In terms of `γ^A_B` defined by `E_i^A = ∑_B γ^A_B E_j^B` the matrix `Φ` goes from the Fock space of `j` to that of `i`. Existence of `Φ` is proved here and
not taken from the classification of the representations.

*Idea.* Define `Φ` by the matrix `γ`.
1. In the vacuum column `X_{a0} v = q^{−(μ,μ)/2} F_w^a K_μ T_w v` (`IntMod.XX_vac`) the weight `μ` is the same for all monomials in a relation, and
   `T_w = T_{w'}` by the braid relations. So `Φ c|0⟩ = c Φ|0⟩` for every matrix coefficient `c` (`phi_act_vac`).
2. Every `|a⟩` is `c₀|0⟩` for one matrix coefficient `c₀` of a highest weight module, because these modules separate the PBW monomials (`exists_vac`).
3. Hence `Φ c|a⟩ = Φ (c c₀)|0⟩ = (c c₀) Φ|0⟩ = c Φ c₀|0⟩ = c Φ|a⟩`. By 2, the values of `Φ` are determined by `Φ|0⟩`.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [kuniba-okado-yamada2013] Thm 5
-/

set_option autoImplicit false

universe u v

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct
open QuantumWeight.PBWCrystal.Lusztig (Gens IsUq Laced Good Wt UqG Lab wtl braidData PP ht)
open QuantumWeight.PBWCrystal.Weyl (PosDef form Long Red)
open scoped QuantumWeight.PBWCrystal.Weyl

variable {I : Type u} [Fintype I] [DecidableEq I] {C : SymmCartan I} {K : Type v} [CommRing K] {q : Kˣ}
variable (hC : Laced C) (G : Gen q) (H : PosDef C) {w w' : List I} (hw : Long C w) (hw' : Long C w')

/-- `|a⟩`. -/
noncomputable abbrev ket {w : List I} (a : Lab w) : Lab w →₀ K := Finsupp.single a 1

/-- **The transition coefficients of the PBW bases**: `F_{w'}^b = ∑_a γ^b_a F_w^a`. -/
noncomputable def gam (b : Lab w') (a : Lab w) : K := (ppBasis hC G H hw).repr (PP hC G.good b.1) a

include hw' in
theorem gam_wt {b : Lab w'} {a : Lab w} (h : gam hC G H hw b a ≠ 0) : wtl C b.1 = wtl C a.1 := by
  by_contra hc
  exact h (coord_wt hC G H hw (PP_wt hC G H (by rw [b.2]; exact hw'.1)) a (Ne.symm hc))

include hw' in
theorem gam_fin (a : Lab w) : (Function.support fun b : Lab w' => gam hC G H hw b a).Finite :=
  (Lusztig.finite_wt H hw'.1 (wtl C a.1)).subset fun _ hb => gam_wt hC G H hw hw' hb

/-- The operator with the matrix `γ`. -/
noncomputable def phi : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K) :=
  Finsupp.linearCombination K fun a => Finsupp.ofSupportFinite (fun b : Lab w' => gam hC G H hw b a) (gam_fin hC G H hw hw' a)

theorem phi_ket (a : Lab w) (b : Lab w') : phi hC G H hw hw' (ket a) b = gam hC G H hw b a := by
  rw [phi, Finsupp.linearCombination_single, one_smul]; rfl

theorem phi_apply (f : Lab w →₀ K) (b : Lab w') : phi hC G H hw hw' f b = f.sum fun a c => c * gam hC G H hw b a := by
  rw [phi, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.finset_sum_apply]; rfl

/-- `Φ |0⟩ = |0⟩`. -/
theorem phi_vac : phi hC G H hw hw' (ket (lzero w)) = ket (lzero w') := by
  have hz : ∀ (w : List I), ∀ p ∈ (lzero w).1, p.2 = 0 := by
    intro w p hp
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp; rfl
  have h0 : ∀ {w : List I}, Long C w → PP hC G.good (lzero w).1 = 1 := fun {w} hw =>
    Lusztig.PP_zero H _ (by rw [(lzero w).2]; exact hw.1) (hz w)
  have h1 : ∀ x : List (I × ℕ), (∀ p ∈ x, p.2 = 0) → wtl C x = 0 := by
    intro x h
    induction x with
    | nil => rfl
    | cons p x ih =>
      obtain ⟨i, n⟩ := p
      obtain rfl : n = 0 := h (i, n) (by simp)
      rw [wtl, ih fun p hp => h p (by simp [hp])]; simp
  refine Finsupp.ext fun b => ?_
  rw [phi_ket]
  by_cases hb : b = lzero w'
  · subst hb
    rw [gam, h0 hw', ← h0 hw, ← ppBasis_apply hC G H hw, Module.Basis.repr_self, Finsupp.single_eq_same, Finsupp.single_eq_same]
  · rw [Finsupp.single_apply, if_neg (Ne.symm hb)]
    by_contra hc
    have h2 := gam_wt hC G H hw hw' hc
    rw [h1 _ (hz w)] at h2
    have h3 := (Lusztig.wtl_bound H b.1 (by rw [b.2]; exact hw'.1)).2
    rw [h2] at h3
    refine hb (Subtype.ext (List.ext_getElem (by rw [← List.length_map (f := Prod.fst), b.2, ← List.length_map (f := Prod.fst), (lzero w').2]) fun k hk hk' => ?_))
    have h4 := h3 _ (List.getElem_mem hk)
    have h5 : (b.1.map Prod.fst)[k]'(by simpa using hk) = ((lzero w').1.map Prod.fst)[k]'(by simpa using hk') := by
      simp only [b.2, (lzero w').2]
    refine Prod.ext (by simpa using h5) ?_
    rw [hz w' _ (List.getElem_mem hk')]
    simp [ht] at h4; exact h4

include hw' in
/-- `F_{w'}^b K_{μ_b}` in terms of the `F_w^a K_{μ_a}`. -/
theorem vac_gam (b : Lab w') : IntMod.vac hC G b.1 = ((ppBasis hC G H hw).repr (PP hC G.good b.1)).sum fun a c => c • IntMod.vac hC G a.1 := by
  have h1 : (braidData hC G.good).mon b.1 = ((ppBasis hC G H hw).repr (PP hC G.good b.1)).sum fun a c => c • (braidData hC G.good).mon a.1 := by
    rw [← Lusztig.ι_PP hC G.good H (by rw [b.2]; exact hw'.1)]
    conv_lhs => rw [← (ppBasis hC G H hw).linearCombination_repr (PP hC G.good b.1), Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
    refine sum_congr rfl fun a _ => ?_
    rw [map_smul, ppBasis_apply, Lusztig.ι_PP hC G.good H (by rw [a.2]; exact hw.1)]
  rw [IntMod.vac, h1, Finsupp.sum, sum_mul, smul_sum]
  refine sum_congr rfl fun a ha => ?_
  rw [gam_wt hC G H hw hw' (Finsupp.mem_support_iff.1 ha), smul_mul_assoc, smul_comm]; rfl

section Mod
variable {V : Type*} [AddCommGroup V] [Module K V] (M : IntMod C q V)

/-- `Φ` intertwines on the vacuum. -/
theorem phi_act_vac (φ : V →ₗ[K] K) (v : V) :
    phi hC G H hw hw' (M.act G w φ v (ket (lzero w))) = M.act G w' φ v (ket (lzero w')) := by
  refine Finsupp.ext fun b => ?_
  rw [phi_apply, IntMod.act_single, M.XX_vac G hC, vac_gam hC G H hw hw', M.TT_braid G hC (H.long_braid hw' hw), Finsupp.sum, Finsupp.sum, map_sum,
    LinearMap.sum_apply, map_sum]
  set f := M.act G w φ v (ket (lzero w)) with hf
  set g := (ppBasis hC G H hw).repr (PP hC G.good b.1) with hg
  have e : ∀ a : Lab w, φ (M.ρ (g a • IntMod.vac hC G a.1) (M.TT G w v)) = f a * g a := fun a => by
    rw [hf, IntMod.act_single, M.XX_vac G hC, map_smul, LinearMap.smul_apply, map_smul, smul_eq_mul, mul_comm]
  rw [sum_congr rfl fun a _ => e a]
  change ∑ a ∈ f.support, f a * g a = _
  rw [sum_subset (subset_union_left (s₂ := g.support)) fun a _ h => by rw [Finsupp.notMem_support_iff.1 h, zero_mul],
    ← sum_subset (subset_union_right (s₁ := f.support)) fun a _ h => by rw [Finsupp.notMem_support_iff.1 h, mul_zero]]
end Mod

include H hw in
/-- **Every basis vector comes from the vacuum**, by one matrix coefficient of a highest weight module. -/
theorem exists_vac (a : Lab w) : ∃ (N : ℕ) (φ : VL C q (fun _ => N) →ₗ[K] K) (v : VL C q (fun _ => N)),
    (highest (fun _ => N) hC G).act G w φ v (ket (lzero w)) = ket a := by
  set N := (ht (wtl C a.1)).toNat
  set M := highest (C := C) (q := q) (fun _ => N) hC G with hM
  have hT : ∀ l : List I, Function.Surjective (M.TT G l) := fun l => by
    induction l with
    | nil => exact fun x => ⟨x, rfl⟩
    | cons i l ih => exact ((M.sl G i).T_surjective (G.i i)).comp ih
  obtain ⟨v, hv⟩ := hT w (mkL _ 1)
  have hK : ∀ μ, ∃ c : Kˣ, M.ρ (KU C q (rr C q) μ) (mkL _ 1) = (c : K) • mkL _ 1 := fun μ => by
    unfold KU
    induction μ using lat_ind with
    | h0 => exact ⟨1, by rw [Kt_zero]; simp⟩
    | ha μ ν h1 h2 =>
      obtain ⟨c, h1⟩ := h1
      obtain ⟨c', h2⟩ := h2
      exact ⟨c * c', by rw [Kt_add, Units.val_mul, map_mul, Module.End.mul_apply, h2, map_smul, h1, smul_smul, Units.val_mul, mul_comm]⟩
    | hn μ h1 =>
      obtain ⟨c, h1⟩ := h1
      refine ⟨c⁻¹, ?_⟩
      have h2 : mkL (C := C) (q := q) (fun _ => N) 1 = ((c⁻¹ : Kˣ) : K) • M.ρ (Kt (UqG.gen C q (rr C q)) (UqG.isUq C q (rr C q)).kk μ : UqG C q (rr C q)) (mkL _ 1) := by
        rw [h1, smul_smul, Units.inv_mul, one_smul]
      conv_lhs => rw [h2]
      rw [map_smul, ← Module.End.mul_apply, ← map_mul, Kt_neg, Units.inv_mul, map_one]; rfl
    | he i =>
      refine ⟨MathlibExt.QuantumCoordinate.hw C q (fun _ => N) i, ?_⟩
      rw [Kt_e, IntMod.ρ_k]
      change mkL _ (Lusztig.kO C q _ i 1) = _
      rw [Lusztig.kO_one, map_smul]
  choose c hc using hK
  have hx : ∀ b : Lab w, M.XX G b.1 (lzero w).1 v = (IntMod.cw C q (wtl C b.1) * (c (wtl C b.1) : K)) • mkL _ (PP hC G.good b.1) := fun b => by
    rw [M.XX_vac G hC, hv, IntMod.vac, map_smul, map_mul, LinearMap.smul_apply, Module.End.mul_apply, hc, map_smul, smul_smul,
      ← Lusztig.ι_PP hC G.good H (by rw [b.2]; exact hw.1), highest_ι, mul_one]
  have hN : ht (wtl C a.1) ≤ N := Int.self_le_toNat _
  obtain ⟨t, ht'⟩ := ((Units.isUnit _).mul (Units.isUnit (c (wtl C a.1))) : IsUnit (IntMod.cw C q (wtl C a.1) * (c (wtl C a.1) : K))).exists_left_inv
  refine ⟨N, t • coL hC G H hw a hN, v, Finsupp.ext fun b => ?_⟩
  rw [IntMod.act_single, hx, map_smul, LinearMap.smul_apply, coL_mk, ← ppBasis_apply hC G H hw, Module.Basis.repr_self]
  by_cases h : b = a
  · subst h
    have ht' : t * (IntMod.cw C q (wtl C b.1) * (c (wtl C b.1) : K)) = 1 := ht'
    rw [Finsupp.single_eq_same]; simp only [smul_eq_mul, mul_one]; linear_combination ht'
  · rw [Finsupp.single_apply, if_neg h, Finsupp.single_apply, if_neg (Ne.symm h)]; simp

/-- `Φ` is an intertwiner of the Fock representations of `w` and `w'`, normalised on the vacuum. -/
def IsPhi (G : Gen q) (C : SymmCartan I) (w w' : List I) (Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K)) : Prop :=
  Φ (ket (lzero w)) = ket (lzero w') ∧ ∀ (V : Type (max u v)) [AddCommGroup V] [Module K V] (M : IntMod C q V) (φ : V →ₗ[K] K) (v : V) (f : Lab w →₀ K),
    Φ (M.act G w φ v f) = M.act G w' φ v (Φ f)

theorem isPhi_phi : IsPhi G C w w' (phi hC G H hw hw') := by
  refine ⟨phi_vac hC G H hw hw', fun V _ _ M φ v f => ?_⟩
  refine LinearMap.congr_fun (f := phi hC G H hw hw' ∘ₗ M.act G w φ v) (g := M.act G w' φ v ∘ₗ phi hC G H hw hw') ?_ f
  refine Finsupp.lhom_ext' fun a => LinearMap.ext_ring ?_
  obtain ⟨N, φ₀, v₀, h⟩ := exists_vac hC G H hw a
  change phi hC G H hw hw' (M.act G w φ v (ket a)) = M.act G w' φ v (phi hC G H hw hw' (ket a))
  rw [← h, phi_act_vac hC G H hw hw', ← Module.End.mul_apply, ← Module.End.mul_apply, ← M.act_mul _ G hC, ← M.act_mul _ G hC, phi_act_vac hC G H hw hw']

include hC H hw in
theorem isPhi_unique {Φ Ψ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K)} (h : IsPhi G C w w' Φ) (h' : IsPhi G C w w' Ψ) : Φ = Ψ := by
  refine Finsupp.lhom_ext' fun a => LinearMap.ext_ring ?_
  obtain ⟨N, φ₀, v₀, h0⟩ := exists_vac hC G H hw a
  change Φ (ket a) = Ψ (ket a)
  rw [← h0, h.2, h'.2, h.1, h'.1]

include hC H hw hw' in
/-- **The intertwiner exists and is unique.** -/
theorem existsUnique_phi : ∃! Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K), IsPhi G C w w' Φ :=
  ⟨phi hC G H hw hw', isPhi_phi hC G H hw hw', fun _ h => isPhi_unique hC G H hw h (isPhi_phi hC G H hw hw')⟩

include hw' in
/-- **The theorem of Kuniba, Okado and Yamada (`γ = Φ`)**: the matrix of the intertwiner is the transition matrix of the PBW bases. -/
theorem gamma_eq_phi {Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K)} (h : IsPhi G C w w' Φ) (a : Lab w) (b : Lab w') :
    (ppBasis hC G H hw).repr (PP hC G.good b.1) a = Φ (ket a) b := by
  rw [isPhi_unique hC G H hw h (isPhi_phi hC G H hw hw'), phi_ket]; rfl

end MathlibExt.QuantumCoordinate
