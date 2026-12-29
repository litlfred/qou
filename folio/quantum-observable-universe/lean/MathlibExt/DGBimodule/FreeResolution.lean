import MathlibExt.DGBimodule.FreeStep
import MathlibExt.DGBimodule.Homogeneous
import MathlibExt.DGBimodule.Rigid

/-!
# A noetherian connected graded algebra has a resolution by finite free bimodules

`exists_freeResolution`: let `L` be a left noetherian algebra over `R`, graded in nonnegative degrees, with parts projective
over `R` and part of degree zero equal to `R`. Then `L` has a resolution by graded free bimodules that has a finite basis in
every cohomological degree. The enveloping algebra of `L` need not be noetherian.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T]
  {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T}

/-- A finite free module with a graded submodule that is a direct summand over `T`. -/
structure Stage (𝒮 : ℤ → Submodule R S) (𝒯 : ℤ → Submodule R T) where
  /-- the rank -/
  n : ℕ
  /-- the degrees of the basis -/
  γ : Fin n → ℤ
  /-- the submodule -/
  K : Submodule R (FrI R S T (Fin n))
  summand : IsSummand 𝒮 𝒯 γ K

/-- Generators of the submodule of a stage. -/
structure Stage.Next (s : Stage 𝒮 𝒯) where
  /-- the number of generators -/
  m : ℕ
  /-- their degrees -/
  δ : Fin m → ℤ
  /-- the generators -/
  f : Fin m → FrI R S T (Fin s.n)
  mem : ∀ i, f i ∈ s.K ∧ f i ∈ inGr 𝒮 𝒯 s.γ (δ i)
  gen : ∀ x ∈ s.K, ∃ y : FrI R S T (Fin m), ext f y = x

/-- The relations between the generators. -/
def Stage.Next.stage {s : Stage 𝒮 𝒯} (t : s.Next) (hproj : ∀ n, Module.Projective R (𝒮 n)) (hS : IsGradedAlg 𝒮)
    (hT : IsGradedAlg 𝒯) : Stage 𝒮 𝒯 := ⟨t.m, t.δ, _, s.summand.ker hproj hS hT t.mem t.gen⟩

/-- A sequence of finite free modules `P j`, with submodules `K j`, and generators `f j` of `K j` indexed by the basis of
`P (j + 1)`, such that `K (j + 1)` is the module of relations between them. -/
structure Tower (𝒮 : ℤ → Submodule R S) (𝒯 : ℤ → Submodule R T) where
  /-- the ranks -/
  n : ℕ → ℕ
  /-- the degrees of the bases -/
  γ : ∀ j, Fin (n j) → ℤ
  /-- the submodules -/
  K : ∀ j, Submodule R (FrI R S T (Fin (n j)))
  /-- the generators -/
  f : ∀ j, Fin (n (j + 1)) → FrI R S T (Fin (n j))
  mem : ∀ j i, f j i ∈ K j ∧ f j i ∈ inGr 𝒮 𝒯 (γ j) (γ (j + 1) i)
  gen : ∀ j, ∀ x ∈ K j, ∃ y : FrI R S T (Fin (n (j + 1))), ext (f j) y = x
  ker : ∀ j x, x ∈ K (j + 1) ↔ ext (f j) x = 0

theorem Stage.exists_tower [IsNoetherianRing S] (hproj : ∀ n, Module.Projective R (𝒮 n)) (hS : IsGradedAlg 𝒮)
    (hS0 : ∀ n < 0, 𝒮 n = ⊥) (hT : IsConn 𝒯) (s : Stage 𝒮 𝒯) :
    ∃ t : Tower 𝒮 𝒯, ∃ h : t.n 0 = s.n, (∀ i, t.γ 0 i = s.γ (Fin.cast h i)) ∧
      ∀ x, x ∈ t.K 0 ↔ Finsupp.lmapDomain _ R (Fin.cast h) x ∈ s.K := by
  have h : ∀ s : Stage 𝒮 𝒯, Nonempty s.Next := fun s => by
    obtain ⟨m, δ, f, h1, h2⟩ := s.summand.exists_generators hS hS0 hT
    exact ⟨⟨m, δ, f, h1, h2⟩⟩
  let nx : ∀ s : Stage 𝒮 𝒯, s.Next := fun s => (h s).some
  let q : ℕ → Stage 𝒮 𝒯 := fun j => Nat.rec s (fun _ s => (nx s).stage hproj hS hT.graded) j
  refine ⟨⟨fun j => (q j).n, fun j => (q j).γ, fun j => (q j).K, fun j => (nx (q j)).f, fun j => (nx (q j)).mem,
    fun j => (nx (q j)).gen, fun j x => Iff.rfl⟩, rfl, fun i => rfl, fun x => ?_⟩
  change x ∈ s.K ↔ Finsupp.mapDomain id x ∈ s.K
  rw [Finsupp.mapDomain_id]

