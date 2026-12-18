import json, sys
tag = sys.argv[1]
m = json.load(open(f"runs/{tag}/final/metrics.json"))
corners = sorted({k.split("corner:")[1] for k in m if "setup__ws__corner:" in k})
print(f"Run: {tag}")
print(f"{'corner':22} {'setup WNS':>10} {'hold WNS':>10} {'slew':>5} {'cap':>5}  result")
bad = 0
for c in corners:
    s = m.get(f"timing__setup__ws__corner:{c}")
    h = m.get(f"timing__hold__ws__corner:{c}")
    sl = m.get(f"design__max_slew_violation__count__corner:{c}", 0)
    cp = m.get(f"design__max_cap_violation__count__corner:{c}", 0)
    ok = s >= 0 and h >= 0
    bad += (not ok)
    print(f"{c:22} {s:10.3f} {h:10.3f} {sl:5} {cp:5}  {'PASS' if ok else 'FAIL'}")
print()
def chk(name, keys):
    vals = [m[k] for k in keys if k in m]
    if not vals:
        print(f"* {name}: n/a"); return
    print(f"* {name}: {'Passed ✅' if sum(vals) == 0 else 'FAILED ❌ (' + str(sum(vals)) + ')'}")
chk("Antenna", ["antenna__violating__nets", "antenna__violating__pins"])
chk("LVS", ["design__lvs_error__count"])
chk("DRC", ["route__drc_errors"])
print(f"* Timing (setup+hold): {'PASS at all ' + str(len(corners)) + ' corners ✅' if bad == 0 else str(bad) + ' of ' + str(len(corners)) + ' corners FAIL ❌'}")
