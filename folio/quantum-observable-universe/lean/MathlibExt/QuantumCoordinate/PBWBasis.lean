import MathlibExt.QuantumCoordinate.BraidOperators
import MathlibExt.PBWCrystal.Saito

/-!
# The PBW basis of `U_q^-` over a commutative ring

`ppBasis`: the PBW monomials of a reduced word of the longest element are a basis of `U_q^-(C)`, for `C` of finite type `A` to `F`.

*Idea.* The span does not depend on the word (`span_congr`): a braid move replaces a factor of rank two, and there both PBW families span the same
space. The word can thus be chosen to begin with a given letter `i`, and the span is stable under multiplication by `F_i`. Independence is
`PP_independent` in `MathlibExt/PBWCrystal/PBWIndependence.lean`.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 40.2.1
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset Submodule UqMinus
open QuantumWeight.PBWCrystal.Lusztig (Laced UqG PP Lab braidData ι wtl)
open QuantumWeight.PBWCrystal.Weyl (Braid Move Red Long PosDef)

variable {I : Type*} [Fintype I] [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ}

omit [Fintype I] [DecidableEq I] in
theorem cong_top {U : Type*} [AddCommGroup U] [Module K U] {L : Submodule (⊤ : Subring K) U} {x y : U} (hx : x ∈ L) (hy : y ∈ L) :
    Cong q L x y :=
  ⟨((q⁻¹ : Kˣ) : K) • (x - y), L.smul_mem (⟨((q⁻¹ : Kˣ) : K), trivial⟩ : (⊤ : Subring K)) (sub_mem hx hy), by
    rw [smul_smul, Units.mul_inv, one_smul]; abel⟩

omit [Fintype I] [DecidableEq I] in
theorem latt_top {U J : Type*} [AddCommGroup U] [Module K U] {B : J → U} (h : span K (Set.range B) = ⊤) : latt (⊤ : Subring K) B = ⊤ := by
  refine top_unique fun x _ => ?_
  have hx : x ∈ span K (Set.range B) := h ▸ mem_top
  induction hx using span_induction with
  | mem x hx => exact subset_span hx
  | zero => exact zero_mem _
  | add x y _ _ hx hy => exact add_mem (hx mem_top) (hy mem_top)
  | smul c x _ hx => exact (latt (⊤ : Subring K) B).smul_mem (⟨c, trivial⟩ : (⊤ : Subring K)) (hx mem_top)

variable (hC : Laced C) (G : Gen q)