namespace Tower

variable (t : Tower 𝒮 𝒯)

/-- The basis of the sum of all terms. -/
abbrev Idx : Type := Σ j : ℕ, Fin (t.n j)

/-- The cohomological degree of a basis element. -/
def cdeg (i : t.Idx) : ℤ := -(i.1 : ℤ)
/-- The internal degree of a basis element. -/
def ideg (i : t.Idx) : ℤ := t.γ i.1 i.2

/-- The basis elements of the term `j`. -/
def inc (j : ℕ) (i : Fin (t.n j)) : t.Idx := ⟨j, i⟩

theorem inc_injective (j : ℕ) : Function.Injective (t.inc j) := fun _ _ h => eq_of_heq (Sigma.mk.inj h).2

/-- The inclusion of the term `j`. -/
def emb (j : ℕ) : FrI R S T (Fin (t.n j)) →ₗ[R] FrI R S T t.Idx := Finsupp.lmapDomain _ R (t.inc j)

theorem emb_same (j : ℕ) (x : FrI R S T (Fin (t.n j))) (i : Fin (t.n j)) : t.emb j x ⟨j, i⟩ = x i :=
  Finsupp.mapDomain_apply_of_injective (t.inc_injective j) x i

theorem emb_injective (j : ℕ) : Function.Injective (t.emb j) := Finsupp.mapDomain_injective (t.inc_injective j)

theorem emb_bas (j : ℕ) (i : Fin (t.n j)) : t.emb j (bas R S T i) = bas R S T ⟨j, i⟩ := Finsupp.mapDomain_single

theorem emb_left (j : ℕ) (a : S) (x : FrI R S T (Fin (t.n j))) : t.emb j (a • x) = a • t.emb j x :=
  Finsupp.mapDomain_smul a x
theorem emb_right (j : ℕ) (a : T) (x : FrI R S T (Fin (t.n j))) : t.emb j (a • x) = a • t.emb j x :=
  Finsupp.mapDomain_smul a x

theorem emb_ne {j k : ℕ} (h : k ≠ j) (x : FrI R S T (Fin (t.n j))) (i : Fin (t.n k)) : t.emb j x ⟨k, i⟩ = 0 :=
  Finsupp.mapDomain_notin_range x _ (by rintro ⟨i', hi⟩; exact h (congrArg (fun z : t.Idx => z.1) hi).symm)

theorem emb_mem {j : ℕ} {g : ℤ} {x : FrI R S T (Fin (t.n j))} (hx : x ∈ inGr 𝒮 𝒯 (t.γ j) g) :
    t.emb j x ∈ freeGr 𝒮 𝒯 t.cdeg t.ideg (-(j : ℤ), g) := by
  rintro ⟨k, i⟩
  rw [cellGr]
  by_cases h : k = j
  · subst h; rw [if_pos (by rfl), emb_same]; exact (mem_inGr _).1 hx i
  · rw [emb_ne t h]; exact zero_mem _

/-- An element of cohomological degree `-j` comes from the term `j`. -/
theorem exists_emb {j : ℕ} {g : ℤ} {x : FrI R S T t.Idx} (hx : x ∈ freeGr 𝒮 𝒯 t.cdeg t.ideg (-(j : ℤ), g)) :
    ∃ y ∈ inGr 𝒮 𝒯 (t.γ j) g, t.emb j y = x := by
  refine ⟨Finsupp.comapDomain (t.inc j) x (t.inc_injective j).injOn, (mem_inGr _).2 fun i => ?_, Finsupp.ext ?_⟩
  · have := hx ⟨j, i⟩
    rwa [cellGr, if_pos (by rfl)] at this
  · rintro ⟨k, i⟩
    by_cases h : k = j
    · subst h; rw [emb_same]; rfl
    · rw [emb_ne t h]
      have := hx ⟨k, i⟩
      rw [cellGr, if_neg (by simp only [cdeg]; omega), Submodule.mem_bot] at this
      exact this.symm

/-- The differential on the basis. -/
def w : t.Idx → FrI R S T t.Idx
  | ⟨0, _⟩ => 0
  | ⟨j + 1, i⟩ => t.emb j (t.f j i)

theorem ext_w (j : ℕ) (x : FrI R S T (Fin (t.n (j + 1)))) : ext t.w (t.emb (j + 1) x) = t.emb j (ext (t.f j) x) :=
  LinearMap.congr_fun (frI_ext (f := ext t.w ∘ₗ t.emb (j + 1)) (g := t.emb j ∘ₗ ext (t.f j)) fun i a b => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, emb_left, emb_right, emb_bas, ext_left, ext_right, ext_bas, ext_left,
      ext_right, ext_bas, emb_left, emb_right]; rfl) x

