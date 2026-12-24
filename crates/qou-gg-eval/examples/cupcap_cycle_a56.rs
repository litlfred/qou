//! Cup-cap cycle term at A = 4, 5, 6 (preregistration computations/probes/cupcap_cycle_a56/PREREGISTRATION.md).
//! usage: cupcap_cycle_a56 <graph k4|g5|k33> <cells string e.g. ppnn or 1111> <over|under> <S1|S2> [reverse]
//! prints L = -ln(r)/ln[2]_q for the full graph and for each single-bond removal.
use qou_gg_eval::scalars::{fmt_dps, Q0Params};
use qou_gg_eval::tower_gt::{HeckeLetter as H, TwoRowTowerRep};
use rug::Float;

#[derive(Clone, Copy)]
enum K { S, I, A, E }
fn lt(k: K, g: usize) -> H { match k { K::S => H::Pos(g), K::I => H::Inv(g), K::A => H::Half(g), K::E => H::Cap(g) } }

fn v3(s: usize) -> Vec<H> { let mut w = vec![]; for _ in 0..3 { w.push(H::Pos(s)); w.push(H::Inv(s + 1)); } w }
fn cell(c: char, k: usize) -> Vec<H> {
    match c {
        '1' => vec![],
        'v' => v3(k),
        'p' => { let mut w = v3(k); w.extend([lt(K::S,k), lt(K::A,k), lt(K::A,k+1), lt(K::S,k), lt(K::S,k)]); w }
        'n' => { let mut w = v3(k); w.extend([lt(K::A,k), lt(K::A,k), lt(K::I,k+1), lt(K::S,k), lt(K::S,k)]); w }
        _ => panic!("cell"),
    }
}
fn tbond(a: usize, b: usize, over: bool) -> Vec<H> {
    let gs: Vec<usize> = (a..b - 1).collect();
    let mut w = vec![];
    for &g in &gs { w.push(if over { H::Pos(g) } else { H::Inv(g) }); }
    w.push(H::Cap(b - 1));
    for &g in gs.iter().rev() { w.push(if over { H::Inv(g) } else { H::Pos(g) }); }
    w
}
/// (nucleons, edges (i,j) with i<j)
fn graph(name: &str) -> (usize, Vec<(usize, usize)>, Option<Vec<(usize, usize, usize)>>) {
    match name {
        // Tait route of he4_port_rule.py: (blk, a, b)
        "k4" => (4, vec![(0,1),(1,2),(0,2),(2,3),(1,3),(0,3)],
                 Some(vec![(1,2,3),(2,5,6),(2,1,7),(3,8,9),(3,4,10),(3,0,11)])),
        "g5" => (5, vec![(0,1),(0,2),(0,3),(1,2),(1,4),(2,4),(3,4)], None),
        "k33" => (6, vec![(0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5)], None),
        _ => panic!("graph"),
    }
}
fn strand_pairs(a: usize, edges: &[(usize, usize)], rev: bool) -> Vec<(usize, usize, usize)> {
    // slot of edge e at nucleon v: rank among incident edges by neighbour index
    let mut out = vec![];
    for &(i, j) in edges {
        let slot = |v: usize, other: usize| {
            let mut nb: Vec<usize> = edges.iter().filter_map(|&(x, y)| if x == v { Some(y) } else if y == v { Some(x) } else { None }).collect();
            nb.sort();
            if rev { nb.reverse(); }
            nb.iter().position(|&x| x == other).unwrap()
        };
        let _ = a;
        out.push((j, 3 * i + slot(i, j), 3 * j + slot(j, i)));
    }
    out
}
fn word(n: usize, cells: &str, bonds: &[(usize, usize, usize)], over: bool) -> Vec<H> {
    let cs: Vec<char> = cells.chars().collect();
    let mut w = vec![];
    for k in 0..n {
        w.extend(cell(cs[k], 3 * k));
        for &(blk, a, b) in bonds { if blk == k { w.extend(tbond(a, b, over)); } }
    }
    w
}
fn main() {
    let args: Vec<String> = std::env::args().collect();
    let (n, edges, tait) = graph(&args[1]);
    let cells = &args[2];
    let over = args[3] == "over";
    let rev = args[4] == "S2";
    let only_full = args.get(5).map(|s| s == "full").unwrap_or(false);
    let bonds = match tait { Some(t) => t, None => strand_pairs(n, &edges, rev) };
    let params = Q0Params::proton_pinned(320, None);
    let rep = TwoRowTowerRep::new(&params, 3 * n);
    let d = Float::with_val(320, &params.q + &params.q_inv);
    let lnd = d.ln();
    let free = rep.evaluate_word(&word(n, cells, &[], over)).tr_m;
    let l_of = |bs: &[(usize, usize, usize)]| -> Float {
        let t0 = std::time::Instant::now();
        let t = rep.evaluate_word(&word(n, cells, bs, over)).tr_m;
        let r = Float::with_val(320, &t / &free);
        let l = Float::with_val(320, -r.ln() / &lnd);
        eprintln!("  eval {} bonds in {:?}", bs.len(), t0.elapsed());
        l
    };
    let lfull = l_of(&bonds);
    println!("graph={} cells={} var={} assign={} bonds={} L={}", args[1], cells, args[3], args[4], bonds.len(), fmt_dps(&lfull, 14));
    if !only_full {
        for e in 0..bonds.len() {
            let mut b2 = bonds.clone(); b2.remove(e);
            let l2 = l_of(&b2);
            let dl = Float::with_val(320, &lfull - &l2);
            println!("  remove bond {:?}: L={} dL={}", bonds[e], fmt_dps(&l2, 12), fmt_dps(&dl, 12));
        }
    }
}
