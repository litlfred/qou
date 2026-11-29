import { simulator } from "../../schema/builders";

/**
 * Interactive Rust/WASM QOU Double-Slit Interferometry & Buildup Visualizer.
 */
export default simulator({
  label: "sim:viz-double-slit",
  title: "QOU Double-Slit Interferometry Visualizer (Rust/WASM)",
  html: "simulators/qou_double_slit_visualizer.html",
  uses: ["def:viz-double-slit"],
  cites: ["bach2013", "feynman1965"],
  tags: ["visualizer", "double-slit", "q-deformation", "huygens", "simulation"],
  defaultView: {
    name: "bach-fib",
    title: "Bach 2013 600 eV electrons (50/280 nm FIB, local vacuum)",
    params: {
      preset: "bach_fib",
      maskU: 0.0,
      showHuygens: false,
    },
  },
  views: [
    {
      name: "bach-sem",
      title: "Bach 2013 SEM geometry (62/272 nm)",
      params: {
        preset: "bach_sem",
        maskU: 0.0,
        showHuygens: true,
      },
    },
    {
      name: "single-slit-p1",
      title: "Piezoelectric mask: single-slit $P_1$ ($u_m = -1$)",
      params: {
        preset: "bach_fib",
        maskU: -1.0,
        showHuygens: true,
      },
    },
    {
      name: "photonic-julia",
      title: "Mode 2: Photonic Golden–Julia ($q_0^{(p)}$)",
      params: {
        preset: "photonic_julia",
        maskU: 0.0,
        showHuygens: false,
      },
    },
  ],
});