theorem ext_w_zero (x : FrI R S T (Fin (t.n 0))) : ext t.w (t.emb 0 x) = 0 :=
  LinearMap.congr_fun (frI_ext (f := ext t.w ∘ₗ t.emb 0) (g := 0) fun i a b => by
    rw [LinearMap.comp_apply, emb_left, emb_right, emb_bas, ext_left, ext_right, ext_bas]
    exact (congrArg (a • ·) (smul_zero b)).trans (smul_zero a)) x

theorem w_mem (i : t.Idx) : t.w i ∈ freeGr 𝒮 𝒯 t.cdeg t.ideg (t.cdeg i + 1, t.ideg i) := by
  obtain ⟨_ | j, i⟩ := i
  · exact zero_mem _
  · have := t.emb_mem (t.mem j i).2
    rwa [show -(j : ℤ) = t.cdeg ⟨j + 1, i⟩ + 1 by simp [cdeg]] at this

theorem w_w (i : t.Idx) : ext t.w (t.w i) = 0 := by
  obtain ⟨_ | _ | j, i⟩ := i
  · exact map_zero _
  · exact t.ext_w_zero _
  · refine (t.ext_w j _).trans ?_
    rw [(t.ker j _).1 (t.mem (j + 1) i).1, map_zero]

theorem finite_cdeg (p : ℤ) : {i | t.cdeg i = p}.Finite := by
  refine Set.Finite.subset (Set.finite_range (fun i : Fin (t.n p.natAbs) => (⟨p.natAbs, i⟩ : t.Idx))) ?_
  rintro ⟨j, i⟩ hi
  simp only [cdeg, Set.mem_setOf_eq] at hi
  obtain rfl : j = p.natAbs := by omega
  exact ⟨i, rfl⟩

/-- The complex of the tower. -/
def cpx (hS : IsGradedAlg 𝒮) (hT : IsGradedAlg 𝒯) : BiCpx 𝒮 𝒯 :=
  freeCpx t.cdeg t.ideg hS.internal hT.internal hS.mul_mem hT.mul_mem t.w t.w_mem t.w_w

/-- In negative degrees the complex is exact. -/
theorem exact (j : ℕ) {y : FrI R S T (Fin (t.n (j + 1)))} (hy : ext t.w (t.emb (j + 1) y) = 0) :
    ∃ z : FrI R S T t.Idx, t.emb (j + 1) y = ext t.w z := by
  rw [ext_w] at hy
  obtain ⟨z, hz⟩ := t.gen (j + 1) y ((t.ker j y).2 (t.emb_injective j (hy.trans (map_zero _).symm)))
  exact ⟨t.emb (j + 2) z, by rw [ext_w, hz]⟩

end Tower

