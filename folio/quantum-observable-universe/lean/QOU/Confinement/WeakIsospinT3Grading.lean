/-
Copyright (c) 2026 Frederick Carl Leitner. All rights reserved.
-/
import Mathlib.Tactic

/-!
# QOU.ParticleInteractions.WeakIsospinT3Grading

## A weak-isospin (up/down-type) grading `T₃` orthogonal to the generation label

**The quark data.** A quark is an unknot strand of `B₃` (owner rulings
2026-11-20 and 2026-11-21). Positive crossings mark matter and reversing every
crossing gives the antiparticle; up-type versus down-type is the **strand
weight** `T₃ = ±½` (two-marker ruling 2026-12-03, issue #11023). The weight is
a module datum and is **imported**, not derived.

Each quark is recorded by one signed integer `κ`:

* `|κ| = n ∈ {2, 4, 6}` is the **generation label**: the crossing count of the
  quark's lepton partner, the torus link `T(2,2g)` of linking number `g`
  (electron `T(2,2)`, muon `T(2,4)`, tau `T(2,6)`). The quark strand does not
  carry these crossings;
* `sign κ = 2·T₃` is the strand weight, up-type positive.

The identifiers `signedWrithe` and `genWinding` are kept as names.

### What the grading resolves

The generation label alone is a **symmetric** function of the quark content
(`MesonFluxTubeReduction.lean`, `winding_content_not_injective`; bean
`qou-qpj9`, PR #4614): charm and strange both carry `n = 4`, so the D̄⁰ meson
`{4,2}` and the kaon `{2,4}` have the same label content. The missing datum is
a grading orthogonal to `n`, and `T₃` is that grading. The signed integer
factors as
```
      κ  =  sign(κ) · |κ|
           └──┬───┘  └┬┘
            2·T₃     generation label
```
and the sign and magnitude of an integer are independent data, so `T₃` is
orthogonal to the generation by construction: charm (`T₃ = +½`) and strange
(`T₃ = −½`) share `n = 4` and are separated
(`charm_strange_differ_T3`, `T3_orthogonal_to_generation`).

**Gell-Mann–Nishijima consistency check.** With the SM electric charges `Q`
and the left-doublet hypercharge `Y = 1/3`, the relation `Q = T₃ + Y/2` holds
for all six quarks (`gellMannNishijima`). A wrong sign or a wrong `½` would
break it. It is a consistency check of the imported weight, not a derivation
of it.

**Its width.** The relation is quantified over six quarks and collapses to
**two** distinct arithmetic rows: `Y` is constant and both `Q` and `T₃` are
functions of the up/down-type bit alone (`gmn_data_factors_through_weakType`,
`gmn_check_has_two_distinct_rows`). The generation label never enters it
(`genWinding_finer_than_gmn_data`).

### What is NOT proved

`signedWrithe` is entered as data over a finite `Quark` type, so every
statement below is decidable. That this `ℤ/2` lifts to the full SU(2)_L gauge
action on the `H_n(q)` representations, and with the generation tower
reproduces the quark masses and CKM mixing, is open; it reduces to the
SU(3)-flavour / CKM sector.

Refs:
  - docs/audits/2026-08-02-meson-fluxtube-junction-reduction.md (the gate)
  - content/.../particle-interactions/lepton-meson-torus-knot-dictionary.lean
  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  -- Ref: [leitner2026] Ch. "Predicted Spectra" §force-knot-identification
-/

namespace QOU.ParticleInteractions.WeakIsospinT3

/-! ### The six Standard-Model quarks and their signed label -/

/-- The six SM quark flavours. -/
inductive Quark
  | up | charm | top          -- up-type
  | down | strange | bottom   -- down-type
deriving DecidableEq

/-- Explicit enumeration (the `deriving Fintype` handler fails outside the module
    system at Lean v4.35 / Mathlib 56a0058). -/
instance : Fintype Quark :=
  Fintype.ofList [.up, .charm, .top, .down, .strange, .bottom] (fun x => by cases x <;> simp)

/-- The `ℤ/2` weak-isospin sector: up-type vs down-type. -/
inductive WeakType
  | upType | downType
deriving DecidableEq

/-- **The quark datum.** The signed integer `κ` attached to a quark.  The
    magnitude `|κ|` is the generation label `2, 4, 6`: the crossing count of
    the quark's lepton partner `T(2,2)`, `T(2,4)`, `T(2,6)`.  The sign is the
    strand weight `2·T₃`, up-type positive, down-type negative (two-marker
    ruling 2026-12-03).  `genWinding`, `weakType` and `T₃` are all read off
    this one map. -/
def signedWrithe : Quark → ℤ
  | .up      => 2   | .charm   => 4   | .top     => 6
  | .down    => -2  | .strange => -4  | .bottom  => -6

/-- **Generation label = magnitude of `κ`**, the lepton partner's crossing
    count `{2,4,6}`. -/
def genWinding (q : Quark) : ℕ := (signedWrithe q).natAbs

/-- **Weak-isospin sector = sign of `κ`.** -/
def weakType (q : Quark) : WeakType :=
  if 0 < signedWrithe q then WeakType.upType else WeakType.downType

/-- **Weak isospin `T₃ = sign(κ)/2 ∈ {+½,−½}`** — the fundamental
    SU(2)_weak weight, read off the strand weight. -/
def T3 (q : Quark) : ℚ := ((signedWrithe q).sign : ℚ) / 2

/-! ### ℤ-level sign/type values (kernel-decidable helpers)

These discharge the `ℚ`-valued `T₃` facts below: `Int.sign` of a concrete
numeral is decidable at `ℤ` (`decide`), whereas `decide` on the `ℚ`
arithmetic itself gets stuck on `Rat` kernel reduction.  Each is a genuine
finite numeric check (allowed `decide`, not laundering). -/

theorem writheSign_up      : (signedWrithe .up).sign = 1       := by decide
theorem writheSign_charm   : (signedWrithe .charm).sign = 1    := by decide
theorem writheSign_top     : (signedWrithe .top).sign = 1      := by decide
theorem writheSign_down    : (signedWrithe .down).sign = -1    := by decide
theorem writheSign_strange : (signedWrithe .strange).sign = -1 := by decide
theorem writheSign_bottom  : (signedWrithe .bottom).sign = -1  := by decide

/-- Bundled `simp` set for the six writhe-sign values. -/
theorem writheType_up      : weakType .up = WeakType.upType        := by decide
theorem writheType_charm   : weakType .charm = WeakType.upType     := by decide
theorem writheType_top     : weakType .top = WeakType.upType       := by decide
theorem writheType_down    : weakType .down = WeakType.downType    := by decide
theorem writheType_strange : weakType .strange = WeakType.downType := by decide
theorem writheType_bottom  : weakType .bottom = WeakType.downType  := by decide

/-! ### Orthogonality to the generation winding (the load-bearing content) -/

/-- The generation label reproduces the lepton-partner `T(2,n)` dictionary
    values. -/
theorem genWinding_values :
    genWinding .up = 2 ∧ genWinding .charm = 4 ∧ genWinding .top = 6 ∧
    genWinding .down = 2 ∧ genWinding .strange = 4 ∧ genWinding .bottom = 6 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Charm and strange share the generation winding** (both `n = 4`) — the
    exact collision `winding_content_not_injective` records. -/
theorem charm_strange_same_generation :
    genWinding .charm = genWinding .strange := rfl

/-- **…yet carry opposite `T₃`.** The sign of `κ` separates them: charm
    `+½`, strange `−½`.  This is the datum the generation label lacks. -/
theorem charm_strange_differ_T3 : T3 .charm ≠ T3 .strange := by
  simp only [T3, writheSign_charm, writheSign_strange]; norm_num

/-- Charm is up-type, strange is down-type — at the same generation. -/
theorem charm_up_strange_down :
    weakType .charm = WeakType.upType ∧ weakType .strange = WeakType.downType := by
  decide

/-- **`T₃` is orthogonal to generation, in general.** Whenever two quarks
    share the generation winding but sit in different weak sectors, their
    `T₃` differ. So `T₃` is a nontrivial grading transverse to `genWinding`. -/
theorem T3_orthogonal_to_generation :
    ∀ q q' : Quark, genWinding q = genWinding q' → weakType q ≠ weakType q' →
      T3 q ≠ T3 q' := by
  intro q q' _ hsec
  cases q <;> cases q' <;>
    simp only [T3, writheSign_up, writheSign_charm, writheSign_top,
      writheSign_down, writheSign_strange, writheSign_bottom,
      writheType_up, writheType_charm, writheType_top,
      writheType_down, writheType_strange, writheType_bottom] at hsec ⊢ <;>
    first
      | exact absurd rfl hsec
      | norm_num

/-! ### `T₃` is `ℤ/2`-valued `±½` (fundamental SU(2) weights) -/

/-- Every quark's `T₃` is exactly `+½` or `−½`. -/
theorem T3_mem (q : Quark) : T3 q = 1/2 ∨ T3 q = -1/2 := by
  cases q <;>
    simp only [T3, writheSign_up, writheSign_charm, writheSign_top,
      writheSign_down, writheSign_strange, writheSign_bottom] <;> norm_num

/-- The sign of `κ` is the up/down type (definitional bridge). -/
theorem writhe_pos_iff_upType (q : Quark) :
    0 < signedWrithe q ↔ weakType q = WeakType.upType := by
  cases q <;> decide

/-! ### Gell-Mann–Nishijima consistency check -/

/-- The measured electric charges of the six quarks (SM data, in units of
    `e`). Up-type `+2/3`, down-type `−1/3`. -/
def emCharge : Quark → ℚ
  | .up | .charm | .top       => 2/3
  | .down | .strange | .bottom => -1/3

/-- The weak hypercharge of the **left-handed** quark doublet, `Y = 1/3`
    (the same for both members of a doublet). Entered as SM data here; its
    topological derivation is the sibling hypercharge-twist attack (#4561).
    In the GMN normalisation `Q = T₃ + Y/2`, `Y = 2(Q − T₃)` gives `1/3`
    for every left quark. -/
def hyperchargeLeft : Quark → ℚ := fun _ => 1/3

/-- **Gell-Mann–Nishijima holds for the strand weight `T₃`.**
    `Q = T₃ + Y/2` for every quark, with `T₃ = sign(κ)/2` and the SM `Q`, `Y`.
    A consistency check: had the sign or the `½` normalisation been wrong, it
    would fail.  It does not. -/
theorem gellMannNishijima (q : Quark) :
    emCharge q = T3 q + hyperchargeLeft q / 2 := by
  cases q <;>
    simp only [emCharge, T3, hyperchargeLeft, writheSign_up, writheSign_charm,
      writheSign_top, writheSign_down, writheSign_strange, writheSign_bottom] <;>
    norm_num

/-- **GMN inverted: `T₃` equals the SM value `Q − Y/2`** for all six
    quarks. -/
theorem T3_eq_charge_minus_halfY (q : Quark) :
    T3 q = emCharge q - hyperchargeLeft q / 2 := by
  have := gellMannNishijima q; linarith

/-! ### How WIDE the GMN check actually is — two rows, not six

`gellMannNishijima` is quantified over all six quarks, and it is tempting to
report it as six independent confirmations.  It is not, and the theorems here
make the collapse machine-checked so that no summary can widen it by accident.

`hyperchargeLeft` is a **constant** function, and both `emCharge` and `T3` are
functions of `weakType` alone.  Every one of the three quantities entering
`Q = T₃ + Y/2` therefore depends only on the up/down-type bit, so the six cases
supply exactly **two** distinct arithmetic rows:

    up-type:    2/3 = +1/2 + 1/6
    down-type: −1/3 = −1/2 + 1/6

That is one sign correlation plus one normalisation, checked twice — a genuine
consistency check (a wrong sign or a wrong `½` still breaks it), but a
*two-row* one.  The generation index `n ∈ {2,4,6}` never enters GMN at all;
it is exactly the datum the relation is blind to. -/

/-- The left-doublet hypercharge is constant across all six quarks — it carries
no per-quark information into the GMN check. -/
theorem hyperchargeLeft_constant (q q' : Quark) :
    hyperchargeLeft q = hyperchargeLeft q' := rfl

/-- **Every GMN ingredient factors through the up/down-type bit.**  Two quarks
of the same `weakType` are indistinguishable to `Q`, `T₃` and `Y` alike, however
different their generation. -/
theorem gmn_data_factors_through_weakType (q q' : Quark)
    (h : weakType q = weakType q') :
    emCharge q = emCharge q' ∧ T3 q = T3 q' ∧
      hyperchargeLeft q = hyperchargeLeft q' := by
  cases q <;> cases q' <;>
    simp_all [emCharge, T3, hyperchargeLeft,
      writheType_up, writheType_charm, writheType_top,
      writheType_down, writheType_strange, writheType_bottom,
      writheSign_up, writheSign_charm, writheSign_top,
      writheSign_down, writheSign_strange, writheSign_bottom]

/-- The up-type GMN row. -/
def gmnRowUp : ℚ × ℚ × ℚ := (2/3, 1/2, 1/3)

/-- The down-type GMN row. -/
def gmnRowDown : ℚ × ℚ × ℚ := (-1/3, -1/2, 1/3)

/-- **The GMN check has exactly two distinct rows.**  Every one of the six
quarks maps onto one of `gmnRowUp` / `gmnRowDown`, and those two are distinct.
So `gellMannNishijima` is two independent equations restated six times — not
six confirmations.

Stated by exhibiting the rows rather than as a `Finset.card`, because `Rat`
decidable equality does not reduce in the kernel inside `Finset.image`. -/
theorem gmn_check_has_two_distinct_rows :
    gmnRowUp ≠ gmnRowDown ∧
    ∀ q : Quark, (emCharge q, T3 q, hyperchargeLeft q) = gmnRowUp ∨
                 (emCharge q, T3 q, hyperchargeLeft q) = gmnRowDown := by
  refine ⟨by simp [gmnRowUp, gmnRowDown, Prod.ext_iff]; norm_num, fun q => ?_⟩
  cases q <;>
    simp only [emCharge, T3, hyperchargeLeft, gmnRowUp, gmnRowDown,
      writheSign_up, writheSign_charm, writheSign_top,
      writheSign_down, writheSign_strange, writheSign_bottom,
      Prod.mk.injEq] <;> norm_num

/-- **The generation is strictly finer than the GMN data.**  `u`, `c`, `t` carry
three different windings but land on the *same* GMN row — the precise sense in
which the relation is blind to the generation index. -/
theorem genWinding_finer_than_gmn_data :
    genWinding .up ≠ genWinding .charm ∧
    genWinding .charm ≠ genWinding .top ∧
    (emCharge .up, T3 .up, hyperchargeLeft .up)
      = (emCharge .charm, T3 .charm, hyperchargeLeft .charm) ∧
    (emCharge .charm, T3 .charm, hyperchargeLeft .charm)
      = (emCharge .top, T3 .top, hyperchargeLeft .top) := by
  refine ⟨by decide, by decide, ?_, ?_⟩ <;>
    simp only [emCharge, T3, writheSign_up, writheSign_charm, writheSign_top,
      hyperchargeLeft]

/-! ### Doublet (charged-current W±) structure -/

/-- The `SU(2)_L` doublet partner (up-type ↔ down-type within a generation)
    — the `W±` charged-current transition `u ↔ d`, `c ↔ s`, `t ↔ b`. -/
def partner : Quark → Quark
  | .up => .down       | .down => .up
  | .charm => .strange | .strange => .charm
  | .top => .bottom    | .bottom => .top

/-- **The partner map raises/lowers `T₃` by one unit at fixed generation** —
    the `ΔT₃ = ±1` selection rule of the charged current, and a second
    witness that `T₃` is transverse to `genWinding`. -/
theorem partner_flips_T3_same_generation (q : Quark) :
    genWinding (partner q) = genWinding q ∧ T3 (partner q) = - T3 q := by
  cases q <;>
    refine ⟨rfl, ?_⟩ <;>
    simp only [partner, T3, writheSign_up, writheSign_charm, writheSign_top,
      writheSign_down, writheSign_strange, writheSign_bottom] <;> norm_num

/-! ### The lepton partner's crossing count -/

/-- **Crossing count of the quark's lepton partner** `T(2,2g)`: the link of
    linking number `g` has `2g` crossings, so `2` for the electron
    (`T(2,2)`, the Hopf link), `4` for the muon (`T(2,4)`) and `6` for the
    tau (`T(2,6)`).  Stated by generation, not read off
    `signedWrithe`, so that `genWinding_eq_partnerCrossings` below is a check
    and not a tautology. -/
def partnerCrossings : Quark → ℕ
  | .up => 2 | .down => 2
  | .charm => 4 | .strange => 4
  | .top => 6 | .bottom => 6

/-- The generation label `|κ|` equals the partner's crossing count, flavour by
    flavour. -/
theorem genWinding_eq_partnerCrossings (q : Quark) :
    genWinding q = partnerCrossings q := by
  cases q <;> rfl

end QOU.ParticleInteractions.WeakIsospinT3
