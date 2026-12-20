import std;
import frontend_indexeddb from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cur in 1..3 {
        for req in 0..4 {
            for mode in 0..3 {
                var db = frontend_indexeddb::IdbHandle { version: cur, open_tx: 0 };
                let exp = req >= 1 && mode <= 1 && req >= cur;
                let r = frontend_indexeddb::open_store(db, req, mode);
                let post = if exp {
                    r.rc == 0 && db.version == req && r.needs_upgrade == (req > cur) && db.open_tx == 1
                } else {
                    r.rc > 0 && db.version == cur && db.open_tx == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
