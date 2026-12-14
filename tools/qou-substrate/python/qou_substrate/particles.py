"""The particles, nuclei, atoms and molecules of the paper, as data.

Every entry names the content block that defines it (``label``), the Lean
declaration that block points at (``lean_ref``, copied from the block's
``lean.ref``), and the Lean declarations that fix its data (``lean_data``).
The data is structural only: a braid word, an exact charge, a strand weight,
quark content, a nuclide ``(Z, N)``. The same catalogue feeds the Rust crate
``qou-particles``; both are generated from ``crates/qou-particles/catalogue.json``
by ``scripts/gen-particle-catalogue.py``.

Measured values are never part of a definition. ``Particle.comparison`` lists
data-refs (``qou.library.<entry>.<slug>``); :meth:`Particle.comparison_values`
reads them through :mod:`qou_substrate.library`. They are comparison data,
never an input to a derivation or a proof.

Example
-------
>>> from qou_substrate import particles
>>> e = particles.get("electron")
>>> e.word.writhe(), e.word.components()
(3, 2)
>>> e.charge
Fraction(-1, 1)
>>> particles.Nuclide(2, 2).a
4
>>> particles.nuclide("he-4") == particles.nuclide("4He") == particles.nuclide("alpha")
True
>>> particles.nuclide("12C").name, particles.nuclide("12C").slug
('12C', 'c-12')
>>> [x.name for x in particles.LIGHT_NUCLEI]
['2H', '3H', '3He', '4He']
"""

from __future__ import annotations

from dataclasses import dataclass, field
from fractions import Fraction
from typing import Optional

import re

from ._particles_generated import ELEMENT_SYMBOLS as ELEMENT_SYMBOLS
from ._particles_generated import FAMILIES as _FAMILIES
from ._particles_generated import LIGHT_NUCLEI as _LIGHT_NUCLEI_NAMES
from ._particles_generated import PARTICLES as _PARTICLES

__all__ = [
    "BraidWord",
    "Nuclide",
    "Particle",
    "Family",
    "BORROMEAN",
    "ELEMENT_SYMBOLS",
    "LIGHT_NUCLEI",
    "nuclide",
    "nuclides",
    "element_z",
    "PARTICLES",
    "FAMILIES",
    "get",
    "by_label",
    "by_kind",
    "writhe",
    "closure_perm",
    "components",
]


def writhe(letters) -> int:
    """Positive letters minus negative letters."""
    return sum(1 if x > 0 else -1 for x in letters)


def closure_perm(strands: int, letters) -> list[int]:
    """Where each strand ends: ``perm[i]`` is the end position of strand ``i``.

    lean-ref: qou:QOU.Knot.BraidClosure.closurePerm
    """
    at = list(range(strands))
    for x in letters:
        g = abs(x) - 1
        if g + 1 >= strands:
            raise ValueError(f"letter {x} needs more than {strands} strands")
        at[g], at[g + 1] = at[g + 1], at[g]
    perm = [0] * strands
    for pos, start in enumerate(at):
        perm[start] = pos
    return perm


def components(strands: int, letters) -> int:
    """The number of components of the closure: cycles of :func:`closure_perm`."""
    perm, seen, cycles = closure_perm(strands, letters), [False] * strands, 0
    for s in range(strands):
        if not seen[s]:
            cycles += 1
            t = s
            while not seen[t]:
                seen[t] = True
                t = perm[t]
    return cycles


@dataclass(frozen=True)
class BraidWord:
    """A word in ``B_n``. Letter ``i > 0`` is ``σ_{i-1}``, ``i < 0`` its inverse.

    lean-ref: qou:QOU.BraidKnot.BraidWord
    """

    strands: int
    letters: tuple[int, ...]

    def writhe(self) -> int:
        return writhe(self.letters)

    def closure_perm(self) -> list[int]:
        return closure_perm(self.strands, self.letters)

    def components(self) -> int:
        return components(self.strands, self.letters)

    def mirror(self) -> "BraidWord":
        """Every crossing reversed (parity; the word part of the antiparticle map)."""
        return BraidWord(self.strands, tuple(-x for x in self.letters))


