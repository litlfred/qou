"""qou figure style, draft v0 (2026-12-07). One source for every paper figure and simulator snapshot.
Proposed home: computations/figures/qou_figure_style.py (not committed yet; owner approves the plan first).
Method: folio-assistant-sci skill `mathematical-illustration` (Tufte rules: one accent, greys for context,
direct labels, vector output) + dataviz validator (palette below: all checks PASS on white;
orange is under 3:1 contrast, so orange is a line colour only, never text)."""
import matplotlib

INK = "#16181c"        # text, axes, the unit circle
CONTEXT = "#8a8f96"    # secondary lines, the q = 1 classical reference
GHOST = "#d5d7da"      # construction lines, tilings in the background
ACCENT = "#1f4e9e"     # the one object the figure is about
# identity colours, fixed order, never cycled (braid strands 0,1,2; edges a,b,c; curves 1..5)
CATEGORICAL = ["#1f4e9e", "#f0a03a", "#2a9d55", "#8e44ad", "#c0392b"]
KNOT = "#8e44ad"       # a one-component closure, the same in every panel
FILL_A, FILL_B = "#dfe8f5", "#f6e7cc"   # alternating tiles / triangles (pale blue, pale orange)

LW = {"ghost": 0.6, "context": 1.0, "main": 1.6, "accent": 2.4}   # points
DASH = (0, (4, 3))     # hidden lines, axes of isometries, construction

def apply():
    """Set matplotlib defaults: serif maths (Computer Modern), sizes for print width, no top/right spines."""
    matplotlib.rcParams.update({
        "mathtext.fontset": "cm", "font.family": "serif", "font.serif": ["CMU Serif", "DejaVu Serif"],
        "font.size": 10, "axes.titlesize": 11, "axes.labelsize": 10, "legend.fontsize": 9,
        "axes.edgecolor": INK, "axes.labelcolor": INK, "text.color": INK,
        "xtick.color": INK, "ytick.color": INK, "axes.spines.top": False, "axes.spines.right": False,
        "lines.linewidth": LW["main"], "svg.hashsalt": "qou-figure",   # deterministic SVG ids
        "svg.fonttype": "path", "pdf.fonttype": 42,
    })

# Rules every figure follows (checked in review):
# - Output: SVG (site) + PDF (LaTeX) + PNG at device scale 2 (preview), from one generator.
# - The generator asserts its exact identities (sympy / mpmath) before drawing and writes a JSON witness.
# - Any q is illustrative and labelled so. The q0 pin appears only in a snapshot of a computation that uses it, labelled "the model's calibrated pin". A q-deformed object is ACCENT, its q = 1 form CONTEXT.
# - Hyperbolic pictures: Poincare disk, unit circle in INK at LW["context"], geodesics as true circle arcs.
# - Labels are direct, in INK, italic for variables, never in a series colour; at least 8 pt at print width.
# - Meaning survives greyscale: pair colour with dash, width or a label.
