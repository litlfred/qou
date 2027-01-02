import MathlibExt.QuantumCoordinate.FockWord

/-!
# `γ = Φ`: PBW bases and the quantized function algebra

Let `C` be of finite type, and let `w`, `w'` be words with PBW bases `F_w^a`, `F_{w'}^b` of `U_q^-(C)` (`PBWFam`) such that `T_w = T_{w'}` on every integrable module.

* `PBWFam.gamma_eq_phi`: there is exactly one intertwiner `Φ` of the Fock representations, and its matrix is the transition matrix of the two bases.

Two reduced words of the longest element satisfy this. For the types `A` to `F` (and sums of these) this is `existsUnique_phi` and `gamma_eq_phi`, for
type `G₂` see `GammaPhiG2`:

* `existsUnique_phi`: there is exactly one linear map `Φ` from the Fock space of `w` to that of `w'` with `Φ|0⟩ = |0⟩` that commutes with the action of every
  matrix coefficient of every integrable module (`IsPhi`);
* `gamma_eq_phi`: **`F_{w'}^b = ∑_a ⟨b|Φ|a⟩ F_w^a`**: the transition matrix `γ` of the two PBW bases of `U_q^-(C)` is the matrix of `Φ`.

This is Theorem 5 of Kuniba, Okado and Yamada for all finite types. They state it for the positive part; the involution `E_i ↔ F_i`, `K_i ↔ K_i⁻¹` exchanges the
two. In terms of `γ^A_B` defined by `E_i^A = ∑_B γ^A_B E_j^B` the matrix `Φ` goes from the Fock space of `j` to that of `i`. Existence of `Φ` is proved here and
not taken from the classification of the representations.

*Idea.* Define `Φ` by the matrix `γ`.
1. In the vacuum column `X_{a0} v = q^{(μ,μ)/2} K_μ F_w^a T_w v` (`PBWFam.XX_vac`) the weight `μ` is the same for all monomials in a relation, and
   `T_w = T_{w'}`. So `Φ c|0⟩ = c Φ|0⟩` for every matrix coefficient `c` (`PBWFam.phi_act_vac`).
