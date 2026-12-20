import std;
import terminal_image from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for w_i in 0..3 {
        for bpp_i in 0..3 {
            for cl_i in 0..4 {
                let w = if w_i == 0 { 0 } else if w_i == 1 { 3 } else { 5 };
                let bpp = if bpp_i == 0 { 1 } else if bpp_i == 1 { 3 } else { 4 };
                let cl = if cl_i == 0 { 0 } else if cl_i == 1 { 10 } else if cl_i == 2 { 16 } else { 100 };
                let exp = w > 0 && cl > 0 && (bpp == 3 || bpp == 4);
                let r = terminal_image::encode_image(w, 2, bpp, cl);
                let tb = w * 2 * bpp;
                let post = if exp {
                    let ec = (tb + cl - 1) / cl;
                    r.rc == 0 && r.total_bytes == tb && r.chunks == ec && r.last_chunk > 0 && r.last_chunk <= cl && (r.chunks - 1) * cl + r.last_chunk == tb
                } else {
                    r.rc > 0 && r.chunks == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
