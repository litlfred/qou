import MathlibExt.QuantumCoordinate.Integrable
import MathlibExt.PBWCrystal.PBWIndependence

/-!
# The braid relations on integrable modules

* `IntMod.TT`: the operator `T_{i₁} ⋯ T_{i_r}` of a word; `IntMod.TT_ρ`: `T_w (u v) = T_w(u) T_w(v)`;
* `IntMod.TT_braid`: **the operators `T_i` satisfy the braid relations on every integrable module.**

*Idea.* Let `T_w` send the generators of the vertex `x` to those of the vertex `y`. Then `T_w` is a map of quantum `sl₂`-modules from the structure of
`x` to that of `y`, and `T` commutes with maps of modules, so `T_w T_x = T_y T_w` (`TT_conj`). For `w = i j` and `w = i j i` this is the braid
relation of length three and four. The images of the generators are known from the automorphisms (`MathlibExt/PBWCrystal/LusztigBraid.lean`).

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 39.4.3
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct
open QuantumWeight.PBWCrystal.Lusztig (Gens IsUq Laced Good pp half tE tF tw UqG)
open QuantumWeight.PBWCrystal.Weyl (Braid Move)

variable {I : Type*} [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ}
variable {V : Type*} [AddCommGroup V] [Module K V]

/-- `T_natural` for equal parameters. -/
theorem IntSl2.T_natural' {q q' : Kˣ} (h : q = q') {V' : Type*} [AddCommGroup V'] [Module K V'] (S : IntSl2 q V) (S' : IntSl2 q' V')
    (G : Gen q) (G' : Gen q') (φ : V →ₗ[K] V')
    (hE : ∀ x, φ (S.E x) = S'.E (φ x)) (hF : ∀ x, φ (S.F x) = S'.F (φ x)) (hk : ∀ x, φ (S.k x) = S'.k (φ x)) (x : V) :
    φ (S.T G x) = S'.T G' (φ x) := by
  subst h; exact S.T_natural G S' φ hE hF hk x

namespace IntMod

variable (M : IntMod C q V) (G : Gen q) (hC : Laced C)

/-- `T_{i₁} ⋯ T_{i_r}`. -/
noncomputable def TT : List I → Module.End K V
  | [] => 1
  | i :: l => M.T G i * TT l

theorem TT_append (l m : List I) : M.TT G (l ++ m) = M.TT G l * M.TT G m := by
  induction l with
  | nil => simp [TT]
  | cons i l ih => rw [List.cons_append, TT, ih, TT, mul_assoc]

/-- `T_w (u v) = T_w(u) T_w(v)`. -/
theorem TT_ρ (l : List I) (u : UqG C q (rr C q)) (v : V) :
    M.TT G l (M.ρ u v) = M.ρ (Lusztig.TT hC G.good l u) (M.TT G l v) := by
  induction l with
  | nil => rfl
  | cons i l ih => rw [TT, Module.End.mul_apply, ih, M.T_ρ G hC]; rfl

theorem ρ_e (j : I) : M.ρ ((UqG.gen C q (rr C q)).e j) = M.g.e j := congrFun (congrArg Gens.e M.ρ_gen) j
theorem ρ_f (j : I) : M.ρ ((UqG.gen C q (rr C q)).f j) = M.g.f j := congrFun (congrArg Gens.f M.ρ_gen) j
theorem ρ_k (j : I) : M.ρ ((UqG.gen C q (rr C q)).k j) = M.g.k j := congrArg Units.val (congrFun (congrArg Gens.k M.ρ_gen) j)

/-- If `T_w` sends the generators of the vertex `x` to those of `y`, then `T_w T_x = T_y T_w`. -/
theorem TT_conj {l : List I} {x y : I} (hd : C.d x = C.d y)
    (he : ((UqG.gen C q (rr C q)).map (Lusztig.TT hC G.good l)).e x = (UqG.gen C q (rr C q)).e y)
    (hf : ((UqG.gen C q (rr C q)).map (Lusztig.TT hC G.good l)).f x = (UqG.gen C q (rr C q)).f y)
    (hk : ((UqG.gen C q (rr C q)).map (Lusztig.TT hC G.good l)).k x = (UqG.gen C q (rr C q)).k y) :
    M.TT G l * M.T G x = M.T G y * M.TT G l := by
  have h : ∀ {a b : UqG C q (rr C q)}, Lusztig.TT hC G.good l a = b → ∀ v, M.TT G l (M.ρ a v) = M.ρ b (M.TT G l v) :=
    fun h v => by rw [M.TT_ρ G hC, h]
  refine LinearMap.ext fun v => (M.sl G x).T_natural' (by rw [hd]) (M.sl G y) (G.i x) (G.i y) (M.TT G l) (fun v => ?_) (fun v => ?_)
    (fun v => ?_) v
  · have := h he v; rwa [ρ_e, ρ_e] at this
  · have := h hf v; rwa [ρ_f, ρ_f] at this
  · have := h (congrArg Units.val hk) v; rwa [ρ_k, ρ_k] at this

omit M in
include hC in
/-- `T_w T_i` on generators. -/
theorem map_snoc (l : List I) (i : I) : (UqG.gen C q (rr C q)).map (Lusztig.TT hC G.good (l ++ [i])) =
    tw C q i ((UqG.gen C q (rr C q)).map (Lusztig.TT hC G.good l)) := by
  rw [Lusztig.TT_append, Lusztig.map_comp, show Lusztig.TT hC G.good [i] = Lusztig.T hC G.good i from AlgHom.comp_id _, Lusztig.map_T,
    ← Lusztig.tw_map]

include hC in
theorem T_two {i j : I} (h : C.A i j = 0) : M.TT G [i, j] = M.TT G [j, i] := by
  have h0 : (UqG.gen C q (rr C q)).map (Lusztig.TT hC G.good [i]) = tw C q i (UqG.gen C q (rr C q)) := map_snoc G hC [] i
  have h1 := M.TT_conj G hC (l := [i]) (x := j) (y := j) rfl (by rw [h0]; exact Lusztig.tE_zero h) (by rw [h0]; exact Lusztig.tF_zero h)
    (by rw [h0]; simp [tw, h])
  simpa [TT] using h1

include hC in
theorem T_three {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) : M.TT G [i, j, i] = M.TT G [j, i, j] := by
  have H := UqG.isUq C q (rr C q)
  have h0 : (UqG.gen C q (rr C q)).map (Lusztig.TT hC G.good [i, j]) = tw C q j (tw C q i (UqG.gen C q (rr C q))) := by
    rw [show [i, j] = ([] ++ [i]) ++ [j] from rfl, map_snoc G hC, map_snoc G hC]; rfl
  have hd : C.d i = C.d j := by have := C.symm i j; rw [h, h'] at this; omega
  have h1 := M.TT_conj G hC (l := [i, j]) (x := i) (y := j) hd (by rw [h0]; exact Lusztig.TT_e hC H G.good h h')
    (by rw [h0]; exact Lusztig.TT_f hC H G.good h h') (by rw [h0]; exact Lusztig.TT_k H h h')
  simpa [TT, mul_assoc] using h1

include hC in
theorem T_four {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) : M.TT G [i, j, i, j] = M.TT G [j, i, j, i] := by
  have H := UqG.isUq C q (rr C q)
  have hd : C.d i = C.d j * 2 := by have := C.symm i j; rw [h, h'] at this; omega
  have h0 : (UqG.gen C q (rr C q)).map (Lusztig.TT hC G.good [i, j, i]) = tw C q i (tw C q j (tw C q i (UqG.gen C q (rr C q)))) := by
    rw [show [i, j, i] = (([] ++ [i]) ++ [j]) ++ [i] from rfl, map_snoc G hC, map_snoc G hC, map_snoc G hC]; rfl
  have h1 := M.TT_conj G hC (l := [i, j, i]) (x := j) (y := j) rfl (by rw [h0]; exact Lusztig.short_back hC H G.good h h' hd)
    (by
      rw [h0]; change Lusztig.tF C q (tw C q j (tw C q i _)) i j = _
      rw [Lusztig.tF, Lusztig.flip_tw, Lusztig.flip_tw, Lusztig.short_back hC (H.flip hC) G.good.flip h h' hd]; rfl)
    (by rw [h0]; exact (Lusztig.back_k H h h').2)
  simpa [TT, mul_assoc] using h1

include hC in
/-- **The operators `T_i` satisfy the braid relations on every integrable module.** -/
theorem TT_braid {l m : List I} (h : Braid C l m) : M.TT G l = M.TT G m := by
  induction h with
  | refl => rfl
  | tail _ h ih =>
    rw [ih]
    cases h with
    | two u v i j hij h => rw [TT_append, TT_append, TT_append, TT_append, M.T_two G hC h]
    | three u v i j h h' => rw [TT_append, TT_append, TT_append, TT_append, M.T_three G hC h h']
    | four u v i j h h' => rw [TT_append, TT_append, TT_append, TT_append, M.T_four G hC h h']
    | four' u v i j h h' => rw [TT_append, TT_append, TT_append, TT_append, M.T_four G hC h h']
    | six u v i j h h' => rcases hC.entry j i (Lusztig.ne_of h' (by norm_num)) with h1 | h1 | ⟨h1, -⟩ <;> omega
    | six' u v i j h h' => rcases hC.entry j i (Lusztig.ne_of h' (by norm_num)) with h1 | h1 | ⟨h1, -⟩ <;> omega

end IntMod

end MathlibExt.QuantumCoordinate