BORROMEAN = BraidWord(3, (1, -2, 1, -2, 1, -2))
"""The Borromean braid ``σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃``, the strands of a baryon.

lean-ref: qou:QOU.BraidKnot.borromeanBraidWord3
"""


@dataclass(frozen=True, order=True)
class Nuclide:
    """``Z`` protons and ``N`` neutrons.

    lean-ref: qou:QOU.StandardModel.Particles.Nucleus
    """

    z: int
    n: int

    @property
    def a(self) -> int:
        """Mass number ``A = Z + N``."""
        return self.z + self.n

    @property
    def weight(self) -> int:
        """Total strand weight ``2T₃ = Z − N`` (Lean ``Nucleus.weight_eq``)."""
        return self.z - self.n

    def is_isotope_of(self, other: "Nuclide") -> bool:
        """Same ``Z`` (``def:isotope-knot`` adds a condition on the proton block)."""
        return self.z == other.z

    def is_isobar_of(self, other: "Nuclide") -> bool:
        return self.a == other.a

    def is_isotone_of(self, other: "Nuclide") -> bool:
        return self.n == other.n

    @property
    def symbol(self) -> str:
        """Element symbol of ``Z`` (``"n"`` for ``Z = 0``)."""
        return ELEMENT_SYMBOLS[self.z]

    @property
    def name(self) -> str:
        """``"<A><symbol>"``, e.g. ``"4He"``; the bare neutron is ``"1n"``."""
        return f"{self.a}{self.symbol}"

    @property
    def slug(self) -> str:
        """The AME / library slug, e.g. ``"he-4"``, ``"n-1"``."""
        return f"{self.symbol.lower()}-{self.a}"

    @property
    def latex(self) -> str:
        """``"${}^{4}\\mathrm{He}$"``."""
        return "${}^{%d}\\mathrm{%s}$" % (self.a, self.symbol)

    @property
    def zn(self) -> tuple[int, int]:
        return (self.z, self.n)

    def ame2020(self, quantity: str = "binding_energy_keV") -> Optional[str]:
        """The AME2020 value of ``quantity`` as an exact string. Comparison data only."""
        from . import library

        row = library.dataset("ame-2020").get(self.slug)
        if row is None or row.get(quantity) is None:
            return None
        return str(row[quantity])

    def free_word(self) -> BraidWord:
        """One Borromean block per nucleon on strands ``3k..3k+2``, no bond letters."""
        letters = tuple(
            (abs(x) + 3 * k) * (1 if x > 0 else -1)
            for k in range(self.a)
            for x in BORROMEAN.letters
        )
        return BraidWord(3 * self.a, letters)

    def ame2020_ref(self, quantity: str = "mass_excess_keV") -> Optional[str]:
        """Data-ref of this nuclide's AME2020 row (comparison only), if it has one."""
        from . import library

        if self.slug not in library.dataset("ame-2020"):
            return None
        return f"qou.library.ame-2020.{self.slug}.{quantity}"


@dataclass(frozen=True)
class Particle:
    """One particle of the paper; see the module docstring."""

    id: str
    label: str
    symbol: str
    kind: str
    lean_ref: str
    lean_data: tuple[str, ...]
    word: Optional[BraidWord]
    element: Optional[str]
    charge: Optional[Fraction]
    isospin_weight: Optional[int]
    generation: Optional[int]
    antiparticle: Optional[str]
    content: tuple[str, ...]
    nuclide: Optional[Nuclide]
    comparison: tuple[str, ...] = field(default=())

    def comparison_values(self) -> dict[str, object]:
        """The measured values named by :attr:`comparison`. Comparison data only."""
        from . import library

        return {ref: library.ref_value(ref) for ref in self.comparison}


@dataclass(frozen=True)
class Family:
    """A definition of a class of objects (atoms, molecules, …)."""

    label: str
    kind: str
    lean_ref: str