2. Every `|a⟩` is `c₀|0⟩` for one matrix coefficient `c₀` of a highest weight module, because these modules separate the PBW monomials (`PBWFam.exists_vac`).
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
variable {G : Gen q} {w w' : List I}

/-- `|a⟩`. -/
noncomputable abbrev ket {w : List I} (a : Lab w) : Lab w →₀ K := Finsupp.single a 1

/-- `Φ` is an intertwiner of the Fock representations of `w` and `w'`, normalised on the vacuum. -/
def IsPhi (G : Gen q) (C : SymmCartan I) (w w' : List I) (Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K)) : Prop :=
  Φ (ket (lzero w)) = ket (lzero w') ∧ ∀ (V : Type (max u v)) [AddCommGroup V] [Module K V] (M : IntMod C q V) (φ : V →ₗ[K] K) (v : V) (f : Lab w →₀ K),
    Φ (M.act G w φ v f) = M.act G w' φ v (Φ f)

/-! ### Two words with PBW bases -/

namespace PBWFam

variable (B : PBWFam.{u, v} C q G w) (B' : PBWFam.{u, v} C q G w') (H : PosDef C) (hw : Red C w) (hw' : Red C w')

/-- **The transition coefficients of the PBW bases**: `F_{w'}^b = ∑_a γ^b_a F_w^a`. -/
noncomputable def gam (b : Lab w') (a : Lab w) : K := B.b.repr (B'.b b) a

include H in
theorem gam_wt {b : Lab w'} {a : Lab w} (h : B.gam B' b a ≠ 0) : wtl C b.1 = wtl C a.1 := by
  by_contra hc
  exact h (coord_basis G H B.b B.wt (B'.wt b) a (Ne.symm hc))

include H hw' in
theorem gam_fin (a : Lab w) : (Function.support fun b : Lab w' => B.gam B' b a).Finite :=
  (Lusztig.finite_wt H hw' (wtl C a.1)).subset fun _ hb => B.gam_wt B' H hb

/-- The operator with the matrix `γ`. -/
noncomputable def phi : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K) :=
  Finsupp.linearCombination K fun a => Finsupp.ofSupportFinite (fun b : Lab w' => B.gam B' b a) (B.gam_fin B' H hw' a)

theorem phi_ket (a : Lab w) (b : Lab w') : B.phi B' H hw' (ket a) b = B.gam B' b a := by
  rw [phi, Finsupp.linearCombination_single, one_smul]; rfl

theorem phi_apply (f : Lab w →₀ K) (b : Lab w') : B.phi B' H hw' f b = f.sum fun a c => c * B.gam B' b a := by
  rw [phi, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.finset_sum_apply]; rfl

/-- `Φ |0⟩ = |0⟩`. -/
theorem phi_vac : B.phi B' H hw' (ket (lzero w)) = ket (lzero w') := by
  have hz : ∀ (w : List I), ∀ p ∈ (lzero w).1, p.2 = 0 := by
    intro w p hp
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp; rfl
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
    rw [gam, B'.zero, ← B.zero, Module.Basis.repr_self, Finsupp.single_eq_same, Finsupp.single_eq_same]
  · rw [Finsupp.single_apply, if_neg (Ne.symm hb)]
    by_contra hc
    have h2 := B.gam_wt B' H hc
    rw [h1 _ (hz w)] at h2
    have h3 := (Lusztig.wtl_bound H b.1 (by rw [b.2]; exact hw')).2
    rw [h2] at h3
    refine hb (Subtype.ext (List.ext_getElem (by rw [← List.length_map (f := Prod.fst), b.2, ← List.length_map (f := Prod.fst), (lzero w').2]) fun k hk hk' => ?_))
    have h4 := h3 _ (List.getElem_mem hk)
    have h5 : (b.1.map Prod.fst)[k]'(by simpa using hk) = ((lzero w').1.map Prod.fst)[k]'(by simpa using hk') := by
      simp only [b.2, (lzero w').2]
    refine Prod.ext (by simpa using h5) ?_
    rw [hz w' _ (List.getElem_mem hk')]
    simp [ht] at h4; exact h4

section Mod
variable {V : Type (max u v)} [AddCommGroup V] [Module K V] (M : IntMod C q V)

include H in
/-- The vacuum column of `w'` in terms of that of `w`. -/
theorem vac_gam (hT : M.TT G w = M.TT G w') (b : Lab w') (x : V) :
    M.XX G b.1 (lzero w').1 x = (B.b.repr (B'.b b)).sum fun a c => c • M.XX G a.1 (lzero w).1 x := by
  have h1 : B'.b b = (B.b.repr (B'.b b)).sum fun a c => c • B.b a := by
    conv_lhs => rw [← B.b.linearCombination_repr (B'.b b), Finsupp.linearCombination_apply]
  rw [B'.XX_vac, ← hT]
  conv_lhs => rw [h1]
  rw [Finsupp.sum, Finsupp.sum, map_sum, map_sum, LinearMap.sum_apply, map_sum, smul_sum]
  refine sum_congr rfl fun a ha => ?_
  rw [B.XX_vac, B.gam_wt B' H (Finsupp.mem_support_iff.1 ha), map_smul, map_smul, LinearMap.smul_apply, map_smul, smul_comm]

/-- `Φ` intertwines on the vacuum. -/
theorem phi_act_vac (hT : M.TT G w = M.TT G w') (φ : V →ₗ[K] K) (v : V) :
    B.phi B' H hw' (M.act G w φ v (ket (lzero w))) = M.act G w' φ v (ket (lzero w')) := by
  refine Finsupp.ext fun b => ?_
  rw [phi_apply, IntMod.act_single, B.vac_gam B' H M hT, Finsupp.sum, Finsupp.sum, map_sum]
  set f := M.act G w φ v (ket (lzero w)) with hf
  set g := B.b.repr (B'.b b) with hg
  have e : ∀ a : Lab w, φ (g a • M.XX G a.1 (lzero w).1 v) = f a * g a := fun a => by
    rw [hf, IntMod.act_single, map_smul, smul_eq_mul, mul_comm]
  rw [sum_congr rfl fun a _ => e a]
  change ∑ a ∈ f.support, f a * g a = _
  rw [sum_subset (subset_union_left (s₂ := g.support)) fun a _ h => by rw [Finsupp.notMem_support_iff.1 h, zero_mul],
    ← sum_subset (subset_union_right (s₁ := f.support)) fun a _ h => by rw [Finsupp.notMem_support_iff.1 h, mul_zero]]
end Mod

variable (O : ∀ n : I → ℕ, LowOps C q n)

include B H in
/-- **Every basis vector comes from the vacuum**, by one matrix coefficient of a highest weight module. -/
theorem exists_vac (a : Lab w) : ∃ (N : ℕ) (φ : VL C q (fun _ => N) →ₗ[K] K) (v : VL C q (fun _ => N)),
    (highest _ (O fun _ => N) G).act G w φ v (ket (lzero w)) = ket a := by
  set N := (ht (wtl C a.1)).toNat
  set M := highest (C := C) (q := q) _ (O fun _ => N) G with hM
  have hT : ∀ l : List I, Function.Surjective (M.TT G l) := fun l => by
    induction l with
    | nil => exact fun x => ⟨x, rfl⟩
    | cons i l ih => exact ((M.sl G i).T_surjective (G.i i)).comp ih
  obtain ⟨v, hv⟩ := hT w (mkL _ 1)
  have hF : ∀ (i : I) (y : UqMinus C q), M.g.f i (mkL _ y) = mkL _ (UqMinus.F C q i * y) := fun _ _ => rfl
  -- `K_μ` acts on `x v_λ` by a unit when `x` is a weight vector
  have hK : ∀ μ, ∃ c : (I → ℤ) → Kˣ, ∀ (β : I → ℤ) (x : UqMinus C q), HasWt C q β x →
      (M.KM μ : Module.End K _) (mkL (fun _ => N) x) = (c β : K) • mkL (fun _ => N) x := fun μ => by
    induction μ using lat_ind with
    | h0 => exact ⟨1, fun β x _ => by rw [IntMod.KM, Kt_zero]; simp⟩
    | ha μ ν h1 h2 =>
      obtain ⟨c, h1⟩ := h1
      obtain ⟨c', h2⟩ := h2
      exact ⟨c * c', fun β x hx => by
        rw [IntMod.KM, Kt_add, Units.val_mul, Module.End.mul_apply, h2 β x hx, map_smul, h1 β x hx, smul_smul, Pi.mul_apply, Units.val_mul, mul_comm]⟩
    | hn μ h1 =>
      obtain ⟨c, h1⟩ := h1
      refine ⟨c⁻¹, fun β x hx => ?_⟩
      have h2 : mkL (C := C) (q := q) (fun _ => N) x = (((c β)⁻¹ : Kˣ) : K) • (M.KM μ : Module.End K _) (mkL _ x) := by
        rw [h1 β x hx, smul_smul, Units.inv_mul, one_smul]
      conv_lhs => rw [h2]
      rw [map_smul, ← Module.End.mul_apply, IntMod.KM, IntMod.KM, Kt_neg, Units.inv_mul]; rfl
    | he i =>
      refine ⟨fun β => MathlibExt.QuantumCoordinate.hw C q (fun _ => N) i * q ^ (-(Weyl.e i ⬝[C] β)), fun β x hx => ?_⟩
      rw [IntMod.KM, Kt_e]
      change mkL _ (Lusztig.kO C q _ i x) = _
      have h1 : Lusztig.scal (Lusztig.chiU C q i) x = ((q ^ (-(Weyl.e i ⬝[C] β)) : Kˣ) : K) • x := by
        rw [← hx (Weyl.e i), wop]
        congr 2; funext j; rw [Lusztig.chiU, PosDef.e_dot, PosDef.mul_e]
      rw [Lusztig.kO, LinearMap.smul_apply, AlgHom.toLinearMap_apply, h1, smul_smul, map_smul, Units.val_mul]
  choose c hc using hK
  have hι : ∀ x : UqMinus C q, M.ρ (Lusztig.ι C q (rr C q) x) (mkL _ 1) = mkL _ x := fun x => by rw [hM, highest_ι, mul_one]
  have hx : ∀ b : Lab w, M.XX G b.1 (lzero w).1 v = (IntMod.cw C q (wtl C b.1) * (c (wtl C b.1) (wtl C b.1) : K)) • mkL _ (B.b b) := fun b => by
    rw [B.XX_vac, hv, hι, hc _ _ _ (B.wt b), smul_smul]
  have hN : ht (wtl C a.1) ≤ N := Int.self_le_toNat _
  obtain ⟨φ, hφ⟩ := exists_coord G H B.b B.wt a hN
  obtain ⟨t, ht'⟩ := ((Units.isUnit _).mul (Units.isUnit (c (wtl C a.1) (wtl C a.1))) :
    IsUnit (IntMod.cw C q (wtl C a.1) * (c (wtl C a.1) (wtl C a.1) : K))).exists_left_inv
  refine ⟨N, t • φ, v, Finsupp.ext fun b => ?_⟩
  rw [IntMod.act_single, hx, map_smul, LinearMap.smul_apply, hφ, Module.Basis.repr_self]
  by_cases h : b = a
  · subst h
    have ht' : t * (IntMod.cw C q (wtl C b.1) * (c (wtl C b.1) (wtl C b.1) : K)) = 1 := ht'
    rw [Finsupp.single_eq_same]; simp only [smul_eq_mul, mul_one]; linear_combination ht'
  · rw [Finsupp.single_apply, if_neg h, Finsupp.single_apply, if_neg (Ne.symm h)]; simp

include O in
theorem isPhi_phi (hT : ∀ (V : Type (max u v)) [AddCommGroup V] [Module K V] (M : IntMod C q V), M.TT G w = M.TT G w') :
    IsPhi G C w w' (B.phi B' H hw') := by
  refine ⟨B.phi_vac B' H hw', fun V _ _ M φ v f => ?_⟩
  refine LinearMap.congr_fun (f := B.phi B' H hw' ∘ₗ M.act G w φ v) (g := M.act G w' φ v ∘ₗ B.phi B' H hw') ?_ f
  refine Finsupp.lhom_ext' fun a => LinearMap.ext_ring ?_
  obtain ⟨N, φ₀, v₀, h⟩ := B.exists_vac H O a
  change B.phi B' H hw' (M.act G w φ v (ket a)) = M.act G w' φ v (B.phi B' H hw' (ket a))
  rw [← h, B.phi_act_vac B' H hw' _ (hT _ _), ← Module.End.mul_apply, ← Module.End.mul_apply, ← M.act_mul _ G, ← M.act_mul _ G,
    B.phi_act_vac B' H hw' _ (hT _ _)]

include B H O in
theorem isPhi_unique {Φ Ψ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K)} (h : IsPhi G C w w' Φ) (h' : IsPhi G C w w' Ψ) : Φ = Ψ := by
  refine Finsupp.lhom_ext' fun a => LinearMap.ext_ring ?_
  obtain ⟨N, φ₀, v₀, h0⟩ := B.exists_vac H O a
  change Φ (ket a) = Ψ (ket a)
  rw [← h0, h.2, h'.2, h.1, h'.1]

include O H hw' in
/-- **`γ = Φ` for two words with PBW bases and equal operators `T_w = T_{w'}`**: there is exactly one intertwiner, and its matrix is the transition
matrix of the bases. -/
theorem gamma_eq_phi (hT : ∀ (V : Type (max u v)) [AddCommGroup V] [Module K V] (M : IntMod C q V), M.TT G w = M.TT G w') :
    ∃ Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K), (∀ Ψ, IsPhi G C w w' Ψ ↔ Ψ = Φ) ∧
      ∀ (a : Lab w) (b : Lab w'), B.b.repr (B'.b b) a = Φ (ket a) b :=
  ⟨B.phi B' H hw', fun _ => ⟨fun h => B.isPhi_unique H O h (B.isPhi_phi B' H hw' O hT), fun h => h ▸ B.isPhi_phi B' H hw' O hT⟩,
    fun a b => (B.phi_ket B' H hw' a b).symm⟩

end PBWFam

/-! ### The types `A` to `F` -/

section Laced
variable (hC : Laced C) (G : Gen q) (H : PosDef C) {w w' : List I} (hw : Long C w) (hw' : Long C w')

include hw' in
/-- The theorem for the types `A` to `F`: `Φ` exists, is unique, and its matrix is the transition matrix of the PBW bases. -/
theorem exists_phi : ∃ Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K), (∀ Ψ, IsPhi G C w w' Ψ ↔ Ψ = Φ) ∧
    ∀ (a : Lab w) (b : Lab w'), (ppBasis hC G H hw).repr (PP hC G.good b.1) a = Φ (ket a) b := by
  obtain ⟨Φ, h1, h2⟩ := (PBWFam.laced hC G H hw).gamma_eq_phi (PBWFam.laced hC G H hw') H hw'.1 (fun n => .laced n hC)
    fun V _ _ M => M.TT_braid G hC (H.long_braid hw hw')
  exact ⟨Φ, h1, fun a b => by rw [← h2, ← ppBasis_apply hC G H hw']; rfl⟩

include hC H hw hw' in
/-- **The intertwiner exists and is unique.** -/
theorem existsUnique_phi : ∃! Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K), IsPhi G C w w' Φ := by
  obtain ⟨Φ, h, -⟩ := exists_phi hC G H hw hw'
  exact ⟨Φ, (h Φ).2 rfl, fun Ψ hΨ => (h Ψ).1 hΨ⟩

include hw' in
/-- **The theorem of Kuniba, Okado and Yamada (`γ = Φ`)**: the matrix of the intertwiner is the transition matrix of the PBW bases. -/
theorem gamma_eq_phi {Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K)} (h : IsPhi G C w w' Φ) (a : Lab w) (b : Lab w') :
    (ppBasis hC G H hw).repr (PP hC G.good b.1) a = Φ (ket a) b := by
  obtain ⟨Φ', h1, h2⟩ := exists_phi hC G H hw hw'
  rw [h2, (h1 Φ).1 h]

end Laced

end MathlibExt.QuantumCoordinate
