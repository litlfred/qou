import MathlibExt.DGBimodule.GrowthOne
import MathlibExt.DGBimodule.ReesAuslander

/-!
# The Macaulay condition at `s = 1`, `t = 1`

`C` is a graded module with `C / (s - 1) C = M`, on which `s` acts injectively. Let `j` be the least degree with
`Ext^j (C, I) ≠ 0`. The Macaulay condition for `C / s C`, which has smaller dimension than `C`, gives `Ext^j (C / s C, I) = 0`.
So `s` acts injectively on `Ext^j (C, I)`, and `Ext^j (M, Y) ≠ 0`.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {k S T A B : Type u} [Field k] [Ring S] [Algebra k S] [Ring T] [Algebra k T] [Ring A] [Algebra k A]
  [Ring B] [Algebra k B] {𝒮 : ℤ → Submodule k S} {𝒯 : ℤ → Submodule k T} {𝒜 : Unit → Submodule k A}
  {ℬ : Unit → Submodule k B} {s : S} {t : T} {πS : S →ₐ[k] A} {πT : T →ₐ[k] B}
  {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {I : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : I.X →ₗ[k] Y.X} {C : GrMod 𝒮}

theorem IsGradedAlg.pow_mem {𝓛 : ℤ → Submodule k S} (h : IsGradedAlg 𝓛) {g : ℤ} {a : S} (ha : a ∈ 𝓛 g) (n : ℕ) :
    a ^ n ∈ 𝓛 (n * g) := by
  induction n with
  | zero => rw [pow_zero, Nat.cast_zero, zero_mul]; exact h.one_mem
  | succ n ih =>
    rw [pow_succ, show ((n + 1 : ℕ) : ℤ) * g = n * g + g by push_cast; ring]
    exact h.mul_mem ih ha

/-- If `Ext^q (C / s C, I) = 0`, then `s` acts injectively on `Ext^q (C, I)`. -/
theorem exists_primitive_of_smul (hI : I.InjectiveLeft) (hs : ∀ c : C.X, s • c = 0 → c = 0) {q g : ℤ}
    (h0 : ExtZero (C.coker hS) I q) {Φ Ψ : C.X →ₗ[S] I.X} (hΦ : MapDegree C I Φ q g) (hΦd : ∀ c, I.d (Φ c) = 0)
    (hΨ : MapDegree C I Ψ (q - 1) (1 + g)) (he : ∀ c, s • Φ c = I.d (Ψ c)) :
    ∃ Ψ' : C.X →ₗ[S] I.X, MapDegree C I Ψ' (q - 1) g ∧ ∀ c, Φ c = I.d (Ψ' c) := by
  obtain ⟨Ψ₁', a1, a2⟩ := hI (q - 1) (C.shift (1 + g)) (C.shift g) (C.mulS hS)
    ((injective_iff_map_eq_zero _).2 hs) (fun l m hm => by
      have hm : m ∈ C.gr (l - (1 + g)) := hm
      have := C.smul_mem hS.mem hm
      rwa [show 1 + (l - (1 + g)) = l - g by ring] at this) Ψ (fun l m hm => by
      have := hΨ (l - (1 + g)) m hm
      rwa [sub_add_cancel] at this)
  let Ψ₁ : C.X →ₗ[S] I.X := Ψ₁'
  have a1 : MapDegree C I Ψ₁ (q - 1) g := fun l m hm => a1 (l + g) m (by
    change m ∈ C.gr (l + g - g); rwa [add_sub_cancel_right])
  let dS : I.X →ₗ[S] I.X := { toFun := I.d, map_add' := map_add I.d, map_smul' := I.d_left }
  let Θ : C.X →ₗ[S] I.X := Φ - dS ∘ₗ Ψ₁
  have hΘ : LinearMap.range (C.mulS hS) ≤ LinearMap.ker Θ := by
    rintro _ ⟨c, rfl⟩
    have h1 : Ψ₁ (s • c) = Ψ c := a2 c
    change Φ (s • c) - I.d (Ψ₁ (s • c)) = 0
    rw [map_smul, he, h1, sub_self]
  obtain ⟨ω, b1, b2⟩ := h0 g ((LinearMap.range (C.mulS hS)).liftQ Θ hΘ) (by
      rintro l _ ⟨c, hc, rfl⟩
      exact sub_mem (hΦ l c hc) (I.d_mem' (sub_add_cancel q 1) (a1 l c hc))) (by
      intro m
      obtain ⟨c, rfl⟩ := (LinearMap.range (C.mulS hS)).mkQ_surjective m
      change I.d (Φ c - I.d (Ψ₁ c)) = 0
      rw [map_sub, hΦd, I.d_d, sub_zero])
  refine ⟨Ψ₁ + ω ∘ₗ (LinearMap.range (C.mulS hS)).mkQ, fun l m hm => add_mem (a1 l m hm) (b1 l _ ⟨m, hm, rfl⟩), fun c => ?_⟩
  have h2 : Φ c - I.d (Ψ₁ c) = I.d (ω ((LinearMap.range (C.mulS hS)).mkQ c)) := b2 ((LinearMap.range (C.mulS hS)).mkQ c)
  rw [LinearMap.add_apply, map_add, LinearMap.comp_apply]
  exact sub_eq_iff_eq_add'.1 h2

variable (h : IsDehom hS hT I Y δ) [IsNoetherianRing S] [Module.Finite S C.X] (hI : I.InjectiveLeft) (hb : I.Bounded)
  (hst : Same I s t) (hd : I.DualLeft)

section Ext

variable {M : GrMod 𝒜} {π : C.X →ₗ[k] M.X} (hπ : Function.Surjective π) (hl : ∀ (u : S) c, π (u • c) = πS u • π c)
  (hk : ∀ c, π c = 0 → ∃ c', c = s • c' - c')
include h hI hb hst hd hπ hl hk

/-- `Ext^q (C, I) = 0` implies `Ext^q (M, Y) = 0`. -/
theorem extZero_pointOne {q : ℤ} (h0 : ExtZero C I q) : ExtZero M Y q := fun e φ hφ hφd => by
  obtain ⟨g, Φ, a1, a2, χ, a3, a4⟩ := h.exists_normal hI hb hst hd hπ hl hk (fun m => hφ () m (M.mem_unit m)) hφd
  obtain ⟨Ψ, b1, b2⟩ := h0 g Φ a1 a2
  obtain ⟨ω, c1, c2⟩ := h.kap_descend hπ hl hk b1 (2 * g)
  refine ⟨ω - χ, fun l m _ => sub_mem (c1 m) (a3 m), fun m => ?_⟩
  obtain ⟨c, rfl⟩ := hπ m
  rw [LinearMap.sub_apply, map_sub, c2, ← h.kap_d, ← b2, a4, add_sub_cancel_right]

/-- If `Ext^q (C / s C, I) = 0` and `Ext^q (M, Y) = 0`, then `Ext^q (C, I) = 0`. -/
theorem extZero_of_pointOne (hs : ∀ c : C.X, s • c = 0 → c = 0) {q : ℤ} (h0 : ExtZero (C.coker hS) I q)
    (h1 : ExtZero M Y q) : ExtZero C I q := fun g Φ hΦ hΦd => by
  obtain ⟨χ₀, a1, a2⟩ := h.kap_descend hπ hl hk hΦ (2 * g)
  obtain ⟨χ, b1, b2⟩ := h1 () χ₀ (fun _ m _ => a1 m) fun m => by
    obtain ⟨c, rfl⟩ := hπ m
    rw [a2, ← h.kap_d, hΦd, map_zero]
  obtain ⟨n, Ψ, c1, c2⟩ := h.exists_coboundary hI hb hst hd hl hΦ hΦd (χ := χ) (fun m => b1 () m (M.mem_unit m))
    fun c => by rw [← a2, b2]
  obtain ⟨b, e1, e2, ⟨ψ, e3, e4⟩, -, r, w, e5, e6⟩ := exists_divide' (n := 1) hS.graded.internal hT.graded hI hb hd
    hS.mem hS.central hT.mem hT.central hst
  -- a cocycle is a coboundary if its product with a power of `b` is one
  have key : ∀ (N : ℕ) (g : ℤ) (Φ : C.X →ₗ[S] I.X), MapDegree C I Φ q g → (∀ c, I.d (Φ c) = 0) →
      (∃ Ψ : C.X →ₗ[S] I.X, MapDegree C I Ψ (q - 1) (N + g) ∧ ∀ c, b ^ N • Φ c = I.d (Ψ c)) →
      ∃ Ψ : C.X →ₗ[S] I.X, MapDegree C I Ψ (q - 1) g ∧ ∀ c, Φ c = I.d (Ψ c) := by
    intro N
    induction N with
    | zero =>
      rintro g Φ - - ⟨Ψ, h1, h2⟩
      rw [Nat.cast_zero, zero_add] at h1
      exact ⟨Ψ, h1, fun c => by rw [← h2, pow_zero, one_smul]⟩
    | succ N ih =>
      rintro g Φ hΦ hΦd ⟨Ψ, h1, h2⟩
      obtain ⟨Ψ', k1, k2⟩ := ih (1 + g) (b • Φ) (fun l m hm => by
          rw [add_left_comm]; exact I.right_mem e1 (hΦ l m hm)) (fun c => by
          rw [LinearMap.smul_apply, I.d_right, hΦd, smul_zero]) ⟨Ψ, by
          rwa [show ((N + 1 : ℕ) : ℤ) + g = N + (1 + g) by push_cast; ring] at h1, fun c => by
          rw [LinearMap.smul_apply, smul_smul, ← pow_succ, h2]⟩
      let ψS : I.X →ₗ[S] I.X := { toFun := ψ, map_add' := map_add ψ, map_smul' := e3.left }
      refine exists_primitive_of_smul (hS := hS) hI hs h0 hΦ hΦd (Ψ := Ψ' + ψS ∘ₗ Φ) (fun l m hm => add_mem (k1 l m hm) ?_)
        fun c => ?_
      · have := e3.deg q (l + g) (Φ m) (hΦ l m hm)
        rwa [show l + g + ((1 : ℕ) : ℤ) = l + (1 + g) by push_cast; ring] at this
      · have := k2 c
        rw [LinearMap.smul_apply] at this
        change s • Φ c = I.d (Ψ' c + ψ (Φ c))
        rw [e4, hΦd, map_zero, add_zero, this, map_add]
  refine key ((r + 1) * n) g Φ hΦ hΦd ⟨w ^ n • Ψ, fun l m hm => ?_, fun c => ?_⟩
  · have hw := hT.graded.pow_mem e5 n
    have := I.right_mem hw (c1 l m hm)
    rwa [show (n : ℤ) * ((r * 1 : ℕ) : ℤ) + (l + (n + g)) = l + (((r + 1) * n : ℕ) + g) by push_cast; ring] at this
  · rw [LinearMap.smul_apply, I.d_right, ← c2, smul_smul, pow_mul, e6, (Commute.mul_pow (show Commute w t from (hT.central w).symm))]

end Ext

section Main

omit [Module.Finite S C.X] in
include h hI hb hst hd in
/-- **The Macaulay condition at `s = 1`, `t = 1`**, with the constant lowered by one. -/
theorem IsDehom.macaulay (hf : ∀ n, Module.Finite k (𝒮 n)) {c : ℤ}
    (hMac : ∀ M : GrMod 𝒮, Module.Finite S M.X → Nontrivial M.X →
      ∃ j : ℤ, IsLeast {q | ¬ ExtZero M I q} j ∧ GKdim k S M.X = (((c - j : ℤ) : ℝ) : EReal))
    (M : GrMod 𝒜) (hM : Module.Finite A M.X) (hM' : Nontrivial M.X) :
    ∃ j : ℤ, IsLeast {q | ¬ ExtZero M Y q} j ∧ GKdim k A M.X = (((c - 1 - j : ℤ) : ℝ) : EReal) := by
  obtain ⟨C, hC, π, hπ, hl, hk, h0, hneg⟩ := exists_graded_lift hS M.X
  have hCn : ∀ n < 0, C.gr n = ⊥ := fun n hn => hneg n (hS.nonneg n hn)
  have hs : ∀ c : C.X, s • c = 0 → c = 0 := fun c hc => eq_zero_of_proj C.internal fun g => by
    have h1 := C.proj_mulS hS (g + 1) c
    rw [hc, map_zero, add_sub_cancel_right] at h1
    have h2 := hl s (proj C.internal g c)
    rw [← h1, map_zero, hS.map_eq, one_smul] at h2
    exact h0 g _ (proj_mem _ _ _) h2.symm
  haveI : Nontrivial C.X := by
    by_contra hcon
    rw [not_nontrivial_iff_subsingleton] at hcon
    exact not_subsingleton M.X hπ.subsingleton
  obtain ⟨j, ⟨hj1, hj2⟩, hj3⟩ := hMac C hC inferInstance
  have r1 := GKdim_le_add_one hS hf hCn hs
  have r2 := rate_le_of_GKdim hS hf hCn hs hj3.le
  have r3 := GKdim_coker_le hS hf hCn hs
  have r4 := GKdim_pointOne hS hf hCn hπ hl h0
  have r5 : (rate fun n => Module.finrank k (C.gr n)) = (((c - 1 - j : ℤ) : ℝ) : EReal) := by
    refine le_antisymm (r2.trans (le_of_eq (by congr 1; push_cast; ring))) ?_
    rw [hj3] at r1
    generalize hx : (rate fun n => Module.finrank k (C.gr n)) = x at r1 r2
    lift x to ℝ using ⟨ne_top_of_le_ne_top (EReal.coe_ne_top _) r2, fun e => by
      have := rate_nonneg fun n => Module.finrank k (C.gr n)
      rw [hx, e] at this
      exact absurd this (not_le.2 EReal.bot_lt_zero)⟩
    rw [← EReal.coe_one, ← EReal.coe_add, EReal.coe_le_coe_iff] at r1
    rw [EReal.coe_le_coe_iff]
    push_cast at r1 ⊢
    linarith
  refine ⟨j, ⟨fun hz => hj1 ?_, fun q hq => ?_⟩, r4.trans r5⟩
  · refine extZero_of_pointOne h hI hb hst hd hπ hl hk hs ?_ hz
    by_contra hcon
    have hn : Nontrivial (C.coker hS).X := by
      by_contra hsub
      rw [not_nontrivial_iff_subsingleton] at hsub
      exact hcon fun g φ _ _ => ⟨0, fun _ _ _ => zero_mem _, fun m => by
        rw [Subsingleton.elim m 0, map_zero, map_zero, map_zero]⟩
    obtain ⟨j', ⟨-, hj2'⟩, hj3'⟩ := hMac (C.coker hS) inferInstance hn
    have h1 : j' ≤ j := hj2' hcon
    rw [hj3', r5] at r3
    have h2 : c - j' ≤ c - 1 - j := by exact_mod_cast EReal.coe_le_coe_iff.1 r3
    omega
  · exact hj2 fun hz => hq (extZero_pointOne h hI hb hst hd hπ hl hk hz)

end Main

/-- The vanishing of `Ext` and a shift. -/
theorem ExtZero.shift_iff {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T]
    [AddCommGroup G] [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} (M : GrMod 𝒮) (I : BiCpx 𝒮 𝒯)
    (n q : ℤ) : ExtZero M (I.shift n) q ↔ ExtZero M I (q + n) := by
  have hq : q + n - 1 = q - 1 + n := by ring
  constructor
  · intro h g φ h1 h2
    obtain ⟨ψ, h3, h4⟩ := h g φ h1 fun m => (BiCpx.shift_d_eq_zero (X := I) n _).2 (h2 m)
    let ψ' : M.X →ₗ[S] I.X := ψ
    refine ⟨eps (R := R) n • ψ', fun l m hm => ?_, fun m => ?_⟩
    · rw [hq]; exact Submodule.smul_mem _ _ (h3 l m hm)
    · rw [LinearMap.smul_apply, map_smul]; exact h4 m
  · intro h g φ h1 h2
    obtain ⟨ψ, h3, h4⟩ := h g φ h1 fun m => (BiCpx.shift_d_eq_zero (X := I) n _).1 (h2 m)
    let ψ' : M.X →ₗ[S] I.X := eps (R := R) n • ψ
    refine ⟨ψ', fun l m hm => ?_, fun m => ?_⟩
    · have := h3 l m hm
      rw [hq] at this
      exact Submodule.smul_mem _ _ this
    · change φ m = eps (R := R) n • I.d (eps (R := R) n • ψ m)
      rw [map_smul, smul_smul, eps_mul_self, one_smul]; exact h4 m

omit [IsNoetherianRing S] in
theorem BiCpx.IsMacaulayLeft.shift {G : Type v} [AddCommGroup G] [DecidableEq G] {𝒮 : G → Submodule k S}
    {𝒯 : G → Submodule k T} {X : BiCpx 𝒮 𝒯} (h : X.IsMacaulayLeft) (n : ℤ) : (X.shift n).IsMacaulayLeft := by
  obtain ⟨I, hI, c, hc⟩ := h
  refine ⟨I.shift n, hI.shift n, c - n, fun M hM hM' => ?_⟩
  obtain ⟨j, ⟨h1, h2⟩, h3⟩ := hc M hM hM'
  refine ⟨j - n, ⟨fun hz => h1 ?_, fun q hq => ?_⟩, by rw [h3]; congr 2; ring⟩
  · have := (ExtZero.shift_iff M I n (j - n)).1 hz
    rwa [sub_add_cancel] at this
  · have := h2 fun hz => hq ((ExtZero.shift_iff M I n q).2 hz)
    omega

/-- **A Macaulay dualizing complex on whose cohomology `s` and `t` act in the same way is Macaulay at `s = 1`, `t = 1`.** -/
theorem BiCpx.IsMacaulayLeft.dehom [IsNoetherianRing T] {X : BiCpx 𝒮 𝒯} (hf : ∀ n, Module.Finite k (𝒮 n))
    (hA : ∀ a, a ∈ 𝒜 ()) (hB : ∀ b, b ∈ ℬ ()) (hM : X.IsMacaulayLeft) (hX : X.IsDualizing) (hst : Same X s t) :
    (DGBimodule.dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).IsMacaulayLeft := by
  obtain ⟨-, -, J, hJ, hl, -⟩ := hX
  obtain ⟨I, hI, c, hc⟩ := hM
  have dl := hl.of_qiso hS hJ.left hJ.bounded hI.left hI.bounded (hJ.qiso.symm.trans hI.qiso)
  have hsI : Same I s t := (Same.iff hI.qiso s t).1 hst
  have hI' := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT I
  exact ⟨_, ⟨QIso.dehom hS hT hI.qiso, hI'.bounded hI.bounded, hI'.injectiveLeft hA hI.left,
    hI'.swap.injectiveLeft hB hI.right⟩, c - 1, hI'.macaulay hI.left hI.bounded hsI dl hf hc⟩

/-- The same for the other action. -/
theorem BiCpx.IsMacaulayLeft.dehom_swap [IsNoetherianRing T] {X : BiCpx 𝒮 𝒯} (hf : ∀ n, Module.Finite k (𝒯 n))
    (hA : ∀ a, a ∈ 𝒜 ()) (hB : ∀ b, b ∈ ℬ ()) (hM : X.swap.IsMacaulayLeft) (hX : X.IsDualizing) (hst : Same X s t) :
    (DGBimodule.dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).swap.IsMacaulayLeft := by
  obtain ⟨-, -, J, hJ, -, hr⟩ := hX
  obtain ⟨I', hI, c, hc⟩ := hM
  let I : BiCpx 𝒮 𝒯 := I'.swap
  have hXI : BiCpx.QIso X I := hI.qiso.swap
  have dr : I'.DualLeft := BiCpx.DualLeft.of_qiso (I := J.swap) (J := I') hT hJ.right hJ.bounded hI.left hI.bounded
    (hJ.qiso.swap.symm.trans hI.qiso) hr
  have hsI : Same I s t := (Same.iff hXI s t).1 hst
  have hI' := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT I
  have hbI : I.Bounded := hI.bounded
  exact ⟨(DGBimodule.dehom (𝒜 := 𝒜) (ℬ := ℬ) I hS hT).swap, ⟨(QIso.dehom hS hT hXI).swap, hI'.bounded hbI,
    hI'.swap.injectiveLeft hB hI.left, hI'.injectiveLeft hA hI.right⟩, c - 1,
    hI'.swap.macaulay hI.left hI.bounded hsI.swap dr hf hc⟩

end MathlibExt.DGBimodule

namespace MathlibExt.RigidDual.RingFiltration

open DGBimodule

universe u

variable {k A : Type u} [Field k] [Ring A] [Algebra k A] {Φ : RingFiltration k A}

theorem reesGr_finite (hf : ∀ n, Module.Finite k (Φ.F n)) (n : ℤ) : Module.Finite k (Φ.reesGr n) := by
  obtain hn | hn := lt_or_ge n 0
  · rw [reesGr_neg hn]; infer_instance
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hn
    haveI := hf n
    let f : Φ.reesGr n →ₗ[k] Φ.F n :=
      { toFun := fun x => ⟨Φ.cf x.1 n, Φ.cf_mem x.1 n⟩
        map_add' := fun x y => Subtype.ext (Φ.cf_add _ _ n), map_smul' := fun r x => Subtype.ext (Φ.cf_smul r _ n) }
    refine Module.Finite.of_injective f ((injective_iff_map_eq_zero f).2 fun x hx => Subtype.ext (ext_cf fun m => ?_))
    rw [ZeroMemClass.coe_zero, cf_zero]
    by_cases hm : (m : ℤ) = n
    · obtain rfl : m = n := by exact_mod_cast hm
      exact congrArg Subtype.val hx
    · exact x.2 m hm

/-- **The Macaulay condition for `(X at t = 1)[-1]`**, on each side. -/
theorem specialize_isMacaulay [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] (hΦ : ∀ a : A, ∃ n, a ∈ Φ.F n)
    (hf : ∀ n, Module.Finite k (Φ.F n)) {X : Bi Φ.reesGr} (hX : IsRigidDualizing rees_graded X) :
    (X.IsMacaulayLeft → (specialize hΦ X).IsMacaulayLeft) ∧
      (X.swap.IsMacaulayLeft → (specialize hΦ X).swap.IsMacaulayLeft) := by
  have hf' := reesGr_finite hf
  have hfo : ∀ n, Module.Finite k (opGr Φ.reesGr n) := fun n => by
    haveI := hf' n
    have : opGr Φ.reesGr n = (Φ.reesGr n).map (opLinearEquiv k (M := Φ.Rees)).toLinearMap := by
      ext x; exact ⟨fun hx => ⟨unop x, hx, rfl⟩, by rintro ⟨y, hy, rfl⟩; exact hy⟩
    rw [this]; infer_instance
  exact ⟨fun h => (h.dehom hf' (fun _ => Submodule.mem_top) (fun _ => Submodule.mem_top) hX.1 (same_T hX)).shift (-1),
    fun h => (BiCpx.IsMacaulayLeft.dehom_swap hfo (fun _ => Submodule.mem_top) (fun _ => Submodule.mem_top) h hX.1
      (same_T hX)).shift (-1)⟩

end MathlibExt.RigidDual.RingFiltration
