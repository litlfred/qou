import MathlibExt.DGBimodule.HomAllPost
import MathlibExt.DGBimodule.DualCpx
import MathlibExt.DGBimodule.RigidSame

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Left linear maps out of a tensor product over the algebra

`P` is a bounded above complex of bimodules with projective terms. The tensor products `P ⊗ N` are over `L`.

* `homLeftBal_isQuasiIso`: if `Hom (N, Y) → Hom (N, Y')` is a quasi-isomorphism, so is `Hom_L (P ⊗ N, Y) → Hom_L (P ⊗ N, Y')`.
* `outerBal`: the map from the complex of bimodule maps `P → F ⊗ F` to `Hom_L (P ⊗ F^*, F)`.
* `outerBal_isQuasiIso`: it is a quasi-isomorphism if `F ⊗ F → Hom (F^*, F)` is one.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L} {P N Y Y' : Bi 𝓛} (hL : IsInternal 𝓛)

/-- **`Hom_L (P ⊗ N, Y) → Hom_L (P ⊗ N, Y')` is a quasi-isomorphism** if `Hom (N, Y) → Hom (N, Y')` is one. -/
theorem homLeftBal_isQuasiIso (hP : Projective P) (hb : P.BoundedAbove) {f : BiCpx.Hom Y Y'}
    (hθ : (homAllPost hL N f).IsQuasiIso) :
    (homLeftPost hL (balTen P N hL) f).IsQuasiIso := by
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i ψ hψ hd => ?_) fun i ψ hψ hd hz => ?_
  · obtain ⟨φ, a1, a2, a3, χ, b1, b2⟩ := bal_surj hL hP hb hθ (hl_isMap (m := i.1) (k := i.2) hL hψ)
      ((hl_cocycle (m := i.1) (k := i.2) hL hψ).1 hd)
    obtain ⟨ψ₀, c1, c2⟩ := exists_unc hL a1 a2
    have h1 := hlMk_mem hL (mem_hlGr c1)
    refine ⟨hlMk hL ψ₀ (mem_hlGr c1), (hl_cocycle hL h1).2 ((cur_cocycle hL a2 fun p n => (c2 p n).symm).1 a3), ?_⟩
    obtain ⟨w, hw⟩ := (hl_coboundary (m := i.1) (k := i.2) hL (sub_mem hψ ((homLeftPost hL _ f).mem h1))).2 ⟨χ, b1, fun x =>
      LinearMap.congr_fun (bt_ext (f := hlVal ψ - f.f ∘ₗ ψ₀) (g := Y'.d ∘ₗ χ + (eps i.1 : R) • χ ∘ₗ (balTen P N hL).d)
        fun p n => sub_eq_of_eq_add' ((b2 p n).trans (congrArg (· + _) (congrArg f.f (c2 p n).symm)))) x⟩
    exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩
  · obtain ⟨χ, a1, a2⟩ := (hl_coboundary (m := i.1) (k := i.2) hL ((homLeftPost hL _ f).mem hψ)).1 hz
    obtain ⟨φ, b1, b2, b3⟩ := exists_cur hL (hl_isMap (m := i.1) (k := i.2) hL hψ)
    obtain ⟨η, c1, c2, c3⟩ := bal_inj hL hP hb hθ b1 b2 ((cur_cocycle hL b2 b3).2
      ((hl_cocycle (m := i.1) (k := i.2) hL hψ).1 hd)) a1 fun p n => (congrArg f.f (b3 p n)).trans (a2 _)
    obtain ⟨ω, d1, d2⟩ := exists_unc hL c1 c2
    refine (hl_coboundary (m := i.1) (k := i.2) hL hψ).2 ⟨ω, d1, fun x =>
      LinearMap.congr_fun (bt_ext (f := hlVal ψ) (g := Y.d ∘ₗ ω + (eps i.1 : R) • ω ∘ₗ (balTen P N hL).d) fun p n => ?_) x⟩
    refine (b3 p n).symm.trans ((congrArg (fun z => haVal z n) (c3 p)).trans ?_)
    exact cur_coboundary hL c2 (fun p n => (d2 p n).symm) p n

variable {P F : Bi 𝓛} {hL : IsInternal 𝓛}

theorem homVal_outer (Φ : (homOuter P F hL).X) : OuterLinear P F (homVal Φ) := by
  refine induction (homOuter P F hL).internal (p := fun Φ => OuterLinear P F (homVal Φ)) ?_ ?_ (fun i Φ h => h.1) Φ
  · exact ⟨fun a x => (map_zero _).symm, fun a x => (map_zero _).symm⟩
  · intro x y hx hy
    exact ⟨fun a p => (congrArg₂ (· + ·) (hx.1 a p) (hy.1 a p)).trans (map_add _ _ _).symm, fun a p =>
      (congrArg₂ (· + ·) (hx.2 a p) (hy.2 a p)).trans (map_add _ _ _).symm⟩

/-- The left linear map `p ⊗ n ↦ (n(y) x)` for `Φ(p) = x ⊗ y`. -/
def obFun (Φ : (homOuter P F hL).X) : (balTen P (dualCpx F hL) hL).X →ₗ[R] F.X :=
  btLift hL (evFun F hL ∘ₗ homVal Φ) fun b p n => by
    exact (congrArg (fun z => evFun F hL z n) ((homVal_outer Φ).2 (op b) p)).trans
      (LinearMap.congr_fun (congrArg haVal ((evTen F hL).right (op b) (homVal Φ p))) n)

theorem obFun_bt (Φ : (homOuter P F hL).X) (p : P.X) (n : (dualCpx F hL).X) :
    obFun Φ (bt hL p n) = evFun F hL (homVal Φ p) n := rfl

theorem obFun_mem {i : ℤ × G} {Φ : (homOuter P F hL).X} (h : Φ ∈ (homOuter P F hL).gr i) :
    obFun Φ ∈ hlGr (balTen P (dualCpx F hL) hL) F i := by
  refine ⟨fun a x => LinearMap.congr_fun (bt_ext (f := obFun Φ ∘ₗ Algebra.lsmul R R (balTen P (dualCpx F hL) hL).X a)
    (g := Algebra.lsmul R R F.X a ∘ₗ obFun Φ) fun p n => ?_) x, fun p l x hx => ?_⟩
  · change evFun F hL (homVal Φ (a • p)) n = a • evFun F hL (homVal Φ p) n
    exact (congrArg (fun z => evFun F hL z n) ((homVal_outer Φ).1 a p)).trans
      (LinearMap.congr_fun (congrArg haVal ((evTen F hL).left a (homVal Φ p))) n)
  · refine balTen_induction (K := F.gr (p + i.1, l + i.2)) (fun a b hab x hx n hn => ?_) hx
    have := evFun_bideg (h.2 a x hx) _ _ n hn
    rw [Prod.ext_iff] at hab
    have e1 : a.1 + b.1 = p := hab.1
    have e2 : a.2 + b.2 = l := hab.2
    rwa [show b.1 + (a + i).1 = p + i.1 by change b.1 + (a.1 + i.1) = _; rw [← e1]; ring,
      show b.2 + (a + i).2 = l + i.2 by change b.2 + (a.2 + i.2) = _; rw [← e2]; abel] at this

theorem obFun_d {i : ℤ × G} {Φ : (homOuter P F hL).X} (h : Φ ∈ (homOuter P F hL).gr i) :
    obFun ((homOuter P F hL).d Φ) = hlD (balTen P (dualCpx F hL) hL) F (obFun Φ) := by
  refine bt_ext fun p n => ?_
  obtain ⟨m, g⟩ := i
  obtain ⟨a1, a2⟩ := (mem_homGr hL).1 h
  rw [hlD_deg (obFun_mem h).2, bt_d, map_add, obFun_bt, obFun_bt, obFun_bt, obFun_bt, hom_d_eq hL h, map_sub, map_smul]
  have key : evFun F hL (tenD F F (homVal Φ p)) n = F.d (evFun F hL (homVal Φ p) n) -
      (eps m : R) • evFun F hL (homVal Φ (P.sgn p)) ((dualCpx F hL).d n) :=
    (congrArg (fun z => haVal z n) ((evTen F hL).comm (homVal Φ p))).trans
      (cur_d (φ := (evTen F hL).f ∘ₗ homVal Φ) (m := m) (g := g) hL
        (fun p l x hx => (evTen F hL).mem (a2 p l x hx)) p n)
  rw [LinearMap.sub_apply, LinearMap.smul_apply, key, smul_add]; abel

variable (P F hL) in
/-- `obFun` as a linear map between the complexes. -/
def obLin : (homOuter P F hL).X →ₗ[R] (homLeft (balTen P (dualCpx F hL) hL) F hL).X where
  toFun Φ := ⟨obFun Φ, by
    refine induction (homOuter P F hL).internal
      (p := fun Φ => (obFun Φ : HLX _ F) ∈ ⨆ i, hlGr (balTen P (dualCpx F hL) hL) F i) ?_ ?_
      (fun i Φ h => Submodule.mem_iSup_of_mem i (obFun_mem h)) Φ
    · have : obFun (0 : (homOuter P F hL).X) = 0 := bt_ext fun p n => by
        rw [obFun_bt]; exact LinearMap.congr_fun (map_zero (evFun F hL)) n
      simp only [this]; exact zero_mem _
    · intro x y hx hy
      have : obFun (x + y) = obFun x + obFun y := bt_ext fun p n =>
        LinearMap.congr_fun (map_add (evFun F hL) (homVal x p) (homVal y p)) n
      simp only [this]; exact add_mem hx hy⟩
  map_add' x y := Subtype.ext (bt_ext fun p n =>
    LinearMap.congr_fun (map_add (evFun F hL) (homVal x p) (homVal y p)) n)
  map_smul' r x := Subtype.ext (bt_ext fun p n =>
    LinearMap.congr_fun (map_smul (evFun F hL) r (homVal x p)) n)

theorem evFun_inner_left (a : L) (z : TenX F F) (n : (dualCpx F hL).X) :
    evFun F hL (show TenX F F from a • (show SqX F from z)) n = evFun F hL z (op a • n) :=
  LinearMap.congr_fun (LinearMap.congr_fun (ten_ext
    (f := evFun F hL ∘ₗ (show TenX F F →ₗ[R] TenX F F from Algebra.lsmul R R (SqX F) a))
    (g := (LinearMap.lcomp R F.X (Algebra.lsmul R R (dualCpx F hL).X (op a)) ∘ₗ evFun F hL)) fun _ _ => rfl) z) n

theorem evFun_inner_right (a : Lᵐᵒᵖ) (z : TenX F F) (n : (dualCpx F hL).X) :
    evFun F hL (show TenX F F from a • (show SqX F from z)) n = a • evFun F hL z n :=
  LinearMap.congr_fun (LinearMap.congr_fun (ten_ext
    (f := evFun F hL ∘ₗ (show TenX F F →ₗ[R] TenX F F from Algebra.lsmul R R (SqX F) a))
    (g := (LinearMap.llcomp R _ F.X F.X (Algebra.lsmul R R F.X a) ∘ₗ evFun F hL)) fun _ _ =>
      LinearMap.ext fun _ => smul_comm _ _ _) z) n

/-- **From bimodule maps `P → F ⊗ F` to `Hom_L (P ⊗ F^*, F)`.** -/
def outerBal (P F : Bi 𝓛) (hL : IsInternal 𝓛) : BiCpx.Hom (homOuter P F hL) (homLeft (balTen P (dualCpx F hL) hL) F hL) where
  f := obLin P F hL
  left a Φ := Subtype.ext (bt_ext fun p n => evFun_inner_left a (homVal Φ p) n)
  right a Φ := Subtype.ext (bt_ext fun p n => evFun_inner_right a (homVal Φ p) n)
  mem h := obFun_mem h
  comm Φ := LinearMap.congr_fun (hom_ext (homOuter P F hL).internal (f := obLin P F hL ∘ₗ (homOuter P F hL).d)
    (g := (homLeft (balTen P (dualCpx F hL) hL) F hL).d ∘ₗ obLin P F hL) fun _ _ h => Subtype.ext (obFun_d h)) Φ

theorem outerBal_val (Φ : (homOuter P F hL).X) (p : P.X) (n : (dualCpx F hL).X) :
    hlVal ((outerBal P F hL).f Φ) (bt hL p n) = haVal ((evTen F hL).f (homVal Φ p)) n := rfl

/-- **The map to `Hom_L (P ⊗ F^*, F)` is a quasi-isomorphism** if `F ⊗ F → Hom (F^*, F)` is one. -/
theorem outerBal_isQuasiIso (hP : Projective P) (hb : P.BoundedAbove) (hθ : (evTen F hL).IsQuasiIso) :
    (outerBal P F hL).IsQuasiIso := by
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i ψ hψ hd => ?_) fun i Φ hΦ hd hz => ?_
  · obtain ⟨φ, a1, a2, a3, χ, b1, b2⟩ := bal_surj hL hP hb hθ (hl_isMap (m := i.1) (k := i.2) hL hψ)
      ((hl_cocycle (m := i.1) (k := i.2) hL hψ).1 hd)
    have h0 := (mem_homGr hL).2 ⟨a1, a2⟩
    have h1 := homMk_mem hL h0
    refine ⟨homMk hL φ h0, (hom_cocycle hL h1).2 a3, ?_⟩
    obtain ⟨w, hw⟩ := (hl_coboundary (m := i.1) (k := i.2) hL (sub_mem hψ ((outerBal P F hL).mem h1))).2 ⟨χ, b1, fun x =>
      LinearMap.congr_fun (bt_ext (f := hlVal ψ - hlVal ((outerBal P F hL).f (homMk hL φ h0)))
        (g := F.d ∘ₗ χ + (eps i.1 : R) • χ ∘ₗ (balTen P (dualCpx F hL) hL).d) fun p n => sub_eq_of_eq_add' (b2 p n)) x⟩
    exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩
  · obtain ⟨χ, a1, a2⟩ := (hl_coboundary (m := i.1) (k := i.2) hL ((outerBal P F hL).mem hΦ)).1 hz
    obtain ⟨b1, b2⟩ := (mem_homGr (m := i.1) (k := i.2) hL).1 hΦ
    exact (hom_coboundary (m := i.1) (k := i.2) hL hΦ).2 (bal_inj hL hP hb hθ b1 b2
      ((hom_cocycle (m := i.1) (k := i.2) hL hΦ).1 hd) a1 fun p n => (outerBal_val Φ p n).symm.trans (a2 (bt hL p n)))

end MathlibExt.DGBimodule
