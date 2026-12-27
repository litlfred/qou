import MathlibExt.FibredContraction
import MathlibExt.PlaneCrossRatio

/-!
# The planes through a line in a module of rank three

Let `R` be a commutative ring with many units and `E` a free `R`-module of rank `3`. The planes through a line `ℓ` in
`E` correspond to the lines in `E / ℓ`.

* `LinePlanes.planes`: the families of planes through a line `ℓ` that come from lines in general position in `E / ℓ`,
  for all `ℓ`.
* `LinePlanes.contraction`: for lines `x_0, …, x_n` in general position, the planes `x_i + x_j` for `j ≠ i` are such a
  family.
* `LinePlanes.planeClass`: the class of the cross-ratio of four planes through a line in `k ⊗ P(R)`.
-/

open TensorProduct AlternatingChains Config Submodule Module LineConfiguration CrossRatioAlternating PlaneCrossRatio
  MathlibExt.PlaneConfiguration MathlibExt.BlochSuslinAndGoncharovB3
open scoped Pointwise

universe u

namespace LinePlanes

local notation "GL" => LinearMap.GeneralLinearGroup

variable {R E : Type u} [CommRing R] [AddCommGroup E] [Module R E]

/-- Two projections with the same kernel differ by an automorphism. -/
theorem exists_eq_comp {F : Type u} [AddCommGroup F] [Module R F] {p p' : E →ₗ[R] F} (hp : Function.Surjective p)
    (hp' : Function.Surjective p') (h : LinearMap.ker p = LinearMap.ker p') : ∃ g : GL R F, ∀ v, p' v = g • p v := by
  let e := (p.quotKerEquivOfSurjective hp).symm.trans
    ((Submodule.quotEquivOfEq _ _ h).trans (p'.quotKerEquivOfSurjective hp'))
  refine ⟨LinearMap.GeneralLinearGroup.ofLinearEquiv e, fun v => ?_⟩
  change p' v = p'.quotKerEquivOfSurjective hp' (Submodule.quotEquivOfEq _ _ h
    ((p.quotKerEquivOfSurjective hp).symm (p v)))
  have e₁ : (p.quotKerEquivOfSurjective hp).symm (p v) = Submodule.Quotient.mk v :=
    (LinearEquiv.symm_apply_eq _).2 rfl
  rw [e₁]
  rfl

theorem mem_smul_iff (g : GL R E) (L : Submodule R E) (v : E) : v ∈ g • L ↔ g⁻¹ • v ∈ L := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · obtain ⟨w, hw, rfl⟩ := h
    exact (inv_smul_smul g w).symm ▸ hw
  · have := smul_mem_pointwise_smul _ g _ h
    rwa [smul_inv_smul] at this

theorem comap_smul_left {F : Type u} [AddCommGroup F] [Module R F] {p p' : E →ₗ[R] F} {g : GL R F}
    (h : ∀ v, p' v = g • p v) (L : Submodule R F) : (g • L).comap p' = L.comap p := by
  refine Submodule.ext fun v => ?_
  rw [mem_comap, mem_comap, h, mem_smul_iff, inv_smul_smul]

variable (R E) in
/-- **The families of planes through a line.** -/
def planes : Fibred (GL R E) (Submodule R E) (Submodule R E) where
  S l n := {P | ∃ p : E →ₗ[R] (Fin 2 → R), Function.Surjective p ∧ LinearMap.ker p = l ∧
    ∃ x ∈ (lines R (Fin 2 → R) 2).S n, P = fun i => (x i).comap p}
  smul_mem {l n} g P := by
    rintro ⟨p, hp, rfl, x, hx, rfl⟩
    refine ⟨p ∘ₗ g⁻¹.val, fun y => ?_, ?_, x, hx, funext fun i => ?_⟩
    · obtain ⟨v, rfl⟩ := hp y
      exact ⟨g • v, congrArg p (inv_smul_smul g v)⟩
    · refine Submodule.ext fun v => ?_
      rw [mem_smul_iff]
      rfl
    · refine Submodule.ext fun v => ?_
      rw [Pi.smul_apply, mem_smul_iff]
      rfl
  perm_mem σ := by
    rintro _ ⟨p, hp, hl, x, hx, rfl⟩
    exact ⟨p, hp, hl, x ∘ σ, (lines R (Fin 2 → R) 2).perm_mem σ hx, rfl⟩
  face_mem i := by
    rintro _ ⟨p, hp, hl, x, hx, rfl⟩
    exact ⟨p, hp, hl, x ∘ i.succAbove, (lines R (Fin 2 → R) 2).face_mem i hx, rfl⟩

/-- The families of planes through a line are given by any projection. -/
theorem exists_lines {l : Submodule R E} {n : ℕ} {P : Fin n → Submodule R E} (hP : P ∈ (planes R E).S l n)
    {p : E →ₗ[R] (Fin 2 → R)} (hp : Function.Surjective p) (hl : LinearMap.ker p = l) :
    ∃ x ∈ (lines R (Fin 2 → R) 2).S n, P = fun i => (x i).comap p := by
  obtain ⟨p', hp', hl', x, hx, rfl⟩ := hP
  obtain ⟨g, hg⟩ := exists_eq_comp hp' hp (hl'.trans hl.symm)
  exact ⟨g • x, (lines R (Fin 2 → R) 2).smul_mem g hx, funext fun i => (comap_smul_left hg (x i)).symm⟩

theorem planes_generalPosition [ManyUnits R] (l : Submodule R E) : ((planes R E).fib l).GeneralPosition := by
  intro n s hs hsS
  rcases s.eq_empty_or_nonempty with rfl | ⟨P₀, hP₀⟩
  · exact ⟨⊥, fun x hx => absurd hx (Set.notMem_empty x)⟩
  obtain ⟨p, hp, hl, -⟩ := hsS hP₀
  choose x hx e using fun P : s => exists_lines (hsS P.2) hp hl
  have := hs.to_subtype
  obtain ⟨v, hv⟩ := generalPosition (R := R) (E := Fin 2 → R) (N := 2) (by norm_num) n (Set.range x)
    (Set.finite_range x) (by rintro _ ⟨P, rfl⟩; exact hx P)
  refine ⟨v.comap p, fun P hP => ⟨p, hp, hl, Fin.cons v (x ⟨P, hP⟩), hv _ ⟨_, rfl⟩, funext fun i => ?_⟩⟩
  refine Fin.cases rfl (fun i => ?_) i
  exact congrFun (e ⟨P, hP⟩) i

/-- **The projection of lines in general position** from one of them. -/
theorem map_mem {n : ℕ} {x : Fin (n + 1) → Submodule R E} (hx : x ∈ (lines R E 3).S (n + 1)) (i : Fin (n + 1))
    {p : E →ₗ[R] (Fin 2 → R)} (hp : Function.Surjective p) (hl : LinearMap.ker p = x i) :
    (fun j => (x (i.succAbove j)).map p) ∈ (lines R (Fin 2 → R) 2).S n := by
  intro s hs
  have hi : i ∉ s.map i.succAboveEmb := fun h => by
    obtain ⟨j, -, hj⟩ := Finset.mem_map.1 h
    exact i.succAbove_ne j hj
  obtain ⟨c, e, he, h⟩ := hx (Finset.cons i (s.map i.succAboveEmb) hi) (by
    rw [Finset.card_cons, Finset.card_map]; omega)
  have hi' : i ∈ Finset.cons i (s.map i.succAboveEmb) hi := Finset.mem_cons_self _ _
  have hj' (j) (hj : j ∈ s) : i.succAbove j ∈ Finset.cons i (s.map i.succAboveEmb) hi :=
    Finset.mem_cons_of_mem (Finset.mem_map_of_mem i.succAboveEmb hj)
  have h0 : p (c (e i)) = 0 := by
    have : c (e i) ∈ LinearMap.ker p := by rw [hl, h i hi']; exact mem_span_singleton_self _
    exact this
  obtain ⟨b, hb⟩ := exists_basis_eq (Pi.basisFun R (Fin 2)) (fun j => p (c ((e i).succAbove j))) (by
    rw [← LinearMap.range_eq_top.2 hp, ← Submodule.map_top, ← c.span_eq, map_span, span_le]
    rintro _ ⟨_, ⟨l, rfl⟩, rfl⟩
    rcases Fin.eq_self_or_eq_succAbove (e i) l with rfl | ⟨l, rfl⟩
    · rw [h0]; exact zero_mem _
    · exact subset_span ⟨l, rfl⟩)
  have hex (j : Fin n) : ∃ l : Fin 2, j ∈ s → (e i).succAbove l = e (i.succAbove j) := by
    by_cases hj : j ∈ s
    · have hne : e (i.succAbove j) ≠ e i := fun h' => i.succAbove_ne j
        (he (Finset.mem_coe.2 (hj' j hj)) (Finset.mem_coe.2 hi') h')
      obtain ⟨l, hl⟩ := Fin.exists_succAbove_eq hne
      exact ⟨l, fun _ => hl⟩
    · exact ⟨0, fun h => absurd h hj⟩
  choose e' he' using hex
  refine ⟨b, e', fun j hj l hl hjl => ?_, fun j hj => ?_⟩
  · refine i.succAbove_right_injective (he (Finset.mem_coe.2 (hj' j hj)) (Finset.mem_coe.2 (hj' l hl)) ?_)
    rw [← he' j hj, ← he' l hl, hjl]
  · beta_reduce
    rw [h _ (hj' j hj), map_span, Set.image_singleton, hb]
    beta_reduce
    rw [he' j hj]

/-- There is a projection from a line of a configuration. -/
theorem exists_projection {n : ℕ} {x : Fin n → Submodule R E} (hx : x ∈ (lines R E 3).S n) (i : Fin n) :
    ∃ p : E →ₗ[R] (Fin 2 → R), Function.Surjective p ∧ LinearMap.ker p = x i := by
  obtain ⟨c, e, -, h⟩ := hx {i} (by rw [Finset.card_singleton]; norm_num)
  have hc := h i (Finset.mem_singleton_self i)
  refine ⟨LinearMap.pi fun j => c.coord ((e i).succAbove j), fun y => ?_, ?_⟩
  · refine ⟨∑ j, y j • c ((e i).succAbove j), funext fun l => ?_⟩
    rw [LinearMap.pi_apply, map_sum, Finset.sum_eq_single l]
    · rw [map_smul, Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one]
    · intro j _ hj
      rw [map_smul, Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_of_ne fun h' => hj
        ((e i).succAbove_right_injective h').symm, smul_zero]
    · exact fun h => absurd (Finset.mem_univ l) h
  · rw [hc]
    refine le_antisymm (fun v hv => ?_) ?_
    · have h0 (j : Fin 2) : c.repr v ((e i).succAbove j) = 0 := congrFun hv j
      rw [← c.sum_repr v, Fin.sum_univ_succAbove _ (e i), Finset.sum_eq_zero fun j _ => by rw [h0, zero_smul], add_zero]
      exact smul_mem _ _ (mem_span_singleton_self _)
    · rw [span_singleton_le_iff_mem]
      refine LinearMap.mem_ker.2 (funext fun j => ?_)
      rw [LinearMap.pi_apply, Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_of_ne (Fin.succAbove_ne _ _)]
      rfl

theorem sup_eq_comap {p : E →ₗ[R] (Fin 2 → R)} {l : Submodule R E} (hl : LinearMap.ker p = l) (L : Submodule R E) :
    l ⊔ L = (L.map p).comap p := by
  rw [comap_map_eq, hl, sup_comm]

variable (R E) in
/-- **The planes through one of the lines** of a configuration. -/
def contraction : Contraction (lines R E 3) (planes R E) where
  op l L := l ⊔ L
  op_smul g l L := (Submodule.map_sup l L g.val).symm
  mem {n x} hx i := by
    obtain ⟨p, hp, hl⟩ := exists_projection hx i
    exact ⟨p, hp, hl, _, map_mem hx i hp hl, funext fun j => sup_eq_comap hl _⟩

noncomputable section

variable (k : Type u) [CommRing k]

/-- **The class of the cross-ratio of four planes through a line.** -/
def planeClass (l : Submodule R E) (P : Fin 4 → Submodule R E) : k ⊗[ℤ] PreBlochGroup₂ R :=
  Function.extend (fun q : {p : E →ₗ[R] (Fin 2 → R) // Function.Surjective p} ×
      {x : Fin 4 → Submodule R (Fin 2 → R) // x ∈ (lines R (Fin 2 → R) 2).S 4} =>
        (LinearMap.ker q.1.1, fun i => (q.2.1 i).comap q.1.1))
    (fun q => lineClass k q.2.1) 0 (l, P)

variable [Algebra ℚ k] [HasGeneralPosition R]

theorem planeClass_apply {p : E →ₗ[R] (Fin 2 → R)} (hp : Function.Surjective p)
    {x : Fin 4 → Submodule R (Fin 2 → R)} (hx : x ∈ (lines R (Fin 2 → R) 2).S 4) :
    planeClass k (LinearMap.ker p) (fun i => (x i).comap p) = lineClass k x := by
  refine Function.FactorsThrough.extend_apply (f := fun q : {p : E →ₗ[R] (Fin 2 → R) // Function.Surjective p} ×
      {x : Fin 4 → Submodule R (Fin 2 → R) // x ∈ (lines R (Fin 2 → R) 2).S 4} =>
        (LinearMap.ker q.1.1, fun i => (q.2.1 i).comap q.1.1)) (g := fun q => lineClass k q.2.1) ?_ 0 (⟨p, hp⟩, ⟨x, hx⟩)
  rintro ⟨⟨p, hp⟩, x, hx⟩ ⟨⟨p', hp'⟩, x', hx'⟩ h
  obtain ⟨g, hg⟩ := exists_eq_comp hp hp' (congrArg Prod.fst h)
  have e : x' = g • x := funext fun i => by
    refine Submodule.comap_injective_of_surjective hp' ?_
    rw [Pi.smul_apply, comap_smul_left hg]
    exact (congrFun (congrArg Prod.snd h) i).symm
  change lineClass k x = lineClass k x'
  rw [e, (isCocycle_lineClass k).smul g x hx]

theorem isCocycle_planeClass (l : Submodule R E) : ((planes R E).fib l).IsCocycle k 3 (planeClass k l) where
  perm σ P := by
    rintro ⟨p, hp, rfl, x, hx, rfl⟩
    rw [planeClass_apply k hp hx, ← (isCocycle_lineClass k).perm σ x hx]
    exact planeClass_apply k hp ((lines R (Fin 2 → R) 2).perm_mem σ hx)
  smul g P _ := by rw [Subsingleton.elim g 1, one_smul]
  bdry P := by
    rintro ⟨p, hp, rfl, x, hx, rfl⟩
    rw [← (isCocycle_lineClass k).bdry x hx]
    exact Finset.sum_congr rfl fun i _ => congrArg (_ • ·)
      (planeClass_apply k hp ((lines R (Fin 2 → R) 2).face_mem i hx))

theorem planeClass_smul (g : GL R E) (l : Submodule R E) (P) (hP : P ∈ (planes R E).S l 4) :
    planeClass k (g • l) (g • P) = planeClass k l P := by
  obtain ⟨p, hp, rfl, x, hx, rfl⟩ := hP
  rw [planeClass_apply k hp hx, ← planeClass_apply k (p := p ∘ₗ g⁻¹.val) (fun y => by
    obtain ⟨v, rfl⟩ := hp y
    exact ⟨g • v, congrArg p (inv_smul_smul g v)⟩) hx]
  refine congrArg₂ (planeClass k) (Submodule.ext fun v => ?_) (funext fun i => Submodule.ext fun v => ?_)
  · rw [mem_smul_iff]; rfl
  · rw [Pi.smul_apply, mem_smul_iff]; rfl

end

end LinePlanes
