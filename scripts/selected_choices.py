"""The choices of the model behind the Selected rows of ACCURACY.md, each counted once.

Owner rule (2027-01-01 19:56Z): a Selected result that depends on another Selected result is not a selection of its
own; only the top-level choices count. So a row names every top-level choice it rests on, and the count is the number of
distinct choices, not of rows.

`CHOICES` is the one list. `RULES` says which choices a row rests on, by a pattern on its first cells; the first rule that
matches wins. The assignment of rows to choices is made by hand, from each row's own page; the counting is not. A Selected
row that no rule matches is an error, so a new row cannot enter the page uncounted.
"""
from __future__ import annotations

import re
from collections import defaultdict

CHOICES: dict[str, tuple[str, str]] = {  # code: (group, name)
    "CONTACT": ("Bonds", "bond share 1/2 at every contact"),
    "EDGE": ("Bonds", "one-cell edge share"),
    "TURN": ("Bonds", "turnback bulk share"),
    "CAP": ("Bonds", "port cap $\\min(1, 3/d)$ of a nucleon with $d$ bonds"),
    "CMEAN": ("Bonds", "a cell weighted by the geometric mean of the caps of its corners"),
    "CMIN": ("Bonds", "a bond or cell weighted by the smallest cap of its corners"),
    "PROJ": ("Bonds", "bond share read as the trace of the spin-zero projector"),
    "ENDS": ("Bonds", "bond energy counted at both ends"),
    "QCELL": ("Bonds", "quartet cell term, half the pair energy of the six bonds"),
    "MARKOV": ("Bonds", "edge share as an uncapped Markov power"),
    "HALF": ("Bonds", "half-twist edge share of the closed dihedral link"),
    "HOM": ("Bonds", "star-homogenised binding"),
    "TUBE": ("Bonds", "colour-tube weight, four hinges"),
    "EUNIT": ("Bonds", "electron unit of the generator mode"),
    "CELLW": ("Bonds", "cell weights, one factor $\\rho$ for each nucleon beyond the bond"),
    "SKEW": ("Shells and pairing", "shell skewness 4"),
    "STRORD": ("Shells and pairing", "smoothing order 4"),
    "STRWID": ("Shells and pairing", "smoothing width 6/5"),
    "PAIR": ("Shells and pairing", "pairing strength, a multiple of $w/\\sqrt A$"),
    "WIN": ("Shells and pairing", "pairing window of 10 levels"),
    "LADDER": ("Shells and pairing", "Pauli ladder spacing"),
    "BONUS": ("Shells and pairing", "like-pair bonus"),
    "SPINORB": ("Shells and pairing", "framing Thomas–Dirac spin–orbit scale"),
    "LEVSO": ("Shells and pairing", "spin–orbit strength $\\rho\\,(q_0 - 1)/2$ of the pairing levels"),
    "LEN": ("Shape and charge", "nuclear length 3/2 (N47)"),
    "FIBRE": ("Shape and charge", "Coulomb cell of two fibre steps, $c = q_0^2$"),
    "BALL": ("Shape and charge", "uniform sphere for the charge"),
    "PROL": ("Shape and charge", "placement rule for the prolate deformation"),
    "SKINR": ("Shape and charge", "surface ratio $9/(4q_0)$ of the symmetry energy"),
    "CWIDTH": ("Shape and charge", "surface width of the charge, half the pion length"),
    "SHDAMP": ("Shape and charge", "damping of the shell energy with deformation, $e^{-\\theta^2}$ or a variant"),
    "LI6": ("Shape and charge", "lithium-6 geometry"),
    "CELL": ("Light nuclei", "two-nucleon start value"),
    "NSPLIT": ("Light nuclei", "decay energy scale of the neutron–proton split"),
    "WTRACE": ("Light nuclei", "weak amplitude of the neutron decay read as the weight trace"),
    "SINH": ("Light nuclei", "sinh scale of the free neutron"),
    "NINE": ("Light nuclei", "electron anchor of the nine-strand neutron decay"),
    "NSADD": ("Light nuclei", "the nine-strand saddle factorises, with its weights"),
    "AXCAB": ("Light nuclei", "axial coupling and Cabibbo weight of the neutron decay"),
    "TRITMEC": ("Light nuclei", "triton $K_3$ $D$-state and $\\Delta(1232)$ axial exchange coupling"),
    "GSHARE": ("Light nuclei", "one spin–isospin element for the magnetic and axial couplings"),
    "MUON": ("Leptons", "undressed muon mass $m_e\\,\\mathrm{Vol}(4_1)$"),
    "EQUI": ("Leptons", "lepton equipartition (tau mass)"),
    "PAIR34": ("Quarks, mesons and the strong force", "the pair (3, 4) in the kaon-to-pion ratio"),
    "EM34": ("Quarks, mesons and the strong force", "electromagnetic term in the kaon-to-pion ratio"),
    "A1": ("Quarks, mesons and the strong force", "Pathway A1 for the neutron–proton split"),
    "F19": ("Quarks, mesons and the strong force", "charm and bottom window (F19)"),
    "QLOCK": ("Quarks, mesons and the strong force", "heavy-quark Yukawa locks: texture and boundaries"),
    "EPSEM": ("Quarks, mesons and the strong force", "light-quark electromagnetic parameter"),
    "ALPHAS": ("Quarks, mesons and the strong force", "strong scale $\\Lambda$ over the proton mass"),
    "CKMFRAME": ("Quarks, mesons and the strong force", "frame of the quark-mixing matrix"),
    "F2": ("Neutrinos and electroweak", "right-handed scale exponent 14 (F2)"),
    "F3": ("Neutrinos and electroweak", "neutrino mass ratio rule (F3)"),
    "F10": ("Neutrinos and electroweak", "neutrino mixing version (F10)"),
    "HREAD": ("Neutrinos and electroweak", "reading of the Plancherel premise for the Higgs mass"),
    "WZSURF": ("Neutrinos and electroweak", "$W$ and $Z$ masses read on the carriers' fibre surfaces"),
    "GENUS4": ("Neutrinos and electroweak", "the two torus knots of genus 4 set the electromagnetic coupling (N76)"),
    "OHRYD": ("Molecules", "Rydberg $\\mathrm{O\\text{--}H}$ bond and two-hydrogen-bond skein scaling"),
    "HBCOOP": ("Molecules", "cooperativity factor $[2]_{q_0} - 1$ of the hydrogen bonds in water"),
    "ORGBOND": ("Molecules", "Hartree--Wedderburn organic bond scales at $q_0$"),
}