/-- A complex with free underlying module, with basis elements in nonpositive degrees, has projective terms. -/
theorem freeCpx_projective {L : Type u} [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L} (h : IsGradedAlg 𝓛) {I : Type}
    (c γ : I → ℤ) (w : I → FrI R L Lᵐᵒᵖ I) (hw : ∀ i, w i ∈ freeGr 𝓛 (opGr 𝓛) c γ (c i + 1, γ i))
    (hww : ∀ i, ext w (w i) = 0) (hm) :
    IsProjective (freeCpx c γ h.internal (opGr_internal h.internal) h.mul_mem hm w hw hww) := by
  intro M N π hs hl hr hg φ hφl hφr hφg
  have h1 : ∀ i, bas R L Lᵐᵒᵖ i ∈ freeGr 𝓛 (opGr 𝓛) c γ (c i, γ i) := fun i =>
    bas_mem (𝒯 := opGr 𝓛) c γ h.one_mem (show (1 : Lᵐᵒᵖ) ∈ opGr 𝓛 0 from h.one_mem) i
  have h2 : ∀ i, ∃ m ∈ M.gr (c i, γ i), π m = φ (bas R L Lᵐᵒᵖ i) := fun i => by
    obtain ⟨m, hm⟩ := hs (φ (bas R L Lᵐᵒᵖ i))
    exact ⟨proj M.internal (c i, γ i) m, proj_mem _ _ _, by
      rw [proj_comm M.internal N.internal π hg, hm, proj_same _ (hφg _ _ (h1 i))]⟩
  choose m hm1 hm2 using h2
  refine ⟨ext m, ext_left m, ext_right m, fun j x hx => ?_, fun x => ?_⟩
  · have := ext_mem (N := M.gr) c γ M.left_mem M.right_mem (m := m) (k := 0) (l := 0)
      (fun i => by rw [add_zero, add_zero]; exact hm1 i) (p := j.1) (g := j.2) hx
    rwa [add_zero, add_zero] at this
  · refine LinearMap.congr_fun (frI_ext (f := π ∘ₗ ext m) (g := φ) fun i a b => ?_) x
    rw [LinearMap.comp_apply, ext_left, ext_right, ext_bas, hl, hr, hm2]
    exact ((hφl a _).trans (congrArg (a • ·) (hφr b _))).symm

section Regular

