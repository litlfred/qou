import MathlibExt.Electrical.ElectricalPeel
import MathlibExt.Electrical.NoncrossingVectors

/-!
# The forest expansion of a network

Let `N` be a network with nonnegative weights. The product of the operators `1 + w(e) D e` over the edges
is a sum over the sets of edges. A set contributes the vector of the partition of the vertices that it
induces, or zero. The interior vertices are eliminated by the contraction with their currents
(`red_can`, `red_can_eq_zero`). If the partitions of the boundary are noncrossing, all contributions are
good (`good_red`), and the empty network has a positive coefficient (`big_red`).
-/

namespace MathlibExt.Electrical.Response

open ExteriorAlgebra Contraction

section Elimination

variable {R : Type*} [CommRing R] {V : Type*} [DecidableEq V] {n : ℕ}

/-- The product of the unit voltages of a list of vertices. -/
def bas (R : Type*) [CommRing R] {V : Type*} [DecidableEq V] (l : List V) :
    ExteriorAlgebra R (State R V) := wedge (l.map fun x => (unitVec R x, 0))

theorem bas_cons (x : V) (l : List V) : bas R (x :: l) = ι R (unitVec R x, 0) * bas R l := by
  rw [bas, List.map_cons, wedge_cons, bas]

/-- The contractions with the forms `θ x`, for `x` in the list, in this order. -/
def elim (θ : V → Module.Dual R (State R V)) : List V → Module.End R (ExteriorAlgebra R (State R V))
  | [] => 1
  | x :: l => elim θ l * ctr (θ x)

omit [DecidableEq V] in
theorem elim_ι_mul (θ : V → Module.Dual R (State R V)) {w : State R V} : ∀ (l : List V),
    (∀ x ∈ l, θ x w = 0) → ∀ z, elim θ l (ι R w * z) = (-1 : R) ^ l.length • (ι R w * elim θ l z)
  | [], _, z => by rw [List.length_nil, pow_zero, one_smul]; rfl
  | x :: l, h, z => by
    change elim θ l (ctr (θ x) (ι R w * z)) = _ • (_ * elim θ l (ctr (θ x) z))
    rw [ctr_ι_mul, h x List.mem_cons_self, zero_smul, zero_sub, map_neg,
      elim_ι_mul θ l fun y hy => h y (List.mem_cons_of_mem _ hy), List.length_cons, pow_succ, mul_neg_one,
      neg_smul]

omit [DecidableEq V] in
theorem elim_ctr_mem (θ : V → Module.Dual R (State R V)) {y : V} : ∀ {l : List V}, y ∈ l →
    ∀ z, elim θ l (ctr (θ y) z) = 0
  | [], h, _ => absurd h List.not_mem_nil
  | x :: l, h, z => by
    change elim θ l (ctr (θ x) (ctr (θ y) z)) = 0
    rcases List.mem_cons.mp h with rfl | h
    · rw [show ctr (θ y) (ctr (θ y) z) = 0 from LinearMap.congr_fun (ctr_mul_self _) z, map_zero]
    · rw [show ctr (θ x) (ctr (θ y) z) = -ctr (θ y) (ctr (θ x) z) from
        LinearMap.congr_fun (ctr_mul_comm _ _) z, map_neg, elim_ctr_mem θ h, neg_zero]