# Every binding built on the bond network also uses its triangles, tetrahedra and octahedra, so a row with one of these
# choices rests on the cell weights too (QOU/Nuclear/SmallestMissingPremises.lean: no derivation of them is known).
_USES_CELLS = {"CONTACT", "EDGE", "TURN", "PROJ", "ENDS", "QCELL", "MARKOV", "HALF", "HOM", "TUBE", "EUNIT", "PAIR", "LADDER", "LI6"}

# (pattern on the first two cells, codes). "-" means: every computed version is shown, so the row makes no choice itself.
# F19 (the charm and bottom window) is on no row: owner tap 2027-01-02 19:00:57Z ("Show the P2 arms, list every rung")
# retired it as a selection by miss; the rows that used it read the P2 rung and list every rung.
RULES: list[tuple[str, str]] = [
    (r"^Start value grid", "-"),
    (r"^Water latent heat.*pure QOU|^\$L_\{\\mathrm\{vap.*Koszul", "OHRYD HBCOOP GENUS4"),
    (r"^Water latent heat|^\$L_\{\\mathrm\{vap", "OHRYD GENUS4"),
    (r"^Fine-structure|^Rydberg constant", "GENUS4"),
    (r"^\$D_0\(\\mathrm\{C\{-\}C\}\)|^Homologous \$\\Delta_f H|^Cycloalkane ring strain|^Carbonyl \$D\(", "ORGBOND"),
    (r"^Muon |assumed .*eta", "MUON"),
    (r"^Tau", "MUON EQUI"),
    (r"^Free-neutron lifetime .*shared-\$G\$", "GSHARE AXCAB GENUS4"),
    (r"^Free-neutron lifetime \$\\tau_n\^\{f_C,|^Triton \$K_3\$ mirror half-life|^First-forbidden unique", "AXCAB GENUS4"),
    (r"^Triton \$\{\}\^3\\mathrm\{H\}", "TRITMEC AXCAB GENUS4"),
    (r"shared-\$G\$", "GSHARE"),
    (r"^Free-neutron lifetime \$\\tau_n\^|^Nucleon axial coupling|^Superallowed .*comparative half-life|^Cabibbo angle", "AXCAB"),
    (r"^Electroweak mixing .*on-shell", "WZSURF HREAD ALPHAS QLOCK F2"),
    (r"^Neutron − proton|^Neutron β-decay|^Free-neutron lifetime \$\\tau_n\$ |^Two-sector Pathway A1|^Unified free-neutron", "-"),
    (r"^Meson ratio|^Charged kaon|^Strange |\\mathcal\{F\}t\^\\star|V_\{us\}\^\\star|\\tau_n\^\\star", "PAIR34 EM34"),
    (r"^Higgs boson", "HREAD"),
    (r"^Neutron \$m_n|^Nucleon split|^Free neutron \$n", "NSPLIT WTRACE"),
    (r"^Top-quark", "QLOCK F2"),
    (r"^Charm & bottom", "QLOCK F2"),
    (r"^Neutrino solar MSW|double-beta", "F2 F3 F10"),
    (r"^Bring-curve CKM closure", "CKMFRAME"),
    (r"^Long-baseline|^Bring-curve", "F3 F10"),
    (r"Type-I seesaw|Gamow–Teller Giant", "F2 F10"),
    (r"^Chiral light-quark", "EPSEM"),
    (r"^Strong coupling", "ALPHAS QLOCK F2 MUON EQUI"),
    (r"^Coupled 3-stage", "QLOCK F2"),
    (r"^Charged-meson strong core", "PAIR34"),
    (r"skew-Cayley CKM|two-stage CKM|^CKM ", "CKMFRAME"),
    (r"magnetic-moment ratio", "-"),
    (r"G_q\^\{\\sinh\}", "SINH"),
    (r"K_3\$ mirror doublet", "SINH LEN"),
    # Every row counts the deformation energy as its proved cost (2027-01-02), so the deformation term is no longer a choice.
    (r"He-4 pairing term dropped|Number-Projected Pairing|Pauli \$4N\$-[Cc]ore|^Production arm", "PAIR LEVSO WIN SKEW HALF EUNIT HOM LEN SKINR CWIDTH SHDAMP PROL"),
    (r"Second-Harmonic", "PAIR LEVSO WIN SKEW HALF EUNIT HOM LEN SKINR CWIDTH SHDAMP PROL"),
    (r"^Deformed-level pairing arm", "PAIR LEVSO WIN SKEW HALF EUNIT HOM LEN SKINR CWIDTH SHDAMP PROL"),
    # The alpha rows compute half-lives, whose preformation reads the pairing levels; the beta rows do not.
    (r"Neutral-Atomic \$Q_\\alpha\$ Superadditivity", "PAIR LEVSO WIN SKEW HALF EUNIT HOM LEN SKINR CWIDTH SHDAMP PROL"),
    (r"Cubic Strutinsky|Discrete \$4Z-6\$ Peel", "PAIR LEVSO SKEW HALF EUNIT HOM LEN SKINR CWIDTH SHDAMP PROL"),
    (r"Hellmann–Feynman|Hartree–Thomas", "PAIR WIN SKEW HALF EUNIT HOM LEN SKINR CWIDTH SHDAMP PROL"),
    (r"^Level-crossing-saturated|^3D Nilsson Quadrupole", "PAIR SKEW HALF EUNIT HOM LEN SKINR CWIDTH SHDAMP PROL"),
    (r"^Shared-\$\(A-4\)|Landé–Nordheim|[Aa]tlas [Ww]eld", "PAIR SKEW HALF EUNIT HOM LEN SKINR CWIDTH SHDAMP PROL"),
    (r"Davies–Nix", "PAIR EDGE EUNIT HOM LEN SPINORB SKINR CWIDTH SHDAMP PROL"),
    (r"^(Old version: )?(Heavy cohort|Extended 24|`?238U`? \+ Fröman Prolate|`?210Po`? \+ 30-Subshell)", "PROL"),
    (r"^Framing Thomas–Dirac spin–orbit", "SPINORB EUNIT CONTACT LEN FIBRE"),
    # The bulk energy of these mean-field rows is the lattice energy at twelve bonds, where all caps are 1/4.
    (r"RMF nuclear spin–orbit magic|superheavy island of stability|^unified Boguta|hypernuclei", "HALF LEN CAP"),
    (r"^giant resonances \(ISGMR", "HALF LEN CAP SKINR CWIDTH"),
    (r"nuclear charge radii", "LEN SKINR CWIDTH"),
    # Helium-4 has all caps 1; the bridges between clusters all carry the one value 3/4.
    (r"charge-symmetric cluster hinges", "EUNIT LEN CAP"),
    (r"Sylvester–Blob|lattice-Coulomb binding|^3D Strong \+ Pion-Compton", "EUNIT CAP CMEAN"),
    (r"topological regime splice", "TUBE HALF EDGE SPINORB HOM"),
    (r"^Colour-tube arm|^Otsuka", "TUBE EDGE HOM"),
    (r"^Free neutron, 9-strand amplitude", "NINE NSADD"),
    (r"Half-Twist Dihedral", "HALF EUNIT HOM LADDER BONUS"),
    (r"half-twist edge share", "HALF EUNIT HOM LADDER BONUS"),
    (r"Radial-[Ss]tar", "EDGE HOM"),
    (r"Equatorial Belt", "EUNIT CONTACT LEN FIBRE"),
    (r"^Turnback", "EDGE TURN"),
    (r"^One-cell edge", "EDGE"),
    (r"^Ladder plus edge share", "MARKOV EUNIT LADDER LEN"),
    (r"^Full bond share on", "EUNIT"),
    (r"^Projector bond", "PROJ EUNIT"),
    (r"^Two-ended", "PROJ ENDS EUNIT"),
    (r"^Quartet cell", "QCELL CONTACT LEN FIBRE"),
    (r"^Closed-loop quartet", "PROJ ENDS LEN FIBRE"),
    (r"Production binding \+ Pauli ladder \+ T = 1", "BONUS LADDER LEN CONTACT EUNIT"),
    (r"Production binding \+ Pauli ladder|^Pauli-ladder variant", "LADDER LEN CONTACT EUNIT"),
    (r"TF edges, plus the Pauli", "LADDER LEN"),
    (r"^One density", "LEN CELLW"),
    (r"min of its vertex caps", "EUNIT CAP CMIN"),
    (r"^Contact budget", "EUNIT CONTACT"),
    (r"SU\(4\) Casimir column", "EUNIT CAP CMEAN"),
    (r"[Ss]tate-keyed", "HALF LEN CAP CMEAN"),
    (r"^Coupled \$\{\}\^3S_1|^Fujita|dumbbell", "-"),
    (r"Plaquette Exact|Hoefsmit|^Self-Bound", "CELL"),
    (r"3D Strong \+ Pion-Compton|1D Ruled", "LEN CELLW"),
    (r"Pion-Compton", "LEN"),
    (r"K_4 \\vee K_3", "LI6 EUNIT CAP CMEAN"),
    (r"Gamow WKB resonance", "BALL GENUS4"),
    (r"^Mirror-nuclei Coulomb, ball", "FIBRE BALL"),
    (r"3D binding difference|Sylvester|lattice-Coulomb binding", "LEN CELLW"),
    (r"Coulomb|branch split", "LEN"),
    (r"[Ss]implicial|All AME2020|[Tt]etrahedral", "EUNIT CONTACT LEN FIBRE"),
]

