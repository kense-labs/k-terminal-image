namespace terminal_image;

import std;
import .internal.terminal_image_core;

struct ImagePlan {
    ok:          bool = false,
    rc:          i64  = 0,
    total_bytes: i64  = 0,
    chunks:      i64  = 0,
    last_chunk:  i64  = 0,
}

inline fn image_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_image_geometry"; }
    if rc == 2 { return "unsupported_pixel_format"; }
    return "unknown_error";
}

// bpp: 3=RGB, 4=RGBA
inline fn encode_image(w: i64, h: i64, bpp: i64, chunk_limit: i64) -> ImagePlan {
    if w <= 0 || h <= 0 || chunk_limit <= 0 {
        return ImagePlan { ok: false, rc: 1, .. };
    }
    if bpp != 3 && bpp != 4 {
        return ImagePlan { ok: false, rc: 2, .. };
    }
    let total_bytes = w * h * bpp;
    let chunks = terminal_image_core::ceil_div(total_bytes, chunk_limit);
    let rem = total_bytes % chunk_limit;
    let last = if rem == 0 { chunk_limit } else { rem };
    return ImagePlan { ok: true, rc: 0, total_bytes: total_bytes, chunks: chunks, last_chunk: last };
}