omit [Fintype I] in
/-- The span of the PBW monomials of a word does not change under braid moves. -/
theorem lat_braid {l m : List I} (h : Braid C l m) :
    (braidData hC G.good).lat (⊤ : Subring K) l = (braidData hC G.good).lat (⊤ : Subring K) m := by
  have three : ∀ (u v : List I) {i j : I}, C.A i j = -1 → C.A j i = -1 → (braidData hC G.good).lat (⊤ : Subring K) (u ++ [j, i, j] ++ v) =
      (braidData hC G.good).lat (⊤ : Subring K) (u ++ [i, j, i] ++ v) := by
    intro u v i j h h'
    have hu := (G.i (C := C) i).int
    have e := latt_top (A2.coords hu).spans
    have e' := latt_top (A2.coords' hu).spans
    exact ((braidData hC G.good).move_A2_of h h' (e'.trans e.symm) (fun c => cong_top (e ▸ mem_top) (e ▸ mem_top)) u v).1
  have four : ∀ (u v : List I) {i j : I}, C.A i j = -1 → C.A j i = -2 → (braidData hC G.good).lat (⊤ : Subring K) (u ++ [j, i, j, i] ++ v) =
      (braidData hC G.good).lat (⊤ : Subring K) (u ++ [i, j, i, j] ++ v) := by
    intro u v i j h h'
    have hu := (G.i (C := C) j).int
    have hu2 := ((G.i (C := C) j).pow (d := 2) (by norm_num)).int
    have e := latt_top (B2.coords hu hu2).spans
    have e' := latt_top (B2.coords' hu hu2).spans
    exact ((braidData hC G.good).move_B2_of h h' (e'.trans e.symm) (fun c => cong_top (e ▸ mem_top) (e ▸ mem_top)) u v).1
  induction h with
  | refl => rfl
  | tail _ h ih =>
    rw [ih]
    cases h with
    | two u v i j hij h => exact ((braidData hC G.good).move_A1 hij h (Lusztig.zero_symm h) u v).1.symm
    | three u v i j h h' => exact (three u v h h').symm
    | four u v i j h h' => exact (four u v h h').symm
    | four' u v i j h h' => exact four u v h h'
    | six u v i j h h' => rcases hC.entry j i (Lusztig.ne_of h' (by norm_num)) with h1 | h1 | ⟨h1, -⟩ <;> omega
    | six' u v i j h h' => rcases hC.entry j i (Lusztig.ne_of h' (by norm_num)) with h1 | h1 | ⟨h1, -⟩ <;> omega

local notation "𝐅" => UqMinus.F C q
local notation "𝐏" => fun x => PP hC (Gen.good (C := C) G) x

variable (H : PosDef C)
include H

omit [Fintype I] [DecidableEq I] H in
include G in
theorem int_unit (i : I) (n : ℕ) : IsUnit (qInt (q ^ C.d i) (n + 1)) := (G.i i).int n

/-- The span of the PBW monomials, in `U_q^-` and in the quantum group. -/
theorem mem_span_iff {w : List I} (hw : Red C w) (u : UqMinus C q) :
    u ∈ span K (Set.range fun x : Lab w => 𝐏 x.1) ↔ ι C q (rr C q) u ∈ (braidData hC G.good).lat (⊤ : Subring K) w := by
  constructor
  · intro h
    induction h using span_induction with
    | mem u hu =>
      obtain ⟨x, rfl⟩ := hu
      simp only
      rw [Lusztig.ι_PP hC G.good H (by rw [x.2]; exact hw)]
      exact subset_span ⟨x.1, x.2, rfl⟩
    | zero => rw [map_zero]; exact zero_mem _
    | add u v _ _ hu hv => rw [map_add]; exact add_mem hu hv
    | smul c u _ hu => rw [map_smul]; exact ((braidData hC G.good).lat (⊤ : Subring K) w).smul_mem (⟨c, trivial⟩ : (⊤ : Subring K)) hu
  · intro h
    have key : ∀ z ∈ (braidData hC G.good).lat (⊤ : Subring K) w, ∃ u ∈ span K (Set.range fun x : Lab w => 𝐏 x.1), ι C q (rr C q) u = z := by
      intro z hz
      induction hz using span_induction with
      | mem z hz =>
        obtain ⟨l, hl, rfl⟩ := hz
        exact ⟨_, subset_span ⟨⟨l, hl⟩, rfl⟩, Lusztig.ι_PP hC G.good H (by rw [hl]; exact hw)⟩
      | zero => exact ⟨0, zero_mem _, map_zero _⟩
      | add u v _ _ hu hv =>
        obtain ⟨a, ha, rfl⟩ := hu; obtain ⟨b, hb, rfl⟩ := hv
        exact ⟨a + b, add_mem ha hb, map_add _ _ _⟩
      | smul c u _ hu =>
        obtain ⟨a, ha, rfl⟩ := hu
        exact ⟨c.1 • a, smul_mem _ _ ha, map_smul _ _ _⟩
    obtain ⟨v, hv, e⟩ := key _ h
    rwa [← Lusztig.ι_injective (rr C q) hC e]

theorem span_congr {w m : List I} (hw : Long C w) (hm : Long C m) :
    span K (Set.range fun x : Lab w => 𝐏 x.1) = span K (Set.range fun x : Lab m => 𝐏 x.1) := by
  ext u; rw [mem_span_iff hC G H hw.1, mem_span_iff hC G H hm.1, lat_braid hC G (H.long_braid hw hm)]

/-- **The PBW monomials of a reduced word of the longest element span `U_q^-`**, over any commutative ring in which `q − q⁻¹` and the
quantum integers are units. -/
theorem PP_span {w : List I} (hw : Long C w) : span K (Set.range fun x : Lab w => 𝐏 x.1) = ⊤ := by
  let x₀ : Lab w := ⟨w.map fun i => (i, 0), by rw [List.map_map]; exact List.map_id w⟩
  have hx₀ : ∀ p ∈ x₀.1, p.2 = 0 := by
    intro p hp
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp; rfl
  refine top_of_stable C q _ (subset_span ⟨x₀, Lusztig.PP_zero H _ (by rw [x₀.2]; exact hw.1) hx₀⟩) fun i u hu => ?_
  obtain ⟨m, hm⟩ := H.exists_long (u := [i]) (H.red_snoc (l := []).2 ⟨Weyl.red_nil, PosDef.e_nonneg i⟩)
  have hm : Long C (i :: m) := hm
  rw [span_congr hC G H hw hm] at hu ⊢
  induction hu using span_induction with
  | mem v hv =>
    obtain ⟨⟨x, hx⟩, rfl⟩ := hv
    obtain ⟨p, t, rfl, h3, rfl⟩ := List.map_eq_cons_iff.1 hx
    obtain ⟨a, n⟩ := p
    simp only at h3; subst h3
    obtain ⟨y, -, -, h2⟩ := Lusztig.PP_cons hC G.good H (int_unit G) hm.1
    have h3 : 𝐅 a * 𝐏 ((a, n) :: t) = qInt (q ^ C.d a) (n + 1) • 𝐏 ((a, n + 1) :: t) := by
      simp only
      rw [h2, h2, ← mul_assoc, ← qInt_smul_dp (int_unit G a), smul_mul_assoc]
    change 𝐅 a * 𝐏 ((a, n) :: t) ∈ _
    rw [h3]
    exact smul_mem _ _ (subset_span ⟨⟨_, rfl⟩, rfl⟩)
  | zero => simp
  | add s t _ _ hs ht => rw [mul_add]; exact add_mem hs ht
  | smul c s _ hs => rw [mul_smul_comm]; exact smul_mem _ c hs

/-- The PBW basis. -/
noncomputable def ppBasis {w : List I} (hw : Long C w) : Module.Basis (Lab w) K (UqMinus C q) :=
  .mk (Lusztig.PP_independent hC G.good H (int_unit G) w hw.1) (PP_span hC G H hw).ge

theorem ppBasis_apply {w : List I} (hw : Long C w) (x : Lab w) : ppBasis hC G H hw x = PP hC G.good x.1 := by simp [ppBasis]

end MathlibExt.QuantumCoordinate