_MARK = "[Selected]("
# Bond choices of the nuclear lattice. A row with one of them also weights the lattice's cells by the port
# caps (`def:three-strand-port-cap`; `_strong_pieces_at` in computations/tetrahedral_3d_simplicial_binding.py).
_LATTICE_BONDS = {"CONTACT", "EDGE", "TURN", "PROJ", "ENDS", "QCELL", "MARKOV", "HALF", "HOM", "TUBE"}
_SMOOTHING = "imported Strutinsky smoothing"


def codes_of(line: str) -> list[str] | None:
    """Choices a Selected table row rests on, in the order of `CHOICES`; None when no rule matches."""
    cells = [c.strip() for c in line.strip().strip("|").split(" | ")]
    head = " | ".join(cells[:2]).replace("*", "")
    if _SMOOTHING in line:
        # Every probe behind these rows sums the cells of the same closed lattice as the state-keyed rows
        # (`_eval_closed_td_fcc_95dps` and its variants).
        found = {"STRORD", "STRWID", "HALF", "LEN"}
    else:
        found = next((set(c.split()) - {"-"} for rx, c in RULES if re.search(rx, head)), None)
        if found is None:
            return None
    if "CAP" not in found and (found & _LATTICE_BONDS or re.search(r"^(One density|Full bond share on)", head)):
        found |= {"CAP", "CMEAN"}  # every cell of the lattice carries the geometric mean of its corners' caps
    if found & _USES_CELLS:
        found.add("CELLW")
    if "Selected input" in line and "Pathway A1" in line:
        found.add("A1")
    return [c for c in CHOICES if c in found]


