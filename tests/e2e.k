import std;
import terminal_image from "..";

fn main() {
    let r = terminal_image::encode_image(4, 3, 4, 20);
    assert(r.ok && r.total_bytes == 48 && r.chunks == 3 && r.last_chunk == 8);

    let bad = terminal_image::encode_image(4, 3, 2, 20);
    assert(!bad.ok && bad.rc == 2);
    assert(terminal_image::image_diagnostic(bad.rc) == "unsupported_pixel_format");

    let exact = terminal_image::encode_image(5, 2, 3, 15);
    assert(exact.ok && exact.chunks == 2 && exact.last_chunk == 15);
    assert(terminal_image::image_diagnostic(0) == "ok");
    assert(terminal_image::image_diagnostic(1) == "invalid_image_geometry");
    assert(terminal_image::image_diagnostic(2) == "unsupported_pixel_format");
    assert(terminal_image::image_diagnostic(99) == "unknown_error");
    let cov_r_1 = terminal_image::encode_image(0, 3, 4, 20);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
