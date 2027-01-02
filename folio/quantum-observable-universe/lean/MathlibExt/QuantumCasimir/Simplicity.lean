import MathlibExt.QuantumCasimir.RadicalVanish
import MathlibExt.WeylSimplicity

/-!
# Highest-weight modules of the quantum group are simple when `q` is not a root of unity

Let `K` be a field, `q ∈ Kˣ` not a root of unity, and `a` a Cartan matrix of finite type with
symmetrising integers `d_i > 0`.

**Theorem** (`isSimple_quantum`). A highest-weight module of `U_q(𝔤)` with finitely many weights is
simple.

*Proof.* Let `v` be the highest-weight vector, of weight `λ`. The Casimir operator `Ω`
(`MathlibExt/QuantumCasimir/Casimir.lean`) fixes every weight vector that is killed by all `E_i`, since
only the empty word contributes. By `omega_F` the vector `F_{i_1} ⋯ F_{i_r} v`, of weight `ν`, is an
eigenvector of `Ω` for the eigenvalue `q^m`, with `m = ∑_s d_{i_s} (λ_{i_s} + ν_{i_s} + 2)`. In
Lusztig's notation `m = (λ, λ + 2ρ) − (ν, ν + 2ρ)`.

A stable submodule `L ≠ 0` contains a vector `w ≠ 0` of some weight `μ` killed by all `E_i`. Both `λ`
and `μ` are dominant. If `μ ≠ λ`, then `w` is a sum of eigenvectors for eigenvalues `q^m` with `m > 0`,
which are not `1`, while `Ω w = w`; so `w = 0`. Hence `μ = λ` and `L` is everything. ∎

This covers every type `A` to `G`, and every `q` that is not a root of unity, algebraic numbers
included.

-- Ref: [rosso1988] Rosso, "Finite dimensional representations of the quantum analog of the
--   enveloping algebra of a complex simple Lie algebra"
-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

namespace QPre

variable {A : Type*} [CommRing A] {q : Aˣ} {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QPre q a d 𝓔)

omit [DecidableEq I] [Fintype I] in
lemma ht_rt {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) (w : List I) :
    (w.length : ℤ) ≤ ht (rt a w) := by
  induction w with
  | nil => simp
  | cons i w ih =>
    have := hht i
    rw [rt_cons, map_add, List.length_cons]; push_cast; omega