omit [DecidableEq V] in
/-- A linear relation between the forms makes the elimination vanish. -/
theorem elim_eq_zero (θ : V → Module.Dual R (State R V)) (c : V → R) {y₀ : V} (h0 : c y₀ = 1) :
    ∀ {l : List V}, y₀ ∈ l → ∀ z, ctr ((l.map fun y => c y • θ y).sum) z = 0 → elim θ l z = 0
  | [], h, _, _ => absurd h List.not_mem_nil
  | x :: l, h, z, hz => by
    rw [List.map_cons, List.sum_cons, ctr_add, ctr_smul, LinearMap.add_apply, LinearMap.smul_apply] at hz
    change elim θ l (ctr (θ x) z) = 0
    by_cases hy : y₀ ∈ l
    · refine elim_eq_zero θ c h0 hy _ ?_
      have h1 := congrArg (ctr (θ x)) hz
      rw [map_add, map_smul, show ctr (θ x) (ctr (θ x) z) = 0 from
        LinearMap.congr_fun (ctr_mul_self _) z, smul_zero, zero_add, map_zero,
        show ctr (θ x) (ctr ((l.map fun y => c y • θ y).sum) z)
          = -ctr ((l.map fun y => c y • θ y).sum) (ctr (θ x) z) from
        LinearMap.congr_fun (ctr_mul_comm _ _) z, neg_eq_zero] at h1
      exact h1
    · obtain rfl : y₀ = x := (List.mem_cons.mp h).resolve_right hy
      rw [h0, one_smul] at hz
      rw [eq_neg_of_add_eq_zero_left hz, map_neg, neg_eq_zero]
      have : ∀ l' : List V, (∀ y ∈ l', y ∈ l) → elim θ l (ctr ((l'.map fun y => c y • θ y).sum) z) = 0 := by
        intro l'
        induction l' with
        | nil => intro _; rw [List.map_nil, List.sum_nil, ctr, map_zero, LinearMap.zero_apply, map_zero]
        | cons y l' ih =>
          intro h'
          rw [List.map_cons, List.sum_cons, ctr_add, ctr_smul, LinearMap.add_apply, LinearMap.smul_apply,
            map_add, map_smul, elim_ctr_mem θ (h' y List.mem_cons_self), smul_zero, zero_add,
            ih fun y hy => h' y (List.mem_cons_of_mem _ hy)]
      exact this l fun _ h => h

omit [DecidableEq V] in
theorem elim_mem_pow (θ : V → Module.Dual R (State R V)) {Λ : Submodule R (State R V)} :
    ∀ (l : List V) {d : ℕ} {z : ExteriorAlgebra R (State R V)}, z ∈ Λ.map (ι R) ^ (d + l.length) →
      elim θ l z ∈ Λ.map (ι R) ^ d
  | [], _, _, h => h
  | _ :: l, _, _, h => elim_mem_pow θ l (ctr_mem_pow _ h)

/-- The voltages and currents of the boundary. -/
def bdr (bd : Fin (n + 1) → V) : State R V →ₗ[R] State R (Fin (n + 1)) :=
  (LinearMap.funLeft R R bd).prodMap (LinearMap.funLeft R R bd)

/-! ### Elimination of the interior vertices from the vector of a partition -/

omit [DecidableEq V] in
theorem dvolt_unitVec [DecidableEq V] {a b x : V} (ha : a ≠ x) (hb : b ≠ x) :
    dv R a b (unitVec R x, 0) = 0 := by
  change (Pi.single x 1 : V → R) a - (Pi.single x 1 : V → R) b = 0
  rw [Pi.single_eq_of_ne ha, Pi.single_eq_of_ne hb, sub_zero]

/-- An operator that commutes with all edges `x — f x` commutes with `can`. -/
theorem can_comm_of {f : V → V} (T : Module.End R (ExteriorAlgebra R (State R V))) : ∀ {l : List V},
    (∀ x ∈ l, f x ≠ x → ∀ z, T (D R x (f x) z) = D R x (f x) (T z)) →
      ∀ z, T (can R f l z) = can R f l (T z)
  | [], _, _ => rfl
  | x :: l, h, z => by
    rw [can_cons, Module.End.mul_apply, Module.End.mul_apply,
      ← can_comm_of T fun y hy => h y (List.mem_cons_of_mem _ hy)]
    by_cases hx : f x = x
    · rw [E, if_pos hx]; rfl
    · rw [E, if_neg hx, h x List.mem_cons_self hx]

theorem can_append (f : V → V) (l l' : List V) (z : ExteriorAlgebra R (State R V)) :
    can R f (l ++ l') z = can R f l (can R f l' z) := by
  rw [can, List.map_append, List.prod_append]; rfl

theorem ctr_bas_eq_zero {φ : Module.Dual R (State R V)} {l : List V}
    (h : ∀ x ∈ l, φ (unitVec R x, 0) = 0) : ctr φ (bas R l) = 0 :=
  ctr_wedge_eq_zero fun y hy => by
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    exact h x hx

theorem ctr_curr_can {f : V → V} {x : V} {l : List V} (h : ∀ y ∈ l, f y ≠ y → y ≠ x ∧ f y ≠ x)
    (z : ExteriorAlgebra R (State R V)) : ctr (curr R x) (can R f l z) = can R f l (ctr (curr R x) z) :=
  can_comm_of _ (fun y hy hfy z => by
    refine ctr_der ?_ z
    change (Pi.single y 1 - Pi.single (f y) 1 : V → R) x = 0
    rw [Pi.sub_apply, Pi.single_eq_of_ne (h y hy hfy).1.symm, Pi.single_eq_of_ne (h y hy hfy).2.symm,
      sub_zero]) z

theorem ι_unitVec_can {f : V → V} {x : V} {l : List V} (h : ∀ y ∈ l, f y ≠ y → y ≠ x ∧ f y ≠ x)
    (z : ExteriorAlgebra R (State R V)) :
    ι R (unitVec R x, 0) * can R f l z = can R f l (ι R (unitVec R x, 0) * z) :=
  can_comm_of (LinearMap.mulLeft R (ι R (unitVec R x, 0))) (fun y hy hfy z =>
    (der_ι_mul' (dvolt_unitVec (h y hy hfy).1 (h y hy hfy).2) z).symm) z

theorem ctr_volt_can (f : V → V) (φ : Module.Dual R (State R V)) (hφ : ∀ c, φ (0, c) = 0) (l : List V)
    (z : ExteriorAlgebra R (State R V)) : ctr φ (can R f l z) = can R f l (ctr φ z) :=
  can_comm_of _ (fun _ _ _ z => ctr_der (hφ _) z) z

variable {bd : Fin (n + 1) → V} {θ : V → Module.Dual R (State R V)} {f : V → V}

/-- The interior vertices of a partition vector are eliminated: each is joined to a boundary vertex and
eliminated by its current, or isolated and eliminated by its voltage. -/
theorem red_can_aux (hfb : ∀ k, f (bd k) ∈ Set.range bd) : ∀ {l : List V}, l.Nodup →
    (∀ x ∈ l, x ∉ Set.range bd) →
    (∀ x ∈ l, (θ x = curr R x ∧ f x ∈ Set.range bd) ∨ (θ x = volt R x ∧ f x = x)) → ∀ {lb : List V},
    (∀ x ∈ lb, x ∈ Set.range bd) →
    map (bdr bd) (elim θ l (can R f l (can R f lb (bas R (l ++ lb)))))
      = map (bdr bd) (can R f lb (bas R lb))
  | [], _, _, _, _, _ => rfl
  | x :: l, hl, hi, h, lb, hlb => by
    obtain ⟨hxl, hl⟩ := List.nodup_cons.mp hl
    have hxb := hi x List.mem_cons_self
    have hi' : ∀ y ∈ l, y ∉ Set.range bd := fun y hy => hi y (List.mem_cons_of_mem _ hy)
    have h' : ∀ y ∈ l, (θ y = curr R y ∧ f y ∈ Set.range bd) ∨ (θ y = volt R y ∧ f y = y) :=
      fun y hy => h y (List.mem_cons_of_mem _ hy)
    have hne : ∀ y ∈ l ++ lb, y ≠ x := fun y hy hyx => by
      rcases List.mem_append.mp hy with hy | hy
      · exact hxl (hyx ▸ hy)
      · exact hxb (hyx ▸ hlb y hy)
    have ha : ∀ y ∈ l, f y ≠ y → y ≠ x ∧ f y ≠ x := fun y hy hfy =>
      ⟨hne y (List.mem_append_left _ hy), fun hfx => by
        rcases h' y hy with h1 | h1
        · exact hxb (hfx ▸ h1.2)
        · exact hfy h1.2⟩
    have hb : ∀ y ∈ lb, f y ≠ y → y ≠ x ∧ f y ≠ x := fun y hy _ =>
      ⟨hne y (List.mem_append_right _ hy), fun hfx => by
        obtain ⟨k, rfl⟩ := hlb y hy
        exact hxb (hfx ▸ hfb k)⟩
    have ih := red_can_aux hfb hl hi' h' hlb
    -- the terms that contain the voltage of `x` vanish on the boundary
    have hzero : ∀ q, map (bdr bd) (elim θ l (can R f l (can R f lb (ι R (unitVec R x, 0) * q)))) = 0 := by
      intro q
      rw [← ι_unitVec_can hb, ← ι_unitVec_can ha, elim_ι_mul θ l, map_smul, map_mul, map_apply_ι]
      · have : bdr bd ((unitVec R x, 0) : State R V) = 0 := by
          refine Prod.ext (funext fun k => ?_) rfl
          exact Pi.single_eq_of_ne (fun hk => hxb ⟨k, hk⟩) _
        rw [this, map_zero, zero_mul, smul_zero]
      · intro y hy
        rcases h' y hy with h1 | h1
        · rw [h1.1]; rfl
        · rw [h1.1]; exact Pi.single_eq_of_ne (hne y (List.mem_append_left _ hy)) _
    have hmain : ∀ φ : Module.Dual R (State R V), (∀ c, φ (0, c) = 0) → φ (unitVec R x, 0) = 1 →
        map (bdr bd) (elim θ l (ctr φ (can R f l (can R f lb (bas R (x :: (l ++ lb)))))))
          = map (bdr bd) (can R f lb (bas R lb)) := by
      intro φ h1 h2
      rw [ctr_volt_can f φ h1, ctr_volt_can f φ h1, bas_cons, ctr_ι_mul, h2, one_smul, map_sub, map_sub,
        map_sub, map_sub, hzero, sub_zero, ih]
    rw [List.cons_append, can_cons]
    change map (bdr bd) (elim θ l (ctr (θ x) (E R f x (can R f l (can R f lb (bas R (x :: (l ++ lb)))))))) = _
    rcases h x List.mem_cons_self with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · have hfx : f x ≠ x := fun h => hxb (h ▸ h2)
      set W := can R f l (can R f lb (bas R (x :: (l ++ lb))))
      have hW : ctr (curr R x) W = 0 := by
        rw [ctr_curr_can ha, ctr_curr_can hb, ctr_bas_eq_zero fun _ _ => rfl, map_zero, map_zero]
      have h3 : ctr (curr R x) (D R x (f x) W) = ctr (dv R x (f x)) W := by
        have h4 : ctr (curr R x) (ctr (dv R x (f x)) W) = 0 := by
          refine (LinearMap.congr_fun (ctr_mul_comm (curr R x) (dv R x (f x))) W).trans ?_
          change -(ctr (dv R x (f x)) (ctr (curr R x) W)) = 0
          rw [hW, map_zero, neg_zero]
        have h5 : curr R x (dc R x (f x)) = 1 := by
          change (Pi.single x 1 - Pi.single (f x) 1 : V → R) x = 1
          rw [Pi.sub_apply, Pi.single_eq_same, Pi.single_eq_of_ne hfx.symm, sub_zero]
        rw [D, der_apply, ctr_ι_mul, h5, one_smul, h4, mul_zero, sub_zero]
      rw [E, if_neg hfx, h1, h3]
      refine hmain _ (fun c => sub_self _) ?_
      change (Pi.single x 1 : V → R) x - (Pi.single x 1 : V → R) (f x) = 1
      rw [Pi.single_eq_same, Pi.single_eq_of_ne hfx, sub_zero]
    · rw [E, if_pos h2, h1, Module.End.one_apply]
      exact hmain _ (fun c => rfl) (Pi.single_eq_same _ _)

theorem map_D (hbd : Function.Injective bd) (a b : Fin (n + 1)) (z : ExteriorAlgebra R (State R V)) :
    map (bdr bd) (D R (bd a) (bd b) z) = D R a b (map (bdr bd) z) := by
  have h1 : bdr bd (dc R (bd a) (bd b)) = dc R a b := by
    refine Prod.ext rfl (funext fun k => ?_)
    change (Pi.single (bd a) 1 - Pi.single (bd b) 1 : V → R) (bd k) = (Pi.single a 1 - Pi.single b 1 : _ → R) k
    simp only [Pi.sub_apply, Pi.single_apply, hbd.eq_iff]
  rw [D, D, der_apply, der_apply, map_mul, map_apply_ι, h1, ctr_map]
  rfl

theorem map_bas (hbd : Function.Injective bd) (l : List (Fin (n + 1))) :
    map (bdr bd) (bas R (l.map bd)) = bas R l := by
  rw [bas, map_wedge, List.map_map, List.map_map, bas]
  congr 1
  refine List.map_congr_left fun k _ => Prod.ext (funext fun j => ?_) rfl
  change (Pi.single (bd k) 1 : V → R) (bd j) = (Pi.single k 1 : _ → R) j
  simp only [Pi.single_apply, hbd.eq_iff]

theorem bas_finRange : bas R (List.finRange (n + 1)) = base R n := by
  rw [bas, base, volList, ← show (List.finRange (n + 1)).map Fin.val = List.range (n + 1) from
    List.ext_get (by simp) (fun i h1 h2 => by simp), List.map_map]
  congr 1
  exact List.map_congr_left fun k _ => by rw [Function.comp_apply, dl_eq]

/-- The vector of the partition on the boundary. -/
theorem map_can (hbd : Function.Injective bd) {g : Fin (n + 1) → Fin (n + 1)}
    (hg : ∀ k, f (bd k) = bd (g k)) : ∀ (l : List (Fin (n + 1))) (z : ExteriorAlgebra R (State R V)),
      map (bdr bd) (can R f (l.map bd) z) = can R g l (map (bdr bd) z)
  | [], _ => rfl
  | k :: l, z => by
    rw [List.map_cons, can_cons, can_cons, Module.End.mul_apply, Module.End.mul_apply, ← map_can hbd hg l,
      E, E, hg k]
    simp only [hbd.eq_iff]
    split_ifs
    · rfl
    · exact map_D hbd _ _ _

/-- A block without boundary vertex is eliminated to zero. -/
theorem elim_can_eq_zero (hf : ∀ x, f (f x) = f x) {li l : List V} (hli : li.Nodup) {x₀ : V}
    (h0 : f x₀ = x₀) (hx₀ : x₀ ∈ li) (hJ : ∀ y, f y = x₀ → y ∈ li ∧ θ y = curr R y) {l' : List V} :
    elim θ li (can R f l (bas R l')) = 0 := by
  refine elim_eq_zero θ (fun y => if f y = x₀ then 1 else 0) (y₀ := x₀) (if_pos h0) hx₀ _ ?_
  set χ := (li.map fun y => (if f y = x₀ then (1 : R) else 0) • θ y).sum
  have hχ : ∀ p, χ p = (li.map fun y => if f y = x₀ then p.2 y else 0).sum := by
    intro p
    have : ∀ l : List V, (l.map fun y => (if f y = x₀ then (1 : R) else 0) • θ y).sum p
        = (l.map fun y => if f y = x₀ then p.2 y else 0).sum := by
      intro l
      induction l with
      | nil => rfl
      | cons y l ih =>
        rw [List.map_cons, List.sum_cons, List.map_cons, List.sum_cons, LinearMap.add_apply, ih]
        congr 1
        split_ifs with h
        · rw [one_smul, (hJ y h).2]; rfl
        · rw [zero_smul]; rfl
    exact this li
  have hsingle : ∀ x, χ (0, unitVec R x) = if f x = x₀ then 1 else 0 := by
    intro x
    rw [hχ]
    have : ∀ l : List V, l.Nodup → (l.map fun y => if f y = x₀ then (Pi.single x 1 : V → R) y else 0).sum
        = if x ∈ l ∧ f x = x₀ then 1 else 0 := by
      intro l hl
      induction l with
      | nil => simp
      | cons y l ih =>
        obtain ⟨h1, h2⟩ := List.nodup_cons.mp hl
        rw [List.map_cons, List.sum_cons, ih h2]
        by_cases hxy : x = y
        · subst hxy
          rw [if_neg (show ¬(x ∈ l ∧ f x = x₀) from fun h => h1 h.1), add_zero, Pi.single_eq_same]
          simp
        · have e : (Pi.single x 1 : V → R) y = 0 := Pi.single_eq_of_ne (Ne.symm hxy) _
          rw [e, ite_self, zero_add]
          simp [hxy]
    refine (this li hli).trans ?_
    by_cases h : f x = x₀
    · rw [if_pos ⟨(hJ x h).1, h⟩, if_pos h]
    · rw [if_neg fun h' => h h'.2, if_neg h]
  rw [can_comm_of (ctr χ) fun x _ _ z => ctr_der ?_ z, ctr_bas_eq_zero, map_zero]
  · intro x _
    rw [hχ]
    exact List.sum_eq_zero fun r hr => by
      obtain ⟨y, _, rfl⟩ := List.mem_map.mp hr
      exact ite_self _
  · have : dc R x (f x) = (0, unitVec R x) - (0, unitVec R (f x)) := by
      rw [Prod.mk_sub_mk, sub_zero]; rfl
    rw [this, map_sub, hsingle, hsingle, hf, sub_self]

end Elimination

/-! ## The sum over the sets of edges -/

section Expansion

variable {K : Type*} [CommRing K] {V E : Type*} [DecidableEq V] {n : ℕ}
  (N : Net K (Fin (n + 1)) V E)

/-- Two vertices are joined by edges in `S`. -/
def Joined (S : Set E) : V → V → Prop :=
  Relation.EqvGen fun x y => ∃ e ∈ S, N.src e = x ∧ N.tgt e = y

omit [CommRing K] [DecidableEq V] in
theorem Joined.mono {S T : Set E} (h : S ⊆ T) {x y : V} (hxy : Joined N S x y) : Joined N T x y :=
  Relation.EqvGen.mono (fun _ _ ⟨e, he, h'⟩ => ⟨e, h he, h'⟩) x y hxy

/-- The vertex is joined to the boundary. -/
def Att (x : V) : Prop := ∃ k, Joined N Set.univ x (N.bd k)

omit [CommRing K] [DecidableEq V] in
theorem Att.of_joined {x y : V} (h : Joined N Set.univ x y) (hx : Att N x) : Att N y := by
  obtain ⟨k, hk⟩ := hx
  exact ⟨k, (h.symm _ _).trans _ _ _ hk⟩

/-- The product of the operators `1 + w(e) D e` of a list of edges. -/
def edges : List E → Module.End K (ExteriorAlgebra K (State K V))
  | [] => 1
  | e :: L => edges L * (1 + N.wt e • D K (N.src e) (N.tgt e))

theorem edges_cons (e : E) (L : List E) (z : ExteriorAlgebra K (State K V)) :
    edges N (e :: L) z = edges N L z + N.wt e • edges N L (D K (N.src e) (N.tgt e) z) := by
  rw [← map_smul, ← map_add]; rfl

/-- The idempotent map `f` represents the partition of the vertices by the edges in `S`. A vertex on the
boundary is represented by a vertex on the boundary. -/
structure IsPart (S : Set E) (f : V → V) : Prop where
  idem : ∀ x, f (f x) = f x
  edge : ∀ e ∈ S, f (N.src e) = f (N.tgt e)
  joined : ∀ x, Joined N S x (f x)
  bd : ∀ k, f (N.bd k) ∈ Set.range N.bd
  stray : ∀ x, ¬ Att N x → f x = x

variable {N} {S : Set E} {f : V → V}

omit [CommRing K] [DecidableEq V] in
theorem isPart_id : IsPart N ∅ id :=
  ⟨fun _ => rfl, fun _ h => absurd h (Set.notMem_empty _), fun _ => Relation.EqvGen.refl _,
    fun k => ⟨k, rfl⟩, fun _ _ => rfl⟩

omit [CommRing K] [DecidableEq V] in
theorem IsPart.att (h : IsPart N S f) {x : V} : Att N (f x) ↔ Att N x :=
  ⟨fun h' => h'.of_joined N ((h.joined x).mono N (Set.subset_univ _) |>.symm _ _),
    fun h' => h'.of_joined N ((h.joined x).mono N (Set.subset_univ _))⟩

omit [CommRing K] in
theorem IsPart.join (h : IsPart N S f) {e : E} (he : Att N (N.src e)) {x y : V}
    (hxy : (x = N.src e ∧ y = N.tgt e) ∨ (x = N.tgt e ∧ y = N.src e))
    (hb : f x ∈ Set.range N.bd → f y ∈ Set.range N.bd) :
    IsPart N (insert e S) (Response.join f (f x) (f y)) where
  idem z := by
    by_cases hne : f x = f y
    · have : ∀ z, Response.join f (f x) (f y) z = f z := fun z => by
        rw [Response.join]; split_ifs with h'
        · rw [h', hne]
        · rfl
      rw [this, this, h.idem]
    · exact join_idem h.idem (h.idem y) hne z
  edge e' he' := by
    have h1 : ∀ z w, f z = f w → Response.join f (f x) (f y) z = Response.join f (f x) (f y) w :=
      fun z w h' => by rw [Response.join, Response.join, h']
    rcases Set.mem_insert_iff.mp he' with rfl | he'
    · have h2 : Response.join f (f x) (f y) x = Response.join f (f x) (f y) y := by
        rw [Response.join, Response.join, if_pos rfl, ite_self]
      rcases hxy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact h2
      · exact h2.symm
    · exact h1 _ _ (h.edge e' he')
  joined z := by
    have hS : S ⊆ insert e S := Set.subset_insert _ _
    have h1 : Joined N (insert e S) x y := by
      have : Joined N (insert e S) (N.src e) (N.tgt e) :=
        Relation.EqvGen.rel _ _ ⟨e, Set.mem_insert _ _, rfl, rfl⟩
      rcases hxy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact this
      · exact this.symm _ _
    have h2 := (h.joined z).mono N hS
    rw [Response.join]; split_ifs with h'
    · rw [h'] at h2
      exact ((h2.trans _ _ _ (((h.joined x).mono N hS).symm _ _)).trans _ _ _ h1).trans _ _ _
        ((h.joined y).mono N hS)
    · exact h2
  bd k := by
    rw [Response.join]; split_ifs with h'
    · exact hb (h' ▸ h.bd k)
    · exact h.bd k
  stray z hz := by
    rw [Response.join, h.stray z hz, if_neg]
    rintro rfl
    refine hz (h.att.mpr ?_)
    have h3 : Joined N Set.univ (N.src e) (N.tgt e) := Relation.EqvGen.rel _ _ ⟨e, trivial, rfl, rfl⟩
    rcases hxy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact he
    · exact he.of_joined N h3

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- The elimination of the interior vertices. -/
def red (N : Net K (Fin (n + 1)) V E) (θ : V → Module.Dual K (State K V)) (li : List V) :
    ExteriorAlgebra K (State K V) →ₗ[K] ExteriorAlgebra K (State K (Fin (n + 1))) :=
  (map (bdr N.bd)).toLinearMap ∘ₗ elim θ li

variable (N) in
/-- The data of the elimination: a list of the interior vertices, and for each interior vertex its
current if it is joined to the boundary, or its voltage. -/
structure IsElim (θ : V → Module.Dual K (State K V)) (li : List V) : Prop where
  bd_inj : Function.Injective N.bd
  nodup : li.Nodup
  mem : ∀ x, x ∈ li ↔ x ∉ Set.range N.bd
  att : ∀ x ∈ li, Att N x → θ x = curr K x
  stray : ∀ x ∈ li, ¬ Att N x → θ x = volt K x

variable (N) in
/-- The sets of edges of the network do not join interlaced pairs of boundary vertices. -/
def IsNoncrossing : Prop := ∀ (S : Set E) (f : V → V), (∀ e ∈ S, f (N.src e) = f (N.tgt e)) →
  (∀ x, Joined N S x (f x)) → ∀ a b c d, a < b → b < c → c < d →
    f (N.bd a) = f (N.bd c) → f (N.bd b) = f (N.bd d) → f (N.bd a) = f (N.bd b)

variable {θ : V → Module.Dual K (State K V)} {li : List V}

variable (N li) in
/-- All vertices, the interior vertices first. -/
def verts : List V := li ++ (List.finRange (n + 1)).map N.bd

omit [DecidableEq V] [LinearOrder K] [IsStrictOrderedRing K] in
theorem IsElim.verts_nodup (h : IsElim N θ li) : (verts N li).Nodup :=
  List.nodup_append.mpr ⟨h.nodup, (List.nodup_finRange _).map h.bd_inj, fun a ha b hb hab => by
    obtain ⟨k, _, rfl⟩ := List.mem_map.mp hb
    exact (h.mem a).mp ha ⟨k, hab.symm⟩⟩

omit [DecidableEq V] [LinearOrder K] [IsStrictOrderedRing K] in
theorem IsElim.mem_verts (h : IsElim N θ li) (x : V) : x ∈ verts N li := by
  refine List.mem_append.mpr ?_
  by_cases hx : x ∈ Set.range N.bd
  · obtain ⟨k, rfl⟩ := hx
    exact Or.inr (List.mem_map_of_mem (List.mem_finRange k))
  · exact Or.inl ((h.mem x).mpr hx)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The vector of a partition that joins every attached vertex to the boundary. -/
theorem red_can (h : IsElim N θ li) (hf : IsPart N S f) (ha : ∀ x, Att N x → f x ∈ Set.range N.bd)
    {g : Fin (n + 1) → Fin (n + 1)} (hg : ∀ k, f (N.bd k) = N.bd (g k)) :
    red N θ li (can K f (verts N li) (bas K (verts N li)))
      = can K g (List.finRange (n + 1)) (base K n) := by
  rw [verts, can_append]
  refine (red_can_aux hf.bd h.nodup (fun x hx => (h.mem x).mp hx) (fun x hx => ?_) fun x hx => ?_).trans ?_
  · by_cases hx' : Att N x
    · exact Or.inl ⟨h.att x hx hx', ha x hx'⟩
    · exact Or.inr ⟨h.stray x hx hx', hf.stray x hx'⟩
  · obtain ⟨k, _, rfl⟩ := List.mem_map.mp hx
    exact ⟨k, rfl⟩
  · rw [map_can h.bd_inj hg, map_bas h.bd_inj, bas_finRange]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- A partition with a class of attached vertices away from the boundary contributes zero. -/
theorem red_can_eq_zero (h : IsElim N θ li) (hf : IsPart N S f) {x : V} (hx : Att N x)
    (hfx : f x ∉ Set.range N.bd) (l l' : List V) : red N θ li (can K f l (bas K l')) = 0 := by
  have := elim_can_eq_zero (R := K) (θ := θ) hf.idem h.nodup (x₀ := f x) (hf.idem x) ((h.mem _).mpr hfx)
    (fun y hy => ?_) (l := l) (l' := l')
  · rw [red, LinearMap.comp_apply, this, map_zero]
  · have hyi : y ∈ li := (h.mem y).mpr fun ⟨k, hk⟩ => hfx (hy ▸ hk ▸ hf.bd k)
    exact ⟨hyi, h.att y hyi (hf.att.mp (hy ▸ hf.att.mpr hx))⟩

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem D_can (h : IsElim N θ li) (hf : IsPart N S f) (a b : V) :
    D K a b (can K f (verts N li) (bas K (verts N li)))
      = if f a = f b then 0 else can K (join f (f a) (f b)) (verts N li) (bas K (verts N li)) := by
  rw [(kill_can (f := f) _ (h.mem_verts a)).D_congr (kill_can (f := f) _ (h.mem_verts b))]
  split_ifs with h'
  · rw [h']; exact (Kill.refl _ _).D_eq_zero
  · rw [← can_join (R := K) (hf.idem a) (hf.idem b) h' h.verts_nodup (h.mem_verts _)]; rfl

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The operator of an edge between different classes. -/
theorem exists_join (h : IsElim N θ li) (hf : IsPart N S f) {e : E} (he : Att N (N.src e))
    (hne : f (N.src e) ≠ f (N.tgt e)) : ∃ x y, ((x = N.src e ∧ y = N.tgt e) ∨ (x = N.tgt e ∧ y = N.src e)) ∧
      (f x ∈ Set.range N.bd → f y ∈ Set.range N.bd) ∧ IsPart N (insert e S) (join f (f x) (f y)) ∧
      D K (N.src e) (N.tgt e) (can K f (verts N li) (bas K (verts N li)))
        = can K (join f (f x) (f y)) (verts N li) (bas K (verts N li)) := by
  by_cases hb : f (N.src e) ∈ Set.range N.bd → f (N.tgt e) ∈ Set.range N.bd
  · exact ⟨_, _, Or.inl ⟨rfl, rfl⟩, hb, hf.join he (Or.inl ⟨rfl, rfl⟩) hb, by
      rw [D_can h hf, if_neg hne]⟩
  · have hb' : f (N.tgt e) ∈ Set.range N.bd → f (N.src e) ∈ Set.range N.bd := fun _ => by
      by_contra h'; exact hb fun h'' => absurd h'' h'
    exact ⟨_, _, Or.inr ⟨rfl, rfl⟩, hb', hf.join he (Or.inr ⟨rfl, rfl⟩) hb', by
      rw [D_symm, D_can h hf, if_neg hne.symm]⟩

/-- **The expansion is good.** -/
theorem good_red (hpos : ∀ a : K, 0 < a → IsUnit a) (h : IsElim N θ li) (hN : IsNoncrossing N) :
    ∀ (L : List E), (∀ e ∈ L, Att N (N.src e) ∧ 0 ≤ N.wt e) → ∀ (S : Set E) (f : V → V), IsPart N S f →
      Good (red N θ li (edges N L (can K f (verts N li) (bas K (verts N li)))))
  | [], _, S, f, hf => by
    change Good (red N θ li (can K f (verts N li) (bas K (verts N li))))
    by_cases ha : ∀ x, Att N x → f x ∈ Set.range N.bd
    · choose g hg using hf.bd
      rw [red_can h hf ha fun k => (hg k).symm]
      refine good_can hpos (List.nodup_finRange _) List.mem_finRange _ g (Nat.lt_succ_self _)
        (fun k => h.bd_inj ?_) fun a b c d h1 h2 h3 h4 h5 => h.bd_inj ?_
      · rw [hg, hg, hf.idem]
      · rw [hg, hg]
        exact hN S f hf.edge hf.joined a b c d h1 h2 h3 (by rw [← hg, ← hg, h4]) (by rw [← hg, ← hg, h5])
    · push_neg at ha
      obtain ⟨x, hx, hfx⟩ := ha
      rw [red_can_eq_zero h hf hx hfx]; exact good_zero
  | e :: L, hL, S, f, hf => by
    have ih := good_red hpos h hN L fun e' he' => hL e' (List.mem_cons_of_mem _ he')
    obtain ⟨h1, h2⟩ := hL e List.mem_cons_self
    rw [edges_cons, map_add, map_smul]
    refine (ih S f hf).add (Good.smul ?_ h2)
    by_cases hne : f (N.src e) = f (N.tgt e)
    · rw [D_can h hf, if_pos hne, map_zero, map_zero]; exact good_zero
    · obtain ⟨x, y, _, _, hj, he⟩ := exists_join h hf h1 hne
      rw [he]; exact ih _ _ hj

/-- A good vector plus a positive multiple of the vector of the empty network. -/
def Big (x : ExteriorAlgebra K (State K (Fin (n + 1)))) : Prop :=
  ∃ c : K, 0 < c ∧ ∃ y, Good y ∧ x = c • base K n + y

theorem Big.add {x y : ExteriorAlgebra K (State K (Fin (n + 1)))} (hx : Big x) (hy : Good y) :
    Big (x + y) := by
  obtain ⟨c, hc, z, hz, rfl⟩ := hx
  exact ⟨c, hc, z + y, hz.add hy, add_assoc _ _ _⟩

theorem Big.smul {x : ExteriorAlgebra K (State K (Fin (n + 1)))} (hx : Big x) {t : K} (ht : 0 < t) :
    Big (t • x) := by
  obtain ⟨c, hc, z, hz, rfl⟩ := hx
  exact ⟨t * c, mul_pos ht hc, t • z, hz.smul ht.le, by rw [smul_add, smul_smul]⟩

/-- **The empty network has a positive coefficient in the expansion.** The edges are added one after
the other, except those that join two classes with a boundary vertex. In the end every attached vertex is
joined to exactly one boundary vertex. -/
theorem big_red (hpos : ∀ a : K, 0 < a → IsUnit a) (h : IsElim N θ li) (hN : IsNoncrossing N) :
    ∀ (L : List E), (∀ e ∈ L, Att N (N.src e) ∧ 0 < N.wt e) → ∀ (S : Set E) (f : V → V), IsPart N S f →
      (∀ k, f (N.bd k) = N.bd k) → (∀ e, Att N (N.src e) → e ∈ L ∨ f (N.src e) = f (N.tgt e) ∨
        (f (N.src e) ∈ Set.range N.bd ∧ f (N.tgt e) ∈ Set.range N.bd)) →
      Big (red N θ li (edges N L (can K f (verts N li) (bas K (verts N li)))))
  | [], _, S, f, hf, hb, he => by
    have hedge : ∀ x y, Joined N Set.univ x y → Att N x → (f x ∈ Set.range N.bd ↔ f y ∈ Set.range N.bd) := by
      intro x y hxy
      induction hxy with
      | rel x y hxy =>
        obtain ⟨e, _, rfl, rfl⟩ := hxy
        intro hx
        rcases (he e hx).resolve_left List.not_mem_nil with h' | h'
        · rw [h']
        · exact iff_of_true h'.1 h'.2
      | refl x => exact fun _ => Iff.rfl
      | symm x y hxy ih => exact fun hy => (ih (hy.of_joined N (hxy.symm _ _))).symm
      | trans x y z hxy _ ih1 ih2 => exact fun hx => (ih1 hx).trans (ih2 (hx.of_joined N hxy))
    have ha : ∀ x, Att N x → f x ∈ Set.range N.bd := fun x hx => by
      obtain ⟨k, hk⟩ := id hx
      exact (hedge _ _ hk hx).mpr (hf.bd k)
    refine ⟨1, one_pos, 0, good_zero, ?_⟩
    have hid : ∀ l : List (Fin (n + 1)), can K id l = 1 := fun l => by
      induction l with
      | nil => rfl
      | cons x l ih => rw [can_cons, ih, Response.E, if_pos (id_eq x), one_mul]
    rw [one_smul, add_zero]
    refine (red_can h hf ha (g := id) hb).trans ?_
    rw [hid]; rfl
  | e :: L, hL, S, f, hf, hb, he => by
    have hL' : ∀ e' ∈ L, Att N (N.src e') ∧ 0 < N.wt e' := fun e' he' => hL e' (List.mem_cons_of_mem _ he')
    have ih := big_red hpos h hN L hL'
    have ihg := good_red hpos h hN L fun e' he' => ⟨(hL' e' he').1, (hL' e' he').2.le⟩
    obtain ⟨h1, h2⟩ := hL e List.mem_cons_self
    rw [edges_cons, map_add, map_smul]
    have hskip : (f (N.src e) = f (N.tgt e) ∨
        (f (N.src e) ∈ Set.range N.bd ∧ f (N.tgt e) ∈ Set.range N.bd)) →
        Big (red N θ li (edges N L (can K f (verts N li) (bas K (verts N li))))) := fun h' =>
      ih S f hf hb fun e' he' => (he e' he').elim (fun h'' => (List.mem_cons.mp h'').elim
        (fun h3 => Or.inr (h3 ▸ h')) Or.inl) Or.inr
    by_cases hne : f (N.src e) = f (N.tgt e)
    · rw [D_can h hf, if_pos hne, map_zero, map_zero, smul_zero, add_zero]
      exact hskip (Or.inl hne)
    · obtain ⟨x, y, hxy, hr, hj, hD⟩ := exists_join h hf h1 hne
      rw [hD]
      by_cases hx : f x ∈ Set.range N.bd
      · refine (hskip (Or.inr ?_)).add ((ihg _ _ hj).smul h2.le)
        rcases hxy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact ⟨hx, hr hx⟩
        · exact ⟨hr hx, hx⟩
      · rw [add_comm]
        refine ((ih _ _ hj (fun k => ?_) fun e' he' => ?_).smul h2).add (ihg _ _ hf)
        · rw [join, hb, if_neg]; exact fun h' => hx ⟨k, h'⟩
        · by_cases hee : e' = e
          · exact Or.inr (Or.inl (hee ▸ hj.edge e (Set.mem_insert _ _)))
          rcases he e' he' with h' | h' | h'
          · exact Or.inl ((List.mem_cons.mp h').resolve_left hee)
          · exact Or.inr (Or.inl (by rw [join, join, h']))
          · refine Or.inr (Or.inr ?_)
            rw [join, join, if_neg fun h'' : f (N.src e') = f x => hx (h'' ▸ h'.1),
              if_neg fun h'' : f (N.tgt e') = f x => hx (h'' ▸ h'.2)]
            exact h'

end Expansion

end MathlibExt.Electrical.Response