variable {L : Type u} [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- The multiplication `L ⊗ L → L`. -/
def mulMap (R L : Type u) [CommRing R] [Ring L] [Algebra R L] : FrI R L Lᵐᵒᵖ (Fin 1) →ₗ[R] L := ext fun _ => (1 : L)

theorem mulMap_bas (a : L) (b : Lᵐᵒᵖ) (i : Fin 1) : mulMap R L (a • b • bas R L Lᵐᵒᵖ i) = a * unop b := by
  rw [mulMap, ext_left, ext_right, ext_bas, MulOpposite.smul_eq_mul_unop, one_mul, smul_eq_mul]

theorem mulMap_mem (h : IsGradedAlg 𝓛) {g : ℤ} {x : FrI R L Lᵐᵒᵖ (Fin 1)} (hx : x ∈ inGr 𝓛 (opGr 𝓛) (fun _ => 0) g) :
    mulMap R L x ∈ 𝓛 g :=
  inGr_induction (f := mulMap R L) _ (fun i p q hpq a ha b hb => by
    rw [mulMap_bas, ← show p + q = g by simpa using hpq]; exact h.mul_mem ha hb) hx

/-- The kernel of the multiplication is a direct summand over `L` acting on the right. -/
theorem isSummand_ker_mulMap (h : IsGradedAlg 𝓛) (h' : IsGradedAlg (opGr 𝓛)) :
    IsSummand 𝓛 (opGr 𝓛) (fun _ : Fin 1 => 0) (LinearMap.ker (mulMap R L)) where
  left a x hx := by rw [LinearMap.mem_ker] at hx ⊢; rw [mulMap, ext_left]; exact (congrArg (a • ·) hx).trans (smul_zero a)
  right a x hx := by rw [LinearMap.mem_ker] at hx ⊢; rw [mulMap, ext_right]; exact (congrArg (a • ·) hx).trans (smul_zero a)
  retr := by
    let σ : L →ₗ[R] FrI R L Lᵐᵒᵖ (Fin 1) :=
      ((LinearMap.toSpanSingleton Lᵐᵒᵖ _ (bas R L Lᵐᵒᵖ (0 : Fin 1))).restrictScalars R) ∘ₗ (opLinearEquiv R).toLinearMap
    have hσ : ∀ a : L, σ a = op a • bas R L Lᵐᵒᵖ (0 : Fin 1) := fun a => rfl
    have h1 : ∀ x, mulMap R L (σ x) = x := fun x => by
      have := mulMap_bas (R := R) (1 : L) (op x) 0
      rwa [one_smul, one_mul, unop_op, ← hσ] at this
    refine ⟨LinearMap.id - σ ∘ₗ mulMap R L, fun b x => ?_, fun g x hx => sub_mem hx ?_, fun x => ?_, fun x hx => ?_⟩
    · change b • x - σ (mulMap R L (b • x)) = b • (x - σ (mulMap R L x))
      rw [smul_sub, hσ, hσ, smul_smul, mulMap, ext_right]
      rfl
    · change op (mulMap R L x) • bas R L Lᵐᵒᵖ (0 : Fin 1) ∈ _
      have := freeGr_right (𝒯 := opGr 𝓛) (fun _ : Fin 1 => (0 : ℤ)) (fun _ => (0 : ℤ)) h'.mul_mem (a := op (mulMap R L x))
        (mulMap_mem h hx) (bas_mem (𝒯 := opGr 𝓛) (fun _ : Fin 1 => (0 : ℤ)) (fun _ => (0 : ℤ)) h.one_mem h'.one_mem 0)
      rwa [add_zero] at this
    · change mulMap R L (x - σ (mulMap R L x)) = 0
      rw [map_sub, h1, sub_self]
    · change x - σ (mulMap R L x) = x
      rw [show mulMap R L x = 0 from hx, map_zero, sub_zero]

/-- **A finite free bimodule resolution.** -/
theorem exists_freeResolution [IsNoetherianRing L] (h : IsConn 𝓛) (h' : IsConn (opGr 𝓛))
    (hproj : ∀ n, Module.Projective R (𝓛 n)) :
    ∃ (I : Type) (c γ : I → ℤ) (w : I → FrI R L Lᵐᵒᵖ I) (hw : ∀ i, w i ∈ freeGr 𝓛 (opGr 𝓛) c γ (c i + 1, γ i))
      (hww : ∀ i, ext w (w i) = 0), (∀ p, {i | c i = p}.Finite) ∧
      IsBimoduleResolution h.graded
        (freeCpx c γ h.graded.internal h'.graded.internal h.graded.mul_mem h'.graded.mul_mem w hw hww) := by
  obtain ⟨t, h0, h1, h2⟩ := Stage.exists_tower hproj h.graded h.nonneg h' ⟨1, fun _ => 0, _, isSummand_ker_mulMap h.graded h'.graded⟩
  refine ⟨t.Idx, t.cdeg, t.ideg, t.w, t.w_mem, t.w_w, t.finite_cdeg, ?_, fun p g hp => ?_, freeCpx_projective h.graded _ _ _ _ _ _⟩
  · let v : t.Idx → L := fun i => if i.1 = 0 then 1 else 0
    let φ : FrI R L Lᵐᵒᵖ t.Idx →ₗ[R] L := ext v
    have v0 : ∀ x, φ (t.emb 0 x) = mulMap R L (Finsupp.lmapDomain _ R (Fin.cast h0) x) := fun x =>
      LinearMap.congr_fun (frI_ext (f := φ ∘ₗ t.emb 0) (g := mulMap R L ∘ₗ Finsupp.lmapDomain _ R (Fin.cast h0)) fun i a b => by
        have e : Finsupp.lmapDomain _ R (Fin.cast h0) (a • b • bas R L Lᵐᵒᵖ i) = a • b • bas R L Lᵐᵒᵖ (Fin.cast h0 i) := by
          rw [← single_fr, ← single_fr]; exact Finsupp.mapDomain_single
        rw [LinearMap.comp_apply, LinearMap.comp_apply, e, mulMap_bas, Tower.emb_left, Tower.emb_right, Tower.emb_bas]
        change ext v _ = _
        rw [ext_left, ext_right, ext_bas, MulOpposite.smul_eq_mul_unop, show v ⟨0, i⟩ = 1 from if_pos rfl, one_mul, smul_eq_mul]) x
    have v1 : ∀ j x, φ (t.emb (j + 1) x) = 0 := fun j x =>
      LinearMap.congr_fun (frI_ext (f := φ ∘ₗ t.emb (j + 1)) (g := 0) fun i a b => by
        rw [LinearMap.comp_apply, Tower.emb_left, Tower.emb_right, Tower.emb_bas]
        change ext v _ = _
        rw [ext_left, ext_right, ext_bas, show v ⟨j + 1, i⟩ = 0 from if_neg (Nat.succ_ne_zero j), smul_zero, smul_zero]; rfl) x
    have v2 : ∀ x, x ∈ t.K 0 ↔ φ (t.emb 0 x) = 0 := fun x => by rw [h2, v0]; rfl
    refine ⟨{ f := φ, left := ext_left v, right := ext_right v, mem := fun {i} x hx => ?_, comm := fun x => ?_ },
      BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i y hy _ => ?_) fun i x hx hd h3 => ?_⟩
    · have h5 := ext_mem (N := inZero 𝓛) (𝒯 := opGr 𝓛) t.cdeg t.ideg (reg h.graded).left_mem (reg h.graded).right_mem (m := v)
        (k := 0) (l := 0) (fun i => by
          rw [add_zero, add_zero]
          obtain ⟨_ | j, i⟩ := i
          · rw [show v ⟨0, i⟩ = 1 from if_pos rfl, show t.cdeg ⟨0, i⟩ = 0 from rfl, inZero_zero,
              show t.ideg ⟨0, i⟩ = 0 from h1 i]
            exact h.graded.one_mem
          · rw [show v ⟨j + 1, i⟩ = 0 from if_neg (Nat.succ_ne_zero j)]; exact zero_mem _) (p := i.1) (g := i.2) hx
      rwa [add_zero, add_zero] at h5
    · refine LinearMap.congr_fun (frI_ext (f := φ ∘ₗ ext t.w) (g := 0) fun i a b => ?_) x
      change φ (ext t.w _) = 0
      have h5 : φ (t.w i) = 0 := by
        obtain ⟨_ | _ | j, i⟩ := i
        · exact map_zero _
        · exact (v2 _).1 (t.mem 0 i).1
        · exact v1 j _
      rw [ext_left, ext_right, ext_bas]
      change ext v (a • b • t.w i) = 0
      rw [ext_left, ext_right]
      exact (congrArg (fun z => a • b • z) h5).trans ((congrArg (a • ·) (smul_zero b)).trans (smul_zero a))
    · let e : FrI R L Lᵐᵒᵖ t.Idx := bas R L Lᵐᵒᵖ ⟨0, Fin.cast h0.symm 0⟩
      refine ⟨((show L from y) • e : FrI R L Lᵐᵒᵖ t.Idx), ?_, 0, ?_⟩
      · change ext t.w _ = 0
        rw [ext_left, ext_bas]; exact smul_zero _
      · rw [map_zero, add_zero]
        change y = ext v _
        rw [ext_left, ext_bas]; exact (mul_one (show L from y)).symm
    · have h4 : φ x = 0 := by obtain ⟨z, hz⟩ := h3; exact hz
      obtain ⟨p, g⟩ := i
      rcases lt_or_ge 0 p with hp | hp
      · refine ⟨0, Finsupp.ext fun i => ?_⟩
        have := hx i
        rw [cellGr, if_neg (by simp only [Tower.cdeg]; omega), Submodule.mem_bot] at this
        rw [map_zero]; exact this
      · obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.2 hp)
        obtain rfl : p = -(j : ℤ) := by omega
        obtain ⟨y, -, rfl⟩ := t.exists_emb hx
        cases j with
        | zero =>
          obtain ⟨z, hz⟩ := t.gen 0 y ((v2 y).2 h4)
          exact ⟨t.emb 1 z, by rw [← hz]; exact (t.ext_w 0 z).symm⟩
        | succ j => exact t.exact j hd
  · refine (Submodule.eq_bot_iff _).2 fun (x : FrI R L Lᵐᵒᵖ t.Idx) hx => Finsupp.ext fun i => ?_
    have := hx i
    rwa [cellGr, if_neg (by simp only [Tower.cdeg]; omega), Submodule.mem_bot] at this

end Regular

end MathlibExt.DGBimodule