/-- Long words lead out of the set of weights. -/
lemma exists_weight_bound {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) :
    ∃ N, ∀ w : List I, N ≤ w.length → ∀ μ, ρ.P μ = 0 ∨ ρ.P (μ + rt a w) = 0 := by
  obtain ⟨B, hB⟩ := (ρ.S.image fun μ => |ht μ|).exists_le
  have hB' : ∀ μ ∈ ρ.S, |ht μ| ≤ B := fun μ hμ =>
    hB _ (Finset.mem_image_of_mem (fun μ => |ht μ|) hμ)
  refine ⟨(2 * B + 1).toNat, fun w hw μ => ?_⟩
  by_contra h
  push_neg at h
  have h1 := hB' _ (by_contra fun h' => h.1 (ρ.P_eq_zero h'))
  have h2 := hB' _ (by_contra fun h' => h.2 (ρ.P_eq_zero h'))
  have h3 := ht_rt hht w
  rw [map_add] at h2
  rw [abs_le] at h1 h2
  omega

/-- Long words act by `0`. -/
lemma exists_bound {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) :
    ∃ N, ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.fw x = 0 ∧ ρ.ew x = 0 := by
  obtain ⟨N, key⟩ := ρ.exists_weight_bound hht
  refine ⟨N, fun n hn x hx => ⟨?_, ?_⟩⟩
  · refine len_eq (g := 0) (fun u hu => ρ.ext_P fun μ => ?_) hx
    rw [LinearMap.zero_apply, zero_mul, ρ.fw_P (wd_mem (.refl u))]
    rcases key u (by omega) (μ - rt a u) with h | h
    · rw [h, zero_mul]
    · rw [sub_add_cancel] at h
      rw [← ρ.fw_P (wd_mem (.refl u)), h, mul_zero]
  · refine len_eq (g := 0) (fun u hu => ρ.ext_P fun μ => ?_) hx
    rw [LinearMap.zero_apply, zero_mul]
    rcases key u (by omega) μ with h | h
    · rw [h, mul_zero]
    · rw [ρ.ew_P (wd_mem (.refl u)), h, zero_mul]

end QPre

lemma WordForm.DualSystem.b_nil {A : Type*} [CommRing A] {χ : I → I → Aˣ} (D : DualSystem χ) :
    D.b [] = wd A [] := by
  have h1 : D.b [] = eps (D.b []) • wd A [] :=
    eq_of_words (f := LinearMap.id) (g := (LinearMap.toSpanSingleton A _ (wd A [])) ∘ₗ eps)
      (fun u hu => by rw [List.perm_nil.mp hu]; simp) (D.mem [])
  have hw : words I 0 = {[]} := by ext w; simp [List.length_eq_zero_iff]
  have h2 := D.rep [] []
  rw [List.length_nil, hw, Finset.sum_singleton, form_wd] at h2
  simp only [formW, eps_nil, mul_one] at h2
  rw [h1, ← h2, one_smul]

namespace QWt

section Ring

variable {A : Type*} [CommRing A] {q : Aˣ} {M : Type*} [AddCommGroup M] [Module A M]
  (ρ : QWt q a d (Module.End A M)) (D : DualSystem (bichar q a d))

/-- `Ω` fixes weight vectors killed by all `E_i`. -/
lemma omega_prim (N : ℕ) {μ : I → ℤ} {w : M} (hw : ρ.P μ w = w) (hE : ∀ i, ρ.E i w = 0) :
    ρ.toPre.omega D (N + 1) w = w := by
  have h1 : ρ.toPre.omega D (N + 1) w
      = (ρ.toPre.omega D (N + 1) * ρ.toPre.P μ) w := by
    rw [Module.End.mul_apply]; exact congrArg _ hw.symm
  have h2 : ∀ n, ∀ x ∈ Len A I (n + 1), ρ.toPre.ew x w = 0 := fun n x hx => by
    refine len_eq (f := LinearMap.applyₗ w ∘ₗ ρ.toPre.ew) (g := 0) (fun u hu => ?_) hx
    cases u with
    | nil => simp at hu
    | cons i u =>
      change ρ.toPre.ew _ w = 0
      rw [← cons_wd, QPre.ew_cons, Module.End.mul_apply]
      change ρ.toPre.ew _ (ρ.E i w) = 0
      rw [hE, map_zero]
  have hw0 : words I 0 = {[]} := by ext w; simp [List.length_eq_zero_iff]
  rw [h1, QPre.omega_P, Finset.sum_range_succ', LinearMap.add_apply, LinearMap.sum_apply,
    Finset.sum_eq_zero, zero_add]
  · rw [QPre.layer, hw0, Finset.sum_singleton, D.b_nil]
    simp only [cw, QPre.fw_wd, QPre.ew_wd, List.map_nil, List.prod_nil, List.reverse_nil, one_mul,
      one_smul]
    exact hw
  · intro n _
    rw [QPre.layer, LinearMap.sum_apply]
    refine Finset.sum_eq_zero fun u hu => ?_
    have h3 : D.b u ∈ Len A I (n + 1) := mem_words.mp hu ▸ G_le_len u (D.mem u)
    rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply]
    change _ • ρ.toPre.fw _ (ρ.toPre.ew _ (ρ.P μ w)) = 0
    rw [hw, h2 n _ h3, map_zero, smul_zero]

end Ring

variable {K : Type*} [Field K] {q : Kˣ} {M : Type*} [AddCommGroup M] [Module K M]

omit [DecidableEq I] [Fintype I] in
lemma qInt_ne_zero_of_not_root (hq : ∀ n : ℕ, 0 < n → (q : K) ^ n ≠ 1) (hd : ∀ i, 0 < d i) (i : I) :
    dl q d i ≠ 0 ∧ ∀ m : ℤ, m ≠ 0 → qIntZ (q ^ d i) m ≠ 0 := by
  have hz : ∀ m : ℤ, m ≠ 0 → q ^ m ≠ 1 := by
    intro m hm h
    refine hq m.natAbs (Int.natAbs_pos.mpr hm) ?_
    rw [← Units.val_pow_eq_pow_val, Units.val_eq_one]
    rcases Int.natAbs_eq m with h' | h'
    · rw [← zpow_natCast, ← h', h]
    · rw [← zpow_natCast, ← neg_neg (m.natAbs : ℤ), ← h', zpow_neg, h, inv_one]
  have hne : ∀ m : ℤ, m ≠ 0 → (((q ^ d i) ^ m : Kˣ) : K) - (((q ^ d i) ^ (-m) : Kˣ) : K) ≠ 0 := by
    intro m hm h
    rw [sub_eq_zero, Units.val_inj, ← zpow_natCast, ← zpow_mul, ← zpow_mul] at h
    refine hz ((d i : ℤ) * m - (d i : ℤ) * -m) ?_ ?_
    · have := hd i
      have h2 : (d i : ℤ) * m ≠ 0 := mul_ne_zero (by omega) hm
      intro h3; exact h2 (by linarith)
    · rw [zpow_sub, h, mul_inv_cancel]
  refine ⟨?_, fun m hm h => hne m hm ?_⟩
  · have h1 := hne 1 one_ne_zero
    rwa [zpow_one, zpow_neg, zpow_one] at h1
  · rw [← sub_mul_qIntZ, h, mul_zero]

/-- **Highest-weight modules of `U_q(𝔤)` are simple for `q` not a root of unity**, for every Cartan
matrix of finite type. -/
theorem isSimple_quantum {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
    (ha : ∀ i, a i i = 2) (hd : ∀ i, 0 < d i) (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)
    (hfin : ∀ w : List I, w ≠ [] → ∃ i, 0 < rt a w i)
    (hq : ∀ n : ℕ, 0 < n → (q : K) ^ n ≠ 1) {ρ : QWt q a d (Module.End K M)} {lam : I → ℤ} {v : M}
    (hv : ρ.IsHighest lam v) : ρ.IsSimple := by
  have hU := fun i => (qInt_ne_zero_of_not_root (d := d) hq hd i).2
  have hδ := fun i => (qInt_ne_zero_of_not_root (d := d) hq hd i).1.isUnit
  obtain ⟨N, hN⟩ := ρ.toPre.exists_bound hht
  have hN1 : ∀ n, N + 1 ≤ n → ∀ x ∈ Len K I n, ρ.toPre.ew x = 0 := fun n hn x hx =>
    (hN n (by omega) x hx).2
  have hN2 : ∀ n, N + 1 ≤ n → ∀ x ∈ Len K I n, ρ.toPre.fw x = 0 := fun n hn x hx =>
    (hN n (by omega) x hx).1
  obtain ⟨D⟩ := exists_dualSystem (bichar q a d)
  have hF := ρ.toPre.fw_eq_zero hs ha (fun i m hm => (hU i m hm).isUnit) hδ hfin hN1 hN2
  have hE := ρ.toPre.ew_eq_zero hs ha (fun i m hm => (hU i m hm).isUnit) hδ hfin hN1 hN2
  set Y := ρ.toPre.omega D (N + 1) with hYdef
  have hYF : ∀ i μ w, ρ.P μ w = w → Y (ρ.F i w) = qi q d i (2 * μ i) • ρ.F i (Y w) := by
    intro i μ w hw
    have h := LinearMap.congr_fun (ρ.toPre.omega_F hs D hF hE ha hN2 hδ i μ) w
    rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply,
      Module.End.mul_apply] at h
    change Y (ρ.F i (ρ.P μ w)) = _ • ρ.F i (Y (ρ.P μ w)) at h
    rwa [hw] at h
  intro L hL
  refine or_iff_not_imp_left.mpr fun hbot => ?_
  obtain ⟨μ, w, hwL, hw0, hPw, hEw⟩ := exists_primitive hht hL hbot
  have hv0 : v ≠ 0 := hv.ne_zero hw0
  have hlam := dominant_of_generic hht ha (fun i m hm => (hU i m hm).isUnit) hv.P_v hv.E_v hv0
  have hmu := dominant_of_generic hht ha (fun i m hm => (hU i m hm).isUnit) hPw hEw hw0
  have hspan := mem_span_weight hv hPw
  have hY : ∀ l, Y (ρ.word v l) = ((q ^ (2 * cas a d lam l) : Kˣ) : K) • ρ.word v l := by
    intro l
    induction l with
    | nil => rw [cas, mul_zero, zpow_zero, Units.val_one, one_smul]; exact ρ.omega_prim D N hv.P_v hv.E_v
    | cons i l ih =>
      change Y (ρ.F i (ρ.word v l)) = _ • ρ.F i (ρ.word v l)
      rw [hYF i _ _ (P_word hv.P_v l), ih, map_smul, smul_smul, qi, ← zpow_natCast, ← zpow_mul,
        ← Units.val_mul, ← zpow_add, cas]
      congr 3; ring
  by_cases hμ : μ = lam
  · exact eq_top_of_mem hht hv hL hwL (hμ ▸ hPw) hw0
  · exfalso
    refine hw0 ?_
    have h1 : w ∈ Module.End.eigenspace Y 1 := by
      rw [Module.End.mem_eigenspace_iff, one_smul]; exact ρ.omega_prim D N hPw hEw
    have h2 : w ∈ ⨆ c, ⨆ (_ : c ≠ (1 : K)), Module.End.eigenspace Y c := by
      refine Submodule.span_le.mpr ?_ hspan
      rintro _ ⟨l, hl, rfl⟩
      have hl : μ = wtOf a lam l := hl
      have hpos : 0 < 2 * cas a d lam l := by
        rw [two_cas ha hs, ← hl]
        refine List.sum_pos _ (fun z hz => ?_) fun h => hμ ?_
        · obtain ⟨j, -, rfl⟩ := List.mem_map.mp hz
          have h3 := hd j
          have h4 := hlam j
          have h5 := hmu j
          positivity
        · rw [List.map_eq_nil_iff] at h
          rw [hl, h]; rfl
      have hc : ((q ^ (2 * cas a d lam l) : Kˣ) : K) ≠ 1 := by
        obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le hpos.le
        rw [hn, zpow_natCast, Units.val_pow_eq_pow_val]
        exact hq n (by omega)
      exact Submodule.mem_iSup_of_mem _ (Submodule.mem_iSup_of_mem hc
        (Module.End.mem_eigenspace_iff.mpr (hY l)))
    exact (Submodule.mem_bot K).mp
      ((Module.End.eigenspaces_iSupIndep Y 1).le_bot ⟨h1, h2⟩)

end QWt

end QuantumWeight