def annotate(text: str) -> tuple[str, str, list[str]]:
    """Name the choices inside every Selected row. Returns (text, the counted list as Markdown, errors)."""
    rows: dict[str, int] = defaultdict(int)
    alone: dict[str, int] = defaultdict(int)
    errors: list[str] = []
    total = without = 0
    out = []
    for line in text.split("\n"):
        if line.startswith("|") and _MARK in line:
            codes = codes_of(line)
            if codes is None:
                errors.append(f"Selected row with no rule in scripts/selected_choices.py: {line[:120]}")
            else:
                total += 1
                without += not codes
                for c in codes:
                    rows[c] += 1
                if len(codes) == 1:
                    alone[codes[0]] += 1
                note = "; ".join(CHOICES[c][1] for c in codes) or "none of its own, every version is shown"
                line = re.sub(
                    r"(\[Selected\]\([^)]*\)(?:\*\*)?)", lambda m: f"{m[1]} (choices: {note})", line, count=1
                )
        out.append(line)
    used = [c for c in CHOICES if rows[c]]
    block = [
        f"**{len(used)} choices, counted once each, lie under {total} rows marked Selected.** A row that is Selected only "
        "because it uses another selected result adds nothing to the count; it names the choices it inherits. A choice "
        "that an axiom of the Standard Model fixes is not a selection."
        + (f" {without} of the rows show every computed version and make no choice of their own." if without else "")
        + " The three rows headed *Old version* also use two old pairing constants whose new version is derived; those are not "
        "counted."
        + " The rows are assigned to choices by the rules in [`scripts/selected_choices.py`](scripts/selected_choices.py); "
        "the same script counts them.",
        "",
        "| Group | Choice | Rows that rest on it | Rows that rest on it alone |",
        "|---|---|---|---|",
    ]
    block += [f"| {CHOICES[c][0]} | {CHOICES[c][1]} | {rows[c]} | {alone[c]} |" for c in used]
    return "\n".join(out), "\n".join(block), errors
