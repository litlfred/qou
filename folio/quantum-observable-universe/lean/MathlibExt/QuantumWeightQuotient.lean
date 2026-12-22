import MathlibExt.QuantumWeightIntertwiner

/-!
# Quotients of weight modules, and sums of completely reducible modules

* `push`: a surjective linear map `M → N` that carries the operators of a weight module `M` to
  operators on `N` makes `N` a weight module; `quot` is the quotient by a stable submodule.
* `Intertwines.reducible_of_surjective`, `Reducible.prod`, `reducible_of_two`: images, direct sums
  and sums of completely reducible modules are completely reducible.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

namespace QuantumWeight

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {A : Type*} [CommRing A] {q : Aˣ} {M N Q : Type*} [AddCommGroup M] [Module A M]
  [AddCommGroup N] [Module A N] [AddCommGroup Q] [Module A Q]

lemma serre_push {q' : Aˣ} {x y : Module.End A M} {x' y' : Module.End A N} {f : M →ₗ[A] N}
    (hx : ∀ m, f (x m) = x' (f m)) (hy : ∀ m, f (y m) = y' (f m)) (n : ℕ) (m : M) :
    f (serre q' n x y m) = serre q' n x' y' (f m) := by
  have hp : ∀ (k : ℕ) (m : M), f ((x ^ k) m) = (x' ^ k) (f m) := by
    intro k
    induction k with
    | zero => intro m; rfl
    | succ k ih =>
      intro m
      rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, hx]
  simp only [serre, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul,
    Module.End.mul_apply, hp, hy]

/-- The weight module structure on the image of a surjective linear map. -/
def push (ρ : QWt q a d (Module.End A M)) (f : M →ₗ[A] N) (hf : Function.Surjective f)
    (E' F' : I → Module.End A N) (P' : (I → ℤ) → Module.End A N)
    (hE : ∀ i m, f (ρ.E i m) = E' i (f m)) (hF : ∀ i m, f (ρ.F i m) = F' i (f m))
    (hP : ∀ μ m, f (ρ.P μ m) = P' μ (f m)) : QWt q a d (Module.End A N) where
  E := E'
  F := F'
  S := ρ.S
  P := P'
  P_mul μ ν := LinearMap.ext fun y => by
    obtain ⟨m, rfl⟩ := hf y
    have h := congrArg f (LinearMap.congr_fun (ρ.P_mul μ ν) m)
    rw [Module.End.mul_apply, hP, hP] at h
    rw [Module.End.mul_apply, h]
    split_ifs
    · rw [hP]
    · exact map_zero f
  P_sum := LinearMap.ext fun y => by
    obtain ⟨m, rfl⟩ := hf y
    have h := congrArg f (LinearMap.congr_fun ρ.P_sum m)
    rw [LinearMap.sum_apply, map_sum] at h
    rw [LinearMap.sum_apply, Finset.sum_congr rfl fun μ _ => (hP μ m).symm]
    exact h
  E_P i μ := LinearMap.ext fun y => by
    obtain ⟨m, rfl⟩ := hf y
    have h := congrArg f (LinearMap.congr_fun (ρ.E_P i μ) m)
    rw [Module.End.mul_apply, Module.End.mul_apply] at h ⊢
    rwa [hE, hP, hP, hE] at h
  F_P i μ := LinearMap.ext fun y => by
    obtain ⟨m, rfl⟩ := hf y
    have h := congrArg f (LinearMap.congr_fun (ρ.F_P i μ) m)
    rw [Module.End.mul_apply, Module.End.mul_apply] at h ⊢
    rwa [hF, hP, hP, hF] at h
  EF i j μ := LinearMap.ext fun y => by
    obtain ⟨m, rfl⟩ := hf y
    have h := congrArg f (LinearMap.congr_fun (ρ.EF i j μ) m)
    rw [Module.End.mul_apply, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply,
      map_sub, hE, hF, hF, hE, hP] at h
    rw [Module.End.mul_apply, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, h]
    split_ifs
    · rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul, hP]
    · exact map_zero f
  serre_E i j hij := LinearMap.ext fun y => by
    obtain ⟨m, rfl⟩ := hf y
    rw [← serre_push (hE i) (hE j), ρ.serre_E i j hij]; exact map_zero f
  serre_F i j hij := LinearMap.ext fun y => by
    obtain ⟨m, rfl⟩ := hf y
    rw [← serre_push (hF i) (hF j), ρ.serre_F i j hij]; exact map_zero f

/-- The quotient by a stable submodule. -/
def quot (ρ : QWt q a d (Module.End A M)) {L : Submodule A M} (hL : ρ.Stable L) :
    QWt q a d (Module.End A (M ⧸ L)) :=
  ρ.push L.mkQ L.mkQ_surjective (fun i => L.mapQ L (ρ.E i) (hL.E i))
    (fun i => L.mapQ L (ρ.F i) (hL.F i)) (fun μ => L.mapQ L (ρ.P μ) (hL.P μ))
    (fun _ _ => rfl) (fun _ _ => rfl) fun _ _ => rfl

variable {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)}
  {τ : QWt q a d (Module.End A Q)}

lemma quot_intertwines {L : Submodule A M} (hL : ρ.Stable L) :
    Intertwines ρ (ρ.quot hL) L.mkQ :=
  ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩

lemma Intertwines.id : Intertwines ρ ρ LinearMap.id :=
  ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩

/-- A submodule that is stable under the projections to the weights is stable under the `K_i`. -/
lemma Kz_mem {L : Submodule A M} (hL : ∀ μ, ∀ x ∈ L, ρ.P μ x ∈ L) (i : I) (z : ℤ) {x : M}
    (hx : x ∈ L) : ρ.Kz i z x ∈ L := by
  rw [QWt.Kz, LinearMap.sum_apply]
  exact L.sum_mem fun μ _ => L.smul_mem _ (hL μ x hx)

lemma Stable.Kz {L : Submodule A M} (hL : ρ.Stable L) (i : I) (z : ℤ) {x : M} (hx : x ∈ L) :
    ρ.Kz i z x ∈ L := Kz_mem hL.P i z hx

/-- The projection to a stable summand is a map of weight modules. -/
lemma exists_proj {U C : Submodule A M} (hU : ρ.Stable U) (hC : ρ.Stable C) (h : IsCompl U C) :
    ∃ p : M →ₗ[A] U, Intertwines ρ (ρ.restrict hU) p ∧ ∀ x : U, p x = x := by
  have key : ∀ (T : Module.End A M) (hT : ∀ x ∈ U, T x ∈ U), (∀ x ∈ C, T x ∈ C) → ∀ x,
      U.linearProjOfIsCompl C h (T x) = T.restrict hT (U.linearProjOfIsCompl C h x) := by
    intro T hT hT' x
    obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.mp (h.sup_eq_top ▸ Submodule.mem_top (x := x))
    rw [map_add, map_add, map_add, Submodule.linearProjOfIsCompl_apply_right' h _ hz,
      Submodule.linearProjOfIsCompl_apply_right' h _ (hT' z hz), add_zero, add_zero,
      Submodule.linearProjOfIsCompl_apply_left h ⟨y, hy⟩,
      Submodule.linearProjOfIsCompl_apply_left h ⟨T y, hT y hy⟩]
    rfl
  exact ⟨U.linearProjOfIsCompl C h, ⟨fun i => key _ (hU.E i) (hC.E i),
    fun i => key _ (hU.F i) (hC.F i), fun μ => key _ (hU.P μ) (hC.P μ)⟩,
    Submodule.linearProjOfIsCompl_apply_left h⟩

/-- A map that is zero on the kernel of a surjective map factors through it. -/
lemma Intertwines.exists_factor {f : M →ₗ[A] N} (hf : Intertwines ρ σ f)
    (hs : Function.Surjective f) {g : M →ₗ[A] Q} (hg : Intertwines ρ τ g)
    (h : LinearMap.ker f ≤ LinearMap.ker g) :
    ∃ g' : N →ₗ[A] Q, Intertwines σ τ g' ∧ ∀ x, g' (f x) = g x := by
  let e := f.quotKerEquivOfSurjective hs
  let g' : N →ₗ[A] Q := (LinearMap.ker f).liftQ g h ∘ₗ e.symm.toLinearMap
  have key : ∀ x, g' (f x) = g x := fun x => by
    have h1 : e.symm (f x) = (LinearMap.ker f).mkQ x := by
      rw [LinearEquiv.symm_apply_eq]; rfl
    change (LinearMap.ker f).liftQ g h (e.symm (f x)) = g x
    rw [h1]; rfl
  refine ⟨g', ⟨fun i y => ?_, fun i y => ?_, fun i y => ?_⟩, key⟩ <;> obtain ⟨x, rfl⟩ := hs y
  · rw [← hf.E, key, key, hg.E]
  · rw [← hf.F, key, key, hg.F]
  · rw [← hf.P, key, key, hg.P]

lemma Intertwines.stable_ker {f : M →ₗ[A] N} (hf : Intertwines ρ σ f) :
    ρ.Stable (LinearMap.ker f) := by
  refine ⟨fun i x hx => ?_, fun i x hx => ?_, fun i x hx => ?_⟩ <;> rw [LinearMap.mem_ker] at hx ⊢
  · rw [hf.E, hx, map_zero]
  · rw [hf.F, hx, map_zero]
  · rw [hf.P, hx, map_zero]

lemma Intertwines.stable_comap {f : M →ₗ[A] N} (hf : Intertwines ρ σ f) {L : Submodule A N}
    (hL : σ.Stable L) : ρ.Stable (L.comap f) := by
  refine ⟨fun i x hx => ?_, fun i x hx => ?_, fun i x hx => ?_⟩ <;>
    rw [Submodule.mem_comap] at hx ⊢
  · rw [hf.E]; exact hL.E i _ hx
  · rw [hf.F]; exact hL.F i _ hx
  · rw [hf.P]; exact hL.P i _ hx

lemma Intertwines.stable_map {f : M →ₗ[A] N} (hf : Intertwines ρ σ f) {L : Submodule A M}
    (hL : ρ.Stable L) : σ.Stable (L.map f) := by
  refine ⟨?_, ?_, ?_⟩ <;> rintro i _ ⟨y, hy, rfl⟩
  · exact ⟨_, hL.E i y hy, hf.E i y⟩
  · exact ⟨_, hL.F i y hy, hf.F i y⟩
  · exact ⟨_, hL.P i y hy, hf.P i y⟩

lemma Intertwines.reducible_of_surjective {f : M →ₗ[A] N} (hf : Intertwines ρ σ f)
    (hs : Function.Surjective f) (h : ρ.Reducible) : σ.Reducible := by
  intro L hL
  obtain ⟨C, hC, hc⟩ := h _ (hf.stable_comap hL)
  refine ⟨C.map f, hf.stable_map hC, ?_, ?_⟩
  · rw [disjoint_iff, eq_bot_iff]
    rintro _ ⟨h1, c, hc1, rfl⟩
    have h2 : c ∈ L.comap f ⊓ C := ⟨h1, hc1⟩
    rw [hc.inf_eq_bot, Submodule.mem_bot] at h2
    rw [h2, map_zero]; exact Submodule.zero_mem _
  · rw [codisjoint_iff, eq_top_iff]
    intro y _
    obtain ⟨m, rfl⟩ := hs y
    obtain ⟨l, hl, c, hc1, rfl⟩ := Submodule.mem_sup.mp
      (hc.sup_eq_top ▸ Submodule.mem_top (x := m))
    rw [map_add]
    exact Submodule.add_mem_sup hl ⟨c, hc1, rfl⟩

lemma prod_E (i : I) (x : M × N) : (ρ.prod σ).E i x = (ρ.E i x.1, σ.E i x.2) := rfl
lemma prod_F (i : I) (x : M × N) : (ρ.prod σ).F i x = (ρ.F i x.1, σ.F i x.2) := rfl
lemma prod_P (μ : I → ℤ) (x : M × N) : (ρ.prod σ).P μ x = (ρ.P μ x.1, σ.P μ x.2) := rfl

lemma inl_intertwines : Intertwines ρ (ρ.prod σ) (LinearMap.inl A M N) :=
  ⟨fun i x => by rw [prod_E]; simp, fun i x => by rw [prod_F]; simp,
    fun i x => by rw [prod_P]; simp⟩

lemma snd_intertwines : Intertwines (ρ.prod σ) σ (LinearMap.snd A M N) :=
  ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩

lemma Reducible.prod (h : ρ.Reducible) (h' : σ.Reducible) : (ρ.prod σ).Reducible := by
  intro L hL
  obtain ⟨X, hX, hXc⟩ := h _ (inl_intertwines.stable_comap hL)
  obtain ⟨Y, hY, hYc⟩ := h' _ (snd_intertwines.stable_map hL)
  refine ⟨X.prod Y, ⟨fun i x hx => ⟨hX.E i _ hx.1, hY.E i _ hx.2⟩,
    fun i x hx => ⟨hX.F i _ hx.1, hY.F i _ hx.2⟩, fun i x hx => ⟨hX.P i _ hx.1, hY.P i _ hx.2⟩⟩,
    ?_, ?_⟩
  · rw [disjoint_iff, eq_bot_iff]
    rintro ⟨x, y⟩ ⟨h1, h2, h3⟩
    have h4 : y ∈ L.map (LinearMap.snd A M N) ⊓ Y := ⟨⟨(x, y), h1, rfl⟩, h3⟩
    rw [hYc.inf_eq_bot, Submodule.mem_bot] at h4
    subst h4
    have h5 : x ∈ L.comap (LinearMap.inl A M N) ⊓ X := ⟨h1, h2⟩
    rw [hXc.inf_eq_bot, Submodule.mem_bot] at h5
    rw [h5]; exact Submodule.zero_mem _
  · rw [codisjoint_iff, eq_top_iff]
    rintro ⟨x, y⟩ _
    obtain ⟨_, ⟨l, hl, rfl⟩, y', hy', rfl⟩ := Submodule.mem_sup.mp
      (hYc.sup_eq_top ▸ Submodule.mem_top (x := y))
    obtain ⟨x₁, hx₁, x', hx', h1⟩ := Submodule.mem_sup.mp
      (hXc.sup_eq_top ▸ Submodule.mem_top (x := x - l.1))
    refine Submodule.mem_sup.mpr ⟨l + (x₁, 0), L.add_mem hl hx₁, (x', y'), ⟨hx', hy'⟩, ?_⟩
    refine Prod.ext ?_ ?_
    · change l.1 + x₁ + x' = x
      rw [add_assoc, h1, add_sub_cancel]
    · change l.2 + 0 + y' = l.2 + y'
      rw [add_zero]

/-- A sum of images of two completely reducible modules is completely reducible. -/
lemma reducible_of_two {f : M →ₗ[A] Q} {g : N →ₗ[A] Q} (hf : Intertwines ρ τ f)
    (hg : Intertwines σ τ g) (h : ρ.Reducible) (h' : σ.Reducible)
    (ht : LinearMap.range f ⊔ LinearMap.range g = ⊤) : τ.Reducible := by
  refine Intertwines.reducible_of_surjective (ρ := ρ.prod σ) (f := f.coprod g)
    ⟨fun i x => ?_, fun i x => ?_, fun i x => ?_⟩ ?_ (h.prod h')
  · rw [prod_E, LinearMap.coprod_apply, LinearMap.coprod_apply, map_add, hf.E, hg.E]
  · rw [prod_F, LinearMap.coprod_apply, LinearMap.coprod_apply, map_add, hf.F, hg.F]
  · rw [prod_P, LinearMap.coprod_apply, LinearMap.coprod_apply, map_add, hf.P, hg.P]
  · rw [← LinearMap.range_eq_top, LinearMap.range_coprod, ht]

end QWt

end QuantumWeight