def _particle(rec: dict) -> Particle:
    word = None if rec["word"] is None else BraidWord(*rec["word"])
    charge = None if rec["charge"] is None else Fraction(*rec["charge"])
    nuc = None if rec["nuclide"] is None else Nuclide(*rec["nuclide"])
    return Particle(**{**rec, "word": word, "charge": charge, "nuclide": nuc})


PARTICLES: tuple[Particle, ...] = tuple(_particle(r) for r in _PARTICLES)
FAMILIES: tuple[Family, ...] = tuple(Family(**f) for f in _FAMILIES)
_BY_ID = {p.id: p for p in PARTICLES}


def get(pid: str) -> Particle:
    """The particle with catalogue id ``pid`` (``KeyError`` if none)."""
    return _BY_ID[pid]


def by_label(label: str) -> list[Particle]:
    """The particles defined in one content block."""
    return [p for p in PARTICLES if p.label == label]


def by_kind(kind: str) -> list[Particle]:
    """The particles of one kind (``"lepton"``, ``"nucleus"``, …)."""
    return [p for p in PARTICLES if p.kind == kind]


_Z_OF = {sym: z for z, sym in enumerate(ELEMENT_SYMBOLS) if z > 0}
_Z_OF_LOWER = {sym.lower(): z for sym, z in _Z_OF.items()}
_ALIASES = {
    "p": (1, 0), "proton": (1, 0), "n": (0, 1), "neutron": (0, 1), "1n": (0, 1), "n-1": (0, 1),
    "d": (1, 1), "D": (1, 1), "deuteron": (1, 1), "t": (1, 2), "T": (1, 2), "triton": (1, 2),
    "h": (2, 1), "helion": (2, 1), "alpha": (2, 2), "α": (2, 2), "alpha-particle": (2, 2),
}


def element_z(symbol: str) -> int:
    """``Z`` of an element symbol (``"He"`` -> 2); case-insensitive."""
    try:
        return _Z_OF[symbol]
    except KeyError:
        return _Z_OF_LOWER[symbol.lower()]


def nuclide(text) -> Nuclide:
    """Read a nuclide from a name: ``"4He"``, ``"He4"``, ``"he-4"``, ``"He-4"``,
    ``"^4He"``, ``"p"``, ``"n"``, ``"D"``, ``"T"``, ``"deuteron"``, ``"alpha"``,
    a ``(Z, N)`` pair, or a :class:`Nuclide`. Raises ``ValueError``."""
    if isinstance(text, Nuclide):
        return text
    if isinstance(text, tuple) and len(text) == 2:
        return Nuclide(int(text[0]), int(text[1]))
    t = str(text).strip().lstrip("^")
    if t in _ALIASES:
        return Nuclide(*_ALIASES[t])
    if len(t) > 1 and t.lower() in _ALIASES:
        return Nuclide(*_ALIASES[t.lower()])
    m = (re.fullmatch(r"(\d+)([A-Za-z]{1,2})", t)
         or re.fullmatch(r"([A-Za-z]{1,2})-?(\d+)", t))
    if not m:
        raise ValueError(f"not a nuclide name: {text!r}")
    a_s, sym = (m.group(1), m.group(2)) if m.group(1).isdigit() else (m.group(2), m.group(1))
    try:
        z = element_z(sym)
    except KeyError:
        raise ValueError(f"unknown element symbol in {text!r}") from None
    a = int(a_s)
    if a < z:
        raise ValueError(f"A = {a} < Z = {z} in {text!r}")
    return Nuclide(z, a - z)


def nuclides(*names) -> list[Nuclide]:
    """:func:`nuclide` of each name; one string is split on spaces and commas."""
    if len(names) == 1 and isinstance(names[0], str):
        names = tuple(x for x in re.split(r"[\s,]+", names[0]) if x)
    return [nuclide(x) for x in names]


LIGHT_NUCLEI: tuple[Nuclide, ...] = tuple(nuclide(x) for x in _LIGHT_NUCLEI_NAMES)
"""``2H, 3H, 3He, 4He``: the light set most probes iterate over."""
